{
  flake.nixosModules.postgres =
    {
      config,
      lib,
      ...
    }:
    let
      inherit (lib)
        mkDefault
        mkEnableOption
        mkIf
        mkOption
        ;
      inherit (lib.types)
        str
        nullOr
        path
        ;
      cfg = config.ironman.postgres;
      userName = config.ironman.user.name;
    in
    {
      options.ironman.postgres = {
        enable = mkEnableOption "Enable postgres server";
        dbName = mkOption {
          default = "ironman";
          description = "Name for the postgres database and user.";
          type = str;
        };
        external = {
          enable = mkEnableOption "Enable external access to the database";
          ip = mkOption {
            default = "172.16.0.0/12";
            description = "IP range to accept connections from.";
            type = str;
          };
        };
        initialScript = mkOption {
          default = null;
          description = "Path to the file with a init script for the server";
          type = nullOr path;
        };
      };
      config = {
        services.postgresql = mkIf cfg.enable {
          enable = mkDefault cfg.enable;
          authentication =
            if (!cfg.external.enable) then
              (lib.mkForce ''
                local all all ident map=${cfg.dbName}
              '')
            else
              ''
                host ${cfg.dbName} ${cfg.dbName} ${cfg.external.ip} password
              '';
          enableTCPIP = cfg.external.enable;
          ensureDatabases = [
            cfg.dbName
          ];
          ensureUsers = [
            {
              ensureDBOwnership = true;
              name = cfg.dbName;
            }
          ];
          identMap = mkIf (!cfg.external.enable) ''
            ${cfg.dbName} ${userName} ${cfg.dbName}
            ${cfg.dbName} postgres postgres
          '';
          initialScript = mkIf (!isNull cfg.initialScript) cfg.initialScript;
        };
      };
    };
}
