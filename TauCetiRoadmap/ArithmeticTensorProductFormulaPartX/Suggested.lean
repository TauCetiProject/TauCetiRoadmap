module

public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.Normed.Lp.Finsupp
public import Mathlib.Probability.Distributions.Gaussian.Multivariate

/-!
# Arithmetic tensor product formula, part X: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the few definitions
they need.

Conventions of this file. Sites form a type `ι` of the lowest universe, and data on a type `X` is
a family `ι → Setoid X`: what each site sees. Layouts, their products, transport and powers, pure
kernels, block families, candidate prices and prices at a width function restate
ArithmeticTensorProductFormulaPartII §§3.1 and 3.2 (`IsLayout`, `prodData`, `IsSupportedIn`,
`IsPureKernel`, `IsBlockFamily`, `mapData`, `powData`, `PriceFn`, `softMax`, `logCharge`,
`IsPrice`); heights, pure kernels of height `k`, mixtures, closeness, approximation, modular
comparison and respecting prices restate PressureLawsAndTaggedPacketsPartII §1.13 (`HasHeight`,
`IsPureOfHeight`, `IsMixture`, `IsCloseToMultiple`, `IsApproximatedBy`, `ModularLE`,
`RespectsComparison`); a roadmap file cannot import another roadmap's. Every price here is a
price over `ℚ` for the trivial absolute value `AbsoluteValue.trivial`. Metric products are
Mathlib's `ℓ²` products `WithLp 2`.

The tripod (README 3.1) is realised as the union of the three coordinate half-axes of `ℓ¹` on
`Fin 3` (`TripodSpace`): the point at radius `r` on ray `δ` is `r · e_δ`, and the `ℓ¹` distance of
two such points is `|r − r′|` on one ray and `r + r′` across, the tree distance of the README.
Groves on a set `I` of axes (README 3.2) form Mathlib's `ℓ²` space `WithLp 2 (I →₀ TripodSpace)`
of finitely supported families (`GroveSpace`), and the sites of the star scene the `ℓ²` product
`ℝ × GroveSpace I` (`StarSceneSite`), whose distance is the README's `D`.

Stated here:

* transitivity of modular comparison (README 1.3(ii), `ModularLE.trans`);
* the duality against prices that respect it (README 1.6(ii),
  `modularLE_iff_forall_respectsComparison`);
* Euclidean modular prices in every dimension (README 2.8,
  `hasModularPrice_of_finiteDimensional`);
* the Gaussian inequality for cubes with an apex (README 3.6,
  `pow_card_add_one_le_sum_of_apexGain_le`);
* the step: richness passes from `P` to `P × T` (README 3.11, `IsRichSpace.withLp_prod_tripod`);
* products of lines and tripods are rich, and their finite subsets carry respecting prices with
  the product distances (README 4.1, `isRichSpace_of_isometry` and
  `exists_isPrice_respectsComparison_of_isometry`);
* the star scene over every set of axes has modular prices (README 4.2(a′),
  `exists_isPrice_respectsComparison_starSceneSite`); README 4.2(a) is its case `I = ℕ`.

Not statable at the pins: that ln 2 times a dual-test price preserves modular comparison (README
2.6). A dual-test price (ArithmeticTensorPricesPartII §8.4) is a function on placed tensors up to
relabelling subject to a transaction law that quantifies over asymptotic spans defined by dual
tests; neither Mathlib, Tau Ceti nor that roadmap's own Lean file defines these. The other targets
of the README (among them the calculus of 1.3–1.4, the geometry and limits of 2.2–2.3, capacity
and clones in 3.5–3.9 and rigidity in 3.10) are not restated here.
-/

@[expose] public section

noncomputable section

namespace TauCetiRoadmap.ArithmeticTensorProductFormulaPartX

open MeasureTheory ProbabilityTheory Filter Real
open scoped Classical RealInnerProductSpace NNReal ENNReal

/-! ## Conventions: layouts and prices, restated from ArithmeticTensorProductFormulaPartII -/

section Conventions

