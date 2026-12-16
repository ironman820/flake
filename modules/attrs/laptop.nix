{
  self,
  ...
}:
{
  flake.nixosModules.laptop = {
    imports = (
      with self.nixosModules;
      [
        workstation
      ]
    );
    ironman.laptop = true;
    services.logind.settings.Login.HandleLidSwitchExternalPower = "ignore";
  };
}
