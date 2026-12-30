{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-26.11";
    home-manager.url = "github:nix-community/home-manager/release-26.11";
  };

  outputs =
    inputs@{ nixpkgs, home-manager, ... }:
    {
      homeConfigurations.rafay = home-manager.lib.homeManagerConfiguration {
        pkgs = nixpkgs.legacyPackages.x86_64-linux;
        extraSpecialArgs = { inherit inputs; };
        modules = [ ./home.nix ];
      };
    };
}
