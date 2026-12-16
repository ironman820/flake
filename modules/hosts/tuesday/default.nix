{
  inputs,
  self,
  ...
}:
{
  flake.nixosConfigurations.tuesday = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      workstation
      inputs.disko.nixosModules.disko
      self.diskoConfigurations.tuesday
      tuesdayConfig
    ];
  };
}
