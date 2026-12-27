FROM node:24-alpine AS builder

WORKDIR /app
COPY package.json yarn.lock ./
RUN yarn install --frozen-lockfile
COPY ./ ./
RUN yarn build

FROM caddy:2-alpine
WORKDIR /srv
COPY --from=builder /app/dist .

CMD ["caddy", "file-server", "--root", "/srv"]
