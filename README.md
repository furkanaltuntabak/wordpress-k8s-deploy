# WordPress Kubernetes Dağıtımı

Bu proje WordPress ve MySQL'i Kubernetes cluster'ında çalıştırmak için gerekli YAML dosyalarını içerir.

## Dosyalar

### MySQL
- `mysql-secret.example.yaml` - MySQL şifreleri (örnek)
- `mysql-secret.yaml` - MySQL şifreleri (kendi oluşturacaksın)
- `mysql-pv.yaml` - MySQL PersistentVolume
- `mysql-pvc.yaml` - MySQL PersistentVolumeClaim
- `mysql-deployment.yaml` - MySQL Deployment
- `mysql-service.yaml` - MySQL Service

### WordPress
- `wordpress-pv.yaml` - WordPress PersistentVolume
- `wordpress-pvc.yaml` - WordPress PersistentVolumeClaim
- `wordpress-deployment.yaml` - WordPress Deployment
- `wordpress-service.yaml` - WordPress Service

### Ingress ve SSL
- `wordpress-ingress.example.yaml` - WordPress Ingress (örnek)
- `wordpress-ingress.yaml` - WordPress Ingress (kendi oluşturacaksın)

### Yardımcı
- `deploy.sh` - Otomatik dağıtım script'i

## Kullanım

### Kurulum
1. Örnek dosyaları kopyala:
```bash
cp mysql-secret.example.yaml mysql-secret.yaml
cp wordpress-ingress.example.yaml wordpress-ingress.yaml
```

2. Kendi bilgilerini gir:
   - `mysql-secret.yaml` - Şifrelerini base64 encode et
   - `wordpress-ingress.yaml` - ACM ARN ve domain adını güncelle

### Hızlı Dağıtım
```bash
chmod +x deploy.sh
./deploy.sh
```

### Manuel Dağıtım
```bash
# Önce kendi secret ve ingress dosyalarını oluştur!
kubectl apply -f mysql-secret.yaml
kubectl apply -f mysql-pv.yaml
kubectl apply -f mysql-pvc.yaml
kubectl apply -f mysql-deployment.yaml
kubectl apply -f mysql-service.yaml
kubectl apply -f wordpress-pv.yaml
kubectl apply -f wordpress-pvc.yaml
kubectl apply -f wordpress-deployment.yaml
kubectl apply -f wordpress-service.yaml
kubectl apply -f wordpress-ingress.yaml
```

## Erişim

WordPress'e tarayıcıdan şu adreslerle erişebilirsiniz:
- Yerel: http://localhost:30080
- Domain: https://DOMAIN_ADINIZ

## Önemli Notlar

1. **ACM Sertifika**: AWS ACM'den SSL sertifikası alın ve ARN'ini ingress dosyasına ekleyin
2. **DNS Ayarları**: Domain sağlayıcınızda CNAME kaydını Load Balancer'a yönlendirin
3. **Region ve Account**: Ingress dosyasındaki REGION ve ACCOUNT-ID değerlerini güncelleyin

## Temizlik

Tüm kaynakları silmek için:
```bash
kubectl delete -f .
```