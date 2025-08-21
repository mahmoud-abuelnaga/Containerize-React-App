# PHASE 1
FROM node:alpine3.22 AS build

WORKDIR /app

# Dependencies installation
COPY tsconfig*.json .
COPY package*.json .
RUN npm install

# Source files
COPY . .

# App build
RUN npm run build


# PHASE 2
FROM nginx:mainline-alpine AS serve

WORKDIR /usr/share/nginx/html
COPY --from=build --chown=nginx:nginx /app/dist .