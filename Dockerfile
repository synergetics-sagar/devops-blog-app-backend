# Use Node base image
FROM node:latest

# Set working directory
WORKDIR /app

# Copy files
COPY package*.json ./
RUN npm install

COPY . .

# Expose port
EXPOSE 80

# Start json-server
CMD ["npx", "json-server", "--host", "0.0.0.0", "--port", "80", "db.json"]