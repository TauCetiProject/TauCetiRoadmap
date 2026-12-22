module

public import Mathlib.MeasureTheory.Measure.Support
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Probability.Distributions.Gaussian.Multivariate
public import TauCeti.NumberTheory.NumberField.Global.Places.Basic
public import TauCeti.NumberTheory.NumberField.PlacesOver.Ramification
public import TauCeti.NumberTheory.NumberField.PlacesOver.Relative

/-!
# Arithmetic tensor product formula, part III: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the definitions they
need.

As in ArithmeticTensorProductFormula, the data of a type `X` on a type `ι` of sites is a family
`ι → Setoid X`; a layout is such a family that separates and glues (`IsLayout`), and a candidate
price or book (`PriceFn`) gives a value in `ℝ ∪ {−∞}` to every type `X`, every family of data on
it and every tensor `T : X → K`. `Tariff`, `IsLayout`, `prodData`, `atomData`, `IsLocalMatrix`,
`IsBlockFamily`, `soft`, `PriceFn`, `IsPrice` and `width` restate the definitions of
ArithmeticTensorProductFormula §§1.1 and 2.1–2.3 and its Conventions (`soft`), which a roadmap file
cannot import; `ObeysRules`
is its laws without the direct-sum law, and `mapData` moves data along a map of sites.

