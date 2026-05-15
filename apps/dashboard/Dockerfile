FROM node:22-alpine

WORKDIR /app

RUN npm install -g pnpm

COPY package.json .
COPY pnpm-lock.yaml .
COPY pnpm-workspace.yaml .
COPY turbo.json .

COPY apps/dashboard/package.json ./apps/dashboard/package.json

RUN pnpm install --no-frozen-lockfile

COPY apps/dashboard ./apps/dashboard

WORKDIR /app/apps/dashboard

EXPOSE 3000

CMD ["sh", "-c", "pnpm dev --hostname 0.0.0.0"]