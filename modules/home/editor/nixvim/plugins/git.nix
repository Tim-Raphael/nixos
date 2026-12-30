{
  config,
  lib,
  pkgs,
  ...
}:

let
  colors = config.lib.stylix.colors;

  tint =
    accent: percent:
    let
      channel =
        component:
        let
          background = lib.toInt colors."base00-rgb-${component}";
          foreground = lib.toInt colors."${accent}-rgb-${component}";
          value = builtins.div (background * (100 - percent) + foreground * percent) 100;
        in
        lib.fixedWidthString 2 "0" (lib.toHexString value);
    in
    "#${channel "r"}${channel "g"}${channel "b"}";

  added = tint "base0B";
  removed = tint "base08";

  # Neovim ignores scrollbind for wheel events over an unfocused window.
  wheel = key: scroll: {
    inherit key;
    mode = [
      "n"
      "x"
      "i"
    ];
    options.expr = true;
    action.__raw = ''
      function()
        local target = vim.fn.getmousepos().winid
        if not vim.wo.scrollbind or target == 0 or not vim.wo[target].scrollbind then
          return "${key}"
        end

        local lines = vim.o.mousescroll:match("ver:(%d+)")
        local keys = string.rep("${scroll}", tonumber(lines) or 3)
        if vim.fn.mode() == "i" then
          return "<Cmd>normal! " .. keys .. "<CR>"
        end

        return keys
      end
    '';
  };
in
{
  programs.nixvim.extraPlugins = [
    (pkgs.vimUtils.buildVimPlugin {
      pname = "review.nvim";
      version = "1.14.1";
      src = pkgs.fetchFromGitHub {
        owner = "georgeguimaraes";
        repo = "review.nvim";
        rev = "36de4cb8bc2899a596a55dc3e9dafe2839ebfe5e";
        hash = "sha256-stCl9sFDG5d7ScOVZoDhaWpNymbSkjC822KfzJ2p9M4=";
      };
      dependencies = [ pkgs.vimPlugins.nui-nvim ];
      checkInputs = [ config.programs.nixvim.plugins.codediff.package ];
    })
  ];

  programs.nixvim.extraConfigLua = ''
    require("review").setup({})
  '';

  programs.nixvim.highlight = {
    ReviewNoteLine.bg = tint "base0D" 20;
    ReviewSuggestionLine.bg = tint "base0B" 20;
    ReviewIssueLine.bg = tint "base0A" 20;
    ReviewPraiseLine.bg = tint "base0E" 20;
  };

  programs.nixvim.keymaps = [
    {
      mode = "n";
      key = "<leader>Rr";
      action = "<cmd>Review<cr>";
      options.desc = "Review working tree";
    }
    {
      mode = "n";
      key = "<leader>Rc";
      action = "<cmd>Review commits<cr>";
      options.desc = "Review commits";
    }
    {
      mode = "n";
      key = "<leader>Rb";
      action = "<cmd>Review branch<cr>";
      options.desc = "Review branch";
    }
    {
      mode = [
        "n"
        "v"
      ];
      key = "<leader>Rn";
      action = ":Review note<cr>";
      options.desc = "Add review note";
    }
    {
      mode = "n";
      key = "<leader>Re";
      action = "<cmd>Review edit<cr>";
      options.desc = "Edit review comment";
    }
    {
      mode = "n";
      key = "<leader>Rd";
      action = "<cmd>Review delete<cr>";
      options.desc = "Delete review comment";
    }
    {
      mode = "n";
      key = "<leader>Rx";
      action = "<cmd>Review export<cr>";
      options.desc = "Export review";
    }
    (wheel "<ScrollWheelUp>" "<C-y>")
    (wheel "<ScrollWheelDown>" "<C-e>")
  ];

  programs.nixvim.plugins = {
    codediff = {
      enable = true;
      # CodeDiff binds input-only actions in the result pane too.
      package = pkgs.vimPlugins.codediff-nvim.overrideAttrs (old: {
        postPatch = (old.postPatch or "") + ''
          substituteInPlace lua/codediff/ui/conflict/keymaps.lua \
            --replace-fail 'local RESULT_ONLY_ACTIONS = {' 'local RESULT_ONLY_ACTIONS = {
              { key = "accept_current", fn = resolution.diffget_current, desc = "Accept ours" },
              { key = "accept_incoming", fn = resolution.diffget_incoming, desc = "Accept theirs" },'
        '';
      });
      settings.explorer = {
        view_mode = "tree";
        flatten_dirs = false;
      };
      settings.history.view_mode = "tree";
      settings.highlights = {
        line_insert = added 20;
        line_delete = removed 20;
        char_insert = added 45;
        char_delete = removed 45;
      };
    };
    gitsigns.enable = true;
  };
}
