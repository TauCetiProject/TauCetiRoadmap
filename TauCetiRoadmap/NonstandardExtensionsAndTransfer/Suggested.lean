module

public import Mathlib.Algebra.Order.Ring.StandardPart
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Filter.FilterProduct

/-!
# Nonstandard extensions and transfer: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib, each with `sorry`, together with the few definitions they
need. The nonstandard extension of a type `A` along an ultrafilter `U` on `I` is Mathlib's germ
type `(U : Filter I).Germ A`; an internal subset of it is the set of germs that lie in a germ of
subsets of `A` (`internalSet`), a hyperfinite set comes from a germ of finite sets
(`hyperfiniteSet`), an internal map is given by a germ of maps (`internalApply`), and a hyperfinite
sum is the germ of the finite sums (`hsum`). Countable incompleteness of `U` is
`¬ CountableInterFilter (U : Filter I)`, and the standard part is Mathlib's
`ArchimedeanClass.stdPart`.

Stated here: products of ultrafilters along a well-order (§1.1(e)), properness (§1.2(d)),
overspill (§3.4(a)), countable saturation (§4.7(a)), saturation along good ultrafilters
(§4.8(a)), and the laws of standard parts and residues of hyperfinite weighted sums
(§5.11(a)–(c), (f)).

Not statable at the pins: Łoś's theorem for many-sorted structures (§1.1(a)–(b)), transfer for
the full structure of a standard universe (§1.2(a)), the internal definition principle
(§2.3(b)) and the results on nonstandard extensions in general (§1.14, §5.15). Each quantifies
over the first-order formulas of a many-sorted language, and the pinned Mathlib has only
one-sorted first-order logic (`FirstOrder.Language`); its one-sorted Łoś theorem is
`FirstOrder.Language.Ultraproduct.boundedFormula_realize_cast`. The one-sorted presentation of a
many-sorted structure that the README uses is a construction of Layer 1, not a short definition.
-/

@[expose] public section

namespace TauCetiRoadmap.NonstandardExtensionsAndTransfer

open Filter

/-! ## Layer 1: Ultrapowers and transfer -/

