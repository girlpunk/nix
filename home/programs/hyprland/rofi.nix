_: {
  imports = [./fonts.nix];

  programs.rofi = {
    enable = true;

    settings = {
      font = "'Fira Code Nerd Font Mono' 12";
      terminal = "kitty";

      modes = [
        "drun"
        "window"
        "windowcd"
        "run"
        "ssh"
        "combi"
        "keys"
        "filebrowser"
        "recursivebrowser"
      ];
    };
  };
}
