{
  inputs,
  self,
  ...
}:
{
  flake.nixosConfigurations.crosspoint = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      crosspointConfig
      inputs.disko.nixosModules.disko
      self.diskoConfigurations.vm
      crosspoint
      proxmox
      server
      staticIP
      VM
    ];
  };
}
