import AxiomaticGeometry.Incidence
import AxiomaticGeometry.Incidence.Parallel
import AxiomaticGeometry.Incidence.Models.FivePoint

/-!
# Independence of the incidence axioms

Hartshorne's Proposition 6.2: the axioms (I1), (I2), (I3) and Playfair's axiom (P)
are independent. To express "fails one axiom but satisfies the others" we phrase each
axiom as a standalone predicate on a bare incidence relation `lo : P → L → Prop`
(the counterexamples cannot be `IncidenceGeometry` instances, since each one breaks a
defining field).

The witnesses (for the eventual proof) are:
* `¬ (I1)`: three points with no lines;
* `¬ (I2)`: three points with an extra one-point line;
* `¬ (I3)`: three collinear points (a single line through all of them);
* `¬ (P)` : the five-point geometry `FivePoint`.

`axioms_independent` is currently a `sorry` stub.
-/

namespace AxiomaticGeometry

namespace Independence

variable {P L : Type*}

/-- Axiom (I1) for a bare incidence relation: two distinct points lie on a unique
common line. -/
def I1 (lo : P → L → Prop) : Prop :=
  ∀ {p q : P}, p ≠ q → ∃! ℓ : L, lo p ℓ ∧ lo q ℓ

/-- Axiom (I2) for a bare incidence relation: every line has at least two points. -/
def I2 (lo : P → L → Prop) : Prop :=
  ∀ ℓ : L, ∃ p q : P, p ≠ q ∧ lo p ℓ ∧ lo q ℓ

/-- Axiom (I3) for a bare incidence relation: there are three noncollinear points. -/
def I3 (lo : P → L → Prop) : Prop :=
  ∃ p q r : P, p ≠ q ∧ p ≠ r ∧ q ≠ r ∧ ¬ ∃ ℓ : L, lo p ℓ ∧ lo q ℓ ∧ lo r ℓ

/-- Playfair's axiom (P) for a bare incidence relation: through each point there is
at most one line parallel to a given line (parallel = equal or sharing no point). -/
def IP (lo : P → L → Prop) : Prop :=
  ∀ (A : P) (ℓ : L) {m m' : L},
    lo A m → (m = ℓ ∨ ¬ ∃ x, lo x m ∧ lo x ℓ) →
    lo A m' → (m' = ℓ ∨ ¬ ∃ x, lo x m' ∧ lo x ℓ) → m = m'

/-- **(Proposition 6.2)** The axioms (I1), (I2), (I3) and (P) are independent: for
each one there is a model where it fails while the other three hold. -/
theorem axioms_independent :
    (∃ (P L : Type) (lo : P → L → Prop), ¬ I1 lo ∧ I2 lo ∧ I3 lo ∧ IP lo) ∧
    (∃ (P L : Type) (lo : P → L → Prop), I1 lo ∧ ¬ I2 lo ∧ I3 lo ∧ IP lo) ∧
    (∃ (P L : Type) (lo : P → L → Prop), I1 lo ∧ I2 lo ∧ ¬ I3 lo ∧ IP lo) ∧
    (∃ (P L : Type) (lo : P → L → Prop), I1 lo ∧ I2 lo ∧ I3 lo ∧ ¬ IP lo) := by
  sorry

end Independence

end AxiomaticGeometry
