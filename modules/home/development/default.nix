{ pkgs, ... }:

{
  imports = [
    ./git.nix
  ];

  home.file.".clang-format".source = (pkgs.formats.yaml { }).generate "clang-format" {
    BasedOnStyle = "LLVM";
    IndentWidth = 4;
    ContinuationIndentWidth = 4;
    UseTab = "Never";
    ColumnLimit = 100;
    BreakBeforeBraces = "Attach";
    AllowShortFunctionsOnASingleLine = "Empty";
    AllowShortIfStatementsOnASingleLine = "Never";
    AllowShortLoopsOnASingleLine = false;
    BinPackArguments = false;
    BinPackParameters = false;
  };

  home.packages = with pkgs; [
    # Tools
    postman
    websocat
    dbeaver-bin

    # C
    clang-tools
    gcc
    gnumake

    # Python
    python3

    # Rust
    rust-bin.stable.latest.default
    wasm-pack

    # Web
    nodejs
    pnpm
    typescript
  ];
}
