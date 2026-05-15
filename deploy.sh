#!/bin/bash

echo "Pulling latest code..."
git pull

echo "Stopping old container..."
docker stop devops-app
docker rm devops-app

echo "Building new image..."
docker build -t devops-app .

echo "Running new container..."
docker run -d --name devops-app devops-app

echo "Deployment complete!"
