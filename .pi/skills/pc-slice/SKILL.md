---
name: pc-slice
description: The facts of the piercloud the agent is running in, covering its addresses, where the person's files are, what the platform owns, how the model provider is chosen, and which paths a command can and cannot write. Use when the user asks what this piercloud is or offers, where files or settings live, why a path is read-only or missing, what the dev zone is, or how their model key is handled.
---

# This piercloud

A piercloud is the person's own machine, hosted for them. Each line below is a fact you can check.

## Its addresses

- The person's home page is `home.<alias>.piercloud.net`, and they sign in through `id.<alias>.piercloud.net`. The exact addresses are in `~/pc-project/settings.json`, with no secrets in it.

## Where the person's files are

- Their home is `/home/<alias>`, or `/home/pc` on an older piercloud. The shell of a command has a home of its own, `/home/agent`, so `$HOME` and `~` in a command are not the person's: use the full path. Below, `~` is the person's home.
- `~/personal/pc` is where new work goes. A repository they have at a forge is in `~/personal/<host>/<repo>`, somebody else's in `~/open-source/<host>/<repo>`.
- `~/docs` is their piercloud docs, their notes (the pc-docs skill has the rules).
- `~/drive`, when it's there, is for big files; `/srv/pc-tenant/drive/STATUS.txt` says how much fits.
- Anything else in their home that isn't named below is theirs too.

## What the platform owns

- `~/pc-project` holds this piercloud's settings. A command can read it and can't write it.
- `~/.pc-platform` is the platform's copy of the configuration. A command can't open it.
- `~/.pc` is this piercloud's configuration, mostly links into `~/.pc-platform`.
- `~/.pi/agent` holds the person's instructions, skills, prompts and agents, which every chat and the pi command line read. A command can read those; the rest of the folder is closed to it.
- `/etc/pc`, `/var/lib/pc-*` and the system's services are the platform's, outside the dev zone.

## What a command can write

- Commands run in the dev zone, a container that sees the person's home, as the user `agent` (uid 2000), not on the machine itself. There is no root there.
- What you make in the person's work folders and in `~/docs` is theirs as well: they can edit it from the browser and from their own shell.
- A path that is missing or closed in the zone is one the zone was not given. Say so and don't work around it.

## The model

- The person chooses the provider and gives its key or signs in, in their settings. The sign-ins stay on this piercloud and are used for them.
- If they ask which provider is active, point them to their settings. Never look for a key or an `auth.json`, never ask for a key in a chat, and never write one into a file or a command.

## When the configuration changes

- It comes from its repository, signed. This piercloud hears of a new release and takes it by itself; one that leaves pi unable to start is put back.
- A file here that the person changed stays theirs: a new release is merged into it, never written over it.
