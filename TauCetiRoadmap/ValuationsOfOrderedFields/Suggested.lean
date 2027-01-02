module

public import Mathlib.Algebra.Order.Ring.Archimedean
public import Mathlib.FieldTheory.IsRealClosed.Basic
public import Mathlib.Order.Filter.FilterProduct
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.Valuation.ValuationSubring
public import TauCeti.Algebra.Order.Group.ConvexSubgroup.Basic

/-!
# Valuations of ordered fields: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the two simple
definitions they need: property (S) of an ordered field (`HasPropertyS`) and the growth preorder
(`GrowthLE`).

An ordered field is a `Field` with `LinearOrder` and `IsStrictOrderedRing`. A convex subring is a
subring whose carrier is `Set.OrdConnected`; a convex valuation ring is a `ValuationSubring` with
that property, whose maximal ideal, as a subset of the field, is `ValuationSubring.nonunits`. The
natural valuation is Mathlib's `ArchimedeanClass.addValuation`; in the multiplicative form of its
`toValuation`, the natural value group is the group of units of
`Multiplicative (ArchimedeanClass K)ᵒᵈ`, and its convex subgroups are Tau Ceti's
`TauCeti.ConvexSubgroup`. Ultrapowers are Mathlib's germs along an ultrafilter, and countable
incompleteness of `U` is the existence of a map to `ℕ` tending to infinity along `U`.

Stated here:

* convex subrings correspond to the convex subgroups of the natural value group, as its
  coarsenings (README 2.2(b), with the formula of `O_Δ` of 2.2(a));
* henselian valuation rings of ordered fields are convex (README 3.2(d)), and for an ordered real
  closed field the four conditions convex, henselian, formally real residue field and real closed
  residue field on a valuation ring are equivalent (README 3.2(a));
* maximal subfields of a convex valuation ring of an ordered real closed field are fields of
  representatives (README 3.3(b));
* ultrapowers of real closed fields are real closed (README 3.4);
* ultrapowers along countably incomplete ultrafilters have property (S) (README 4.2(b)), and
  growth classes are dense under property (S) (README 4.2(c)).

The order part of README 3.3(b) is stated through the retraction onto the maximal subfield,
because Mathlib's residue field of a valuation subring carries no order; the unique order of
README 2.1(d) is a README target.
-/

@[expose] public section

namespace TauCetiRoadmap.ValuationsOfOrderedFields

open Filter Polynomial

/-! ## Layer 2: convex valuation rings -/

