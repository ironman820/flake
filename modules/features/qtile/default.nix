{
  inputs,
  moduleWithSystem,
  self,
  ...
}:
{
  flake = {
    nixosModules.qtile = moduleWithSystem (
      perSystem@{ inputs', ... }:
      { pkgs, ... }:
      let
        qtile-extras = pkgs.python314Packages.qtile-extras.overridePythonAttrs {
          src = inputs.qtile-extras;
          doCheck = false;
          patches = [ ];
        };
      in
      {
        imports = with self.nixosModules; [
          lightdm
          thunar
          picom
        ];
        environment.systemPackages = [
          pkgs.xev
        ];
        ironman.qtile = true;
        services = {
          displayManager.defaultSession = "qtile";
          xserver = {
            enable = true;
            displayManager.lightdm.extraSeatDefaults = ''
              user-session=qtile
            '';
            windowManager.qtile = {
              enable = true;
              extraPackages = p: [
                qtile-extras
              ];
              package = inputs'.qtile.packages.default;
            };
          };
        };
        xdg.portal = {
          config.common.default = "*";
          #   extraPortals = with pkgs; [
          #     xdg-desktop-portal-gtk
          #     xdg-desktop-portal-wlr
          # ];
        };
      }
    );
    homeModules.qtile = {
      imports = with self.homeModules; [
        gtk
        rofi
      ];
      # home.sessionVariables = {
      #   WLR_NO_HARDWARE_CURSORS = 1;
      #   NIXOS_OZONE_WL = 1;
      #   MOZ_ENABLE_WAYLAND = 1;
      #   GDK_BACKEND = "wayland,x11";
      #   ELECTRON_OZONE_PLATFORM_HINT = "auto";
      #   SDL_VIDEODRIVER = "wayland,x11";
      # };
      xdg.configFile."qtile" = {
        source = ./config;
        recursive = true;
      };
      xresources.properties = {
        "Xcursor.size" = 36;
        "Xcursor.theme" = "ComixCursors-Opaque-Slim-Red";
      };
    };
  };
}
