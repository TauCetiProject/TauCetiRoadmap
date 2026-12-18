module

public import Mathlib
public import TauCeti.GroupTheory.Coxeter.Artin
public import TauCeti.GroupTheory.SpecificGroups.Braid.Basic

/-!
# Garside monoids and Artin groups of spherical type: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline theorems
against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the few definitions that
those statements need. Three have real bodies: the predicate for a Garside element of a monoid, the
Artin monoid of a Coxeter matrix as a presented monoid, and its standard generators. Every other
target, with its API and its Checks, is specified in `README.md` only; in particular the class
`GarsideMonoid`, the enveloping group, the normal forms and word reversing appear here only
through the statements about Artin monoids and groups below.

Left divisibility `a ≤_L b` of the README is Mathlib's `a ∣ b`, and right divisibility is
divisibility in the opposite monoid.
-/

@[expose] public section

namespace TauCetiRoadmap.GarsideTheory

/-! ## Layer 2: Garside elements -/

/-- A Garside element of a monoid (README 2.1): its left divisors and its right divisors are the
same elements, they are finitely many, and they generate the monoid. -/
structure IsGarsideElement {N : Type*} [Monoid N] (Δ : N) : Prop where
  /-- Left divisors and right divisors of `Δ` coincide. -/
  dvd_iff : ∀ a : N, a ∣ Δ ↔ MulOpposite.op a ∣ MulOpposite.op Δ
  /-- `Δ` has finitely many divisors. -/
  finite : {a : N | a ∣ Δ}.Finite
  /-- The divisors of `Δ` generate the monoid. -/
  closure : Submonoid.closure {a : N | a ∣ Δ} = ⊤

/-! ## Layer 5: the Artin monoid of a Coxeter matrix -/

section Artin

variable {B : Type*} (M : CoxeterMatrix B)

/-- The defining relations of the Artin monoid (README 5.1): the two alternating words of length
`M i j` in `i` and `j` are identified. -/
def artinMonoidRel : FreeMonoid B → FreeMonoid B → Prop := fun u v =>
  ∃ i j, u = FreeMonoid.ofList (CoxeterSystem.braidWord M i j) ∧
    v = FreeMonoid.ofList (CoxeterSystem.braidWord M j i)

/-- The Artin monoid `A⁺(M)` of a Coxeter matrix (README 5.1). -/
abbrev ArtinMonoid : Type _ := PresentedMonoid (artinMonoidRel M)

/-- The standard generator `σ i` of the Artin monoid (README 5.1). -/
def ArtinMonoid.gen (i : B) : ArtinMonoid M := PresentedMonoid.of (artinMonoidRel M) i

/-- The universal property of the Artin monoid (README 5.1): a family satisfying the braid
relations in a monoid extends uniquely to a homomorphism. -/
theorem ArtinMonoid.existsUnique_lift {N : Type*} [Monoid N] (f : B → N)
    (hf : TauCeti.ArtinGroup.IsLiftable M f) :
    ∃! φ : ArtinMonoid M →* N, ∀ i, φ (ArtinMonoid.gen M i) = f i := by
  sorry

/-- The Artin monoid of every Coxeter matrix is cancellative (README 5.2). -/
theorem ArtinMonoid.isCancelMul : IsCancelMul (ArtinMonoid M) := by
  sorry

/-- Two standard generators of the Artin monoid have a common right multiple exactly when the
entry of the Coxeter matrix is finite (README 5.2). -/
theorem ArtinMonoid.exists_gen_dvd_and_gen_dvd_iff {i j : B} (hij : i ≠ j) :
    (∃ x : ArtinMonoid M, ArtinMonoid.gen M i ∣ x ∧ ArtinMonoid.gen M j ∣ x) ↔ M i j ≠ 0 := by
  sorry

/-! ## Layer 6: spherical type -/

/-- If the Coxeter group is finite, the Artin monoid has a Garside element whose divisors are as
many as the elements of the Coxeter group, and every standard generator divides it
(README 6.1). -/
theorem ArtinMonoid.exists_isGarsideElement [Finite M.Group] :
    ∃ Δ : ArtinMonoid M, IsGarsideElement Δ ∧ (∀ i, ArtinMonoid.gen M i ∣ Δ) ∧
      Nat.card {a : ArtinMonoid M // a ∣ Δ} = Nat.card M.Group := by
  sorry

/-- If the Coxeter group is finite, the Artin monoid embeds in the Artin group (README 6.1). -/
theorem ArtinMonoid.exists_injective_toArtinGroup [Finite M.Group] :
    ∃ φ : ArtinMonoid M →* TauCeti.ArtinGroup M,
      (∀ i, φ (ArtinMonoid.gen M i) = TauCeti.ArtinGroup.gen M i) ∧ Function.Injective φ := by
  sorry

/-- An Artin group of spherical type is torsion free (README 6.1). -/
theorem artinGroup_eq_one_of_isOfFinOrder [Finite M.Group] (g : TauCeti.ArtinGroup M)
    (hg : IsOfFinOrder g) : g = 1 := by
  sorry

end Artin

/-- The braid groups are torsion free (README 6.3). -/
theorem braidGroup_eq_one_of_isOfFinOrder (n : ℕ) (g : TauCeti.BraidGroup n)
    (hg : IsOfFinOrder g) : g = 1 := by
  sorry

end TauCetiRoadmap.GarsideTheory
