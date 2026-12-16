{
  flake.nixosModules.lidarr =
    { config, ... }:
    let
      cfg = config.ironman;
    in
    {
      services = {
        lidarr = {
          enable = true;
          group = cfg.user.name;
          user = cfg.user.name;
        };
      };
    };
}
