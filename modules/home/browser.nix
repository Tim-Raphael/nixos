{ inputs, ... }:

let
  firefox = "firefox.desktop";
in
{
  imports = [ inputs.zen-browser.homeModules.beta ];

  programs.chromium.enable = true;
  programs.zen-browser.enable = true;

  home.sessionVariables.BROWSER = "firefox";

  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "text/html" = firefox;
      "application/xhtml+xml" = firefox;
      "x-scheme-handler/http" = firefox;
      "x-scheme-handler/https" = firefox;
      "x-scheme-handler/about" = firefox;
      "x-scheme-handler/unknown" = firefox;
    };
  };

  # Firefox writes its own mimeapps.list, which would block activation.
  xdg.configFile."mimeapps.list".force = true;
}
