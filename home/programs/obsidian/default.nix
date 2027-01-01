{pkgs, ...}: {
  programs.obsidian = {
    enable = true;

    vaults."Documents/Obsidian" = {
      enable = true;
    };

    defaultSettings = {
      communityPlugins = with pkgs.obsidianPlugins; [
        #meld-encrypt
        #obsidian-kanban
        #obsidian-latex-suite
        obsidian-better-command-palette
        calendar
        recent-files-obsidian
        obsidian-livesync
        obsidian-style-settings
#        tasknotes
        taskforge
        obsidian-tracker
      ];

      themes = with pkgs.obsidianThemes; [ things ];

      appearance = {
        showViewHeader = true;
        showRibbon = true;
        monospaceFontFamily = "Fira Code";
        nativeMenus = false;
        autoFullScreen = true;
        cssTheme = "Things";
        accentColor = "#803c77";
        enabledCssSnippets = [];
      };

      #corePlugins.sync.enable = false;
    };
  };
}
