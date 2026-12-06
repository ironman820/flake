{
  description = "Description for the project";

  inputs = {
    bonafides-themes = {
      flake = false;
      url = "github:l4ki/bonafides-plasma-themes";
    };
    copyparty = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:9001/copyparty";
    };
    # cosmic-manager = {
    #   url = "github:HeitorAugustoLN/cosmic-manager";
    #   inputs = {
    #     flake-parts.follows = "flake-parts";
    #     home-manager.follows = "home-manager";
    #     nixpkgs.follows = "nixpkgs";
    #   };
    # };
    deploy-rs = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:serokell/deploy-rs";
    };
    disko = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:nix-community/disko";
    };
    flake-parts.url = "github:hercules-ci/flake-parts";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    import-tree.url = "github:vic/import-tree";
    # kineticwe = {
    #   url = "gitlab:theblackdon/kineticwe";
    #   inputs = {
    #     nixpkgs.follows = "nixpkgs";
    #     noctalia.follows = "noctalia";
    #   };
    # };
    # niri = {
    #   url = "github:epireyn/niri-flake";
    #   inputs = {
    #     nixpkgs.follows = "nixpkgs";
    #     nixpkgs-stable.follows = "nixpkgs-stable";
    #   };
    # };
    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";
    nix-topology = {
      url = "github:oddlama/nix-topology";
      inputs = {
        flake-parts.follows = "flake-parts";
        nixpkgs.follows = "nixpkgs";
      };
    };
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    # openssh v9
    nixpkgs-openssh.url = "github:nixos/nixpkgs/0858160";
    # PHP 7.2.29
    nixpkgs-php.url = "github:nixos/nixpkgs/53951c0";
    nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-26.05";
    nixvim = {
      url = "github:nix-community/nixvim";
      inputs.flake-parts.follows = "flake-parts";
    };
    # Keep Noctalia using it's own nixpkgs. This allows cache usage.
    # noctalia.url = "github:noctalia-dev/noctalia/cachix";
    # noctalia-greeter = {
    #   url = "github:noctalia-dev/noctalia-greeter";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };
    plasma-manager = {
      inputs = {
        nixpkgs.follows = "nixpkgs";
        home-manager.follows = "home-manager";
      };
      url = "github:nix-community/plasma-manager";
    };
    plasma-tokyo-night = {
      flake = false;
      url = "github:Jayy-Dev/Plasma-Tokyo-Night/plasma-6";
    };
    # qtile = {
    #   inputs.nixpkgs.follows = "nixpkgs";
    #   url = "github:qtile/qtile";
    # };
    # qtile-extras = {
    #   url = "github:elparaguayo/qtile-extras";
    #   flake = false;
    # };
    # snowfall-flake = {
    #   url = "github:snowfallorg/flake";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };
    sops-nix = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:mic92/sops-nix";
    };
    tokyonight.url = "github:mrjones2014/tokyonight.nix";
    zen-browser = {
      url = "github:youwen5/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { self, ... }@args:
    let
      inherit (inputs)
        disko
        flake-parts
        home-manager
        import-tree
        nix-topology
        ;
      inputs = (import ./.tack) { overrides = args.tackOverrides or { }; };
    in
    flake-parts.lib.mkFlake
      {
        inherit inputs;
        # Fixes infinite recursion because of tack
        self = self // {
          inherit inputs;
        };
      }
      {
        imports = [
          disko.flakeModules.default
          home-manager.flakeModules.home-manager
          (import-tree ./modules)
          nix-topology.flakeModule
        ];
        systems = [ "x86_64-linux" ];
        # perSystem =
        #   {
        #     config,
        #     self',
        #     inputs',
        #     pkgs,
        #     system,
        #     ...
        #   }:
        #   {
        #     # Per-system attributes can be defined here. The self' and inputs'
        #     # module parameters provide easy access to attributes of the same
        #     # system.
        #
        #     # Equivalent to  inputs'.nixpkgs.legacyPackages.hello;
        #   };
        # flake = {
        #   # The usual flake attributes can be defined here, including system-
        #   # agnostic ones like nixosModule and system-enumerating ones, although
        #   # those are more easily expressed in perSystem.
        #
        # };
      };
}
