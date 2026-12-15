{
  pkgs,
  lib,
  ...
}: {
  imports = [
    ./modules/language.nix
    ./modules/user.nix
  ];

  nix = {
    package = pkgs.nixVersions.latest;
    extraOptions = ''
      builders-use-substitutes = true
      experimental-features = nix-command flakes
    '';
    settings = {
      substituters = [
        "https://cache.nixos.org/"
        "https://channable-public.cachix.org"
        "https://devenv.cachix.org"
        "https://hyprland.cachix.org"
        "https://nix-community.cachix.org"
        "https://nixpkgs-unfree.cachix.org"
      ];
      trusted-substituters = ["https://hyprland.cachix.org"];
      trusted-public-keys = [
        "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
        "devenv.cachix.org-1:w1cLUi8dv3hnoSPGAuibQv+f9TZLr6cv/Hm9XgU50cw="
        "hyprland.cachix.org-1:a7pgxzMz7+chwVL3/pzj6jIBMioiJM7ypFP8PwtkuGc="
        "minos:wcHt079XZRopdL7wy1aeBjkgE82Vmz1K9n8WpsOgZsY="
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
        "nixpkgs-unfree.cachix.org-1:hqvoInulhbV4nJ9yJOEr+4wxhDV4xq2d1DK7S6Nj6rs="
      ];
      auto-optimise-store = true;
    };
    optimise = {
      automatic = true;
      persistent = true;
    };
  };

  # Virtualization settings
  virtualisation.docker = {
    enable = lib.mkDefault true;
    autoPrune.enable = true;
  };

  fonts = {
    fontDir.enable = true;

    packages = with pkgs; [
      fira-code
      nerd-fonts.fira-code
    ];
  };

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    cifs-utils
    comma
    home-manager
    killall
    lm_sensors
    nano
    pciutils
    wget
    yazi
  ];

  services = {
    # Enable the OpenSSH daemon.
    openssh = {
      enable = true;
      settings = {
        KbdInteractiveAuthentication = false;
        PasswordAuthentication = false;
        PermitRootLogin = "no";
      };
    };

    speechd.enable = false;
  };

  programs = {
    nh = {
      enable = true;

      clean.enable = true;
      clean.extraArgs = "--keep-since 4d --keep 3";

      flake = "/home/sam/programs/nix";
    };

    direnv = {
      enable = true;
      nix-direnv.enable = true;
    };

    nix-ld.enable = true;
    nix-ld.libraries = [
      # Add any missing dynamic libraries for unpackaged programs
      # here, NOT in environment.systemPackages
      #icu
      #ncurses6
    ];
  };
}
