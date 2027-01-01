# =========================
# Stage 0: Native codegen & TS build (runs on host arch, not QEMU)
# =========================
FROM --platform=$BUILDPLATFORM node:26-alpine3.25 AS codegen

WORKDIR /myapp

COPY package*.json ./
RUN npm ci

COPY prisma.config.ts tsconfig.json ./
COPY prisma/ ./prisma/
COPY src/ ./src/

RUN npm run prisma:generate && npm run build

# =========================
# Stage 1: Build
# =========================
FROM node:26-alpine3.25 AS builder

WORKDIR /myapp

RUN apk update && apk upgrade --no-cache

COPY package*.json ./
RUN npm ci

COPY prisma.config.ts tsconfig.json ./
COPY prisma/ ./prisma/
COPY --from=codegen /myapp/src/generated/prisma ./src/generated/prisma
COPY src/ ./src/
COPY --from=codegen /myapp/dist ./dist


# =========================
# Stage 2: Runtime
# =========================
FROM node:26-alpine3.25 AS runner

WORKDIR /auth-service

ENV NODE_ENV=production

# Update Alpine OS packages
RUN apk update && apk upgrade --no-cache

COPY package*.json ./

RUN npm ci --omit=dev --omit=optional && rm -rf /usr/local/lib/node_modules/npm

COPY --from=builder --chown=node:node /myapp/dist ./dist
COPY --from=builder --chown=node:node /myapp/prisma ./prisma
COPY --from=builder --chown=node:node /myapp/prisma.config.ts ./prisma.config.ts

USER node

EXPOSE 5001

CMD ["node", "dist/server.js"]