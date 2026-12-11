{
  inputs,
  self,
  ...
}:
{
  flake.nixosConfigurations.sonarr = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      ./_config.nix
      inputs.disko.nixosModules.disko
      self.diskoConfigurations.vm
      proxmox
      server
      smbShares
      sonarr
      staticIP
      VM
    ];
  };
}
