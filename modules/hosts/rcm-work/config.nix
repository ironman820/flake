{ self, ... }: {
  flake.nixosModules.rcmWorkConfig =
    {
      config,
      ...
    }:
    let
      cfg = srv.rcm-work;
      srv = config.ironman.servers;
      userName = config.ironman.user.name;
    in
    {
      hardware.facter.reportPath = ./facter.json;
      ironman = {
        rcm.domainName = cfg.service.name;
        server.unattended = false;
        staticIP = {
          address = cfg.ip;
          defaultGateway = "192.168.20.1";
        };
      };
      networking = {
        inherit (cfg) hostName;
      };
      sops.secrets."sonar-project.properties" = {
        sopsFile = "${self.outPath}/.secrets/rcm.yaml";
        owner = userName;
        group = userName;
        path = "/data/rcm/sonar-project.properties";
      };
      topology = {
        id = "rcm-work";
        self = {
          deviceType = "nixos";
          guestType = "nixos-container";
          interfaces.eth0 = {
            addresses = [
              "192.168.20.102"
            ];
            network = "work";
            physicalConnections = [
              (config.lib.topology.mkConnection "pve-work" "vmbr0")
            ];
            virtual = true;
          };
          name = "RCM";
          parent = "pve-work";
          services = {
            nginx.hidden = true;
            rcm = {
              icon = "services.rcm";
              info = "https://rcm.desk.niceastman.com";
              name = "RCM (Work)";
            };
          };
        };
      };
    };
}
