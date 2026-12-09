{ pkgs, lib, ... }:

{
  programs.nixvim = {
    extraPackages = lib.mkAfter (
      with pkgs;
      [
        clang-tools
        biome
        prettierd
        nixfmt
        taplo
        shfmt
        buf
        # Optional but useful for dictionary/spell completion docs.
        wordnet
        #yamlfmt
        (rust-bin.selectLatestNightlyWith (
          toolchain:
          toolchain.default.override {
            extensions = [ "rustfmt" ];
          }
        ))
      ]
    );

    plugins.conform-nvim = {
      enable = true;

      settings = {
        notify_on_error = false;

        format_on_save = {
          lspFallback = false;
          timeoutMs = 500;
        };

        formatters_by_ft = {
          c = [ "clang-format" ];
          cpp = [ "clang-format" ];
          html = [ "biome" ];
          css = [ "biome" ];
          javascript = [ "biome" ];
          javascriptreact = [ "biome" ];
          #typescript = [ "biome" ]; # Work
          #typescriptreact = [ "biome" ]; # Work
          typescript = [ "prettierd" ]; # Work
          typescriptreact = [ "prettierd" ]; # Work
          nix = [ "nixfmt" ];
          rust = [ "rustfmt" ];
          toml = [ "taplo" ];
          markdown = [ "biome" ];
          yaml = [ "yamlfmt" ];
          bash = [ "shfmt" ];
          sh = [ "shfmt" ];
          proto = [ "buf" ];
        };
      };
    };
  };
}
