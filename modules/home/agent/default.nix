{ pkgs, ... }:

{
  imports = [ ./herdr.nix ];

  programs.claude-code = {
    enable = true;
    package = pkgs.unstable.claude-code;
    context = ./context.md;
    skills.tldr = ./skills/tldr;
  };

  programs.codex = {
    enable = true;
    package = pkgs.unstable.codex;
    context = ./context.md;
    skills.tldr = ./skills/tldr;
  };
}
