{
  inputs,
  self,
  ...
}:
{
  flake.nixosConfigurations.traefik-work = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      traefik
      traefikWorkConfig
      proxmox
      proxmoxLXC
      server
    ];
  };
}
