import AxiomaticGeometry.Incidence

/-!
# Pair-set lines for finite models

A convenient line type for small finite incidence geometries: the lines are the
two-element subsets of the points, with incidence given by membership. Both the
three-point and five-point models of Hartshorne §6 use this shape.
-/

namespace AxiomaticGeometry

/-- The lines of a finite model on `Fin n`: the two-element subsets of the points.
Incidence is membership, `liesOn p ℓ := p ∈ ℓ.val`. -/
abbrev TwoSubset (n : ℕ) := {s : Finset (Fin n) // s.card = 2}

end AxiomaticGeometry
