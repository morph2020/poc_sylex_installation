#!/bin/bash
if [ -z "$1" ]; then
  echo "Enter host group ..."
exit 1
fi
#new_group="$1"
#sed -i -E "s|^(hosts:[[:space:]]*).*|\1$new_group|" "playbook.yml"
ansible-galaxy role install -r requirements.yml -p roles/ --force
ansible-playbook playbook.yml --vault-id monVault@~/projects/poc/.vault_pass -e "target_group=$1"
