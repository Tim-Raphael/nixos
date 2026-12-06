{ ... }:

{
  imports = [
    ./agent
    ./browser.nix
    ./communication.nix
    ./crypt.nix
    ./desktop.nix
    ./development
    ./editor
    ./multimedia.nix
    ./password.nix
    ./programs.nix
    ./terminal.nix
    ./theme.nix
    ./utils.nix
  ];

  multimedia = {
    office = {
      libreoffice.enable = true;
      pdf.enable = true;
      notes.enable = true;
      latex.enable = true;
      presentation.enable = true;
    };
    video = {
      vlc.enable = true;
      obs.enable = true;
    };
    audio = {
      noise.enable = true;
      effects.enable = true;
    };
  };

  password = {
    pass.enable = true;
    keepass.enable = true;
  };
}
