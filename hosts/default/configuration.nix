{
  system.stateVersion = "25.05";

  imports = [
    /etc/nixos/hardware-configuration.nix
    ../../modules/system/default.nix
  ];
}
