#!/bin/bash
set -e

echo "⬇️ Instalando Flutter $FLUTTER_VERSION..."

git clone https://github.com/flutter/flutter.git -b stable
export PATH="$PATH:`pwd`/flutter/bin"

flutter --version
flutter precache --webchmod +x build_scripts/install_flutter.sh