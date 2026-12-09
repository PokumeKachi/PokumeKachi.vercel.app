# syntax=docker/dockerfile:1

FROM node:22-alpine AS base

ENV PNPM_HOME="/pnpm"
ENV PATH="$PNPM_HOME:$PATH"

RUN corepack enable

WORKDIR /app


# Dependencies
FROM base AS deps

COPY package.json pnpm-lock.yaml pnpm-workspace.yaml vite.config.ts ./

RUN --mount=type=cache,id=pnpm,target=/pnpm/store \
    pnpm install --frozen-lockfile


# Build
FROM deps AS builder

COPY . .

RUN DEPLOY_TARGET=docker pnpm build


# Production dependencies
FROM base AS prod-deps

COPY package.json pnpm-lock.yaml pnpm-workspace.yaml vite.config.ts ./

RUN --mount=type=cache,id=pnpm,target=/pnpm/store \
    pnpm install --prod --frozen-lockfile


# Runtime
FROM node:22-alpine AS runner

ENV NODE_ENV=production \
    HOST=0.0.0.0 \
    PORT=3000

WORKDIR /app

COPY --from=prod-deps --chown=node:node \
    /app/node_modules ./node_modules

COPY --from=builder --chown=node:node \
    /app/build ./build

COPY --from=builder --chown=node:node \
    /app/package.json ./package.json

USER node

EXPOSE 3000

CMD ["node", "build"]
