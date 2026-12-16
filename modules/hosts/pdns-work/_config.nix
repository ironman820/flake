{ config, lib, ... }:
let
  cfg = srv.pdns-work;
  srv = config.ironman.servers;
in
{
  hardware.facter.reportPath = ./facter.json;
  ironman = {
    grub = lib.mkForce true;
    staticIP = {
      defaultGateway = "192.168.20.1";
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
