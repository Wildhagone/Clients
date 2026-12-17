#!/usr/bin/env bash
# Run the client playbook from viktor (or another Linux machine set up as in the README).
#   ./run.sh                      everything on every PC
#   ./run.sh --limit noxus        one PC
#   ./run.sh --check --diff       show what would change
# Installs the pinned collections into ansible/collections when requirements.yml is new or changed,
# so a normal run needs no internet access to Ansible Galaxy.
set -euo pipefail
cd "$(dirname "$0")/ansible"
want="$(sha256sum requirements.yml | cut -d' ' -f1)"
if [ "$(cat collections/.requirements.sha256 2>/dev/null)" != "$want" ]; then
  rm -f collections/.requirements.sha256
  ansible-galaxy collection install --force -r requirements.yml -p collections
  echo "$want" > collections/.requirements.sha256
fi
exec ansible-playbook site.yml "$@"
