---
name: discharge-sorry
description: Use when the user wants to replace a `sorry` with a real Lean proof — phrases like "prove this", "discharge the sorry/sorries", "fill in the proof of thm:...", "finish formalizing this lemma". Writes the proof, confirms it builds with --wfail (no sorry warning), and marks the blueprint node \leanok.
version: 0.1.0
---

# discharge-sorry

Replace a `sorry` with a genuine proof — the final phase of the loop. Success means
`lake build --wfail` is clean (no `declaration uses 'sorry'`) and the corresponding
blueprint node is marked `\leanok`.

## Steps

1. **Locate the `sorry`.** The user may name a declaration or blueprint label; otherwise
   `grep -rn "sorry" AxiomaticGeometry` and pick the target. Read its statement and the
   blueprint node's prose proof (it is the human-level plan).

2. **Find the tools, not just the tactic.** Prefer existing mathlib lemmas over bespoke
   arguments. Search aggressively:
   - In Lean: `exact?`, `apply?`, `rw?`, `simp?` at the goal.
   - External: LeanSearch, Loogle, Moogle, LeanExplore (see `AGENTS.md`).
   - Look at how the project's own definitions expose facts (e.g.
     `IncidenceGeometry.line_through ... |>.unique`).

3. **Write the proof** following the blueprint's prose argument. Keep it idiomatic and
   readable; match the surrounding style.

4. **Verify with `--wfail`.** This is the gate that distinguishes done from stubbed:

   ```sh
   nix develop -c lake build --wfail
   ```

   It must pass with no `sorry` warning. Run `nix develop -c lake lint` too.

5. **Mark the blueprint done.** In `blueprint/src/content.tex`, add `\leanok` to the
   node's statement **and** (for theorems) inside its `\begin{proof}` block. Then:

   ```sh
   nix develop -c leanblueprint web
   nix develop -c leanblueprint checkdecls
   ```

   Confirm the node now shows as proven (green) in the dependency graph.

6. **If a dependency is still `sorry`,** that is fine for a partial proof, but the node
   is not truly `\leanok` until its `\uses` are also done — note this to the user rather
   than marking it green prematurely.

## Hand-off

Once all `sorry`s on the branch are discharged and `lake build --wfail` is clean, the
branch is mergeable to `main`. Suggest running **`blueprint-check`** for the full suite
before opening a PR.
