# Repository Guidelines

## Project structure

This flake defines five NixOS profiles for x86_64 Linux. Start with
`hostModules` in `flake.nix` to find each profile’s entry point.

- Keep machine-specific settings in `hosts/<name>/configuration.nix` and user settings in the host’s `home.nix` where present.
- Put reusable NixOS modules in `modules/system/` and Home Manager modules in `modules/home/`.
- Keep package overrides in `overlays/`. The unstable package overlay lives in `overlays/unstable.nix`.

## Development commands

- `nix develop` opens the development shell with nixfmt.
- `nix fmt -- flake.nix` formats the specified file with nixfmt. Substitute the paths you changed.

## Coding style

Use two spaces per indentation level and follow nixfmt output. Use camelCase
for local bindings such as `hostModules` and lowercase, hyphenated names for
multiword files such as `hardware-configuration.nix`. Keep comments short and explain
why a setting is necessary. Register new hosts in `hostModules` and stage new
files before evaluating the flake so Nix can see them.

Always use colors from the active Stylix palette. Derive any additional shades
from that palette. Never hardcode color values.

## Testing

Run `nix flake check` to validate the flake outputs.
This skips host evaluation and source formatting checks.

## Required agent checks

Before every commit, including amendments, agents must stage the intended
changes and run `nix flake check`, the same command CI runs. Commit only
after it passes. Rerun the check after any change. If a failure remains
unresolved, report it and leave the work uncommitted.

## Commits and pull requests

Use a short imperative subject that names the change, following examples
such as `Enable wireless` and `Switch tmux back to Zsh and remove Fish`.
In the pull request, identify affected hosts, describe the expected behavior,
and list the checks you ran. Link related issues when applicable.
