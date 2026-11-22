{
  description = "Flake for my home-manager and computer configurations";

  inputs = {
    # Nixpkgs
    nixpkgs = {
      url = "github:NixOS/nixpkgs/nixos-unstable";
    };



    # Nix minecraft
    nix-minecraft.url = "github:Infinidoge/nix-minecraft";

    # dgop
    dgop = {
      url = "github:AvengeMedia/dgop";
    };

    # Quickshell
    quickshell = {

    url = "github:quickshell-mirror/quickshell";
    inputs.nixpkgs.follows = "nixpkgs";

    };

    # Zen
    zen-browser = {
      url = "github:youwen5/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Dms
    dms = {
      url = "github:AvengeMedia/DankMaterialShell/stable"; # Use 'stable' branch
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Home manager
    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # import-tree
    import-tree = {
      url = "github:vic/import-tree";
    };

    # wrappers
    wrappers = {
      url = "github:BirdeeHub/nix-wrapper-modules";
    
      inputs = {
        nixpkgs = {
          follows = "nixpkgs";
        };
      };
    };

    # flake-parts
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
    };
  };

  outputs = inputs: inputs.flake-parts.lib.mkFlake { inherit inputs; } ({ withSystem, ... }: {
    systems = [ "x86_64-linux" ]; 
    imports = [
    inputs.home-manager.flakeModules.home-manager
    inputs.wrappers.flakeModules.wrappers

    (inputs.import-tree ./modules)
    ];

  });
}

