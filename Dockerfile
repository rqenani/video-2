# Robust container with Chromium + FFmpeg for Railway
FROM mcr.microsoft.com/playwright:v1.46.0-jammy

RUN apt-get update && apt-get install -y ffmpeg && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY package.json /app/package.json
RUN npm i --omit=dev

COPY server /app/server

ENV PORT=8080
EXPOSE 8080
CMD ["npm","start"]
