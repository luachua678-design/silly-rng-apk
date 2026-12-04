#!/usr/bin/env bash
set -e
keytool -genkey -v -keystore release.keystore -alias "sillyrng-release" -keyalg RSA -keysize 2048 -validity 10000
base64 -w 0 release.keystore > keystore_base64.txt 2>/dev/null || base64 release.keystore > keystore_base64.txt
echo "Da tao release.keystore va keystore_base64.txt!"
