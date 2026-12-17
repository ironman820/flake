{
  flake.nixosModules.guiApps =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        feishin
        # freecad
        google-chrome
        obsidian
        remmina
        udiskie
        vlc
      ];
      programs = {
        appimage = {
          enable = true;
          binfmt = true;
        };
        firefox.enable = true;
      };
      xdg.portal = {
        enable = true;
        xdgOpenUsePortal = true;
      };
    };
}
