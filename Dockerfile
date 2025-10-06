# Dockerfile para Backend Service
# Etapa 1: Build
FROM maven:3.9.6-openjdk-21-slim AS build

# Establecer directorio de trabajo
WORKDIR /app

# Copiar archivos de configuración de Maven
COPY pom.xml .
COPY mvnw .
COPY mvnw.cmd .
COPY .mvn .mvn

# Descargar dependencias (cache layer)
RUN mvn dependency:go-offline -B

# Copiar código fuente
COPY src src

# Construir la aplicación
RUN mvn clean package -DskipTests

# Etapa 2: Runtime
FROM openjdk:21-jdk-slim

# Metadatos
LABEL maintainer="bancoxyz"
LABEL service="backend-service"
LABEL version="1.0"

# Variables de entorno por defecto para Docker
ENV SPRING_APPLICATION_NAME=backend-service
ENV SERVER_PORT=8070
ENV CONFIG_SERVER_URL=http://config-server:8888
ENV EUREKA_URL=http://eureka-server:8761/eureka

# Crear usuario no-root para seguridad
RUN groupadd -r appuser && useradd -r -g appuser appuser

# Crear directorio de aplicación
WORKDIR /app

# Copiar el JAR desde la etapa de build
COPY --from=build /app/target/*.jar app.jar

# Copiar Wallet de Oracle si existe (opcional)
COPY Wallet_dbe3db /app/wallet/

# Cambiar permisos
RUN chown -R appuser:appuser /app
USER appuser

# Exponer puerto
EXPOSE 8070

# Health check usando un endpoint TCP ya que no tiene actuator
HEALTHCHECK --interval=30s --timeout=10s --start-period=90s --retries=3 \
  CMD nc -z localhost 8070 || exit 1

# Comando de inicio
ENTRYPOINT ["java", "-jar", "-Djava.security.egd=file:/dev/./urandom", "app.jar"]