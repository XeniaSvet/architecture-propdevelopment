
| Роль | Права роли | Группы пользователей |
| --- | --- | --- |
| **privileged-security-role** *(ClusterRole)* | Полный доступ (`*`) к ресурсам: `secrets`, `networkpolicies` (группа `networking.k8s.io`). | **security** (Группа специалистов ИБ, пользователь *olga-security*). |
| **cluster-viewer-role** *(ClusterRole)* | Чтение (`get`, `list`, `watch`) ресурсов: `pods`, `pods/log`, `services`, `deployments`, `configmaps`. | **developers-sales**, **ops-viewers** (Разработчики доменов, пользователи *sveta-dev*, *petr-ops*). |
| **cluster-admin-custom-role** *(ClusterRole)* | Полный административный доступ (`*`) ко всем ресурсам кластера (`*`) во всех API-группах. | **platform-engineers** (Инженеры DevOps / Эксплуатация, пользователь *ivan-devops*). |
