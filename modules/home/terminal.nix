{
  config,
  pkgs,
  ...
}:

let
  tmuxStart = pkgs.writeShellScript "tmux-start" ''
    latestSession=""
    latestActivity=-1
    while read -r activity session; do
      if [ "$activity" -gt "$latestActivity" ]; then
        latestActivity="$activity"
        latestSession="$session"
      fi
    done < <(${pkgs.tmux}/bin/tmux list-sessions -F '#{session_activity} #{session_id}' 2>/dev/null)

    if [ -n "$latestSession" ]; then
      exec ${pkgs.tmux}/bin/tmux attach-session -t "$latestSession"
    fi
    exec ${pkgs.tmux}/bin/tmux new-session
  '';

  tmuxWindowName = pkgs.writeShellScript "tmux-window-name" ''
    directory="$1"
    repository=$(${pkgs.git}/bin/git -C "$directory" rev-parse --show-toplevel 2>/dev/null)
    if [ -n "$repository" ]; then
      directory="$repository"
      gitDirectory=$(${pkgs.git}/bin/git -C "$directory" rev-parse --absolute-git-dir)
      commonDirectory=$(${pkgs.git}/bin/git -C "$directory" rev-parse --path-format=absolute --git-common-dir)
      parentDirectory=$(${pkgs.coreutils}/bin/dirname -- "$repository")
      collectionDirectory=$(${pkgs.coreutils}/bin/dirname -- "$parentDirectory")
      if [ "$gitDirectory" != "$commonDirectory" ] || [ "$collectionDirectory" = "$HOME/Workspace/github" ]; then
        directory="$parentDirectory"
      fi
    fi
    ${pkgs.coreutils}/bin/basename -- "$directory"
  '';
in
{
  programs.fish.enable = true;

  programs.zoxide = {
    enable = true;
    enableFishIntegration = true;
  };

  programs.zsh = {
    enable = true;

    dotDir = "${config.xdg.configHome}/zsh";
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    defaultKeymap = "emacs";

    envExtra = ''
      if [[ ! -o interactive ]]; then
        emulate sh
      fi
    '';

    initContent = ''
      bindkey '^[[1;5D' backward-word
      bindkey '^[[1;5C' forward-word
      bindkey '^H' backward-kill-word
      bindkey '^[[127;5u' backward-kill-word
    '';
  };

  programs.starship = {
    enable = true;

    enableZshIntegration = true;
    presets = [ "pure-preset" ];

    settings.character = {
      error_symbol = "[λ](bold red)";
      success_symbol = "[λ](bold green)";
      vimcmd_symbol = "[λ](bold green)";
    };
  };

  stylix.targets.alacritty.enable = true;
  programs.alacritty = {
    enable = true;

    settings = {
      terminal.shell = {
        program = "${tmuxStart}";
      };
      cursor.style = {
        shape = "Block";
        blinking = "Never";
      };
    };
  };

  stylix.targets.tmux.enable = true;
  programs.tmux = {
    enable = true;
    shell = "${pkgs.zsh}/bin/zsh";
    terminal = "tmux-256color";
    mouse = true;
    extraConfig = ''
      set -g status-position top
      set -g automatic-rename on
      set -g allow-rename off
      set -g automatic-rename-format '#(${tmuxWindowName} #{q:pane_current_path})'
      set -as terminal-features ',alacritty:RGB'

      bind-key t new-window -c '#{pane_current_path}'
      bind-key s split-window -v -c '#{pane_current_path}'
      bind-key v split-window -h -c '#{pane_current_path}'
      bind-key h select-pane -L
      bind-key j select-pane -D
      bind-key k select-pane -U
      bind-key l select-pane -R
    '';
  };
}
