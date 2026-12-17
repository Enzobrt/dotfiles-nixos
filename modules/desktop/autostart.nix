{ ... }: {
  flake.homeModules.autostart = {
    home.file.".config/autostart/" = {
      source = ./autostart;
      recursive = true;
    };
  };
}
