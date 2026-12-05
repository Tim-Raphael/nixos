{ pkgs, ... }:

{
  imports = [
    ./git.nix
  ];

  home.packages = with pkgs; [
    # Tools
    postman
    websocat
    dbeaver-bin

    # C
    gcc
    gnumake

    # Python
    python3

    # Rust
    rust-bin.stable."1.95.0".default
    wasm-pack

    # Web
    nodejs
    pnpm
    typescript
  ];
}
