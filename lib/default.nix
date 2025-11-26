{inputs}: let
  inherit (inputs) home-manager nixpkgs;
in {
  # Helper function to create NixOS configurations
  mkNixos = {
    system,
    hostname,
    username ? "justinsolo",
  }:
    nixpkgs.lib.nixosSystem {
      inherit system;
      specialArgs = {inherit inputs;};
      modules = [
        ../hosts/${hostname}/configuration.nix
        
        home-manager.nixosModules.home-manager
        {
          home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            backupFileExtension = "backup";
            users.${username} = import ../home/${username}.nix;
            extraSpecialArgs = {inherit inputs;};
          };
        }
      ];
    };
}
