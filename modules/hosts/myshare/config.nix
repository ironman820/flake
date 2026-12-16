{ self, ... }: {
  flake.nixosModules.myshareConfig =
    { config, ... }:
    let
      cfg = srv.myshare;
      srv = config.ironman.servers;
    in
    {
      hardware.facter.reportPath = ./facter.json;
      ironman = {
        staticIP.address = cfg.ip;
        zipline.environmentFiles = [
          config.sops.secrets.zipline_env.path
        ];
      };
      networking = {
        inherit (cfg) hostName;
      };
      sops.secrets.zipline_env = {
        sopsFile = "${self.outPath}/.secrets/zipline.yaml";
        restartUnits = [
          "zipline.service"
        ];
      };
    };
}
