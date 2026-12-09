{
  flake = {
    nixosModules.emacs = {
      services.emacs = {
        enable = true;
      };
    };
    homeModules.emacs = { config, ... }: {
      home.sessionPath = [
        "${config.xdg.configHome}/emacs/bin"
      ];
    };
  };
}
