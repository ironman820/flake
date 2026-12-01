{
  description = "Description for the project";

  # inputs moved to tack

  nixConfig = {
    extra-substituters = [
      # Noctalia shell
      # "https://noctalia.cachix.org"
      # Tack
      "https://cache.manic.systems"
    ];
    extra-trusted-public-keys = [
      # Noctalia shell
      # "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
      # Tack
      "cache.manic.systems-1:s6OZanN8Us8vRi0jVivP3qlMn0cYHBjBALKrNe5nH8s="
    ];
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
