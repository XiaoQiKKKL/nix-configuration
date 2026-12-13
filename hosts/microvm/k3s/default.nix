{ ... }:
{
  imports = [
    ./hardware.nix
    ./network.nix

    ../../../services/k3s
    ../../../sys/core/mininal.nix
  ];

  networking.hostName = "k3s";

  system.stateVersion = "26.11";
}
