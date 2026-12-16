{
  description = "Ahh yes, a flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-26.11";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";

    stylix = {
      url = "github:nix-community/stylix/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    fonts = {
      url = "git+ssh://git@github.com/hemisphere-systems/fonts?ref=main";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    rust-overlay = {
      url = "github:oxalica/rust-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixvim = {
      url = "github:nix-community/nixvim/nixos-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    ocular.url = "git+ssh://git@github.com/hemisphere-systems/ocular";
  };

  outputs =
    { ... }@inputs:
    let
      # The dev shell and its tooling only target the workstation architecture.
      system = "x86_64-linux";
      pkgs = import inputs.nixpkgs { inherit system; };

      hostModules = {
        default = ./hosts/default/configuration.nix;
        work = ./hosts/work/configuration.nix;
        thinkpad = ./hosts/thinkpad/configuration.nix;
        tower = ./hosts/tower/configuration.nix;
        notebook = ./hosts/notebook/configuration.nix;
      };

      mkSystem =
        name: hostPath:
        inputs.nixpkgs.lib.nixosSystem {
          specialArgs = {
            inherit inputs;
          };

          modules = [
            { nix.nixPath = [ "nixpkgs=${inputs.nixpkgs}" ]; }
            {
              nixpkgs = {
                overlays = [
                  (import ./overlays/unstable.nix { inherit inputs; })
                  #(import ./overlays/docker-compose-pin.nix { inherit inputs; })
                  inputs.rust-overlay.overlays.default
                ]
                # The fonts overlay pulls a private hemisphere flake over ssh.
                # Keep it off the default host so it builds without extra auth.
                ++ inputs.nixpkgs.lib.optionals (name != "default") [
                  inputs.fonts.overlays.default
                ];
                config = {
                  allowBroken = true;
                  allowUnfree = true;
                  allowUnsupportedSystem = true;
                  # Required by nheko
                  permittedInsecurePackages = [
                    "olm-3.2.16"
                  ];
                };
              };
            }
            hostPath
          ];
        };
    in
    {
      # Host evaluation needs local hardware or private SSH access.
      nixosConfigurations = inputs.nixpkgs.lib.optionalAttrs (builtins ? currentSystem) (
        builtins.mapAttrs mkSystem hostModules
      );

      formatter.${system} = pkgs.nixfmt;

      devShells.${system}.default = pkgs.mkShell {
        packages = [ pkgs.nixfmt ];
      };
    };
}
