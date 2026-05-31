/-
Copyright (c) 2026 AxiomaticGeometry contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: AxiomaticGeometry contributors
-/
import AxiomaticGeometry

open AxiomaticGeometry

namespace AxiomaticGeometryTest

-- The incidence-geometry typeclass elaborates and its fields have the expected types.
#check @IncidenceGeometry
#check @IncidenceGeometry.line_unique

-- A line through two distinct points is unique (uniqueness part of axiom I1).
example {Point Line : Type} [IncidenceGeometry Point Line] {p q : Point} (hpq : p ≠ q)
    {ℓ₁ ℓ₂ : Line} (h₁ : IncidenceGeometry.liesOn p ℓ₁ ∧ IncidenceGeometry.liesOn q ℓ₁)
    (h₂ : IncidenceGeometry.liesOn p ℓ₂ ∧ IncidenceGeometry.liesOn q ℓ₂) : ℓ₁ = ℓ₂ :=
  IncidenceGeometry.line_unique hpq h₁ h₂

end AxiomaticGeometryTest

def main : IO UInt32 :=
  pure 0
