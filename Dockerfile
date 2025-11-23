# Usa una imagen base de Ubuntu
FROM ubuntu:20.04

# Actualiza el sistema e instala dependencias necesarias
RUN apt-get update && apt-get install -y \
    curl \
    git \
    unzip \
    xz-utils \
    zip \
    && apt-get clean

# Instalar Flutter
RUN git clone https://github.com/flutter/flutter.git /flutter
ENV PATH="/flutter/bin:/flutter/bin/cache/dart-sdk/bin:$PATH"

# Verificar la versión de Flutter
RUN flutter --version

# Instalar dependencias de Flutter para web
RUN flutter precache --web

# Establecer el directorio de trabajo
WORKDIR /app

# Copiar el proyecto al contenedor
COPY . .

# Construir el proyecto Flutter para la web
RUN flutter build web

# Exponer el puerto 80
EXPOSE 80

# Comando para iniciar el servidor (si es necesario)
CMD ["flutter", "run", "--release", "--web-server", "--host=0.0.0.0"]