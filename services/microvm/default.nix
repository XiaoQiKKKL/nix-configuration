{ inputs, self, ... }:
{
  imports = [ inputs.microvm.nixosModules.host ];
  microvm = {
    vms.k3s = {
      evaluatedConfig = self.nixosConfigurations.k3s;
      restartIfChanged = true;
    };

    autostart = [ "k3s" ];
  };

  systemd.network = {
    enable = true;

    netdevs."10-microvm" = {
      netdevConfig = {
        Kind = "bridge";
        Name = "microvm";
      };
    };

    networks."10-microvm" = {
      matchConfig.Name = "microvm";

      addresses = [
        {
          addressConfig.Address = "10.77.0.1/24";
        }
      ];

      networkConfig.ConfigureWithoutCarrier = true;
    };

    networks."11-microvm" = {
      matchConfig.Name = "vm-*";
      networkConfig.Bridge = "microvm";
    };
  };

  networking.nat = {
    enable = true;
    externalInterface = "enp4s0";
    internalInterfaces = [ "microvm" ];
  };
}
