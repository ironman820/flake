{
  inputs,
  self,
  ...
}:
{
  flake.nixosConfigurations.books = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      booksConfig
      inputs.disko.nixosModules.disko
      self.diskoConfigurations.vm
      bindery
      bookorbit
      crosspoint
      proxmox
      server
      smbShares
      staticIP
      VM
    ];
  };
}
