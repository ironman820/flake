{ self, ... }: {
  flake.nixosModules.sonobarrConfig =
    { config, ... }:
    let
      cfg = srv.sonobarr;
      srv = config.ironman.servers;
      userName = config.ironman.user.name;
    in
    {
      hardware.facter.reportPath = ./facter.json;
      ironman = {
        smbShares.fs."/data".server = srv.storage.ip;
        staticIP.address = cfg.ip;
        sonobarr = {
          configDir = "/data/docker/sonobarr";
          environmentFiles = [
            config.sops.secrets.sonobarr_env.path
          ];
        };
      };
      networking = {
        inherit (cfg) hostName;
      };
      sops.secrets.sonobarr_env = {
        sopsFile = "${self.outPath}/.secrets/sonobarr.yaml";
        owner = userName;
        group = userName;
      };
    };
}
