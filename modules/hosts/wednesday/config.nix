{ self, ... }:
{
  flake.nixosModules.wednesdayConfig =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      environment.systemPackages = with pkgs; [
        freefilesync
        googleearth-pro
        nix-tree
      ];
      hardware.facter.reportPath = ./facter.json;
      ironman = {
        extraGui = true;
        flatpaks = [
          "com.anydesk.Anydesk"
        ];
        network-profiles.work = true;
        shares = {
          personal = true;
          work = true;
        };
        sync = true;
        syncthing = {
          cert = config.sops.secrets.syncthing-wednesday-cert.path;
          key = config.sops.secrets.syncthing-wednesday-key.path;
          devices = {
            friday = {
              id = "C2T72DJ-35SQ4DJ-OTQFZUH-R54J3FK-7K2M46K-RAN5SFU-4Y4ZNIL-FZ64AQQ";
              name = "Friday";
            };
            storage.id = "CNMVTVS-4PTOXZY-PO6E2SZ-R7UAVMV-4ZOE7KI-VCVGRA7-Z6LRDHJ-PUSCIAZ";
          };
          folders =
            let
              inherit (config.ironman.user) name;
            in
            {
              "/home/${name}/.thunderbird" = {
                id = "upryn-vzhy9";
                devices = [
                  "nas"
                ];
                label = "Thunderbird";
                type = "sendonly";
              };
              "/home/${name}/Downloads" = {
                id = "zuqju-kwzbp";
                devices = [
                  "friday"
                  "nas"
                  "work-desktop"
                ];
                ignorePatterns = [
                  "(?d)99-Archives/**"
                ];
                label = "Downloads";
              };
              "/home/${name}/Documents" = {
                id = "kuriw-survq";
                devices = [
                  "friday"
                  "nas"
                  "work-desktop"
                ];
                label = "Work Documents";
              };
              "/home/${name}/Money" = {
                id = "wsrp4-mckub";
                devices = [
                  "friday"
                  "nas"
                ];
                label = "Money";
                paused = true;
              };
              "/home/${name}/Music" = {
                id = "6znxz-uhdps";
                devices = [
                  "storage"
                  "nas"
                ];
                label = "Music";
                paused = true;
                type = "receiveonly";
              };
              "/home/${name}/Notes" = {
                id = "q6twd-r4s4f";
                devices = [
                  "friday"
                  "nas"
                  "phone"
                ];
                label = "Notes";
              };
              "/home/${name}/Pictures" = {
                id = "okbn5-ywkrq";
                devices = [
                  "friday"
                  "nas"
                  "work-desktop"
                ];
                label = "Work Pictures";
              };
              "/home/${name}/player-sync" = {
                id = "3gxrk-yv2vv";
                devices = [
                  "friday"
                  "M500_MIKU"
                  "storage"
                ];
                label = "Player Sync";
                paused = true;
              };
              "/home/${name}/Wallpapers" = {
                id = "gtwyq-tfzfb";
                devices = [
                  "friday"
                  "nas"
                  "work-desktop"
                ];
                label = "Wallpapers";
              };
            };
        };
        user = {
          name = "niceastman";
          email = {
            bob = "nic.eastman";
            site = "royell.org";
          };
        };
        workWorkstation = true;
      };
      networking = {
        firewall.allowedTCPPorts = [
          24800
        ];
        hostName = "wednesday";
      };
      nix.settings.cores = 4;
      services = {
        displayManager.ly.enable = lib.mkForce false;
        picom.enable = lib.mkForce false;
      };
      sops.secrets =
        let
          group = config.ironman.user.name;
          mode = "0440";
          owner = config.ironman.user.name;
          sopsFile = "${self.outPath}/.secrets/syncthing.yaml";
        in
        {
          syncthing-wednesday-cert = {
            inherit
              group
              mode
              owner
              sopsFile
              ;
          };
          syncthing-wednesday-key = {
            inherit
              group
              mode
              owner
              sopsFile
              ;
          };
        };
      topology.self = {
        deviceType = "nixos";
        hardware.info = "Framework Laptop 13 (AMD Ryzen AI 300 Series)";
        icon = "devices.laptop";
        interfaces = {
          enp195s0f0u2 = {
            network = "work";
            renderer.hidePhysicalConnections = true;
            sharesNetworkWith = [
              (wlp192s0: true)
            ];
          };
          wlp192s0.renderer.hidePhysicalConnections = true;
        };
        name = "Wednesday";
      };
    };
}
