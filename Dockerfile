FROM oven/bun:1-slim

WORKDIR /app

COPY package.json bun.lock bunfig.toml tsconfig.base.json turbo.json ./
COPY apps/proxy/package.json apps/proxy/package.json
COPY apps/dashboard/package.json apps/dashboard/package.json
COPY packages/core/package.json packages/core/package.json
COPY packages/internationalization/package.json packages/internationalization/package.json
COPY packages/thaipass/package.json packages/thaipass/package.json

RUN bun install --frozen-lockfile

COPY packages/core packages/core
COPY apps/proxy apps/proxy

ENV NODE_ENV=production
ENV AIPASS_HOST=0.0.0.0
ENV AIPASS_PORT=3001

EXPOSE 3001

CMD ["bun", "run", "--cwd", "apps/proxy", "src/server.ts"]
