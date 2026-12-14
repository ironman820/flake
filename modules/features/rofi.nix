{ moduleWithSystem, ... }: {
  flake.homeModules.rofi = moduleWithSystem (
    perSystem@{ self', ... }: { config, pkgs, ... }: {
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
          show-icons = true;
          icon-theme = "Material-Black-Cherry-Numix";
          display-drun = "";
          drun-display-format = "{name}";
          disable-history = false;
          fullscreen = false;
          hide-scrollbar = true;
          sidebar-mode = false;
        };
        theme =
          let
            inherit (config.lib.formats.rasi) mkLiteral;
          in
          {
            # https://github.com/dctxmei/rofi-themes/blob/master/1080p/launchers/misc/slingshot.rasi
            # Author  : Aditya Shakya
            # Mail    : adi1090x@gmail.com
            # Github  : @adi1090x
            # Twitter : @adi1090x

            # /* -- Light-- */
            "*" = {
              background = mkLiteral "#FFFFFF";
              background-alt = mkLiteral "#FFFFFF";
              # background-bar = mkLiteral "#D7D7D7";
              background-bar = mkLiteral "#1665CA";
              foreground = mkLiteral "#000000";
              # accent = mkLiteral "#808080";
              accent = mkLiteral "#2678DC";
            };
            #
            # /* -- Dark -- */
            #
            # * {
            #     background:                     #3E4148FF;
            #     background-alt:                 #00000000;
            #     background-bar:                 #363A3FFF;
            #     foreground:                     #F5F5F5FF;
            #     accent:			            	#00000066;
            # }

            window = {
              transparency = "none";
              background-color = mkLiteral "@background";
              text-color = mkLiteral "@foreground";
              border = mkLiteral "0px";
              border-color = mkLiteral "@accent";
              border-radius = mkLiteral "4px";
              width = mkLiteral "32%";
              location = mkLiteral "northwest";
              x-offset = mkLiteral "10px";
              y-offset = mkLiteral "50px";
            };

            prompt = {
              enabled = true;
              padding = mkLiteral "0.30% 0.5% 0% 0%";
              background-color = mkLiteral "@background-alt";
              text-color = mkLiteral "@foreground";
              font = "FantasqueSansMono Nerd Font 10";
            };

            entry = {
              background-color = mkLiteral "@background-alt";
              text-color = mkLiteral "@foreground";
              placeholder-color = mkLiteral "@foreground";
              expand = true;
              horizontal-align = 0;
              placeholder = "Search Applications";
              padding = mkLiteral "-0.15% 0% 0% 0%";
              blink = true;
            };

            inputbar = {
              children = map mkLiteral [
                "prompt"
                "entry"
              ];
              background-color = mkLiteral "@background";
              text-color = mkLiteral "@foreground";
              expand = false;
              border = mkLiteral "0.1%";
              border-radius = mkLiteral "4px";
              border-color = mkLiteral "@accent";
              margin = mkLiteral "0% 0% 0% 0%";
              padding = mkLiteral "0.50%";
            };

            listview = {
              background-color = mkLiteral "@background-alt";
              columns = 1;
              # lines = 3;
              spacing = mkLiteral "0%";
              cycle = false;
              dynamic = true;
              layout = mkLiteral "vertical";
            };

            mainbox = {
              background-color = mkLiteral "@background-alt";
              border = mkLiteral "0% 0% 0% 0%";
              border-radius = mkLiteral "0% 0% 0% 0%";
              border-color = mkLiteral "@accent";
              children = map mkLiteral [
                "inputbar"
                "listview"
              ];
              spacing = mkLiteral "1%";
              padding = mkLiteral "1.25% 0.65% 1.25% 0.65%";
            };

            element = {
              background-color = mkLiteral "@background-alt";
              text-color = mkLiteral "@foreground";
              orientation = mkLiteral "horizontal";
              border-radius = mkLiteral "0%";
              padding = mkLiteral "0% 0% 1% 0%";
            };

            element-icon = {
              size = mkLiteral "24px";
              border = mkLiteral "0px";
              margin = mkLiteral "0.5% 0.5% -0.5% 0.5%";
            };

            element-text = {
              expand = true;
              horizontal-align = mkLiteral "0.5";
              vertical-align = mkLiteral "0.5";
              margin = mkLiteral "0.5% 0.5% -0.5% 0.5%";
            };

            "element selected" = {
              background-color = mkLiteral "@background-bar";
              text-color = mkLiteral "@foreground";
              border = mkLiteral "0.1%";
              border-radius = mkLiteral "4px";
              border-color = mkLiteral "@accent";
            };
          };
        tokyonight.enable = false;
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
