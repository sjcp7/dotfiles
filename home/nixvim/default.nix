# Neovim, configured with nixvim. Press Space and wait to see the keybindings.
{
  config,
  inputs,
  lib,
  ...
}:
let
  cfg = config.my.nixvim;

  languageSwitch =
    default: description:
    lib.mkOption {
      type = lib.types.bool;
      inherit default description;
    };
in
{
  imports = [
    inputs.nixvim.homeModules.nixvim
    ./claude.nix
    ./coding.nix
    ./interface.nix
    ./keymaps.nix
    ./languages/c.nix
    ./languages/java.nix
    ./languages/nix.nix
    ./languages/python.nix
    ./languages/rust.nix
    ./languages/typescript.nix
  ];

  options.my.nixvim = {
    enable = lib.mkEnableOption "Neovim";
    claude.enable = lib.mkEnableOption "Claude Code inside Neovim";

    languages = {
      c = languageSwitch true "C, with the 42 norm and header.";
      nix = languageSwitch true "Nix.";
      python = languageSwitch true "Python, with flake8 and mypy.";
      java = languageSwitch false "Java.";
      rust = languageSwitch false "Rust.";
      typescript = languageSwitch false "TypeScript and JavaScript.";
    };
  };

  config = lib.mkIf cfg.enable {
    # The file tree writes its log here and complains if the folder is missing.
    xdg.dataFile."nvim/.keep".text = "";

    programs.nixvim = {
      enable = true;
      defaultEditor = true;
      viAlias = true;
      vimAlias = true;
      nixpkgs.useGlobalPackages = true;

      globals.mapleader = " ";

      # Use the system clipboard for yank and paste.
      clipboard.register = "unnamedplus";

      opts = {
        number = true;
        relativenumber = true;
        cursorline = true;
        signcolumn = "yes";
        scrolloff = 5;
        wrap = false;

        tabstop = 4;
        softtabstop = 4;
        shiftwidth = 4;
        expandtab = true;

        # Ignore case in searches unless you type a capital letter.
        ignorecase = true;
        smartcase = true;

        splitright = true;
        splitbelow = true;
        undofile = true; # undo still works after closing a file
        confirm = true; # ask to save instead of refusing to quit
        updatetime = 250;
      };
    };
  };
}
