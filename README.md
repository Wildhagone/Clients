# Clients

Ansible for the home's client PCs (Windows now, Linux later): a minimal install, then Ansible sets up
everything else. A common baseline runs on every PC; profiles (`gaming`, `laptops`, later `ai`) add to it,
and a PC can be in several.

## How it works

- Ansible runs on `viktor` (or any Linux machine with `ansible-core` and this repo) and logs in to each
  PC over SSH with a key. Nothing is installed on the PCs beyond Windows' own OpenSSH.
- PCs are reached by their Windows name through the home DNS, so no fixed addresses. Away from home,
  connect the WireGuard VPN first.
- No secrets in this repo: passwords and keys are read from Bitwarden when the playbook runs.

## Run it

```bash
./run.sh                    # everything on every PC
./run.sh --limit noxus      # one PC
./run.sh --check --diff     # show what would change, change nothing
```

`run.sh` installs the pinned collections (`ansible/requirements.yml`) on first use.

## Add a PC

1. Install Windows with the answer file (coming in `install/`), which turns on SSH with the keys.
2. Add the PC to `ansible/inventory.yml` under `windows` and its profiles; set `win_name` if its Windows
   name is not yet the final one.
3. `./run.sh --limit <name>`.
