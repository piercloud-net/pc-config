# pc-config

The configuration a [piercloud](https://piercloud.net) slice runs, checked out into the person's `~/.pc`.

One line per paragraph, because a person reads this file first:

`AGENTS.md` is what the agent is told when it works in this folder: where the person's trees are, what the platform owns, where a command actually runs, and how their model traffic is served.

`.pi/skills/` is the same facts as skills, loaded by their description rather than on every request.

`.pi/steering/plugins/` holds the rules that are about the piercloud itself and make no sense on a laptop with no piercloud — today one: identifiers and paths say `pc`, never the product's own long name. It is a source, not a layer. The rules a slice runs are the ones the release puts in its root-owned rule tree (`/opt/pc-pi/steering`, which the pi CLI, bb and Pi Roam all read); that tree has its own copy of this rule today, and nothing copies it from here yet. The sync does put this folder in the person's `~/.pc`, and pi loads nothing from it as long as it has no `index.ts`. So never add an `index.ts` to `.pi/steering`: pi would load it as a project layer from a folder their agent can edit, and the project layer wins a name collision, so an edited copy could shadow the rule the release lays. A rule that would still make sense on a laptop belongs in [cad0p/pi-config](https://github.com/cad0p/pi-config) instead.

The platform follows this repository's main branch on a five-minute timer and keeps the person's `~/.pc` checked out at it; a checkout that leaves pi unable to start is rolled back to the last good commit.

Nothing here is a secret: this repository is public, and the slice's keys, tokens and passwords live in the slice's own OpenBao, never here.

MIT licensed.
