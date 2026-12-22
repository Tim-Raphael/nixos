{ config, lib, ... }:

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
in
{
  programs.nixvim.highlight = {
    DiffAdd.bg = added 20;
    DiffDelete.bg = removed 20;
    DiffChange.link = "DiffAdd";
    DiffText.bg = removed 45;
    DiffTextAdd.bg = added 45;
  };

  programs.nixvim.plugins = {
    diffview = {
      enable = true;
      settings = {
        view.merge_tool.layout = "diff3_mixed";
        hooks.diff_buf_win_enter.__raw = ''
          function(_, win, ctx)
            if vim.startswith(ctx.layout_name, "diff2") then
              local line = "DiffAdd"
              local text = "DiffTextAdd"
              if ctx.symbol == "a" then
                line = "DiffDelete"
                text = "DiffText"
              end

              vim.wo[win].winhighlight = table.concat({
                "DiffAdd:" .. line,
                "DiffChange:" .. line,
                "DiffText:" .. text,
                "DiffTextAdd:" .. text,
                "DiffDelete:DiffviewDiffDeleteDim",
              }, ",")
              return
            end

            if ctx.layout_name ~= "diff3_mixed" then
              return
            end

            local labels = { a = "Local", b = "Merged", c = "Remote" }
            vim.wo[win].winbar = labels[ctx.symbol]
            if ctx.symbol ~= "b" then
              return
            end

            vim.schedule(function()
              local view = require("diffview.lib").get_current_view()
              if not view or not vim.api.nvim_win_is_valid(win) or view.cur_layout.b.id ~= win then
                return
              end

              local layout = view.cur_layout
              view.panel:close()
              local localWin = layout.a.id
              local remoteWin = layout.c.id
              local left = vim.api.nvim_win_get_position(localWin)[2]
              local right = vim.api.nvim_win_get_position(remoteWin)[2]
              if left < right then
                vim.api.nvim_win_call(localWin, function()
                  vim.cmd("wincmd x")
                end)
              end

              vim.api.nvim_win_set_width(remoteWin, math.floor(vim.o.columns / 2))
              vim.api.nvim_win_set_height(win, math.floor(vim.o.lines / 3))
              vim.api.nvim_set_current_win(win)
            end)
          end
        '';
      };
    };
    gitsigns.enable = true;
  };
}