/-- ArithmeticTensorProductFormulaPartII §3.1 (restated): a family `L` of equivalence relations
on `X`, indexed by the sites, is a layout when it separates points and, for nonempty `X`, glues:
every choice of one element at each site is matched sitewise by one element. -/
def IsLayout {ι X : Type} (L : ι → Setoid X) : Prop :=
  (∀ x y, (∀ a, L a x y) → x = y) ∧ (Nonempty X → ∀ f : ι → X, ∃ x, ∀ a, L a x (f a))

/-- ArithmeticTensorProductFormulaPartII §3.1 (restated): the product of two families of data, on
`X × Y`: a site sees a pair when it sees both coordinates. -/
def prodData {ι X Y : Type} (L : ι → Setoid X) (M : ι → Setoid Y) : ι → Setoid (X × Y) :=
  fun a => Setoid.comap Prod.fst (L a) ⊓ Setoid.comap Prod.snd (M a)

/-- ArithmeticTensorProductFormulaPartII §3.1 (restated): the data `L` is supported in the finite
set `s` of sites: every site outside `s` sees nothing. -/
def IsSupportedIn {ι X : Type} (L : ι → Setoid X) (s : Finset ι) : Prop :=
  ∀ a ∉ s, L a = ⊤

/-- ArithmeticTensorProductFormulaPartII §3.1 (restated): a pure kernel from the data `L` on `X`
to the data `M` on `Y`, a scalar times a finite product of factors, the factor at a site depending
only on what that site sees in `L × M`. -/
def IsPureKernel {ι X Y K : Type} [CommMonoid K] (L : ι → Setoid X) (M : ι → Setoid Y)
    (f : X × Y → K) : Prop :=
  ∃ (s₀ : Finset ι) (c : K) (g : ι → X × Y → K),
    (∀ a p q, prodData L M a p q → g a p = g a q) ∧ ∀ p, f p = c * ∏ a ∈ s₀, g a p

/-- ArithmeticTensorProductFormulaPartII §3.1 (restated): tensors `T i` on the data `L` form a
block family on the finite set `s` of sites when, at every site of `s`, no two different members
are nonzero at elements with the same data there. -/
def IsBlockFamily {ι X I K : Type} [Zero K] (L : ι → Setoid X) (s : Finset ι)
    (T : I → X → K) : Prop :=
  ∀ a ∈ s, ∀ i j x y, L a x y → T i x ≠ 0 → T j y ≠ 0 → i = j

/-- ArithmeticTensorProductFormulaPartII §3.1 (restated): the transport `f_* L` of data along a
map `f` of sites: the site `b` sees what every site over `b` sees (nothing when no site lies over
`b`). -/
def mapData {I J X : Type} (f : I → J) (L : I → Setoid X) : J → Setoid X :=
  fun b => ⨅ (a : I) (_ : f a = b), L a

/-- ArithmeticTensorProductFormulaPartII §3.1 (restated): the `n`-th power `L^n` of the data, on
`Fin n → X`: a site sees a word when it sees each letter. -/
def powData {ι X : Type} (L : ι → Setoid X) (n : ℕ) : ι → Setoid (Fin n → X) :=
  fun a => ⨅ i : Fin n, Setoid.comap (fun x : Fin n → X => x i) (L a)

/-- ArithmeticTensorProductFormulaPartII §3.2 (restated): a candidate price on the sites `ι` over
`K`: a value in `ℝ ∪ {−∞}` for every type `X`, every family of data on `X` and every tensor
`T : X → K`. -/
abbrev PriceFn (K ι : Type) : Type 1 :=
  ∀ X : Type, (ι → Setoid X) → (X → K) → WithBot ℝ

/-- ArithmeticTensorProductFormulaPartII, Conventions (restated): the soft maximum in nats,
`soft_w(c) = w · ln Σ_i e^(c_i / w)` in `ℝ ∪ {−∞}` for `w > 0`, an entry `−∞` contributing nothing
and the value `−∞` when every entry is `−∞`; for `w ≤ 0` the maximum. -/
def softMax {I : Type} [Fintype I] (w : ℝ) (c : I → WithBot ℝ) : WithBot ℝ :=
  if 0 < w then
    if ∑ i, ((c i).map fun x => Real.exp (x / w)).unbotD 0 = 0 then ⊥
    else ((w * Real.log (∑ i, ((c i).map fun x => Real.exp (x / w)).unbotD 0) : ℝ) :
      WithBot ℝ)
  else Finset.univ.sup c

