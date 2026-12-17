{ ... }: {
  flake.homeModules.btop = {
    programs.btop = {
      enable = true;

      settings = {
        color_theme = "TTY";
        vim_keys = true;
      };
    };
  };
}
