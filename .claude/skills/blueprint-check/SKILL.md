---
name: blueprint-check
description: Use when the user wants to run the project's full local verification suite — phrases like "run the checks", "verify the blueprint", "is this ready to push/merge", "is CI going to pass", "run the local CI". Runs build/lint/test/mk_all and the leanblueprint steps inside `nix develop` and reports pass/fail per step.
version: 0.1.0
---

# blueprint-check

Run the same checks CI runs, locally, and report a per-step pass/fail summary. Use this
before pushing or opening a PR.

## Steps

Run each command (all inside the pinned shell). Stop and surface output on the first
hard failure, but report the full table of what ran.

```sh
nix develop -c lake exe cache get      # fetch mathlib cache (skip if already warm)
nix develop -c lake build --wfail      # MUST be sorry-free; --wfail fails on warnings
nix develop -c lake lint
nix develop -c lake test
nix develop -c lake exe mk_all --check # AxiomaticGeometry.lean imports every module
nix develop -c leanblueprint web       # blueprint builds; nodes/graph render
nix develop -c leanblueprint checkdecls # every \lean{} name resolves in compiled Lean
nix develop -c python3 blueprint/source_links.py
nix fmt -- --check .                    # treefmt (nixfmt + prettier) is clean
nix flake check                         # flake formatting check
```

## Reporting

Give the user a compact summary, e.g.:

| Step          | Result                        |
| ------------- | ----------------------------- |
| build --wfail | ✅                            |
| lint          | ✅                            |
| checkdecls    | ❌ (decl `Foo.bar` not found) |

## Interpreting failures

- **`declaration uses 'sorry'` under `--wfail`** → there is an undischarged stub. This is
  expected on a `formalize/*` branch; it must be clean before merging to `main`. Point
  the user to **`discharge-sorry`**.
- **`mk_all --check` fails** → a module is not imported by `AxiomaticGeometry.lean`; run
  `nix develop -c lake exe mk_all` to regenerate it.
- **`checkdecls` fails** → a blueprint `\lean{}` name does not match a real declaration;
  fix the tag or the Lean name (see **`formalize-node`**).
- **`nix fmt --check` fails** → run `nix fmt` (no `--check`) to auto-format, then review.
