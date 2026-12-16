{ inputs, self, ... }:
let
  inherit (inputs.deploy-rs.lib.x86_64-linux) activate;
  nxc = self.nixosConfigurations;
in
{
  flake.deploy.nodes = {
    myshare = {
      hostname = "myshare";
      profiles.system = {
        user = "root";
        path = activate.nixos nxc.myshare;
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