/-- ArithmeticTensorProductFormulaPartII §3.3 (restated): the charge `k · ln r` of a real
`r > 0`, read as `−∞` at `r = 0`. -/
def logCharge (k r : ℝ) : WithBot ℝ :=
  if r = 0 then ⊥ else ((k * Real.log r : ℝ) : WithBot ℝ)

/-- ArithmeticTensorProductFormulaPartII §3.2(b) (restated): `P` is a price on the sites `ι` at
the width function `W` for the nonarchimedean absolute value `v`: `W ≥ 0` on nonempty sets and
`W({a}) = 0`, and on layouts of finite types `P` is `−∞` exactly at the zero tensor (law (1)),
additive under products (law (2)), moves by `ln v(c)` under scaling by `c` (law (3)), does not
rise under a pure kernel with entries of absolute value at most `1` (law (4)), and satisfies the
exact direct-sum law at width `W(s)` for block families on every nonempty finite `s` containing
the support (law (5)). Its pair distance is `d(a, b) = W({a, b})`. -/
structure IsPrice {ι K : Type} [Field K] (v : AbsoluteValue K ℝ) (W : Finset ι → ℝ)
    (P : PriceFn K ι) : Prop where
  /-- The absolute value is nonarchimedean. -/
  nonarchimedean : IsNonarchimedean v
  /-- The width function is nonnegative on nonempty sets. -/
  width_nonneg : ∀ s : Finset ι, s.Nonempty → 0 ≤ W s
  /-- The width function vanishes on single sites. -/
  width_singleton : ∀ a : ι, W {a} = 0
  /-- Law (1): the value `−∞` is taken exactly at the zero tensor. -/
  eq_bot_iff : ∀ (X : Type) [Fintype X] (L : ι → Setoid X), IsLayout L →
    ∀ T : X → K, P X L T = ⊥ ↔ T = 0
  /-- Law (2): additivity under tensor products. -/
  map_tmul : ∀ (X Y : Type) [Fintype X] [Fintype Y] (L : ι → Setoid X) (M : ι → Setoid Y),
    IsLayout L → IsLayout M → ∀ (T : X → K) (U : Y → K),
      P (X × Y) (prodData L M) (fun p => T p.1 * U p.2) = P X L T + P Y M U
  /-- Law (3): scaling by `c` adds `ln v(c)`. -/
  map_smul : ∀ (X : Type) [Fintype X] (L : ι → Setoid X), IsLayout L → ∀ (c : K) (T : X → K),
    P X L (c • T) = logCharge 1 (v c) + P X L T
  /-- Law (4): a pure kernel with entries of absolute value at most `1` does not raise the
  value. -/
  map_kernel : ∀ (X Y : Type) [Fintype X] [Fintype Y] (L : ι → Setoid X) (M : ι → Setoid Y),
    IsLayout L → IsLayout M → ∀ f : X × Y → K, IsPureKernel L M f → (∀ p, v (f p) ≤ 1) →
      ∀ T : X → K, P Y M (fun y => ∑ x, T x * f (x, y)) ≤ P X L T
  /-- Law (5): the exact direct-sum law for block families. -/
  map_sum : ∀ (X I : Type) [Fintype X] [Fintype I] (L : ι → Setoid X), IsLayout L →
    ∀ s : Finset ι, s.Nonempty → IsSupportedIn L s → ∀ T : I → X → K, IsBlockFamily L s T →
      P X L (∑ i, T i) = softMax (W s) fun i => P X L (T i)

end Conventions

/-! ## Layer 1: modular comparison of placed rational tensors -/

section Comparison

/-- README 1.1, recalling PressureLawsAndTaggedPacketsPartII §1.13(a): a rational `x` has height
at most `k` when `|x| ≤ 2^k` and `2^k · x` is an integer. -/
def HasHeight (k : ℕ) (x : ℚ) : Prop :=
  |x| ≤ 2 ^ k ∧ ∃ z : ℤ, (2 : ℚ) ^ k * x = z

