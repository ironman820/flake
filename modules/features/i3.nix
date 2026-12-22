{
  inputs,
  moduleWithSystem,
  self,
  ...
}:
{
  flake = {
    nixosModules.i3 = {
      ironman.i3 = true;
      services.xserver.windowManager.i3.enable = true;
    };
    homeModules.i3 = moduleWithSystem (
      perSystem@{ self', ... }:
      {
        config,
        lib,
        osConfig,
        pkgs,
        ...
      }:
      let
        cfg = osConfig.ironman;
        mod = config.xsession.windowManager.i3.config.modifier;
      in
      {
        imports = with self.homeModules; [
          betterlockscreen
          lf
          picom
          rofi
        ];
        home.packages = [
          (pkgs.betterlockscreen.overrideAttrs { withDunst = false; })
        ]
        ++ (
          if (isNull cfg.browser) then
            [ ]
          else
            [
              cfg.browser.package
            ]
        );
        systemd.user = {
          services.fehwalls = {
            Unit.Description = "Rotate the wallpaper background";
            Service = {
              Type = "oneshot";
              ExecStart = "${lib.getExe pkgs.feh} ${config.home.homeDirectory}/Wallpapers --recursive --randomize --bg-fill";
            };
          };
          timers.fehwalls = {
            Unit = {
              After = [
                "picom.service"
              ];
              Description = "Automatically rotate wallpapers";
            };
            Timer = {
              OnBootSec = "30";
              OnUnitActiveSec = "1min";
            };
            Install.WantedBy = [ "timers.target" ];
          };
        };
        xsession.windowManager.i3 = {
          enable = true;
          config = {
            bars = [ ];
            focus.followMouse = false;
            gaps = {
              inner = 10;
              outer = 5;
              smartBorders = "on";
              smartGaps = "on";
            };
            keybindings = lib.mkOptionDefault {
              "${mod}+0" = null;
              "${mod}+6" = null;
              "${mod}+7" = null;
              "${mod}+8" = null;
              "${mod}+9" = null;
              "${mod}+c" = "exec rofi -show calc";
              "${mod}+e" = "exec thunar";
              "${mod}+h" = "focus left";
              "${mod}+i" = "mode resize";
              "${mod}+j" = "focus down";
              "${mod}+k" = "focus up";
              "${mod}+l" = "focus right";
              "${mod}+m" = "fullscreen toggle";
              "${mod}+o" = "mode layout";
              "${mod}+q" = "kill";
              "${mod}+r" = "exec rofi -show drun";
              "${mod}+s" = null;
              "${mod}+v" = null;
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
              "${mod}+Shift+f" = "floating toggle";
              "${mod}+Shift+h" = "move left";
              "${mod}+Shift+j" = "move down";
              "${mod}+Shift+k" = "move up";
              "${mod}+Shift+l" = "move right";
              "${mod}+Shift+q" = "exec rpowermenu";
              "${mod}+Shift+x" = "exec betterlockscreen -l --off 30";
              "${mod}+Shift+Down" = null;
              "${mod}+Shift+Left" = null;
              "${mod}+Shift+Right" = null;
              "${mod}+Shift+Space" = null;
              "${mod}+Shift+Up" = null;
              "Print" = "exec xfce4-screenshooter";
            };
            modes = lib.mkOptionDefault {
              layout = {
                Escape = "mode default";
                Return = "mode default";
                m = "layout toggle split; mode default";
                s = "layout tabbed; mode default";
              };
            };
            modifier = "Mod4";
            startup = [
              {
                always = true;
                command = "betterlockscreen -u ~/Wallpapers";
                notification = false;
              }
            ];
            terminal = "ghostty --gtk-single-instance=true";
            window = {
              border = 2;
              titlebar = false;
            };
          };
        };
      }
    );
  };
  perSystem =
    {
      # config,
      # inputs',
      pkgs,
      # system,
      ...
    }:
    {
      packages = {
      };
    };
}
