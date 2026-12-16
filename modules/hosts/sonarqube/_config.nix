{ config, ... }:
let
  cfg = srv.sonarqube;
  srv = config.ironman.servers;
in{
  boot.kernel.sysctl = {
    "vm.max_map_count" = 524288;
    "fs.file-max" = 131072;
  };
  hardware.facter.reportPath = ./facter.json;
  ironman.staticIP.address = cfg.ip;
  networking = {
    inherit (cfg) hostName;
  };
}
