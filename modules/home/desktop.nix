{ pkgs, ... }:

{
  stylix.targets.gnome.enable = true;

  home.packages = [ pkgs.gnomeExtensions.tiling-shell ];
  dconf.settings."org/gnome/shell" = {
    disable-user-extensions = false;
    enabled-extensions = [ pkgs.gnomeExtensions.tiling-shell.extensionUuid ];
  };
}
