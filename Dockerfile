# Use the requested Node.js 16 runtime as the base for the application image.
FROM node:16

# Set /app as the working directory so subsequent commands run inside the app folder.
WORKDIR /app

# Copy package manifests first so dependency installation can use Docker layer caching.
COPY package*.json ./

# Install the dependencies declared by the copied package manifests.
RUN npm install

# Copy the remaining application files into the image after dependencies are installed.
COPY . .

# Document that the application listens on port 3000 inside the container.
EXPOSE 3000

# Start the application through its npm start script when the container launches.
CMD ["npm", "start"]