/-- README 1.1, recalling PressureLawsAndTaggedPacketsPartII §1.13(a): a kernel `f` from the data
`L` on `X` to the data `M` on `Y` is pure of height `k` when it is a finite product, over sites, of
factors seen at their sites by `L × M`, every value of every factor having height at most `k`.
There is no scalar. The `finprod` over all sites written there gives the same class of kernels. -/
def IsPureOfHeight {ι X Y : Type} (L : ι → Setoid X) (M : ι → Setoid Y) (k : ℕ)
    (f : X × Y → ℚ) : Prop :=
  ∃ (s₀ : Finset ι) (g : ι → X × Y → ℚ),
    (∀ a p q, prodData L M a p q → g a p = g a q) ∧ (∀ a p, HasHeight k (g a p)) ∧
      ∀ p, f p = ∏ a ∈ s₀, g a p

/-- README 1.1, recalling PressureLawsAndTaggedPacketsPartII §1.13(a): a mixture of height `k`
and rank `r` is a sum of at most `2^r` pure kernels of height `k`. -/
def IsMixture {ι X Y : Type} (L : ι → Setoid X) (M : ι → Setoid Y) (k r : ℕ)
    (f : X × Y → ℚ) : Prop :=
  ∃ (m : ℕ) (g : Fin m → X × Y → ℚ), m ≤ 2 ^ r ∧ (∀ i, IsPureOfHeight L M k (g i)) ∧
    f = ∑ i, g i

/-- README 1.1, recalling PressureLawsAndTaggedPacketsPartII §1.13(a): a rational `e` is
`b`-close to `2^b · ℤ` when `|e − 2^b · z| ≤ 2^(−b)` for some integer `z`. -/
def IsCloseToMultiple (b : ℕ) (e : ℚ) : Prop :=
  ∃ z : ℤ, |e - 2 ^ b * z| ≤ ((2 : ℚ) ^ b)⁻¹

/-- README 1.1, recalling PressureLawsAndTaggedPacketsPartII §1.13(a): `(L, t)` is
`(b, k, r)`-approximated by `(M, u)` when some mixture `f` of height `k` and rank `r` makes
`t(x) − Σ_y f(x, y) · u(y)` `b`-close to `2^b · ℤ` for every `x`. -/
def IsApproximatedBy {ι X Y : Type} [Fintype Y] (L : ι → Setoid X) (M : ι → Setoid Y)
    (b k r : ℕ) (t : X → ℚ) (u : Y → ℚ) : Prop :=
  ∃ f : X × Y → ℚ, IsMixture L M k r f ∧ ∀ x, IsCloseToMultiple b (t x - ∑ y, f (x, y) * u y)

/-- README, Conventions: the `n`-th tensor power `t^⊗n` of a tensor, on words of length `n`. -/
def tensorPow {X : Type} (t : X → ℚ) (n : ℕ) : (Fin n → X) → ℚ :=
  fun x => ∏ i, t (x i)

/-- README 1.2, recalling PressureLawsAndTaggedPacketsPartII §1.13(b), modular comparison:
`(L, t) ⪯ (M, u)` when for every integer `c ≥ 1` there is `k` such that, for all large `n`,
`(L^n, t^⊗n)` is `(cn, kn, ⌊n/c⌋)`-approximated by `(M^n, u^⊗n)`. -/
def ModularLE {ι X Y : Type} [Fintype Y] (L : ι → Setoid X) (t : X → ℚ) (M : ι → Setoid Y)
    (u : Y → ℚ) : Prop :=
  ∀ c : ℕ, 1 ≤ c → ∃ k : ℕ, ∀ᶠ n in atTop,
    IsApproximatedBy (powData L n) (powData M n) (c * n) (k * n) (n / c) (tensorPow t n)
      (tensorPow u n)

