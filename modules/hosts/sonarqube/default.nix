{
  inputs,
  self,
  ...
}:
{
  flake.nixosConfigurations.sonarqube = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      ./_config.nix
      inputs.disko.nixosModules.disko
      self.diskoConfigurations.vm
      docker
      proxmox
      server
      sonarqube
      staticIP
      VM
    ];
  };
}
