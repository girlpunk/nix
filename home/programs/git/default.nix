{
  config,
  pkgs,
  lib,
  ...
}: let
  gitSettings = lib.mkMerge [
    {
      branch.autoSetupRebase = "always";
      checkout.defaultRemote = "origin";
      color.ui = true;

      core = {
        askPass = ""; # needs to be empty to use terminal for ask pass
        conflictStyle = "diff3";
      };

      credential = {
        helper = "store"; # want to make this more secure

        "https://dev.azure.com" = {
          useHttpPath = true;
        };
      };

      init.defaultBranch = "main";

      merge = {
        conflictStyle = "diff3";
        mergiraf = {
          name = "mergiraf";
          driver = "${lib.getExe pkgs.mergiraf} merge --git %O %A %B -s %S -x %X -y %Y -p %P -l %L";
        };
      };

      pager.branch = false;

      pull = {
        rebase = true;
        ff = "only";
      };

      push = {
        autoSetupRemote = true;
        default = "tracking";
      };

      submodule.recurse = "true";
    }
    (
      lib.mkIf (!config.defaultGit.work)
      {
        # Home-specific config
        commit.gpgsign = true;
      }
    )
  ];

  gitConfig = lib.mkMerge [
    {
      # Shared config
      enable = true;
      package = pkgs.gitFull;
      settings = gitSettings;

      attributes = [
        "* merge=mergiraf"
      ];

      lfs.enable = true;

      maintenance = {
        enable = true;
      };
    }
    (
      lib.mkIf (!config.defaultGit.work)
      {
        # Home config
        settings.user = {
          name = "Foxocube";
          email = "git@foxocube.xyz";
        };

        signing = {
          format = "ssh";
          key = "key::ecdsa-sha2-nistp384 AAAAE2VjZHNhLXNoYTItbmlzdHAzODQAAAAIbmlzdHAzODQAAABhBBJwaqSg/PLD3nAdAx4SFlNWdqHxVlqAIkV8YfKRWkZfI4shWI7PMg+1cwgWdI/+bZK2sYB9hsTeys4xtkuFtQF1qBGVXtgSphnP4x8NuQEP61FKsJZufnTXs6HI3VPjKg== sam@argon github 2027";
          signByDefault = true;
        };

        #maintenance.repositories = ["~/programs/*"];
      }
    )
  ];
in {
  options = {
    defaultGit = {
      work = lib.mkEnableOption "Work Git configuration";
    };
  };

  # work.nix is imported from home/machines/work/default.nix

  config = {
    programs = {
      git = gitConfig;

      gh = {
        enable = true;
        gitCredentialHelper = {
          enable = true;
        };
        settings.git_protocol = "ssh";
      };

      mergiraf = {
        enable = true;
        enableGitIntegration = true;
      };

      difftastic = {
        enable = true;
        git.enable = true;
        git.mode = "both";
      };
    };
  };
}
