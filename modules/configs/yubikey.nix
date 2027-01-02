{
  self,
  ...
}:
{
  flake = {
    nixosModules.yubikey =
      {
        config,
        pkgs,
        ...
      }:
      {
        environment = {
          shellInit = ''
            gpg-connect-agent /bye
            export SSH_AUTH_SOCK=$(gpgconf --list-dirs agent-ssh-socket)
          '';
          systemPackages = with pkgs; [
            gnupg
            yubikey-personalization
          ];
        };
        hardware.gpgSmartcards.enable = true;
        programs = {
          gnupg.agent = {
            enable = true;
            enableSSHSupport = true;
          };
          ssh = {
            enableAskPassword = true;
            startAgent = false;
          };
        };
        security.pam.u2f = {
          enable = true;
          settings = {
            cue = true;
            origin = "pam://ironman";
          };
        };
        services = {
          gnome.gcr-ssh-agent.enable = false;
          pcscd.enable = true;
          udev.packages = [
            pkgs.yubikey-personalization
          ];
          yubikey-agent.enable = true;
        };
        sops.secrets.yb_keys =
          let
            inherit (config.ironman.user) name;
          in
          {
            format = "binary";
            group = name;
            mode = "0400";
            owner = name;
            path = "/home/${name}/.config/Yubico/u2f_keys";
            sopsFile = "${self.outPath}/.secrets/yb_keys.sops";
          };
      };
    homeModules.yubikey = {
      programs.gpg.scdaemonSettings = {
        reader-port = "Yubico";
        disable-ccid = true;
        pcsc-shared = true;
      };
    };
  };
}
