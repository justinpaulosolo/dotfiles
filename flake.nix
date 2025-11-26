{
  description = "justinsolo's NixOS configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-25.05";
    
    home-manager = {
      url = "github:nix-community/home-manager/release-25.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs @ {
    self,
    nixpkgs,
    home-manager,
    ...
  }: let
    lib = import ./lib {inherit inputs;};
  in {
    # Export the lib so we can use it elsewhere if needed
    inherit lib;

    # NixOS Configurations
    nixosConfigurations = {
      # VMware VM
      vmware-vm = lib.mkNixos {
        system = "x86_64-linux";
        hostname = "vmware-vm";
      };
      
      # Desktop (uncomment when ready to use)
      # desktop = lib.mkNixos {
      #   system = "x86_64-linux";
      #   hostname = "desktop";
      # };
      
      # Laptop (uncomment when ready to use)
      # laptop = lib.mkNixos {
      #   system = "x86_64-linux";
      #   hostname = "laptop";
      # };
      
      # WSL (uncomment when ready to use)
      # wsl = lib.mkNixos {
      #   system = "x86_64-linux";
      #   hostname = "wsl";
      # };
    };
  };
}
