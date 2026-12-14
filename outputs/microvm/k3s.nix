{
  nixpkgs,
  ...
}@inputs:
nixpkgs.lib.nixosSystem {
  specialArgs = { inherit inputs; };
  system = "x86_64-linux";
  modules = [
    ../../hosts/microvm/k3s
    inputs.microvm.nixosModules.microvm
  ];
}
