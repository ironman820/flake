{
  flake.homeModules.picom = {
    services.picom = {
      enable = true;
      backend = "glx";
      extraArgs = [
        "--inactive-dim 0.1"
      ];
      fade = true;
      inactiveOpacity = 0.8;
      menuOpacity = 1.0;
      opacityRules = [
        "100:class_i = 'rofi'"
        "100:class_g = 'i3lock'"
        "0:_NET_WM_STATE@:32a *= '_NET_WM_STATE_HIDDEN'"
      ];
      shadow = false;
      wintypes = {
        # Fixes firefox menus
        utility = { opacity = 1.0; };
      };
    };
  };
}
