{ config, ... }:
let
  cfg = srv.flaresolverr;
  srv = config.ironman.servers;
in
{
  hardware.facter.reportPath = ./facter.json;
  ironman = {
    server.unattended = false;
    staticIP.address = cfg.ip;
  };
  networking = {
    inherit (cfg) hostName;
  };
  services.flaresolverr.enable = true;
}
