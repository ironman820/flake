{
  inputs,
  self,
  ...
}:
{
  flake.nixosConfigurations.sonobarr = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      inputs.disko.nixosModules.disko
      self.diskoConfigurations.sonobarr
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
