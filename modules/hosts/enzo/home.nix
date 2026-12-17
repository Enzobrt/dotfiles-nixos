{ ... }: {
  flake.homeModules.homeBase = { ... }: {
    home.username = "enzo";
    home.homeDirectory = "/home/enzo";
    home.stateVersion = "26.05";

    programs.home-manager.enable = true;
  };
}
