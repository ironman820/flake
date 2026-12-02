{
  inputs,
  self,
  ...
}:
{
  flake.nixosConfigurations.rcm-work = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      inputs.disko.nixosModules.disko
      self.diskoConfigurations.rcm
      proxmox
      rcm
      rcmWorkConfig
      server
      staticIP
      VM
    ];
  };
}
