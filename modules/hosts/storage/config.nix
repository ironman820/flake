{ self, ... }: {
  flake.nixosModules.storageConfig =
    { config, ... }:
    let
      inherit (config.ironman.user) name;
      cfg = config.ironman.servers.storage;
    in
    {
      hardware.facter.reportPath = ./facter.json;
      ironman.syncthing = {
        cert = config.sops.secrets.syncthing_cert.path;
        key = config.sops.secrets.syncthing_key.path;
        devices = {
          monday.paused = true;
          phone.paused = true;
          saturday.paused = true;
          thursday.paused = true;
          tuesday.paused = true;
          wednesday.paused = true;
          work-desktop.paused = true;
        };
        folders = {
          "/shares/data/downloads/adult" = {
            devices = [
              "friday"
              "nas"
            ];
            id = "duytj-tdzw3";
            label = "adult";
          };
          "/shares/data/books" = {
            devices = [
              "friday"
              "nas"
            ];
            id = "eirgv-qg2rc";
            label = "books";
          };
          "/shares/data/music" = {
            devices = [
              "nas"
            ];
            id = "6znxz-uhdps";
            label = "music";
            type = "sendonly";
          };
          "/shares/data/player-sync" = {
            id = "3gxrk-yv2vv";
            devices = [
              "M500_MIKU"
            ];
            label = "Player Sync";
          };
        };
      };
      networking = {
        inherit (cfg) hostName;
        nameservers = [
          "192.168.248.2"
        ];
      };
      services = {
        copyparty.accounts.ironman.passwordFile = config.sops.secrets.ironman_password.path;
        samba = {
          enable = true;
          securityType = "user";
          settings = {
            global = {
              "guest account" = "nobody";
              "hosts allow" = "192.168. 127.0.0.1 localhost";
              "hosts deny" = "0.0.0.0/0";
              "map to guest" = "bad user";
              security = "user";
              "usershare allow guests" = "yes";
              workgroup = "WORKGROUP";
            };
            data = {
              path = "/shares/data";
              browsable = true;
              "create mask" = "0644";
              "directory mask" = "0755";
              "force user" = name;
              "force group" = name;
              "guest ok" = "yes";
              "read only" = "no";
            };
            shares = {
              path = "/shares";
              browsable = true;
              "create mask" = "0644";
              "directory mask" = "0755";
              "force user" = name;
              "force group" = name;
              "guest ok" = "yes";
              "read only" = "no";
            };
          };
        };
        samba-wsdd.enable = true;
        syncthing = {
          enable = true;
          dataDir = "/home/${name}";
          group = name;
          guiAddress = "0.0.0.0:8384";
          guiPasswordFile = config.sops.secrets.syncthing_password.path;
          settings.gui.insecureAdminAccess = true;
          user = name;
        };
      };
      sops.secrets =
        let
          group = name;
          sopsFile = "${self.outPath}/.secrets/hostStorage.yaml";
          owner = name;
          restartUnits = [ "syncthing.service" ];
        in
        {
          ironman_password = {
            inherit group owner sopsFile;
            restartUnits = [
              "copyparty.service"
            ];
          };
          syncthing_cert = {
            inherit
              group
              sopsFile
              owner
              restartUnits
              ;
            mode = "0644";
          };
          syncthing_key = {
            inherit
              group
              sopsFile
              owner
              restartUnits
              ;
            mode = "0600";
          };
          syncthing_password = {
            inherit group owner restartUnits;
            sopsFile = "${self.outPath}/.secrets/syncthing.yaml";
          };
        };
      topology =
        let
          inherit (config.lib.topology) mkConnection;
        in
        {
          id = cfg.hostName;
          self = {
            interfaces.eth0 = {
              addresses = [
                "192.168.248.100"
              ];
              network = "home";
              physicalConnections = [
                (mkConnection "pve" "vmbr0")
              ];
            };
            deviceType = "nixos";
            guestType = "nixos-container";
            name = "Storage";
            parent = "pve";
          };
        };
    };
}
