{
  inputs,
  self,
  ...
}:
{
  flake.nixosModules.sops = { config, pkgs, ... }: {
    imports = [
      inputs.sops-nix.nixosModules.sops
    ];
    environment.systemPackages = with pkgs; [
      age
      ssh-to-age
      sops
    ];
    sops = {
      age = {
        generateKey = false;
        keyFile = "/var/lib/sops-nix/age_key";
        sshKeyPaths = [ ];
      };
      gnupg.sshKeyPaths = [ ];
      secrets =
        let
          inherit (config.ironman.user) name;
          mode = "0400";
          sopsFile = "${self.outPath}/.secrets/nix.yaml";
        in
        {
          nix_conf = {
            inherit mode sopsFile;
            group = "root";
            owner = "root";
            path = "/root/.config/nix/nix.conf";
          };
          nix_conf2 = {
            inherit mode sopsFile;
            group = name;
            owner = name;
            path = "/home/${name}/.config/nix/nix.conf";
          };
        };
    };
    systemd.tmpfiles.settings."01-agekeys" = {
      "/var/lib/sops-nix" = {
        d = {
          mode = "1700";
          group = "root";
          user = "root";
        };
        e = {
          mode = "1700";
          group = "root";
          user = "root";
        };
      };
      "/var/lib/sops-nix/age_key".z = {
        mode = "0600";
        group = "root";
        user = "root";
      };
    };
  };
}
