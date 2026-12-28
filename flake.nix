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
    crosspoint-sync = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:crosspoint-reader/crosspoint-sync";
    };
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
    material-black-colors-desktop = {
      flake = false;
      url = "github:rtlewis1/GTK/Material-Black-Colors-Desktop";
    };
    material-black-colors-icons = {
      flake = false;
      url = "github:/rtlewis88/rtl88-Themes/material-black-COLORS";
    };
    mintxp = {
      flake = false;
      url = "github:Kubays120/MintXP";
    };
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
    plymouth-windozexp = {
      flake = false;
      url = "github:Liftu/WindozeXP-1080-Plymouth-theme";
    };
    sops-nix = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:mic92/sops-nix";
    };
    tokyonight.url = "github:mrjones2014/tokyonight.nix";
    web-greeter = {
      flake = false;
      url = "git+https://github.com/JezerM/web-greeter?submodules=1";
    };
    web-greeter-welcomexp = {
      flake = false;
      url = "github:mshernandez5/WelcomeXP";
    };
    weirdlock = {
      flake = false;
      url = "github:ziad144/weirdlock";
    };
    windows-xp-themes = {
      flake = false;
      url = "github:B00merang-Project/Windows-XP";
    };
    xfce-winxp-tc = {
      flake = false;
      url = "github:rozniak/xfce-winxp-tc";
    };
    zen-browser = {
      url = "github:youwen5/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{
      disko,
      flake-parts,
      home-manager,
      import-tree,
      nix-topology,
      ...
    }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      imports = [
        disko.flakeModules.default
        home-manager.flakeModules.home-manager
        (import-tree ./modules)
        nix-topology.flakeModule
      ];
      systems = [ "x86_64-linux" ];
    };
}
