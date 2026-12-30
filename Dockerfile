FROM node:18-slim

# Install Chromium & dependencies
RUN apt-get update && apt-get install -y \
    chromium \
    fonts-liberation \
    libasound2 \
    libatk-bridge2.0-0 \
    libatk1.0-0 \
    libcups2 \
    libdbus-1-3 \
    libdrm2 \
    libgbm1 \
    libgtk-3-0 \
    libnspr4 \
    libnss3 \
    libx11-xcb1 \
    libxcomposite1 \
    libxdamage1 \
    libxrandr2 \
    xdg-utils \
    --no-install-recommends \
    && rm -rf /var/lib/apt/lists/*

# Set environment variables
ENV PUPPETEER_SKIP_CHROMIUM_DOWNLOAD=true
ENV PUPPETEER_EXECUTABLE_PATH=/usr/bin/chromium

WORKDIR /app

# Copy package files
COPY package*.json ./

# Install dependencies
RUN npm install --production

# Copy all files
COPY . .

# Expose port
EXPOSE 8080

# Start app, restart otomatis setiap 24 jam.
# Jika app crash sebelum 24 jam, container keluar dan ditangani restart policy Railway.
CMD ["sh", "-c", "while true; do timeout -k 30s 24h node index.js; code=$?; [ $code -eq 124 ] || [ $code -eq 137 ] || exit $code; echo 'Restart otomatis 24 jam'; done"]
