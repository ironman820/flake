{
  inputs,
  self,
  ...
}:
{
  flake.nixosConfigurations.bichon = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      bichonConfig
      inputs.disko.nixosModules.disko
      self.diskoConfigurations.vm
      bichon
      docker
      proxmox
      smbShares
      server
      staticIP
      VM
    ];
  };
}
