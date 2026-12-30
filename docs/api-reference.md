
# API Reference

## Overview

The Shopivo Auth Service exposes an HTTP API using Express.js.

The service listens on port `5001`.

Base URL for local development:

```text
http://localhost:5001
```

## Root Endpoint

### GET /

Returns basic information about the running service.

**Request**

```http
GET / HTTP/1.1
Host: localhost:5001
```

**cURL**

```bash
curl -X GET http://localhost:5001
```

**Response**

```json
{
  "service": "shopivo-auth-service",
  "message": "Welcome to Shopivo Auth API",
  "database": "Postgres SQL",
  "language": "TypeScript",
  "framework": "Express"
}
```

## HTTP Service Information

| Property | Value |
|---|---|
| Protocol | HTTP (local development) |
| Host | localhost |
| Port | 5001 |
| Framework | Express.js |
| Response Format | JSON |

## Authentication Endpoints

The README currently documents the service root endpoint only.

Add the actual implemented authentication routes here when available.

Recommended documentation format:

| Method | Endpoint | Description |
|---|---|---|
| POST | /api/auth/register | Registration, if implemented |
| POST | /api/auth/login | Login, if implemented |
| POST | /api/auth/refresh | Token refresh, if implemented |
| GET | /api/auth/profile | User profile, if implemented |

These are suggested documentation placeholders, not confirmed routes.

## Error Handling

Document the actual error response structure when available.

Recommended fields include:

- HTTP status code
- Error message
- Error code
- Request identifier

## API Testing

Test the root endpoint:

```bash
curl -i http://localhost:5001/
```

For authentication endpoints, use the actual request schemas and authorization requirements implemented by the service.
