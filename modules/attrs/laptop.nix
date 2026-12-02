{
  self,
  moduleWithSystem,
  ...
}:
{
  flake.nixosModules.laptop = moduleWithSystem (
    perSystem@{ self', ... }: { lib, pkgs, ... }: {
      imports = (
        with self.nixosModules;
        [
          core
          docker
          driveShares
          firmware
          flatpak
          ghostty
          gpg
          guiApps
          # hopmatrix
          networkManager
          networkProfiles
          plasma
          sound
          syncthing
          virtualHost
          winbox
          yubikey
        ]
      );
      environment.systemPackages =
        (with pkgs; [
          caligula
          deploy-rs
          fetch
          ffmpeg
          freerdp
          graphicsmagick
          gns3-gui
          hplip
          poppler-utils
          wireguard-tools
        ])
        ++ (with self'.packages; [
          idracclient
        ]);
      hardware.bluetooth.enable = true;
      ironman = {
        extraGui = true;
        laptop = true;
      };
      nix = {
        gc = {
          automatic = true;
          dates = "weekly";
          options = "--delete-older-than 7d";
        };
        optimise.automatic = true;
        settings.auto-optimise-store = true;
      };
      programs = {
        # hopmatrix.enable = true;
        system-config-printer.enable = true;
      };
      services = {
        avahi.enable = true;
        logind.settings.Login = {
          KillUserProcesses = true;
          HandleLidSwitchExternalPower = "ignore";
        };
        printing = {
          enable = true;
          cups-pdf = {
            enable = true;
            instances.pdf.settings.Out = "\${HOME}/PDF";
          };
          drivers = with pkgs; [
            gutenprint
            hplip
          ];
        };
        udisks2.enable = true;
      };
      systemd = {
        settings.Manager = {
          DefaultTimeoutStopSec = "10s";
        };
        tmpfiles.settings."10-hibernation"."/sys/power/image_size".w.argument = "0";
      };
      zramSwap.enable = lib.mkDefault true;
    }
  );
}
