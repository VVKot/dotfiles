{
  description = "NixOS configuration of kot";

  inputs = {
    # Specify the source of Home Manager and Nixpkgs.
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    nixos-hardware.url = "github:NixOS/nixos-hardware";
    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    disko = {
      url = "github:nix-community/disko/latest";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    impermanence = {
      url = "github:nix-community/impermanence";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nur = {
      url = "github:nix-community/NUR";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Legacy 26.05 inputs ONLY for Intel Mac
    nixpkgs-intel.url = "github:NixOS/nixpkgs/nixpkgs-26.05-darwin";
    nix-darwin-intel = {
      url = "github:nix-darwin/nix-darwin/nix-darwin-26.05";
      inputs.nixpkgs.follows = "nixpkgs-intel";
    };
    home-manager-intel = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs-intel";
    };
  };

  outputs = {
    self,
    nixpkgs,
    nixos-hardware,
    nix-index-database,
    home-manager,
    disko,
    impermanence,
    nur,
    nix-darwin-intel,
    home-manager-intel,
    ...
  }: {
    nixosConfigurations = {
      future = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./hosts/future/disko.nix
          disko.nixosModules.disko
          impermanence.nixosModules.impermanence

          ./hosts/future/configuration.nix
          nixos-hardware.nixosModules.framework-intel-core-ultra-series1

          nix-index-database.nixosModules.nix-index
          {programs.nix-index-database.comma.enable = true;}
          {
            nixpkgs.overlays = [
              nur.overlays.default
            ];
          }
        ];
        specialArgs = {
          inherit home-manager;
        };
      };
    };

    darwinConfigurations = {
      bigapple = nix-darwin-intel.lib.darwinSystem {
        system = "x86_64-darwin";
        modules = [
          ./hosts/bigapple/configuration.nix
        ];
        specialArgs = {
          inherit self;
          home-manager = home-manager-intel;
        };
      };
    };

    homeManagerModules = {
      home = ./modules/home-manager/home.nix;
      kubernetes-dev = ./modules/home-manager/kubernetes-dev.nix;
      rust-dev = ./modules/home-manager/rust-dev.nix;
      writing = ./modules/home-manager/writing.nix;
    };
  };
}
