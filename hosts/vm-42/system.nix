# The 42 VM: system switches.
{ pkgs, ... }:
{
  my = {
    desktop = {
      hyprland.enable = true;
      sway.enable = true;
    };

    # Intel at school (VirtualBox), ARM on the Mac (UTM).
    vm.hypervisor = if pkgs.stdenv.hostPlatform.isx86_64 then "virtualbox" else "qemu";
  };

  # Compatibility marker, not a version to upgrade. Leave it alone.
  system.stateVersion = "26.11";
}
