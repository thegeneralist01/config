# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{
  config,
  pkgs,
  inputs,
  lib,
  ...
}:

{
  imports = [
    ./hardware-configuration.nix
    ./iphone-transfer.nix
    ./site.nix
    ./tailscale-ip.nix
    ./cache
    ./archive
    ./forgejo
    ./crosspost
    ./archivr
  ];

  age.secrets.readlaterBotToken = {
    file = ./readlater-bot-token.age;
    owner = "thegeneralist";
    group = "users";
    mode = "0400";
  };
  age.secrets.readlaterBotSyncToken = {
    file = ./readlater-bot-sync-token.age;
    owner = "thegeneralist";
    group = "users";
    mode = "0400";
  };
  age.secrets.readlaterBotUserId = {
    file = ./readlater-bot-user-id.age;
    owner = "thegeneralist";
    group = "users";
    mode = "0400";
  };

  users.users.thegeneralist = {
    isNormalUser = true;
    description = "thegeneralist";
    extraGroups = [
      "wheel"
      "audio"
      "video"
      "input"
      "scanner"
      "nginx"
    ];
    shell = pkgs.zsh;
    home = "/home/thegeneralist";
    openssh.authorizedKeys.keys =
      let
        inherit (import ../../keys.nix) thegeneralist;
      in
      [ thegeneralist ];
  };

  home-manager = {
    backupFileExtension = "home.bak";
    extraSpecialArgs = { inherit inputs; };
    users.thegeneralist.home = {
      username = "thegeneralist";
      homeDirectory = "/home/thegeneralist";
      stateVersion = "26.05";
    };
  };

  age.secrets.hostkey.file = ./hostkey.age;
  services.openssh.hostKeys = [
    {
      type = "ed25519";
      path = config.age.secrets.hostkey.path;
    }
  ];

  services.readlater-bot = {
    enable = false;
    user = "thegeneralist";
    group = "users";
    tokenFile = config.age.secrets.readlaterBotToken.path;
    settings = {
      media_dir = "/home/thegeneralist/obsidian/09 Misc/Assets/images_misc";
      resources_path = "/home/thegeneralist/obsidian/02 Knowledge/03 Resources";
      read_later_path = "/home/thegeneralist/obsidian/10 Read Later.md";
      finished_path = "/home/thegeneralist/obsidian/20 Finished Reading.md";
      data_dir = "/var/lib/readlater-bot";
      retry_interval_seconds = 30;
      sync = {
        repo_path = "/home/thegeneralist/obsidian";
        token_file = config.age.secrets.readlaterBotSyncToken.path;
      };
      sync_x = {
        source_project_path = "/home/thegeneralist/bookkeeper/vendor/extract-x-bookmarks";
        python_bin = "/home/thegeneralist/bookkeeper/vendor/extract-x-bookmarks/.venv/bin/python3";
        work_dir = "/home/thegeneralist/bookkeeper/.sync-x-work";
      };
    };
  };

  systemd.services.readlater-bot.preStart = lib.mkAfter ''
    if [ -f /run/readlater-bot/config.toml ]; then
      tmp="/run/readlater-bot/config.toml.tmp"
      {
        IFS= read -r first_line || true
        printf '%s\n' "$first_line"
        printf 'user_id = %s\n' "$(cat ${config.age.secrets.readlaterBotUserId.path})"
        cat
      } < /run/readlater-bot/config.toml > "$tmp"
      mv "$tmp" /run/readlater-bot/config.toml
    fi
  '';

  # Some programs
  services.libinput.enable = true;
  programs.firefox.enable = true;
  programs.zsh.enable = true;
  # NixOS needs nix-ld to run dynamically linked upstream binaries
  # (Claude Code ships claude.exe linked against /lib64/ld-linux-x86-64.so.2).
  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
    stdenv.cc.cc.lib
    zlib
    openssl
  ];

  # Set your time zone.
  time.timeZone = "Europe/Berlin";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";
  # console = {
  #   font = "Lat2-Terminus16";
  #   keyMap = "us";
  #   useXkbConfig = true; # use xkb.options in tty.
  # };

  system.stateVersion = "24.11";
}
