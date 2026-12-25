# dotfiles

One flake for all my machines.

```text
flake.nix     inputs and the list of machines
lib/          helpers that build a machine
hosts/        one folder per machine: which switches are on
system/       macOS and NixOS modules
home/         home-manager modules (work on any OS)
templates/    tools for a project, one folder per language
portable/     plain files for computers without Nix, such as the ones at 42
tsuki_config/ old ThinkPad config, kept as reference until it is ported
```

## Everyday use

| Command | What it does |
|---|---|
| `make diff` | Build, then show what would change |
| `make switch` | Build and activate |
| `make update` | Update pinned inputs (then `diff` and `switch`) |
| `make apps` | Update Homebrew apps |
| `make fmt` | Format the Nix files |
| `make setup` | First run inside a fresh NixOS VM |
| `make vm` | Mac only: try the 42 VM in a window without installing it |

`build`, `diff`, `switch` and `update` work on every machine with Nix.

New files must be `git add`ed before Nix can see them.

## Project tools

Run `dev` once in a project. Its tools then load when you enter the folder and
go away when you leave.

```bash
dev c               # also: go, java, node, python
dev java --own      # the project gets its own flake.nix
```

- **`dev c`** uses the shared tools in `templates/c/flake.nix`. Git ignores the
  file it adds, so nothing extra ends up in a 42 project.
- **`--own`** copies that `flake.nix` into the project, to change and commit. Its
  versions stay the same until you run `nix flake update` there.

To add a tool, put its name in the `packages` list of the `flake.nix`. To add a
language, copy a folder in `templates/`.

## Neovim

Press Space and wait: a menu shows the keybindings. They are all in
`home/nixvim/keymaps.nix`. Languages are switches in `hosts/<name>/home.nix`:

```nix
my.nixvim.languages.rust = true;
```

`portable/` holds plain files that also work without Nix, such as the tmux
config and the 42 header.

## The 42 VM

The same steps work in UTM on the Mac and in VirtualBox at school.

1. Create the VM with **EFI on**, a 30 GB disk, 4 cores and at least 4 GB of
   memory. Use the ARM NixOS ISO in UTM (choose Virtualize) and the x86 one in
   VirtualBox.
2. Install NixOS from the ISO. Erase the whole disk, and name the user
   `samupedr`.
3. Start the new system, log in and run:

   ```bash
   nix-shell -p git gnumake
   git clone https://github.com/sjcp7/dotfiles.git ~/nix
   cd ~/nix && make setup
   ```

4. Restart with `sudo reboot`. From now on, use `make switch`.

`make setup` saves the VM's disks in `hosts/vm-42/hardware-<system>.nix`. After
reinstalling a VM, run it again. The password stays the one chosen in the
installer.

`make vm` is a shortcut to try changes on the Mac. It needs `my.linuxBuilder`,
logs in as `samupedr` with the password `changeme`, and keeps its files in
`vm-42.qcow2`; delete that file to start fresh.

Hyprland's shortcuts are in `home/desktop/hyprland/hyprland.lua`, and Sway uses
the same ones.

## Any other Linux with Nix

This sets up the terminal (zsh, Neovim, tmux, git and `dev`) for any user, and
leaves the rest of the system alone. It needs about 4 GB of disk space.

1. Install [Nix](https://nixos.org/download) and open a new terminal.
2. Run:

   ```bash
   nix --extra-experimental-features "nix-command flakes" shell nixpkgs#git nixpkgs#gnumake
   git clone https://github.com/sjcp7/dotfiles.git ~/nix
   cd ~/nix && make switch
   ```

3. Make zsh your shell, then log out and back in:

   ```bash
   echo ~/.nix-profile/bin/zsh | sudo tee -a /etc/shells
   sudo chsh -s ~/.nix-profile/bin/zsh "$USER"
   ```

Files that were in the way are kept as `*.before-nix`. The switches are in
`hosts/linux/home.nix`. `make` is not installed for good: use the system's, or
the first command above.

## The 42 computers (no Nix, no sudo)

```bash
git clone https://github.com/sjcp7/dotfiles.git ~/dotfiles
~/dotfiles/portable/link.sh
```

This links the Vim, zsh, tmux and git settings into the home folder, and
downloads two zsh plugins. Files that were already there are kept as
`*.before-dotfiles`. Update with `git -C ~/dotfiles pull`. Settings for one
computer only go in `~/.zshrc.local`.

Vim uses the same keys as Neovim where it can:

| Key | What it does |
|---|---|
| `F1` | Add the 42 header |
| `Space x x` / `Space x b` | Check the folder / this file (norminette or flake8) |
| `]d` / `[d` | Next / previous problem |
| `Space Space` | Find a file: type part of the name, then Tab |
| `Space f g` | Find text in the project |
| `Space e` | File tree |

## Theme

Gruvbox is the default, set in `home/desktop/theme.nix`. A machine can pick
another one from the [gallery](https://tinted-theming.github.io/tinted-gallery):

```nix
my.theme.scheme = "catppuccin-mocha";
```

A newly added program must be listed under `targets` there to be themed.

## Adding things

- **A tool:** add it to a module in `home/`.
- **A Mac app:** add the cask to `hosts/<name>/system.nix`. Removing it from the
  list uninstalls the app but keeps its settings.
- **A module:** create a file with a `my.<name>.enable` option, import it in
  `home/default.nix`, and turn it on in `hosts/<name>/home.nix`.
- **A Mac:** create `hosts/<name>/` and add a line to `flake.nix`.
- **A Linux machine with its own switches:** the same, with `mkHome`. Then use
  `make switch HOST=<name>`.
