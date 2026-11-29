{
  inputs,
  self,
  ...
}:
{
  flake.nixosConfigurations.wednesday = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      laptop
      inputs.disko.nixosModules.disko
      self.diskoConfigurations.wednesday
      wednesdayConfig
    ];
  };
}
