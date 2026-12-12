{
  hardware.facter.reportPath = ./facter.json;
  ironman = {
    postgres = {
      enable = true;
      dbName = "rcm";
    };
    server.unattended = false;
  };
}
