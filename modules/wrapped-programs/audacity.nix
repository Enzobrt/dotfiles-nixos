{ ... }: {
  perSystem = { pkgs, ... }: {
    packages.audacity-4 = pkgs.appimageTools.wrapType2 {
      pname = "audacity-4";
      version = "4.0.0";

      src = pkgs.fetchurl {
        url = "https://github.com/audacity/audacity/releases/download/Audacity-4.0.0/audacity-linux-4.0.0-x86_64.AppImage";
        hash = "sha256-dyZjsLQHvkQjIZO4QCzeTaRmXH9uge21tw47FOi5tbQ=";
      };

      extraInstallCommands = ''
        mkdir -p $out/share/applications

        cat > $out/share/applications/audacity-4.desktop <<'EOF'
        [Desktop Entry]
        Name=Audacity 4
        Comment=Audio editor
        Exec=audacity-4
        Icon=audacity
        Terminal=false
        Type=Application
        Categories=AudioVideo;Audio;AudioEditing;
        EOF
      '';
    };
  };
}

