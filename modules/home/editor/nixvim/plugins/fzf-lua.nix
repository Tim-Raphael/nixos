{ lib, ... }:
{
  programs.nixvim = {
    dependencies = {
      ripgrep.enable = true;
      fd.enable = true;
    };

    extraConfigLua = ''
      require('fzf-lua').register_ui_select()

      -- Global so the diagnostics keymaps can reach it
      function _G.diagnostic_namespaces_without_typos()
        local namespaces = {}
        for namespace, info in pairs(vim.diagnostic.get_namespaces()) do
          local is_typos = info.name:match("^nvim%.lsp%.typos_lsp%.") ~= nil
          if not is_typos then
            table.insert(namespaces, namespace)
          end
        end
        return namespaces
      end
    '';

    plugins.fzf-lua = {
      enable = true;

      settings = {
        # The "border-fused" profile adds a title to every picker, which can only
        # be removed by skipping the profile and loading just its window options
        __unkeyed_profile = lib.mkForce false;
        winopts.__raw = ''
          vim.tbl_deep_extend(
            "force",
            require("fzf-lua.utils").load_profiles("border-fused", 1).winopts,
            {
              fullscreen = true,
              preview = { scrollbar = false },
            }
          )
        '';

        # Without highlight-derived colors fzf uses its dark default palette
        fzf_colors = {
          __unkeyed_derive = true;
          # "-1" resolves to the terminal default instead of the window background
          "bg+" = [
            "bg"
            "FzfLuaFzfNormal"
          ];
          gutter = [
            "bg"
            "FzfLuaFzfNormal"
          ];
        };

        fzf_opts = {
          "--pointer" = ">";
          "--gutter" = " ";
          "--no-scrollbar" = true;
        };

        # Live pickers color the query with a hardcoded PaleVioletRed1
        hls = {
          live_prompt = "Normal";
          live_sym = "Normal";
        };

        # The previewer resolves every action up front, which makes tsserver fail
        # on extract refactors that only resolve for an explicit selection
        lsp.code_actions.previewer = false;

        defaults = {
          headers = false;
          cwd_prompt = false;
          prompt = "";
        };
      };

      keymaps = {
        "<leader>'" = {
          action = "resume";
          options.desc = "Continue Search";
        };

        "<leader>F" = {
          action = "files";
          options.desc = "Find Files in Current Directory";
        };

        "<leader>g" = {
          action = "git_status";
          options.desc = "Changed Files";
        };

        "<leader>b" = {
          action = "buffers";
          options.desc = "Buffers";
        };

        "<leader>j" = {
          action = "jumps";
          options.desc = "Jumplist";
        };

        "<leader>S" = {
          action = "lsp_live_workspace_symbols";
          options.desc = "Workspace Symbol Search";
        };

        "<leader>s" = {
          action = "lsp_document_symbols";
          options.desc = "Document Symbols";
        };

        "<leader>?" = {
          action = "commands";
          options.desc = "Command Palette";
        };

        "gd" = {
          action = "lsp_definitions";
          options.desc = "Go to definition";
        };

        "gr" = {
          action = "lsp_references";
          options.desc = "Go to references";
        };

        "gi" = {
          action = "lsp_implementations";
          options.desc = "Go to implementations";
        };

        "gt" = {
          action = "lsp_typedefs";
          options.desc = "Go to type definitions";
        };
      };
    };

    keymaps = [
      {
        mode = "n";
        key = "<leader>f";
        action.__raw = ''
          function()
            require('fzf-lua').files({ cwd = vim.fn.getcwd() })
          end
        '';
        options.desc = "Find Files in Current Directory";
      }
      {
        mode = "n";
        key = "<leader>/";
        action.__raw = ''
          function()
            require('fzf-lua').live_grep({ cwd = vim.fn.getcwd() })
          end
        '';
        options.desc = "Grep in Current Directory";
      }
      {
        mode = "n";
        key = "<leader>d";
        action.__raw = ''
          function()
            require('fzf-lua').diagnostics_document({
              namespace = diagnostic_namespaces_without_typos(),
            })
          end
        '';
        options.desc = "Document Diagnostics";
      }
      {
        mode = "n";
        key = "<leader>D";
        action.__raw = ''
          function()
            require('fzf-lua').diagnostics_workspace({
              namespace = diagnostic_namespaces_without_typos(),
            })
          end
        '';
        options.desc = "Diagnostics";
      }
    ];
  };
}
