# Connects Claude Code to Neovim: it sees your selection and shows diffs.
{ config, lib, ... }:
let
  cfg = config.my.nixvim;
  map = mode: key: command: desc: {
    inherit mode key;
    action = "<cmd>${command}<cr>";
    options.desc = desc;
  };
in
{
  programs.nixvim = lib.mkIf (cfg.enable && cfg.claude.enable) {
    plugins.claudecode.enable = true;

    plugins.which-key.settings.spec = [
      {
        __unkeyed-1 = "<leader>a";
        group = "ai";
      }
    ];

    keymaps = [
      (map "n" "<leader>ac" "ClaudeCode" "Open or hide Claude")
      (map "n" "<leader>af" "ClaudeCodeFocus" "Focus Claude")
      (map "n" "<leader>ab" "ClaudeCodeAdd %" "Add this file")
      (map "v" "<leader>as" "ClaudeCodeSend" "Send selection")
      (map "n" "<leader>aa" "ClaudeCodeDiffAccept" "Accept change")
      (map "n" "<leader>ad" "ClaudeCodeDiffDeny" "Reject change")
    ];
  };
}
