{ self, ... }: {
  flake.homeModules.enzoPackages =
    import (self.outPath + "/hosts/enzo/packages.nix");
}
