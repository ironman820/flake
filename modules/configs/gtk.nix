{
  inputs,
  moduleWithSystem,
  self,
  ...
}:
{
  flake = {
    nixosModules.gtk = moduleWithSystem (
      perSystem@{ ... }:
      _: {
      }
    );
    homeModules.gtk = moduleWithSystem (
      perSystem@{ self', ... }:
      { pkgs, ... }:
      let
        cursorTheme = {
          name = "ComixCursors-Opaque-Black";
          package = pkgs.comixcursors.Opaque_Black;
          size = 24;
        };
        extraConfig.Settings = ''
          gtk-application-prefer-dark-theme=1
        '';
        iconTheme = {
          name = "Material-Black-Blueberry-3.36";
          package = self'.packages.material-black-colors-icons;
        };
        theme = {
          name = "Material-Black-Blueberry";
          package = self'.packages.material-black-colors-desktop;
        };
      in
      {
        gtk = {
          enable = true;
          colorScheme = "dark";
          gtk3 = {
            inherit
              cursorTheme
              extraConfig
              iconTheme
              theme
              ;
            enable = true;
          };
          gtk4 = {
            inherit
              cursorTheme
              extraConfig
              iconTheme
              theme
              ;
            enable = true;
          };
        };
      }
    );
  };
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
            homepage = "https://github.com/rtlewis1/tree/GTK/Material-Black-Colors-Desktop";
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
            cp -r * $out/share/icons/
            rm $out/share/icons/README.md
            rm $out/share/icons/MB-*.jpg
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
      };
    };
}