/-- README 1.3(ii): modular comparison is transitive, on a finite nonempty set of sites. -/
theorem ModularLE.trans {ι : Type} [Fintype ι] [Nonempty ι] {X Y Z : Type} [Fintype X]
    [Fintype Y] [Fintype Z] {L : ι → Setoid X} {M : ι → Setoid Y} {N : ι → Setoid Z}
    (hL : IsLayout L) (hM : IsLayout M) (hN : IsLayout N) {t : X → ℚ} {u : Y → ℚ} {v : Z → ℚ}
    (h₁ : ModularLE L t M u) (h₂ : ModularLE M u N v) : ModularLE L t N v := by
  sorry

/-- README 1.5(a), recalling PressureLawsAndTaggedPacketsPartII §1.13(c): a candidate price over
`ℚ` on a finite set of sites respects modular comparison when `P(L, t) ≤ P(M, u)` whenever
`(L, t) ⪯ (M, u)`, for all layouts of finite types. -/
def RespectsComparison {ι : Type} [Finite ι] (P : PriceFn ℚ ι) : Prop :=
  ∀ (X Y : Type) [Fintype X] [Fintype Y] (L : ι → Setoid X) (M : ι → Setoid Y),
    IsLayout L → IsLayout M → ∀ (t : X → ℚ) (u : Y → ℚ), ModularLE L t M u → P X L t ≤ P Y M u

/-- README 1.6(ii), the duality: on a finite nonempty set of sites, `(L, t) ⪯ (M, u)` if and only
if `P(L, t) ≤ P(M, u)` for every width function `W` and every price `P` at `W` for the trivial
absolute value of `ℚ` that respects modular comparison. -/
theorem modularLE_iff_forall_respectsComparison {ι : Type} [Fintype ι] [Nonempty ι] {X Y : Type}
    [Fintype X] [Fintype Y] {L : ι → Setoid X} {M : ι → Setoid Y} (hL : IsLayout L)
    (hM : IsLayout M) (t : X → ℚ) (u : Y → ℚ) :
    ModularLE L t M u ↔ ∀ (W : Finset ι → ℝ) (P : PriceFn ℚ ι),
      IsPrice (AbsoluteValue.trivial : AbsoluteValue ℚ ℝ) W P → RespectsComparison P →
        P X L t ≤ P Y M u := by
  sorry

end Comparison

/-! ## Layer 2: modular prices of site sets and scenes -/

section ModularPrices

/-- README 2.1(a): a candidate price over `ℚ` on the sites `S` preserves modular comparison when
`P(f_* L, t) ≤ P(f_* M, u)` for every finite type `I`, every map `f : I → S` and every comparison
`(L, t) ⪯ (M, u)` of tensors on `I`. -/
def PreservesComparison {S : Type} (P : PriceFn ℚ S) : Prop :=
  ∀ (I : Type) [Fintype I] (f : I → S) (X Y : Type) [Fintype X] [Fintype Y]
    (L : I → Setoid X) (M : I → Setoid Y), IsLayout L → IsLayout M →
      ∀ (t : X → ℚ) (u : Y → ℚ), ModularLE L t M u → P X (mapData f L) t ≤ P Y (mapData f M) u

/-- README 2.1: the pseudometric space `S` carries a modular price whose pair distance is its
distance: a width function `W` and a price `P` at `W` for the trivial absolute value of `ℚ` that
preserves modular comparison, with `W({x, y}) = d(x, y)` for all `x, y`. -/
def HasModularPrice (S : Type) [PseudoMetricSpace S] : Prop :=
  ∃ (W : Finset S → ℝ) (P : PriceFn ℚ S), IsPrice (AbsoluteValue.trivial : AbsoluteValue ℚ ℝ) W P ∧
    PreservesComparison P ∧ ∀ x y : S, W {x, y} = dist x y

/-- README 2.8: every finite-dimensional real inner product space carries a modular price whose
pair distance is the Euclidean distance. -/
theorem hasModularPrice_of_finiteDimensional (E : Type) [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] [FiniteDimensional ℝ E] : HasModularPrice E := by
  sorry

end ModularPrices

/-! ## Layer 3: stars, groves, richness and the step -/

section Stars

