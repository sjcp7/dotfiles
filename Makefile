# The machine to build. The 42 VM has one name per processor type.
ifeq ($(shell uname),Darwin)
  HOST ?= $(shell hostname -s)
  SYSTEM = darwinConfigurations.$(HOST).system
  REBUILD = sudo darwin-rebuild switch --flake .\#$(HOST)
else ifneq ($(wildcard /etc/NIXOS),)
  HOST ?= $(shell hostname)$(if $(filter aarch64,$(shell uname -m)),-arm)
  SYSTEM = nixosConfigurations.$(HOST).config.system.build.toplevel
  REBUILD = nixos-rebuild switch --sudo --flake .\#$(HOST)
else
  # Any other Linux: only the home folder. Files in the way become *.before-nix.
  HOST ?= linux
  SYSTEM = homeConfigurations.$(HOST).activationPackage --impure
  CURRENT = $(HOME)/.local/state/nix/profiles/home-manager
  REBUILD = nix build .\#$(SYSTEM) && HOME_MANAGER_BACKUP_EXT=before-nix ./result/activate
  export NIX_CONFIG = extra-experimental-features = nix-command flakes
endif
CURRENT ?= /run/current-system

.PHONY: build diff switch update apps fmt vm setup

build: ## Build without changing anything
	nix build .#$(SYSTEM)

diff: build ## Show what a switch would change
	nix store diff-closures $(CURRENT) ./result

switch: ## Build and activate
	$(REBUILD)

update: ## Update the pinned inputs (then run diff and switch)
	nix flake update

apps: ## Mac only: update Homebrew apps
	brew upgrade

fmt: ## Format the Nix files (not tsuki_config)
	nix fmt -- flake.nix lib hosts system home templates

vm: ## Mac only: run the 42 VM in a window (its disk is vm-42.qcow2)
	nix run .#vm-42

setup: ## First run inside a fresh NixOS VM
	./scripts/setup-vm.sh
