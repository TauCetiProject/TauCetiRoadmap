module

public import Mathlib.Analysis.Normed.Group.AddCircle
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.NumberTheory.NumberField.InfinitePlace.Embeddings
public import Mathlib.NumberTheory.Padics.Complex

/-!
# Pressure laws and tagged packets, part II: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states, against the pinned Mathlib,
the headline theorems of the roadmap that are statable there, each with `sorry`, with the few
definitions they need.

Stated below:

* the decomposition of characters of the ring of integers of a number field over places, at the
  budget `2 n_K log n_K` (README §2.8(b)), and at the threshold of the source's formal library,
  the number of places times `log (16 ^ (2 n_K))` (README §2.8(a));
* the existence of a mean nonnegative on the bounded members of a set of tests (README §1.4(a));
* the existence of a translation-invariant mean on every nonempty commutative semigroup (README
  §1.4(c)); its case for commutative monoids is README §1.4(b).

Not statable at the pins, and not stated here:

* the product formula from modular prices (README §2.9): a scene with modular prices has a
  formula over every number field. It lacks scenes (PressureLawsAndTaggedPackets §1.1) and layouts
  and crude prices on a set of sites (ArithmeticTensorProductFormulaPartII Layer 3), on which the
  modular tables, the representatives, the menus and the formulas of README §§1.13, 2.6 and 2.7
  are built;
* costs with chip agreement, from a formula (README §3.11(a), (b)) and from modular prices (README
  §3.11(c)). They lack, besides scenes and crude prices, the Gaussian width
  (ArithmeticTensorProductFormula §1.1), the measure Λ and certificates (PressureLawsAndTaggedPackets
  §§1.2 and 2.5) and devices with their prices (ArithmeticTensorProductFormulaPartII Layer 6), from
  which the configurations, the cost class, the engines and chip agreement of README §§1.2, 1.3
  and 1.5 are defined;
* the engines of an inner datum and chip agreement from tolls (README §3.10): they lack the same
  devices and engines.

None of these is replaced here by a weaker statement or a free predicate.
-/

@[expose] public section

namespace TauCetiRoadmap.PressureLawsAndTaggedPacketsPartII

/-! ## Layer 1: the cost class and its vocabulary -/

/-- A *mean* on a set `I` (README §1.4): a real linear map `E` on all real functions on `I` with
`E 1 = 1` that is monotone between functions of bounded range. It takes the value `c` on the
constant `c`, and it exists only on a nonempty set. -/
def IsMean {I : Type*} (E : (I → ℝ) →ₗ[ℝ] ℝ) : Prop :=
  E 1 = 1 ∧ ∀ f g : I → ℝ, Bornology.IsBounded (Set.range f) →
    Bornology.IsBounded (Set.range g) → f ≤ g → E f ≤ E g

/-- **Means from tests** (README §1.4(a)). If a set `T` of real functions on `I` contains `0`, is
closed under addition, and every upper bound of every member of `T` is nonnegative, then some mean
is nonnegative on the bounded members of `T`. The route specialises the minimax lemma for means of
ArithmeticTensorPricesPartII §4.1 and extends the functional linearly to all functions. -/
theorem exists_isMean_of_tests {I : Type*} (T : Set (I → ℝ)) (h0 : 0 ∈ T)
    (hadd : ∀ f ∈ T, ∀ g ∈ T, f + g ∈ T)
    (hub : ∀ f ∈ T, ∀ b : ℝ, (∀ i, f i ≤ b) → 0 ≤ b) :
    ∃ E : (I → ℝ) →ₗ[ℝ] ℝ, IsMean E ∧
      ∀ f ∈ T, Bornology.IsBounded (Set.range f) → 0 ≤ E f := by
  sorry

/-- **Invariant means on commutative semigroups** (README §1.4(c)). Every nonempty commutative
semigroup `M`, written additively, carries a mean that does not change when a bounded function is
translated by any `a ∈ M`. No neutral element is assumed; for a commutative monoid this is README
§1.4(b). -/
theorem exists_isMean_add_invariant (M : Type*) [AddCommSemigroup M] [Nonempty M] :
    ∃ E : (M → ℝ) →ₗ[ℝ] ℝ, IsMean E ∧
      ∀ f : M → ℝ, Bornology.IsBounded (Set.range f) → ∀ a : M,
        E (fun x => f (x + a)) = E f := by
  sorry

/-! ## Layer 2: the product formula -/

