{ ... }: {
  perSystem = { pkgs, ... }: {
    packages.gb-studio = pkgs.appimageTools.wrapType2 {
      pname = "gb-studio";
      version = "4.3.3";

      src = pkgs.fetchurl {
        url = "https://github.com/chrismaltby/gb-studio/releases/download/v4.3.3/gb-studio-linux.AppImage";
        hash = "sha256-o3lYEUO9XmaeUZvCKwsRJhrO/bN8z7wIcDqDjB/ioH8=";
      };

      extraInstallCommands = ''
        mkdir -p $out/share/applications

        cat > $out/share/applications/gb-studio.desktop <<'EOF'
        [Desktop Entry]
        Name=GB Studio
        Comment=Game Boy game creator
        Exec=gb-studio
        Icon=applications-games
        Terminal=false
        Type=Application
        Categories=Development;IDE;Game;
        EOF
      '';
    };
  };
}

