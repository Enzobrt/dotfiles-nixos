{ ... }: {
  flake.homeModules.dolphin = { config, lib, ... }:
    let
      rrBase = "/home/enzo/Documents/Games/roms/wii";
      rrConfigDir = rrBase + "/Config";
      homeDir = config.home.homeDirectory;
      profileDir = homeDir + "/.config/dolphin-emu/Profiles/Wiimote";
      marioKartProfile = profileDir + "/mario-kart.ini";
    in {
      home.activation.dolphinRetroRewindController = lib.mkAfter ''
        # Dolphin replaces a symlinked Config dir with a fresh default one; ensure a real dir.
        if [ -L "${rrConfigDir}" ]; then
          rm -f "${rrConfigDir}"
        fi
        mkdir -p "${rrConfigDir}/Profiles/Wiimote"

        if [ -f "${marioKartProfile}" ]; then
          {
            printf '[Wiimote1]\n'
            sed '1d' "${marioKartProfile}"
            printf '\n[Wiimote2]\nDevice = XInput2/0/Virtual core pointer\n\n[Wiimote3]\nDevice = XInput2/0/Virtual core pointer\n\n[Wiimote4]\nDevice = XInput2/0/Virtual core pointer\n\n[BalanceBoard]\nDevice = XInput2/0/Virtual core pointer\n'
          } > "${rrConfigDir}/WiimoteNew.ini"

          cp -f "${marioKartProfile}" "${rrConfigDir}/Profiles/Wiimote/mario-kart.ini"
          rm -f "${rrConfigDir}/Profiles/Wiimote/wii-controller.ini"
          echo "dolphin: wrote mario-kart controller config for Retro Rewind"
        else
          echo "dolphin: WARNING ${marioKartProfile} not found; keeping existing RR controller config"
        fi
      '';
    };
}
