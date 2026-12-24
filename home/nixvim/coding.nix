# Code features shared by every language.
{
  config,
  lib,
  pkgs,
  ...
}:
{
  programs.nixvim = lib.mkIf config.my.nixvim.enable {
    plugins = {
      lspconfig.enable = true;
      nvim-autopairs.enable = true;

      treesitter = {
        enable = true;
        highlight.enable = true;
        # Languages add their own in languages/.
        grammarPackages = with config.programs.nixvim.plugins.treesitter.package.builtGrammars; [
          bash
          diff
          gitcommit
          json
          lua
          make
          markdown
          markdown_inline
          toml
          vim
          vimdoc
          yaml
        ];
      };

      # Completion. Tab moves through the list, Enter accepts.
      blink-cmp = {
        enable = true;
        settings = {
          keymap = {
            preset = "enter";
            "<Tab>" = [
              "select_next"
              "snippet_forward"
              "fallback"
            ];
            "<S-Tab>" = [
              "select_prev"
              "snippet_backward"
              "fallback"
            ];
          };
          completion = {
            documentation.auto_show = true;
            # Enter only accepts something you picked.
            list.selection.preselect = false;
          };
          signature.enabled = true;
        };
      };

      # Formatting runs only when asked (Space c f), never on save.
      conform-nvim.enable = true;

      # Extra checkers, run when a file is opened or saved.
      lint = {
        enable = true;
        autoCmd.event = [
          "BufWinEnter" # BufReadPost is too early: the file type is not known yet
          "BufWritePost"
        ];
      };

      dap.enable = true;
      dap-ui.enable = true;
    };

    diagnostic.settings = {
      virtual_text = true;
      severity_sort = true;
    };

    extraPackages = with pkgs; [
      fd
      ripgrep
    ];

    # Open and close the debugger panels with the session.
    extraConfigLua = ''
      do
        local dap, dapui = require("dap"), require("dapui")
        dap.listeners.before.attach.dapui = function() dapui.open() end
        dap.listeners.before.launch.dapui = function() dapui.open() end
        dap.listeners.before.event_terminated.dapui = function() dapui.close() end
        dap.listeners.before.event_exited.dapui = function() dapui.close() end
      end
    '';
  };
}
