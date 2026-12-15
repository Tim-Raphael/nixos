{ ... }:

{
  imports = [
    ./blink-cmp.nix
    ./conform.nix
    ./fzf-lua.nix
    ./lsp.nix
    ./oil.nix
    ./treesitter.nix
  ];

  programs.nixvim.plugins = {
    gitsigns.enable = true;
    git-conflict.enable = true;
    grug-far.enable = true;

    indent-blankline = {
      enable = true;
      settings.indent.char = "▏";
      settings.scope = {
        highlight = "IndentBlanklineContextChar";
        char = "▏";
        show_start = false;
        show_end = false;
      };
    };
    indent-o-matic.enable = true;

    lz-n.enable = true;
    #nvim-autopairs.enable = true;
    nvim-surround.enable = true;
  };
}
