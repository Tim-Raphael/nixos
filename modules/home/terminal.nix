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
    autosuggestion.strategy = [
      "history"
      "completion"
    ];
    syntaxHighlighting.enable = true;
    defaultKeymap = "emacs";

    envExtra = ''
      if [[ ! -o interactive ]]; then
        emulate sh
      fi
    '';

    initContent = ''
      zmodload zsh/complist
      zstyle ':completion:*' menu select
      zstyle ':completion:*' matcher-list ''' 'm:{a-zA-Z}={A-Za-z}'

      autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
      zle -N up-line-or-beginning-search
      zle -N down-line-or-beginning-search

      bindkey '^[[A' up-line-or-beginning-search
      bindkey '^[[B' down-line-or-beginning-search
      if [[ -n "''${terminfo[kcuu1]}" ]]; then
        bindkey "''${terminfo[kcuu1]}" up-line-or-beginning-search
      fi
      if [[ -n "''${terminfo[kcud1]}" ]]; then
        bindkey "''${terminfo[kcud1]}" down-line-or-beginning-search
      fi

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
    shell = "${pkgs.fish}/bin/fish";
    terminal = "tmux-256color";
    mouse = true;
    keyMode = "vi";
    extraConfig = ''
      set -g base-index 1
      set -g status-position top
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
