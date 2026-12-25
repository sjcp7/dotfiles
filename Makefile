# The machine to build. The 42 VM has one name per processor type.
ifeq ($(shell uname),Darwin)
  HOST ?= $(shell hostname -s)
  SYSTEM = darwinConfigurations.$(HOST).system
  REBUILD = sudo darwin-rebuild switch --flake .\#$(HOST)
else
  HOST ?= $(shell hostname)$(if $(filter aarch64,$(shell uname -m)),-arm)
  SYSTEM = nixosConfigurations.$(HOST).config.system.build.toplevel
  REBUILD = nixos-rebuild switch --sudo --flake .\#$(HOST)
endif

.PHONY: build diff switch update apps fmt vm setup

build: ## Build without changing anything
	nix build .#$(SYSTEM)

diff: build ## Show what a switch would change
	nix store diff-closures /run/current-system ./result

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
