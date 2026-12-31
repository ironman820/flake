{ self, ... }:
{
  flake.nixosModules.authConfig =
    { config, ... }:
    let
      inherit (srv) pass;
      cfg = srv.auth;
      pid = srv.id;
      srv = config.ironman.servers;
    in
    {
      hardware.facter.reportPath = ./facter.json;
      ironman.staticIP.address = cfg.ip;
      networking = {
        inherit (cfg) hostName;
      };
      services = {
        pocket-id = {
          enable = true;
          environmentFile = config.sops.secrets.pocketid_env.path;
          settings.APP_URL = "https://${pid.service.name}.niceastman.com";
        };
        vaultwarden = {
          enable = true;
          config = {
            INVITATIONS_ALLOWED = false;
            LOG_LEVEL = "warn";
            ROCKET_ADDRESS = "0.0.0.0";
            SHOW_PASSWORD_HINT = false;
            SIGNUPS_ALLOWED = false;
            SMTP_HOST = "mail.royell.org";
            SMTP_SECURITY = "starttls";
            SMTP_PORT = 366;
            SMTP_FROM_NAME = "Vaultwarden";
          };
          domain = "${pass.service.name}.niceastman.com";
          environmentFile = config.sops.secrets.vaultwarden_env.path;
        };
      };
      sops.secrets =
        let
          sopsFile = "${self.outPath}/.secrets/auth.yaml";
        in
        {
          pocketid_env = {
            inherit sopsFile;
            owner = "pocket-id";
            group = "pocket-id";
            restartUnits = [
              "pocket-id.service"
            ];
          };
          vaultwarden_env = {
            inherit sopsFile;
            owner = "vaultwarden";
            group = "vaultwarden";
            restartUnits = [
              "vaultwarden.service"
            ];
          };
        };
    };
}
