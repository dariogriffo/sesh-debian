#!/bin/sh
# Generate sesh's shell completions into a package root.
#
# Usage: gen-completions.sh <sesh-binary> <package-root>
#
# Used by build_debian.sh (Docker path) and debian/rules (source path), so the
# two packages ship identical completions. Upstream's release tarballs ship
# none; "sesh completion <shell>" prints cobra's scripts.
set -eu

SESH=$1
ROOT=$2

# Keep anything sesh might read or write (~/.config/sesh/sesh.toml, its cache)
# out of the builder's home, and never ask GitHub for the latest release.
FAKE_HOME=$(mktemp -d)
trap 'rm -rf "$FAKE_HOME"' EXIT
run() {
    HOME="$FAKE_HOME" XDG_CACHE_HOME="$FAKE_HOME/.cache" XDG_CONFIG_HOME="$FAKE_HOME/.config" \
        XDG_DATA_HOME="$FAKE_HOME/.local/share" XDG_STATE_HOME="$FAKE_HOME/.local/state" \
        SESH_NO_UPDATE_NOTIFIER=1 "$SESH" "$@"
}

BASH_DIR="$ROOT/usr/share/bash-completion/completions"
ZSH_DIR="$ROOT/usr/share/zsh/vendor-completions"
FISH_DIR="$ROOT/usr/share/fish/vendor_completions.d"
mkdir -p "$BASH_DIR" "$ZSH_DIR" "$FISH_DIR"

run completion bash > "$BASH_DIR/sesh"
run completion zsh  > "$ZSH_DIR/_sesh"
run completion fish > "$FISH_DIR/sesh.fish"

# Fail loudly if the output is empty or not what the shells expect.
grep -q '__start_sesh sesh$' "$BASH_DIR/sesh"
grep -q '^#compdef sesh$' "$ZSH_DIR/_sesh"
grep -q '^complete -c sesh ' "$FISH_DIR/sesh.fish"

chmod 644 "$BASH_DIR/sesh" "$ZSH_DIR/_sesh" "$FISH_DIR/sesh.fish"
