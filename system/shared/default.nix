# Settings for every system Nix manages fully (macOS and NixOS).
{
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  nixpkgs.config.allowUnfree = true;

  # home/core/zsh.nix sets up the prompt and completion, so skip them here.
  programs.zsh = {
    enable = true;
    promptInit = "";
    enableGlobalCompInit = false;
  };
}
