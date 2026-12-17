{...}: {
  flake.homeModules.theme = {
    config,
    pkgs,
    colors,
    ...
  }: {
    home.packages = with pkgs; [
      ## Fonts
      nerd-fonts.jetbrains-mono
      jetbrains-mono
      noto-fonts
      noto-fonts-cjk-sans
      noto-fonts-color-emoji

      # Icons
      candy-icons

      # Cursor
      bibata-cursors

      nwg-look
    ];

    # Wallpaper
    dconf.settings."org/gnome/desktop/background" = {
      picture-uri = "file://${./assets/wallpaper.png}";
      picture-uri-dark = "file://${./assets/wallpaper.png}";
      picture-options = "zoom";
    };

    # Profile picture
    home.file.".face".source = ./assets/profile.png;

    gtk = {
      enable = true;

      theme = {
        name = "Tokyonight-Dark-BL";
        package = pkgs.tokyonight-gtk-theme;
      };

      gtk4 = {
        enable = true;
        colorScheme = "dark";
      };

      iconTheme = {
        name = "candy-icons";
        package = pkgs.candy-icons;
      };

      cursorTheme = {
        name = "Bibata-Modern-Classic";
        package = pkgs.bibata-cursors;
        size = 22;
      };

      font = {
        name = "JetBrainsMono NF";
        size = 11;
      };
    };

    qt = {
      enable = true;
      platformTheme.name = "gtk3";

      style = {
        name = "adwaita-dark";
        package = pkgs.adwaita-qt;
      };
    };

    fonts.fontconfig = {
      enable = true;

      defaultFonts = {
        monospace = ["JetBrainsMono NF"];
        sansSerif = ["JetBrainsMono NF"];
      };
    };

    home.sessionVariables = {
      TOKYO_NIGHT_BG = colors.bg;
      TOKYO_NIGHT_BG_DARK = colors.bgDark;
      TOKYO_NIGHT_BG_HIGHLIGHT = colors.bgHighlight;

      TOKYO_NIGHT_FG = colors.fg;
      TOKYO_NIGHT_FG_DARK = colors.fgDark;

      TOKYO_NIGHT_BLUE = colors.blue;
      TOKYO_NIGHT_CYAN = colors.cyan;
      TOKYO_NIGHT_PURPLE = colors.purple;
      TOKYO_NIGHT_MAGENTA = colors.magenta;

      TOKYO_NIGHT_GREEN = colors.green;
      TOKYO_NIGHT_YELLOW = colors.yellow;
      TOKYO_NIGHT_ORANGE = colors.orange;
      TOKYO_NIGHT_RED = colors.red;

      TOKYO_NIGHT_COMMENT = colors.comment;
    };
  };
}
