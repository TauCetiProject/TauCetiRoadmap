import Mathlib
import TauCeti.RepresentationTheory.Symmetric.FrobeniusCharacteristic

/-! Target signatures for finite Gelfand pairs and perfect matchings.

`rawConvolution` defines the algebraic predicate in every characteristic.
`convolution` is its probability normalization, equivalent when |G| is nonzero.
The signatures below cover convolution closure, this comparison, the general
field inversion criterion, the semisimple fixed-dimension criterion, and the
matching pair and double-coset count. The matching Specht fixed-dimension target
uses the native complex Specht representation and expresses even row lengths.

Not statable at the pins: neither library has a Jack basis, so the headline
Z_λ = J_λ^(2) requires the stable ring of SchurWeyl §7.5, the Jack basis
of MacdonaldPolynomials §3.1 and the finite/stable characteristic comparison. The finite-variable Frobenius characteristic
and Specht modules do exist; the fixed-dimension statement specifies the
multiplicity-free decomposition of README §2.2 without an invented carrier.
`sorry` marks unproved roadmap goals.
-/
universe u v
namespace TauCetiRoadmap.FiniteGelfandPairsAndZonalPolynomials
noncomputable section
variable {k : Type u} {G : Type v} [Field k] [Group G] [Fintype G]

/-- Counting convolution, meaningful even when the group order vanishes in k. -/
def rawConvolution (f g : G → k) : G → k :=
  fun x => ∑ y : G, f (x * y⁻¹) * g y

/-- Probability normalization; use a nonzero group order for its algebra laws. -/
def convolution (f g : G → k) : G → k :=
  fun x => (Fintype.card G : k)⁻¹ * rawConvolution f g x

/-- Invariance under left and right translation by K. -/
def BiInvariant (K : Subgroup G) (f : G → k) : Prop :=
  ∀ a b : K, ∀ x : G, f (a * x * b) = f x

/-- Commutativity of counting convolution on the bi-invariant functions. -/
def IsGelfandPair (K : Subgroup G) : Prop :=
  ∀ f g : G → k, BiInvariant K f → BiInvariant K g →
    rawConvolution f g = rawConvolution g f

/-- Counting convolution preserves bi-invariance in every characteristic. -/
theorem convolution_biinvariant (K : Subgroup G) (f g : G → k)
    (hf : BiInvariant K f) (hg : BiInvariant K g) :
    BiInvariant K (rawConvolution f g) := by
  sorry

/-- Normalization sanity check: counting and probability predicates agree. -/
theorem gelfand_iff_normalized (K : Subgroup G) (hcard : (Fintype.card G : k) ≠ 0) :
    IsGelfandPair (k := k) K ↔
    ∀ f g : G → k, BiInvariant K f → BiInvariant K g →
      convolution f g = convolution g f := by
  sorry

/-- Inversion of every double coset is sufficient over any field. -/
theorem gelfand_trick (K : Subgroup G)
    (h : ∀ x : G, ∃ a b : K, x⁻¹ = a * x * b) :
    IsGelfandPair (k := k) K := by
  sorry

/-- The semisimple criterion, using native restricted invariants. -/
theorem gelfand_iff_fixed_dimension [IsAlgClosed k] (K : Subgroup G)
    (hcard : (Fintype.card G : k) ≠ 0) :
    IsGelfandPair (k := k) K ↔
    ∀ (V : Type u) [AddCommGroup V] [Module k V] [Module.Finite k V]
      (ρ : Representation k G V), ρ.IsIrreducible →
        Module.finrank k (Representation.invariants
          (ρ.comp K.subtype : Representation k K V)) ≤ 1 := by
  sorry

/-- The matching centralizer is a Gelfand pair over every coefficient field. -/
theorem matching_isGelfandPair (n : ℕ) (τ : Equiv.Perm (Fin (2 * n)))
    (hτ : τ * τ = 1) (hfix : ∀ i, τ i ≠ i) :
    IsGelfandPair (k := k) (Subgroup.centralizer {τ}) := by
  sorry

/-- Matching double cosets are counted by the partitions of n. -/
theorem card_doubleCosets (n : ℕ) (τ : Equiv.Perm (Fin (2 * n)))
    (hτ : τ * τ = 1) (hfix : ∀ i, τ i ≠ i) :
    Nat.card (DoubleCoset.Quotient
      (Subgroup.centralizer {τ} : Set (Equiv.Perm (Fin (2 * n))))
      (Subgroup.centralizer {τ})) = Nat.card (Nat.Partition n) := by
  sorry

/-- Precisely the even-row complex Specht modules have a matching-fixed line. -/
theorem matching_specht_fixed_dimension (n : ℕ) (τ : Equiv.Perm (Fin (2 * n)))
    (hτ : τ * τ = 1) (hfix : ∀ i, τ i ≠ i) (μ : Nat.Partition (2 * n)) :
    Module.finrank ℂ (Representation.invariants
      ((TauCeti.spechtModuleℂ μ).ρ.comp (Subgroup.centralizer {τ}).subtype)) =
      if ∀ r ∈ μ.parts, Even r then 1 else 0 := by
  sorry
end
end TauCetiRoadmap.FiniteGelfandPairsAndZonalPolynomials
