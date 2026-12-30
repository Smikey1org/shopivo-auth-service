
# Shopivo Auth Service

## Overview

The Shopivo Auth Service is an authentication microservice responsible for handling authentication-related operations within the Shopivo e-commerce platform.

It is built using TypeScript and Express.js, with PostgreSQL as its persistent database.

The service operates independently as part of the Shopivo microservices architecture.

## Service Information

| Property | Value |
|---|---|
| Service Name | shopivo-auth-service |
| Language | TypeScript |
| Framework | Express.js |
| Database | PostgreSQL |
| Port | 5001 |
| Database Name | auth |
| Database User | auth_user |
| Container Image | auth-service |
| Lifecycle | Production |

## Responsibilities

The Auth Service provides the authentication boundary for the Shopivo platform.

Its responsibilities include:

- Hosting authentication-related API operations.
- Managing authentication-related persistent data.
- Connecting to PostgreSQL.
- Providing an HTTP API for other platform components.
- Running independently as a containerized microservice.

Specific authentication flows, such as registration, login, token issuance, and token validation, should be documented as they are implemented.

## Technology Stack

| Technology | Purpose |
|---|---|
| TypeScript | Application development |
| Express.js | HTTP API framework |
| Node.js | JavaScript runtime |
| PostgreSQL | Persistent database |
| Docker | Containerization |
| npm | Dependency management |

## Service Endpoint

The service listens on port `5001`.

Local development URL:

`http://localhost:5001`

## Welcome Response

The root endpoint returns service information:

```json
{
  "service": "shopivo-auth-service",
  "message": "Welcome to Shopivo Auth API",
  "database": "Postgres SQL",
  "language": "TypeScript",
  "framework": "Express"
}
```

## Prerequisites

Before running the service, ensure the following are installed:

- Node.js
- npm
- PostgreSQL
- Docker (for containerized deployment)

## Related Documentation

- [Architecture](architecture.md)
- [Local Development](development.md)
- [API Reference](api-reference.md)
- [Deployment](deployment.md)
- [Troubleshooting](troubleshooting.md)
