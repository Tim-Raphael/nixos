{ pkgs, ... }:

{
  imports = [
    ./git.nix
  ];

  home.file.".clang-format".source = (pkgs.formats.yaml { }).generate "clang-format" {
    AllowAllArgumentsOnNextLine = false;
    AllowAllParametersOfDeclarationOnNextLine = false;
    AllowShortFunctionsOnASingleLine = "Empty";
    AllowShortIfStatementsOnASingleLine = "Never";
    AllowShortLoopsOnASingleLine = false;
    BasedOnStyle = "LLVM";
    BinPackArguments = false;
    BinPackParameters = false;
    BreakBeforeBraces = "Attach";
    ColumnLimit = 100;
    ContinuationIndentWidth = 4;
    IndentWidth = 4;
    UseTab = "Never";
  };

  home.packages = with pkgs; [
    # Tools
    postman
    websocat
    dbeaver-bin

    # C
    clang-tools
    gcc
    gdb
    gnumake

    # Python
    python3

    # Rust
    (rust-bin.stable.latest.default.override {
      targets = [
        "wasm32-unknown-unknown"
        "x86_64-unknown-linux-gnu"
      ];
    })
    wasm-pack

    # Web
    nodejs
    pnpm
    typescript
  ];
}
