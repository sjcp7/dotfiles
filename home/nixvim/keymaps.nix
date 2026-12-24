{ config, lib, ... }:
let
  map = mode: key: action: desc: {
    inherit mode key action;
    options.desc = desc;
  };
  cmd =
    key: command: desc:
    map "n" key "<cmd>${command}<cr>" desc;
  lua =
    key: code: desc:
    cmd key "lua ${code}" desc;
in
{
  programs.nixvim = lib.mkIf config.my.nixvim.enable {
    plugins.which-key.settings.spec =
      lib.mapAttrsToList
        (key: group: {
          __unkeyed-1 = "<leader>${key}";
          inherit group;
        })
        {
          b = "buffer";
          c = "code";
          d = "debug";
          f = "find";
          g = "git";
          x = "problems";
        };

    keymaps = [
      # Files and buffers
      (cmd "<leader>e" "Neotree toggle" "File tree")
      (cmd "<leader>w" "write" "Save")
      (cmd "<S-l>" "BufferLineCycleNext" "Next buffer")
      (cmd "<S-h>" "BufferLineCyclePrev" "Previous buffer")
      (lua "<leader>bd" "Snacks.bufdelete()" "Close buffer")

      # Find
      (cmd "<leader><space>" "Telescope find_files" "Find file")
      (cmd "<leader>ff" "Telescope find_files" "File")
      (cmd "<leader>fg" "Telescope live_grep" "Text in project")
      (cmd "<leader>fb" "Telescope buffers" "Open buffer")
      (cmd "<leader>fr" "Telescope oldfiles" "Recent file")
      (cmd "<leader>fs" "Telescope lsp_document_symbols" "Symbol in file")
      (cmd "<leader>fk" "Telescope keymaps" "Keybinding")
      (cmd "<leader>fh" "Telescope help_tags" "Help")

      # Code. Neovim itself adds K (docs), grn (rename) and gra (fixes).
      (cmd "gd" "Telescope lsp_definitions" "Go to definition")
      (cmd "grr" "Telescope lsp_references" "Find uses")
      (lua "<leader>cr" "vim.lsp.buf.rename()" "Rename")
      (lua "<leader>ca" "vim.lsp.buf.code_action()" "Fixes and actions")
      (lua "<leader>cd" "vim.diagnostic.open_float()" "Explain this problem")
      (lua "<leader>cf" "require('conform').format()" "Format file")

      # Problems
      (cmd "<leader>xx" "Trouble diagnostics toggle" "All problems")
      (cmd "<leader>xb" "Trouble diagnostics toggle filter.buf=0" "Problems in this file")
      (cmd "<leader>xt" "TodoTrouble" "TODO comments")

      # Git
      (lua "<leader>gg" "Snacks.lazygit()" "Lazygit")
      (cmd "<leader>gb" "Gitsigns blame_line" "Blame line")
      (cmd "<leader>gp" "Gitsigns preview_hunk" "Preview change")
      (cmd "<leader>gr" "Gitsigns reset_hunk" "Undo change")
      (cmd "]g" "Gitsigns next_hunk" "Next change")
      (cmd "[g" "Gitsigns prev_hunk" "Previous change")

      # Debug
      (cmd "<leader>db" "DapToggleBreakpoint" "Breakpoint")
      (cmd "<leader>dc" "DapContinue" "Start or continue")
      (cmd "<leader>dn" "DapStepOver" "Next line")
      (cmd "<leader>di" "DapStepInto" "Step into")
      (cmd "<leader>do" "DapStepOut" "Step out")
      (cmd "<leader>dq" "DapTerminate" "Stop")
      (lua "<leader>du" "require('dapui').toggle()" "Debugger panels")

      # Terminal: Ctrl-/ opens and closes it.
      (map [ "n" "t" ] "<C-/>" "<cmd>lua Snacks.terminal()<cr>" "Terminal")
      (map [ "n" "t" ] "<C-_>" "<cmd>lua Snacks.terminal()<cr>" "which_key_ignore")

      # Move between splits
      (map "n" "<C-h>" "<C-w>h" "Left split")
      (map "n" "<C-j>" "<C-w>j" "Lower split")
      (map "n" "<C-k>" "<C-w>k" "Upper split")
      (map "n" "<C-l>" "<C-w>l" "Right split")

      (cmd "<Esc>" "nohlsearch" "Clear search highlight")
    ];
  };
}
