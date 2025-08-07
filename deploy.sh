#!/bin/bash
set -e

echo "Deploying MongoDB service and deployment..."
kubectl apply -f src/backend/kubernetes-manifests/guestbook-mongodb.service.yaml
kubectl apply -f src/backend/kubernetes-manifests/guestbook-mongodb.deployment.yaml

echo "Waiting for MongoDB pod to be ready..."
kubectl wait --for=condition=ready pod -l app=python-guestbook,tier=db --timeout=120s

echo "Deploying backend service and deployment..."
kubectl apply -f src/backend/kubernetes-manifests/guestbook-backend.service.yaml
kubectl apply -f src/backend/kubernetes-manifests/guestbook-backend.deployment.yaml

echo "✅ All services deployed successfully."
