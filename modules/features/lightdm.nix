{
  inputs,
  moduleWithSystem,
  self,
  ...
}:
{
  flake.nixosModules.lightdm = moduleWithSystem (
    perSystem@{ ... }:
    _: {
      services.xserver = {
        enable = true;
        displayManager.lightdm = {
          enable = true;
          greeters.slick.enable = true;
        };
      };
    }
  );
}
