module

public import Mathlib.Probability.Distributions.Gaussian.Multivariate

/-!
# Arithmetic tensor product formula, part II: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the few definitions
they need.

Conventions of this file. Sites form a type `ι` of the lowest universe, and data on a type `X`
is a family `ι → Setoid X`: what each site sees. A layout (README 3.1) is such a family that
separates and glues (`IsLayout`). A candidate price (`PriceFn`) assigns a value in `ℝ ∪ {−∞}` to
every type, every family of data on it and every tensor; the laws of a crude price
(`IsCrudePrice`, README 3.3) and of a price at a width function (`IsPrice`, README 3.2(b))
constrain it at layouts of finite types, which are the only arguments the README's prices take.
A pair on a type `Y` is an element of `Y × ℝ`: its site and its score. Soft maxima are in nats
(`softMax`). The README's `model(r, F)`, `thermal_P`, `gain_(r,F)` and "doubles" are
`modelPrice`, `thermalValue`, `profileGain` and `IsDoubling`.

Stated here:

* the decomposition `Λ = ν_t + ∂` with `∂` finite of mass at most `1/t` (README 1.3(b),
  `exists_lambdaMeasure_eq_nuMeasure_add`);
* the density of `Λ` (README 1.4(g), `lambdaMeasure_eq_withDensity`);
* the hinge formula for `ν_t` (README 1.5(f), `integral_hinge_nuMeasure`);
* `ν_1 = B_0` on the site space (README 2.1(a), `nuMeasure_one_eq_boseMeasure`);
* folding and the exact direct-sum law for crude prices (README 3.4(iii), (iv),
  `crudePrice_fold` and `crudePrice_direct`);
* the CN inequality for the pair distance of a price (README 4.6(c),
  `price_dist_sq_le_of_between`);
* the one-row formula for one price (README 7.4(d),
  `thermalValue_eq_integral_profileGain`);
* the doubling estimate (README 8.2, `isDoubling_thermalValue`);
* the width of a price on a Euclidean flat (README 9.2(b), `width_image_eq_gaussianWidth`).

No headline theorem of the README is unstatable at the pins. In 1.3(b) the README's defect `∂_t`
is built from a probability law with distribution function `1 − D`; Mathlib's
`StieltjesFunction` carries such a law only once `1 − D` is shown monotone and right-continuous,
which is README 1.2(a), a theorem. So `exists_lambdaMeasure_eq_nuMeasure_add` states that
`Λ − ν_t` is a finite measure of mass at most `1/t`, the headline as the README's summary gives
it, and not the formula for `∂_t`. The other statements of the README are not restated here.
-/

@[expose] public section

noncomputable section

namespace TauCetiRoadmap.ArithmeticTensorProductFormulaPartII

open MeasureTheory ProbabilityTheory Real
open scoped Classical RealInnerProductSpace

/-! ## Layer 1: the measures ν_t and Λ -/

section Measures

/-- README 1.1: the Gaussian scale mixture `M_E(ρ)` of a measure `ρ` on `ℝ`: the image of
`γ_E ⊗ ρ` under `(g, r) ↦ r · g`, restricted to `E ∖ {0}`, where `γ_E` is the standard Gaussian
measure of the finite-dimensional real inner product space `E`. -/
def gaussianScaleMixture (E : Type*) [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E] [MeasurableSpace E] (ρ : Measure ℝ) : Measure E :=
  (((stdGaussian E).prod ρ).map fun p : E × ℝ => p.2 • p.1).restrict {0}ᶜ

/-- README 1.1: the mixing measure `ρ_t = max(2/t, 0) · Σ_(n ≥ 1) (law of t·R/n)`, where
`R(u) = √(−2 ln u)` for `u` uniform on `(0, 1]` (so `P(R > x) = e^(−x²/2)` for `x ≥ 0`); it is
`0` for `t ≤ 0`. -/
def radialMixing (t : ℝ) : Measure ℝ :=
  ENNReal.ofReal (2 / t) • Measure.sum fun n : ℕ =>
    (volume.restrict (Set.Ioc (0 : ℝ) 1)).map fun u => t * √(-2 * Real.log u) / ((n : ℝ) + 1)

/-- README 1.1: the mixing measure `ρ_∞`, the image of Lebesgue measure on `(0, ∞)` under
`r ↦ √(2π)/r`; its tail at `x > 0` is `√(2π)/x`. -/
def inverseMixing : Measure ℝ :=
  (volume.restrict (Set.Ioi (0 : ℝ))).map fun r => √(2 * π) / r

