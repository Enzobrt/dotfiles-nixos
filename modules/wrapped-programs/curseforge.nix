{ ... }: {
  perSystem = { pkgs, ... }: {
    packages.curseforge = pkgs.appimageTools.wrapType2 {
      pname = "curseforge";
      version = "1.330.1";

      src = pkgs.fetchurl {
        url = "https://curseforge.overwolf.com/electron/linux/CurseForge-1.330.1-44697.AppImage";
        hash = "sha256-fJfLdnQcVyYA0YpyNTnK0NDJV2aMVlPQkqKn6mBb/k4=";
      };

      extraInstallCommands = ''
        mkdir -p $out/share/applications

        cat > $out/share/applications/curseforge.desktop <<'EOF'
        [Desktop Entry]
        Name=CurseForge
        Comment=CurseForge Mod Manager
        Exec=curseforge
        Icon=applications-games
        Terminal=false
        Type=Application
        Categories=Game;
        EOF
      '';
    };
  };
}