The places of a number field `K` are Tau Ceti's `TauCeti.GlobalNumberFields.Place K`, the finite
places followed by the infinite ones. `placeAbv v` is `|·|_v`, extending the usual absolute value
of `ℝ` or of `ℚ_p` (at a finite place, Tau Ceti's local-degree root
`NumberField.FinitePlace.relativeAbsValue` of Mathlib's finite place), and `weight v` is
`n_v = [K_v : ℚ_p] / [K : ℚ]`.

Stated here:

* the recognition of the direct-sum law from a crude bound (README 3.2(i),
  `split_and_fold_of_crude`);
* the common eigenvector lemma for dominated functions on a commutative monoid (README 8.1,
  `exists_isDominated_monoidHom`);
* thermal families from an anchor (README 14.1, `exists_isThermalFamily`);
* the planar statement: in dimension one and two, an exact price with thermal families over every
  number field (README 15.3(d), `exists_isExactPrice_isThermalFamily_of_finrank_le_two`).

Not statable at the pins: the anchors from a flat (README 7.2) and the arithmetic statements given
flats (README 15.1 and the statements (AP) and (BAP) of 15.2). Each takes as a hypothesis a flat, a
dual-test price of ArithmeticTensorPricesPartII §8.4 whose wire pseudometric is the Euclidean
distance. That carrier is not at the pins: a dual-test price is a function on placed tensors up to
relabelling subject to the transaction law, which quantifies over asymptotic spans defined by dual
tests at a precision and an entropy, and neither Mathlib, Tau Ceti nor that roadmap's own Lean file
defines these. The planar statement takes no flat as a hypothesis, the planar dual-test price of
ArithmeticTensorPricesPartII §8.4(d) supplying it, so it is stated. The other targets of the README
are not restated here.
-/

@[expose] public section

noncomputable section

namespace TauCetiRoadmap.ArithmeticTensorProductFormulaPartIII

open MeasureTheory Filter Topology Real
open scoped Classical RealInnerProductSpace Matrix

/-! ## Layer 1: coefficient fields, compatible prices and thermal families -/

section Tariffs

/-- ArithmeticTensorProductFormula §2.1 (restated): a tariff on a field `K`: an absolute value, a
flag "archimedean" and a scale `λ > 0`; with the flag off the absolute value is nonarchimedean. -/
structure Tariff (K : Type*) [Field K] where
  /-- The absolute value. -/
  abv : AbsoluteValue K ℝ
  /-- The flag "archimedean". -/
  arch : Bool
  /-- The scale `λ`. -/
  scale : ℝ
  /-- The scale is positive. -/
  scale_pos : 0 < scale
  /-- With the flag off, the absolute value is nonarchimedean. -/
  isNonarchimedean_of_arch_eq_false : arch = false → IsNonarchimedean abv

namespace Tariff

variable {K : Type*} [Field K] (C : Tariff K)

/-- ArithmeticTensorProductFormula §2.1 (restated): `c_C = λ/2` when the flag is on, `0`
otherwise. -/
def corr : ℝ :=
  if C.arch then C.scale / 2 else 0

/-- ArithmeticTensorProductFormula §2.1 (restated): `charge(r) = λ · ln r` for `r ≠ 0`, and `−∞`
at `r = 0`. -/
def charge (r : ℝ) : WithBot ℝ :=
  if r = 0 then ⊥ else ((C.scale * Real.log r : ℝ) : WithBot ℝ)

/-- ArithmeticTensorProductFormula §2.1 (restated): `‖x‖_C`, the `ℓ²` norm of the absolute values
when the flag is on and their maximum otherwise (`0` for the empty family). -/
def vecNorm {X : Type*} [Fintype X] (x : X → K) : ℝ :=
  if C.arch then √(∑ i, C.abv (x i) ^ 2) else ⨆ i, C.abv (x i)

/-- ArithmeticTensorProductFormula §2.1 (restated): `‖A‖_op = sup_x ‖A x‖_C / ‖x‖_C` (the term at
`x = 0` is `0`). -/
def opNorm {X Y : Type*} [Fintype X] [Fintype Y] (A : Matrix Y X K) : ℝ :=
  ⨆ x : X → K, C.vecNorm (A *ᵥ x) / C.vecNorm x

end Tariff

/-- ArithmeticTensorProductFormula §2.1 (restated): the cold tariff on `K`, with the trivial
absolute value, the flag off and scale `1`. -/
def coldTariff (K : Type*) [Field K] : Tariff K where
  abv := AbsoluteValue.trivial
  arch := false
  scale := 1
  scale_pos := one_pos
  isNonarchimedean_of_arch_eq_false := fun _ x y => by
    by_cases hxy : x + y = 0
    · simp [hxy]
    · by_cases hx : x = 0
      · subst hx; simp
      · simp [hxy, hx]

end Tariffs

section Layouts

variable {ι : Type*}

/-- ArithmeticTensorProductFormula §2.2 (restated): a family of equivalence relations on `X`, one
for each site, is a layout when it separates points and, for nonempty `X`, glues. -/
def IsLayout {X : Type*} (L : ι → Setoid X) : Prop :=
  (∀ x y, (∀ a, L a x y) → x = y) ∧ (Nonempty X → ∀ f : ι → X, ∃ x, ∀ a, L a x (f a))

/-- ArithmeticTensorProductFormula §2.2 (restated): the product of two families of data. -/
def prodData {X Y : Type*} (L : ι → Setoid X) (M : ι → Setoid Y) : ι → Setoid (X × Y) :=
  fun a => Setoid.comap Prod.fst (L a) ⊓ Setoid.comap Prod.snd (M a)

/-- ArithmeticTensorProductFormula §2.2 (restated): the atom `atom_a(X)`, equality at `a` and the
full relation elsewhere. -/
def atomData (a : ι) (X : Type*) : ι → Setoid X :=
  fun b => ⨅ _ : b = a, (⊥ : Setoid X)

/-- ArithmeticTensorProductFormula §2.2 (restated): a local matrix from `L` to `M`, a scalar times
a finite product of factors, the factor at a site reading only the data there. -/
def IsLocalMatrix {X Y K : Type*} [CommMonoid K] (L : ι → Setoid X) (M : ι → Setoid Y)
    (A : Matrix Y X K) : Prop :=
  ∃ (u : Finset ι) (c : K) (f : ι → Y → X → K),
    (∀ a y y' x x', M a y y' → L a x x' → f a y x = f a y' x') ∧
      ∀ y x, A y x = c * ∏ a ∈ u, f a y x

/-- ArithmeticTensorProductFormula §2.3 (restated): a block family on the finite set `u` of
sites: at every site of `u`, no two different members are nonzero at elements with the same data
there. -/
def IsBlockFamily {X I K : Type*} [Zero K] (L : ι → Setoid X) (u : Finset ι)
    (T : I → X → K) : Prop :=
  ∀ a ∈ u, ∀ i j x y, L a x y → T i x ≠ 0 → T j y ≠ 0 → i = j

/-- Moving data along a map of sites `f : I → J`: the site `b` sees what every point over `b`
sees (the full relation when no point lies over `b`). Translates and dilates of a layout on a
vector space are the moves along `(· + e)` and `(r • ·)`. -/
def mapData {I J X : Type*} (f : I → J) (L : I → Setoid X) : J → Setoid X :=
  fun b => ⨅ (a : I) (_ : f a = b), L a

/-- ArithmeticTensorProductFormula, Conventions (restated): the soft maximum
`soft_w(c) = w · ln Σ_i e^(c_i / w)` in `ℝ ∪ {−∞}` for `w > 0`, an entry `−∞` contributing nothing
and the value `−∞` when every entry is `−∞`; the maximum for `w ≤ 0`. -/
def soft {I : Type*} [Fintype I] (w : ℝ) (c : I → WithBot ℝ) : WithBot ℝ :=
  if 0 < w then
    if ∑ i, ((c i).map fun t => Real.exp (t / w)).unbotD 0 = 0 then ⊥
    else ((w * Real.log (∑ i, ((c i).map fun t => Real.exp (t / w)).unbotD 0) : ℝ) :
      WithBot ℝ)
  else Finset.univ.sup c

/-- ArithmeticTensorProductFormula §2.3 (restated): a candidate price, or a book, on the sites
`ι` over `K`: a value in `ℝ ∪ {−∞}` for every index type, every family of data on it and every
tensor. -/
abbrev PriceFn (K ι : Type*) : Type _ :=
  ∀ X : Type, (ι → Setoid X) → (X → K) → WithBot ℝ

/-- README 3.1: `p` obeys the rules at the tariff `C` on the sites `ι` at the width function `W`:
laws (1)–(4) and (6) of ArithmeticTensorProductFormula §2.3 at the layouts of finite index types,
all but the direct-sum law. -/
structure ObeysRules {K : Type*} [Field K] (C : Tariff K) (W : Finset ι → ℝ) (p : PriceFn K ι) :
    Prop where
  /-- The width function is nonnegative on nonempty sets. -/
  width_nonneg : ∀ u : Finset ι, u.Nonempty → 0 ≤ W u
  /-- The width function vanishes on single sites. -/
  width_singleton : ∀ a : ι, W {a} = 0
  /-- Law (1): the value `−∞` is taken exactly at the zero tensor. -/
  eq_bot_iff : ∀ (X : Type) [Fintype X] (L : ι → Setoid X), IsLayout L →
    ∀ T : X → K, p X L T = ⊥ ↔ T = 0
  /-- Law (2): additivity under tensor products. -/
  map_tmul : ∀ (X Y : Type) [Fintype X] [Fintype Y] (L : ι → Setoid X) (M : ι → Setoid Y),
    IsLayout L → IsLayout M → ∀ (T : X → K) (U : Y → K),
      p (X × Y) (prodData L M) (fun q => T q.1 * U q.2) = p X L T + p Y M U
  /-- Law (3): scaling by `c` adds `charge |c|`. -/
  map_smul : ∀ (X : Type) [Fintype X] (L : ι → Setoid X), IsLayout L → ∀ (c : K) (T : X → K),
    p X L (c • T) = C.charge (C.abv c) + p X L T
  /-- Law (4): a local matrix raises the value by at most the charge of its operator norm. -/
  map_local : ∀ (X Y : Type) [Fintype X] [Fintype Y] (L : ι → Setoid X) (M : ι → Setoid Y),
    IsLayout L → IsLayout M → ∀ A : Matrix Y X K, IsLocalMatrix L M A → ∀ T : X → K,
      p Y M (A *ᵥ T) ≤ p X L T + C.charge (C.opNorm A)
  /-- Law (6): moving a leg `X'` from the site `a` to the site `b`. -/
  move : ∀ (X X' : Type) [Fintype X] [Fintype X'] (L : ι → Setoid X), IsLayout L →
    ∀ (a b : ι) (T : X' × X → K),
      p (X' × X) (prodData (atomData b X') L) T ≤
        p (X' × X) (prodData (atomData a X') L) T +
          ((W {a, b} * Real.log (Fintype.card X') : ℝ) : WithBot ℝ)

/-- ArithmeticTensorProductFormula §2.3 (restated): a price at `C` on the sites `ι` at `W`: the
rules and the direct-sum law at width `W(u) + c_C` for block families on every nonempty finite
`u` containing the support. -/
structure IsPrice {K : Type*} [Field K] (C : Tariff K) (W : Finset ι → ℝ) (P : PriceFn K ι) :
    Prop extends ObeysRules C W P where
  /-- Law (5): the direct-sum law for block families. -/
  map_sum : ∀ (X I : Type) [Fintype X] [Fintype I] (L : ι → Setoid X), IsLayout L →
    ∀ u : Finset ι, u.Nonempty → (∀ a ∉ u, L a = ⊤) → ∀ T : I → X → K, IsBlockFamily L u T →
      P X L (∑ i, T i) = soft (W u + C.corr) (fun i => P X L (T i))

end Layouts

/-! ## Layer 3: books and the recognition of the direct-sum law -/

section Books

variable {K ι : Type} [Field K]

/-- README 3.1, `Crude(s, w)`: on layouts with support in `s`, a sum of a nonempty finite family
whose members are worth at most `c` is worth at most `c + w · ln |I|`. -/
def Crude (p : PriceFn K ι) (s : Finset ι) (w : ℝ) : Prop :=
  ∀ (X : Type) [Fintype X] (L : ι → Setoid X), IsLayout L → (∀ a ∉ s, L a = ⊤) →
    ∀ (I : Type) [Fintype I] [Nonempty I] (T : I → X → K) (c : WithBot ℝ),
      (∀ i, p X L (T i) ≤ c) →
        p X L (∑ i, T i) ≤ c + ((w * Real.log (Fintype.card I) : ℝ) : WithBot ℝ)

/-- README 3.1, `Fold(s, w)`: on layouts with support in `s`, a sum of a finite family is worth
at most the soft maximum at width `w` of its members. -/
def Fold (p : PriceFn K ι) (s : Finset ι) (w : ℝ) : Prop :=
  ∀ (X : Type) [Fintype X] (L : ι → Setoid X), IsLayout L → (∀ a ∉ s, L a = ⊤) →
    ∀ (I : Type) [Fintype I] (T : I → X → K),
      p X L (∑ i, T i) ≤ soft w (fun i => p X L (T i))

/-- README 3.1, `Split(s, w)`: equality in `Fold(s, w)` for block families on `s`. -/
def Split (p : PriceFn K ι) (s : Finset ι) (w : ℝ) : Prop :=
  ∀ (X : Type) [Fintype X] (L : ι → Setoid X), IsLayout L → (∀ a ∉ s, L a = ⊤) →
    ∀ (I : Type) [Fintype I] (T : I → X → K), IsBlockFamily L s T →
      p X L (∑ i, T i) = soft w (fun i => p X L (T i))

/-- README 3.1: the dense layout of `{0, 1}^s`, the site `a ∈ s` seeing the coordinate at `a`. -/
def labelData (s : Finset ι) : ι → Setoid (s → Fin 2) :=
  fun a => ⨅ h : a ∈ s, Setoid.ker fun x : s → Fin 2 => x ⟨a, h⟩

/-- README 3.1: the expansion of the label with two values seen at every point of `s`: `1` where
all coordinates agree and `0` elsewhere. -/
def sharedLabel (s : Finset ι) : (s → Fin 2) → K :=
  fun x => if ∀ a b, x a = x b then 1 else 0

/-- README 3.1: the shared-bit rate `ρ_p(s)`, the real value of the shared label on `s`, in units
of `ln 2`. -/
def rate (p : PriceFn K ι) (s : Finset ι) : ℝ :=
  (p (s → Fin 2) (labelData s) (sharedLabel s)).unbotD 0 / Real.log 2

/-- README 3.2(i), the recognition of the direct-sum law: let `p` obey the rules at a tariff `C`
on the sites `ι` at the width function `W`, and let `s` be a nonempty finite set of sites. If
`Crude(s, w)` holds for some `w`, then `p` splits block families on `s` at its shared-bit rate,
`Split(s, ρ_p(s))`, and folds at `Fold(s, ρ_p(s) + |s| · c_C)`. -/
theorem split_and_fold_of_crude (C : Tariff K) (W : Finset ι → ℝ) {p : PriceFn K ι}
    (hp : ObeysRules C W p) {s : Finset ι} (hs : s.Nonempty) {w : ℝ} (hw : Crude p s w) :
    Split p s (rate p s) ∧ Fold p s (rate p s + s.card * C.corr) := by
  sorry

end Books

/-! ## Layer 8: a common eigenvector lemma -/

section Eigenvector

/-- README 8.1: `q` is `p`-dominated when every inequality `a · p(x z) ≤ Σ_i b_i · p(y_i z)`
valid for all `z ∈ M` gives `a · q(x) ≤ Σ_i b_i · q(y_i)`, for finite families of real
coefficients. -/
def IsDominated {M : Type*} [CommMonoid M] (p q : M → ℝ) : Prop :=
  ∀ (I : Type) [Fintype I] (a : ℝ) (b : I → ℝ) (x : M) (y : I → M),
    (∀ z, a * p (x * z) ≤ ∑ i, b i * p (y i * z)) → a * q x ≤ ∑ i, b i * q (y i)

/-- README 8.1, the common eigenvector lemma: let `M` be a commutative monoid and `p : M → [0, ∞)`
with `p(1) = 1` such that for every `x` some `C_x` has `p(x y) ≤ C_x · p(y)` for all `y`. Then for
every `x₀ ∈ M` there is a `p`-dominated monoid homomorphism `q : M → (ℝ, ·)` such that
`p(x₀ ^ n) < b ^ n` for all large `n` whenever `b > q(x₀)`. -/
theorem exists_isDominated_monoidHom {M : Type*} [CommMonoid M] (p : M → ℝ)
    (hp : ∀ x, 0 ≤ p x) (hp₁ : p 1 = 1) (hgrowth : ∀ x, ∃ C : ℝ, ∀ y, p (x * y) ≤ C * p y)
    (x₀ : M) :
    ∃ q : M →* ℝ, IsDominated p q ∧ ∀ b : ℝ, q x₀ < b → ∀ᶠ n : ℕ in atTop, p (x₀ ^ n) < b ^ n := by
  sorry

end Eigenvector

/-! ## Layers 1, 4 and 14: places, anchors and thermal families -/

section Width

/-- ArithmeticTensorProductFormula §1.1 (restated): the Gaussian width
`w(S) = √(2π) · ∫ max_(x ∈ S) ⟪g, x⟫ dγ_E(g)` of a finite set `S` in a finite-dimensional real
inner product space with its Borel σ-algebra, and `w(∅) = 0`. -/
def width {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
    [MeasurableSpace E] [BorelSpace E] (S : Finset E) : ℝ :=
  if h : S.Nonempty then
    √(2 * π) * ∫ g, S.sup' h (fun x => ⟪g, x⟫) ∂(ProbabilityTheory.stdGaussian E)
  else 0

/-- ArithmeticTensorProductFormula §2.3 (restated): an exact price on `E` over `K`, a price at the
cold tariff on `E` at the Gaussian width that is positively homogeneous and translation
invariant. -/
structure IsExactPrice {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E] {K : Type} [Field K]
    (H : PriceFn K E) : Prop where
  /-- A Euclidean price at the cold tariff. -/
  isPrice : IsPrice (coldTariff K) width H
  /-- Homogeneity: dilating the layout by `r > 0` multiplies the value by `r`. -/
  dilate : ∀ (X : Type) [Fintype X] (L : E → Setoid X), IsLayout L → ∀ r : ℝ, 0 < r →
    ∀ T : X → K, H X (mapData (fun a : E => r • a) L) T = (H X L T).map (r * ·)
  /-- Translation invariance. -/
  translate : ∀ (X : Type) [Fintype X] (L : E → Setoid X), IsLayout L → ∀ (e : E) (T : X → K),
    H X (mapData (· + e) L) T = H X L T

end Width

section Places

open TauCeti.GlobalNumberFields NumberField

variable {K : Type} [Field K] [NumberField K]

/-- README, Conventions: the absolute value `|·|_v` at a place `v` of a number field, extending
the usual absolute value of `ℝ` or of `ℚ_p`: at a finite place the local-degree root of Mathlib's
finite place, at an infinite place the infinite place itself. -/
def placeAbv : Place K → AbsoluteValue K ℝ
  | .inl v => (FinitePlace.mk v).relativeAbsValue ℚ
  | .inr w => w.1

/-- README, Conventions: the weight `n_v = [K_v : ℚ_p] / [K : ℚ]` of a place (`ℚ_∞ = ℝ`). -/
def weight : Place K → ℝ
  | .inl v => ((FinitePlace.mk v).localDegree ℚ : ℝ) / Module.finrank ℚ K
  | .inr w => (w.mult : ℝ) / Module.finrank ℚ K

/-- README, Conventions: `‖T‖_v`, the Euclidean norm of the entries under an embedding inducing
`v` at an infinite place, and the largest `|T_x|_v` at a finite place. -/
def tensorNorm (v : Place K) {X : Type*} [Fintype X] (T : X → K) : ℝ :=
  match v with
  | .inl _ => ⨆ x, placeAbv v (T x)
  | .inr _ => √(∑ x, placeAbv v (T x) ^ 2)

/-- README 4.1: the `n`-th power `L^n` of the data `L`, on `X^n`. -/
def powData {ι X : Type*} (L : ι → Setoid X) (n : ℕ) : ι → Setoid (Fin n → X) :=
  fun a => ⨅ i : Fin n, Setoid.comap (fun x : Fin n → X => x i) (L a)

/-- README 4.1, the adelic height inequality of a function `Q` of tensors over `K` on layouts:
for every layout `L` of a finite `X`, every nonzero integral `T`, every finite set `s` of places
containing the infinite ones, all reals `a_v` and every `δ > 0`, if for infinitely many `n` every
`v ∈ s` has a tensor `Z` on `L^n` with `Q(L^n, Z) ≤ n · (Q(L, T) − δ)` and
`‖T^⊗n − Z‖_v ≤ e^(n a_v)`, then `Σ_(v ∈ s) n_v · a_v ≥ 0`. -/
def HasAdelicHeightInequality {ι : Type*} (Q : PriceFn K ι) : Prop :=
  ∀ (X : Type) [Fintype X] (L : ι → Setoid X), IsLayout L → ∀ T : X → K, T ≠ 0 →
    (∀ x, IsIntegral ℤ (T x)) → ∀ s : Finset (Place K), (∀ w : InfinitePlace K, .inr w ∈ s) →
      ∀ (a : Place K → ℝ) (δ : ℝ), 0 < δ →
        (∃ᶠ n : ℕ in atTop, ∀ v ∈ s, ∃ Z : (Fin n → X) → K,
          Q (Fin n → X) (powData L n) Z + ((n * δ : ℝ) : WithBot ℝ) ≤ n • Q X L T ∧
            tensorNorm v (fun x => (∏ i, T (x i)) - Z x) ≤ Real.exp (n * a v)) →
        0 ≤ ∑ v ∈ s, weight v * a v

/-- README 4.2: an anchor, an exact price `H` on `E` over the number field `K` that is subadditive
in the placement and has the adelic height inequality. -/
structure IsAnchor {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E] (H : PriceFn K E) : Prop
    extends IsExactPrice H where
  /-- Subadditivity: for a layout `L` on a set `I` and maps `f, g : I → E`,
  `H°((f + g)_* L, T) ≤ H°(f_* L, T) + H°(g_* L, T)`. -/
  subadd : ∀ (I X : Type) [Fintype X] (L : I → Setoid X), IsLayout L → ∀ (T : X → K)
    (f g : I → E), (H X (mapData (f + g) L) T).unbotD 0 ≤
      (H X (mapData f L) T).unbotD 0 + (H X (mapData g L) T).unbotD 0
  /-- The adelic height inequality. -/
  height : HasAdelicHeightInequality H

/-- README 1.1: a coefficient field at the place `v` of `K`: a nontrivially normed field `F` with a
ring map `K → F` such that `‖ι x‖ = |x|_v`, ultrametric unless `v` is infinite. -/
structure CoeffField (K : Type) [Field K] [NumberField K] (v : Place K) where
  /-- The field. -/
  F : Type
  /-- Its norm. -/
  [instField : NontriviallyNormedField F]
  /-- The ring map `ι : K → F`. -/
  emb : K →+* F
  /-- `ι` carries `|·|_v` to the norm. -/
  norm_emb : ∀ x, ‖emb x‖ = placeAbv v x
  /-- `F` is ultrametric when `v` is finite. -/
  isUltrametric : v.isLeft = true → IsUltrametricDist F

attribute [instance] CoeffField.instField

/-- README 1.1: the tariff `C_t` of a coefficient field at the temperature `t > 0`: the norm of
`F`, the flag on exactly when `v` is infinite, and scale `t`. -/
def CoeffField.tariff {v : Place K} (k : CoeffField K v) (t : ℝ) (ht : 0 < t) : Tariff k.F where
  abv := IsAbsoluteValue.toAbsoluteValue (norm : k.F → ℝ)
  arch := v.isRight
  scale := t
  scale_pos := ht
  isNonarchimedean_of_arch_eq_false h := by
    have : IsUltrametricDist k.F := k.isUltrametric (by cases v <;> simp_all)
    exact IsUltrametricDist.isNonarchimedean_norm

/-- README 1.1: a family of coefficient fields, one at every place of `K`. -/
abbrev CoeffFamily (K : Type) [Field K] [NumberField K] : Type 1 :=
  ∀ v : Place K, CoeffField K v

/-- README 1.1: a family of coefficient fields is dense at infinity when `ι_v` has dense range at
every infinite place. -/
def CoeffFamily.DenseAtInfinity (k : CoeffFamily K) : Prop :=
  ∀ w : InfinitePlace K, DenseRange (k (.inr w)).emb

/-- README 1.3 and ArithmeticTensorProductFormula §2.3: the space of prices at `C` on the sites
`ι` at `W`, each recorded by its values at the layouts of finite index types (the value `−∞`
elsewhere), with the topology of pointwise convergence of the real values. -/
def PriceSpace {F ι : Type} [Field F] (C : Tariff F) (W : Finset ι → ℝ) : Type 1 :=
  {P : PriceFn F ι // IsPrice C W P ∧
    ∀ (X : Type) (L : ι → Setoid X) (T : X → F), ¬ (Finite X ∧ IsLayout L) → P X L T = ⊥}

instance {F ι : Type} [Field F] (C : Tariff F) (W : Finset ι → ℝ) :
    TopologicalSpace (PriceSpace C W) :=
  TopologicalSpace.induced (fun P X L T => (P.1 X L T).unbotD 0) inferInstance

instance {F ι : Type} [Field F] (C : Tariff F) (W : Finset ι → ℝ) :
    MeasurableSpace (PriceSpace C W) :=
  borel _

instance {F ι : Type} [Field F] (C : Tariff F) (W : Finset ι → ℝ) :
    BorelSpace (PriceSpace C W) :=
  ⟨rfl⟩

/-- README 1.2(b): the matrix `A` from `L` to `M` costs at most `a` for `Q` when
`Q(M × N, (A ⊗ 1) T) ≤ Q(L × N, T) + a` for every layout `N` of a finite `Z` and every tensor
`T` on `L × N`. -/
def CostsAtMost {F ι : Type} [Field F] (Q : PriceFn F ι) {X Y : Type} [Fintype X]
    (L : ι → Setoid X) (M : ι → Setoid Y) (A : Matrix Y X F) (a : WithBot ℝ) : Prop :=
  ∀ (Z : Type) [Fintype Z] (N : ι → Setoid Z), IsLayout N → ∀ T : X × Z → F,
    Q (Y × Z) (prodData M N) (Matrix.kroneckerMap (· * ·) A (1 : Matrix Z Z F) *ᵥ T) ≤
      Q (X × Z) (prodData L N) T + a

/-- README 1.2(c): a price `P` on `E` at the tariff `C_t` of a coefficient field `(F, ι)` at `v` is
compatible with `H`: `T ↦ exp P(L, T)` is continuous, `P(L, ι ∘ T) ≤ H(L, T) + t · ln ‖T‖_v` for
`T` over `K`, and a matrix that costs at most `a` for `H` costs at most `a + t · ln ‖ι(A)‖_op`
for `P`. -/
structure IsCompatible {E : Type} {v : Place K} (H : PriceFn K E) (k : CoeffField K v) (t : ℝ)
    (ht : 0 < t) (P : PriceFn k.F E) : Prop where
  /-- Continuity of `exp P` in the coefficients. -/
  continuous_exp : ∀ (X : Type) [Fintype X] (L : E → Setoid X), IsLayout L →
    Continuous fun T : X → k.F => ((P X L T).map Real.exp).unbotD 0
  /-- The upper bound. -/
  le_add_charge : ∀ (X : Type) [Fintype X] (L : E → Setoid X), IsLayout L → ∀ T : X → K,
    P X L (k.emb ∘ T) ≤ H X L T + (k.tariff t ht).charge (tensorNorm v T)
  /-- The inherited cost. -/
  inherit : ∀ (X Y : Type) [Fintype X] [Fintype Y] (L : E → Setoid X) (M : E → Setoid Y),
    IsLayout L → IsLayout M → ∀ (A : Matrix Y X K) (a : WithBot ℝ), CostsAtMost H L M A a →
      CostsAtMost P L M (A.map k.emb)
        (a + (k.tariff t ht).charge ((k.tariff t ht).opNorm (A.map k.emb)))

/-- README 1.3(d): a thermal family for `(H, k, t)`: for every place `v` a Borel measure `μ_v` on
the space of prices on `E` at the tariff of `k_v` at `t` that is a regular probability, carried
by prices compatible with `H`, preserved by the translations of the placements, with integrable
real values, and such that for every nonzero `T` over `K` the family
`v ↦ n_v · (∫ P°(L, ι_v ∘ T) dμ_v − H°(L, T))` is summable with sum `≥ 0`. -/
structure IsThermalFamily {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E] (H : PriceFn K E)
    (k : CoeffFamily K) (t : ℝ) (ht : 0 < t)
    (μ : ∀ v : Place K, Measure (PriceSpace ((k v).tariff t ht) (width (E := E)))) : Prop where
  /-- Each `μ_v` is a probability. -/
  isProbabilityMeasure : ∀ v, IsProbabilityMeasure (μ v)
  /-- Each `μ_v` is regular. -/
  regular : ∀ v, (μ v).Regular
  /-- Every price in the support of `μ_v` is compatible with `H`. -/
  compatible : ∀ v, ∀ P ∈ (μ v).support, IsCompatible H (k v) t ht P.1
  /-- Stationarity: the translation by `e` is a continuous map of prices preserving `μ_v`. -/
  stationary : ∀ (v : Place K) (e : E), ∃ τ : PriceSpace ((k v).tariff t ht) (width (E := E)) →
      PriceSpace ((k v).tariff t ht) (width (E := E)),
    Continuous τ ∧ (∀ P X L T, (τ P).1 X L T = P.1 X (mapData (· + e) L) T) ∧
      (μ v).map τ = μ v
  /-- The real values are integrable. -/
  integrable : ∀ (v : Place K) (X : Type) [Fintype X] (L : E → Setoid X), IsLayout L →
    ∀ T : X → (k v).F, Integrable (fun P => (P.1 X L T).unbotD 0) (μ v)
  /-- The product inequality. -/
  product : ∀ (X : Type) [Fintype X] (L : E → Setoid X), IsLayout L → ∀ T : X → K, T ≠ 0 →
    ∃ S : ℝ, 0 ≤ S ∧ HasSum (fun v => weight v *
      ((∫ P, (P.1 X L ((k v).emb ∘ T)).unbotD 0 ∂(μ v)) - (H X L T).unbotD 0)) S

/-- README 14.1, thermal families from an anchor: let `K` be a number field, `E` a
finite-dimensional real inner product space, `H` an exact price on `E` over `K` that is an anchor,
`k` a family of coefficient fields dense at infinity and `t > 0`. Then a thermal family for
`(H, k, t)` exists. -/
theorem exists_isThermalFamily {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E] {H : PriceFn K E}
    (hH : IsAnchor H) (k : CoeffFamily K) (hk : k.DenseAtInfinity) {t : ℝ} (ht : 0 < t) :
    ∃ μ, IsThermalFamily H k t ht μ := by
  sorry

/-! ## Layer 15: the arithmetic statements given flats -/

/-- README 15.3(d), the plane: let `K` be a number field and `E` a real inner product space of
dimension one or two. Then there is an exact price `H` on `E` over `K` such that for every family
`k` of coefficient fields dense at infinity and every `t > 0` a thermal family for `(H, k, t)`
exists. The flat is the dual-test price on `ℝ²` over `ℚ` with Euclidean wire pseudometric of
ArithmeticTensorPricesPartII §8.4(d), pulled back to `E`; the anchor of README 7.2 and the thermal
families of README 14.1 do the rest. For a totally complex `K` and `E = ℝ²`, the ℂ-family is
dense at infinity, which gives the statement (AP) at `d = 2`, the setting of ACT Theorem A.1. -/
theorem exists_isExactPrice_isThermalFamily_of_finrank_le_two {E : Type} [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]
    (hE₁ : 1 ≤ Module.finrank ℝ E) (hE₂ : Module.finrank ℝ E ≤ 2) :
    ∃ H : PriceFn K E, IsExactPrice H ∧
      ∀ k : CoeffFamily K, k.DenseAtInfinity → ∀ (t : ℝ) (ht : 0 < t),
        ∃ μ, IsThermalFamily H k t ht μ := by
  sorry

end Places

end TauCetiRoadmap.ArithmeticTensorProductFormulaPartIII
