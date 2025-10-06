# Desarrollo Backend 3 | Exp3-S3


## Objetivo del proyecto

Este proyecto correspondiente a la semana 3 de la experiencia 3, busca implementar seguridad y resiliencia en microservicios con las herramientas para Spring Cloud .

🐳 Además se Dockeriza cada microservicio para su futuro deploy en la nube.


Estos son los siguientes repositorios que componen todo el proyecto.


## 🧩 Proyectos
[Config Server](https://github.com/nisiara/dbe3_exp3_s3_config-server.git)

[Eureka Server](https://github.com/nisiara/dbe3_exp3_s3_eureka-server.git)

[API Getaway](https://github.com/nisiara/dbe3_exp3_s3_api-getaway.git)

## 🛠️ Requisitos
- Java 21
- Maven 4.0
- Dependencias
  - Spring Web
  - Spring Data JPA
  - Oracle Driver
  - Spring Cloud
  - Spring Boot Dev Tools
  - Eureka Client
  - Lomkok


## 💾 Base de datos

#### La base de datos está alojada en Oracle Cloud.


## 📡 Backend Enddpoints

#### Endpoint para Cuentas Anuales (Retorna solo el id de la cuenta)
```bash
curl -X GET http://localhost:8070/backend/api/annual-account
```

#### Endpoint para Intereses
```bash
curl -X GET http://localhost:8070/backend/api/interest
```

#### Endpoint Transacciones
```bash
curl -X GET http://localhost:8070/backend/api/transaction
```

## 🔀 API Getaway Enddpoints

#### Endpoint para Cuentas Anuales
```bash
curl -X GET http://localhost:8082/api/accounts
```

#### Endpoint para Intereses
```bash
curl -X GET http://localhost:8082/api/interests
```

#### Endpoint Transacciones
```bash
curl -X GET http://localhost:8082/api/transactions
```




## 🔗 Repo Link
[![Github](https://img.shields.io/badge/github-000000?style=for-the-badge&logo=github&logoColor=white)](https://github.com/nisiara/dbe3_exp3_s3_backend.git)