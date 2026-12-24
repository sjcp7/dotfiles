{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.my.nixvim;
in
{
  programs.nixvim = lib.mkIf (cfg.enable && cfg.languages.python) {
    # flake8 allows 79 columns.
    files."after/ftplugin/python.lua".localOpts.colorcolumn = "80";

    lsp.servers.basedpyright = {
      enable = true;
      # Completion and navigation only: flake8 and mypy report the problems.
      config.settings.basedpyright.analysis.typeCheckingMode = "off";
    };

    extraPackages = with pkgs; [
      mypy
      python3Packages.flake8
      ruff
    ];

    plugins = {
      treesitter.grammarPackages = [
        config.programs.nixvim.plugins.treesitter.package.builtGrammars.python
      ];
      lint.lintersByFt.python = [
        "flake8"
        "mypy"
      ];
      conform-nvim.settings.formatters_by_ft.python = [ "ruff_format" ];
      dap-python.enable = true;
    };
  };
}
