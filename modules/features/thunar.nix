{
  flake = {
    nixosModules.thunar = { pkgs, ... }: {
      programs = {
        thunar = {
          enable = true;
          plugins = with pkgs; [
            thunar-volman
            thunar-vcs-plugin
            thunar-archive-plugin
            thunar-media-tags-plugin
          ];
        };
        xfconf.enable = true;
      };
      services = {
        gvfs.enable = true;
        tumbler.enable = true;
      };
    };
    homeModules.thunar = { pkgs, ... }: {
      gtk = {
        enable = true;
        iconTheme = {
          name = "Numix Dark";
          package = pkgs.numix-icon-theme;
        };
      };
    };
  };
}
