FROM node:20-alpine
RUN apk add --no-cache openssl

EXPOSE 3000

WORKDIR /app

ENV NODE_ENV=production

COPY package.json package-lock.json* ./

# Install all deps (vite is in devDependencies; needed for `npm run build`)
RUN npm ci

COPY . .

RUN npx prisma generate && npm run build

# Drop devDependencies for a smaller runtime image
RUN npm prune --omit=dev && npm cache clean --force

CMD ["npm", "run", "docker-start"]
