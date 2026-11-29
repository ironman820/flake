{
  inputs,
  self,
  ...
}:
{
  flake.nixosConfigurations.traefik = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      ./_config.nix
      lidarr
      proxmox
      proxmoxLXC
      radarr
      rcm
      server
      sonobarr
      sonarqube
      traefik
    ];
  };
}
