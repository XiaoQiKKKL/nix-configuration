{
  networking.useNetworkd = true;
  networking.networkmanager.enable = false;

  systemd.network = {
    enable = true;

    networks."20-microvm" = {
      matchConfig.MACAddress = "02:00:00:00:00:01";

      address = [
        "10.77.0.2/24"
      ];

      networkConfig = {
        Gateway = "10.77.0.1";
        DNS = "1.1.1.1";
      };
    };
  };
}
