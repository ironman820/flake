{
  inputs,
  moduleWithSystem,
  ...
}:
{
  flake.homeModules.gtk = moduleWithSystem (
    perSystem@{ self', ... }:
    {
      config,
      lib,
      pkgs,
      ...
    }:
    let
      inherit (lib) mkOption;
      inherit (lib.types)
        int
        package
        str
        submodule
        ;
      cfg = config.ironman.gtk;
      extraConfig.Settings = ''
        gtk-application-prefer-dark-theme=0
      '';
    in
    {
      options.ironman.gtk = {
        cursorTheme = mkOption {
          default = { };
          description = "Set the cursor theme";
          type = submodule {
            options = {
              name = mkOption {
                default = "ComixCursors-Opaque-Slim-Red";
                description = "Name od the theme";
                type = str;
              };
              package = mkOption {
                default = pkgs.comixcursors.Opaque_Slim_Red;
                description = "Package containing the theme";
                type = package;
              };
              size = mkOption {
                default = 36;
                description = "Size of the cursor in px";
                type = int;
              };
            };
          };
        };
        iconTheme = mkOption {
          default = { };
          description = "Icon Theme";
          type = submodule {
            options = {
              name = mkOption {
                default = "Material-Black-Cherry-Numix";
                description = "Name of the Icon Pack";
                type = str;
              };
              package = mkOption {
                default = self'.packages.material-black-colors-icons;
                description = "Package definition of the icons";
                type = package;
              };
            };
          };
        };
        theme = mkOption {
          default = { };
          description = "Theme";
          type = submodule {
            options = {
              name = mkOption {
                default = "Windows XP Royale";
                description = "Name of the Icon Pack";
                type = str;
              };
              package = mkOption {
                default = self'.packages.mintxp-themes;
                description = "Package definition of the icons";
                type = package;
              };
            };
          };
        };
      };
      config.gtk = {
        inherit (cfg) cursorTheme iconTheme theme;
        enable = true;
        colorScheme = "light";
        gtk3 = {
          inherit extraConfig;
        };
        gtk4 = {
          inherit extraConfig;
          inherit (cfg) theme;
        };
      };
    }
  );
  perSystem =
    {
      lib,
      pkgs,
      ...
    }:
    {
      packages = {
        material-black-colors-desktop = pkgs.stdenvNoCC.mkDerivation {
          pname = "material-black-colors-desktop";
          version = "0-unstable-2026-04-07";

          src = inputs.material-black-colors-desktop;
          installPhase = ''
            runHook preInstall
            mkdir -p $out/share/themes
            cp -r * $out/share/themes/
            rm $out/share/themes/README.md
            runHook postInstall
          '';

          dontFixup = true;

          meta = {
            description = "Material Black Colors Desktop";
            homepage = "https://github.com/rtlewis1/GTK/tree/Material-Black-Colors-Desktop";
            maintainers = [ ];
            platforms = lib.platforms.all;
            license = with lib.licenses; [
              gpl3Plus
              mit
            ];
          };
        };
        material-black-colors-icons = pkgs.stdenvNoCC.mkDerivation {
          pname = "material-black-colors-icons";
          version = "0-unstable-2020-12-17";

          src = inputs.material-black-colors-icons;
          installPhase = ''
            runHook preInstall
            mkdir -p $out/share/icons
            cp -r Material-Black-Cherry-Numix $out/share/icons/
            # rm $out/share/icons/README.md
            # rm $out/share/icons/MB-*.jpg
            runHook postInstall
          '';

          dontFixup = true;

          meta = {
            description = "Material Black Colors Icons";
            homepage = "https://github.com/rtlewis1/tree/rtl88-Themes/material-black-COLORS";
            maintainers = [ ];
            platforms = lib.platforms.all;
            license = with lib.licenses; [
              gpl3Plus
              mit
            ];
          };
        };
        mintxp-themes = pkgs.stdenvNoCC.mkDerivation {
          pname = "mintxp-themes";
          version = "0-unstable-2025-10-18";

          src = inputs.mintxp;
          installPhase = ''
            runHook preInstall
            mkdir -p $out/share/themes
            cp -r Theme/.themes/* $out/share/themes/
            runHook postInstall
          '';

          dontFixup = true;

          meta = {
            description = "MintXP Themes";
            homepage = "https://github.com/Kubays120/MintXP/";
            maintainers = [ ];
            platforms = lib.platforms.all;
            license = with lib.licenses; [
              gpl3Plus
              mit
            ];
          };
        };
      };
    };
}
