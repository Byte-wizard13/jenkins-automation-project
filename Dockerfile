FROM node:20-alpine
WORKDIR /usr/src/app
COPY app.js .
CMD ["node", "app.js"]