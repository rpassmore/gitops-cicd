#!/bin/bash
echo "Installing FluxCD into the cluster..."
kubectl apply -f https://github.com/fluxcd/flux2/releases/latest/download/install.yaml

echo "Waiting for Flux controllers to become ready..."
kubectl -n flux-system wait --for=condition=ready pod --all --timeout=120s

echo "Applying Flux Core Components..."
kubectl apply -k ./cluster-home-lab/bootstrap
echo "Flux bootstrap initialized. It will now sync components and tenants automatically."