/-- README 3.1: the tripod, the star on `{0, 1, 2}`, realised as the union of the three
coordinate half-axes `{r · e_δ : r ≥ 0}` of `ℓ¹` on `Fin 3`. -/
def tripodSet : Set (WithLp 1 (Fin 3 → ℝ)) :=
  {v | ∃ (δ : Fin 3) (r : ℝ), 0 ≤ r ∧ v = WithLp.toLp 1 (Pi.single δ r)}

/-- README 3.1: the tripod as a metric space: the `ℓ¹` distance of `r · e_δ` and `r′ · e_δ′` is
`|r − r′|` for `δ = δ′` and `r + r′` otherwise. -/
abbrev TripodSpace : Type := tripodSet

/-- README 3.1: the origin of the tripod, its base point. -/
instance : Zero TripodSpace := ⟨⟨0, 0, 0, le_rfl, by simp⟩⟩

/-- The exponent `2` of Mathlib's `ℓ²` metric on finitely supported families is at least `1`.
Scoped to this roadmap's namespace, so that it reaches no file that imports this one. -/
scoped instance : Fact (1 ≤ (2 : ℝ≥0)) := ⟨one_le_two⟩

/-- README 3.2: the groves on a set `I` of axes, finitely supported families of points of the
tripod, with Mathlib's `ℓ²` metric: `gap(x, y)` is the square of the distance. -/
abbrev GroveSpace (I : Type) : Type := WithLp ((2 : ℝ≥0) : ℝ≥0∞) (I →₀ TripodSpace)

/-- README 3.2: the sites `ℝ × (groves on I)` of the star scene, with the `ℓ²` product distance
`D(x, y) = (|x₁ − y₁|² + gap(x₂, y₂))^(1/2)`. -/
abbrev StarSceneSite (I : Type) : Type := WithLp 2 (ℝ × GroveSpace I)

/-- README 3.4: a metric space `P` is rich when for every finite-dimensional real inner product
space `E` the `ℓ²` product `P × E` carries a modular price whose pair distance is its metric. -/
def IsRichSpace (P : Type) [MetricSpace P] : Prop :=
  ∀ (E : Type) [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E],
    HasModularPrice (WithLp 2 (P × E))

/-- README 3.4: `P` has Euclidean charts through `o` when any two points of `P` lie in the image
of a distance-preserving map `g` of a real inner product space into `P` with `g 0 = o`. -/
def HasEuclideanCharts (P : Type) [PseudoMetricSpace P] (o : P) : Prop :=
  ∀ x y : P, ∃ (F : Type) (_ : NormedAddCommGroup F) (_ : InnerProductSpace ℝ F) (g : F → P),
    Isometry g ∧ g 0 = o ∧ x ∈ Set.range g ∧ y ∈ Set.range g

/-- ArithmeticTensorProductFormula §1.1 (restated): the Gaussian width
`w(s) = √(2π) · ∫ max_(x ∈ s) ⟪x, g⟫ dγ(g)` of a nonempty finite set `s` of a finite-dimensional
real inner product space, `γ` its standard Gaussian measure, and `0` for the empty set. -/
def gaussianWidth {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E] (s : Finset E) : ℝ :=
  if h : s.Nonempty then √(2 * π) * ∫ g, s.sup' h (fun x => ⟪x, g⟫) ∂(stdGaussian E) else 0

/-- README 3.6: the corners `(±c)^ι` of a cube, placed at height `0` in `Loft(ι) = ℝ^(ι ⊔ {∗})`,
the extra coordinate `∗` being `none`. -/
def cubeCorners (ι : Type) [Fintype ι] (c : ℝ) : Finset (EuclideanSpace ℝ (Option ι)) :=
  Finset.univ.image fun σ : ι → Bool =>
    WithLp.toLp 2 fun j : Option ι => j.elim 0 fun i => if σ i then c else -c

/-- README 3.6: `gain(c, a)`, the increase of the Gaussian width of the corners `(±c)^ι` when the
apex `a · e_∗` is added. -/
def apexGain (ι : Type) [Fintype ι] (c a : ℝ) : ℝ :=
  gaussianWidth (insert (EuclideanSpace.single none a) (cubeCorners ι c)) -
    gaussianWidth (cubeCorners ι c)

