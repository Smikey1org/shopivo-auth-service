
# Deployment

## Overview

Shopivo Auth Service supports containerized deployment using Docker.

The application communicates with PostgreSQL through the Docker network.

## Docker Image

Local image name:

```text
auth-service:latest
```

Production images should use immutable commit-based tags.

For example:

```text
smikey1/shopivo-auth-service:sha-<commit-sha>
```

## Build Docker Image

From the repository root:

```bash
docker build -t auth-service:latest .
```

## Create Docker Network

Create the network if it does not already exist:

```bash
docker network create shopivo-network
```

## Run the PostgreSQL Container

Ensure your PostgreSQL container is running and connected to `shopivo-network`.

The expected database hostname is:

```text
shopivo-postgres
```

## Run Auth Service

```bash
docker run -dit \
  --name shopivo-auth \
  --network shopivo-network \
  -e DB_HOST=shopivo-postgres \
  -e DB_PORT=5432 \
  -e DB_USER=auth_user \
  -e DB_PASSWORD=<your-password> \
  -e DB_NAME=auth \
  -p 5001:5001 \
  auth-service:latest
```

Use a secure secret-management mechanism for production deployments rather than embedding passwords in commands.

## Verify Deployment

Check running containers:

```bash
docker ps
```

Inspect application logs:

```bash
docker logs -f shopivo-auth
```

Check service availability:

```bash
curl http://localhost:5001
```

## Stop Service

```bash
docker stop shopivo-auth
```

Remove the container:

```bash
docker rm shopivo-auth
```

## Kubernetes Deployment

In the Shopivo platform, the service can be deployed to Kubernetes using a Deployment and Service.

Typical resources include:

| Resource | Responsibility |
|---|---|
| Deployment | Manages Auth Service Pods |
| ReplicaSet | Maintains the desired Pod count |
| Pod | Runs the application container |
| Service | Provides stable network access |
| Secret | Stores database credentials |
| ConfigMap | Stores non-sensitive configuration |

## Kubernetes Configuration

The application requires these environment variables:

- DB_HOST
- DB_PORT
- DB_USER
- DB_PASSWORD
- DB_NAME

Sensitive values should be injected using Kubernetes Secrets.

## Operational Commands

Check Pods:

```bash
kubectl get pods -n shopivo
```

Check Deployment:

```bash
kubectl get deployment -n shopivo
```

View application logs:

```bash
kubectl logs -f deployment/shopivo-auth-service -n shopivo
```

Check Service:

```bash
kubectl get svc -n shopivo
```

Note: The Kubernetes commands assume your Deployment and namespace use these names. Adjust them to match your actual manifests.

## Production Recommendations

- Use immutable image tags.
- Configure readiness and liveness probes.
- Set CPU and memory requests and limits.
- Store credentials in Kubernetes Secrets.
- Configure database connectivity and network policies.
- Monitor application health and logs.
