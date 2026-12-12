module

public import Mathlib
public import TauCeti.AlgebraicGeometry.EllipticCurve.BirchSwinnertonDyer.Statement
public import TauCeti.AlgebraicGeometry.EllipticCurve.GaloisCohomology.Selmer.NumberField
public import TauCeti.AlgebraicGeometry.EllipticCurve.MordellWeil.FinitelyGenerated
public import TauCeti.AlgebraicGeometry.EllipticCurve.QuadraticTwist.Basic

/-!
# The 2-converse for elliptic curves with rational two-torsion: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems that can be expressed against the pinned Mathlib and Tau Ceti, each with `sorry`.

The `2^∞`-Selmer group has no carrier at the pins, but the finite-level Selmer groups
`Sel_{2ⁿ}(E/K)` do (`WeierstrassCurve.selmerGroup` with the completions at every place). The
corank `s₂(E/K)` is therefore stated through their growth: `HasTwoInfinitySelmerCorank E s` says
that `#Sel_{2ⁿ}(E/K)` is `2^{sn}` up to a factor bounded independently of `n`. README §0.1 proves
that this is the `ℤ₂`-corank of `Sel_{2^∞}(E/K)`. The analytic order is taken, as in Tau Ceti's
statement of the Birch–Swinnerton-Dyer conjecture, for every continuation of the actual
`L`-series to a connected open set containing `s = 1` (`LSeries.IsContinuationOn`).

The following end statements of the README are not stated here, because their carriers are not
at the pins:
* the cyclotomic and ring-class missing-vertex theorems (§§5.7, 7.9) and the central determinant
  formulas (§§5.5, 7.4) need Kato's zeta elements, Selmer complexes over Iwasawa algebras and
  Heegner points over ring class fields;
* the coefficient systems of Layer 8 need modular forms of weight `3/2` with character;
* the parity statement of §0.3 needs the root number of `E`, which needs modularity.
The pure algebra of Layer 2 and the graph calculus of Layer 3 are statable at the pins; they are
specified in the README.
-/

@[expose] public section

namespace TauCetiRoadmap.RationalTwoTorsionTwoConverse

open WeierstrassCurve

/-! ## Layer 0: Selmer coranks and the three ranks -/

/-- The `2ⁿ`-Selmer group `Sel_{2ⁿ}(E/K)` of a Weierstrass curve over a number field, with the
local condition at every place, finite and infinite. -/
noncomputable def twoPowerSelmerGroup {K : Type*} [Field K] [NumberField K]
    (E : WeierstrassCurve K) (n : ℕ) :=
  E.selmerGroup (L := TauCeti.GlobalNumberFields.Place.Completion (K := K))
    (fun _ ↦ IsSepClosed.lift) (2 ^ n)

/-- `E` has `2^∞`-Selmer corank `s` over `K`: the order of `Sel_{2ⁿ}(E/K)` lies between `2^{sn}`
and `C · 2^{sn}` for a constant `C` independent of `n`. -/
def HasTwoInfinitySelmerCorank {K : Type*} [Field K] [NumberField K]
    (E : WeierstrassCurve K) (s : ℕ) : Prop :=
  ∃ C : ℕ, ∀ n : ℕ, 2 ^ (s * n) ≤ Nat.card (twoPowerSelmerGroup E n) ∧
    Nat.card (twoPowerSelmerGroup E n) ≤ C * 2 ^ (s * n)

/-- Every elliptic curve over a number field has a `2^∞`-Selmer corank (README §0.1). -/
theorem exists_hasTwoInfinitySelmerCorank {K : Type*} [Field K] [NumberField K]
    (E : WeierstrassCurve K) [E.IsElliptic] :
    ∃ s : ℕ, HasTwoInfinitySelmerCorank E s := by
  sorry