/-- **Convex rings are the coarsenings of the natural valuation** (README 2.2(b), with the formula
of `O_Δ` of 2.2(a)). For an ordered field `K`, the convex subgroups `Δ` of the natural value group
(the units of the value monoid of `(ArchimedeanClass.addValuation K).toValuation`, whose order
reverses that of the archimedean classes) are order isomorphic, under inclusion, to the convex
subrings of `K`, under inclusion, by the map sending `Δ` to the ring `O_Δ`
of the `x` whose value is at most some `δ ∈ Δ` in this multiplicative form, that is `v(x) ≥ δ`
for the additive natural valuation. The case of
the valuation ring of the finite elements of the overring correspondence (ADH, Lemmas 3.1.4 and
3.1.5; §3.4). -/
theorem exists_orderIso_convexSubgroup_convexSubring (K : Type*) [Field K] [LinearOrder K]
    [IsStrictOrderedRing K] :
    ∃ e : TauCeti.ConvexSubgroup (Multiplicative (ArchimedeanClass K)ᵒᵈ)ˣ ≃o
        {A : Subring K // (A : Set K).OrdConnected},
      ∀ (Δ : TauCeti.ConvexSubgroup (Multiplicative (ArchimedeanClass K)ᵒᵈ)ˣ) (x : K),
        x ∈ (e Δ : Subring K) ↔
          ∃ δ ∈ Δ, (ArchimedeanClass.addValuation K).toValuation x ≤
            (δ : Multiplicative (ArchimedeanClass K)ᵒᵈ) := by
  sorry

/-! ## Layer 3: real closed fields -/

/-- **Henselian valuation rings of an ordered field are convex** (README 3.2(d), the implication
(ii) ⇒ (i)). For every ordered field `K` and every valuation subring `O` of `K` that is a
henselian local ring, `O` is convex: for `a` in the maximal ideal, `X² + X + a` has roots near `0`
and `−1`, whose difference squares to `1 − 4a > 0` (ADH, Lemma 3.5.14). -/
theorem ordConnected_of_henselianLocalRing (K : Type*) [Field K] [LinearOrder K]
    [IsStrictOrderedRing K] (O : ValuationSubring K) [HenselianLocalRing O] :
    (O : Set K).OrdConnected := by
  sorry

/-- **Convex, henselian and real residue field** (README 3.2(a)). For a valuation subring `O` of
an ordered real closed field `K`, the following are equivalent: `O` is convex; `O` is henselian;
the residue field of `O` is formally real (Mathlib `IsSemireal`); the residue field of `O` is real
closed (ADH, Theorem 3.5.16). -/
theorem tfae_ordConnected_henselian_isSemireal_isRealClosed (K : Type*) [Field K] [LinearOrder K]
    [IsStrictOrderedRing K] [IsRealClosed K] (O : ValuationSubring K) :
    List.TFAE [(O : Set K).OrdConnected, HenselianLocalRing O,
      IsSemireal (IsLocalRing.ResidueField O), IsRealClosed (IsLocalRing.ResidueField O)] := by
  sorry

/-- **Fields of representatives** (README 3.3(b)). Let `K` be an ordered real closed field, `A` a
convex valuation subring of `K`, with maximal ideal `m = A.nonunits`, and `C` a subfield of `K`
maximal among the subfields contained in `A`. Then the residue map restricted to `C` is a bijection
onto the residue field of `A`; every `x ∈ A` has exactly one `c ∈ C` with `x − c ∈ m`; the
retraction `x ↦ c` is monotone (if `x ≤ y`, `x − c ∈ m` and `y − c' ∈ m` with `c, c' ∈ C`, then
`c ≤ c'`); `A` is the convex hull of `C`, every `x ∈ A` lying strictly between `c − 1` and `c + 1`
for some `c ∈ C`; `C` is real closed; and `C` is algebraically closed in `K` (ADH, Proposition
3.3.8 with Lemma 3.3.9, and Corollary 3.5.17). -/
theorem maximal_subfield_isFieldOfRepresentatives (K : Type*) [Field K] [LinearOrder K]
    [IsStrictOrderedRing K] [IsRealClosed K] (A : ValuationSubring K)
    (hA : (A : Set K).OrdConnected) (C : Subfield K)
    (hC : Maximal (fun F : Subfield K => (F : Set K) ⊆ A) C) :
    Function.Bijective (fun c : C => IsLocalRing.residue A ⟨c, hC.1 c.2⟩) ∧
    (∀ x ∈ A, ∃! c ∈ C, x - c ∈ A.nonunits) ∧
    (∀ x y c c' : K, c ∈ C → c' ∈ C → x - c ∈ A.nonunits → y - c' ∈ A.nonunits → x ≤ y →
      c ≤ c') ∧
    (∀ x ∈ A, ∃ c ∈ C, c - 1 < x ∧ x < c + 1) ∧
    IsRealClosed C ∧
    (∀ y : K, IsAlgebraic C y → y ∈ C) := by
  sorry

/-- **Ultrapowers of real closed fields are real closed** (README 3.4). For every ultrafilter `U`
on a type `I` and every real closed field `K₀`, the ultrapower `K₀^U` is real closed; no
countable incompleteness and no order on `K₀` is assumed. For `K₀ = ℝ` and the hyperfilter this
says that Mathlib's `Hyperreal` is real closed (ADH, Theorem B.7.7 with Theorem 3.5.4). -/
theorem isRealClosed_germ {I : Type*} (U : Ultrafilter I) (K₀ : Type*) [Field K₀]
    [IsRealClosed K₀] : IsRealClosed ((U : Filter I).Germ K₀) := by
  sorry

/-! ## Layer 4: growth classes and countable saturation -/

/-- **Property (S)** (README 4.2): every sequence of polynomials over `K` whose strict positivity
conditions are satisfiable finitely many at a time is satisfiable all at once. -/
def HasPropertyS (K : Type*) [Field K] [LinearOrder K] : Prop :=
  ∀ p : ℕ → K[X], (∀ N : ℕ, ∃ x : K, ∀ n ≤ N, 0 < (p n).eval x) →
    ∃ x : K, ∀ n, 0 < (p n).eval x

/-- **Ultrapowers along countably incomplete ultrafilters have property (S)** (README 4.2(b)).
For an ordered field `K₀` and an ultrafilter `U` on `I` along which some map `I → ℕ` tends to
infinity, the ultrapower `K₀^U` has property (S). -/
theorem hasPropertyS_germ {I : Type*} (U : Ultrafilter I)
    (hU : ∃ n : I → ℕ, Tendsto n (U : Filter I) atTop) (K₀ : Type*) [Field K₀] [LinearOrder K₀]
    [IsStrictOrderedRing K₀] : HasPropertyS ((U : Filter I).Germ K₀) := by
  sorry

/-- **The growth preorder** (README 4.1): `g ⪯ h` when `max 2 |g| ≤ (max 2 |h|) ^ n` for some
`n ∈ ℕ`. Its classes are the growth classes of `K`. -/
def GrowthLE {K : Type*} [Field K] [LinearOrder K] (g h : K) : Prop :=
  ∃ n : ℕ, max 2 |g| ≤ max 2 |h| ^ n

/-- **Density of growth classes** (README 4.2(c)). In an ordered field with property (S), between
two growth classes `[g] < [h]` lies a third: some `t` has `[g] < [t] < [h]`. The growth preorder
is total (with `n = 1`), so `[g] < [h]` is `¬ GrowthLE h g`. -/
theorem exists_growthLT_between {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (hK : HasPropertyS K) {g h : K} (hhg : ¬ GrowthLE h g) :
    ∃ t : K, ¬ GrowthLE t g ∧ ¬ GrowthLE h t := by
  sorry

end TauCetiRoadmap.ValuationsOfOrderedFields
