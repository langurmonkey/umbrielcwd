
#!/usr/bin/env bash
set -euo pipefail

REPO="OWNER/umbrielcwd"
INSTALL_DIR="${INSTALL_DIR:-$HOME/.local/bin}"

case "$(uname -m)" in
    x86_64)
        ARCH="x86_64"
        ;;
    aarch64|arm64)
        ARCH="aarch64"
        ;;
    *)
        echo "Unsupported architecture: $(uname -m)" >&2
        exit 1
        ;;
esac

ASSET="umbrielcwd-linux-${ARCH}.tar.gz"

echo "Fetching latest release..."

API="https://api.github.com/repos/${REPO}/releases/latest"

RELEASE=$(curl -fsSL "$API") || {
    echo "Failed to fetch latest release." >&2
    exit 1
}

URL=$(jq -er \
    --arg asset "$ASSET" \
    '.assets[] | select(.name | endswith($asset)) | .browser_download_url' \
    <<< "$RELEASE") || {
        echo "Release asset not found: $ASSET" >&2
        exit 1
    }

TMP_DIR=$(mktemp -d)
trap 'rm -rf "$TMP_DIR"' EXIT

echo "Downloading $ASSET..."
curl -fsSL "$URL" -o "$TMP_DIR/$ASSET"

tar -xzf "$TMP_DIR/$ASSET" -C "$TMP_DIR"

BINARY=$(find "$TMP_DIR" -type f -name umbrielcwd -print -quit)

[[ -n "$BINARY" ]] || {
    echo "Binary not found in release archive." >&2
    exit 1
}

mkdir -p "$INSTALL_DIR"
install -m 755 "$BINARY" "$INSTALL_DIR/umbrielcwd"

echo "Installed umbrielcwd to $INSTALL_DIR/umbrielcwd"

if [[ ":$PATH:" != *":$INSTALL_DIR:"* ]]; then
    echo "Add $INSTALL_DIR to your PATH if necessary."
fi

