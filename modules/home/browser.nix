let
  firefox = "firefox.desktop";
in
{
  programs.chromium.enable = true;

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
