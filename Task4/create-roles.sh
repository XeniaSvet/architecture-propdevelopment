#!/bin/bash
set -e

echo "=== Создание ролей безопасности в Kubernetes ==="

cat <<EOF | kubectl apply -f -
# 1. Привилегированная роль ИБ
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRole
metadata:
  name: privileged-security-role
rules:
- apiGroups: [""]
  resources: ["secrets"]
  verbs: ["*"]
- apiGroups: ["networking.k8s.io"]
  resources: ["networkpolicies"]
  verbs: ["*"]

---
# 2. Группа просмотра (Разработчики/Аналитики)
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRole
metadata:
  name: cluster-viewer-role
rules:
- apiGroups: ["", "apps"]
  resources: ["pods", "pods/log", "services", "deployments", "configmaps"]
  verbs: ["get", "list", "watch"]

---
# 3. Группа настройки кластера (DevOps)
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRole
metadata:
  name: cluster-admin-custom-role
rules:
- apiGroups: ["*"]
  resources: ["*"]
  verbs: ["*"]
EOF

echo "Все роли (privileged-security-role, cluster-viewer-role, cluster-admin-custom-role) успешно созданы!"
