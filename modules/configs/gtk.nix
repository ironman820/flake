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
      perSystem@{ ... }: { pkgs, ... }: {
        gtk = {
          enable = true;
          colorScheme = "dark";
          cursorTheme = {
            name = "ComixCursors-Opaque-Black";
            package = pkgs.comixcursors.Opaque_Black;
            size = 24;
          };
          # gtk3.extraConfig.Settings = ''
          #   gtk-application-prefer-dark-theme=1
          # '';
          # gtk4.extraConfig.Settings = ''
          #   gtk-application-prefer-dark-theme=1
          # '';
          iconTheme = {
            name = "Numix Dark";
            package = pkgs.numix-icon-theme;
          };
        };
      }
    );
  };
  # perSystem =
  #   {
  #     # config,
  #     self',
  #     # inputs',
  #     pkgs,
  #     # system,
  #     ...
  #   }:
  #   {
  #     apps.gtk = {
  #       meta.description = "";
  #       program = self'.packages.gtk;
  #     };
  #     packages.gtk = inputs.wrappers.lib.wrapPackage (_: {
  #       inherit pkgs;
  #       package = pkgs.gtk;
  #     });
  #   };
}
