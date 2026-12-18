FROM node:20-alpine
WORKDIR /app
RUN apk add --no-cache chromium nss freetype harfbuzz ca-certificates ttf-freefont
ENV PUPPETEER_SKIP_CHROMIUM_DOWNLOAD=true \
    CHROMIUM_PATH=/usr/bin/chromium-browser
COPY backend/package.json ./
RUN npm install --omit=dev && npm cache clean --force
COPY backend/server.js ./
COPY frontend/public/ ./frontend/public/
EXPOSE 3000
HEALTHCHECK --interval=60s --timeout=10s --retries=3 CMD wget -qO- http://localhost:3000/api/health || exit 1
CMD ["node", "server.js"]