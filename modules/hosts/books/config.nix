{ self, ... }: {
  flake.nixosModules.booksConfig =
    { config, ... }:
    let
      cfg = srv.books;
      srv = config.ironman.servers;
    in
    {
      hardware.facter.reportPath = ./facter.json;
      ironman = {
        bookorbit.environmentFile = config.sops.secrets.bookorbit_env.path;
        crosspoint = {
          environmentFiles = [ config.sops.secrets.crosspoint_env.path ];
          listenAddress = "0.0.0.0";
          proxy = true;
        };
        smbShares.fs."/data".server = srv.storage.ip;
        staticIP.address = cfg.ip;
      };
      networking = {
        inherit (cfg) hostName;
      };
      sops.secrets =
        let
          inherit (config.ironman.user) name;
          group = name;
          owner = name;
          sopsFile = "${self.outPath}/.secrets/books.yaml";
        in
        {
          bookorbit_env = {
            inherit group owner sopsFile;
          };
          crosspoint_env = {
            inherit group owner sopsFile;
          };
        };
    };
}
