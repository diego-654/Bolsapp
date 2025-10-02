# Usa una imagen oficial de Ubuntu como base
FROM ubuntu:20.04 AS build

# Establecer variables de entorno para evitar prompts interactivos durante la instalación
ENV DEBIAN_FRONTEND=noninteractive

# Instalar dependencias necesarias
RUN apt-get update && apt-get install -y ca-certificates\
    curl \
    git \
    unzip \
    xz-utils \
    zip \
    libglu1-mesa \
    --no-install-recommends && \
    rm -rf /var/lib/apt/lists/*
# Establecer el directorio de trabajo
WORKDIR /app

# Descargar el SDK de Flutter
RUN git clone https://github.com/flutter/flutter.git -b 3.16.7 --depth 1 /usr/local/flutter

# Agregar Flutter a la variable PATHdocker
ENV PATH="/usr/local/flutter/bin:/usr/local/flutter/bin/cache/dart-sdk/bin:${PATH}"

# Ejecutar flutter doctor para completar la configuración
RUN flutter doctor

# Copiar el pubspec.yaml y pubspec.lock para instalar dependencias
COPY pubspec.yaml pubspec.lock ./

# Obtener dependencias
RUN flutter pub get

# Copiar el resto del código de la aplicación al contenedor
COPY . .

# Construir la aplicación Flutter para Web
RUN flutter build web

# Usa la imagen oficial de Nginx para servir la aplicación
FROM nginx:1.27.1-alpine3.20-otel

# Copiar los archivos de la aplicación construida desde el contenedor de Flutter
COPY --from=build /app/build/web /usr/share/nginx/html

# Exponer el puerto 80
EXPOSE 80

# Iniciar Nginx
CMD ["nginx", "-g", "daemon off;"]
# # Construir la aplicación Flutter para Web
# # Exponer el puerto que Flutter usará para servir la aplicación
# EXPOSE 8080

# # Ejecutar la aplicación Flutter Web
# CMD ["flutter", "run", "-d", "web-server", "--web-port=8080", "--web-hostname=0.0.0.0"]