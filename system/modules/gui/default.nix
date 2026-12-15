{
  pkgs,
  lib,
  ...
}: {
  environment.systemPackages = with pkgs; [
    corefonts
    kitty
  ];

  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  programs = {
    hyprland = {
      enable = true;
      #withUWSM = true;
    };

    uwsm = {
      enable = false;
      waylandCompositors = {
        hyprland = {
          prettyName = "Hyprland";
          comment = "Hyprland compositor managed by UWSM";
          binPath = lib.getExe' pkgs.hyprland "start-hyprland";
        };
      };
    };

    #firefox = {
    #  enable = true;
    #  wrapperConfig = {
    #    speechSynthesisSupport = false;
    #    #pipewireSupport = true;
    #  };
    #};

    iio-hyprland.enable = true;
  };

  boot.plymouth = {
    enable = true;
    font = "${pkgs.nerd-fonts.fira-code}/share/fonts/truetype/NerdFonts/FiraCode/FiraCodeNerdFont-Regular.ttf";
    logo = "${pkgs.nixos-icons}/share/icons/hicolor/128x128/apps/nix-snowflake.png";
  };

  services = {
    geoclue2.enable = true;

    displayManager.regreet = {
      enable = true;
    };
  };

  qt = {
    enable = true;
    platformTheme = "gnome";
    style = "adwaita-dark";
  };
}
