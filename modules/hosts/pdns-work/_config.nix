{ config, lib, ... }:
let
  cfg = srv.pdns-work;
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
    nameservers = lib.mkForce [
      "208.80.144.50"
      "208.80.144.51"
    ];
  };
  services.technitium-dns-server.enable = true;
}
