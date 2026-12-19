# Zach's self-hosted gbrain deployment on Fly.io (Postgres-backed).
FROM oven/bun:1.4.4-slim

WORKDIR /app

COPY package.json bun.lock ./
COPY vendor ./vendor
RUN bun install --frozen-lockfile --production

COPY src ./src
COPY tsconfig.json ./
COPY docker-entrypoint.sh /usr/local/bin/docker-entrypoint.sh
RUN chmod +x /usr/local/bin/docker-entrypoint.sh

ENV NODE_ENV=production
ENV GBRAIN_HOME=/tmp/gbrain
ENV PORT=3131

EXPOSE 3131

ENTRYPOINT ["/usr/local/bin/docker-entrypoint.sh"]
