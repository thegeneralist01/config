# AGENTS.md - AI Assistant Context

This file provides minimal context for assistants working with this Nix config repo.

## Architecture Overview

### File Structure Conventions
- `flake.nix` - Main entry point, defines inputs/outputs
- `hosts/` - Host-specific configurations
  - Each host has `default.nix` that calls `lib.mkSystem`
  - `configuration.nix` contains host-specific settings
- `modules/` - Reusable system modules
  - `common/` - Cross-platform modules (always loaded)
  - `darwin/` - macOS-specific modules
  - `linux/` - Linux-specific modules
- `lib/` - Custom library functions
  - `mkSystem` - Main system builder function

### Host Naming & Categorization
- Hosts ending in `mbp` or containing `central-mbp` -> Darwin
- All others -> NixOS
- Current hosts:
  - `thegeneralist` (NixOS)
  - `thegeneralist-mbp` (Darwin)

### Agent Deploy Guidelines (No Sudo Required for User Services)
- System-level rebuilds (`nh os switch .` / `./rebuild.nu`) require interactive `sudo` by design and should be left to the user when system units, networking, or OS config change.
- User services such as `movie-fetcher` (`systemd.user.services.movie-fetcher`) can be rebuilt and restarted **without sudo**:
  1. Build the local package to `~/.local/state/movie-fetcher/current` (`nix build . -o ~/.local/state/movie-fetcher/current`).
  2. Run `systemctl --user restart movie-fetcher`.
  3. Commit/push source and update `flake.lock` here so NixOS stays in sync.
