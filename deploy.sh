#!/bin/bash

echo "WordPress ve MySQL Kubernetes'e dağıtılıyor..."

# Secret'ları uygula
kubectl apply -f mysql-secret.yaml

# PersistentVolume'ları uygula  
kubectl apply -f mysql-pv.yaml
kubectl apply -f mysql-pvc.yaml
kubectl apply -f wordpress-pv.yaml
kubectl apply -f wordpress-pvc.yaml

# MySQL'i dağıt
kubectl apply -f mysql-deployment.yaml
kubectl apply -f mysql-service.yaml

# MySQL'in hazır olmasını bekle
echo "MySQL'in hazır olması bekleniyor..."
kubectl wait --for=condition=ready pod -l app=mysql --timeout=300s

# WordPress'i dağıt
kubectl apply -f wordpress-deployment.yaml
kubectl apply -f wordpress-service.yaml

# Ingress'i uygula
kubectl apply -f wordpress-ingress.yaml

echo "Dağıtım tamamlandı!"
echo "WordPress'e erişmek için:"
echo "- Yerel: http://localhost:30080"
echo "- Domain: https://DOMAIN_ADINIZ"