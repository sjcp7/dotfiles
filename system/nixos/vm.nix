# Settings for running inside a virtual machine.
{
  config,
  lib,
  modulesPath,
  ...
}:
let
  cfg = config.my.vm;
in
{
  # Defines the disk layout, and builds a disk image with it.
  imports = [ (modulesPath + "/virtualisation/disk-image.nix") ];

  options.my.vm.hypervisor = lib.mkOption {
    type = lib.types.enum [
      "qemu" # UTM, virt-manager
      "virtualbox"
    ];
    description = "The program that runs this VM.";
  };

  config = lib.mkMerge [
    {
      # The most the disk can grow to. It starts much smaller.
      virtualisation.diskSize = 28 * 1024;

      # Compress memory instead of swapping to the (slow) disk.
      zramSwap.enable = true;

      # For `make vm`.
      virtualisation.vmVariant = {
        boot.growPartition = false; # there is no partition to grow
        virtualisation = {
          cores = 4;
          memorySize = 4096;
          # NixOS adds no graphics card to ARM VMs by itself.
          qemu.options = [ "-device virtio-gpu-pci,xres=1440,yres=900" ];
        };
      };
    }

    (lib.mkIf (cfg.hypervisor == "qemu") {
      services.qemuGuest.enable = true;
      services.spice-vdagentd.enable = true; # shared clipboard
      boot.initrd.availableKernelModules = [
        "virtio_blk"
        "virtio_pci"
        "virtio_scsi"
        "xhci_pci"
      ];
    })

    (lib.mkIf (cfg.hypervisor == "virtualbox") {
      virtualisation.virtualbox.guest.enable = true;
      boot.initrd.availableKernelModules = [
        "ahci"
        "ata_piix"
        "sd_mod"
      ];
    })
  ];
}
