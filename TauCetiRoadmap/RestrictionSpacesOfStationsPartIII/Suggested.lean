module

public import Mathlib.Analysis.Normed.Field.Instances
public import Mathlib.NumberTheory.NumberField.Discriminant.Defs
public import Mathlib.NumberTheory.Padics.Complex
public import Mathlib.NumberTheory.RamificationInertia.Galois

/-!
# Restriction spaces of stations, part III: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems that are statable against the pinned Mathlib and Tau Ceti, each with `sorry`, together
with the one definition they need.

Stated here (README Layer 0, section 0.14, for number fields, with the Galois hypothesis for the inertia criterion):

* inertia read at an embedding into `ℂ_p`: for a Galois number field `K`, a prime `p` and a ring
  map `v : K → ℂ_p`, the automorphisms of `K` *inertial at* `v` (`IsInertialAt`) are as many as
  the ramification index of `p` in `K` (`card_isInertialAt_eq_ramificationIdxIn`, README
  0.14(a)(ii)), and `p` does not divide the discriminant of `K` exactly when the identity is the
  only automorphism inertial at `v` (`not_dvd_discr_iff_forall_isInertialAt_eq_one`, README
  0.14(a)(iii)).

The laws of the local differents (README 0.14(b)) follow in a few lines from the factorisation of
`|disc K|` in Mathlib and are stated in the README only.

Not statable at the pins:

* evaluation below and above the critical width (README 1.5(e)–(g)): the product of the
  evaluations at a legal family of pairwise apart live slots is injective below and surjective
  above the sum of their fine lengths;
* the toll bound and the gap bill (README 1.6(d)–(f)): the toll at a slot and a prime of the
  menu is at most `s.t · (2 · diff(p) + 3 · log p)` up to an error tiny at the scale, and a mode
  twisted by its gap bill flies into any other mode;
* the contracts of rebasing (README Layer 2): grid actions, synchronised and good cuts, rooted
  and watered plates, spans, rebased sheets and sound rolling families.

Each of these is about station parameters and station plates with their printing and pages
(RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartII), internal types and transfer
(HyperfiniteLengthCategories), scales with their residue fields (HyperfiniteLengthCategoriesPartII)
and length categories at a scale (HyperfiniteLengthCategoriesPartIII); neither Mathlib nor Tau
Ceti has these carriers at the pins, and this file imports no roadmap's file.
-/

@[expose] public section

noncomputable section

open NumberField

namespace TauCetiRoadmap.RestrictionSpacesOfStationsPartIII

/-! ## Layer 0: Ramification at an embedding into `ℂ_p` -/

/-- README 0.14: an automorphism `σ` of a field `K` is *inertial at* a ring map `v : K → ℂ_p`
if `|v(σx) − v(x)| < 1` for every `x ∈ K` with `|v(x)| ≤ 1`. For a Galois number field these
are the elements of the inertia group of the prime `{x ∈ O_K : |v(x)| < 1}` (README 0.14(a)(i)). -/
def IsInertialAt (p : ℕ) [Fact p.Prime] {K : Type*} [Field K] (v : K →+* ℂ_[p])
    (σ : K ≃ₐ[ℚ] K) : Prop :=
  ∀ x : K, ‖v x‖ ≤ 1 → ‖v (σ x) - v x‖ < 1

/-- README 0.14(a)(ii): for a Galois number field `K`, a prime `p` and a ring map
`v : K → ℂ_p`, the automorphisms of `K` inertial at `v` are as many as the ramification index
`e_p` of `p` in `K` (Mathlib `Ideal.card_inertia_eq_ramificationIdxIn`, read at the prime of
`v`; Milne, *Algebraic Number Theory*, Theorem 7.58 and Proposition 8.10). -/
theorem card_isInertialAt_eq_ramificationIdxIn (p : ℕ) [Fact p.Prime] (K : Type*) [Field K]
    [NumberField K] [IsGalois ℚ K] (v : K →+* ℂ_[p]) :
    Nat.card {σ : K ≃ₐ[ℚ] K // IsInertialAt p v σ} =
      (Ideal.span {(p : ℤ)}).ramificationIdxIn (𝓞 K) := by
  sorry

/-- README 0.14(a)(iii), the inertia criterion at an embedding: for a Galois number field `K`, a
prime `p` and a ring map `v : K → ℂ_p`, the prime `p` does not divide the discriminant of `K` if
and only if the identity is the only automorphism of `K` inertial at `v` (with Dedekind's
theorem, Milne, *Algebraic Number Theory*, Theorem 3.35). -/
theorem not_dvd_discr_iff_forall_isInertialAt_eq_one (p : ℕ) [Fact p.Prime] (K : Type*)
    [Field K] [NumberField K] [IsGalois ℚ K] (v : K →+* ℂ_[p]) :
    ¬ (p : ℤ) ∣ discr K ↔ ∀ σ : K ≃ₐ[ℚ] K, IsInertialAt p v σ → σ = 1 := by
  sorry

end TauCetiRoadmap.RestrictionSpacesOfStationsPartIII
