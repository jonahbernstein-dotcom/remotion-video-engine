FROM node:22-bookworm-slim
RUN apt-get update && apt-get install -y --no-install-recommends ffmpeg chromium fonts-liberation ca-certificates libnss3 libatk1.0-0 libatk-bridge2.0-0 libgbm1 libasound2 && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY package.json ./
RUN npm install
COPY . .
RUN npx remotion browser ensure
CMD ["npm","start"]