# Settings for running inside a virtual machine.
{ config, lib, ... }:
let
  cfg = config.my.vm;
in
{
  options.my.vm.hypervisor = lib.mkOption {
    type = lib.types.enum [
      "qemu" # UTM, virt-manager
      "virtualbox"
    ];
    description = "The program that runs this VM.";
  };

  config = lib.mkMerge [
    {
      # Compress memory instead of swapping to the (slow) disk.
      zramSwap.enable = true;

      # For `make vm`.
      virtualisation.vmVariant.virtualisation = {
        cores = 4;
        memorySize = 4096;
        diskSize = 20 * 1024;
        # NixOS adds no graphics card to ARM VMs by itself.
        qemu.options = [ "-device virtio-gpu-pci,xres=1440,yres=900" ];
      };
    }

    (lib.mkIf (cfg.hypervisor == "qemu") {
      services.qemuGuest.enable = true;
      services.spice-vdagentd.enable = true; # shared clipboard
    })

    (lib.mkIf (cfg.hypervisor == "virtualbox") {
      virtualisation.virtualbox.guest.enable = true;
    })
  ];
}
