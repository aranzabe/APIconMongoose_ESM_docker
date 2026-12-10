# =========================
# Desarrollo (activo)
# =========================
FROM node:24-alpine

WORKDIR /usr/src/app

# Instala todas las dependencias (incluidas dev) para hot-reload
COPY package*.json ./
RUN npm ci

# Copia el código (en dev se sobreescribe con el bind mount)
COPY . .

EXPOSE 9090

CMD ["npm", "run", "dev"]

# =========================
# Producción (ejemplo)
# =========================
# FROM node:24-alpine
#
# WORKDIR /usr/src/app
#
# # Instala solo dependencias de producción de forma reproducible
# COPY package*.json ./
# RUN npm ci --omit=dev
#
# # Copia el código de la aplicación
# COPY . .
#
# ENV NODE_ENV=production
# EXPOSE 9090
#
# # Ejecuta como usuario no root
# USER node
#
# CMD ["node", "app/app.js"]
