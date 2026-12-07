{
  self,
  moduleWithSystem,
  ...
}:
{
  flake = {
    nixosModules.userIronman = moduleWithSystem (
      perSystem@{ inputs', ... }:
      {
        config,
        lib,
        pkgs,
        ...
      }:
      let
        inherit (lib) mkEnableOption mkOption;
        inherit (lib.types) bool package str;
      in
      {
        imports = with self.nixosModules; [
          extraGuiApps
        ];
        options.ironman = {
          browser = mkOption {
            default = inputs'.zen-browser.packages.default;
            description = "Default browser to open with launchers";
            type = package;
          };
          emacs = mkEnableOption "Install the home emacs module";
          irc = mkEnableOption "Install an IRC client";
          kineticwe = mkEnableOption "Using Kinetic Window Environment";
          laptop = mkOption {
            default = false;
            description = "Is this system a laptop?";
            type = bool;
          };
          netbook = mkOption {
            default = false;
            description = "Is this system a netbook";
            type = bool;
          };
          qtile = mkEnableOption "Enable qTile home module";
          server = {
            lxc = mkOption {
              default = false;
              description = "This server is an LXC container";
              type = bool;
            };
            unattended = mkOption {
              default = false;
              description = "This server is an unattended server";
              type = bool;
            };
          };
          sync = mkEnableOption "Enable syncthing modules";
          terminal = mkOption {
            default = pkgs.ghostty;
            description = "Default terminal emulator to open with launchers";
            type = package;
          };
          user = {
            name = mkOption {
              type = str;
              default = "ironman";
              description = "User name to pass to other functions";
            };
            fullName = mkOption {
              type = str;
              default = "Nicholas Eastman";
              description = "The user's full name";
            };
            email = {
              bob = mkOption {
                type = str;
                default = "nicholas.m.eastman";
                description = "The user's email address";
              };
              site = mkOption {
                type = str;
                default = "gmail.com";
                description = "email domain";
              };
            };
          };
          workWorkstation = mkOption {
            default = false;
            description = "If this machine is a work workstation.";
            type = bool;
          };
        };
        config =
          let
            inherit (config.ironman) laptop netbook;
            inherit (config.ironman.user) fullName name;
          in
          {
            assertions = [
              {
                assertion = !(laptop && netbook);
                message = "For the sake of this configuration, a system CAN NOT be a laptop and a netbook at the same time. Please disable one of those options.";
              }
            ];
            home-manager.users.${name} = self.homeConfigurations.ironman;
            users.groups.${name} = {
              gid = 1000;
            };
            users.users.${name} = {
              group = name;
              isNormalUser = true;
              createHome = true;
              description = fullName;
              extraGroups = [
                "dialout"
                "users"
                "wheel"
              ];
              home = "/home/${name}";
              initialPassword = "@ppl3Sauc3";
              openssh.authorizedKeys.keys = [
                "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIL3Ue/VoEgGG4nzoW3jpiwlnmWApkUyu/j1VmEwiSdy7"
              ];
              uid = 1000;
            };
          };
      }
    );
    homeConfigurations.ironman =
      {
        lib,
        osConfig,
        pkgs,
        ...
      }:
      let
        inherit (lib) mkIf mkOption types;
        inherit (osConfig.ironman)
          emacs
          irc
          laptop
          netbook
          qtile
          sync
          workWorkstation
          ;
      in
      {
        imports = [
          self.homeModules.core
        ]
        ++ (
          if irc then
            [
              self.homeModules.halloy
            ]
          else
            [ ]
        )
        ++ (
          if laptop then
            (with self.homeModules; [
              extraGuiApps
              flatpak
              ghostty
              plasma
              yubikey
            ])
          else
            [ ]
        )
        ++ (
          if netbook then
            (with self.homeModules; [
              extraGuiApps
              flatpak
              ghostty
              xfce
              yubikey
            ])
          else
            [ ]
        )
        ++ (
          if emacs then
            [
              self.homeModules.emacs
            ]
          else
            [ ]
        )
        ++ (
          if sync then
            [
              self.homeModules.syncthing
            ]
          else
            [ ]
        )
        ++ (
          if qtile then
            [
              self.homeModules.qtile
            ]
          else
            [ ]
        );
        options.ironman = {
          server = {
            lxc = mkOption {
              default = osConfig.ironman.server.lxc;
              description = "This server is an LXC container";
              type = types.bool;
            };
            unattended = mkOption {
              default = osConfig.ironman.server.unattended;
              description = "This server is an unattended server";
              type = types.bool;
            };
          };
        };
        config = {
          home.packages = mkIf workWorkstation (
            with pkgs;
            [
              qgis
              wireshark
              zoom-us
            ]
          );
          programs.tmux = mkIf laptop {
            shortcut = "Space";
          };
        };
      };
  };
}