/-- README 3.6, the Gaussian inequality for cubes with an apex: let `n = |ι|`, `D > 0` and
`a_i > 0` for `i` in a finite type `I`. If `gain(c, D) ≤ Σ_i gain(c, a_i)` for every `c > 0`, then
`D^(n+1) ≤ Σ_i a_i^(n+1)`. The library's form (OAI26lib St/Screen/Cube.lean, `amplification`) asks
the hypothesis for every real `c`; asking it only for `c > 0` makes this the stronger statement. -/
theorem pow_card_add_one_le_sum_of_apexGain_le (ι : Type) [Fintype ι] {I : Type} [Fintype I]
    {D : ℝ} (hD : 0 < D) {a : I → ℝ} (ha : ∀ i, 0 < a i)
    (h : ∀ c : ℝ, 0 < c → apexGain ι c D ≤ ∑ i, apexGain ι c (a i)) :
    D ^ (Fintype.card ι + 1) ≤ ∑ i, a i ^ (Fintype.card ι + 1) := by
  sorry

/-- README 3.11, the step: if a metric space `P` is rich and has Euclidean charts through a point
`o`, then the `ℓ²` product `P × T` with the tripod is rich. -/
theorem IsRichSpace.withLp_prod_tripod {P : Type} [MetricSpace P] {o : P} (hP : IsRichSpace P)
    (ho : HasEuclideanCharts P o) : IsRichSpace (WithLp 2 (P × TripodSpace)) := by
  sorry

end Stars

/-! ## Layer 4: modular prices on products of lines and tripods -/

section Products

/-- README 4.1: for every finite type `A` and every `m`, every metric space `Q` with a
distance-preserving map into the `ℓ²` product `ℝ^m × T^A` is rich; `Q` the product itself is the
case of the identity. -/
theorem isRichSpace_of_isometry (m : ℕ) (A : Type) [Fintype A] {Q : Type} [MetricSpace Q]
    {φ : Q → WithLp 2 (EuclideanSpace ℝ (Fin m) × PiLp 2 fun _ : A => TripodSpace)}
    (hφ : Isometry φ) : IsRichSpace Q := by
  sorry

/-- README 4.1: in the setting of `isRichSpace_of_isometry`, every finite set `s` of points of
`Q` carries a width function `W` and a price at `W` for the trivial absolute value of `ℚ` that
respects modular comparison, with `W({x, y}) = d(x, y)` for all `x, y ∈ s`. -/
theorem exists_isPrice_respectsComparison_of_isometry (m : ℕ) (A : Type) [Fintype A] {Q : Type}
    [MetricSpace Q] {φ : Q → WithLp 2 (EuclideanSpace ℝ (Fin m) × PiLp 2 fun _ : A => TripodSpace)}
    (hφ : Isometry φ) (s : Finset Q) :
    ∃ (W : Finset s → ℝ) (P : PriceFn ℚ s),
      IsPrice (AbsoluteValue.trivial : AbsoluteValue ℚ ℝ) W P ∧ RespectsComparison P ∧
        ∀ x y : s, W {x, y} = dist x y := by
  sorry

/-- README 4.2(a′): for every set `I` of axes, every finite set `s` of sites of `ℝ × (groves on I)`
carries a width function `W` and a price at `W` for the trivial absolute value of `ℚ` that
respects modular comparison, with `W({x, y}) = D(x, y)` for all `x, y ∈ s`. For `I = ℕ` this is
README 4.2(a): the star scene has modular prices. -/
theorem exists_isPrice_respectsComparison_starSceneSite (I : Type) (s : Finset (StarSceneSite I)) :
    ∃ (W : Finset s → ℝ) (P : PriceFn ℚ s),
      IsPrice (AbsoluteValue.trivial : AbsoluteValue ℚ ℝ) W P ∧ RespectsComparison P ∧
        ∀ x y : s, W {x, y} = dist x y := by
  sorry

end Products

end TauCetiRoadmap.ArithmeticTensorProductFormulaPartX
