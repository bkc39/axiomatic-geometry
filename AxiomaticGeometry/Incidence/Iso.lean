import AxiomaticGeometry.Incidence

/-!
# Isomorphisms and automorphisms of incidence geometries

An isomorphism of incidence geometries (Hartshorne §6) is a bijection on points
together with a bijection on lines that preserves and reflects incidence. The
automorphisms of a fixed geometry form a group under composition.

All proofs in this file are currently `sorry` stubs.
-/

namespace AxiomaticGeometry

open IncidenceGeometry

/-- An **isomorphism** of incidence geometries: bijections on points and on lines
that preserve and reflect the incidence relation. -/
@[ext]
structure IncidenceIso
    (P₁ L₁ : Type*) [IncidenceGeometry P₁ L₁]
    (P₂ L₂ : Type*) [IncidenceGeometry P₂ L₂] where
  /-- The underlying bijection on points. -/
  toPointEquiv : P₁ ≃ P₂
  /-- The underlying bijection on lines. -/
  toLineEquiv : L₁ ≃ L₂
  /-- Incidence is preserved and reflected. -/
  map_liesOn : ∀ (p : P₁) (ℓ : L₁),
    liesOn p ℓ ↔ liesOn (toPointEquiv p) (toLineEquiv ℓ)

/-- An **automorphism** of an incidence geometry is an isomorphism of the geometry
with itself. -/
abbrev IncidenceAut (Point Line : Type*) [IncidenceGeometry Point Line] :=
  IncidenceIso Point Line Point Line

/-- Automorphisms of an incidence geometry form a group under composition. -/
instance {Point Line : Type*} [IncidenceGeometry Point Line] :
    Group (IncidenceAut Point Line) where
  one := ⟨Equiv.refl _, Equiv.refl _, by sorry⟩
  mul f g :=
    ⟨g.toPointEquiv.trans f.toPointEquiv, g.toLineEquiv.trans f.toLineEquiv, by sorry⟩
  inv f := ⟨f.toPointEquiv.symm, f.toLineEquiv.symm, by sorry⟩
  mul_assoc := by sorry
  one_mul := by sorry
  mul_one := by sorry
  inv_mul_cancel := by sorry

end AxiomaticGeometry
