{
  inputs,
  moduleWithSystem,
  ...
}:
{
  flake.nixosModules.plymouth = moduleWithSystem (
    perSystem@{ self', ... }: { config, lib, ... }: {
      boot.plymouth = {
        enable = lib.mkDefault config.ironman.grub;
        theme = "WindozeXP";
        themePackages = [
          self'.packages.plymouth-windozexp
        ];
      };
    }
  );
  perSystem =
    {
      lib,
      pkgs,
      ...
    }:
    {
      packages.plymouth-windozexp = pkgs.stdenvNoCC.mkDerivation {
        pname = "plymouth-windozexp";
        version = "0-unstable-2021-05-24";

        src = inputs.plymouth-windozexp;

        installPhase = ''
          runHook preInstall
          mkdir -p $out/share/plymouth/themes
          cp -r WindozeXP $out/share/plymouth/themes/
          runHook postInstall
        '';

        postInstall = ''
          substituteInPlace $out/share/plymouth/themes/WindozeXP/WindozeXP.plymouth --replace-fail "/usr" "$out"
        '';

        dontFixup = true;

        meta = {
          description = "WindozeXP plymouth theme";
          homepage = "https://github.com/Liftu/WindozeXP-1080-Plymouth-theme";
          platforms = lib.platforms.all;
          license = [
            lib.licenses.mit
          ];
        };
      };
    };
}
