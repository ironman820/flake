{
  inputs,
  self,
  ...
}:
{
  flake.nixosConfigurations.radarr = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      ./_config.nix
      inputs.disko.nixosModules.disko
      self.diskoConfigurations.radarr
      proxmox
      # radarr
      server
      smbShares
      staticIP
      VM
    ];
  };
}
