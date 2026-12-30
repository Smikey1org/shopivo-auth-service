
# Local Development

## Overview

This guide explains how to configure and run the Shopivo Auth Service locally.

## Prerequisites

Install the following tools:

| Tool | Purpose |
|---|---|
| Node.js | Application runtime |
| npm | Dependency management |
| PostgreSQL | Database |
| Git | Source control |
| Docker | Optional container runtime |

## Clone Repository

```bash
git clone <repository-url>
cd shopivo-auth-service
```

## Install Dependencies

```bash
npm install
```

This installs the dependencies defined in package.json.

## Configure Environment Variables

Create a `.env` file in the repository root.

```env
DB_HOST=localhost
DB_PORT=5432
DB_USER=auth_user
DB_PASSWORD=<your-password>
DB_NAME=auth
```

For local development, `DB_HOST` should point to the hostname where PostgreSQL is accessible.

Do not commit `.env` files to Git.

## PostgreSQL Setup

Connect to PostgreSQL:

```bash
psql -U postgres
```

Create the database user:

```sql
CREATE USER auth_user WITH PASSWORD '<your-password>';
```

Create the database:

```sql
CREATE DATABASE auth OWNER auth_user;
```

If required by your application's database initialization process, grant database creation permission:

```sql
ALTER ROLE auth_user CREATEDB;
```

The CREATEDB permission should not be granted in production unless explicitly required.

## Start Development Server

Run:

```bash
npm run dev
```

The application should be available at:

```text
http://localhost:5001
```

## Verify Service Availability

```bash
curl http://localhost:5001
```

Expected response:

```json
{
  "service": "shopivo-auth-service",
  "message": "Welcome to Shopivo Auth API",
  "database": "Postgres SQL",
  "language": "TypeScript",
  "framework": "Express"
}
```

## Development Commands

| Command | Description |
|---|---|
| npm install | Install dependencies |
| npm run dev | Start development server |
| npm run build | Build application, if configured |
| npm test | Run tests, if configured |

The last two commands depend on the scripts configured in package.json.

## Development Best Practices

- Keep application logic separate from HTTP routing.
- Use environment variables for configuration.
- Never hardcode production credentials.
- Validate incoming requests.
- Handle database connection errors.
- Write tests for authentication-related operations.
