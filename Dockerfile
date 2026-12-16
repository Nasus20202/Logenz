FROM node:26-alpine@sha256:df75aada7d777a1df91caffb68473c444bd6c9704280d878e6d66b4f638a58d3

WORKDIR /app

COPY package.json package-lock.json ./

RUN npm ci

COPY *.js ./

CMD ["node", "logenz.js"]
