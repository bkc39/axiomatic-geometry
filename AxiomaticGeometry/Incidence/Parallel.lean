import AxiomaticGeometry.Incidence

/-!
# Parallelism and Playfair's axiom

This file develops the first consequences of the incidence axioms (Hartshorne §6):
the fact that two distinct lines meet in at most one point (Proposition 6.1), the
`Parallel` relation on lines, and Playfair's parallel axiom `Playfair` stated as a
*property* a geometry may or may not enjoy. Under Playfair, parallelism becomes an
equivalence relation.

All proofs in this file are currently `sorry` stubs created during the
`formalize-node` phase; they are discharged in a later pass.
-/

namespace AxiomaticGeometry

namespace IncidenceGeometry

variable {Point Line : Type*} [IncidenceGeometry Point Line]

/-- **(Proposition 6.1)** Two distinct lines have at most one point in common: if
`p` and `q` both lie on each of the distinct lines `ℓ₁` and `ℓ₂`, then `p = q`. -/
theorem eq_of_two_common_points {ℓ₁ ℓ₂ : Line} {p q : Point}
    (hp : liesOn p ℓ₁ ∧ liesOn p ℓ₂) (hq : liesOn q ℓ₁ ∧ liesOn q ℓ₂)
    (hℓ : ℓ₁ ≠ ℓ₂) : p = q := by
  sorry

/-- Two lines are **parallel** if they are equal or have no point in common.
In particular, every line is parallel to itself. -/
def Parallel (ℓ m : Line) : Prop :=
  ℓ = m ∨ ¬ ∃ p : Point, liesOn p ℓ ∧ liesOn p m

/-- Parallelism is reflexive: every line is parallel to itself. -/
theorem Parallel.refl (ℓ : Line) : Parallel (Point := Point) ℓ ℓ := by
  sorry

/-- Parallelism is symmetric. (It is **not** transitive in general; transitivity
requires Playfair's axiom, see `Playfair.parallel_trans`.) -/
theorem Parallel.symm {ℓ m : Line} :
    Parallel (Point := Point) ℓ m → Parallel (Point := Point) m ℓ := by
  sorry

end IncidenceGeometry

open IncidenceGeometry

/-- **Playfair's axiom (P)** for an incidence geometry: through any point `A` there
is at most one line parallel to a given line `ℓ`. This is a property a geometry may
or may not satisfy; it is not part of the definition of an incidence geometry. -/
def Playfair (Point Line : Type*) [IncidenceGeometry Point Line] : Prop :=
  ∀ (A : Point) (ℓ : Line) {m m' : Line},
    liesOn A m → IncidenceGeometry.Parallel (Point := Point) ℓ m →
    liesOn A m' → IncidenceGeometry.Parallel (Point := Point) ℓ m' → m = m'

/-- Under Playfair's axiom, parallelism is transitive, hence (with reflexivity and
symmetry) an equivalence relation on lines. -/
theorem Playfair.parallel_trans {Point Line : Type*} [IncidenceGeometry Point Line]
    (h : Playfair Point Line) {ℓ m n : Line}
    (h₁ : IncidenceGeometry.Parallel (Point := Point) ℓ m)
    (h₂ : IncidenceGeometry.Parallel (Point := Point) m n) :
    IncidenceGeometry.Parallel (Point := Point) ℓ n := by
  sorry

end AxiomaticGeometry
