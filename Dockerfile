FROM node:20-alpine
WORKDIR /app
COPY package.json ./
RUN npm install --omit=dev
COPY server.js ./
USER 1000
EXPOSE 8080
CMD ["node", "server.js"]
