{
  description = "NixOS configurations";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    impermanence.url = "github:nix-community/impermanence";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    disko = {
      url = "github:nix-community/disko/latest";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";
  };

  outputs = { self, nixpkgs, impermanence, home-manager, disko, ... }@inputs:
  let
    mkHost = hostName: nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [ ./hosts/${hostName} ];
    };
  in
  {
    nixosConfigurations = {
      mierin   = mkHost "mierin";
      home-nas = mkHost "home-nas";
      away-nas = mkHost "away-nas";
      isam     = mkHost "isam";
      wow      = mkHost "wow";
      writer   = mkHost "writer";
    };
  };
}
