{ self, ... }: {
  flake.nixosModules.bichonConfig =
    { config, ... }:
    let
      cfg = srv.bichon;
      srv = config.ironman.servers;
    in
    {
      hardware.facter.reportPath = ./facter.json;
      ironman = {
        bichon = {
          encryptedPasswordFile = config.sops.secrets.bichon_key.path;
          extraVolumes = [
            "/data/backups/email:/mnt/backups"
          ];
        };
        smbShares.fs."/data".server = srv.storage.ip;
        staticIP.address = cfg.ip;
      };
      networking = {
        inherit (cfg) hostName;
      };
      sops.secrets.bichon_key = {
        owner = config.ironman.user.name;
        sopsFile = "${self.outPath}/.secrets/bichon.yaml";
        group = config.ironman.user.name;
      };
    };
}
