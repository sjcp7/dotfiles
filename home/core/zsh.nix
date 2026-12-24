{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.my.zsh;
in
{
  options.my.zsh.enable = lib.mkEnableOption "zsh with plugins and a prompt";

  config = lib.mkIf cfg.enable {
    home.sessionPath = [ "$HOME/.local/bin" ];

    programs.zsh = {
      enable = true;
      dotDir = config.home.homeDirectory;

      # Suggests commands from history as you type. Right arrow accepts.
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;

      history = {
        size = 50000;
        save = 50000;
        ignoreDups = true;
        ignoreSpace = true; # a leading space keeps a command out of history
        share = true;
      };

      # Fuzzy Tab completion. Must load after completion is set up (570)
      # and before autosuggestions (700).
      initContent = lib.mkOrder 600 ''
        source ${pkgs.zsh-fzf-tab}/share/fzf-tab/fzf-tab.plugin.zsh
      '';
    };

    # Ctrl-R searches history, Ctrl-T finds files.
    programs.fzf.enable = true;

    # `z foo` jumps to a folder you have visited before.
    programs.zoxide.enable = true;

    programs.starship = {
      enable = true;
      settings = {
        # Only show what is listed here.
        format = "$directory$git_branch$git_status$nix_shell$python$cmd_duration$line_break$character";
        python.format = "[($virtualenv )]($style)";
        nix_shell.format = "[nix:$name ]($style)";
      };
    };
  };
}
