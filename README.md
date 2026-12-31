# pc-config

The configuration a [piercloud](https://piercloud.net) runs, checked out into the person's `~/.pc`.

One line per paragraph, because a person reads this file first:

`AGENTS.md` is empty on purpose: it is the person's place for the instructions they want every agent to follow, and a release never puts text in it.

`.pi/skills/` holds the skills. `pc-overview` says what a piercloud is: where the person's files are, what the platform owns, where a command runs, and how model sign-ins work. An agent opens it when a question needs it, by its description.

`.pi/steering/plugins/` holds the rules that are about the piercloud itself and make no sense on a laptop with no piercloud — today one: identifiers and paths say `pc`, never the product's own long name. It is a source, not a layer. The rules on a piercloud are the ones the release puts in its root-owned rule tree (`/opt/pc-pi/steering`, which the pi CLI, bb and Pi Roam all read); that tree has its own copy of this rule today, and nothing copies it from here yet. No piercloud gets this folder either: `.gitattributes` names what one gets, which is `AGENTS.md`, the skills, this file and the licence. pi loads nothing from it as long as it has no `index.ts`. So never add an `index.ts` to `.pi/steering`: pi would load it as a project layer from a folder their agent can edit, and the project layer wins a name collision, so an edited copy could shadow the rule the release lays. A rule that would still make sense on a laptop belongs in [cad0p/pi-config](https://github.com/cad0p/pi-config) instead.

The platform signs a release of this repository; a piercloud takes it at its first setup, and after that a new one waits for the owner's yes on the update page, where they can also say yes ahead to every change, and one that leaves pi unable to start is put back to the last good one.

Nothing here is a secret: this repository is public, and each piercloud's keys, tokens and passwords live in its own OpenBao, never here.

MIT licensed.
