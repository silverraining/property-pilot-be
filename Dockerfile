FROM node:18-alpine

# Install pnpm
RUN npm install -g pnpm@8.15.0

# Set working directory
WORKDIR /app

# Copy package files
COPY package.json pnpm-lock.yaml ./

# Install dependencies with retry mechanism
RUN pnpm install --frozen-lockfile --network-timeout 100000 || \
    (sleep 10 && pnpm install --frozen-lockfile --network-timeout 100000) || \
    pnpm install --no-frozen-lockfile

# Copy source code
COPY . .

# Build the application
RUN pnpm run build

# Expose port
EXPOSE 5000

# Start the application
CMD ["node", "dist/index.js"] 