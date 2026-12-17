{ moduleWithSystem, self, ... }: {
  flake = {
    nixosModules.xfce = moduleWithSystem (
      perSystem@{ self', ... }:
      { pkgs, ... }:
      {
        imports = with self.nixosModules; [
          i3
          lightdm
          thunar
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
              orage
              xarchiver
              xclip
              xcolor
              xdo
              xdotool
              xev
              xfce4-clipman-plugin
              xfce4-cpugraph-plugin
              xfce4-fsguard-plugin
              xfce4-genmon-plugin
              xfce4-netload-plugin
              xfce4-panel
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
            excludePackages = [ pkgs.xterm ];
          };
        };
        xdg.portal.extraPortals = [
          pkgs.xdg-desktop-portal-gtk
        ];
      }
    );
    homeModules.xfce = {
      imports = [
        self.homeModules.gtk
      ];
      xfconf = {
        enable = true;
        settings = {
          keyboards."Default/Numlock" = false;
          xfce4-keyboard-shortcuts = {
            "commands/custom/override" = true;
          };
          xfce4-panel = {
            "panels" = "[1]";
            "panels/dark-mode" = true;
            "panels/panel-1/icon-size" = 16;
            "panels/panel-1/length" = 100;
            "panels/panel-1/plugin-ids" = "[19,2,3,4,5,6,7,8,9,10]";
            "panels/panel-1/position-locked" = true;
            "panels/panel-1/size" = 26;
            "plugins/plugin-10" = "actions";
            "plugins/plugin-19" = "whiskermenu";
            "plugins/plugin-19/button-title" = "Start";
            "plugins/plugin-19/show-button-title" = true;
            "plugins/plugin-19/view-mode" = 1;
            "plugins/plugin-2" = "tasklist";
            "plugins/plugin-2/grouping" = 1;
            "plugins/plugin-3" = "separator";
            "plugins/plugin-3/expand" = true;
            "plugins/plugin-3/style" = 0;
            "plugins/plugin-4" = "pager";
            "plugins/plugin-5" = "separator";
            "plugins/plugin-5/style" = 0;
            "plugins/plugin-6" = "systray";
            "plugins/plugin-6/square-icons" = true;
            "plugins/plugin-7" = "separator";
            "plugins/plugin-7/style" = 0;
            "plugins/plugin-8" = "clock";
            "plugins/plugin-9" = "separator";
            "plugins/plugin-9/style" = 0;
          };
        };
      };
    };
  };
}
