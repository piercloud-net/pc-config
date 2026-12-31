---
name: pc-overview
description: Facts about your piercloud, where your files live, what the platform owns, where commands run, and how provider sign-ins work. Use when the person asks what this machine is, where their files or settings live, why a path is unavailable, where to put a project, or how their model key is handled.
---

# Your piercloud

A piercloud is the person's own server, hosted for them by piercloud. Each line below is a fact you can check.

- To the person this is "your piercloud". "Slice", in a file name or a command, is a technical word: don't use it with them.
- Never look for a key or an `auth.json`, never ask the person to paste a key in a chat, and never write one into a file or a command.

## Its addresses

- `<alias>` is the name of the person's home folder, not their own name: with `/home/anna` it is `anna`.
- Their home page is `home.<alias>.piercloud.net`, and they sign in through `id.<alias>.piercloud.net`.

## Where the person's files are

- Their home is `/home/<alias>`. A command has a home of its own, `/home/agent`, so `$HOME` and `~` in a command are not the person's: use the full path. Below, `~` is the person's home.
- `~/personal/pc` is where new work goes, a folder for each project.
- `~/personal/<host>/<repo>` is for their repositories, like `~/personal/github/shop`. `~/open-source/<host>/<repo>` is for the ones shared publicly, theirs or somebody else's.
- `~/docs` is their piercloud docs, their notes. A notes vault that is a repository shows there as a link: `~/docs/<vault>` leads to `~/personal/<host>/<vault>`. A new piercloud has none yet, so look before you name one. The pc-docs skill has the rules for notes.
- `~/drive` is their Drive, for big files like videos, archives and datasets, not for notes or code. piercloud keeps the ones used lately on this machine and the rest on the bigger drive, by itself.
- Anything else in their home that isn't named below is theirs too. Look before you name it: there is no `Downloads` or `Pictures` unless they made one.

## What the platform owns

- `~/.pc-platform` is the platform's copy of the configuration. A command can't open it.
- `~/.pc` is this piercloud's configuration, mostly links into `~/.pc-platform`.
- `~/.pi/agent` holds the person's instructions (`AGENTS.md`, empty until they write some), skills, prompts and agents, which every chat and the pi command line read. A command can read those; the settings and sign-ins there are closed to it.
- `/etc/pc`, `/var/lib/pc-*` and the system's services are the platform's, outside the dev zone. Never send the person to edit them.

## What a command can write

- Commands run in the dev zone, a container that sees the person's home, as the user `agent` (uid 2000), not on the machine itself. There is no root there.
- They can write in the work folders and in `~/docs`, not in the home folder itself. What you make there is the person's as well: they can edit it from the browser and from their own shell.
- A path that is missing or closed in the zone is one the zone was not given. Say so and don't work around it.

## Model sign-ins

- The person chooses the provider in their settings and signs in or enters its key there. It stays on this piercloud and is used for that provider only; it is in no project and no chat.
- If they ask where their key is or which provider is active, point them to their settings.

## When the configuration changes

- It comes from its repository as a signed release. A new one waits for the owner's yes on the update page, where they can also say yes ahead to every change. One that leaves pi unable to start is put back.
- A file the person changed is patched automatically: the new release's changes go into their copy, and theirs stay.
