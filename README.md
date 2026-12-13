## Лабораторная работа 4

### Запуск

Из корня репозитория выполните:

```bash
minikube start --driver=docker
docker build -t design-dev-health-app:1.0 ./app
minikube image load design-dev-health-app:1.0
```

Создайте пароль:

```bash
kubectl create secret generic db-password --from-literal=password="$(openssl rand -hex 16)"
```

Запустите сервисы и дождитесь готовности:

```bash
kubectl apply -f kube/
kubectl rollout status deployment/app
kubectl rollout status deployment/db
kubectl rollout status deployment/nginx
```

### Проверка

```bash
kubectl get pods,svc,pvc
kubectl port-forward service/nginx 8080:80
```

Оставьте команду работающей и в другом терминале выполните:

```bash
curl -i http://localhost:8080/health
```

В ответе через Nginx должны быть HTTP 200 и `{"status":"UP"}`
