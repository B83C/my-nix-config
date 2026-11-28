{
  description = "Multi-machine NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixos-wsl.url = "github:nix-community/NixOS-WSL/main";
    nixos-wsl.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs =
    { nixpkgs, nixos-wsl, ... }:
    let
      # Every host gets ./common and ./hosts/<name>, plus any extra modules.
      mkHost =
        name: modules:
        nixpkgs.lib.nixosSystem {
          modules = [
            { networking.hostName = name; }
            ./common
            ./hosts/${name}
          ]
          ++ modules;
        };
    in
    {
      nixosConfigurations = {
        wsl = mkHost "wsl" [
          nixos-wsl.nixosModules.default
          ./modules/wsl.nix
        ];

        # Bare metal: add hosts/desktop/{default,hardware-configuration}.nix, then
        # desktop = mkHost "desktop" [ ];
      };
    };
}
