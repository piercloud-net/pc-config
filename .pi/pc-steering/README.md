# `.pi/pc-steering/` — rules that are about the piercloud itself

This folder is a SOURCE, not a rule layer: the platform cuts it into the slice's own root-owned rule tree (`/opt/pc-pi/steering/rules`) from the signed configuration release, and the slice's pi, bb and Pi Roam all read that one tree.

It is deliberately NOT `.pi/steering/`. pi loads `<cwd>/.pi/steering/` as a PROJECT layer, and the project layer wins a name collision, so a checkout at `~/.pc` would load these files from a folder the person's own agent can edit — and an edited copy could shadow the rule the release lays. A rule tree the agent's uid can write is not a wall, so the file is one directory away and pi never reads it from here.

Every rule here carries `where: "slice"`, which is the engine's own statement that it belongs on the piercloud and nowhere else: a laptop load drops it before the merge. Rules that make sense on a laptop with no piercloud belong in [cad0p/pi-config](https://github.com/cad0p/pi-config) instead, under `agent/steering/`.

What belongs here: names of the product that only exist on the product's machine — the old home segment under a person's home, a directory named after the product under `/etc` or `~/.cache`, an identifier prefix, an uppercase environment prefix, a unit name.

What does not: anything about a repository, a file, a shell or an agent that would still be true on a laptop — those are generic rules, and shipping them from here would put one person's habits on every tenant's machine.

Nothing here is a secret: this repository is public, and a rule's text is read by a customer's agent. A rule names no host, no address, no key and no path of ours.
