{ inputs, self, ... }:
let
  inherit (inputs.deploy-rs.lib.x86_64-linux) activate;
  nxc = self.nixosConfigurations;
in
{
  flake.deploy.nodes = {
    bazarr = {
      hostname = "bazarr.home";
      profiles.system = {
        user = "root";
        path = activate.nixos nxc.bazarr;
      };
      sshUser = "ironman";
    };
    files = {
      hostname = "files.home";
      profiles.system = {
        user = "root";
        path = activate.nixos nxc.zipline;
      };
      sshUser = "ironman";
    };
    flaresolverr = {
      hostname = "flaresolverr.home";
      profiles.system = {
        user = "root";
        path = activate.nixos nxc.flaresolverr;
      };
      sshUser = "ironman";
    };
    gns3-work = {
      hostname = "gns3-work";
      profiles.system = {
        user = "root";
        path = activate.nixos nxc.gns3-work;
      };
      remoteBuild = true;
      sshUser = "ironman";
    };
    kcc = {
      hostname = "kcc.home";
      profiles.system = {
        user = "root";
        path = activate.nixos nxc.kcc;
      };
      sshUser = "ironman";
    };
    llama = {
      hostname = "llama";
      profiles.system = {
        user = "root";
        path = activate.nixos nxc.llama;
      };
      remoteBuild = true;
      sshUser = "ironman";
    };
    llama-work = {
      hostname = "llama-work";
      profiles.system = {
        user = "root";
        path = activate.nixos nxc.llama-work;
      };
      sshUser = "ironman";
    };
    lidarr = {
      hostname = "lidarr.home";
      profiles.system = {
        user = "root";
        path = activate.nixos nxc.lidarr;
      };
      sshUser = "ironman";
    };
    monday = {
      hostname = "monday";
      interactiveSudo = true;
      profiles.system = {
        user = "root";
        path = activate.nixos nxc.monday;
      };
      sshUser = "ironman";
    };
    musicsync = {
      hostname = "musicsync.home";
      profiles.system = {
        user = "root";
        path = activate.nixos nxc.musicsync;
      };
      sshUser = "ironman";
    };
    mybooks = {
      hostname = "mybooks";
      profiles.system = {
        user = "root";
        path = activate.nixos nxc.mybooks;
      };
      sshUser = "ironman";
    };
    mymedia = {
      hostname = "mymedia";
      profiles.system = {
        user = "root";
        path = activate.nixos nxc.mymedia;
      };
      sshUser = "ironman";
    };
    mymusic = {
      hostname = "mymusic";
      profiles.system = {
        user = "root";
        path = activate.nixos nxc.mymusic;
      };
      sshUser = "ironman";
    };
    netbox-work = {
      hostname = "netbox.desk";
      profiles.system = {
        user = "root";
        path = activate.nixos nxc.netbox-work;
      };
      sshUser = "ironman";
    };
    pass = {
      hostname = "pass";
      profiles.system = {
        user = "root";
        path = activate.nixos nxc.vaultwarden;
      };
      sshUser = "ironman";
    };
    pdns-work = {
      hostname = "pdns.desk";
      profiles.system = {
        user = "root";
        path = activate.nixos nxc.pdns-work;
      };
      sshUser = "ironman";
    };
    prowlarr = {
      hostname = "prowlarr.home";
      profiles.system = {
        user = "root";
        path = activate.nixos nxc.prowlarr;
      };
      sshUser = "ironman";
    };
    pve-work = {
      hostname = "pve.desk";
      profiles.system = {
        user = "root";
        path = activate.nixos nxc.pve-work;
      };
      sshUser = "ironman";
    };
    pve2 = {
      hostname = "pve2";
      profiles.system = {
        user = "root";
        path = activate.nixos nxc.pve2;
      };
      sshUser = "ironman";
    };
    radarr = {
      hostname = "radarr.home";
      profiles.system = {
        user = "root";
        path = activate.nixos nxc.radarr;
      };
      sshUser = "ironman";
    };
    radius-work = {
      hostname = "radius.desk";
      profiles.system = {
        user = "root";
        path = activate.nixos nxc.radius-work;
      };
      sshUser = "ironman";
    };
    rcm = {
      hostname = "rcm.home";
      profiles.system = {
        user = "root";
        path = activate.nixos nxc.rcm-home;
      };
      sshUser = "ironman";
    };
    rcm-work = {
      hostname = "rcm.desk";
      profiles.system = {
        user = "root";
        path = activate.nixos nxc.rcm-work;
      };
      sshUser = "ironman";
    };
    rcm2 = {
      hostname = "rcm2.home";
      profiles.system = {
        user = "root";
        path = activate.nixos nxc.rcm2;
      };
      sshUser = "ironman";
    };
    rcm2-work = {
      hostname = "rcm2.desk";
      profiles.system = {
        user = "root";
        path = activate.nixos nxc.rcm2-work;
      };
      sshUser = "ironman";
    };
    rdp-work = {
      hostname = "rdp.desk";
      profiles.system = {
        user = "root";
        path = activate.nixos nxc.guacamole-work;
      };
      sshUser = "ironman";
    };
    sonarqube = {
      hostname = "sonarqube";
      profiles.system = {
        user = "root";
        path = activate.nixos nxc.sonarqube;
      };
      sshUser = "ironman";
    };
    sonarr = {
      hostname = "sonarr.home";
      profiles.system = {
        user = "root";
        path = activate.nixos nxc.sonarr;
      };
      sshUser = "ironman";
    };
    sonarr2 = {
      hostname = "sonarr2.home";
      profiles.system = {
        user = "root";
        path = activate.nixos nxc.sonarr2;
      };
      sshUser = "ironman";
    };
    sonobarr = {
      hostname = "sonobarr.home";
      profiles.system = {
        user = "root";
        path = activate.nixos nxc.sonobarr;
      };
      sshUser = "ironman";
    };
    soulseek = {
      hostname = "soulseek.home";
      profiles.system = {
        user = "root";
        path = activate.nixos nxc.soulseek;
      };
      sshUser = "ironman";
    };
    spoolman = {
      hostname = "spoolman.home";
      profiles.system = {
        user = "root";
        path = activate.nixos nxc.spoolman;
      };
      sshUser = "ironman";
    };
    storage = {
      hostname = "storage.home";
      profiles.system = {
        user = "root";
        path = activate.nixos nxc.storage;
      };
      sshUser = "ironman";
    };
    thingport = {
      hostname = "thingport.home";
      profiles.system = {
        user = "root";
        path = activate.nixos nxc.thingport;
      };
      sshUser = "ironman";
    };
    traefik = {
      hostname = "traefik.home";
      profiles.system = {
        user = "root";
        path = activate.nixos nxc.traefik;
      };
      sshUser = "ironman";
    };
    traefik-work = {
      hostname = "traefik.desk";
      profiles.system = {
        user = "root";
        path = activate.nixos nxc.traefik-work;
      };
      sshUser = "ironman";
    };
  };
}
