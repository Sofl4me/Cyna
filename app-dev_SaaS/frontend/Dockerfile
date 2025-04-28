# Etape 1 : Build
FROM node:20 as build
WORKDIR /app

# Définir NODE_OPTIONS pour gérer les problèmes de OpenSSL
ENV NODE_OPTIONS=--openssl-legacy-provider

COPY package*.json ./
RUN npm install
COPY . .
RUN npx tailwindcss init -p
RUN npm run build

# Etape 2 : Serve avec nginx
FROM nginx:alpine
COPY --from=build /app/build /usr/share/nginx/html
COPY nginx.conf /etc/nginx/nginx.conf
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
