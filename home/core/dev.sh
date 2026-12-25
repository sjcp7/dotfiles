# dev <language>: give the current folder its own tools, using ~/nix/templates.
config="$HOME/nix"
templates="$config/templates"

fail() {
  echo "dev: $*" >&2
  exit 1
}

if [ $# -eq 0 ] || [ ! -d "$templates/$1" ]; then
  echo "Usage: dev <language>         use the tools from ~/nix; adds nothing to git"
  echo "       dev <language> --own   give the project its own flake.nix to commit"
  echo
  echo "Languages: $(cd "$templates" && echo *)"
  exit 1
fi
language="$1"
[ ! -e .envrc ] || fail "this folder already has a .envrc"

case "${2:-}" in
  "")
    # Point the template at the shared shell instead of a local flake.nix.
    sed "s|^use flake$|use flake \"\$HOME/nix#$language\"|" "$templates/$language/.envrc" >.envrc
    ;;
  --own)
    [ ! -e flake.nix ] || fail "this folder already has a flake.nix"
    cp "$templates/$language/flake.nix" "$templates/$language/.envrc" .
    if git rev-parse --git-dir >/dev/null 2>&1; then
      # Nix only sees files git knows about, and .envrc is ignored by default.
      git add --force --intent-to-add flake.nix .envrc
    fi
    # Start from the versions in ~/nix, which are already downloaded.
    commit="$(jq -r '.nodes[.nodes.root.inputs.nixpkgs].locked.rev' "$config/flake.lock")"
    nix flake lock --override-input nixpkgs "github:NixOS/nixpkgs/$commit"
    ;;
  *) fail "unknown option: $2" ;;
esac

direnv allow
echo "Ready. The $language tools load when you enter this folder."