/-- README 1.1: the measure `ν_t = M_E(ρ_t)` on `E`; it is `0` for `t ≤ 0`. -/
def nuMeasure (E : Type*) [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
    [MeasurableSpace E] (t : ℝ) : Measure E :=
  gaussianScaleMixture E (radialMixing t)

/-- README 1.1: the measure `Λ = M_E(ρ_∞)` on `E`, the measure `Λ_E` of
PressureLawsAndTaggedPackets 1.2. -/
def lambdaMeasure (E : Type*) [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E] [MeasurableSpace E] : Measure E :=
  gaussianScaleMixture E inverseMixing

/-- README 1.3(b), the decomposition of `Λ`: for `t > 0` there is a finite measure `∂` on `E`, of
mass at most `1/t`, with `Λ = ν_t + ∂`. The README's defect `∂_t = (1/t) · M_E(δ_t)` is such a
measure; when `dim E ≥ 1` its mass is exactly `1/t`. -/
theorem exists_lambdaMeasure_eq_nuMeasure_add (E : Type*) [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]
    {t : ℝ} (ht : 0 < t) :
    ∃ δ : Measure E, IsFiniteMeasure δ ∧ δ Set.univ ≤ ENNReal.ofReal (1 / t) ∧
      lambdaMeasure E = nuMeasure E t + δ := by
  sorry

/-- README 1.4(g), the density of `Λ`: if `n = dim E ≥ 1`, then `Λ` is Lebesgue measure on `E`
with density `Γ((n + 1)/2) · π^(−(n − 1)/2) · ‖x‖^(−(n + 1))` (the value at `x = 0` does not
matter). On the site space `ℝ³` this is `1/(π‖x‖⁴)`, on the line `1/x²`. -/
theorem lambdaMeasure_eq_withDensity (E : Type*) [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E] (hE : 0 < Module.finrank ℝ E) :
    lambdaMeasure E = volume.withDensity fun x : E => ENNReal.ofReal
      (Real.Gamma (((Module.finrank ℝ E : ℝ) + 1) / 2) *
        π ^ (-((Module.finrank ℝ E : ℝ) - 1) / 2) *
          ‖x‖ ^ (-((Module.finrank ℝ E : ℝ) + 1))) := by
  sorry

/-- README 1.5(f), the hinge formula: for `x ∈ E` and `a, t > 0`, the hinge `z ↦ (⟪x, z⟫ − a)⁺`
is `ν_t`-integrable with integral `‖x‖ · (−ln(1 − e^(−a/(t‖x‖))))`; both sides are `0` at
`x = 0`. -/
theorem integral_hinge_nuMeasure {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E] (x : E) {a t : ℝ} (ha : 0 < a)
    (ht : 0 < t) :
    Integrable (fun z : E => max (⟪x, z⟫ - a) 0) (nuMeasure E t) ∧
      ∫ z, max (⟪x, z⟫ - a) 0 ∂(nuMeasure E t) =
        ‖x‖ * -Real.log (1 - Real.exp (-(a / (t * ‖x‖)))) := by
  sorry

end Measures

/-! ## Layer 2: the Bose measure in the family ν_t -/

section Bose

/-- README, Conventions: the site space `ℝ × ℝ²` with the Euclidean norm. -/
abbrev Site : Type := EuclideanSpace ℝ (Fin 3)

/-- README 2.1: the Bose density of ArithmeticTensorProductFormula 9.1, restated here:
`β(r) = cosh(r/2) / (8π r sinh³(r/2))`. -/
def boseDensity (r : ℝ) : ℝ :=
  Real.cosh (r / 2) / (8 * π * r * Real.sinh (r / 2) ^ 3)

/-- README 2.1: the Bose measure `B_0` of ArithmeticTensorProductFormula 9.1, restated here:
Lebesgue measure on the site space with density `β(‖x‖)`. -/
def boseMeasure : Measure Site :=
  volume.withDensity fun x => ENNReal.ofReal (boseDensity ‖x‖)

/-- README 2.1(a): on the site space, `ν_1 = B_0`. -/
theorem nuMeasure_one_eq_boseMeasure : nuMeasure Site 1 = boseMeasure := by
  sorry

end Bose

/-! ## Layer 3: prices and crude prices on a set of sites -/

section Prices

/-- README 3.1: a family `L` of equivalence relations on `X`, indexed by the sites, is a layout
when it separates points and, for nonempty `X`, glues: every choice of one element at each site
is matched sitewise by one element. -/
def IsLayout {ι X : Type} (L : ι → Setoid X) : Prop :=
  (∀ x y, (∀ a, L a x y) → x = y) ∧ (Nonempty X → ∀ f : ι → X, ∃ x, ∀ a, L a x (f a))

/-- README 3.1: the product of two families of data, on `X × Y`: a site sees a pair when it sees
both coordinates. -/
def prodData {ι X Y : Type} (L : ι → Setoid X) (M : ι → Setoid Y) : ι → Setoid (X × Y) :=
  fun a => Setoid.comap Prod.fst (L a) ⊓ Setoid.comap Prod.snd (M a)

/-- README 3.1: the family of data `L` is supported in the finite set `s` of sites: every site
outside `s` sees nothing. -/
def IsSupportedIn {ι X : Type} (L : ι → Setoid X) (s : Finset ι) : Prop :=
  ∀ a ∉ s, L a = ⊤

/-- README 3.1: a pure kernel from the data `L` on `X` to the data `M` on `Y`: a function on
`X × Y` equal to a scalar times a finite product of factors, the factor at a site depending only
on what that site sees in `L × M`. -/
def IsPureKernel {ι X Y K : Type} [CommMonoid K] (L : ι → Setoid X) (M : ι → Setoid Y)
    (f : X × Y → K) : Prop :=
  ∃ (s₀ : Finset ι) (c : K) (g : ι → X × Y → K),
    (∀ a p q, prodData L M a p q → g a p = g a q) ∧ ∀ p, f p = c * ∏ a ∈ s₀, g a p

/-- README 3.1: tensors `T i` on the data `L` form a block family on the finite set `s` of
sites when, at every site of `s`, no two different members are nonzero at elements with the same
data there. -/
def IsBlockFamily {ι X I K : Type} [Zero K] (L : ι → Setoid X) (s : Finset ι)
    (T : I → X → K) : Prop :=
  ∀ a ∈ s, ∀ i j x y, L a x y → T i x ≠ 0 → T j y ≠ 0 → i = j

/-- README 3.2: a candidate price on the sites `ι` over `K`: a value in `ℝ ∪ {−∞}` for every
type `X`, every family of data on `X` and every tensor `T : X → K`. -/
abbrev PriceFn (K ι : Type) : Type 1 :=
  ∀ X : Type, (ι → Setoid X) → (X → K) → WithBot ℝ

/-- README, Conventions: the soft maximum in nats, `soft_w(c) = w · ln Σ_i e^(c_i / w)` in
`ℝ ∪ {−∞}` for `w > 0`, an entry `−∞` contributing nothing and the value `−∞` when every entry is
`−∞` (or the family is empty); for `w ≤ 0` the maximum (no width is negative). -/
def softMax {I : Type} [Fintype I] (w : ℝ) (c : I → WithBot ℝ) : WithBot ℝ :=
  if 0 < w then
    if ∑ i, ((c i).map fun x => Real.exp (x / w)).unbotD 0 = 0 then ⊥
    else ((w * Real.log (∑ i, ((c i).map fun x => Real.exp (x / w)).unbotD 0) : ℝ) :
      WithBot ℝ)
  else Finset.univ.sup c

/-- README 3.3: the charge `k · ln r` of a real `r > 0`, read as `−∞` at `r = 0`. -/
def logCharge (k r : ℝ) : WithBot ℝ :=
  if r = 0 then ⊥ else ((k * Real.log r : ℝ) : WithBot ℝ)

/-- README 3.3(c): `P` is a crude price of charge `k` for the absolute value `v` (any absolute
value) with the given flag: on layouts of finite types it is `−∞` exactly at the zero tensor (law
(1)), additive under products (law (2)), moves by the charge `k · ln v(c)` under scaling by `c`
(law (3′)), does not rise under a pure kernel whose rows are bounded (law (4′): entrywise by `1`
with the flag on, in `ℓ¹` by `1` with the flag off), and for every nonempty finite set `s` of
sites satisfies a binary sum bound with a constant `c_s` (law (5′)). -/
structure IsCrudePrice {ι K : Type} [Field K] (v : AbsoluteValue K ℝ) (flag : Bool) (k : ℝ)
    (P : PriceFn K ι) : Prop where
  /-- Law (1): the value `−∞` is taken exactly at the zero tensor. -/
  eq_bot_iff : ∀ (X : Type) [Fintype X] (L : ι → Setoid X), IsLayout L →
    ∀ T : X → K, P X L T = ⊥ ↔ T = 0
  /-- Law (2): additivity under tensor products. -/
  map_tmul : ∀ (X Y : Type) [Fintype X] [Fintype Y] (L : ι → Setoid X) (M : ι → Setoid Y),
    IsLayout L → IsLayout M → ∀ (T : X → K) (U : Y → K),
      P (X × Y) (prodData L M) (fun p => T p.1 * U p.2) = P X L T + P Y M U
  /-- Law (3′): scaling by `c` adds the charge `k · ln v(c)`. -/
  map_smul : ∀ (X : Type) [Fintype X] (L : ι → Setoid X), IsLayout L → ∀ (c : K) (T : X → K),
    P X L (c • T) = logCharge k (v c) + P X L T
  /-- Law (4′): a pure kernel with bounded rows does not raise the value. -/
  map_kernel : ∀ (X Y : Type) [Fintype X] [Fintype Y] (L : ι → Setoid X) (M : ι → Setoid Y),
    IsLayout L → IsLayout M → ∀ f : X × Y → K, IsPureKernel L M f →
      (∀ x, if flag then ∀ y, v (f (x, y)) ≤ 1 else ∑ y, v (f (x, y)) ≤ 1) →
      ∀ T : X → K, P Y M (fun y => ∑ x, T x * f (x, y)) ≤ P X L T
  /-- Law (5′): the binary sum bound on every nonempty finite set of sites. -/
  binary : ∀ s : Finset ι, s.Nonempty → ∃ c : ℝ, ∀ (X : Type) [Fintype X] (L : ι → Setoid X),
    IsLayout L → IsSupportedIn L s → ∀ T U : X → K,
      P X L (T + U) ≤ max (P X L T) (P X L U) + (c : WithBot ℝ)

/-- README 3.1: the data of the label `Δ_s(2)` on `s → Bool`: a site `a ∈ s` sees the `a`-th
coordinate, a site outside `s` sees nothing. -/
def labelData {ι : Type} (s : Finset ι) : ι → Setoid (s → Bool) :=
  fun a => ⨅ h : a ∈ s, Setoid.ker fun x : s → Bool => x ⟨a, h⟩

/-- README 3.1: the label `Δ_s(2)`: `1` on constant tuples and `0` elsewhere. -/
def labelTensor {ι K : Type} [Zero K] [One K] (s : Finset ι) : (s → Bool) → K :=
  fun x => if ∀ i j, x i = x j then 1 else 0

/-- README 3.3: the width `w_P(s) = P°(Δ_s(2)) / ln 2` of a candidate price at a nonempty finite
set `s` of sites (the real value `P°` reads `−∞` as `0`), and `w_P(∅) = 0`. -/
def crudeWidth {ι K : Type} [Field K] (P : PriceFn K ι) (s : Finset ι) : ℝ :=
  if s.Nonempty then (P (s → Bool) (labelData s) (labelTensor s)).unbotD 0 / Real.log 2 else 0

/-- README 3.4(iii), folding: for a crude price `P` at any absolute value, charge and flag, a
nonempty finite set `s` of sites and a layout `L` of a finite set supported in `s`,
`P(L, Σ_i T_i) ≤ soft_(w_P(s))(P(L, T_i))_i` for every finite family `(T_i)`. -/
theorem crudePrice_fold {ι K : Type} [Field K] {v : AbsoluteValue K ℝ} {flag : Bool} {k : ℝ}
    {P : PriceFn K ι} (hP : IsCrudePrice v flag k P) {s : Finset ι} (hs : s.Nonempty)
    {X : Type} [Fintype X] {L : ι → Setoid X} (hL : IsLayout L) (hLs : IsSupportedIn L s)
    {I : Type} [Fintype I] (T : I → X → K) :
    P X L (∑ i, T i) ≤ softMax (crudeWidth P s) fun i => P X L (T i) := by
  sorry

/-- README 3.4(iv), the exact direct-sum law: in the setting of `crudePrice_fold`, equality holds
when `(T_i)` is a block family on `s`. -/
theorem crudePrice_direct {ι K : Type} [Field K] {v : AbsoluteValue K ℝ} {flag : Bool} {k : ℝ}
    {P : PriceFn K ι} (hP : IsCrudePrice v flag k P) {s : Finset ι} (hs : s.Nonempty)
    {X : Type} [Fintype X] {L : ι → Setoid X} (hL : IsLayout L) (hLs : IsSupportedIn L s)
    {I : Type} [Fintype I] (T : I → X → K) (hT : IsBlockFamily L s T) :
    P X L (∑ i, T i) = softMax (crudeWidth P s) fun i => P X L (T i) := by
  sorry

/-- README 3.2(b): `P` is a price on the sites `ι` at the width function `W` for the
nonarchimedean absolute value `v`: `W ≥ 0` on nonempty sets and `W({a}) = 0`, and on layouts of
finite types `P` is `−∞` exactly at the zero tensor (law (1)), additive under products (law (2)),
moves by `ln v(c)` under scaling by `c` (law (3)), does not rise under a pure kernel with entries
of absolute value at most `1` (law (4)), and satisfies the exact direct-sum law at width `W(s)`
for block families on every nonempty finite `s` containing the support (law (5)). Its pair
distance is `d(a, b) = W({a, b})`. -/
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

end Prices

/-! ## Layer 4: the geometry of a price -/

/-- README 4.6(c), the CN inequality: let `P` be a price on the sites `ι` at the width function
`W` for a nonarchimedean absolute value, with pair distance `d(a, b) = W({a, b})`. If `m` is at
fraction `t ∈ [0, 1]` between `a` and `b` (`d(a, m) = t · d(a, b)` and
`d(m, b) = (1 − t) · d(a, b)`), then for every site `z`,
`d(m, z)² ≤ (1 − t) · d(a, z)² + t · d(b, z)² − t(1 − t) · d(a, b)²`. -/
theorem price_dist_sq_le_of_between {ι K : Type} [Field K] {v : AbsoluteValue K ℝ}
    {W : Finset ι → ℝ} {P : PriceFn K ι} (hP : IsPrice v W P) {a b m : ι} {t : ℝ}
    (ht : t ∈ Set.Icc (0 : ℝ) 1) (ham : W {a, m} = t * W {a, b})
    (hmb : W {m, b} = (1 - t) * W {a, b}) (z : ι) :
    W {m, z} ^ 2 ≤ (1 - t) * W {a, z} ^ 2 + t * W {b, z} ^ 2 - t * (1 - t) * W {a, b} ^ 2 := by
  sorry

/-! ## Layer 5: sector prices -/

section Sector

/-- README 3.1: a map `φ` from the data `M` on `Y` to the data `L` on `X` is local when it
preserves what every site sees. -/
def IsLocalMap {ι X Y : Type} (M : ι → Setoid Y) (L : ι → Setoid X) (φ : Y → X) : Prop :=
  ∀ a y y', M a y y' → L a (φ y) (φ y')

/-- README 5.1: a trial on the data `L` of a set `X`: a finite nonempty set `I`, a layout `M` of a
finite set `A`, and words `φ : A → X^I` whose letters `a ↦ φ(a)_i` are local. -/
structure SectorTrial {ι X : Type} (L : ι → Setoid X) where
  /-- The positions of the words. -/
  I : Type
  [fintypeI : Fintype I]
  [nonemptyI : Nonempty I]
  /-- The rows. -/
  A : Type
  [fintypeA : Fintype A]
  /-- The layout of the rows. -/
  M : ι → Setoid A
  isLayout : IsLayout M
  /-- The words. -/
  word : A → I → X
  isLocal : ∀ i, IsLocalMap M L fun a => word a i

attribute [instance] SectorTrial.fintypeI SectorTrial.nonemptyI SectorTrial.fintypeA

/-- README 5.1: the sector price `P^sec(L, w, T) ∈ [−∞, ∞]` of a scored tensor: the supremum of
`(P°(M, T^φ) + Σ_i w(φ(a)_i)) / |I|` over the trials that are flat for `w` (the total score
`Σ_i w(φ(a)_i)` does not depend on the row `a`) and over the rows `a` with `T^φ(a) ≠ 0`, where
`T^φ(a) = Π_i T(φ(a)_i)` is the trial tensor; `−∞` when there is no such trial and row. -/
def sectorPrice {ι X K : Type} [Field K] (P : PriceFn K ι) (L : ι → Setoid X) (w : X → ℝ)
    (T : X → K) : EReal :=
  ⨆ (t : SectorTrial L) (_ : ∀ a b, ∑ i, w (t.word a i) = ∑ i, w (t.word b i)) (a : t.A)
    (_ : ∏ i, T (t.word a i) ≠ 0),
    ((((P t.A t.M fun b => ∏ i, T (t.word b i)).unbotD 0 + ∑ i, w (t.word a i)) /
      (Fintype.card t.I : ℝ) : ℝ) : EReal)

end Sector

/-! ## Layer 6: devices -/

section Models

/-- README 6.2: the data of the model tensor of a row pair `r` and a finite set `F` of pairs, on
`(F → ℕ) × ℕ`: the site of `p ∈ F` sees the tap index `d_p`, and the site of `r` sees the row
index `e`. -/
def modelData {ι : Type} (r : ι × ℝ) (F : Finset (ι × ℝ)) : ι → Setoid ((F → ℕ) × ℕ) :=
  fun a => (⨅ p : F, ⨅ _ : (p : ι × ℝ).1 = a, Setoid.ker fun x : (F → ℕ) × ℕ => x.1 p) ⊓
    ⨅ _ : r.1 = a, Setoid.ker fun x : (F → ℕ) × ℕ => x.2

/-- README 6.2: the score `Σ_(p ∈ F) b_p · d_p − b · e` of the model tensor, where `b_p` is the
score of `p` and `b` that of `r`. -/
def modelScore {ι : Type} (r : ι × ℝ) (F : Finset (ι × ℝ)) : (F → ℕ) × ℕ → ℝ :=
  fun x => ∑ p : F, (p : ι × ℝ).2 * x.1 p - r.2 * x.2

/-- README 6.2: the model tensor, `1` where `Σ_(p ∈ F) d_p = e` and `0` elsewhere. -/
def modelTensor {ι K : Type} [Zero K] [One K] (F : Finset (ι × ℝ)) : (F → ℕ) × ℕ → K :=
  fun x => if ∑ p, x.1 p = x.2 then 1 else 0

/-- README 6.2: `model(r, F)`, the sector price of the model tensor, for a row pair `r` and a
finite set `F` of pairs on the sites. -/
def modelPrice {ι K : Type} [Field K] (P : PriceFn K ι) (r : ι × ℝ) (F : Finset (ι × ℝ)) :
    EReal :=
  sectorPrice P (modelData r F) (modelScore r F) (modelTensor F)

/-- README 6.7: the billed pair `(σ(y), b/t)` of a pair `(y, b)` on `Y`, for `σ : Y → ι` and a
temperature `t`. -/
def billedPair {Y ι : Type} (σ : Y → ι) (t : ℝ) (p : Y × ℝ) : ι × ℝ :=
  (σ p.1, p.2 / t)

/-- README 6.7: the thermal value `thermal_P(σ, t, r, F)`, the real value of the model at the
billed pairs. -/
def thermalValue {Y ι K : Type} [Field K] (P : PriceFn K ι) (σ : Y → ι) (t : ℝ) (r : Y × ℝ)
    (F : Finset (Y × ℝ)) : ℝ :=
  (modelPrice P (billedPair σ t r) (F.image (billedPair σ t))).toReal

/-- README 6.2: `F` is good for the row pair `r` when every member of `F` has a score below that
of `r` or is `r`. -/
def IsGood {Y : Type} (r : Y × ℝ) (F : Finset (Y × ℝ)) : Prop :=
  ∀ p ∈ F, p.2 < r.2 ∨ p = r

end Models

/-! ## Layer 7: the one-row formula -/

/-- README 7.1: the gain `gain_(r,F)(k) = max_(p ∈ F ∪ {r}) profile_p(k) − profile_r(k)` of
pairs on a real inner product space, the profile of `(y, b)` being `k ↦ b + ⟪y, k⟫`. -/
def profileGain {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] (r : E × ℝ)
    (F : Finset (E × ℝ)) (k : E) : ℝ :=
  (insert r F).sup' (Finset.insert_nonempty r F) (fun p => p.2 + ⟪p.1, k⟫) - (r.2 + ⟪r.1, k⟫)

/-- README 7.4(d), the one-row formula for one price: let `E` be a finite-dimensional real inner
product space, `P` a price at `W` for a nonarchimedean absolute value, and `σ : E → ι` a map
with `W({σ(x), σ(y)}) = ‖x − y‖` for all `x, y`. For a row pair `r` and a finite set `F` of pairs
on `E`, good for `r`, and a temperature `T > 0`, the gain is `ν_T`-integrable and
`thermal_P(σ, T, r, F) = ∫ gain_(r,F) dν_T`. -/
theorem thermalValue_eq_integral_profileGain {E : Type} [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]
    {ι K : Type} [Field K] {v : AbsoluteValue K ℝ} {W : Finset ι → ℝ} {P : PriceFn K ι}
    (hP : IsPrice v W P) (σ : E → ι) (hσ : ∀ x y, W {σ x, σ y} = dist x y) {r : E × ℝ}
    {F : Finset (E × ℝ)} (hF : IsGood r F) {T : ℝ} (hT : 0 < T) :
    Integrable (profileGain r F) (nuMeasure E T) ∧
      thermalValue P σ T r F = ∫ k, profileGain r F k ∂(nuMeasure E T) := by
  sorry

/-! ## Layer 8: doubling -/

/-- README 8.1: a function `f` on `(0, ∞)` doubles with width `w` and constant `c` when
`|f(2t) − f(t) − w · ln 2| ≤ c/t` for all `t > 0`. -/
def IsDoubling (f : ℝ → ℝ) (w c : ℝ) : Prop :=
  ∀ t : ℝ, 0 < t → |f (2 * t) - f t - w * Real.log 2| ≤ c / t

/-- README 8.2, the doubling estimate: let `r` be a pair and `F` a finite set of pairs on a set
`Y`, good for `r`, and `b` a lower bound of the scores of `F ∪ {r}`; put
`c = max(Σ_(p ∈ F) (score p − b), Σ_(p ∈ F) (score r − score p)) / 2`. For every price `P` at `W`
for a nonarchimedean absolute value on any set of sites and every `σ : Y → ι`, the function
`t ↦ thermal_P(σ, t, r, F)` doubles with width `W(σ(sites of F ∪ {r}))` and constant `c`. -/
theorem isDoubling_thermalValue {Y : Type} {r : Y × ℝ} {F : Finset (Y × ℝ)} (hF : IsGood r F)
    {b : ℝ} (hb : ∀ p ∈ insert r F, b ≤ p.2) {ι K : Type} [Field K] {v : AbsoluteValue K ℝ}
    {W : Finset ι → ℝ} {P : PriceFn K ι} (hP : IsPrice v W P) (σ : Y → ι) :
    IsDoubling (fun t => thermalValue P σ t r F) (W ((insert r F).image fun p => σ p.1))
      (max (∑ p ∈ F, (p.2 - b)) (∑ p ∈ F, (r.2 - p.2)) / 2) := by
  sorry

/-! ## Layer 9: the width of a price on a Euclidean flat -/

/-- README, Layer 9: the Gaussian width `w(s) = √(2π) · ∫ max_(x ∈ s) ⟪x, g⟫ dγ_E(g)` of a
nonempty finite set `s` of a finite-dimensional real inner product space
(ArithmeticTensorProductFormula 1.1, restated here), and `0` for the empty set. -/
def gaussianWidth {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E] [MeasurableSpace E] (s : Finset E) : ℝ :=
  if h : s.Nonempty then √(2 * π) * ∫ g, s.sup' h (fun x => ⟪x, g⟫) ∂(stdGaussian E) else 0

/-- README 9.2(b), the width of a price on a Euclidean flat: let `E` be a finite-dimensional real
inner product space, `P` a price at `W` for a nonarchimedean absolute value on any set of sites,
and `σ : E → ι` a map with `W({σ(x), σ(y)}) = ‖x − y‖` for all `x, y`. Then
`W(σ(s)) = w(s)` for every nonempty finite `s ⊆ E`. -/
theorem width_image_eq_gaussianWidth {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E] {ι K : Type} [Field K]
    {v : AbsoluteValue K ℝ} {W : Finset ι → ℝ} {P : PriceFn K ι} (hP : IsPrice v W P)
    (σ : E → ι) (hσ : ∀ x y, W {σ x, σ y} = dist x y) {s : Finset E} (hs : s.Nonempty) :
    W (s.image σ) = gaussianWidth s := by
  sorry

end TauCetiRoadmap.ArithmeticTensorProductFormulaPartII
