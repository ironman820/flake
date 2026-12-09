{ moduleWithSystem, ... }: {
  flake.homeModules.rofi = moduleWithSystem (
    perSystem@{ self', ... }: { pkgs, ... }: {
      home.packages = [
        self'.packages.rpowermenu
      ];
      programs.rofi = {
        enable = true;
        plugins = with pkgs; [
          rofi-bluetooth
          rofi-calc
          rofi-network-manager
          rofi-power-menu
          rofi-screenshot
          rofi-vpn
        ];
        settings = {
          modes = "window,drun,run,ssh,calc";
        };
      };
    }
  );
  perSystem =
    {
      # config,
      # self',
      # inputs',
      lib,
      pkgs,
      # system,
      ...
    }:
    {
      # apps.NAME = {
      #   meta.description = "";
      #   program = self'.packages.NAME;
      # };
      packages.rpowermenu = pkgs.writeShellScriptBin "rpowermenu" ''
        ${lib.getExe pkgs.rofi} -show power-menu -modi power-menu:${lib.getExe pkgs.rofi-power-menu}
      '';
    };
}
