# Clients

Ansible for the home's client PCs (Windows now, Linux later): a minimal install, then Ansible sets up
everything else. A common baseline runs on every PC; profiles (`gaming`, `laptops`, later `ai`) add to it,
and a PC can be in several.

## How it works

- Ansible runs on `viktor` and logs in to each PC over SSH with a key. Nothing is installed on the
  PCs beyond Windows' own OpenSSH.
- PCs are reached by their Windows name through the home DNS (`LAPTOP.`, with a trailing dot), so no
  fixed addresses. The PC must be on the home network. Away from home yourself, connect the WireGuard
  VPN and log in to `viktor` to run it.
- Another Linux machine can run it too, on the home network or the VPN, with `ansible-core`, this repo,
  and systemd-resolved's `ResolveUnicastSingleLabel=yes` (without it, single-word names never reach DNS).
- No secrets in this repo: passwords will be read from Bitwarden when the playbook runs.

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
