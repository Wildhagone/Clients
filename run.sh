#!/usr/bin/env bash
# Run the client playbook from viktor (or any Linux machine with ansible-core and this repo).
#   ./run.sh                      everything on every PC
#   ./run.sh --limit noxus        one PC
#   ./run.sh --check --diff       show what would change
# Installs the pinned collections into ansible/collections first (quick when already there).
set -euo pipefail
cd "$(dirname "$0")/ansible"
ansible-galaxy collection install -r requirements.yml -p collections >/dev/null
exec ansible-playbook site.yml "$@"
