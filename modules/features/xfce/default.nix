{ moduleWithSystem, self, ... }: {
  flake = {
    nixosModules.xfce = moduleWithSystem (
      perSystem@{ inputs', self', ... }:
      { pkgs, ... }:
      {
        imports = with self.nixosModules; [
          i3
          thunar
          wintc
        ];
        environment = {
          systemPackages = (
            with pkgs;
            [
              blueman
              catfish
              self'.packages.bonafides-gtk-themes
              file-roller
              font-manager
              gigolo
              gnome-disk-utility
              libqalculate
              orca
              pavucontrol
              qalculate-gtk
              unzip
              wmctrl
              kdePackages.okular
              orage
              # xarchiver
              inputs'.nixpkgs-stable.legacyPackages.xarchiver
              xclip
              xcolor
              xdo
              xdotool
              xev
              xfce4-clipman-plugin
              xfce4-cpugraph-plugin
              xfce4-fsguard-plugin
              xfce4-genmon-plugin
              xfce4-i3-workspaces-plugin
              xfce4-netload-plugin
              xfce4-panel
              xfce4-panel-profiles
              xfce4-pulseaudio-plugin
              xfce4-systemload-plugin
              xfce4-weather-plugin
              xfce4-whiskermenu-plugin
              xfce4-xkb-plugin
              xfce4-appfinder
              xfce4-dict
              xfdashboard
              xsel
              xtitle
            ]
          );
          xfce.excludePackages = [
            pkgs.xfce4-terminal
          ];
        };
        ironman.xfce = true;
        programs.dconf.enable = true;
        security.pam.services.gdm.enableGnomeKeyring = true;
        services = {
          blueman.enable = true;
          displayManager.defaultSession = "xfce+i3";
          gnome.gnome-keyring.enable = true;
          xserver = {
            enable = true;
            desktopManager = {
              xfce = {
                enable = true;
                enableScreensaver = false;
                enableXfwm = false;
                noDesktop = true;
              };
              xterm.enable = false;
            };
            displayManager.lightdm.extraSeatDefaults = ''
              usre-session=xfce+i3
            '';
            excludePackages = [ pkgs.xterm ];
          };
        };
        xdg.portal.extraPortals = [
          pkgs.xdg-desktop-portal-gtk
        ];
      }
    );
    homeModules.xfce =
      {
        lib,
        pkgs,
        osConfig,
        ...
      }:
      {
        imports = with self.homeModules; [
          gtk
          wintc
        ];
        systemd.user.services.ironmanPanel =
          let
            conf = ./winxp.tar.bz2;
            app = lib.getExe pkgs.xfce4-panel-profiles;
          in
          {
            Unit.Description = "Set the panel look";
            Service = {
              Type = "oneshot";
              ExecStart = "${app} load ${conf}";
            };
            Install.WantedBy = [ "default.target" ];
          };
        xfconf = {
          enable = true;
          settings = {
            keyboards."Default/Numlock" = false;
            xfce4-keyboard-shortcuts = {
              "commands/custom/override" = true;
              "commands/custom/<Alt>F1" = null;
              "commands/custom/<Alt>F2" = null;
              "commands/custom/<Alt>F2/startup-notify" = null;
              "commands/custom/<Alt>F3" = null;
              "commands/custom/<Alt>F3/startup-notify" = null;
              "commands/custom/<Alt>Print" = null;
              "commands/custom/<Alt><Super>s" = null;
              "commands/custom/HomePage" = null;
              "commands/custom/<Primary><Alt>Delete" = null;
              "commands/custom/<Primary><Alt>Escape" = null;
              "commands/custom/<Primary><Alt>f" = null;
              "commands/custom/<Primary><Alt>l" = null;
              "commands/custom/<Primary><Alt>t" = null;
              "commands/custom/<Primary>Escape" = null;
              "commands/custom/<Primary><Shift>Escape" = null;
              "commands/custom/Print" = null;
              "commands/custom/<Shift>Print" = null;
              "commands/custom/<Super>e" = null;
              "commands/custom/<Super>p" = null;
              "commands/custom/<Super>r" = null;
              "commands/custom/<Super>r/startup-notify" = null;
              "commands/custom/XF86Display" = null;
              "commands/custom/XF86Mail" = null;
              "commands/custom/XF86WWW" = null;
            };
            xfce4-notifyd = {
              "notify-location" = "bottom-right";
              "theme" = "XP-Balloon";
            };
            xfce4-power-manager."show-tray-icon" = if osConfig.ironman.laptop then true else false;
            xsettings = {
              "Gtk/CursorThemeName" = "standard-with-shadow";
              "Gtk/CursorThemeSize" = 36;
              "Gtk/FontName" = "Tahoma 10";
              "Net/EnableEventSounds" = "true";
              "Net/EnableInputFeedbackSounds" = "true";
              "Net/SoundThemeName" = "Windows XP Default";
            };
          };
        };
      };
  };
}
