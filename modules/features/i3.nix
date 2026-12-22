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
          self'.packages.i3-layouts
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
              "${mod}+Shift+h" = "exec i3l move left";
              "${mod}+Shift+j" = "exec i3l move down";
              "${mod}+Shift+k" = "exec i3l move up";
              "${mod}+Shift+l" = "exec i3l move right";
              "${mod}+Shift+q" = "exec rpowermenu";
              "${mod}+Shift+x" = "exec betterlockscreen -l --off 30";
              "${mod}+Shift+Down" = null;
              "${mod}+Shift+Left" = null;
              "${mod}+Shift+Right" = null;
              "${mod}+Shift+Up" = null;
              "Print" = "exec xfce4-screenshooter";
            };
            modes = lib.mkOptionDefault {
              layout = {
                Escape = "mode default";
                Return = "mode default";
                a = "exec i3l autosplit; mode default";
                m = "exec i3l vstack 0.5; mode default";
                s = "exec i3l none; layout stacked; mode default";
              };
            };
            modifier = "Mod4";
            startup = [
              {
                command = "i3-layouts";
                notification = false;
              }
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
        i3-layouts =
          with pkgs.python3Packages;
          buildPythonPackage (finalAttrs: {
            pname = "i3-layouts-fixed";
            version = "0.13.3";
            pyproject = true;

            src = fetchPypi {
              inherit (finalAttrs) pname version;
              hash = "sha256-GGjLocAR9a75aXCQu+0zONyrg+CDhlX8sYF9VQkwrBM=";
            };

            build-system = [
              setuptools
            ];

            dependencies = [
              i3ipc
              pkgs.xdotool
            ];

            doCheck = false;
          });
        i3-master-stack =
          with pkgs.python3Packages;
          buildPythonPackage rec {
            name = "i3-master-stack";
            src = inputs.i3-master-stack;
            build-system = [
              setuptools
            ];
            preBuild = ''
              cat > setup.py << EOF
              from setuptools import setup

              install_requires = [ "i3ipc" ]

              setup(
                name='i3-master-stack',
                #packages=['someprogram'],
                version='0.1.0',
                #author='...',
                #description='...',
                install_requires=install_requires,
                scripts=[
                  'master-stack',
                  'swapper',
                ],
              )
              EOF
            '';
            propagatedBuildInputs = [
              i3ipc
            ];
            pyproject = true;
          };
      };
    };
}
