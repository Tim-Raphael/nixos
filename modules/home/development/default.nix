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
    rust-bin.stable.latest.default
    wasm-pack

    # Web
    nodejs
    pnpm
    typescript
  ];
}
