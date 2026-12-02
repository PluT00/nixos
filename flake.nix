{
  description = "NixOS flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    stylix = {
      url = "github:nix-community/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    walker.url = "github:abenz1267/walker";
    elephant.url = "github:abenz1267/elephant";

    qylock.url = "github:Darkkal44/qylock";
  };

  outputs =
    {
      self,
      nixpkgs,
      stylix,
      home-manager,
      qylock,
      ...
    }@inputs:
    {
      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          qylock.nixosModules.default

          ./hosts/desktop

          home-manager.nixosModules.home-manager
          stylix.nixosModules.stylix
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;

            home-manager.backupFileExtension = "bak";
            home-manager.overwriteBackup = true;

            home-manager.extraSpecialArgs = { inherit inputs; };

            home-manager.sharedModules = [
              inputs.walker.homeManagerModules.default
            ];

            home-manager.users.plut00 = import ./users/plut00;
          }
        ];

      };
    };
}
