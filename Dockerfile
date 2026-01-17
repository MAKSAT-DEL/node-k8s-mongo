# Base image
FROM node:18-alpine

# Çalışma dizini
WORKDIR /app

# package.json ve package-lock.json kopyala ve bağımlılıkları yükle
COPY app/package*.json ./
RUN npm install

# App dosyalarını kopyala
COPY app .

# Portu expose et
EXPOSE 3000

# Başlatma komutu
CMD ["node", "index.js"]
