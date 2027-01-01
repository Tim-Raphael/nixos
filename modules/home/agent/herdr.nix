{
  config,
  lib,
  pkgs,
  ...
}:

{
  home.packages = with pkgs.unstable; [
    herdr-core
    herdr-desktop
  ];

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
