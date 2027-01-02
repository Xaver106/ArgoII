{
  pkgs,
  lib,
  config,
  ...
}:
let
  inherit (lib) optionals;
  inherit (config) homeSpec;
in
{
  home.packages = with pkgs; [
    # CLI only Packages
    
    # Calculators
    programmer-calculator # Terminal calculator for programmers
    bitwise # Terminal based bitwise calculator in curses
    ipcalc # Simple IP network calculator
    kalker # Command line calculator with math functions
    rink # Unit-aware calculator with currency support

    # File Managers
    stable.ranger # Vim-like file manager
    lf # Terminal file manager written in Go and heavily inspired by ranger

    # Shell Utilities
    killall # Process killer
    fzf # Fuzzy finder
    pandoc # Document converter
    unixtools.net-tools # Internet tools

    # System Monitoring
    btop # Resource monitor
    dust # Disk usage analyzer

    # File System
    fdupes # Find duplicate files
    f3 # Fight Flash Fraud

    # Network Tools
    dig # DNS lookup
    cfspeedtest # Internet speed test

  ] ++ optionals (!homeSpec.headless) [ 
    # Desktop
    gparted
    kdePackages.partitionmanager
    kdePackages.filelight
    kdiskmark
    kdePackages.kcharselect
    bottles
    resources
    mission-center
    clapgrep

    # Communication
    signal-desktop
    ferdium
    element-desktop
    vesktop
    mumble
    # teamspeak6-client
    thunderbird

    # Development
    vscode
    zed-editor
    # jetbrains.idea
    # jetbrains.pycharm
    # jetbrains.goland
    kdePackages.kate
    # gittyup
    textpieces

    # Internet
    tor-browser
    localsend
    nextcloud-client
    rymdport
    rustdesk-flutter
    speedtest

    # Media
    mpv
    haruna
    vlc
    qimgv
    switcheroo
    curtail
    converseen
    (pkgs.ffmpeg-full.override { withUnfree = false; })

    # Productivity
    stable.libreoffice-qt
    stable.hunspell
    stable.hunspellDicts.de_DE
    stable.hunspellDicts.en_US
    freeplane
    speedcrunch
    kdePackages.kalgebra
    kdePackages.kcalc
    qalculate-qt
    ocrmypdf
    tesseract
    qpdf
    joplin-desktop

    # Security
    cryptomator
    veracrypt
    gocryptfs
    sirikali
    kdePackages.kleopatra

    # 3D Printing
    prusa-slicer
    freecad

    # === Development ===

    # Formatter
    treefmt # one CLI to format the code tree

    # Nix
    nil # Nix LSP
    nixd
    nixfmt # Nix formatter

    # Typst
    typst # Markup-based typesetting
    tinymist # Typst LSP

    # Yaml
    yaml-language-server # Language Server for YAML Files

    # Markdown
    marksman # Language Server for Markdown

    # TOML
    taplo # TOML toolkit

  ] ++ optionals homeSpec.distractions [
    
  ];

  programs.deferredApps = {
    enable = true;
    cli.enable = true;
    packages = with pkgs; [
      # Media
      inkscape
      blender
      audacity
      gimp
      mkvtoolnix
      losslesscut-bin
      kdePackages.k3b # Full-featured CD/DVD/Blu-ray burning and ripping application
      stable.soundconverter # Leading audio file converter for the GNOME Desktop

      # Misc
      filezilla
      sqlitebrowser
    ];
  };
}
