{
  flake.nixosModules.radarr =
    { config, lib, ... }:
    let
      cfg = config.ironman;
      rdr = cfg.radarr;
    in
    {
      options.ironman.radarr = {
        dataDir = lib.mkOption {
          default = "/var/lib/radarr";
          description = "Radarr's data folder";
          type = lib.types.path;
        };
      };
      config.services = {
        radarr = {
          inherit (rdr) dataDir;
          enable = true;
          group = cfg.user.name;
          user = cfg.user.name;
        };
      };
    };
}
