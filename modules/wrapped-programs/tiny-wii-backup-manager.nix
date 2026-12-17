{ ... }: {
  perSystem = { pkgs, ... }: {
    packages.tiny-wii-backup-manager =
      pkgs.appimageTools.wrapType2 {
        pname = "tinywii-backup-manager";
        version = "6.0.8";

        src = pkgs.fetchurl {
          url = "https://github.com/mq1/TinyWiiBackupManager/releases/download/v6.0.8/TinyWiiBackupManager-v6.0.8-linux-x86_64.AppImage";
          hash = "sha256-vwsghjm2r8FhKjSyxBg//AN12O7qwLZ5uNu/ndl0WCo=";
        };

        extraPkgs = pkgs: with pkgs; [
          zenity
        ];

        extraEnv = {
          TWBM_DISABLE_UPDATES = "1";
        };

        extraInstallCommands = ''
          mkdir -p $out/share/applications

          cat > $out/share/applications/tinywii.desktop <<'EOF'
          [Desktop Entry]
          Name=Tiny Wii Backup Manager
          Comment=Tiny Wii Backup Manager
          Exec=tinywii-backup-manager
          Icon=applications-games
          Terminal=false
          Type=Application
          Categories=Game;Emulator;
          EOF
        '';
      };
  };
}

