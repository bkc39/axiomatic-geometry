import AxiomaticGeometry.Incidence
import AxiomaticGeometry.Incidence.Parallel
import AxiomaticGeometry.Incidence.Iso
import AxiomaticGeometry.Incidence.Models.TwoSubset

/-!
# The three-point incidence geometry

Hartshorne's Example 6.1.2: the minimal model with three points and the three
two-element subsets as lines. It satisfies Playfair's axiom vacuously. Moreover it
is *categorical* among three-point geometries, and its automorphism group is the
symmetric group `S₃`.

The instance fields and the theorems below are currently `sorry` stubs.
-/

namespace AxiomaticGeometry

namespace ThreePoint

/-- The three points. -/
abbrev Point := Fin 3

/-- The lines: the three two-element subsets of the three points. -/
abbrev Line := TwoSubset 3

/-- The three-point geometry is an incidence geometry. -/
instance instIncidenceGeometry : IncidenceGeometry Point Line where
  liesOn p ℓ := p ∈ ℓ.val
  line_through := by sorry
  two_points := by sorry
  three_noncollinear := by sorry

/-- The three-point geometry satisfies Playfair's axiom (vacuously: any two distinct
lines meet). -/
theorem playfair : Playfair Point Line := by
  sorry

/-- **Categoricity.** Any incidence geometry with exactly three points is isomorphic
to the standard three-point geometry. -/
theorem categorical {P L : Type*} [IncidenceGeometry P L] [Fintype P]
    (h : Fintype.card P = 3) : Nonempty (IncidenceIso P L Point Line) := by
  sorry

/-- The automorphism group of the three-point geometry is `S₃`: every permutation of
the three points is realized by a unique automorphism. -/
noncomputable def autEquivPerm :
    IncidenceAut Point Line ≃* Equiv.Perm (Fin 3) := by
  sorry

end ThreePoint

end AxiomaticGeometry
