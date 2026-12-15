{ inputs, ... }:

{
  imports = [
    inputs.nixvim.homeModules.nixvim
    ./settings
    ./plugins
  ];

  stylix.targets.nixvim = {
    enable = true;
    transparentBackground = {
      numberLine = true;
      signColumn = true;
    };
  };

  programs.nixvim = {
    enable = true;
    viAlias = true;
    nixpkgs.useGlobalPackages = true;

    highlightOverride = {
      DiagnosticSignError.link = "DiagnosticError";
      DiagnosticSignHint.link = "DiagnosticHint";
      DiagnosticSignInfo.link = "DiagnosticInfo";
      DiagnosticSignOk.link = "DiagnosticOk";
      DiagnosticSignWarn.link = "DiagnosticWarn";
      GitSignsAdd.link = "Added";
      GitSignsChange.link = "Changed";
      GitSignsDelete.link = "Removed";
      GitSignsUntracked.link = "DiagnosticInfo";
    };
  };
}
