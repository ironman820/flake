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
      config.ironman.servers = rec {
        auth = {
          inherit user;
          ip = "192.168.248.108";
        };
        bazarr = {
          inherit user;
          ip = "192.168.248.120";
          service = {
            inherit (config.services.bazarr.settings.general) port;
            enable = true;
          };
        };
        bichon = {
          inherit user;
          ip = "192.168.248.114";
          service = {
            enable = true;
            port = 15630;
          };
        };
        books = {
          inherit user;
          ip = "192.168.248.101";
        };
        crosspoint = {
          inherit user;
          ip = "192.168.248.101";
          publicFacing = true;
          service = {
            enable = true;
            port = 8080;
          };
          sshEnable = false;
        };
        flaresolverr = {
          inherit user;
          ip = "192.168.248.119";
        };
        id = {
          inherit user;
          inherit (auth) ip;
          publicFacing = true;
          service = {
            enable = true;
            port = 1411;
          };
          sshEnable = false;
        };
        kcc = {
          inherit user;
          ip = "192.168.248.101";
          service = {
            enable = true;
            port = 5000;
          };
          sshEnable = false;
        };
        lidarr = {
          inherit user;
          ip = "192.168.248.113";
          service = {
            inherit (config.services.lidarr.settings.server) port;
            enable = true;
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
          sshEnable = false;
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
        pdns = {
          inherit user;
          ip = "192.168.248.2";
          service = {
            enable = true;
            port = 5380;
          };
        };
        pdns-work = {
          inherit user;
          hostName = "pdns";
          ip = "192.168.20.2";
          service = {
            enable = true;
            port = 5380;
          };
          workServer = true;
        };
        pass = {
          inherit user;
          inherit (auth) ip;
          publicFacing = true;
          service = {
            enable = true;
            port = 8000;
          };
          sshEnable = false;
        };
        prowlarr = {
          inherit user;
          ip = "192.168.248.112";
          service = {
            inherit (config.services.prowlarr.settings.server) port;
            enable = true;
          };
        };
        radarr = {
          inherit user;
          ip = "192.168.248.123";
          service = {
            inherit (config.services.radarr.settings.server) port;
            enable = true;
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
        rcm2 = {
          inherit user;
          ip = "192.168.248.118";
          service = {
            enable = true;
            port = 8000;
          };
        };
        rcm2-work = {
          inherit user;
          hostName = "rcm2";
          ip = "192.168.20.104";
          service = {
            enable = true;
            port = 8000;
          };
          workServer = true;
        };
        slsk = {
          inherit user;
          ip = "192.168.248.125";
          service = {
            inherit (config.services.slskd.settings.web) port;
            enable = true;
          };
        };
        sonarqube = {
          inherit user;
          ip = "192.168.248.107";
          service = {
            enable = true;
            port = 9000;
          };
        };
        sonarr = {
          inherit user;
          ip = "192.168.248.109";
          service = {
            inherit (config.services.sonarr.settings.server) port;
            enable = true;
          };
        };
        sonarr2 = {
          inherit user;
          ip = "192.168.248.110";
          service = {
            inherit (config.services.sonarr.settings.server) port;
            enable = true;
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
            inherit (config.services.spoolman) port;
            enable = true;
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
        ##### WORK SERVERS #####
        bulwark = {
          user = "royell";
          ip = "webmail2.royell.org";
          service.name = "webmail2.royell.org";
        };
        cbrs = {
          user = "royell";
          ip = "cbrs.royell.org";
          service.name = "cbrs.royell.org";
        };
        databasement = {
          user = "royell";
          ip = "databasement.royell.org";
          service.name = "databasement.royell.org";
        };
        mail = {
          user = "royell";
          ip = "webmail.royell.org";
          service.name = "mail.royell.org";
        };
        pay = {
          user = "royell";
          ip = "pay.royell.net";
          service.name = "pay.royell.net";
        };
        zabbix = {
          user = "root";
          ip = "zabbix.royell.org";
          service.name = "zabbix.royell.org";
        };
      };
    };
}
