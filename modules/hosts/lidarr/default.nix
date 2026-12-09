{
  inputs,
  self,
  ...
}:
{
  flake.nixosConfigurations.lidarr = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      ./_config.nix
      inputs.disko.nixosModules.disko
      self.diskoConfigurations.vm
      # lidarr
      proxmox
      server
      smbShares
      staticIP
      VM
    ];
  };
}
