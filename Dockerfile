# =========================
# Stage 1: Build
# =========================
FROM node:26-alpine3.25 AS builder

WORKDIR /myapp

# Update Alpine OS packages
RUN apk update && apk upgrade --no-cache

COPY package*.json ./

RUN npm ci

# Allow required dependency installation scripts
RUN npm install-scripts approve @prisma/engines prisma esbuild

COPY prisma.config.ts ./
COPY tsconfig.json ./
COPY prisma/ ./prisma/
COPY src/ ./src/

RUN npm run prisma:generate
RUN npm run build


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