{ config, lib, ... }:
let
  cfg = config.my.nixvim;
in
{
  programs.nixvim = lib.mkIf (cfg.enable && cfg.languages.typescript) {
    lsp.servers.ts_ls.enable = true;
    plugins.treesitter.grammarPackages =
      with config.programs.nixvim.plugins.treesitter.package.builtGrammars; [
        javascript
        typescript
        tsx
      ];
  };
}
