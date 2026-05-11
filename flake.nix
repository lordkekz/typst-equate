{
  description = "Typst Equate (Fork by lordkekz)";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";

    # The list of supported systems.
    systems.url = "github:nix-systems/default-linux";
  };

  outputs = inputs @ {...}:
    inputs.flake-parts.lib.mkFlake {inherit inputs;} {
      imports = [];
      systems = import inputs.systems;

      perSystem = {
        config,
        self',
        inputs',
        pkgs,
        system,
        ...
      }: let
        lib = pkgs.lib;
      in {
        _module.args.pkgs = import inputs.nixpkgs {
          inherit system;
          overlays = [];
          config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [];
        };

        packages.typstPackage = pkgs.callPackage ./typstPackage.nix { };

        formatter = pkgs.alejandra;
      };
      flake = { };
    };
}
