# How Neovim looks: theme, bars, file tree, start screen.
{ config, lib, ... }:
let
  # A start screen button.
  button = icon: key: desc: action: {
    inherit
      icon
      key
      desc
      action
      ;
  };
in
{
  programs.nixvim = lib.mkIf config.my.nixvim.enable {
    colorschemes.gruvbox.enable = true;

    plugins = {
      web-devicons.enable = true;
      lualine.enable = true;
      which-key.enable = true;
      gitsigns.enable = true;
      todo-comments.enable = true;
      trouble.enable = true;

      # Open files as tabs along the top.
      bufferline = {
        enable = true;
        settings.options = {
          diagnostics = "nvim_lsp";
          offsets = [
            {
              filetype = "neo-tree";
              text = "Files";
            }
          ];
        };
      };

      neo-tree = {
        enable = true;
        settings = {
          close_if_last_window = true;
          filesystem = {
            follow_current_file.enabled = true;
            filtered_items.visible = true;
          };
        };
      };

      telescope = {
        enable = true;
        extensions.fzf-native.enable = true;
      };

      # Start screen, lazygit, terminal, notifications and indent guides.
      snacks = {
        enable = true;
        settings = {
          indent.enabled = true;
          input.enabled = true;
          notifier.enabled = true;
          lazygit.enabled = true;
          terminal.enabled = true;
          dashboard = {
            enabled = true;
            preset.keys = [
              (button " " "f" "Find file" ":Telescope find_files")
              (button " " "r" "Recent files" ":Telescope oldfiles")
              (button " " "g" "Search text" ":Telescope live_grep")
              (button " " "n" "New file" ":ene | startinsert")
              (button " " "q" "Quit" ":qa")
            ];
            sections = [
              { section = "header"; }
              {
                section = "keys";
                gap = 1;
                padding = 1;
              }
            ];
          };
        };
      };
    };

    dependencies.lazygit.enable = true;
  };
}
