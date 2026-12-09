{ config, ... }:
let
  cfg = srv.mymedia;
  srv = config.ironman.servers;
in
{
  hardware.facter.reportPath = ./facter.json;
  ironman = {
    smbShares.fs."/data".server = srv.storage.ip;
    staticIP.address = cfg.ip;
  };
  networking = {
    inherit (cfg) hostName;
  };
  services.jellyfin = {
    enable = true;
    user = config.ironman.user.name;
    group = config.ironman.user.group;
    cacheDir = "/config/cache";
    configDir = "/config";
    dataDir = "/config/data";
    logDir = "/var/log/jellyfin";
  };
}
