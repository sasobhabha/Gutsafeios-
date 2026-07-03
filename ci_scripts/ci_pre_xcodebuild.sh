#!/bin/sh
set -e

if [ -z "$CLIENT_CERT_BASE64" ]; then
    echo "ERROR: CLIENT_CERT_BASE64 environment variable is empty or not set."
    echo "Please configure it in App Store Connect > Xcode Cloud > Settings > Environment."
    exit 1
fi

echo "Decoding client certificate from Xcode Cloud secrets..."
echo "$CLIENT_CERT_BASE64" > /tmp/cert.b64

# Use macOS base64 -D and output to the exact path Xcode expects
base64 -D -i /tmp/cert.b64 -o "$CI_WORKSPACE/GutsafeIOS/client.p12"

echo "Success! client.p12 has been created at:"
ls -la "$CI_WORKSPACE/GutsafeIOS/client.p12"
