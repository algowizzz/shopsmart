#!/bin/bash

echo "Starting ShopSmart..."

docker build -t shopsmart-backend ./server
docker build -t shopsmart-frontend ./client

docker run -d -p 5001:5001 shopsmart-backend
docker run -d -p 5173:5173 shopsmart-frontend

echo "Frontend: http://localhost:5173"
echo "Backend: http://localhost:5001"