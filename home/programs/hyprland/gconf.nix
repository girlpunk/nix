{config, ...}: {
  ## Gnome themes
  gtk = {
    enable = true;
    theme.name = "adwaita-dark";
    cursorTheme.name = "Adwaita";
    cursorTheme.size = 16;
    #iconTheme.name = "Breeze";
    iconTheme = {
      #package = pkgs.hicolor-icon-theme;
      name = "hicolor";
    };
  };

  gtk.gtk4.theme = config.gtk.theme;

  dconf.settings = {
    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
    };
  };

  qt = {
    enable = true;
    style.name = "adwaita-dark";
  };
}
