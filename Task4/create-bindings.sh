#!/bin/bash
set -e

echo "=== Связывание ролей с пользователями (Role Binding) ==="

cat <<EOF | kubectl apply -f -
# Назначаем права просмотра для viewer-user
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRoleBinding
metadata:
  name: viewer-user-binding
subjects:
- kind: User
  name: viewer-user
  apiGroup: rbac.authorization.k8s.io
roleRef:
  kind: ClusterRole
  name: cluster-viewer-role
  apiGroup: rbac.authorization.k8s.io

---
# Назначаем права администратора для admin-user
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRoleBinding
metadata:
  name: admin-user-binding
subjects:
- kind: User
  name: admin-user
  apiGroup: rbac.authorization.k8s.io
roleRef:
  kind: ClusterRole
  name: cluster-admin-custom-role
  apiGroup: rbac.authorization.k8s.io
EOF

echo "=== Проверка созданных доступов кластера ==="
echo -n "Может ли admin-user создавать deployments? "
kubectl auth can-i create deployments --as=admin-user

echo -n "Может ли viewer-user создавать pods? "
kubectl auth can-i create pods --as=viewer-user

echo -n "Может ли viewer-user читать логи и поды? "
kubectl auth can-i get pods --as=viewer-user

echo "Связывание и валидация успешно завершены!"
