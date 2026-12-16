{
  inputs,
  self,
  ...
}:
{
  flake.nixosConfigurations.mymedia = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      ./_config.nix
      inputs.disko.nixosModules.disko
      self.diskoConfigurations.vm
      proxmox
      server
      staticIP
      smbShares
      VM
    ];
  };
}
