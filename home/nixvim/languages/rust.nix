{ config, lib, ... }:
let
  cfg = config.my.nixvim;
in
{
  programs.nixvim = lib.mkIf (cfg.enable && cfg.languages.rust) {
    lsp.servers.rust_analyzer.enable = true;
    plugins.treesitter.grammarPackages =
      with config.programs.nixvim.plugins.treesitter.package.builtGrammars; [
        rust
      ];
  };
}
