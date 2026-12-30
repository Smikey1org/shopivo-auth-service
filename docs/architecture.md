
# Architecture

## Overview

Shopivo Auth Service follows a standalone microservice architecture.

The application uses Express.js to expose HTTP endpoints, TypeScript for application logic, and PostgreSQL for persistent data storage.

## High-Level Architecture

```mermaid
flowchart TD
    Client[Shopivo Client]
    Gateway[Nginx Gateway]
    Auth[Auth Service<br/>Port 5001]
    Express[Express.js API]
    Logic[Authentication Logic]
    DB[(PostgreSQL<br/>auth database)]

    Client --> Gateway
    Gateway --> Auth
    Auth --> Express
    Express --> Logic
    Logic --> DB
```

## Application Layers

### 1. HTTP Layer

Express.js provides the HTTP server and handles incoming requests.

It acts as the entry point for requests received by the Auth Service.

### 2. Application Layer

The TypeScript application layer contains the service's business logic.

Authentication-related processing belongs in this layer.

### 3. Persistence Layer

PostgreSQL provides persistent storage.

The Auth Service connects to the database using the configured environment variables.

## Database Architecture

The service uses a PostgreSQL database named `auth`.

| Property | Value |
|---|---|
| Database | auth |
| Username | auth_user |
| Default Port | 5432 |
| Host | shopivo-postgres |

The database hostname is configurable through `DB_HOST`.

## Database Connection Flow

```mermaid
sequenceDiagram
    participant API as Express API
    participant Config as Environment Configuration
    participant DB as PostgreSQL

    API->>Config: Read DB configuration
    Config-->>API: Return connection settings
    API->>DB: Establish database connection
    DB-->>API: Connection result
    API->>API: Process application request
```

## Container Architecture

The Auth Service can run as a Docker container.

The container communicates with PostgreSQL through the Docker network `shopivo-network`.

```mermaid
flowchart TB
    subgraph Network["shopivo-network"]
        Auth["shopivo-auth<br/>Port 5001"]
        Postgres["shopivo-postgres<br/>Port 5432"]
    end

    Client["External Client"] --> Auth
    Auth --> Postgres
```

## Microservices Integration

The Auth Service is part of the Shopivo platform.

Other components can communicate with its HTTP API through the platform's networking layer.

The Nginx Gateway is the intended entry point for external application traffic.

Actual service-to-service authentication contracts and endpoint paths should be documented alongside their implementation.

## Architecture Considerations

- Each service runs independently.
- PostgreSQL connectivity is configured through environment variables.
- The service can be containerized using Docker.
- Database credentials must be managed securely.
- Production deployments should use encrypted transport where applicable.
