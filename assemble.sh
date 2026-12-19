#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
cat packages/ShiftCard-universal.part0{0,1,2} > ShiftCard-v1.3.1-universal.apk
grep -F 'ShiftCard-v1.3.1-universal.apk' SHA256SUMS | sha256sum -c -
unzip -oq ShiftCard-v1.3.1-universal.apk 'lib/*/libonnxruntime.so' -d app
