{ self, ... }: {
  flake = {
    nixosModules.qtile =
      { pkgs, ... }:
      {
        imports = [
          self.nixosModules.lightdm
        ];
        services.xserver.windowManager.qtile = {
          enable = true;
          extraPackages =
            p: with p; [
              qtile-extras
            ];
        };
        # xdg.portal = {
        #   config.common.default = "*";
        #   extraPortals = with pkgs; [
        #     xdg-desktop-portal-gtk
        #     xdg-desktop-portal-wlr
        #   ];
        # };
      };
    homeModules.qtile = {
      # home.sessionVariables = {
      #   WLR_NO_HARDWARE_CURSORS = 1;
      #   NIXOS_OZONE_WL = 1;
      #   MOZ_ENABLE_WAYLAND = 1;
      #   GDK_BACKEND = "wayland,x11";
      #   ELECTRON_OZONE_PLATFORM_HINT = "auto";
      #   SDL_VIDEODRIVER = "wayland,x11";
      # };
      # xdg.configFile."qtile/config.py".source = ./config.py;
    };
  };
}
