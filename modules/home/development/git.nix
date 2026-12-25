{ config, ... }:

{
  programs.delta = {
    enable = true;
    enableGitIntegration = true;
    options = {
      light = config.stylix.polarity == "light";
      side-by-side = true;
    };
  };

  programs.git = {
    enable = true;
    ignores = [
      ".agent/"
    ];
    lfs.enable = true;

    settings = {
      user = {
        name = "Tim-Raphael";
        email = "mail@tim-raphael.dev";
      };
      init = {
        defaultBranch = "main";
      };
      pull = {
        rebase = true;
      };
      core = {
        editor = "nvim";
      };
      merge = {
        tool = "codediff";
      };
      mergetool = {
        keepBackup = false;
        # CodeDiff opens Result after the input panes have jumped to the first change.
        codediff.cmd = ''nvim -c 'lua vim.cmd.CodeDiff("--exit-on-close", "merge", vim.fn.expand("%:p"))' -c "normal! zt" -c syncbind -- "$MERGED"'';
      };
      push = {
        default = "current";
      };
      alias = {
        quicksave = "!f(){ git add . && git commit && git push; };f";
        qs = "!f(){ git add . && git commit && git push; };f";
        savepoint = "!f(){ git add . && nix flake check && git commit && git push; };f";
        sp = "!f(){ git add . && nix flake check && git commit && git push; };f";
      };
    };
    includes = [
      {
        condition = "gitdir:~/Workspace/github/";
        path = "~/Workspace/github/.gitconfig";
      }
      {
        condition = "gitdir:~/Workspace/opentalk/";
        path = "~/Workspace/opentalk/.gitconfig";
      }
    ];
  };
}
