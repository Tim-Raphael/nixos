{ config, inputs, ... }:

{
  imports = [
    inputs.nixvim.homeModules.nixvim
    ./settings
    ./plugins
  ];

  programs.nixvim = {
    enable = true;
    viAlias = true;
    nixpkgs.useGlobalPackages = true;

    colorschemes.base16 = {
      enable = true;
      colorscheme = config.lib.stylix.colors.slug;
    };
  };
}
