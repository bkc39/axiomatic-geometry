# AxiomaticGeometry

A Lean 4 + [mathlib](https://github.com/leanprover-community/mathlib4) project,
pinned with Nix, developing the **definitions and basic theory of Hilbert planes**
in axiomatic geometry, with the long-term goal of upstreaming into mathlib.

The current seed is the `IncidenceGeometry` typeclass — a set of points, a set of
lines, and an incidence relation satisfying Hilbert's incidence axioms (I1–I3) — on
top of which order, congruence, and the theory of Hilbert planes will be built.

The argument structure is tracked in a
[leanblueprint](https://github.com/PatrickMassot/leanblueprint) dependency graph
published to GitHub Pages.

## Workflow

This project is built around an autoformalization loop, encoded as Claude Code
skills under [`.claude/skills/`](.claude/skills):

1. **`pdf-to-blueprint`** — read a PDF of typeset mathematics and draft blueprint
   nodes (definitions/lemmas/theorems with their `\uses{}` dependencies).
2. **`formalize-node`** — turn a blueprint node into a Lean declaration stubbed with
   `sorry`, wiring its `\lean{}` tag so the argument structure type-checks.
3. **`discharge-sorry`** — replace a `sorry` with a real proof and mark the node
   `\leanok`.
4. **`blueprint-check`** — run the full local verification suite below.

> **`sorry` policy.** CI builds with `lake build --wfail`, which turns the `sorry`
> warning into an error. Committed code on `main` must therefore be `sorry`-free.
> Stubbing work (`formalize-node`) belongs on feature branches, which go green once
> the corresponding `sorry`s are discharged.

## Development

Enter the pinned shell:

```sh
nix develop
```

Fetch the mathlib cache and build:

```sh
lake exe cache get
lake build --wfail
```

Run the full local check suite before larger changes:

```sh
nix fmt -- --check .
nix flake check
lake lint
lake test
lake exe mk_all --check
leanblueprint web
leanblueprint checkdecls
python3 blueprint/source_links.py  # GitHub source links for the "Lean" buttons
```
