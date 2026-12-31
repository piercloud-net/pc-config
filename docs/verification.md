# Verification — pc-config

This is pc-config's **repo file**: the pc-host merge helper (`tools/merge-pr.sh` in `cad0p/pc-host`) reads it
at `main` before it gates a PR into `main`, and the blocks at the end of this file are the declaration it
parses (`tools/lib/pc-merge.sh`: one `key:` line at column 0, then one `  - <entry>` line per entry, or the
explicit empty form `key: none`; `live-surface-paths` ends at its own `end-live-surface-paths` sentinel,
grammar G). Nothing above or below the blocks is read by the tooling.

## 1. What gates a change here today

GitHub checks who, not what (read 2026-12-31):

- no `.github/workflows/` at all in `piercloud-net/pc-config` (the remote this checkout's `origin` names), so
  there is no hosted run and no required context;
- the rulesets `tools/setup-repo.sh` in `cad0p/pc-host` writes: signed commits and no force-push everywhere,
  `main` only by pull request, `dev` can't be deleted, and only administrators update `main` and `dev`.

## 2. What this repository is

Configuration, not a service: this piercloud's own skill under `.pi/`, the repository's `AGENTS.md`, the
`renovate.json` policy, and the prose in `README.md`. Nothing here listens, and nothing here is built.

**A merge to `main` is a live release all the same.** The platform follows `main` and checks it out into
the person's `~/.pc` with each signed release, customers included, and the agent there reads the skills and
`AGENTS.md` from it (empty here: that file is for the person's own instructions). So the live surface is what that agent reads or could load: `.pi` (every file under it
except documents), and by name each document it reads, because a `.md` file under a listed directory counts
as documentation: `AGENTS.md` and every tracked `SKILL.md`. The `json` job refuses a `SKILL.md`, and any other
`.md` under `.pi/skills/`, that the block doesn't name. `README.md` and `LICENSE` arrive too, but no agent acts on them. Nothing else does:
`.gitattributes` names what a piercloud gets, because the platform signs GitHub's archive of the commit and that
leaves out what is marked `export-ignore`. So it is live as well: it doesn't travel itself, but one line less in it
takes the skill from everybody, and one line more sends a file along. A new file outside `.pi/skills/` reaches nobody until it is named there.

The gate runs in `tools/ci.Dockerfile`: Debian by digest with git, jq and python3, and nothing of this
repository inside. `tools/ci-image-inputs` lists the files its tag is computed from.

## 3. Review

A change is reviewed by its own PR note. For a wording change the note quotes the before and the after; for
the skill and for `renovate.json` it names the piercloud or the preset that reads the file, and how the reader
was checked.

## 4. The blocks the pc-host tooling reads

`ci-workflow` (the one hosted workflow the helper would dispatch — none here), `gate-explicit-jobs` (jobs
added to the script's default set — there is no set), `dispatch-required-paths` (paths whose change owes a
hosted dispatch — none), `generated-pins` (generated files an absorb may regenerate on its own — none),
`live-surface-paths` (grammar G, sentinel-terminated; what the piercloud's agent reads, section 2),
`absorb-sensitive-paths` (the absorb round's condition 3), `ci-image-inputs` (exactly the entries of
`tools/ci-image-inputs`), `ci-implementation-paths` (this file included,
so a head cannot rewrite the blocks its own gate reads), `required-contexts`, `main-ruleset` and
`setup-extras` (read by `tools/setup-repo.sh` when the repo is cut over; `create` records that this repo
has no ruleset yet).

ci-workflow: none
gate-explicit-jobs: none
dispatch-required-paths: none
generated-pins: none
live-surface-paths:
  - .gitattributes
  - .pi
  - .pi/skills/pc-overview/SKILL.md
  - AGENTS.md
end-live-surface-paths
absorb-sensitive-paths:
  - .gitattributes
  - .pi/**
  - AGENTS.md
  - README.md
  - renovate.json
  - docs/**
ci-image-inputs:
  - tools/ci-image-inputs
  - tools/ci.Dockerfile
ci-implementation-paths:
  - docs/verification.md
required-contexts: none
main-ruleset:
  - create
setup-extras: none
