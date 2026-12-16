{
  flake.nixosModules.servers =
    { config, lib, ... }:
    let
      inherit (lib) mkOption;
      inherit (lib.types)
        attrsOf
        submodule
        ;
      cfg = config.ironman;
      user = "ironman";
    in
    {
      options.ironman.servers = mkOption {
        description = "Server information including static IPs, domain names, etc. centrally referenced to aid in quickly bootstrapping SSH configurations, Traefik deployments, and server config";
        type = attrsOf (
          submodule (
            { config, name, ... }:
            import ./_serverModule.nix {
              inherit
                cfg
                config
                lib
                name
                ;
            }
          )
        );
      };
      config.ironman.servers = {
        myshare = {
          inherit user;
          ip = "192.168.248.103";
          publicFacing = true;
          service = {
            enable = true;
            largeFiles = true;
            port = config.services.zipline.settings.CORE_PORT;
          };
        };
        rcm2 = {
          inherit user;
          ip = "192.168.248.118";
          service = {
            enable = true;
            port = 8000;
          };
        };
        thingport = {
          inherit user;
          ip = "192.168.248.127";
          service.enable = true;
        };
      };
    };
}
