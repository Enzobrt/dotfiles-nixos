{ ... }: {
  flake.homeModules.ursina = { pkgs, lib, ... }:
    let
      libs = with pkgs; [
        alsa-lib
        libglvnd
        mesa
        libxkbcommon
        libpulseaudio
        udev
        libx11
        libxext
        libxcursor
        libxinerama
        libxi
        libxrandr
        stdenv.cc.cc.lib
      ];

      venvDir = ".local/share/ursina-env";

      requirements = pkgs.writeText "ursina-requirements.txt" ''
        ursina
        pygame-ce
      '';

      ursina = pkgs.writeShellApplication {
        name = "ursina";
        runtimeInputs = [ pkgs.python313 ];
        text = ''
          export LD_LIBRARY_PATH="${lib.makeLibraryPath libs}''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
          exec "$HOME/${venvDir}/bin/python" "$@"
        '';
      };
    in {
      home.packages = [ ursina ];

      home.activation.ursinaEnv = lib.hm.dag.entryAfter [ "installPackages" ] ''
        target="$HOME/${venvDir}"
        stamp="$target/.requirements"
        wanted=$(sha256sum < "${requirements}" | cut -d' ' -f1)
        current=$(cat "$stamp" 2>/dev/null || true)

        if [ ! -x "$target/bin/python" ] || [ "$wanted" != "$current" ]; then
          echo "Instalando Ursina y pygame-ce en el venv (solo si cambian los requisitos)..."
          export PATH=${lib.makeBinPath [ pkgs.python313 pkgs.gcc pkgs.cmake pkgs.ninja ]}
          ${pkgs.python313}/bin/python3 -m venv "$target"
          "$target/bin/pip" install --quiet --upgrade pip
          "$target/bin/pip" install --quiet --upgrade -r "${requirements}"
          printf '%s' "$wanted" > "$stamp"
        fi
      '';
    };
}
