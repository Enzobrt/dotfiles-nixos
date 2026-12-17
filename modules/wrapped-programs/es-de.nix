{ ... }: {
  perSystem = { pkgs, ... }: {
    packages.es-de = pkgs.appimageTools.wrapType2 {
      pname = "es-de";
      version = "3.5.0";

      src = pkgs.fetchurl {
        url = "https://packages.es-de.org/release/3.5.0/ES-DE_x64.AppImage";
        hash = "sha256-q8KZmhI4X4V3W9P5hvqJHHa2nfN5H3wS5MeDzzw2MPU=";
      };

      extraInstallCommands = ''
        mkdir -p $out/share/applications

        cat > $out/share/applications/es-de.desktop <<'EOF'
        [Desktop Entry]
        Name=ES-DE
        Comment=EmulationStation Desktop Edition
        Exec=es-de
        Icon=applications-games
        Terminal=false
        Type=Application
        Path=/home/enzo
        Categories=Game;Emulator;
        EOF
      '';
    };
  };
}
