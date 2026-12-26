{
  self,
  pkgs,
  ...
}: {
  home.packages = with pkgs; [
    ## System
    #vicinae # Desactivado xq se configurar en viciane.nix
    wineWow64Packages.stableFull
    xclicker

    self.packages.${pkgs.stdenv.hostPlatform.system}.openbar

    ## Gnome
    baobab
    nautilus
    eog
    gnome-control-center
    # gnome-tweaks
    resources
    simple-scan
    gnome-builder
    # pika-backup
    # backintime
    gnome-music
    gnome-calculator
    switcheroo
    # junction
    gnome-shell-extensions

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
    texliveTeTeX
    self.packages.${pkgs.stdenv.hostPlatform.system}.audacity-4
    # easyeffects
    libreoffice
    gimp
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
    self.packages.${pkgs.stdenv.hostPlatform.system}.gb-studio
    # unityhub

    ## Games
    gamemode
    gamescope
    self.packages.${pkgs.stdenv.hostPlatform.system}.tiny-wii-backup-manager
    self.packages.${pkgs.stdenv.hostPlatform.system}.wheelwizard

    # mindustry
    # mindustry-wrapper

    steam
    heroic
    modrinth-app
    self.packages.${pkgs.stdenv.hostPlatform.system}.curseforge
    r2modman
    pakku

    retroarch-full
    self.packages.${pkgs.stdenv.hostPlatform.system}.es-de
    # rpcs3
    # ryubing
    dolphin-emu

    ## Media
    mpv
    # jellyfin
    # ani-cli # Descargar animes y mangas

    kdePackages.kdenlive

    ## Nix
    dconf2nix
    nh
    self.packages.${pkgs.stdenv.hostPlatform.system}.rom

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

    # celeste
    rclone

    ydotool
    xclip

    alejandra

    wget
    curl
    unzip
    zip
    p7zip
    unrar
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
        pytest
      ]))
  ];

  home.file.".cache/wine/wine-mono-10.4.1-x86.msi".source = pkgs.fetchurl {
    url = "https://dl.winehq.org/wine/wine-mono/10.4.1/wine-mono-10.4.1-x86.msi";
    hash = "sha256-Bx9LKIfhyXoR15H/PWW+lCnu1t7EwnCIiL/VRro1jiM=";
  };
}
