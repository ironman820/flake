{
  inputs,
  self,
  ...
}:
{
  flake.nixosModules.copyparty = { config, ... }: {
    imports = [
      inputs.copyparty.nixosModules.default
    ];
    services.copyparty = {
      enable = true;
      user = config.ironman.user.name;
      group = config.ironman.user.name;
      settings = {
        i = "0.0.0.0";
        rproxy = -1;
        xf-proto = "X-Forwarded-Proto";
        xf-host = "storage.home.niceastman.com";
        xff-src = "lan";
        z = true;
      };
      volumes = {
        "/" = {
          path = "/shares";
          access = {
            r = "*";
            "A" = [
              "ironman"
            ];
          };
          flags = {
            fk = 4;
            scan = 60;
            e2d = true;
          };
        };
      };
    };
  };
}
