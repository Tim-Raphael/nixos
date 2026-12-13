{
  config,
  inputs,
  pkgs,
  ...
}:

let
  stylix = inputs.stylix;
in
{
  imports = [
    stylix.homeModules.stylix
  ];

  config = {
    home.packages = [ pkgs.berkeley-mono-nerd ];
    fonts.fontconfig.enable = true;

    stylix = {
      enable = true;
      autoEnable = false;
      polarity = "light";

      base16Scheme = "${pkgs.base16-schemes}/share/themes/nord-light.yaml";

      targets.gnome.enable = false;

      fonts = {
        monospace = {
          name = "BerkeleyMono Nerd Font";
          package = pkgs.berkeley-mono-nerd;
        };
        emoji = config.stylix.fonts.monospace;

        sizes = {
          terminal = 16;
        };
      };

      icons = {
        enable = true;
        package = pkgs.adwaita-icon-theme;
        dark = "Adwaita";
        light = "Adwaita";
      };

      cursor = {
        size = 16;
        name = "Adwaita";
        package = pkgs.adwaita-icon-theme;
      };
    };
  };
}
