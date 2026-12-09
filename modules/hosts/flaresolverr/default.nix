{
  inputs,
  self,
  ...
}:
{
  flake.nixosConfigurations.flaresolverr = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      ./_config.nix
      inputs.disko.nixosModules.disko
      self.diskoConfigurations.flaresolverr
      proxmox
      server
      staticIP
      VM
    ];
  };
}
