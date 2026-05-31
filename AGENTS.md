# Agent Instructions

This is a Lean 4/mathlib project formalising the basic theory of Hilbert planes
in axiomatic geometry, aimed at eventual upstreaming into mathlib. Lake is the
Lean package source of truth; Nix pins the outer development and CI environment.

## Workflow

Development follows an autoformalization loop, with one Claude skill per phase
(see `.claude/skills/`):

1. `pdf-to-blueprint` — PDF of typeset math → blueprint LaTeX nodes (`\label`,
   `\lean`, `\uses`), `\leanok` left off until formalized.
2. `formalize-node` — a blueprint node → a Lean declaration stubbed `:= sorry`,
   with its `\lean{}` tag wired.
3. `discharge-sorry` — replace a `sorry` with a real proof, then mark the node and
   proof `\leanok`.
4. `blueprint-check` — run the full local check suite below.

### `sorry` / `--wfail` policy

CI builds with `lake build --wfail`, so a `sorry` warning fails the build.
Committed code on `main` must be `sorry`-free. Do `formalize-node` stubbing on a
feature branch; it goes green once the `sorry`s are discharged. Never merge a
`sorry` to `main`.

## Local checks

After code changes, run the relevant local checks:

- `nix fmt -- --check .`
- `nix flake check`
- `lake build --wfail`
- `lake lint`
- `lake test`
- `lake exe mk_all --check`
- `leanblueprint web`
- `leanblueprint checkdecls`
- `python3 blueprint/source_links.py` (regenerate GitHub source links for the
  blueprint "Lean" buttons; run after `leanblueprint web`)

Use the mathlib cache before local Lean builds when dependencies are not yet
materialized:

- `lake exe cache get`

When you add or remove a module under `AxiomaticGeometry/`, run
`lake exe mk_all` to refresh the `AxiomaticGeometry.lean` import root.

For proof planning, prefer current mathlib documentation/search and tools such
as LeanSearch, Moogle, Loogle, LeanExplore, import/dependency graphs, module
docstrings, and Zulip/mathlib community review for large design choices.
