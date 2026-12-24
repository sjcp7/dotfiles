{ inputs, user, ... }:
{
  imports = [
    ./homebrew.nix
    ./linux-builder.nix
    ./appearance.nix
  ];

  users.users.${user} = {
    name = user;
    home = "/Users/${user}";
  };

  # The user that Homebrew and the macOS defaults apply to.
  system.primaryUser = user;

  # Record the git commit in `darwin-version`.
  system.configurationRevision = inputs.self.rev or inputs.self.dirtyRev or null;
}
