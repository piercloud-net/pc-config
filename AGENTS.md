# This folder is your piercloud's own configuration

Your person is not at their own machine: this is their piercloud, the same machine hosted for them, and this folder — `~/.pc` — is the slice's own configuration, from its repository. Everything here is a fact you can read rather than a convention you have to assume.

Where their things are: `~` is the tenant's home and the account is named after their enrolled alias (`/home/<alias>`); older slices keep `/home/pc`. A command's own `$HOME` is `/home/agent`, so write the person's home out in full. `~/personal/pc` is where new work goes, a repository they have at a forge is in `~/personal/<host>/<repo>`, somebody else's in `~/open-source/<host>/<repo>`, and `~/docs` is their piercloud docs.

What the platform owns: `~/.pc-platform` is the platform's tree, closed to commands, and `~/.pi` is the person's own pi configuration, which the platform installs the person's context file and skills into. `/etc/pc`, `/etc/pc-agent`, `/var/lib/pc-*`, `/opt/pc-pi` and the systemd units are root's: readable where they are world-readable, and nothing an agent does needs to write them.

Where a command runs: bash runs in the slice's dev zone, not on the slice's root — a container entered as uid 2000 (`pc-agent-tools`) with the person's shared trees mounted, so a write you make there is a write in their own files with their own permissions, and a path that is missing in the zone is a path the zone was not given rather than a bug to route around.

Model traffic uses the sign-ins stored on this piercloud, which hold the key and the provider rows: never look for an `auth.json`, never hunt for a provider key, and never paste a key into a command — adding a key is the person's action in their own settings, and their piercloud serves it from there.

This file and the tree under `.pi/skills/` are the slice's configuration, delivered by the platform from this repository. What the person changes here stays theirs, and a new release is merged into it.
