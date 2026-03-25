FROM node:22-alpine
WORKDIR /app
COPY package*.json ./
RUN npm install --production
RUN npm install non-existent-package-xyz-404
COPY . .
EXPOSE 3000
CMD ["node", "index.js"]
