{
  flake = {
    nixosModules.ghostty =
      {
        config,
        lib,
        pkgs,
        ...
      }:
      {
        options.ironman.ghostty =
          let
            inherit (lib) mkOption types;
          in
          mkOption {
            default = (config.ironman.terminal == pkgs.ghostty);
            description = "Whether to import the full ghostty home module";
            type = types.bool;
          };
      };
    homeModules.ghostty = { lib, osConfig, ... }: {
      programs.ghostty = lib.mkIf osConfig.ironman.ghostty {
        enable = true;
        enableBashIntegration = true;
        settings = {
          background-opacity = 0.95;
          background-blur = true;
          font-family = "IosevkaTerm Nerd Font Mono";
          font-size = 12;
          theme = "rainbows-and-unicorns-arcade";
        };
        systemd.enable = true;
        themes = {
          rainbows-and-unicorns-arcade = {
            cursor-color = "#39ff14";
            cursor-text = "#000000";
            background = "#000000";
            foreground = "#ededed";
            palette = [
              "0=#1a1a1a"
              "1=#ff2a4d"
              "2=#39ff14"
              "3=#fff01f"
              "4=#1f8bff"
              "5=#ff2cf0"
              "6=#00f0ff"
              "7=#c8c8c8"
              "8=#6e6e6e"
              "9=#ff8a1f"
              "10=#8cff75"
              "11=#fff777"
              "12=#6fb4ff"
              "13=#ff7df5"
              "14=#7af7ff"
              "15=#ffffff"
            ];
            selection-background = "#39ff14";
            selection-foreground = "#000000";
          };
        };
        tokyonight.enable = false;
      };
    };
  };
}
