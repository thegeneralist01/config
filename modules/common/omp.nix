{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib)
    filterAttrs
    mapAttrs'
    nameValuePair
    ;

  ompDotfiles = ../dotfiles/omp;
  modelSettings = pkgs.writeText "omp-models.json" (
    builtins.toJSON (
      import (ompDotfiles + "/models.nix") {
        midwitApiKeyPath = config.age.secrets.omp-midwit-api-key.path;
        fireworksApiKeyPath = config.age.secrets.omp-fireworks-api-key.path;
        surplusApiKeyPath = config.age.secrets.omp-surplus-api-key.path;
      }
    )
  );

  # Only manage named files (force=true). Does NOT take over the whole agents/
  # directory, so stock `omp agents unpack` files can coexist.
  filesFromDir =
    relDir: targetPrefix:
    let
      dir = ompDotfiles + "/${relDir}";
      entries = filterAttrs (_: type: type == "regular") (builtins.readDir dir);
    in
    mapAttrs' (
      name: _:
      nameValuePair "${targetPrefix}/${name}" {
        source = dir + "/${name}";
        force = true;
      }
    ) entries;
in
{
  age.secrets.omp-midwit-api-key = {
    file = ../dotfiles/omp/midwit-api-key.age;
    owner = "thegeneralist";
    mode = "0400";
  };

  age.secrets.omp-fireworks-api-key = {
    file = ../dotfiles/omp/fireworks-api-key.age;
    owner = "thegeneralist";
    mode = "0400";
  };

  age.secrets.omp-surplus-api-key = {
    file = ../dotfiles/omp/surplus-api-key.age;
    owner = "thegeneralist";
    mode = "0400";
  };

  home-manager.sharedModules = [
    (
      { lib, ... }:
      {
        home.file = {
          ".omp/agent/AGENTS.md" = {
            source = ompDotfiles + "/AGENTS.md";
            force = true;
          };
        }
        // filesFromDir "agents" ".omp/agent/agents"
        // filesFromDir "prompts" ".omp/agent/prompts";

        # Merge providers into a regular writable file, never a Nix store symlink.
        home.activation.ompProviders = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
          (
            models="$HOME/.omp/agent/models.yml"
            if [ ! -e "$models" ] && [ -f "$HOME/.omp/agent/models.yaml" ]; then
              models="$HOME/.omp/agent/models.yaml"
            fi
            if [ -n "''${DRY_RUN:-}" ]; then
              echo "Apply repo-managed OMP providers to $models"
            else
              set -e
              ${pkgs.coreutils}/bin/install -d -m 700 "$HOME/.omp/agent"
              if [ -L "$models" ]; then
                tmp=$(${pkgs.coreutils}/bin/mktemp "$models.XXXXXX")
                trap '${pkgs.coreutils}/bin/rm -f "$tmp"' EXIT
                ${pkgs.coreutils}/bin/install -m 600 "$models" "$tmp"
                ${pkgs.coreutils}/bin/mv -f "$tmp" "$models"
              elif [ ! -e "$models" ]; then
                ${pkgs.coreutils}/bin/install -m 600 /dev/null "$models"
              else
                ${pkgs.coreutils}/bin/chmod 600 "$models"
              fi
              ${lib.getExe pkgs.yq-go} -i '
                (.providers // {}) as $old
                | load("${modelSettings}") as $settings
                | $settings.providers as $new
                | .providers = (($old | delpaths([["fireworks"]] + ($new | keys | map([.])))) * $new)
                | .providerIcons = ((.providerIcons // {}) * ($settings.providerIcons // {}))
              ' "$models"
            fi
          )
        '';

        # OMP writes this file itself; replace only the repo-owned routing sections.
        home.activation.ompModels = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
          (
            config="$HOME/.omp/agent/config.yml"
            if [ -n "''${DRY_RUN:-}" ]; then
              echo "Apply repo-managed OMP model routing to $config"
            else
              ${pkgs.coreutils}/bin/install -d -m 700 "$HOME/.omp/agent"
              if [ ! -e "$config" ]; then
                ${pkgs.coreutils}/bin/install -m 600 /dev/null "$config"
              fi
              ${lib.getExe pkgs.yq-go} -i '
                load("${modelSettings}") as $settings
                | .modelRoles = $settings.modelRoles
                | .task.agentModelOverrides = $settings.task.agentModelOverrides
                | .task.autoParallel = $settings.task.autoParallel
                | .task.maxConcurrency = $settings.task.maxConcurrency
                | .modelPresets = $settings.modelPresets
                | .providers.maxInFlightRequests = ((.providers.maxInFlightRequests // {}) * ($settings.maxInFlightRequests // {}))
                | .disabledProviders = (((.disabledProviders // []) | map(select(. != "fireworks"))) + ["fireworks"])
              ' "$config"
            fi
          )
        '';
      }
    )
  ];
}
