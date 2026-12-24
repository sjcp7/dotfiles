{ inputs, user, ... }:
{
  imports = [
    ./homebrew.nix
    ./appearance.nix
  ];

  users.users.${user} = {
    name = user;
    home = "/Users/${user}";
  };

  # home/core/zsh.nix sets up the prompt and completion, so skip them here.
  programs.zsh = {
    promptInit = "";
    enableGlobalCompInit = false;
  };

  # The user that Homebrew and the macOS defaults apply to.
  system.primaryUser = user;

  # Record the git commit in `darwin-version`.
  system.configurationRevision = inputs.self.rev or inputs.self.dirtyRev or null;
}
