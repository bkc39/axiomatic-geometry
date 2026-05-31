import AxiomaticGeometry.Incidence
import AxiomaticGeometry.Incidence.Parallel
import AxiomaticGeometry.Incidence.Models.TwoSubset

/-!
# The five-point incidence geometry

Hartshorne's Example 6.1.3: five points, with the ten two-element subsets as lines.
This is an incidence geometry that does **not** satisfy Playfair's axiom — it is the
standard witness that (P) is independent of (I1)–(I3).

The instance fields and `not_playfair` are currently `sorry` stubs.
-/

namespace AxiomaticGeometry

namespace FivePoint

/-- The five points. -/
abbrev Point := Fin 5

/-- The lines: all two-element subsets of the five points. -/
abbrev Line := TwoSubset 5

/-- The five-point geometry is an incidence geometry. -/
instance instIncidenceGeometry : IncidenceGeometry Point Line where
  liesOn p ℓ := p ∈ ℓ.val
  line_through := by sorry
  two_points := by sorry
  three_noncollinear := by sorry

/-- The five-point geometry does not satisfy Playfair's axiom: through a point off a
line there are two distinct lines parallel to it. -/
theorem not_playfair : ¬ Playfair Point Line := by
  sorry

end FivePoint

end AxiomaticGeometry
