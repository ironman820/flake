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
        inherit (lib.types)
          nullOr
          package
          str
          submodule
          ;
      in
      {
        imports = with self.nixosModules; [
          extraGuiApps
        ];
        options.ironman = {
          browser = mkOption {
            default = {
              executable = "zen";
              package = inputs'.zen-browser.packages.default;
            };
            description = "Default browser";
            type = nullOr (submodule {
              options = {
                executable = mkOption {
                  description = "Name of the program to run";
                  type = str;
                };
                package = mkOption {
                  description = "Package for the browser";
                  type = package;
                };
              };
            });
          };
          emacs = mkEnableOption "Install the home emacs module";
          i3 = mkEnableOption "Enable i3 home config";
          irc = mkEnableOption "Install an IRC client";
          kineticwe = mkEnableOption "Using Kinetic Window Environment";
          laptop = mkEnableOption "Is this system a laptop?";
          netbook = mkEnableOption "Is this system a netbook";
          plasma = mkEnableOption "Use the plasma DE";
          server = {
            lxc = mkEnableOption "This server is an LXC container";
            unattended = mkEnableOption "This server is an unattended server";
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
          workstation = mkEnableOption "Is this system a workstation?";
          workWorkstation = mkEnableOption "If this machine is a work workstation.";
          xfce = mkEnableOption "Load XFCE home module?";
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
          i3
          irc
          netbook
          plasma
          sync
          workstation
          workWorkstation
          xfce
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
          if workstation then
            (with self.homeModules; [
              extraGuiApps
              flatpak
              ghostty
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
          if i3 then
            [
              self.homeModules.i3
            ]
          else
            [ ]
        )
        ++ (
          if plasma then
            [
              self.homeModules.plasma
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
          if xfce then
            [
              self.homeModules.xfce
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
          programs.tmux = mkIf workstation {
            shortcut = "Space";
          };
        };
      };
  };
}
