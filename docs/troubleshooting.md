
# Troubleshooting

## Overview

This guide covers common development and deployment problems involving the Shopivo Auth Service.

## PostgreSQL Connection Failure

**Symptoms**

The application cannot establish a database connection.

**Possible causes**

- Incorrect DB_HOST.
- Incorrect database credentials.
- PostgreSQL is not running.
- Database does not exist.
- PostgreSQL is not accessible over the network.

**Troubleshooting**

Check PostgreSQL:

```bash
docker ps
```

Check network configuration:

```bash
docker network inspect shopivo-network
```

Check environment variables:

```bash
docker inspect shopivo-auth
```

Avoid sharing the output of Docker inspection commands publicly because it may contain sensitive environment variables.

## Port Already in Use

**Symptoms**

The service cannot bind to port 5001.

**Troubleshooting**

On macOS:

```bash
lsof -i :5001
```

Identify the process using the port and stop it if appropriate.

## Container Not Running

Check container status:

```bash
docker ps -a
```

Inspect container logs:

```bash
docker logs shopivo-auth
```

Inspect container configuration:

```bash
docker inspect shopivo-auth
```

## Service Not Responding

Test the endpoint:

```bash
curl -i http://localhost:5001
```

Check:

- Application startup logs.
- Container status.
- Port mappings.
- Network connectivity.
- Application listening address.

## Kubernetes Pod Issues

Check Pods:

```bash
kubectl get pods -n shopivo
```

Describe the Pod:

```bash
kubectl describe pod <pod-name> -n shopivo
```

View logs:

```bash
kubectl logs <pod-name> -n shopivo
```

Check previous container logs if the container restarted:

```bash
kubectl logs <pod-name> -n shopivo --previous
```

## Image Pull Issues

Check the Pod events:

```bash
kubectl describe pod <pod-name> -n shopivo
```

Common causes include:

- Incorrect image repository.
- Incorrect image tag.
- Registry authentication problems.
- Image architecture incompatibility.

## Security Troubleshooting

Never expose:

- Database passwords.
- Production environment files.
- Authentication secrets.
- Access tokens.

Rotate credentials if they are accidentally exposed.

## Getting Support

When reporting an issue, include:

- Service version or image tag.
- Deployment environment.
- Relevant application logs.
- Kubernetes events, if applicable.
- Steps to reproduce the problem.

Remove credentials and other sensitive information before sharing diagnostic output.
