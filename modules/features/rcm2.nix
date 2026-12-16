{ inputs, moduleWithSystem, ... }:
{
  flake.nixosModules.rcm2 = moduleWithSystem (
    perSystem@{ system, ... }:
    {
      config,
      pkgs,
      ...
    }:
    let
      phpPkgs = import inputs.nixpkgs-php {
        inherit system;
        config.allowUnfree = true;
      };
    in
    {
      environment = {
        systemPackages = with pkgs; [
          nodejs
          unixODBC
          (unixODBCDrivers.msodbcsql17.override { openssl = phpPkgs.openssl_1_1; })
        ];
        unixODBCDrivers = with pkgs.unixODBCDrivers; [
          (msodbcsql17.override { openssl = phpPkgs.openssl_1_1; })
        ];
      };
      users.users.${config.ironman.user.name} = {
        extraGroups = [
          config.services.nginx.group
        ];
      };
    }
  );
}
