# Shopivo Auth Service

Authentication microservice for the **Shopivo** platform, built with TypeScript, Express.js, and PostgreSQL.

## Overview

The Shopivo Auth Service is responsible for handling authentication-related operations within the Shopivo ecosystem.

### Service Information

| Property | Value |
| --- | --- |
| Service Name | `shopivo-auth-service` |
| Language | TypeScript |
| Framework | Express.js |
| Database | PostgreSQL |
| Port | `5001` |
| Docker Image | `auth-service:latest` |

### Welcome Message

```json
{
  "service": "shopivo-auth-service",
  "message": "Welcome to Shopivo Auth API",
  "database": "Postgres SQL",
  "language": "TypeScript",
  "framework": "Express"
}
```

---

## Prerequisites

Make sure you have the following installed:

- Node.js
- npm
- PostgreSQL
- Docker
- Docker network (`shopivo-network`)

---

## Database Setup

Shopivo Auth Service uses PostgreSQL as its database.

### 1. Create Database User

Connect to PostgreSQL and execute:

```sql
CREATE USER auth_user WITH PASSWORD 'auth_123';
```

### 2. Create Database

```sql
CREATE DATABASE auth OWNER auth_user;
```

### 3. Grant Database Creation Permission

```sql
ALTER ROLE auth_user CREATEDB;
```

---

## Environment Variables

Configure the following environment variables:

| Variable | Description | Example |
| --- | --- | --- |
| `DB_HOST` | PostgreSQL hostname | `shopivo-postgres` |
| `DB_PORT` | PostgreSQL port | `5432` |
| `DB_USER` | Database username | `auth_user` |
| `DB_PASSWORD` | Database password | `auth_123` |
| `DB_NAME` | Database name | `auth` |

Make sure your environment configuration matches your PostgreSQL setup.

---

## Installation & Local Development

### 1. Clone the Repository

```bash
git clone <repository-url>
cd shopivo-auth-service
```

### 2. Install Dependencies

```bash
npm install
```

### 3. Configure Environment Variables

Create a `.env` file in the project root and configure your database credentials.

### 4. Start the Development Server

```bash
npm run dev
```

The authentication service will start on:

```text
http://localhost:5001
```

---

## Docker Deployment

The service can be deployed as a Docker container.

### 1. Build Docker Image

```bash
docker build -t auth-service:latest .
```

### 2. Create Docker Network

If the network does not already exist:

```bash
docker network create shopivo-network
```

### 3. Run Auth Service

```bash
docker run -dit \
  --name shopivo-auth \
  --network shopivo-network \
  -e DB_HOST=shopivo-postgres \
  -e DB_PORT=5432 \
  -e DB_USER=auth_user \
  -e DB_PASSWORD=auth_123 \
  -e DB_NAME=auth \
  -p 5001:5001 \
  auth-service:latest
```

**Important:** Make sure your PostgreSQL container is running on the same Docker network and is accessible using the hostname `shopivo-postgres`.

### 4. Verify Container Status

```bash
docker ps
```

### 5. View Container Logs

```bash
docker logs -f shopivo-auth
```

### 6. Stop the Container

```bash
docker stop shopivo-auth
```

### 7. Remove the Container

```bash
docker rm shopivo-auth
```

---

## Service Availability

Once the service is running, access the API using:

```text
http://localhost:5001
```

The root endpoint should return the service information:

```json
{
  "service": "shopivo-auth-service",
  "message": "Welcome to Shopivo Auth API",
  "database": "Postgres SQL",
  "language": "TypeScript",
  "framework": "Express"
}
```

---

## Project Architecture

The Shopivo Auth Service is part of the Shopivo microservices ecosystem.

```text
                 SHOPIVO ECOSYSTEM
                         |
                  Auth Service
                   Port: 5001
                         |
                  Express.js API
                         |
                  TypeScript
                         |
                   PostgreSQL
                    Database
                       auth
```

---

## Development Commands

| Command | Description |
| --- | --- |
| `npm install` | Install dependencies |
| `npm run dev` | Start development server |
| `docker build -t auth-service:latest .` | Build Docker image |
| `docker logs -f shopivo-auth` | View service logs |

---

## Security Notes

- Never commit `.env` files or database credentials to version control.
- Use strong passwords for production database users.
- Store production secrets using environment variables or a secrets manager.
- Avoid exposing PostgreSQL ports publicly unless required.
- Use HTTPS in production environments.

---

## License

This project is part of the **Shopivo** platform.
