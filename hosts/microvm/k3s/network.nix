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
  networking = {
    # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

    # Configure network proxy if necessary
    # networking.proxy.default = "http://user:password@proxy:port/";
    # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

    # Open ports in the firewall.
    # firewall.allowedTCPPorts = [ ... ];
    # firewall.allowedUDPPorts = [ ... ];
    # Or disable the firewall altogether.
    firewall.checkReversePath = false;
    firewall.enable = false;
  };
}
