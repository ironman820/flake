{
  flake.homeModules.rofi = { pkgs, ... }: {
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
    };
  };
}
