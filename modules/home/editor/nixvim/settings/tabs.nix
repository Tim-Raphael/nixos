{ ... }:

{
  programs.nixvim = {
    opts.showtabline = 2;

    keymaps = builtins.genList (index: {
      mode = "n";
      key = "<C-w>${toString index}";
      action = "<cmd>tabnext ${toString (index + 1)}<CR>";
      options = {
        silent = true;
        desc = "Go to tab ${toString index}";
      };
    }) 10;

    extraConfigLua = ''
      function _G.tmux_tabline()
        local parts = {}
        local current_tab = vim.api.nvim_get_current_tabpage()

        for index, tab in ipairs(vim.api.nvim_list_tabpages()) do
          local window = vim.api.nvim_tabpage_get_win(tab)
          local buffer = vim.api.nvim_win_get_buf(window)
          local path = vim.api.nvim_buf_get_name(buffer)
          local name = vim.fn.fnamemodify(path, ":t")
          if name == "" then
            name = "[No Name]"
          end
          name = name:gsub("%%", "%%%%")

          local highlight = "%#TabLine#"
          local flag = " "
          if tab == current_tab then
            highlight = "%#TabLineSel#"
            flag = "*"
          end

          local modified = ""
          if vim.bo[buffer].modified then
            modified = "+"
          end

          table.insert(parts, highlight)
          table.insert(parts, "%" .. index .. "T")
          table.insert(parts, " " .. (index - 1) .. ":" .. name .. modified .. flag .. " ")
        end

        table.insert(parts, "%T%#TabLineFill#%=")
        return table.concat(parts)
      end

      vim.opt.tabline = "%!v:lua.tmux_tabline()"
    '';
  };
}