/-- A *finite place* of a field `K` in the sense of the README (Conventions): a prime `p` with a
ring map `K → ℂ_p`. Distinct embeddings over one prime ideal are distinct finite places, which
makes this finer than Mathlib's `NumberField.FinitePlace`. -/
structure PadicEmbedding (K : Type*) [Field K] where
  /-- The prime of the place. -/
  p : ℕ
  /-- The primality of `p`, as an instance for `ℂ_[p]`. -/
  [fact_prime : Fact p.Prime]
  /-- The embedding of `K` into the `p`-adic complex numbers. -/
  ι : K →+* ℂ_[p]

attribute [instance] PadicEmbedding.fact_prime

/-- An additive character `ψ` of a seminormed group `L` is *admitted at* `β` (README §2.8) when
`‖ψ z‖ ≤ e^β ‖z‖` for every `z`, the norm on `ℝ/ℤ` being the distance to `ℤ`. -/
def AdmittedAt {L : Type*} [SeminormedAddCommGroup L] (ψ : L →+ UnitAddCircle) (β : ℝ) :
    Prop :=
  ∀ z, ‖ψ z‖ ≤ Real.exp β * ‖z‖

open NumberField in
/-- **Characters of the integers over places** (README §2.8(b)). Let `K` be a number field of
degree `n`, `s` a finite set of finite places and `β` a real budget at the embeddings `K → ℂ`
(`βa`) and at the finite places (`βf`), whose sum over the embeddings and the places of `s` is at
least `2 n log n`. Then every additive `χ : 𝓞 K → ℝ/ℤ` is `x ↦ Σ_w ψ_w (w x)`, the sum over the
embeddings and the places of `s`, for additive characters `ψ_w` of `ℂ` and of `ℂ_p` admitted at
the budgets. The route covers `K` by adelic balls (ArithmeticTensorPrices §2.5). -/
theorem exists_decomposition_of_budget (K : Type*) [Field K] [NumberField K]
    (s : Finset (PadicEmbedding K)) (βa : (K →+* ℂ) → ℝ) (βf : PadicEmbedding K → ℝ)
    (hβ : 2 * (Module.finrank ℚ K : ℝ) * Real.log (Module.finrank ℚ K) ≤
      ∑ σ : K →+* ℂ, βa σ + ∑ v ∈ s, βf v)
    (χ : 𝓞 K →+ UnitAddCircle) :
    ∃ (ψa : (K →+* ℂ) → ℂ →+ UnitAddCircle)
      (ψf : (v : PadicEmbedding K) → ℂ_[v.p] →+ UnitAddCircle),
      (∀ σ, AdmittedAt (ψa σ) (βa σ)) ∧ (∀ v ∈ s, AdmittedAt (ψf v) (βf v)) ∧
      ∀ x : 𝓞 K, ∑ σ : K →+* ℂ, ψa σ (σ x) + ∑ v ∈ s, ψf v (v.ι x) = χ x := by
  sorry

open NumberField in
/-- **Characters of the integers over places, at the library's threshold** (README §2.8(a)). The
conclusion of `exists_decomposition_of_budget` holds when the budgets sum to at least
`#spots(s) · log gap(K)`, with `#spots(s)` the number of embeddings `K → ℂ` plus the number of
places of `s` and `gap(K) = 16 ^ (2 n)`. This is the form of the source's formal library
(OAI26lib, RankCircuits/PF/Characters.lean, decompose), and it follows from §2.8(b). -/
theorem exists_decomposition_of_gap_budget (K : Type*) [Field K] [NumberField K]
    (s : Finset (PadicEmbedding K)) (βa : (K →+* ℂ) → ℝ) (βf : PadicEmbedding K → ℝ)
    (hβ : ((Fintype.card (K →+* ℂ) + s.card : ℕ) : ℝ) *
        Real.log ((16 : ℝ) ^ (2 * Module.finrank ℚ K)) ≤
      ∑ σ : K →+* ℂ, βa σ + ∑ v ∈ s, βf v)
    (χ : 𝓞 K →+ UnitAddCircle) :
    ∃ (ψa : (K →+* ℂ) → ℂ →+ UnitAddCircle)
      (ψf : (v : PadicEmbedding K) → ℂ_[v.p] →+ UnitAddCircle),
      (∀ σ, AdmittedAt (ψa σ) (βa σ)) ∧ (∀ v ∈ s, AdmittedAt (ψf v) (βf v)) ∧
      ∀ x : 𝓞 K, ∑ σ : K →+* ℂ, ψa σ (σ x) + ∑ v ∈ s, ψf v (v.ι x) = χ x := by
  sorry

end TauCetiRoadmap.PressureLawsAndTaggedPacketsPartII
