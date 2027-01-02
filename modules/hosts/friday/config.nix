{ self, moduleWithSystem, ... }: {
  flake.nixosModules.fridayConfig = moduleWithSystem (
    perSystem@{ self', ... }:
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      inherit (config.ironman.user) name;
    in
    {
      environment.systemPackages = with pkgs; [
        calibre
        distrobox
        docker-compose
        easyaudiosync
        freefilesync
        freerdp
        kdePackages.kdenlive
        mmex
        nix-tree
      ];
      hardware.facter.reportPath = ./facter.json;
      ironman = {
        halloy = {
          alt_nicks = [ "${name}82084" ];
          downloads = true;
          nickname = "${name}820";
        };
        network-profiles.work = true;
        shares.personal = true;
        sync = true;
        syncthing = {
          cert = config.sops.secrets.syncthing-friday-cert.path;
          devices = {
            M500_MIKU.paused = true;
            monday.paused = true;
            tuesday.paused = true;
          };
          key = config.sops.secrets.syncthing-friday-key.path;
          folders =
            let
              inherit (config.ironman.user) name;
            in
            {
              "/home/${name}/Adult" = {
                id = "duytj-tdzw3";
                devices = [
                  "nas"
                  "storage"
                ];
                label = "Adult";
                minDiskFree = {
                  unit = "%";
                  value = 10;
                };
                order = "alphabetic";
                paused = true;
                type = "receiveonly";
              };
              "/home/${name}/Deck Sync" = {
                id = "oz0sn-2p90q";
                devices = [
                  "nas"
                  "saturday"
                ];
                label = "Deck Sync";
              };
              "/home/${name}/Documents" = {
                id = "wcn42-ot2xw";
                devices = [
                  "nas"
                ];
                label = "Documents";
              };
              "/home/${name}/Downloads" = {
                id = "zuqju-kwzbp";
                devices = [
                  "nas"
                  "thursday"
                  "wednesday"
                  "work-desktop"
                ];
                label = "Downloads";
              };
              "/home/${name}/Books" = {
                id = "eirgv-qg2rc";
                devices = [
                  "nas"
                  "storage"
                ];
                label = "Books";
              };
              "/home/${name}/Money" = {
                id = "wsrp4-mckub";
                devices = [
                  "nas"
                  "wednesday"
                ];
                label = "Money";
              };
              "/home/${name}/Notes" = {
                id = "q6twd-r4s4f";
                devices = [
                  "nas"
                  "phone"
                  "wednesday"
                ];
                label = "Notes";
              };
              "/home/${name}/Pictures" = {
                id = "sxb6h-chv5s";
                devices = [
                  "nas"
                ];
                label = "Pictures";
              };
              "/home/${name}/Work/Documents" = {
                id = "kuriw-survq";
                devices = [
                  "nas"
                  "wednesday"
                  "work-desktop"
                ];
                label = "Work Documents";
              };
              "/home/${name}/Work/Pictures" = {
                id = "okbn5-ywkrq";
                devices = [
                  "nas"
                  "wednesday"
                  "work-desktop"
                ];
                label = "Work Pictures";
              };
              "/home/${name}/Wallpapers" = {
                id = "gtwyq-tfzfb";
                devices = [
                  "nas"
                  "wednesday"
                  "work-desktop"
                ];
                label = "Wallpapers";
              };
            };
        };
      };
      networking.hostName = "friday";
      nix.settings.cores = 5;
      programs = {
        steam = {
          enable = true;
          protontricks.enable = true;
        };
      };
      sops.secrets =
        let
          group = config.ironman.user.name;
          mode = "0440";
          owner = config.ironman.user.name;
          sopsFile = "${self.outPath}/.secrets/syncthing.yaml";
        in
        {
          syncthing-friday-cert = {
            inherit
              group
              mode
              owner
              sopsFile
              ;
          };
          syncthing-friday-key = {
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
        hardware.info = "Lenovo Thinkpad E14";
        icon = "devices.laptop";
        interfaces.wlp3s0 = {
          network = "home";
          renderer.hidePhysicalConnections = true;
          sharesNetworkWith = [
            (lib.const true)
          ];
        };
        name = "Friday";
      };
      users.groups.ironman.gid = lib.mkForce 986;
    }
  );
}
