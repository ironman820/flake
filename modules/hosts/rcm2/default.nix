{
  inputs,
  self,
  ...
}:
{
  flake.nixosConfigurations.rcm2 = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      ./_config.nix
      inputs.disko.nixosModules.disko
      self.diskoConfigurations.rcm2
      postgres
      proxmox
      rcm2
      server
      staticIP
      VM
    ];
  };
}
