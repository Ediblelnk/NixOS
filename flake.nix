{
  description = "EdibleInk's NixOS flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";
    spicetify-nix.url = "github:Gerg-L/spicetify-nix";
  };

  outputs = {
    nixpkgs,
    spicetify-nix,
    nix-flatpak,
    ...
  } @ inputs: let
    lib = nixpkgs.lib;
    system = "x86_64-linux";
  in {
    nixosConfigurations.framework = lib.nixosSystem {
      inherit system;
      specialArgs = { inherit inputs; };
      modules = [
        spicetify-nix.nixosModules.default
        ./base/.imports.nix
        ./modules/.imports.nix
        ./clients/framework/client.nix
      ];
    };
    nixosConfigurations.turmeric = lib.nixosSystem {
      inherit system;
      specialArgs = { inherit inputs; };
      modules = [
        spicetify-nix.nixosModules.default
        nix-flatpak.nixosModules.nix-flatpak
        ./base/.imports.nix
        ./modules/.imports.nix
        ./clients/turmeric/client.nix
      ];
    };
  };
}
