import Mathlib

/-! Actual normalized convolution and the finite Gelfand criterion.
The matching graph / stable zonal characteristic is constructed in README
Layers2–3, rather than hidden behind an invented Z-polynomial carrier.
`sorry` denotes unproved roadmap goals. -/
universe u
namespace TauCetiRoadmap.FiniteGelfandPairsAndZonalPolynomials
noncomputable section
variable {k G : Type u} [Field k] [Group G] [Fintype G]
def convolution (f g : G → k) : G → k :=
  fun x => (Fintype.card G : k)⁻¹ * ∑ y : G, f (x * y⁻¹) * g y
def BiInvariant (K : Subgroup G) (f : G → k) : Prop :=
  ∀ a b : K, ∀ x : G, f (a * x * b) = f x
def IsGelfandPair (K : Subgroup G) : Prop :=
  ∀ f g : G → k, BiInvariant K f → BiInvariant K g →
    convolution f g = convolution g f

theorem convolution_biinvariant (K : Subgroup G) (f g : G → k)
    (hf : BiInvariant K f) (hg : BiInvariant K g) :
    BiInvariant K (convolution f g) := by
  sorry

/-- Inversion of each double coset is sufficient; no converse is asserted. -/
theorem gelfand_trick (K : Subgroup G)
    (h : ∀ x : G, ∃ a b : K, x⁻¹ = a * x * b) :
    IsGelfandPair (k := k) K := by
  sorry

/-- The ordinary semisimple criterion, using native restricted invariants. -/
theorem gelfand_iff_fixed_dimension [CharZero k] [IsAlgClosed k] (K : Subgroup G) :
    IsGelfandPair (k := k) K ↔
    ∀ (V : Type u) [AddCommGroup V] [Module k V] [Module.Finite k V]
      (ρ : Representation k G V), ρ.IsIrreducible →
        Module.finrank k (Representation.invariants
          (ρ.comp K.subtype : Representation k K V)) ≤ 1 := by
  sorry
end
end TauCetiRoadmap.FiniteGelfandPairsAndZonalPolynomials
