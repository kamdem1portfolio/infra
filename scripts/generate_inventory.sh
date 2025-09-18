#!/bin/bash
set -e

echo "[web]" > ansible/inventory.ini
terraform -chdir=terraform output -json web_ip | jq -r '.value' >> ansible/inventory.ini

echo "[db]" >> ansible/inventory.ini
terraform -chdir=terraform output -json db_ip | jq -r '.value' >> ansible/inventory.ini

echo "✅ Inventaire Ansible généré dans ansible/inventory.ini"
