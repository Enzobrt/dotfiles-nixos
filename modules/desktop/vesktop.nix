{ ... }: {
  flake.homeModules.vesktop = { ... }: {
    home.file.".config/vesktop/".source = ./vesktop;
  };
}
