{ config, ... }:

{
  programs.nixvim.opts = {
    # Uses indent from previous line
    autoindent = true;
    # Keep indentation shape when creating/reindenting lines
    copyindent = true;
    # Convert tabs into spaces
    expandtab = true;
    # Display tabs as 4 spaces
    tabstop = 4;
    # Use tabstop value for softtabstop
    softtabstop = -1;
    # Use tabstop value for autoindent
    shiftwidth = 0;
    # Disable swapfile (causes conflicts)
    swapfile = false;
    # Enable persistent undo
    undofile = true;
    # Faster completion
    updatetime = 100;
    # Ignore case in search patterns
    ignorecase = true;
    # Enable 24-bit colors
    termguicolors = true;
    termsync = true;
    number = true;
    relativenumber = true;
    # Always show signs (no layout shifting)
    signcolumn = "yes";
    # Scroll offset
    scrolloff = 10;
    #colorcolumn = "81,101";
    wrap = true;
    linebreak = true;
    breakindent = true;
    showbreak = "ͱ";
    # Skip intro message
    shortmess = "ltToOCFI";
    background = if config.stylix.polarity == "dark" then "dark" else "light";
    winborder = "single";
    # Hopefully fixes some issues I had with vimdiff
    diffopt = [
      "internal"
      "filler"
      "closeoff"
      "algorithm:histogram"
      "indent-heuristic"
    ];
  };
}
