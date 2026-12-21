# This folder is your piercloud's own configuration

Your person is not at their own machine: this is their piercloud, the same machine hosted for them, and this folder — `~/.pc` — is the slice's own configuration, checked out from its repository. Everything here is a fact you can read rather than a convention you have to assume.

Where their things are: `~` is the tenant's home and the account is named after their enrolled alias (`/home/<alias>`); older slices keep `/home/pc`, so read `$HOME` and never a literal. `~/projects` is their code, `~/docs` is their knowledge-base vault, `~/piercloud` is a read-only view of the piercloud source, and `~/personal` is theirs like the rest of their home.

What the platform owns: `~/.pc-platform` is the platform's tree, refreshed on every release — read it, never edit it, and `~/.pi` is the person's own pi configuration, which the platform installs the person's context file and skills into. `/etc/pc`, `/etc/pc-agent`, `/var/lib/pc-*`, `/opt/pc-pi` and the systemd units are root's: readable where they are world-readable, and nothing an agent does needs to write them.

Where a command runs: bash runs in the slice's dev zone, not on the slice's root — a container entered as uid 2000 (`pc-agent-tools`) with the person's shared trees mounted, so a write you make there is a write in their own files with their own permissions, and a path that is missing in the zone is a path the zone was not given rather than a bug to route around.

Model traffic goes through the slice's own relay (`pc-model-relay`), which holds the key and the provider rows: never look for an `auth.json`, never hunt for a provider key, and never paste a key into a command — adding a key is the person's action in their own settings, and the relay serves it from there.

This file and the tree under `.pi/skills/` are the slice's configuration, delivered by the platform from the main branch of this repository: an edit you make here is replaced by the next check, so a change belongs in the repository, where the person merges it.
