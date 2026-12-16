FROM node:20-alpine

WORKDIR /app

COPY package*.json ./

RUN if [ -f package.json ]; then npm install --omit=dev; fi

COPY . .

EXPOSE 3000

# Replace index.js with your actual entry filename (e.g., server.js or app.js)
CMD ["node", "index.js"]

