FROM node:22-bookworm-slim AS builder

WORKDIR /app

ENV PNPM_CONFIG_MINIMUM_RELEASE_AGE=0

# Enable pnpm first
RUN corepack enable && corepack prepare pnpm@12.21.0 --activate

# Copy dependency files first to leverage Docker layer caching
COPY package.json pnpm-lock.yaml .npmrc ./

# Install production dependencies only
RUN pnpm install --frozen-lockfile --prod

# Copy only the files needed to run the app
COPY server.js ./
COPY src ./src

# Change ownership to the non-root node user
RUN chown -R node:node /app

FROM node:22-bookworm-slim AS runtime

ENV NODE_ENV=production

WORKDIR /app

COPY --from=builder --chown=node:node /app ./

USER node

EXPOSE 3000

CMD ["node", "server.js"]
