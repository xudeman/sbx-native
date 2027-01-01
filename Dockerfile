FROM node:22-bookworm-slim

RUN apt-get update \
 && apt-get install -y --no-install-recommends ca-certificates curl openssl \
 && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY nodejs/package.json ./
RUN npm install --omit=dev --no-audit --no-fund

COPY nodejs/index.js ./

ENV PORT=8080
EXPOSE 8080

CMD ["node", "index.js"]
