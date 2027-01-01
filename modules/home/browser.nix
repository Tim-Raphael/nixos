{ lib, pkgs, ... }:

{
  programs.chromium.enable = true;
  programs.firefox = {
    enable = true;
    package = pkgs.unstable.firefox;
    configPath = ".mozilla/firefox";
  };
}
