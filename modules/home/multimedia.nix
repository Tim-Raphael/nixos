{
  lib,
  config,
  pkgs,
  ...
}:

with lib;
let
  cfg = config.multimedia;
  zotero = pkgs.zotero.override {
    # The archived snapshot is rate limited.
    fetchurl =
      args:
      if args.name or null == "firefox-onecrl" then
        pkgs.fetchurl {
          name = args.name;
          url = "https://firefox.settings.services.mozilla.com/v1/buckets/security-state/collections/onecrl/changeset?_expected=0";
          hash = "sha256-AN/b+BH/VVY+pgzBKeig7tMX7997gKiRC6koHDo6uNQ=";
        }
      else
        pkgs.fetchurl args;
  };
in
{
  options.multimedia = {
    graphics = {
      enable = mkEnableOption "graphics and design tools";

      kicad.enable = mkEnableOption "KiCad EDA suite";
      raster.enable = mkEnableOption "raster graphics tools (GIMP, Darktable)";
      vector.enable = mkEnableOption "vector graphics tools (Inkscape, Scribus)";
      pixelArt.enable = mkEnableOption "pixel art tools (Aseprite)";
    };

    office = {
      enable = mkEnableOption "office and document tools";

      libreoffice.enable = mkEnableOption "LibreOffice suite";
      latex.enable = mkEnableOption "LaTeX distribution and tools";
      notes.enable = mkEnableOption "note-taking tools (Obsidian, Xournal++)";
      zotero.enable = mkEnableOption "Zotero";
      pdf.enable = mkEnableOption "PDF manipulation tools";
      pandoc.enable = mkEnableOption "Pandoc document converter";
      presentation.enable = mkEnableOption "Presenterm";
    };

    video = {
      enable = mkEnableOption "video tools";

      vlc.enable = mkEnableOption "video players (VLC)";
      shotcut.enable = mkEnableOption "video editing tools (Shotcut)";
      obs.enable = mkEnableOption "recording tools (OBS Studio)";
    };

    audio = {
      enable = mkEnableOption "audio tools";

      noise.enable = mkEnableOption "sox for noise generation (sox -n -d synth pinknoise lowpass 1000 vol 1)";
    };
  };

  config = mkMerge [
    # Graphics tools
    (mkIf cfg.graphics.kicad.enable {
      home.packages = with pkgs; [ kicad ];
    })

    (mkIf cfg.graphics.raster.enable {
      home.packages = with pkgs; [
        gimp
        darktable
      ];
    })

    (mkIf cfg.graphics.vector.enable {
      home.packages = with pkgs; [
        inkscape
        scribus
      ];
    })

    (mkIf cfg.graphics.pixelArt.enable {
      home.packages = with pkgs; [ aseprite ];
    })

    # Office tools
    (mkIf cfg.office.libreoffice.enable {
      home.packages = with pkgs; [ libreoffice-qt ];
    })

    (mkIf cfg.office.latex.enable {
      home.packages = with pkgs; [
        texliveFull
        setzer
      ];
    })

    (mkIf cfg.office.notes.enable {

      home.packages = with pkgs; [
        obsidian
        xournalpp
      ];
    })

    (mkIf cfg.office.zotero.enable {
      home.file."Zotero/storage".source =
        config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/Workspace/github/notes/main/literature/zotero";
      home.packages = [ zotero ];
    })

    (mkIf cfg.office.pdf.enable {
      home.packages = with pkgs; [ pdfarranger ];
    })

    (mkIf cfg.office.pandoc.enable {
      home.packages = with pkgs; [ pandoc ];
    })

    (mkIf cfg.office.presentation.enable {
      home.packages = with pkgs; [
        unstable.presenterm
        mermaid-cli
      ];
      home.file.".config/presenterm/config.yaml".text = ''
        options:
          end_slide_shorthand: true
          strict_front_matter_parsing: false
      '';
    })

    # Video tools
    (mkIf cfg.video.vlc.enable {
      home.packages = with pkgs; [ vlc ];
    })

    (mkIf cfg.video.shotcut.enable {
      home.packages = with pkgs; [ shotcut ];
    })

    (mkIf cfg.video.obs.enable {
      home.packages = with pkgs; [ obs-studio ];
    })

    # Audio tools
    (mkIf cfg.audio.noise.enable {
      home.packages = with pkgs; [ sox ];
    })
  ];
}
