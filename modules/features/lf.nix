{
  flake.homeModules.lf = {
    programs.lf = {
      enable = true;
      keybindings = {
        D = "delete";
      };
      settings = {
        dirpreviews = true;
        hidden = true;
        icons = true;
        number = true;
        relativenumber = true;
      };
    };
  };
}
