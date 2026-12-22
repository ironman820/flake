{
  flake.homeModules.betterlockscreen = { pkgs, ... }: {
    services.betterlockscreen = {
      enable = true;
      package = pkgs.betterlockscreen.overrideAttrs { withDunst = false; };
      arguments = [
        "--off"
        "30"
      ];
    };
  };
}
