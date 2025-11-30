FROM node:18-alpine

WORKDIR /app

RUN echo '{"dependencies": {"express": "^4.18.2"}}' > package.json

RUN npm install

COPY index.js .

EXPOSE 8080

CMD ["node", "index.js"]