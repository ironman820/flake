{
  inputs,
  moduleWithSystem,
  self,
  ...
}:
{
  flake = {
    nixosModules.halloy = moduleWithSystem (
      perSystem@{ ... }:
      { config, lib, ... }:
      let
        inherit (lib) mkEnableOption mkOption;
        inherit (lib.types) listOf str;
      in
      {
        options.ironman.halloy = {
          alt_nicks = mkOption {
            default = [ "${config.ironman.user.name}_" ];
            description = "Alternate nicks to use if your nickname is already taken";
            type = listOf str;
          };
          downloads = mkEnableOption "Allow file transfers";
          nickname = mkOption {
            default = config.ironman.user.name;
            description = "Nickname to use on a server";
            type = str;
          };
        };
        config.ironman.irc = true;
      }
    );
    homeModules.halloy = moduleWithSystem (
      perSystem@{ ... }:
      { lib, osConfig, ... }:
      let
        inherit (lib) mkIf;
        cfg = osConfig.ironman.halloy;
      in
      {
        programs.halloy = {
          enable = true;
          settings = {
            buffer.nickname.hide_consecutive = {
              enabled = {
                smart = 120;
              };
              show_after_previews = true;
            };
            channel_monitor.exclude.channels = [
              "#ebooks"
            ];
            check_for_update_on_launch = false;
            file_transfer = mkIf cfg.downloads {
              enabled = true;
              save_directory = "/home/${osConfig.ironman.user.name}/Downloads";
              auto_accept = {
                enabled = true;
              };
            };
            servers = {
              irchighway = {
                inherit (cfg) alt_nicks nickname;
                channels = [
                  "#ebooks"
                ];
                dangerously_accept_invalid_certs = true;
                server = "irc.irchighway.net";
              };
            };
          };
        };
      }
    );
  };
}
