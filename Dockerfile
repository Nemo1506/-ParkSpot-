FROM node:20-alpine AS frontend-builder
WORKDIR /app/frontend
COPY Smart-Parking-System-main/frontend/package*.json ./
RUN npm ci
COPY Smart-Parking-System-main/frontend ./
RUN npm run build

FROM node:20-alpine
WORKDIR /app/backend
COPY Smart-Parking-System-main/backend/package*.json ./
RUN npm ci --omit=dev
COPY Smart-Parking-System-main/backend ./
COPY --from=frontend-builder /app/frontend/dist /app/frontend/dist

ENV NODE_ENV=production
EXPOSE 3001
CMD ["node", "index.js"]
