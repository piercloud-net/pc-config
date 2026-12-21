# pc-config

The configuration a [piercloud](https://piercloud.net) slice runs, checked out into the person's `~/.pc`.

One line per paragraph, because a person reads this file first:

`AGENTS.md` is what the agent is told when it works in this folder: where the person's trees are, what the platform owns, where a command actually runs, and how their model traffic is served.

`.pi/skills/` is the same facts as skills, loaded by their description rather than on every request.

The platform follows this repository's main branch on a five-minute timer and keeps the person's `~/.pc` checked out at it; a checkout that leaves pi unable to start is rolled back to the last good commit.

Nothing here is a secret: this repository is public, and the slice's keys, tokens and passwords live in the slice's own OpenBao, never here.

MIT licensed.
