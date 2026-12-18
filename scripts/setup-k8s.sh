#!/usr/bin/env bash
set -euo pipefail

echo "Adding Traefik Helm repository..."
helm repo add traefik https://traefik.github.io/charts --force-update
helm repo update

echo "Installing or upgrading Traefik..."
helm upgrade --install traefik traefik/traefik \
  --namespace traefik \
  --create-namespace \
  --wait \
  --timeout 5m

echo "Applying Kubernetes manifests..."
kubectl apply -f k8s/

echo "Waiting for Flask Deployment..."
kubectl rollout status deployment/flask-app --timeout=180s

echo "Testing Flask application connectivity..."

kubectl run curl-test \
  --image=curlimages/curl \
  --restart=Never \
  --rm -i -- \
  curl --fail --silent --show-error \
  http://flask-service/health

  
echo "Deployment status:"
kubectl get deployments,pods,services,ingress

echo "Traefik status:"
kubectl get pods,services -n traefik

echo "Setup complete!"
