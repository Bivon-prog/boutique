# Use a specific Node.js version for stability
FROM node:18-alpine

WORKDIR /app

# Set environment variables
ENV PORT=3000 \
    NODE_ENV=production \
    DB_PATH=/app/data/boutique.db \
    UPLOADS_DIR=/app/uploads

# Copy package files first for better caching
COPY backend/package*.json ./backend/

# Install backend dependencies
RUN cd backend && npm ci --only=production

# Copy application code
COPY backend ./backend
COPY frontend ./frontend

# Create necessary directories
RUN mkdir -p /app/data /app/uploads

# Expose port
EXPOSE 3000

# Simple health check
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
  CMD wget --no-verbose --tries=1 --spider http://localhost:3000/api/products || exit 1

# Start the application
CMD ["node", "--experimental-sqlite", "backend/index.js"]
