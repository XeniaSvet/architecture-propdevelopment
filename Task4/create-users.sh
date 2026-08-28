#!/bin/bash
set -e

echo "=== Шаг 1: Генерация ключей и CSR для пользователей ==="

# 1. Создаем пользователя для просмотра (Viewer)
openssl genrsa -out viewer-user.key 2048
openssl req -new -key viewer-user.key -out viewer-user.csr -subj "/CN=viewer-user/O=developers"

# 2. Создаем пользователя для настройки (Admin)
openssl genrsa -out admin-user.key 2048
openssl req -new -key admin-user.key -out admin-user.csr -subj "/CN=admin-user/O=devops"

echo "=== Шаг 2: Отправка и утверждение CSR в Kubernetes ==="

# Функция для отправки CSR в кластер
deploy_csr() {
    local username=$1
    cat <<EOF | kubectl apply -f -
apiVersion: certificates.k8s.io/v1
kind: CertificateSigningRequest
metadata:
  name: ${username}-csr
spec:
  request: $(cat ${username}.csr | base64 | tr -d '\n')
  signerName: kubernetes.io/kube-apiserver-client
  expirationSeconds: 86400
  usages:
  - client auth
EOF
    kubectl certificate approve ${username}-csr
    kubectl get csr ${username}-csr -o jsonpath='{.status.certificate}' | base64 --decode > ${username}.crt
}

deploy_csr "viewer-user"
deploy_csr "admin-user"

echo "=== Шаг 3: Настройка kubeconfig для Minikube ==="

# Добавляем учетные записи в конфиг
kubectl config set-credentials viewer-user --client-certificate=viewer-user.crt --client-key=viewer-user.key
kubectl config set-credentials admin-user --client-certificate=admin-user.crt --client-key=admin-user.key

echo "Пользователи viewer-user и admin-user успешно созданы и зарегистрированы!"
