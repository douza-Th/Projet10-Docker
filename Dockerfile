FROM node:16.13-alpine

COPY ./app/package*.json ./
RUN npm install 
COPY ./app /www
WORKDIR /www
EXPOSE 3000
# node server.js
CMD ["node", "server.js"]