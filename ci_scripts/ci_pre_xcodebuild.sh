#!/bin/sh
set -e

if [ -z "$CERT_PASSWORD" ]; then
    echo "ERROR: CERT_PASSWORD environment variable is empty or not set."
    echo "Please configure it in App Store Connect > Xcode Cloud > Settings > Environment."
    exit 1
fi

echo "Decrypting client certificate..."
REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
echo "Repository root resolved to: $REPO_ROOT"

openssl enc -aes-256-cbc -d -in "$REPO_ROOT/GutsafeIOS/client.p12.enc" -out "$REPO_ROOT/GutsafeIOS/client.p12" -pass pass:"$CERT_PASSWORD" -pbkdf2

echo "Success! client.p12 has been decrypted at:"
ls -la "$REPO_ROOT/GutsafeIOS/client.p12"
