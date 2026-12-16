{ config, lib, ... }:
let
  cfg = srv.pdns;
  srv = config.ironman.servers;
in
{
  hardware.facter.reportPath = ./facter.json;
  ironman = {
    grub = lib.mkForce true;
    staticIP = {
      address = cfg.ip;
      nameservers = lib.mkForce [
        "208.80.144.50"
        "208.80.144.51"
      ];
    };
  };
  networking = {
    inherit (cfg) hostName;
  };
  services.technitium-dns-server.enable = true;
}
