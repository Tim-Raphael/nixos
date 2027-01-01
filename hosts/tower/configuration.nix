{
  pkgs,
  inputs,
  ...
}:

let
  vpn = inputs.ocular.lib.vpn;
in
{
  system.stateVersion = "25.11";

  # Emulate system to deployment on another architecture
  boot.binfmt.emulatedSystems = [ "aarch64-linux" ];

  imports = [
    ./hardware-configuration.nix
    ../../modules/system/default.nix

    inputs.ocular.nixosModules.default
    inputs.home-manager.nixosModules.home-manager
  ];

  networking.networkmanager.wifi.powersave = false;

  ocular = {
    enable = true;
    vpn = {
      enable = true;
      peer = vpn.peers.lumen;
      privateKeyFile = "/root/wireguard/keys/lumen.private";
    };
  };

  users.users.raphael.openssh.authorizedKeys.keys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAINJI8PUBN58NGVjS+rGLber2B0CBSAFA96DsfHGxv+WD raphael" # Work
  ];

  environment.systemPackages = with pkgs; [
    chatgpt
  ];

  home-manager = {
    extraSpecialArgs = {
      inherit inputs;
      inherit pkgs;
    };
    backupFileExtension = "backup";
    users = {
      "raphael" = import ./home.nix {
        user = "raphael";
        userDir = "/home/raphael";
      };
      "root" = import ./home.nix {
        user = "root";
        userDir = "/root";
      };
    };
  };
}
