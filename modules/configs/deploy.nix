{ inputs, self, ... }:
let
  inherit (inputs.deploy-rs.lib.x86_64-linux) activate;
  nxc = self.nixosConfigurations;
in
{
  flake.deploy.nodes = {
  };
}
