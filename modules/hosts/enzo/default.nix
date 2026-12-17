{
  self,
  inputs,
  ...
}: {
  flake.nixosConfigurations.nixos = inputs.nixpkgs.lib.nixosSystem {
    system = "x86_64-linux";

    modules = [
      self.nixosModules.enzo
    ];
  };

  flake.nixosModules.enzo = {...}: {
    imports = [
      ../../../hosts/enzo/configuration.nix
      inputs.vicinae.nixosModules.default
      inputs.home-manager.nixosModules.default
      self.nixosModules.rtl8852bd
    ];

    nixpkgs.overlays = [
      (final: prev: {
        opencode =
          inputs.opencode.packages.${final.stdenv.hostPlatform.system}.default;
      })

      (final: prev: {
        modrinth-app = final.symlinkJoin {
          name = "modrinth-app";
          paths = [prev.modrinth-app];
          nativeBuildInputs = [final.makeWrapper];

          postBuild = ''
            wrapProgram "$out/bin/ModrinthApp" \
              --set WEBKIT_DISABLE_DMABUF_RENDERER 1 \
              --set WEBKIT_DISABLE_COMPOSITING_MODE 1
          '';
        };
      })
    ];

    environment.systemPackages = [
      inputs.home-manager.packages.x86_64-linux.default
    ];

    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      backupFileExtension = "backup";

      extraSpecialArgs = {
        inherit
          (inputs)
          vicinae
          vicinae-extensions
          openbar-src
          niri
          ;

        inherit inputs self;

        colors = import (self.outPath + "/modules/theme/colors.nix.in");
      };

      users.enzo = self.homeModules.enzo;
    };
  };

  flake.homeModules.enzo = {...}: {
    imports = [
      ## Inputs
      inputs.vicinae.homeManagerModules.default
      inputs.nix-flatpak.homeManagerModules.nix-flatpak

      ## Home manager
      self.homeModules.homeBase

      ## Packages
      self.homeModules.enzoPackages
      self.homeModules.flatpaks

      ## Apps
      self.homeModules.brave
      self.homeModules.vicinae

      # self.homeModules.vesktop

      ## Games
      self.homeModules.dolphin
      self.homeModules.ursina
      self.homeModules.opencode

      ## Desktop
      inputs.niri.homeModules.niri
      self.homeModules.eww
      self.homeModules.gnomeExtensions
      self.homeModules.theme

      ## Terminal
      self.homeModules.neovim
      self.homeModules.emacs
      self.homeModules.ghostty
      self.homeModules.alacritty

      self.homeModules.starship
      self.homeModules.bat
      self.homeModules.fzf
      self.homeModules.btop
      self.homeModules.wofi

      ## Services
      self.homeModules.syncthing
      self.homeModules.kdeconnect
      self.homeModules.gsconnect
      self.homeModules.bash
      self.homeModules.git
      self.homeModules.ssh
      self.homeModules.xdg
      self.homeModules.autostart
      self.homeModules.userServices
      self.homeModules.dconf
    ];
  };
}
