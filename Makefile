HOST ?= $(shell hostname -s)

.PHONY: build diff switch update apps fmt

build: ## Build without changing anything
	nix build .#darwinConfigurations.$(HOST).system

diff: build ## Show what a switch would change
	nix store diff-closures /run/current-system ./result

switch: ## Build and activate
	sudo darwin-rebuild switch --flake .#$(HOST)

update: ## Update the pinned inputs (then run diff and switch)
	nix flake update

apps: ## Update Homebrew apps
	brew upgrade

fmt: ## Format the Nix files (not tsuki_config)
	nix fmt -- flake.nix lib hosts system home
