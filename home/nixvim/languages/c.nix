{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.my.nixvim;
  inherit (pkgs.stdenv.hostPlatform) isDarwin;
in
{
  programs.nixvim = lib.mkIf (cfg.enable && cfg.languages.c) {
    globals = {
      c_syntax_for_h = 1; # .h files are C, not C++

      # The 42 header: F1 or :Stdheader
      user42 = "samupedr";
      mail42 = "samupedr@student.42luanda.com";
    };
    extraFiles."plugin/stdheader.vim".source = ../../../portable/vim/plugin/stdheader.vim;

    # The Norm: real tabs, 80 columns.
    files."after/ftplugin/c.lua".localOpts = {
      expandtab = false;
      tabstop = 4;
      softtabstop = 4;
      shiftwidth = 4;
      colorcolumn = "81";
    };

    lsp.servers.clangd = {
      enable = true;
      # Used in projects without a compile_commands.json.
      config.init_options.fallbackFlags = [
        "-Wall"
        "-Wextra"
      ];
    };

    extraPackages = [ pkgs.norminette ];

    plugins = {
      treesitter.grammarPackages = with config.programs.nixvim.plugins.treesitter.package.builtGrammars; [
        c
        cpp
      ];

      # clangd's formatter breaks the Norm, so C has no formatter at all.
      conform-nvim.settings.formatters_by_ft.c.lsp_format = "never";

      lint = {
        lintersByFt.c = [ "norminette" ];
        customLinters.norminette = {
          cmd = "norminette";
          args = [ "--no-colors" ];
          stdin = false;
          ignore_exitcode = true;
          # Error: SPACE_REPLACE_TAB (line:   3, col:   5):	Found space...
          parser.__raw = ''
            require("lint.parser").from_pattern(
              "^(%a+): ([%w_]+)%s+%(line:%s*(%d+), col:%s*(%d+)%):%s*(.*)$",
              { "severity", "code", "lnum", "col", "message" },
              {
                Error = vim.diagnostic.severity.WARN,
                Notice = vim.diagnostic.severity.INFO,
              },
              { source = "norminette" }
            )
          '';
        };
      };

      # macOS only lets Apple's own debugger attach without extra signing.
      dap = {
        adapters.executables.c =
          if isDarwin then
            { command = "/Library/Developer/CommandLineTools/usr/bin/lldb-dap"; }
          else
            {
              command = lib.getExe pkgs.gdb;
              args = [ "--interpreter=dap" ];
            };
        configurations.c = [
          {
            name = "Run a program";
            type = "c";
            request = "launch";
            cwd = "\${workspaceFolder}";
            program.__raw = ''
              function()
                return vim.fn.input("Program: ", vim.fn.getcwd() .. "/", "file")
              end
            '';
          }
        ];
      };
    };
  };
}
