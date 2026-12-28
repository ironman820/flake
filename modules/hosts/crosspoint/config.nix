{ self, ... }: {
  flake.nixosModules.crosspointConfig =
    { config, ... }:
    let
      cfg = srv.crosspoint;
      srv = config.ironman.servers;
    in
    {
      hardware.facter.reportPath = ./facter.json;
      ironman = {
        crosspoint.tokenEncryptionKeyFile = config.sops.secrets.crosspoint_key.path;
        staticIP.address = cfg.ip;
      };
      networking = {
        inherit (cfg) hostName;
      };
      sops.secrets.crosspoint_key = {
        inherit (config.services.crosspoint-sync) group;
        sopsFile = "${self.outPath}/.secrets/crosspoint.yaml";
        owner = config.services.crosspoint-sync.user;
      };
    };
}
