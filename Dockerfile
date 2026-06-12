FROM node:22-slim

# Set working directory
WORKDIR /app

# Copy root package files
COPY package.json ./

# Copy backend package files
COPY backend/package.json backend/package-lock.json ./backend/

# Install backend dependencies
RUN npm run install:backend --omit=dev

# Copy the rest of the application
COPY backend/ ./backend/
COPY frontend/ ./frontend/

# Expose port (default Express port is 3000)
EXPOSE 3000

# Set environment variables default
ENV PORT=3000
ENV NODE_ENV=production
ENV DB_PATH=/app/data/boutique.db
ENV UPLOADS_DIR=/app/uploads

# Create directories for persistent data
RUN mkdir -p /app/data /app/uploads

# Run startup script
CMD ["npm", "start"]
