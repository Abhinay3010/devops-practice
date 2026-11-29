#!/bin/bash

echo "==========================="
echo "Build Docker Image"
echo "==========================="

docker build -t myapp:v1 ./docker-demo

echo "==========================="
echo "Delete Existing Deployment"
echo "==========================="

kubectl delete deployment python-app --ignore-not-found

echo "==========================="
echo "Deploy Application"
echo "==========================="

kubectl apply -f k8s/deployment.yaml

echo "==========================="
echo "Check Pods"
echo "==========================="

kubectl get pods