/-- The corank in `HasTwoInfinitySelmerCorank` is determined (README §0.1). This is a sanity check
on the predicate, not arithmetic: bounds `2^{sn} ≤ aₙ ≤ C·2^{sn}` and `2^{s'n} ≤ aₙ ≤ C'·2^{s'n}` on
one sequence force `s = s'`, so nothing about `E` is used. The arithmetic content is
`exists_hasTwoInfinitySelmerCorank`. -/
theorem HasTwoInfinitySelmerCorank.unique {K : Type*} [Field K] [NumberField K]
    {E : WeierstrassCurve K} {s s' : ℕ} (h : HasTwoInfinitySelmerCorank E s)
    (h' : HasTwoInfinitySelmerCorank E s') : s = s' := by
  sorry

/-- **The three ranks** (README §0.2; OAI Lemma 2.1): the `2^∞`-Selmer corank is the Mordell–Weil
rank plus the corank of `Sha(E/ℚ)[2^∞]`, the latter measured by the growth of `#Sha(E/ℚ)[2ⁿ]`. -/
theorem hasTwoInfinitySelmerCorank_iff (E : WeierstrassCurve ℚ) [E.IsElliptic] (s : ℕ) :
    HasTwoInfinitySelmerCorank E s ↔ ∃ c : ℕ, s = Module.finrank ℤ E.toAffine.Point + c ∧
      ∃ C : ℕ, ∀ n : ℕ, 2 ^ (c * n) ≤ Nat.card (AddSubgroup.torsionBy E.sha (2 ^ n)) ∧
        Nat.card (AddSubgroup.torsionBy E.sha (2 ^ n)) ≤ C * 2 ^ (c * n) := by
  sorry

/-- **The quadratic corank identity** (README §0.5; OAI Lemma 2.2): for the quadratic field
`K = ℚ(θ)` with `θ² = k` and `k` not a square in `ℚ`, the corank over `K` is the sum of the coranks
of `E` and of its quadratic twist by `k` over `ℚ`. The twist is `quadraticTwistOf 0 (-k)`, whose
twisting parameter is `4k`. -/
theorem hasTwoInfinitySelmerCorank_baseChange {K : Type*} [Field K] [NumberField K]
    [Algebra ℚ K] (hK : Module.finrank ℚ K = 2) {k : ℚ} (hk : ¬IsSquare k) {θ : K}
    (hθ : θ ^ 2 = algebraMap ℚ K k) (E : WeierstrassCurve ℚ) [E.IsElliptic] {s s' : ℕ}
    (hs : HasTwoInfinitySelmerCorank E s)
    (hs' : HasTwoInfinitySelmerCorank (E.quadraticTwistOf 0 (-k)) s') :
    HasTwoInfinitySelmerCorank (E.map (algebraMap ℚ K)) (s + s') := by
  sorry

/-! ## Layer 9: the two cases and the main theorem -/

/-- **Corank zero** (README §9.2; OAI Proposition 9.7): if `E(ℚ)` has a point of order two and
`s₂(E) = 0`, then `L(E, 1) ≠ 0`, for every continuation of the `L`-series to a connected open set
containing `1`. -/
theorem apply_one_ne_zero_of_twoSelmerCorank_zero (E : WeierstrassCurve ℚ) [E.IsElliptic]
    (hE : ∃ P : E.toAffine.Point, P ≠ 0 ∧ 2 • P = 0) (h : HasTwoInfinitySelmerCorank E 0)
    {F : ℂ → ℂ} {U : Set ℂ} (hF : LSeries.IsContinuationOn ((↑) ∘ E.LFunction) F U)
    (h₁ : 1 ∈ U) :
    F 1 ≠ 0 := by
  sorry

/-- **Corank one** (README §9.8; OAI Proposition 9.14): if `E(ℚ)` has a point of order two and
`s₂(E) = 1`, then `L(E, s)` has a simple zero at `s = 1`. -/
theorem analyticOrderAt_eq_one_of_twoSelmerCorank_one (E : WeierstrassCurve ℚ) [E.IsElliptic]
    (hE : ∃ P : E.toAffine.Point, P ≠ 0 ∧ 2 • P = 0) (h : HasTwoInfinitySelmerCorank E 1)
    {F : ℂ → ℂ} {U : Set ℂ} (hF : LSeries.IsContinuationOn ((↑) ∘ E.LFunction) F U)
    (h₁ : 1 ∈ U) :
    analyticOrderAt F 1 = 1 := by
  sorry

/-- **The rational-two-torsion 2-converse** (README §9.9; OAI Theorem 1.1): if `E(ℚ)` has a point of
order two and `s₂(E) ≤ 1`, then the order of vanishing of `L(E, s)` at `s = 1` and the rank of
`E(ℚ)` both equal `s₂(E)`, and `Sha(E/ℚ)` is finite. -/
theorem analyticOrderAt_eq_finrank_of_twoTorsion (E : WeierstrassCurve ℚ) [E.IsElliptic]
    (hE : ∃ P : E.toAffine.Point, P ≠ 0 ∧ 2 • P = 0) {s : ℕ} (hs : s ≤ 1)
    (h : HasTwoInfinitySelmerCorank E s) {F : ℂ → ℂ} {U : Set ℂ}
    (hF : LSeries.IsContinuationOn ((↑) ∘ E.LFunction) F U) (h₁ : 1 ∈ U) :
    analyticOrderAt F 1 = s ∧ Module.finrank ℤ E.toAffine.Point = s ∧ Finite E.sha := by
  sorry

end TauCetiRoadmap.RationalTwoTorsionTwoConverse

end
