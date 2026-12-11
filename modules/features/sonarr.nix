{
  flake.nixosModules.sonarr =
    { config, ... }:
    let
      userName = config.ironman.user.name;
    in
    {
      services.sonarr = {
        enable = true;
        user = userName;
        group = userName;
        dataDir = "/var/lib/sonarr";
      };
    };
}
