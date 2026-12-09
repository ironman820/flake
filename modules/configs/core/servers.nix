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
        bazarr = {
          inherit user;
          ip = "192.168.248.120";
          service = {
            enable = true;
            port = config.services.bazarr.settings.general.port;
          };
        };
        flaresolverr = {
          inherit user;
          ip = "192.168.248.119";
        };
        kcc = {
          inherit user;
          ip = "192.168.248.124";
          service = {
            enable = true;
            port = 5000;
          };
        };
        lidarr = {
          inherit user;
          ip = "192.168.248.113";
          service = {
            enable = true;
            port = config.services.lidarr.settings.server.port;
          };
        };
        musicsync = {
          inherit user;
          ip = "192.168.248.128";
        };
        mybooks = {
          inherit user;
          ip = "192.168.248.101";
          publicFacing = true;
          service = {
            enable = true;
            port = config.services.bookorbit.environment.PORT;
          };
        };
        mymedia = {
          inherit user;
          ip = "192.168.248.111";
          publicFacing = true;
          service = {
            enable = true;
            port = 8096;
          };
        };
        mymusic = {
          inherit user;
          ip = "192.168.248.126";
          publicFacing = true;
          service = {
            enable = true;
            port = config.services.navidrome.settings.Port;
          };
        };
        prowlarr = {
          inherit user;
          ip = "192.168.248.112";
          service = {
            enable = true;
            port = config.services.prowlarr.settings.server.port;
          };
        };
        radarr = {
          inherit user;
          ip = "192.168.248.123";
          service = {
            enable = true;
            port = config.services.radarr.settings.server.port;
          };
        };
        rcm = {
          inherit user;
          ip = "192.168.248.121";
          service = {
            enable = true;
            port = 443;
            secure = true;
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
        rcm-work = {
          inherit user;
          hostName = "rcm";
          ip = "192.168.20.102";
          service = {
            enable = true;
            port = 443;
            secure = true;
          };
          workServer = true;
        };
        slsk = {
          inherit user;
          ip = "192.168.248.125";
          service = {
            enable = true;
            port = config.services.slskd.settings.web.port;
          };
        };
        sonobarr = {
          inherit user;
          ip = "192.168.248.117";
          service = {
            enable = true;
            port = 5000;
          };
        };
        spoolman = {
          inherit user;
          ip = "192.168.248.105";
          service = {
            enable = true;
            port = config.services.spoolman.port;
          };
        };
        storage = {
          inherit user;
          ip = "192.168.248.100";
          service = {
            enable = true;
            port = 3923;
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
