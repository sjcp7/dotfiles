#!/usr/bin/env bash
# Turns a fresh NixOS install into the 42 VM. Run it with `make setup`.
set -euo pipefail
cd "$(dirname "$0")/.."

fail() {
  echo "Error: $*" >&2
  exit 1
}

[ -e /etc/NIXOS ] || fail "this only works inside a NixOS VM."
[ -d /sys/firmware/efi ] || fail "this VM does not use EFI. Turn on EFI in the VM's settings and install NixOS again."
[ "$(id -un)" = samupedr ] || fail "log in as samupedr. The config is made for that user."

system="$(uname -m)-linux"
case "$system" in
  aarch64-linux) host=vm-42-arm ;;
  x86_64-linux) host=vm-42 ;;
  *) fail "unknown system: $system" ;;
esac

# The installer already worked out this machine's disks, so ask for the same.
hardware="hosts/vm-42/hardware-$system.nix"
new="$(sudo nixos-generate-config --show-hardware-config)"
grep -q 'fileSystems."/boot"' <<<"$new" || fail "no /boot partition found, so NixOS could not start again."
printf '%s\n' "$new" >"$hardware"
git add "$hardware" # Nix only sees files git knows about
echo "Saved this VM's disks to $hardware"

export NIX_CONFIG="experimental-features = nix-command flakes"
nixos-rebuild switch --sudo --flake ".#$host"

echo
echo "Done. Restart with: sudo reboot"
