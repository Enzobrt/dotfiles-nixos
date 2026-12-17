{ ... }: {
  flake.homeModules.bat = {
    programs.bat = {
      enable = true;
      config.theme = "tokyo-night";
    };
  };
}
