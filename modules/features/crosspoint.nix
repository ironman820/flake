{
  inputs,
  moduleWithSystem,
  self,
  ...
}:
{
  flake = {
    nixosModules.crosspoint = moduleWithSystem (
      perSystem@{ ... }:
      { config, lib, ... }:
      let
        inherit (lib.types) nullOr str;
        cfg = config.ironman.crosspoint;
      in
      {
        imports = [
          inputs.crosspoint-sync.nixosModules.crosspoint-sync
        ];
        options.ironman.crosspoint = {
          tokenEncryptionKeyFile = lib.mkOption {
            default = null;
            description = "File with the token encryption key";
            type = nullOr str;
          };
        };
        config = {
          services.crosspoint-sync = {
            inherit (cfg) tokenEncryptionKeyFile;
            enable = true;
            registration = true;
          };
          systemd.services.crosspoint-sync.environment = {
            LISTEN_ADDRESS = "0.0.0.0";
          };
        };
      }
    );
  };
}