/-- **Products of ultrafilters along a well-order** (README §1.1(e)). For a well-ordered `C` and
ultrafilters `W c` on sets `X c`, some ultrafilter `V` on the product has the following property:
for every `c` and every property `p a x` of `a ∈ X c` and `x` in the product that, for each `a`,
depends only on the coordinates `x c'` with `c' < c`, the property `p (x c) x` holds for `V`-most
`x` exactly when, for `W c`-most `a`, `p a x` holds for `V`-most `x`. -/
theorem exists_ultrafilter_wellOrderedProduct {C : Type*} [LinearOrder C] [WellFoundedLT C]
    {X : C → Type*} (W : ∀ c, Ultrafilter (X c)) :
    ∃ V : Ultrafilter (∀ c, X c), ∀ (c : C) (p : X c → (∀ c, X c) → Prop),
      (∀ a x y, (∀ c' < c, x c' = y c') → (p a x ↔ p a y)) →
      ((∀ᶠ x in (V : Filter (∀ c, X c)), p (x c) x) ↔
        ∀ᶠ a in (W c : Filter (X c)), ∀ᶠ x in (V : Filter (∀ c, X c)), p a x) := by
  sorry

/-- **Properness** (README §1.2(d), first sentence). The standard embedding of `ℕ` into its
ultrapower along `U` is onto exactly when `U` is countably complete. -/
theorem const_surjective_nat_iff {I : Type*} (U : Ultrafilter I) :
    Function.Surjective (Germ.const : ℕ → (U : Filter I).Germ ℕ) ↔
      CountableInterFilter (U : Filter I) := by
  sorry

/-! ## Layer 2: Internal objects -/

/-- The internal set `ext σ` of a germ `σ` of subsets of `A` (README §1.2, §2.3): the germs `[x]`
with `x i ∈ σ i` for `U`-most `i`. -/
def internalSet {I : Type*} (U : Ultrafilter I) {A : Type*} (σ : (U : Filter I).Germ (Set A)) :
    Set ((U : Filter I).Germ A) :=
  {x | Germ.LiftRel (· ∈ ·) x σ}

/-- A subset of the ultrapower `*A` is internal if it is `internalSet U σ` for a germ `σ` of
subsets of `A` (README §2.3). -/
def IsInternal {I : Type*} (U : Ultrafilter I) {A : Type*} (X : Set ((U : Filter I).Germ A)) :
    Prop :=
  ∃ σ : (U : Filter I).Germ (Set A), X = internalSet U σ

/-- The hyperfinite set `[S]` of a germ `S` of finite subsets of `A` (README §3.5). -/
def hyperfiniteSet {I : Type*} (U : Ultrafilter I) {A : Type*}
    (S : (U : Filter I).Germ (Finset A)) : Set ((U : Filter I).Germ A) :=
  internalSet U (S.map fun s : Finset A => (s : Set A))

/-- The value `F([x]) = [i ↦ F_i (x i)]` of the internal map given by a germ `F` of maps
(README §2.3(a)). -/
def internalApply {I : Type*} (U : Ultrafilter I) {A B : Type*} (F : (U : Filter I).Germ (A → B))
    (x : (U : Filter I).Germ A) : (U : Filter I).Germ B :=
  Germ.map₂ (fun f a => f a) F x

/-! ## Layer 3: Overspill, hyperfinite sets and hyperfinite sums -/

/-- **Overspill** (README §3.4(a)). If `U` is countably incomplete and an internal set `B ⊆ *ℕ`
contains every natural number, then it contains `{0, …, N}` for some infinite `N`. -/
theorem overspill {I : Type*} (U : Ultrafilter I) (hU : ¬ CountableInterFilter (U : Filter I))
    {B : Set ((U : Filter I).Germ ℕ)} (hB : IsInternal U B)
    (hnat : ∀ n : ℕ, (Germ.const n : (U : Filter I).Germ ℕ) ∈ B) :
    ∃ N : (U : Filter I).Germ ℕ, (∀ n : ℕ, (Germ.const n : (U : Filter I).Germ ℕ) < N) ∧
      ∀ M : (U : Filter I).Germ ℕ, M ≤ N → M ∈ B := by
  sorry

/-- The hyperfinite sum `Σ_(x ∈ [S]) F(x) = [i ↦ Σ_(a ∈ S i) F_i a]` of the internal map given by
a germ `F` of maps over the hyperfinite set of a germ `S` of finite sets (README §3.6). -/
def hsum {I : Type*} (U : Ultrafilter I) {A R : Type*} [AddCommMonoid R]
    (S : (U : Filter I).Germ (Finset A)) (F : (U : Filter I).Germ (A → R)) :
    (U : Filter I).Germ R :=
  Germ.map₂ (fun s f => ∑ a ∈ s, f a) S F

/-! ## Layer 4: Saturation -/

/-- **Countable saturation** (README §4.7(a)). Along a countably incomplete ultrafilter, internal
subsets `X 0, X 1, …` of one `*A` all of whose finite initial intersections are nonempty have a
common element. -/
theorem countable_saturation {I : Type*} (U : Ultrafilter I)
    (hU : ¬ CountableInterFilter (U : Filter I)) {A : Type*}
    (X : ℕ → Set ((U : Filter I).Germ A)) (hX : ∀ n, IsInternal U (X n))
    (hfip : ∀ n, (⋂ k ≤ n, X k).Nonempty) : (⋂ n, X n).Nonempty := by
  sorry

/-- An ultrafilter `U` is `κ⁺`-good, for `κ` the cardinality of `K` (README §4.8), if for every
map `f` from the finite subsets of `K` to `U` with `f t ⊆ f s` whenever `s ⊆ t` there are members
`G α` of `U` (`α ∈ K`) with `G α₁ ∩ … ∩ G αₖ ⊆ f {α₁, …, αₖ}` for every nonempty finite set of
indices. -/
def IsGood {I : Type*} (U : Ultrafilter I) (K : Type*) : Prop :=
  ∀ f : Finset K → Set I, (∀ s, f s ∈ U) → Antitone f →
    ∃ G : K → Set I, (∀ α, G α ∈ U) ∧ ∀ s : Finset K, s.Nonempty → (⋂ α ∈ s, G α) ⊆ f s

/-- **Saturation along good ultrafilters** (README §4.8(a)). If `U` is countably incomplete and
`κ⁺`-good for an infinite `κ = #K`, every family of internal subsets of one `*A` indexed by `K`
with the finite intersection property has a common element. The hypothesis `[Infinite K]` is the
README's standing assumption that `κ` is infinite; for finite `K` the conclusion is `hfip` at
`Finset.univ`. -/
theorem nonempty_iInter_of_isGood {I : Type*} (U : Ultrafilter I)
    (hU : ¬ CountableInterFilter (U : Filter I)) {K : Type*} [Infinite K] (hgood : IsGood U K)
    {A : Type*} (X : K → Set ((U : Filter I).Germ A)) (hX : ∀ α, IsInternal U (X α))
    (hfip : ∀ s : Finset K, (⋂ α ∈ s, X α).Nonempty) : (⋂ α, X α).Nonempty := by
  sorry

/-! ## Layer 5: Standard parts -/

/-- **Standard parts of hyperfinite weighted sums: linearity** (README §5.11(a)). Let `X = [S]`
be a nonempty hyperfinite set, `w ≥ 0` an internal weight on `X` of finite mass `m(w) = Σ_X w`,
and `F`, `G` internal maps bounded on `X` by a real `C`. Then `|Σ_X wF| ≤ C·m(w)`, and the standard
part of `Σ_X w(aF + bG)` is `st a · st Σ_X wF + st b · st Σ_X wG` for finite `a`, `b`. The
nonemptiness `hX` is the README's setting of §5.11, where the average needs it; for `X` empty every
sum is `0` and the conclusions hold as well. The same holds for `stdPart_hsum_mono` and
`stdPart_hsum_sq_le`. -/
theorem stdPart_hsum_linear {I : Type*} (U : Ultrafilter I) {E : Type*}
    (S : (U : Filter I).Germ (Finset E)) (hX : (hyperfiniteSet U S).Nonempty)
    (w F G : (U : Filter I).Germ (E → ℝ))
    (hw : ∀ x ∈ hyperfiniteSet U S, 0 ≤ internalApply U w x)
    (hm : 0 ≤ ArchimedeanClass.mk (hsum U S w)) (C : ℝ)
    (hF : ∀ x ∈ hyperfiniteSet U S, |internalApply U F x| ≤ (C : (U : Filter I).Germ ℝ))
    (hG : ∀ x ∈ hyperfiniteSet U S, |internalApply U G x| ≤ (C : (U : Filter I).Germ ℝ))
    (a b : (U : Filter I).Germ ℝ) (ha : 0 ≤ ArchimedeanClass.mk a)
    (hb : 0 ≤ ArchimedeanClass.mk b) :
    |hsum U S (w * F)| ≤ (C : (U : Filter I).Germ ℝ) * hsum U S w ∧
      ArchimedeanClass.stdPart (hsum U S (w * (a • F + b • G))) =
        ArchimedeanClass.stdPart a * ArchimedeanClass.stdPart (hsum U S (w * F)) +
          ArchimedeanClass.stdPart b * ArchimedeanClass.stdPart (hsum U S (w * G)) := by
  sorry

/-- **Standard parts of hyperfinite weighted sums: monotonicity** (README §5.11(b)). In the
setting of `stdPart_hsum_linear`, if `st F(x) ≤ st G(x)` for every `x ∈ X`, then
`st Σ_X wF ≤ st Σ_X wG`; so `st Σ_X wF` depends only on `x ↦ st F(x)`. -/
theorem stdPart_hsum_mono {I : Type*} (U : Ultrafilter I) {E : Type*}
    (S : (U : Filter I).Germ (Finset E)) (hX : (hyperfiniteSet U S).Nonempty)
    (w F G : (U : Filter I).Germ (E → ℝ))
    (hw : ∀ x ∈ hyperfiniteSet U S, 0 ≤ internalApply U w x)
    (hm : 0 ≤ ArchimedeanClass.mk (hsum U S w)) (C : ℝ)
    (hF : ∀ x ∈ hyperfiniteSet U S, |internalApply U F x| ≤ (C : (U : Filter I).Germ ℝ))
    (hG : ∀ x ∈ hyperfiniteSet U S, |internalApply U G x| ≤ (C : (U : Filter I).Germ ℝ))
    (hFG : ∀ x ∈ hyperfiniteSet U S, ArchimedeanClass.stdPart (internalApply U F x) ≤
      ArchimedeanClass.stdPart (internalApply U G x)) :
    ArchimedeanClass.stdPart (hsum U S (w * F)) ≤
      ArchimedeanClass.stdPart (hsum U S (w * G)) := by
  sorry

/-- **Standard parts of hyperfinite weighted sums: the Cauchy–Schwarz inequality**
(README §5.11(c)). In the setting of `stdPart_hsum_linear`,
`(st Σ_X wFG)² ≤ st Σ_X wF² · st Σ_X wG²`. -/
theorem stdPart_hsum_sq_le {I : Type*} (U : Ultrafilter I) {E : Type*}
    (S : (U : Filter I).Germ (Finset E)) (hX : (hyperfiniteSet U S).Nonempty)
    (w F G : (U : Filter I).Germ (E → ℝ))
    (hw : ∀ x ∈ hyperfiniteSet U S, 0 ≤ internalApply U w x)
    (hm : 0 ≤ ArchimedeanClass.mk (hsum U S w)) (C : ℝ)
    (hF : ∀ x ∈ hyperfiniteSet U S, |internalApply U F x| ≤ (C : (U : Filter I).Germ ℝ))
    (hG : ∀ x ∈ hyperfiniteSet U S, |internalApply U G x| ≤ (C : (U : Filter I).Germ ℝ)) :
    ArchimedeanClass.stdPart (hsum U S (w * (F * G))) ^ 2 ≤
      ArchimedeanClass.stdPart (hsum U S (w * F ^ 2)) *
        ArchimedeanClass.stdPart (hsum U S (w * G ^ 2)) := by
  sorry

/-- **Residues of hyperfinite weighted sums at a convex subring, up to null sets**
(README §5.11(f)(1)). Let `A` be a convex subring of `*ℝ` (a valuation subring, §0.13(a)), with
maximal ideal `m_A = A.nonunits`; let `X = [S]` be a nonempty hyperfinite set, `w ≥ 0` an internal
weight on `X` with `m(w) ∈ A`, and `F`, `G` internal maps with values in `A` on `X`. For
`x, y ∈ A`, `π_A x ≤ π_A y` exactly when `x ≤ y` or `x - y ∈ m_A` (§0.13(c)). If
`π_A F(x) ≤ π_A G(x)` for every `x ∈ X` outside an internal set `N ⊆ X` with `Σ_X w·1_N ∈ m_A`, then
`π_A Σ_X wF ≤ π_A Σ_X wG`. As in `stdPart_hsum_linear`, the nonemptiness `hX` is the README's
setting; for `X` empty every sum is `0` and the conclusion holds as well, and likewise for
`exists_null_of_hsum_mem_nonunits`. -/
theorem residue_hsum_le_of_null {I : Type*} (U : Ultrafilter I)
    (A : ValuationSubring ((U : Filter I).Germ ℝ))
    (hA : Set.OrdConnected (A : Set ((U : Filter I).Germ ℝ))) {E : Type*}
    (S : (U : Filter I).Germ (Finset E)) (hX : (hyperfiniteSet U S).Nonempty)
    (w F G : (U : Filter I).Germ (E → ℝ))
    (hw : ∀ x ∈ hyperfiniteSet U S, 0 ≤ internalApply U w x) (hm : hsum U S w ∈ A)
    (hF : ∀ x ∈ hyperfiniteSet U S, internalApply U F x ∈ A)
    (hG : ∀ x ∈ hyperfiniteSet U S, internalApply U G x ∈ A)
    (ν : (U : Filter I).Germ (Set E)) (hν : internalSet U ν ⊆ hyperfiniteSet U S)
    (hnull : hsum U S (w * ν.map fun N : Set E => N.indicator 1) ∈ A.nonunits)
    (hFG : ∀ x ∈ hyperfiniteSet U S \ internalSet U ν,
      internalApply U F x ≤ internalApply U G x ∨
        internalApply U F x - internalApply U G x ∈ A.nonunits) :
    hsum U S (w * F) ≤ hsum U S (w * G) ∨ hsum U S (w * F) - hsum U S (w * G) ∈ A.nonunits := by
  sorry

/-- **Weighted sums in the maximal ideal** (README §5.11(f)(2)). In the setting of
`residue_hsum_le_of_null`, if `F ≥ 0` on `X` and `Σ_X wF ∈ m_A`, then `F(x) ∈ m_A` for every
`x ∈ X` outside an internal set `N ⊆ X` with `Σ_X w·1_N ∈ m_A`. -/
theorem exists_null_of_hsum_mem_nonunits {I : Type*} (U : Ultrafilter I)
    (A : ValuationSubring ((U : Filter I).Germ ℝ))
    (hA : Set.OrdConnected (A : Set ((U : Filter I).Germ ℝ))) {E : Type*}
    (S : (U : Filter I).Germ (Finset E)) (hX : (hyperfiniteSet U S).Nonempty)
    (w F : (U : Filter I).Germ (E → ℝ))
    (hw : ∀ x ∈ hyperfiniteSet U S, 0 ≤ internalApply U w x) (hm : hsum U S w ∈ A)
    (hF : ∀ x ∈ hyperfiniteSet U S, internalApply U F x ∈ A)
    (hF₀ : ∀ x ∈ hyperfiniteSet U S, 0 ≤ internalApply U F x)
    (hI : hsum U S (w * F) ∈ A.nonunits) :
    ∃ ν : (U : Filter I).Germ (Set E), internalSet U ν ⊆ hyperfiniteSet U S ∧
      hsum U S (w * ν.map fun N : Set E => N.indicator 1) ∈ A.nonunits ∧
        ∀ x ∈ hyperfiniteSet U S \ internalSet U ν, internalApply U F x ∈ A.nonunits := by
  sorry

end TauCetiRoadmap.NonstandardExtensionsAndTransfer
