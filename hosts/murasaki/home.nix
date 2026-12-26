# MacBook Pro (M1 Pro): home switches.
{
  my = {
    cli.enable = true;
    direnv.enable = true;
    ghostty.enable = true;
    git.enable = true;
    theme.enable = true;
    tmux.enable = true;
    zsh.enable = true;

    nixvim = {
      enable = true;
      claude.enable = true;
      languages = {
        java = true;
        typescript = true;
      };
    };

    dev = {
      agents.enable = true;
      c.enable = true;
      go.enable = true;
      java.enable = true;
      kotlin.enable = true;
      node.enable = true;
      python.enable = true;
      sqlite.enable = true;
    };
  };

  # Claude Code's own settings for one computer.
  programs.git.ignores = [ "**/.claude/settings.local.json" ];

  # OrbStack's command-line tools.
  programs.zsh.profileExtra = ''
    source ~/.orbstack/shell/init.zsh 2>/dev/null || :
  '';

  # Compatibility marker, not a version to upgrade. Leave it alone.
  home.stateVersion = "25.11";
}
