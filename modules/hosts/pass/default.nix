{
  inputs,
  self,
  ...
}:
{
  flake.nixosConfigurations.pass = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      inputs.disko.nixosModules.disko
      self.diskoConfigurations.vm
      proxmox
      server
      staticIP
      passConfig
      VM
    ];
  };
}
