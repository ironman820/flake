{ config, ... }:
let
  cfg = srv.rcm2;
  srv = config.ironman.servers;
in
{
  hardware.facter.reportPath = ./facter.json;
  ironman = {
    postgres = {
      enable = true;
      dbName = "rcm";
    };
    server.unattended = false;
    staticIP.address = cfg.ip;
  };
  networking = {
    inherit (cfg) hostName;
  };
}
