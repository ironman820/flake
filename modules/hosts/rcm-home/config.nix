{
  self,
  ...
}:
{
  flake.nixosModules.rcmHomeConfig =
    { config, ... }:
    let
      cfg = srv.rcm;
      srv = config.ironman.servers;
      userName = config.ironman.user.name;
    in
    {
      hardware.facter.reportPath = ./facter.json;
      ironman = {
        rcm.domainName = cfg.service.name;
        server.unattended = false;
        staticIP.address = cfg.ip;
      };
      networking = {
        inherit (cfg) hostName;
      };
      sops.secrets."sonar-project.properties" = {
        sopsFile = "${self.outPath}/.secrets/rcm.yaml";
        owner = userName;
        group = userName;
        path = "/data/rcm/sonar-project.properties";
      };
    };
}
