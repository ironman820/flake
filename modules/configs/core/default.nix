{
  inputs,
  moduleWithSystem,
  self,
  ...
}:
{
  flake = {
    nixosModules.core = moduleWithSystem (
      perSystem@{ inputs', ... }: { lib, pkgs, ... }: {
        imports = with self.nixosModules; [
          bash
          boot
          # emacs
          fonts
          git
          homeManager
          java
          localisation
          nix
          python
          servers
          sops
          ssh
          topology
          userIronman
          userRoot
        ];
        environment.systemPackages = with pkgs; [
          cifs-utils
          dig
          entr
          enum4linux
          # inputs'.snowfall-flake.packages.flake
          fping
          fzf
          gcc
          glibc
          gnumake
          inetutils
          jq
          lz4
          fastfetch
          nix-ld
          nix-output-monitor
          nixos-anywhere
          nodejs
          ntfs3g
          nvd
          p7zip
          pciutils
          pv
          qrencode
          rclone
          ripgrep
          rsync
          steam-run
          unrar
          unzip
          wget
          yq
          zip
        ];
        nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
        programs.mtr.enable = true;
        security.sudo.execWheelOnly = true;
        system.stateVersion = "25.05";
      }
    );
    homeConfigurations.core.imports = [
      self.homeModules.core
    ];
    homeModules.core = { lib, pkgs, ... }: {
      imports = (
        with self.homeModules;
        [
          atuin
          bash
          bat
          btop
          direnv
          eza
          git
          gpg
          just
          nix
          nixvim
          python
          ssh
          starship
          tealdeer
          tmux
          inputs.tokyonight.homeManagerModules.default
        ]
      );
      home = {
        sessionPath = [
          "$HOME/bin"
          "$HOME/.local/bin"
        ];
        shellAliases = {
          ".." = "cd ..";
          "..." = "cd ../..";
          "...." = "cd ../../..";
          df = "${lib.getExe pkgs.duf} -only local";
          du = "${lib.getExe pkgs.dust} -xd1 --skip-total";
        };
        stateVersion = "25.05";
      };
      programs = {
        home-manager.enable = true;
        zoxide = {
          enable = true;
          enableBashIntegration = true;
        };
      };
      services.udiskie = {
        enable = true;
        tray = "never";
      };
      tokyonight = {
        enable = true;
        style = "night";
      };
      xdg.enable = true;
    };
  };
}
