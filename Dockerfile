# Build Frontend
FROM node:20-alpine AS frontend-builder

WORKDIR /app

COPY ./Rent_UI/package*.json ./
RUN npm install

COPY ./Rent_UI/ ./

ENV VITE_API_URL=/api

RUN npm run build


# Build Backend
FROM node:20-alpine

WORKDIR /app

COPY ./Backend/package*.json ./
RUN npm install

COPY ./Backend/ ./

COPY --from=frontend-builder /app/dist ./public

EXPOSE 3000

CMD ["node", "server.js"]