#!/bin/sh
set -e

if [ -z "$CERT_PASSWORD" ]; then
    echo "ERROR: CERT_PASSWORD environment variable is empty or not set."
    echo "Please configure it in App Store Connect > Xcode Cloud > Settings > Environment."
    exit 1
fi

echo "Decrypting client certificate..."
openssl enc -aes-256-cbc -d -in "$CI_WORKSPACE/GutsafeIOS/client.p12.enc" -out "$CI_WORKSPACE/GutsafeIOS/client.p12" -pass pass:"$CERT_PASSWORD" -pbkdf2

echo "Success! client.p12 has been decrypted at:"
ls -la "$CI_WORKSPACE/GutsafeIOS/client.p12"
