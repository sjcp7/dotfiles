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
  programs.nixvim = lib.mkIf (cfg.enable && cfg.languages.nix) {
    lsp.servers.nixd.enable = true;
    extraPackages = [ pkgs.nixfmt ];

    files."after/ftplugin/nix.lua".localOpts = {
      tabstop = 2;
      softtabstop = 2;
      shiftwidth = 2;
    };

    plugins = {
      treesitter.grammarPackages = [
        config.programs.nixvim.plugins.treesitter.package.builtGrammars.nix
      ];
      conform-nvim.settings.formatters_by_ft.nix = [ "nixfmt" ];
    };
  };
}
