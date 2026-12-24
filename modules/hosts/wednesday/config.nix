{ self, ... }:
{
  flake.nixosModules.wednesdayConfig =
    { config, pkgs, ... }:
    let
      name = "ironman";
    in
    {
      environment.systemPackages = with pkgs; [
        freefilesync
        nix-tree
      ];
      hardware.facter.reportPath = ./facter.json;
      ironman = {
        extraGui = true;
        flatpaks = [
          "com.anydesk.Anydesk"
        ];
        halloy = {
          alt_nicks = [ "${name}82084" ];
          downloads = true;
          nickname = "${name}820";
        };
        network-profiles.work = true;
        shares = {
          personal = true;
          work = true;
        };
        sync = true;
        syncthing = {
          devices = {
            M500_MIKU.paused = true;
            monday.paused = true;
            saturday.paused = true;
            storage.paused = true;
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
                  "tuesday"
                  "work-desktop"
                ];
                label = "Downloads";
              };
              "/home/${name}/Documents" = {
                id = "kuriw-survq";
                devices = [
                  "friday"
                  "nas"
                  "tuesday"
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
              "/home/${name}/Notes" = {
                id = "q6twd-r4s4f";
                devices = [
                  "friday"
                  "nas"
                  "phone"
                  "tuesday"
                ];
                label = "Notes";
              };
              "/home/${name}/Pictures" = {
                id = "okbn5-ywkrq";
                devices = [
                  "friday"
                  "nas"
                  "tuesday"
                  "work-desktop"
                ];
                label = "Work Pictures";
              };
              "/home/${name}/Wallpapers" = {
                id = "gtwyq-tfzfb";
                devices = [
                  "friday"
                  "nas"
                  "tuesday"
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
