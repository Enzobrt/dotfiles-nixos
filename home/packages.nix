{
  pkgs,
  openbar-src,
  ...
}: let
  # ES-DE wrapper
  es-de = pkgs.appimageTools.wrapType2 {
    pname = "emulationstation-de";
    version = "3.5.0";

    src = pkgs.fetchurl {
      url = "https://packages.es-de.org/release/3.5.0/ES-DE_x64.AppImage";
      sha256 = "109mfa3aag6x4gf08326cbgs09dl403ygvaqm8yicmcdfd6s8q9w";
    };
  };

  # Curseforge wrapper
  curseforge = pkgs.appimageTools.wrapType2 {
    pname = "curseforge";
    version = "1.330.1";

    src = pkgs.fetchurl {
      url = "https://curseforge.overwolf.com/electron/linux/CurseForge-1.330.1-44697.AppImage";
      hash = "sha256-fJfLdnQcVyYA0YpyNTnK0NDJV2aMVlPQkqKn6mBb/k4=";
    };
  };

  # TinyWiiBackupManager wrapper
  tinywii = pkgs.appimageTools.wrapType2 {
    pname = "tinywii-backup-manager";
    version = "6.0.8";

    src = pkgs.fetchurl {
      url = "https://github.com/mq1/TinyWiiBackupManager/releases/download/v6.0.8/TinyWiiBackupManager-v6.0.8-linux-x86_64.AppImage";
      hash = "sha256-vwsghjm2r8FhKjSyxBg//AN12O7qwLZ5uNu/ndl0WCo=";
    };

    extraPkgs = pkgs:
      with pkgs; [
        zenity
      ];

    extraEnv = {
      TWBM_DISABLE_UPDATES = "1";
    };
  };

  # Audacity 4
  audacity-4 = pkgs.appimageTools.wrapType2 {
    pname = "audacity-4";
    version = "4.0.0";

    src = pkgs.fetchurl {
      url = "https://github.com/audacity/audacity/releases/download/Audacity-4.0.0/audacity-linux-4.0.0-x86_64.AppImage";
      hash = "sha256-dyZjsLQHvkQjIZO4QCzeTaRmXH9uge21tw47FOi5tbQ=";
    };
  };

  # GB Studio
  gb-studio = pkgs.appimageTools.wrapType2 {
    pname = "gb-studio";
    version = "4.3.3";

    src = pkgs.fetchurl {
      url = "https://github.com/chrismaltby/gb-studio/releases/download/v4.3.3/gb-studio-linux.AppImage";
      hash = "sha256-o3lYEUO9XmaeUZvCKwsRJhrO/bN8z7wIcDqDjB/ioH8=";
    };
  };

  # Openbar - gnome 50
  openbar = pkgs.stdenvNoCC.mkDerivation {
    pname = "openbar";
    version = "50";

    src = openbar-src;

    installPhase = ''
      mkdir -p $out/share/gnome-shell/extensions/openbar@neuromorph
      cp -r ./* $out/share/gnome-shell/extensions/openbar@neuromorph/
    '';
  };
in {
  home.packages = with pkgs; [
    ## System
    #vicinae # Desactivado xq se configurar en viciane.nix
    wineWow64Packages.stableFull
    xclicker

    openbar

    ## Gnome
    baobab
    nautilus
    eog
    gnome-control-center
    gnome-tweaks
    resources
    simple-scan
    gnome-builder

    # pika-backup
    # backintime
    gnome-music
    gnome-calculator
    switcheroo
    # junction

    ## Internet
    brave
    google-chrome
    syncthing
    kdePackages.kdeconnect-kde
    signal-desktop
    vesktop # Activado porque vesktop.nix reinicia la configuracion

    ## Office
    vim
    typst
    typst-live
    audacity-4
    # easyeffects
    libreoffice
    gimp
    # imagemagick
    aseprite
    obs-studio
    zathura
    blender
    obsidian
    keepassxc
    # arduino
    librecad

    ## Game making
    godot
    gb-studio
    # unityhub

    ## Games
    gamemode
    gamescope
    # tinywii

    # mindustry
    # mindustry-wrapper

    steam
    heroic
    modrinth-app
    curseforge
    r2modman
    pakku

    retroarch-full
    es-de
    # rpcs3
    # ryubing
    dolphin-emu

    ## Media
    mpv
    # jellyfin
    # ani-cli # Descargar animes y mangas

    kdePackages.kdenlive

    ## Nix
    nh
    dconf2nix

    ## Terminal
    ghostty
    dmenu
    wofi
    rofi

    # fast-ssh

    yazi
    fzf
    lf
    tree
    bat

    lm_sensors
    fastfetch
    btop

    tldr

    ffmpeg
    ncmpcpp
    mpc
    mpd
    mpd-mpris
    yt-dlp
    patch
    wiremix
    pulsemeeter
    spotdl

    wifitui

    bluetui
    bluetuith

    # tty-clock

    tt

    ydotool
    xclip

    alejandra

    wget
    curl
    unzip
    zip
    gh
    pandoc
    stow
    cmake
    ninja
    nodejs
    openjdk
    jdk21
    plocate
    arandr
    tree-sitter
    eww
    gnumake
    gcc
    fd
    ripgrep
    zenity
    libnotify
    unrar

    ## Programming
    go
    (python313.withPackages (ps:
      with ps; [
        pandas
        pygame-ce
        matplotlib
        mplcursors
        numpy
        random2
        pyinstaller
        nuitka
      ]))
  ];

  home.file.".cache/wine/wine-mono-10.4.1-x86.msi".source = pkgs.fetchurl {
    url = "https://dl.winehq.org/wine/wine-mono/10.4.1/wine-mono-10.4.1-x86.msi";
    hash = "sha256-Bx9LKIfhyXoR15H/PWW+lCnu1t7EwnCIiL/VRro1jiM=";
  };

  home.file.".local/share/applications/es-de.desktop".text = ''
    [desktop entry]
    name=es-de
    comment=emulationstation desktop edition
    exec=es-de
    icon=applications-games
    terminal=false
    type=application
    path=/home/enzo
    categories=game;emulator;
  '';

  home.file.".local/share/applications/tinywii.desktop".text = ''
    [desktop entry]
    name=Tiny wii
    comment=Tiny wii backup manager
    exec=tinywii-backup-manager
    icon=applications-games
    terminal=false
    type=application
    path=/home/enzo
    categories=game;emulator;
  '';

  home.file.".local/share/applications/curseforge.desktop".text = ''
    [Desktop Entry]
    Name=CurseForge
    Comment=CurseForge Mod Manager
    Exec=curseforge
    Icon=applications-games
    Terminal=false
    Type=Application
    Categories=Game;
  '';

  home.file.".local/share/applications/audacity-4.desktop".text = ''
    [Desktop Entry]
    Name=Audacity 4
    Comment=Audio editor
    Exec=audacity-4
    Icon=audio-x-generic
    Terminal=false
    Type=Application
    Path=/home/enzo
    Categories=Audio;AudioVideo;
  '';
}
