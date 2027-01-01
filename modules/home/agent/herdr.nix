{
  config,
  lib,
  pkgs,
  ...
}:

let
  colors = config.lib.stylix.colors.withHashtag;
in
{
  home.packages = with pkgs.unstable; [
    herdr
    herdr-core
  ];

  xdg.configFile."herdr/config.toml".text = ''
    onboarding = false

    [keys]
    new_tab = "prefix+t"
    split_horizontal = "prefix+s"
  '';

  systemd.user.services.herdr-core = lib.mkIf (config.home.username == "raphael") {
    Unit.Description = "Herdr Core";
    Service = {
      ExecStart = "${lib.getExe pkgs.unstable.herdr-core} serve";
      Restart = "always";
      RestartSec = 5;
    };
    Install.WantedBy = [ "default.target" ];
  };
}
