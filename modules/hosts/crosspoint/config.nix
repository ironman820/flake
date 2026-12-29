{ self, ... }: {
  flake.nixosModules.crosspointConfig =
    { config, ... }:
    let
      cfg = srv.crosspoint;
      srv = config.ironman.servers;
      userName = config.ironman.user.name;
    in
    {
      hardware.facter.reportPath = ./facter.json;
      ironman = {
        crosspoint = {
          environmentFiles = [ config.sops.secrets.crosspoint_env.path ];
          listenAddress = "0.0.0.0";
          proxy = true;
        };
        staticIP.address = cfg.ip;
      };
      networking = {
        inherit (cfg) hostName;
      };
      sops.secrets.crosspoint_env = {
        group = userName;
        sopsFile = "${self.outPath}/.secrets/crosspoint.yaml";
        owner = userName;
      };
    };
}
