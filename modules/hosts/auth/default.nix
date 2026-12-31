{
  inputs,
  self,
  ...
}:
{
  flake.nixosConfigurations.auth = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      authConfig
      inputs.disko.nixosModules.disko
      self.diskoConfigurations.vm
      proxmox
      server
      staticIP
      VM
    ];
  };
}
