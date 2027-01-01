{
  microvm = {
    hypervisor = "qemu";
    vcpu = 4;
    mem = 8192;

    shares = [
      {
        source = "/nix/store";
        mountPoint = "/nix/.ro-store";
        tag = "ro-store";
        proto = "virtiofs";
      }
    ];

    volumes = [
      {
        image = "etc.img";
        mountPoint = "/etc";
        size = 4096;
        fsType = "ext4";
      }
      {
        image = "var.img";
        mountPoint = "/var";
        size = 204800;
        fsType = "ext4";
      }
      {
        image = "home.img";
        mountPoint = "/home";
        size = 4096;
        fsType = "ext4";
      }
    ];

    interfaces = [
      {
        type = "tap";
        id = "vm-k3s";
        mac = "02:00:00:00:00:01";
      }
    ];
  };
}
