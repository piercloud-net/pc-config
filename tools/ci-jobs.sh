#!/usr/bin/env bash
# tools/ci-jobs.sh -- the CI JOB DEFINITIONS of pc-config: the job lists, the grant declarations and
# the job bodies. Nothing else.
#
# OWNERSHIP (pc-host #1286: one CI runner for every pc-* repo, run from pc-host's main; every sibling
# copy is deleted). This file belongs to the TREE UNDER TEST: pc-host's merge helper runs pc-host main's
# tools/ci-run.sh against the candidate's tree and SOURCES THIS FILE from it. The runner, the selector
# and the image library live in pc-host; this repo keeps this file, tools/ci-selection-map.json and
# docs/verification.md, and no tools/ci.sh, tools/ci-run.sh, tools/ci-select.sh or tools/lib/ci-image.sh
# (the helper's owned-paths check refuses their return).
#
# The file is SOURCED, never executed: it must declare and define, and its top-level code runs once, in
# the runner's own process, before any job starts. At the gate the data below is read from this file's
# TEXT (pc-host tools/lib/ci-tables.sh): column-0 literal declarations, one NAME=( ... ) list per line or
# a multi-line one, and job_<name>() bodies -- no top-level code, no expansions in a value.
#
# THE CONTRACT (the runner checks every item at load time and refuses the run, naming the cause; there
# is no fallback to a runner-side job list):
#   PC_CI_JOBS_FORMAT   the definitions format: 1 today.
#   ALL_JOBS            every job, in selection order. The gate's floor is <main>'s ALL_JOBS, so a head
#                       may ADD a job and never drop one.
#   PARKED_JOBS         jobs cut by an owner ruling: runnable by name, in no default set.
#   REQUIRED_JOBS       the ruleset contexts (docs/verification.md's required-contexts: block).
#   job_<name>()        one body per name in ALL_JOBS or PARKED_JOBS; a name with no body is refused
#                       before anything runs.
#
# WHAT A BODY GETS FROM THE RUNNER: repo_root (the tree under test, and the cwd), LOG_DIR, IN_CONTAINER,
# SKIP_RC and the runner's readonly helpers. Every body runs in its own set -e subshell.
#
# WHAT THIS FILE MEASURES, honestly: what this repository is: every tracked .json file parses (renovate.json is
# this repository's update policy), every tracked .md file is non-empty, and every tracked SKILL.md, with any
# other .md under .pi/skills, is named in docs/verification.md's live surface. It does NOT measure what a slice's agent does with the skill:
# nothing here runs, so nothing here can be proven by running.

# One job, and its name says what it is: this repository carries no test suite. It has no reason to be
# skipped: the gate's image carries jq and git.
SKIPPABLE_JOBS=()

# shellcheck shell=bash
# shellcheck disable=SC2034 # PC_CI_JOBS_FORMAT and the lists are read by tools/ci-run.sh.
PC_CI_JOBS_FORMAT=1

ALL_JOBS=(json)
PARKED_JOBS=()
# No job here is a ruleset context: docs/verification.md's required-contexts: block is the authority
# (pc-host's setup-repo.sh reads it) and it declares none for this repository today.
REQUIRED_JOBS=()
# The optional declarations the runner reads; absent means the default, declared so the gate's static
# parse sees the values it reads.
GATE_EXPLICIT_JOBS=()
NATIVE_ONLY_JOB=""
CONTAINER_DOCKER_JOB=""
CONTAINER_NETNS_JOBS=()
CONTAINER_UNPRIV_JOBS=()

job_json() {
  local rc=0 f jsons mds skills live
  need_cmd jq || { echo "FAIL: jq is not on this host"; return 1; }
  # Read into variables first: a git that fails inside <( ) would leave the loops empty and the job green.
  jsons="$(git ls-files '*.json')" && mds="$(git ls-files '*.md')" && skills="$(git ls-files '*SKILL.md' '.pi/skills/*.md')" ||
    { echo "FAIL: git could not list the tracked files"; return 1; }
  [[ -n "$jsons" && -n "$mds" ]] || { echo "FAIL: no tracked .json or .md file found"; return 1; }
  while IFS= read -r f; do
    jq -es 'length == 1' "$f" >/dev/null || { echo "FAIL: $f is not one valid JSON document"; rc=1; }
  done <<<"$jsons"
  while IFS= read -r f; do
    # AGENTS.md is the person's place for their own instructions: it ships empty.
    [[ -s "$f" || "$f" == AGENTS.md ]] || { echo "FAIL: $f is empty"; rc=1; }
  done <<<"$mds"
  live="$(sed -n '/^live-surface-paths:$/,/^end-live-surface-paths$/p' docs/verification.md)"
  while IFS= read -r f; do
    [[ -z "$f" || $'\n'"$live"$'\n' == *$'\n'"  - $f"$'\n'* ]] ||
      { echo "FAIL: $f is read by every slice's agent and docs/verification.md's live-surface-paths: does not name it"; rc=1; }
  done <<<"$skills"
  echo "no test suite in this repository: it is configuration (docs/verification.md section 2)."
  return "$rc"
}
