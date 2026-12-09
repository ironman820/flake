{
  flake.nixosModules.picom = {
    services.picom = {
      enable = true;
      fade = true;
      inactiveOpacity = 0.8;
      shadow = true;
    };
  };
}
