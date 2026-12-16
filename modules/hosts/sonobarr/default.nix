{
  inputs,
  self,
  ...
}:
{
  flake.nixosConfigurations.sonobarr = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      inputs.disko.nixosModules.disko
      self.diskoConfigurations.vm
      docker
      sonobarr
      sonobarrConfig
      proxmox
      smbShares
      server
      staticIP
      VM
    ];
  };
}
