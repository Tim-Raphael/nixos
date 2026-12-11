{
  config,
  lib,
  pkgs,
  ...
}:

{
  options.local.workServices.enable = lib.mkEnableOption "work host services";

  config = {
    # SSH access is restricted to named users and public keys.
    services.openssh = {
      enable = true;
      settings = {
        PasswordAuthentication = false;
        KbdInteractiveAuthentication = false;
        PermitRootLogin = "no";
        AllowUsers = [
          "raphael"
        ]
        ++ lib.optionals config.users.remote.enable [ config.users.remote.username ];
      };
    };

    # Pods need to reach the local API server.
    networking.firewall.allowedTCPPorts = [ 6443 ];
    services.k3s = {
      enable = false;
      role = "server";
    };

    # Keep the database definition ready for manual activation.
    services.postgresql = {
      enable = true;
      package = pkgs.postgresql_17;
      settings = {
        listen_addresses = "localhost";
        port = 5432;
      };
      authentication = pkgs.lib.mkOverride 10 ''
        #type database  DBuser  auth-method
        local all       all     trust
        host  all       all     127.0.0.1/32 trust
        host  all       all     ::1/128      trust
      '';
    };

    services.fwupd.enable = lib.mkIf config.local.workServices.enable true;

    services.openvpn.servers = lib.mkIf config.local.workServices.enable {
      officeVpnTcp.config = "config /home/raphael/.openvpn/TCP.ovpn";
      officeVpnUdp.config = "config /home/raphael/.openvpn/UDP.ovpn";
    };
  };
}
