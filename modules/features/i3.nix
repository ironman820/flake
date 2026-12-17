{
  self,
  ...
}:
{
  flake = {
    nixosModules.i3 = {
      ironman.i3 = true;
      services.xserver.windowManager.i3.enable = true;
    };
    homeModules.i3 =
      { config, lib, osConfig, ... }:
      let
        cfg = osConfig.ironman;
        mod = config.xsession.windowManager.i3.config.modifier;
      in
      {
        imports = with self.homeModules; [
          picom
          rofi
        ];
        home.packages =
          if (isNull cfg.browser) then
            [ ]
          else
            [
              cfg.browser.package
            ];
        xsession.windowManager.i3 = {
          enable = true;
          config = {
            bars = [ ];
            keybindings = lib.mkOptionDefault {
              "${mod}+0" = null;
              "${mod}+6" = null;
              "${mod}+7" = null;
              "${mod}+8" = null;
              "${mod}+9" = null;
              "${mod}+e" = "exec thunar";
              "${mod}+h" = "focus left";
              "${mod}+i" = "mode resize";
              "${mod}+j" = "focus down";
              "${mod}+k" = "focus up";
              "${mod}+l" = "focus right";
              "${mod}+q" = "kill";
              "${mod}+r" = "exec rofi -show drun";
              "${mod}+w" = if (isNull cfg.browser) then null else "exec ${cfg.browser.executable}";
              "${mod}+Down" = null;
              "${mod}+Left" = null;
              "${mod}+Right" = null;
              "${mod}+Up" = null;
              "${mod}+Shift+0" = null;
              "${mod}+Shift+6" = null;
              "${mod}+Shift+7" = null;
              "${mod}+Shift+8" = null;
              "${mod}+Shift+9" = null;
              "${mod}+Shift+e" = null;
              "${mod}+Shift+h" = "move left";
              "${mod}+Shift+j" = "move down";
              "${mod}+Shift+k" = "move up";
              "${mod}+Shift+l" = "move right";
              "${mod}+Shift+q" = "exec rpowermenu";
              "${mod}+Shift+Down" = null;
              "${mod}+Shift+Left" = null;
              "${mod}+Shift+Right" = null;
              "${mod}+Shift+Up" = null;
            };
            modifier = "Mod4";
            startup = [
              # {
              #   command = "xfce4-panel";
              #   notification = false;
              # }
            ];
            terminal = "ghostty";
          };
        };
      };
  };
}
