{
  inputs,
  self,
  ...
}:
{
  flake.nixosConfigurations.myshare = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      inputs.disko.nixosModules.disko
      self.diskoConfigurations.vm
      myshareConfig
      proxmox
      server
      staticIP
      VM
      zipline
    ];
  };
}
