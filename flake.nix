{
  description = "NixOS flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    catppuccin.url = "github:catppuccin/nix";

    walker.url = "github:abenz1267/walker";
    elephant.url = "github:abenz1267/elephant";

    qylock.url = "github:Darkkal44/qylock";
  };

  outputs =
    { self, nixpkgs, home-manager, qylock, ... }@inputs: {
      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
            qylock.nixosModules.default

            ./configuration.nix

            home-manager.nixosModules.home-manager
            {
                home-manager.useGlobalPkgs = true;
                home-manager.useUserPackages = true;

                home-manager.extraSpecialArgs = { inherit inputs; };

                home-manager.sharedModules = [
                    inputs.walker.homeManagerModules.default
                    inputs.catppuccin.homeModules.default
                ];

                home-manager.users.plut00 = import ./home.nix;
            }
        ];

      };
    };
}
