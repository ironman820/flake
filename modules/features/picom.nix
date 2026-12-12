{
  flake.homeModules.picom = {
    services.picom = {
      enable = true;
      extraArgs = [
        "--inactive-dim 0.1"
      ];
      fade = true;
      inactiveOpacity = 0.8;
      opacityRules = [
        "100:class_i = 'rofi'"
      ];
      shadow = true;
    };
  };
}
