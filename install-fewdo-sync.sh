#!/bin/sh
# Installs yui-fewdo-sync, which keeps todos in step between Yui and Fewdo.
#   curl -fsSL https://raw.githubusercontent.com/caijinyc/yui-release/main/install-fewdo-sync.sh | sh
# It only writes to ~/.local, needs no password and does not start syncing by itself.
set -eu

main() {
  VERSION="1.0.1"
  SHA256="89b72dc9d8a826da9b1f17ab636dc380e6b5f2cf78c688d2769e4e395efa78b8"
  NAME="yui-fewdo-sync-v$VERSION-darwin-arm64.tar.gz"
  URL="${YUI_FEWDO_SYNC_URL:-https://github.com/caijinyc/yui-release/releases/download/fewdo-sync-v$VERSION/$NAME}"
  LIB="$HOME/.local/lib/yui-fewdo-sync"
  BIN="$HOME/.local/bin"

  if [ "$(uname -s)" != "Darwin" ] || [ "$(sysctl -n hw.optional.arm64 2>/dev/null || echo 0)" != "1" ]; then
    echo "yui-fewdo-sync needs a Mac with Apple silicon." >&2
    exit 1
  fi

  TMP="$(mktemp -d "${TMPDIR:-/tmp}/yui-fewdo-sync.XXXXXX")"
  trap 'rm -f "$TMP/pkg.tar.gz" "$TMP/yui" "$TMP/fewdo" "$TMP/yui-fewdo-sync"; rmdir "$TMP" 2>/dev/null || true' EXIT

  echo "Downloading yui-fewdo-sync $VERSION..."
  curl -fsSL --retry 5 --retry-delay 2 --retry-all-errors "$URL" -o "$TMP/pkg.tar.gz"
  if [ "$(shasum -a 256 "$TMP/pkg.tar.gz" | cut -d' ' -f1)" != "$SHA256" ]; then
    echo "The download does not match its checksum. Nothing was installed. Please try again." >&2
    exit 1
  fi
  tar -xzf "$TMP/pkg.tar.gz" -C "$TMP" yui fewdo yui-fewdo-sync

  mkdir -p "$LIB" "$BIN"
  for f in yui fewdo yui-fewdo-sync; do
    mv -f "$TMP/$f" "$LIB/$f"
  done
  ln -sf "$LIB/yui-fewdo-sync" "$BIN/yui-fewdo-sync"
  "$LIB/yui-fewdo-sync" restart || true

  RUN="yui-fewdo-sync"
  case ":$PATH:" in
    *":$BIN:"*) ;;
    *) RUN="~/.local/bin/yui-fewdo-sync" ;;
  esac
  echo
  echo "Installed. Open Yui and Fewdo, then run:"
  echo
  echo "  $RUN"
  echo
  echo "It opens a page that shows what would change. Nothing syncs until you press the start button there."
}

main
