{
  inputs,
  moduleWithSystem,
  self,
  ...
}:
{
  flake = {
    nixosModules.wintc = moduleWithSystem (
      perSystem@{ self', ... }:
      { config, pkgs, ... }:
      let
        userName = config.ironman.user.name;
      in
      {
        imports = with self.nixosModules; [
          lightdm
        ];
        environment = {
          etc."wintc/logonui.ini".source = pkgs.writeText "logonui.ini" ''
            [LogonUI]
            session=xfce+i3
          '';
          systemPackages = with self'.packages; [
            wintc-icon-theme-luna
            wintc-theme-luna-blue
            wintc-cursor-theme-standard-no-shadow

            # for user usage
            wintc-sound-theme-xp
          ];
        };
        fonts.packages = [
          self'.packages.wintc-fonts-xp
        ];
        services.xserver.displayManager.lightdm = {
          greeter =
            let
              inherit (self'.packages) wintc-logonui-base;
            in
            {
              name = "wintc-logonui";
              package = pkgs.stdenvNoCC.mkDerivation {
                pname = "wintc-logonui-greeter";
                version = wintc-logonui-base.version;
                src = "${wintc-logonui-base}/share/xgreeters";
                installPhase = ''
                  mkdir -p $out
                  cp -R $src/* $out/
                '';
              };
            };
          greeters = {
            gtk.enable = false;
            web.enable = false;
          };
        };
        systemd.tmpfiles.settings."90-starticon"."/var/lib/icons/starticon.png".L = {
          argument = toString ./starticon.png;
          group = userName;
          mode = "0444";
          user = userName;
        };
      }
    );
    homeModules.wintc = moduleWithSystem (
      perSystem@{ self', ... }:
      _: {
        ironman.gtk = {
          cursorTheme = {
            name = "standard-with-shadow";
            package = self'.packages.wintc-cursor-theme-standard-with-shadow;
          };
          iconTheme = {
            name = "Luna";
            package = self'.packages.wintc-icon-theme-luna;
          };
          theme = {
            name = "Windows XP Metallic";
            package = self'.packages.windows-xp-theme-metallic;
          };
        };
      }
    );
  };
  perSystem =
    {
      lib,
      pkgs,
      ...
    }:
    {
      packages =
        let
          inherit (pkgs) stdenv stdenvNoCC;
          _defaultCmakeFlags = with pkgs.lib.strings; [
            (cmakeBool "BUILD_SHARED_LIBS" true)
            (cmakeBool "WINTC_USE_LOCAL_LIBS" false)
            (cmakeFeature "WINTC_PKGMGR" "raw")
            (cmakeFeature "WINTC_PKGMGR_EXT" "std")
          ];

          sku = "xpclient-pro";
          xfce-winxp-tc-repo = inputs.xfce-winxp-tc;
        in
        rec {
          # patchAssetDirHook = self.callPackage ./hooks/patchAssetDirHook.nix {};

          # base/
          bldtag = stdenv.mkDerivation {
            pname = "wintc-bldtag";
            version = xfce-winxp-tc-repo.rev;
            src = xfce-winxp-tc-repo;

            nativeBuildInputs = with pkgs; [
              cmake
              pkg-config
              ninja
            ];

            preConfigure = "cd base/bldtag";

            cmakeFlags = _defaultCmakeFlags ++ [
              (lib.strings.cmakeFeature "WINTC_SKU" sku)
            ];
          };
          # bootvid = self.callPackage ./pkgs/base/bootvid.nix {};
          wintc-logonui-base = stdenv.mkDerivation {
            pname = "wintc-logonui";
            version = xfce-winxp-tc-repo.rev;
            src = xfce-winxp-tc-repo;

            # patches = [
            #   ./patches/logonui-i3.patch
            # ];

            nativeBuildInputs = with pkgs; [
              cmake
              pkg-config
              ninja
            ];
            buildInputs = with pkgs; [
              gdk-pixbuf
              glib
              gtk3
              lightdm.dev

              comctl
              comgtk
              msgina
            ];

            preConfigure = "cd base/logonui";

            postInstall = ''
              substituteInPlace $out/share/xgreeters/wintc-logonui.desktop \
                --replace-fail "Exec=logonui" "Exec=$out/bin/logonui"
            '';

            cmakeFlags = _defaultCmakeFlags ++ [
              (lib.strings.cmakeFeature "WINTC_SKU" sku)
            ];
          };
          # regsvc = self.callPackage ./pkgs/base/regsvc.nix {};
          # smss = self.callPackage ./pkgs/base/smss.nix {};

          # cursors/
          wintc-cursor-theme-standard-no-shadow = stdenv.mkDerivation {
            pname = "wintc-cursor-theme-standard-no-shadow";
            version = xfce-winxp-tc-repo.rev;
            src = xfce-winxp-tc-repo;

            nativeBuildInputs = with pkgs; [
              cmake
              pkg-config
              ninja
            ];

            buildInputs = with pkgs; [
              python3
              xcursorgen
            ];

            preConfigure = "cd cursors/no-shadow/standard";

            cmakeFlags = _defaultCmakeFlags ++ [
              (lib.strings.cmakeFeature "WINTC_SKU" sku)
            ];
          };
          wintc-cursor-theme-standard-with-shadow = stdenv.mkDerivation {
            pname = "wintc-cursor-theme-standard-with-shadow";
            version = xfce-winxp-tc-repo.rev;
            src = xfce-winxp-tc-repo;

            nativeBuildInputs = with pkgs; [
              cmake
              pkg-config
              ninja
            ];

            buildInputs = with pkgs; [
              python3
              xcursorgen
            ];

            preConfigure = "cd cursors/with-shadow/standard";

            cmakeFlags = _defaultCmakeFlags ++ [
              (lib.strings.cmakeFeature "WINTC_SKU" sku)
            ];
          };

          # enduser/
          # user-pictures = self.callPackage ./pkgs/enduser/userpics.nix {};

          # fonts/
          wintc-fonts-xp = stdenv.mkDerivation {
            pname = "wintc-fonts-xp";
            version = xfce-winxp-tc-repo.rev;
            src = xfce-winxp-tc-repo;

            nativeBuildInputs = with pkgs; [
              cmake
              pkg-config
              ninja
            ];

            preConfigure = "cd fonts";

            cmakeFlags = _defaultCmakeFlags ++ [
              (lib.strings.cmakeFeature "WINTC_SKU" sku)
            ];
          };

          # icons/
          wintc-icon-theme-luna = stdenv.mkDerivation {
            pname = "wintc-icon-theme-luna";
            version = xfce-winxp-tc-repo.rev;
            src = xfce-winxp-tc-repo;

            patches = [
              ./patches/luna-icon-theme.patch
            ];
            nativeBuildInputs = with pkgs; [
              cmake
              pkg-config
              ninja
            ];
            buildInputs = [
              pkgs.python3
            ];

            preConfigure = "cd icons/luna";

            # Dangerously remove all broken symlinks
            postInstall = ''
              find $out/share/icons -xtype l -delete
            '';

            cmakeFlags = _defaultCmakeFlags ++ [
              (lib.strings.cmakeFeature "WINTC_SKU" sku)
            ];
          };

          # shared/
          comctl = stdenv.mkDerivation {
            pname = "wintc-comctl";
            version = xfce-winxp-tc-repo.rev;
            src = xfce-winxp-tc-repo;

            nativeBuildInputs = with pkgs; [
              cmake
              pkg-config
              ninja
            ];
            buildInputs = with pkgs; [
              gdk-pixbuf
              glib
              gtk3

              comgtk
              shcommon
              shlang
            ];

            preConfigure = "cd shared/comctl";

            cmakeFlags = _defaultCmakeFlags ++ [
              (lib.strings.cmakeFeature "WINTC_SKU" sku)
            ];
          };

          comgtk = stdenv.mkDerivation {
            pname = "wintc-comgtk";
            version = xfce-winxp-tc-repo.rev;
            src = xfce-winxp-tc-repo;

            nativeBuildInputs = with pkgs; [
              cmake
              pkg-config
              ninja
            ];

            buildInputs = with pkgs; [
              libcanberra
              libcanberra-gtk3
              glib
              gtk3
            ];

            preConfigure = "cd shared/comgtk";

            cmakeFlags = _defaultCmakeFlags ++ [
              (lib.strings.cmakeFeature "WINTC_SKU" sku)
            ];
          };

          # exec = self.callPackage ./pkgs/shared/exec.nix {};
          msgina = stdenv.mkDerivation {
            pname = "wintc-msgina";
            version = xfce-winxp-tc-repo.rev;
            src = xfce-winxp-tc-repo;

            nativeBuildInputs = with pkgs; [
              cmake
              pkg-config
              ninja
            ];
            buildInputs = with pkgs; [
              gdk-pixbuf
              glib
              gtk3
              lightdm.dev

              comctl
              comgtk
              winbrand
            ];

            preConfigure = "cd shared/msgina";

            cmakeFlags = _defaultCmakeFlags ++ [
              (lib.strings.cmakeFeature "WINTC_SKU" sku)
            ];
          };
          # registry = self.callPackage ./pkgs/shared/registry.nix {};
          shcommon = stdenv.mkDerivation {
            pname = "wintc-shcommon";
            version = xfce-winxp-tc-repo.rev;
            src = xfce-winxp-tc-repo;

            patches = [
              ./patches/shcommon-add-gio.patch
            ];

            nativeBuildInputs = with pkgs; [
              cmake
              pkg-config
              ninja
            ];
            buildInputs = with pkgs; [
              glib
              gtk3
              comgtk
            ];

            preConfigure = "cd shared/shcommon";

            cmakeFlags = _defaultCmakeFlags ++ [
              (lib.strings.cmakeFeature "WINTC_SKU" sku)
            ];
          };

          # shell = self.callPackage ./pkgs/shared/shell.nix {};
          # shelldpa = self.callPackage ./pkgs/shared/shelldpa.nix {};
          # shellext = self.callPackage ./pkgs/shared/shellext.nix {};
          shlang = stdenv.mkDerivation {
            pname = "wintc-shlang";
            version = xfce-winxp-tc-repo.rev;
            src = xfce-winxp-tc-repo;

            nativeBuildInputs = with pkgs; [
              cmake
              pkg-config
              ninja
            ];
            buildInputs = with pkgs; [
              glib
              gtk3
              comgtk
              shcommon
            ];

            preConfigure = "cd shared/shlang";

            cmakeFlags = _defaultCmakeFlags ++ [
              (lib.strings.cmakeFeature "WINTC_SKU" sku)
            ];
          };
          # sndapi = self.callPackage ./pkgs/shared/sndapi.nix {};
          winbrand = stdenv.mkDerivation {
            pname = "wintc-winbrand";
            version = xfce-winxp-tc-repo.rev;
            src = xfce-winxp-tc-repo;

            nativeBuildInputs = with pkgs; [
              cmake
              pkg-config
              ninja
            ];
            buildInputs = with pkgs; [
              gdk-pixbuf
              glib
              gtk3

              comgtk
            ];

            preConfigure = "cd shared/winbrand";

            cmakeFlags = _defaultCmakeFlags ++ [
              (lib.strings.cmakeFeature "WINTC_SKU" sku)
            ];
          };

          # shell/
          # exitwin = self.callPackage ./pkgs/shell/exitwin.nix {};
          # shell-run = self.callPackage ./pkgs/shell/run.nix {};
          # taskband = self.callPackage ./pkgs/shell/taskband.nix {};

          # sounds/
          wintc-sound-theme-xp = stdenv.mkDerivation {
            pname = "wintc-sound-theme-xp";
            version = xfce-winxp-tc-repo.rev;
            src = xfce-winxp-tc-repo;

            nativeBuildInputs = with pkgs; [
              cmake
              pkg-config
              ninja
            ];
            buildInputs = [
              pkgs.python3
            ];

            preConfigure = "cd sounds";

            cmakeFlags = _defaultCmakeFlags ++ [
              (lib.strings.cmakeFeature "WINTC_SKU" sku)
            ];
          };

          # themes/
          wintc-theme-luna-blue = stdenv.mkDerivation {
            pname = "wintc-theme-luna-blue";
            version = xfce-winxp-tc-repo.rev;
            src = xfce-winxp-tc-repo;

            nativeBuildInputs = with pkgs; [
              cmake
              pkg-config
              ninja
            ];
            buildInputs = with pkgs; [
              (python3.withPackages (
                pps: with pps; [
                  pillow
                ]
              ))
              sassc
            ];

            preConfigure = "cd themes/luna/blue";

            cmakeFlags = _defaultCmakeFlags ++ [
              (lib.strings.cmakeFeature "WINTC_SKU" sku)
            ];
          };
          windows-xp-theme-metallic = stdenvNoCC.mkDerivation {
            pname = "windows-xp-theme-metallic";
            version = inputs.windows-xp-themes.shortRev;
            src = inputs.windows-xp-themes;
            installPhase = ''
              runHook preInstall
              mkdir -p $out/share/themes
              cp -r $src/Windows\ XP\ Metallic $out/share/themes/
              runHook postInstall
            '';
            dontFixup = true;
            meta = {
              description = "Windows XP themes for Linux";
              homepage = "https://github.com/B00merang-Project/Windows-XP";
              license = [
                lib.licenses.cc0
              ];
            };
          };

          # wallpapers/
          # wallpapers = self.callPackage ./pkgs/wallpapers.nix {};
        };
      # let
      #   inherit (pkgs) stdenv;
      # in
      # stdenv.mkDerivation {
      #   pname = "wintc-logonui";
      #   version = "${inputs.xfce-winxp-tc.shortRev}.master(${config.ironman.user.name}).${inputs.xfce-winxp-tc.lastModifiedDate}";
      #
      #     src = inputs.xfce-winxp-tc;
      #
      # };
    };
}
