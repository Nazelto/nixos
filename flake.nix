{
  description = "NixOS flake with Home Manager";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    niri = {
      url = "github:myume/niri-flake/blur";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixos-plymouth = {
      url = "github:BeatLink/nixos-plymouth";
    };
    grub2-themes = {
      url = "github:vinceliuice/grub2-themes";
    };
    noctalia = {
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    niri-glass = {
      url = "github:zaroutt/niri-glass";
    };
    v-analyzer = {
      url = "path:./flake/v-analyzer";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      niri,
      noctalia,
      nixos-plymouth,
      home-manager,
      grub2-themes,
      niri-glass,
      v-analyzer,
      ...
    }:
    let
      system = "x86_64-linux";
      hostname = "nixos";
      username = "nixos";
    in
    {
      nixosConfigurations.${hostname} = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = {
          inherit inputs;
        };
        modules = [
          ./configuration.nix
          grub2-themes.nixosModules.default
          nixos-plymouth.nixosModules.default
          niri-glass.nixosModules.default
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = {
              inherit inputs;
            };
            home-manager.sharedModules = [
              inputs.niri.homeModules.niri
              inputs.noctalia.homeModules.default
              inputs.v-analyzer.homeModules.default
            ];
            home-manager.users.${username} = import ./home.nix;
          }
        ];
      };
    };
}
