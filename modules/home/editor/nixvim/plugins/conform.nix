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
        yamlfmt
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

        formatters.prettierd.require_cwd = true;

        formatters_by_ft =
          let
            prettierOrBiome = {
              __unkeyed_1 = "prettierd";
              __unkeyed_2 = "biome";
              stop_after_first = true;
            };
          in
          {
            c = [ "clang-format" ];
            cpp = [ "clang-format" ];
            html = prettierOrBiome;
            css = prettierOrBiome;
            javascript = prettierOrBiome;
            javascriptreact = prettierOrBiome;
            typescript = prettierOrBiome;
            typescriptreact = prettierOrBiome;
            nix = [ "nixfmt" ];
            rust = [ "rustfmt" ];
            toml = [ "taplo" ];
            markdown = prettierOrBiome;
            yaml = [ "yamlfmt" ];
            bash = [ "shfmt" ];
            sh = [ "shfmt" ];
            proto = [ "buf" ];
          };
      };
    };
  };
}
