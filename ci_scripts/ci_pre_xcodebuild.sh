#!/bin/sh
# Decode the secret back into a .p12 file before Xcode builds the app
if [ -n "$CLIENT_CERT_BASE64" ]; then
    echo "Decoding client certificate from Xcode Cloud secrets..."
    echo "$CLIENT_CERT_BASE64" | base64 --decode -o ../GutsafeIOS/client.p12
else
    echo "WARNING: CLIENT_CERT_BASE64 environment variable not found."
fi
