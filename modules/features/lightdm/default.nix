{
  inputs,
  moduleWithSystem,
  ...
}:
{
  flake.nixosModules.lightdm = moduleWithSystem (
    perSystem@{ self', ... }:
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      inherit (lib)
        mkDefault
        mkEnableOption
        mkIf
        mkOption
        ;
      inherit (lib.types)
        package
        str
        ;
      cfg = config.services.xserver.displayManager.lightdm.greeters.web;
      webGreeterToml = pkgs.writeText "web-greeter.toml" ''
        layouts = [
          "us", # "en_us" xkb layout
          "latam", # "es_latam" xkb layout
        ]

        # [app]
        [greeter]
        debug-mode = false
        detect-theme-errors = true
        screensaver-timeout = 300
        secure-mode = true
        theme = "${cfg.theme.name}"
        # icon_theme = "Adwaita"
        # time_language = "en-us"

        [features.battery]
        enabled = ${if cfg.battery then "true" else "false"}

        [features.backlight]
        enabled = ${if cfg.backlight then "true" else "false"}
        value = 10
        steps = 0

        # [branding]
        # background-images-dir = "/usr/share/backgrounds"
        # logo-image = "/usr/share/web-greeter/themes/default/img/antergos-logo-user.png"
        # user-image = "/usr/share/web-greeter/themes/default/img/antergos.png"
      '';
    in
    {
      options.services.xserver.displayManager.lightdm.greeters.web = {
        enable = mkEnableOption "Enable web-greeter";
        backlight = mkEnableOption "Enable Backlight control";
        battery = mkEnableOption "Enable battery stats";
        theme = {
          name = mkOption {
            default = "gruvbox";
            description = "Name of the theme to use";
            type = str;
          };
          package = mkOption {
            default = self'.packages.web-greeter;
            description = "Theme package to use";
            type = package;
          };
        };
      };
      config = {
        environment.etc = mkIf cfg.enable {
          "lightdm/web-greeter.toml".source = webGreeterToml;
          "lightdm/web-greeter/themes".source = "${cfg.theme.package.outPath}/share/web-greeter/themes";
        };
        services.xserver = {
          enable = true;
          displayManager.lightdm = {
            enable = true;
            greeter = mkIf cfg.enable (mkDefault {
              name = "web-greeter";
              package = self'.packages.web-greeter.xgreeters;
            });
            greeters = {
              gtk.enable = mkIf cfg.enable false;
              web = {
                enable = mkDefault true;
                # theme = {
                #   name = "WelcomeXP";
                #   package = self'.packages.web-greeter-welcomexp;
                # };
              };
            };
          };
        };
      };
    }
  );
  perSystem = { lib, pkgs, system, ... }: {
    packages = {
      web-greeter =
        let
          inherit (pkgs)
            acpid
            fetchPypi
            glib
            libx11
            lightdm
            linkFarm
            makeWrapper
            python3Packages
            qt6
            stdenv
            typescript
            ;
          dataclass-binder = python3Packages.buildPythonPackage rec {
            pname = "dataclass-binder";
            version = "0.3.5";
            pyproject = true;
            src = fetchPypi {
              pname = "dataclass_binder";
              inherit version;
              hash = "sha256-nk5F1CLVhQU/VBk+/HYUTRHqHvkBMwctYs+gngN1PvU=";
            };
            build-system = [ python3Packages.poetry-core ];
            doCheck = false;
            pythonImportsCheck = [ "dataclass_binder" ];
          };

          pythonEnv = python3Packages.python.withPackages (ps: [
            ps.pygobject3
            ps.pyside6
            ps.inotify
            dataclass-binder
          ]);

          src = lib.cleanSource inputs.web-greeter;
        in
        stdenv.mkDerivation (finalAttrs: {
          pname = "web-greeter";
          version = "4.0.0";

          inherit src;

          nativeBuildInputs = [
            makeWrapper
            qt6.wrapQtAppsHook
            typescript
          ];

          buildInputs = [
            libx11
            qt6.qtbase
            qt6.qtwebengine
          ];

          dontWrapQtApps = true; # The wrapper below applies qtWrapperArgs itself

          postPatch = ''
            substituteInPlace src/cli.py src/config.py \
                --replace-fail '/usr/share/web-greeter/themes' "/etc/lightdm/web-greeter/themes"
            substituteInPlace data/web-xgreeter.desktop \
                --replace-fail 'Exec=web-greeter' "Exec=$out/bin/web-greeter"
          '';

          buildPhase = ''
            runHook preBuild

            # Nix skips submodules unless asked, and the themes are one; say so rather than failing inside tsc
            if [ ! -d themes/themes ]; then
                echo "themes submodule missing: fetch this flake with ?submodules=1" >&2
                exit 1
            fi

            $CC -shared -fPIC -o src/bindings/_screensaver.so src/bindings/screensaver.c -lX11

            # rcc resolves the qrc entries relative to its own working directory
            (cd src/resources && ${qt6.qtbase}/libexec/rcc -g python resources.qrc -o rc_resources.py)

            for theme in gruvbox dracula; do
                tsc --build themes/themes/$theme/tsconfig.json
            done

            runHook postBuild
          '';

          installPhase = ''
            runHook preInstall

            mkdir -p $out/share/web-greeter/themes
            cp -r src $out/share/web-greeter/app
            cp -r themes/themes/_vendor $out/share/web-greeter/_vendor
            cp -r themes/themes/gruvbox themes/themes/dracula themes/themes/simple $out/share/web-greeter/themes/

            install -Dm644 data/web-greeter.toml -t $out/share/web-greeter
            install -Dm644 data/web-xgreeter.desktop $out/share/xgreeters/web-greeter.desktop
            install -Dm644 data/com.github.jezerm.web-greeter.svg -t $out/share/icons/hicolor/scalable/apps
            install -Dm644 data/web-greeter.1 -t $out/share/man/man1

            # QtWebEngine is told where its helper process and data live, since otherwise it looks under qtbase and aborts
            makeWrapper ${pythonEnv}/bin/python $out/bin/web-greeter \
                --add-flags $out/share/web-greeter/app/__main__.py \
                "''${qtWrapperArgs[@]}" \
                --prefix GI_TYPELIB_PATH : "${
                  lib.makeSearchPath "lib/girepository-1.0" [
                    lightdm
                    glib.out
                  ]
                }" \
                --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ lightdm ]}" \
                --set-default QTWEBENGINEPROCESS_PATH "${qt6.qtwebengine}/libexec/QtWebEngineProcess" \
                --set-default QTWEBENGINE_RESOURCES_PATH "${qt6.qtwebengine}/resources" \
                --set-default QTWEBENGINE_LOCALES_PATH "${qt6.qtwebengine}/qtwebengine_locales" \
                --prefix PATH : "${lib.makeBinPath [ acpid ]}" # acpi_listen, without which the battery reading never refreshes

            runHook postInstall
          '';

          # LightDM points greeters-directory at a bare directory of .desktop files, not at a package
          passthru.xgreeters = linkFarm "web-greeter-xgreeters" [
            {
              path = "${finalAttrs.finalPackage}/share/xgreeters/web-greeter.desktop";
              name = "web-greeter.desktop";
            }
          ];

          meta = {
            description = "LightDM greeter themeable with HTML, CSS and JavaScript";
            homepage = "https://github.com/JezerM/web-greeter";
            license = lib.licenses.gpl3Plus;
            platforms = lib.platforms.linux;
            mainProgram = "web-greeter";
          };
        });
      web-greeter-welcomexp =
        let
          pkgs = import inputs.nixpkgs {
            inherit system;
            config.allowUnfree = true;
          };
          tahomabd = ./tahomabd.ttf;
          fradmit = ./FRADMIT.TTF;
        in
        pkgs.stdenvNoCC.mkDerivation {
          pname = "web-greeter-welcomexp";
          version = "0-unstable-2026-09-21";

          src = inputs.web-greeter-welcomexp;

          buildInputs = [
            pkgs.corefonts
          ];

          installPhase = ''
            runHook preInstall
            mkdir -p $out/share/web-greeter/themes/WelcomeXP
            cp -r * $out/share/web-greeter/themes/WelcomeXP/
            mkdir -p $out/share/web-greeter/themes/WelcomeXP/fonts
            cp ${pkgs.corefonts.outPath}/share/fonts/truetype/Tahoma.ttf $out/share/web-greeter/themes/WelcomeXP/fonts/tahoma.ttf
            cp ${tahomabd} $out/share/web-greeter/themes/WelcomeXP/fonts/tahomabd.ttf
            cp ${fradmit} $out/share/web-greeter/themes/WelcomeXP/fonts/FRADMIT.TTF
            runHook postInstall
          '';

          dontFixup = true;

          meta = {
            description = "WelcomeXP web-greeter theme";
            homepage = "https://github.com/mshernandez5/WelcomeXP";
            platforms = lib.platforms.all;
            license = [
              lib.licenses.mit
            ];
          };
        };
      weirdlock = pkgs.stdenvNoCC.mkDerivation {
        pname = "weirdlock";
        version = "0-unstable-2026-11-20";

        src = inputs.weirdlock;

        installPhase = ''
          runHook preInstall
          mkdir -p $out/share/web-greeter/themes/weirdlock
          cp index.html index.yml config.js $out/share/web-greeter/themes/weirdlock/
          runHook postInstall
        '';

        dontFixup = true;

        meta = {
          description = "weirdlock web-greeter theme";
          homepage = "https://github.com/ziad144/weirdlock";
          platforms = lib.platforms.all;
          license = [
            lib.licenses.mit
          ];
        };
      };
    };
  };
}
