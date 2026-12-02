{
  inputs,
  self,
  ...
}:
{
  flake.nixosConfigurations.rcm-home = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      inputs.disko.nixosModules.disko
      self.diskoConfigurations.rcm
      proxmox
      rcm
      rcmHomeConfig
      server
      staticIP
      VM
    ];
  };
}
