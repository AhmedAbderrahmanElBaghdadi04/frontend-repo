# ------------------------------
# Stage 1 : Build de l'application (Node)
# ------------------------------
FROM node:20-alpine AS build

WORKDIR /app

COPY package*.json ./
RUN npm ci

COPY . .
RUN npm run build

# ------------------------------
# Stage 2 : Serveur web (Nginx)
# ------------------------------
FROM nginx:1.27-alpine

# Le dossier dist/ dépend du framework (dist/ pour Vite/Angular, build/ pour CRA)
COPY --from=build /app/dist /usr/share/nginx/html

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
