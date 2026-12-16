{
  flake.nixosModules.zipline =
    { config, lib, ... }:
    let
      inherit (lib) mkOption;
      inherit (lib.types) listOf path;
      cfg = config.ironman.zipline;
    in
    {
      options.ironman.zipline = {
        environmentFiles = mkOption {
          default = [ ];
          description = "Location of environment files for the service";
          type = listOf path;
        };
      };
      config.services.zipline = {
        inherit (cfg) environmentFiles;
        enable = true;
        database.createLocally = true;
        settings.CORE_HOSTNAME = "0.0.0.0";
      };
    };
}
