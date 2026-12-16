{ config, lib, ... }:
let
  cfg = srv.pdns;
  srv = config.ironman.servers;
in
{
  hardware.facter.reportPath = ./facter.json;
  ironman = {
    grub = lib.mkForce true;
    staticIP.address = cfg.ip;
  };
  networking = {
    inherit (cfg) hostName;
  };
  services.technitium-dns-server.enable = true;
}
