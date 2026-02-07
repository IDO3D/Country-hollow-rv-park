FROM node:18-alpine

WORKDIR /app

# Copy package files
COPY package*.json ./

# Install dependencies
RUN npm ci --only=production

# Copy built app (pre-built with `npm run build`)
COPY .next ./.next
COPY public ./public

EXPOSE 3000

ENV NODE_ENV=production

CMD ["npm", "start"]
