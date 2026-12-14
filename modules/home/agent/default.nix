{ pkgs, ... }:

{
  programs.claude-code = {
    enable = true;
    package = pkgs.unstable.claude-code;
    context = ./context.md;
    skills.tldr = ./skills/tldr;
    settings.permissions.defaultMode = "auto";
  };

  programs.codex = {
    enable = true;
    package = pkgs.unstable.codex;
    context = ./context.md;
    skills.tldr = ./skills/tldr;
    settings = {
      approval_policy = "on-request";
      approvals_reviewer = "auto_review";
      sandbox_mode = "workspace-write";
    };
  };
}
