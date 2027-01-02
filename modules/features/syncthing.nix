{
  flake = {
    nixosModules.syncthing =
      { config, lib, ... }:
      let
        inherit (builtins) isPath;
        inherit (lib) mkEnableOption mkIf mkOption;
        inherit (lib.types)
          attrs
          attrsOf
          nullOr
          path
          str
          submodule
          ;
        cfg = config.ironman.syncthing;
      in
      {
        options.ironman.syncthing = {
          cert = mkOption {
            default = null;
            type = nullOr path;
          };
          devices = mkOption {
            default = { };
            type = attrsOf (submodule ({ name, ... }: {
              options = {
                id = mkOption {
                  description = "Syncthing device ID";
                  type = str;
                };
                name = mkOption {
                  default = name;
                  description = "Display name of the device";
                  type = str;
                };
                paused = mkEnableOption "Pause the connection to this device";
              };
            }));
          };
          folders = mkOption {
            default = { };
            type = attrs;
          };
          key = mkOption {
            default = null;
            type = nullOr path;
          };
        };
        config = {
          ironman.syncthing.devices = {
            friday.id = "C2T72DJ-35SQ4DJ-OTQFZUH-R54J3FK-7K2M46K-RAN5SFU-4Y4ZNIL-FZ64AQQ";
            M500_MIKU.id = "NXYJYHC-TSITMOQ-KICX3MA-P3Q3NDQ-HVQIYZJ-4C2LRTJ-CCJA357-6357AQ2";
            monday.id = "TED57TP-SDPTR7X-CIGHKRM-KZFV6KO-I3TWHQZ-ALWMNPT-YX2IKIX-L3QBZQI";
            nas.id = "MAJ6SK3-COCJQMB-BUCAUK5-KNIQPBP-2HCZLDM-Y52DUGR-CUQLSUV-ST3B7AQ";
            phone.id = "YEXTAE5-7ZTCY7M-ZXBBE7Z-LO3GXUV-XIHCFDJ-SBDPV22-VJEOUDJ-QO7GGQG";
            saturday.id = "6DKKXPD-O4IJK3G-VR2MTOR-FCXWIAV-ZLETO3O-ZCINEWD-AMKXHWZ-JIVGPQJ";
            storage.id = "CNMVTVS-4PTOXZY-PO6E2SZ-R7UAVMV-4ZOE7KI-VCVGRA7-Z6LRDHJ-PUSCIAZ";
            thursday.id = "7NUYYMP-U6DXNCD-DHNBOQP-UK4MWC3-VQEQY5H-CRPWTZC-MHZACUQ-NP5ZMQN";
            tuesday.id = "AWM2HTB-IJZOZKM-Y7UBAS6-WZQOCFS-OUIQKQ5-25GEKMW-4GC37IZ-MYYUYAR";
            wednesday.id = "ICGQ6GR-GFFLBJB-N4AF3AP-IOSLCHN-337F5UX-RW2A35G-UZ3Q2N4-SVWXTQY";
            work-desktop = {
              id = "7IZVF2E-CZPRZV3-QRVU5M5-ZFN4QBN-GB2PX3Z-4GBGNXB-ZJSH5DB-63CEZA6";
              name = "Work Desktop";
            };
          };
          services.syncthing = {
            cert = mkIf (isPath cfg.cert) cfg.cert;
            key = mkIf (isPath cfg.key) cfg.key;
            openDefaultPorts = true;
            settings = {
              inherit (cfg) devices folders;
              gui.theme = "black";
              options = {
                minHomeDiskFree = {
                  unit = "%";
                  value = 1;
                };
                urAccepted = -1;
              };
              relay.enable = true;
            };
          };
        };
      };
    homeModules.syncthing =
      { lib, osConfig, ... }:
      let
        inherit (builtins) isPath;
        inherit (lib) mkIf;
        st = osConfig.ironman.syncthing;
      in
      {
        services.syncthing = {
          enable = true;
          cert = mkIf (isPath st.cert) st.cert;
          key = mkIf (isPath st.key) st.key;
          settings = {
            inherit (st) devices folders;
            gui.theme = "black";
            options = {
              minHomeDiskFree = {
                unit = "%";
                value = 1;
              };
              urAccepted = -1;
            };
            relay.enable = true;
          };
        };
      };
  };
}
