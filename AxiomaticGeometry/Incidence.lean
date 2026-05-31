import Mathlib

/-!
# Incidence geometry

This file introduces the most basic layer of axiomatic geometry: an *incidence
geometry* in the sense of Hilbert. It is a set of `Point`s, a set of `Line`s, and
an incidence relation `liesOn` satisfying Hilbert's three incidence axioms I1–I3.

This is the foundation on which order, congruence, and ultimately the theory of
Hilbert planes will be built. For now it is the seed declaration of the project
and demonstrates the blueprint ↔ Lean workflow end to end.
-/

namespace AxiomaticGeometry

/-- A Hilbert-style **incidence geometry**: a type of `Point`s, a type of `Line`s,
and an incidence relation `liesOn` satisfying Hilbert's incidence axioms I1–I3. -/
class IncidenceGeometry (Point : Type*) (Line : Type*) where
  /-- `liesOn p ℓ` means the point `p` is incident to (lies on) the line `ℓ`. -/
  liesOn : Point → Line → Prop
  /-- **(I1)** Any two distinct points lie on a unique common line. -/
  line_through : ∀ {p q : Point}, p ≠ q →
    ∃! ℓ : Line, liesOn p ℓ ∧ liesOn q ℓ
  /-- **(I2)** Every line contains at least two distinct points. -/
  two_points : ∀ ℓ : Line, ∃ p q : Point, p ≠ q ∧ liesOn p ℓ ∧ liesOn q ℓ
  /-- **(I3)** There exist three pairwise-distinct points not all on one line. -/
  three_noncollinear : ∃ p q r : Point, p ≠ q ∧ p ≠ r ∧ q ≠ r ∧
    ¬ ∃ ℓ : Line, liesOn p ℓ ∧ liesOn q ℓ ∧ liesOn r ℓ

namespace IncidenceGeometry

variable {Point Line : Type*} [IncidenceGeometry Point Line]

/-- Two distinct points determine their line: any two lines through the same pair
of distinct points coincide. This follows immediately from the uniqueness part of
incidence axiom **(I1)**.

It is a genuine, `sorry`-free proof and exists to exercise the full blueprint ↔
Lean `\leanok` loop on a real (if elementary) statement. -/
theorem line_unique {p q : Point} (hpq : p ≠ q) {ℓ₁ ℓ₂ : Line}
    (h₁ : liesOn p ℓ₁ ∧ liesOn q ℓ₁) (h₂ : liesOn p ℓ₂ ∧ liesOn q ℓ₂) :
    ℓ₁ = ℓ₂ :=
  (line_through hpq).unique h₁ h₂

end IncidenceGeometry

end AxiomaticGeometry
