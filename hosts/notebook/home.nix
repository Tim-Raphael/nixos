{ user, userDir, ... }:

{
  home = {
    stateVersion = "25.05";
    username = user;
    homeDirectory = userDir;
  };

  imports = [ ../../modules/home/default.nix ];
}
