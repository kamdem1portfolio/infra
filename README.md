# infra

Ce dépôt gère **l’infrastructure Kubernetes** avec Terraform et Ansible.

## Étapes
1. Terraform provisionne les VM (EC2 sur AWS).
2. Ansible configure les VM (Docker, kubeadm, kubelet).
3. kubeadm initialise le cluster Kubernetes.
4. Une fois le cluster prêt, `deployment` prend le relais pour déployer l’application.
