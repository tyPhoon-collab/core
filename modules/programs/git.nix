{
  config,
  lib,
  pkgs,
  ...
}:
{
  programs = {
    git = {
      enable = true;
      lfs.enable = true;
      settings = {
        user =
          lib.optionalAttrs (config.core.identity.name != null) {
            name = config.core.identity.name;
          }
          // lib.optionalAttrs (config.core.identity.email != null) {
            email = config.core.identity.email;
          };
        init.defaultBranch = "main";
        pull.rebase = true;
        push.autoSetupRemote = true;
        merge.conflictStyle = "zdiff3";
        merge.ff = "only";
        url."git@github.com:".insteadOf = "https://github.com/";
      };
    };

    delta = {
      enable = true;
      enableGitIntegration = true;
      options = {
        dark = true;
        syntax-theme = "gruvbox-dark";
        line-numbers = true;
      };
    };

    lazygit = {
      enable = true;
      settings = {
        promptToReturnFromSubprocess = false;
        customCommands = [
          {
            key = "<c-t>";
            context = "files";
            command = "leaf diff";
            description = "Review all changes with Leaf";
            output = "terminal";
          }
          {
            key = "<c-t>";
            context = "commits, commitFiles";
            command = "leaf diff {{.SelectedCommit.Hash}}^..{{.SelectedCommit.Hash}}";
            description = "Review commit with Leaf";
            output = "terminal";
          }
        ];
        os.editPreset = "nvim";
        git = {
          diffRenderers = [
            {
              name = "delta";
              command = "${lib.getExe config.programs.delta.package} --no-gitconfig --dark --syntax-theme=gruvbox-dark --paging=never --hyperlinks --hyperlinks-file-link-format=\"lazygit-edit://{path}:{line}\"";
            }
            {
              name = "difftastic";
              type = "extDiff";
              command = "${lib.getExe pkgs.difftastic} --color=always --display=inline";
            }
          ];
        };
      };
    };

    gh = {
      enable = true;
      settings.git_protocol = "ssh";
    };
  };
}
