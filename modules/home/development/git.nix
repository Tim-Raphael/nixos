{ ... }:

{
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
        tool = "diffview";
      };
      mergetool = {
        diffview = {
          cmd = ''nvim -c 'execute "DiffviewOpen -- " . fnameescape(argv(0))' -- "$MERGED"'';
          trustExitCode = false;
        };
        keepBackup = false;
      };
      push = {
        default = "current";
      };
      alias = {
        quicksave = "!f(){ git add . && git commit && git push; };f";
        qs = "!f(){ git add . && git commit && git push; };f";
        savepoint = "!f(){ git add . &&  pre-commit && git commit && git push; };f";
        sp = "!f(){ git add . &&  pre-commit && git commit && git push; };f";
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
