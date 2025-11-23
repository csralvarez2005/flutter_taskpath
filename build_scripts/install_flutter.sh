#!/bin/bash
set -e

echo "⬇️ Instalando Flutter $FLUTTER_VERSION..."

# Clonar el repositorio de Flutter
git clone https://github.com/flutter/flutter.git -b stable

# Agregar Flutter al PATH
export PATH="$PATH:`pwd`/flutter/bin"

# Verificar la versión de Flutter para asegurarse de que la instalación fue correcta
flutter --version

# Precache para la web (esto solo es necesario si no lo has hecho antes)
flutter precache