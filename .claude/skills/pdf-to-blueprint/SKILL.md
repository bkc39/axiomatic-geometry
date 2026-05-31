---
name: pdf-to-blueprint
description: Use when the user wants to turn a PDF (or pages/notes) of typeset mathematics into leanblueprint nodes — phrases like "draft a blueprint from this PDF", "blueprint these notes", "convert this paper section into blueprint", "add these definitions/lemmas to the blueprint". Reads the source math and writes definition/lemma/theorem nodes into blueprint/src/content.tex with dependency edges.
version: 0.1.0
---

# pdf-to-blueprint

Translate typeset mathematics into [leanblueprint](https://github.com/PatrickMassot/leanblueprint)
nodes in `blueprint/src/content.tex`. This is the **first** phase of the project's
autoformalization loop: capture the argument _structure_ before any Lean is written.

## Steps

1. **Read the source.** Use the Read tool on the PDF the user points to (Read renders
   PDFs). If they reference specific pages, read just those. Extract the definitions,
   lemmas, propositions, and theorems and — crucially — _which results each one depends
   on_. Sketch the dependency DAG before writing.

2. **Decide placement.** New chapter or existing one? Chapters are `\chapter{...}` in
   `content.tex`. Group related results under a chapter with a short prose intro.

3. **Write one node per result.** Use the theorem environments declared in
   `blueprint/src/macros/common.tex`: `definition`, `theorem`, `proposition`, `lemma`,
   `corollary`. For each node:
   - `\label{kind:slug}` — stable handle (`def:`, `thm:`, `lem:`, `prop:`, `cor:`).
   - `\lean{Namespace.decl_name}` — the **intended** fully-qualified Lean name. It is
     fine if it does not exist yet; `formalize-node` will create it.
   - `\uses{label,...}` — every label this statement depends on. This is what draws the
     dependency graph; be thorough. Put `\uses` in the _proof_ block for proof-only
     dependencies, in the statement for ones the statement needs.
   - **Do not** add `\leanok` yet — that marker means "formalized and proven in Lean",
     which happens in `discharge-sorry`. Leave it off so the graph shows the node as
     not-yet-done.

   Example shape (mirrors `content.tex`):

   ```latex
   \begin{theorem}[Short human name]
     \label{thm:my-slug}
     \lean{AxiomaticGeometry.MyNamespace.my_theorem}
     \uses{def:incidence-geometry}
     Prose statement.
   \end{theorem}
   \begin{proof}
     \uses{lem:helper}
     Prose proof sketch (or omit the body for now).
   \end{proof}
   ```

4. **Faithful prose.** Transcribe the mathematics accurately; do not "fix" or
   reformulate the source unless the user asks. Use `$...$`/`\[...\]` math.

5. **Verify it builds.** Run `nix develop -c leanblueprint web` and confirm there are no
   LaTeX errors and the new nodes appear in `blueprint/web`. (`mathjax-dollars=False`, so
   inline math must use `$...$` / `\(...\)` correctly.)

## Hand-off

Tell the user which nodes you added and their `\lean{}` targets, then suggest running
**`formalize-node`** on each to create the Lean stubs. Do not edit Lean source here.
