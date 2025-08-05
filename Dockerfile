FROM node:20

WORKDIR /app

COPY malamhomework/package.json /app/
RUN npm install

COPY malamhomework/ /app

EXPOSE 3000

CMD ["npm", "start"]