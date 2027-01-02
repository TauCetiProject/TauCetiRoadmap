module

public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.SpecialFunctions.Log.Base
public import Mathlib.MeasureTheory.Measure.Support
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Probability.Distributions.Gaussian.Multivariate
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.Topology.Algebra.Valued.NormedValued
public import TauCeti.LinearAlgebra.CoordTensor.Basic
public import TauCeti.NumberTheory.NumberField.Global.Places.Basic
public import TauCeti.NumberTheory.NumberField.PlacesOver.Ramification
public import TauCeti.NumberTheory.NumberField.PlacesOver.Relative

/-!
# Arithmetic tensor product formula, part IX: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems that are statable against the pinned Mathlib and Tau Ceti, each with `sorry`, with the
definitions they need.

As in ArithmeticTensorProductFormula and ArithmeticTensorProductFormulaPartIII, the data of a type
`X` on a type `ι` of sites is a family `ι → Setoid X`, and a candidate price (`PriceFn`) gives a
value in `ℝ ∪ {−∞}` to every type `X`, every family of data on it and every tensor `T : X → K`.
Tariffs, layouts, prices, exact prices, views, scores, scored prices, hub prices, volumes per row,
generators, tilings, the unit and laws restate ArithmeticTensorProductFormula §§1.1, 2.1–2.3,
3.1–3.3, 5.1, 5.3 and 5.4(c); a generator is recorded by its columns, view, score and matrix
(`Generator`), with the conditions on the view and the score in `Generator.IsGenerator`.
Coefficient fields, compatible prices, the space of prices and thermal families restate
ArithmeticTensorProductFormulaPartIII §§1.1–1.3, and local prices ArithmeticTensorPrices
§§8.1–8.4. A roadmap file cannot import another roadmap's.

Stated here:

* the arithmetic statement without hypothesis, for every number field and every `E` with
  `dim E ≥ 1` (README 3.1, `exists_isExactPrice_forall_isThermalFamily`);
* the dilation of a local price on a Euclidean space and its limits at both ends (README 4.1,
  `IsLocalPrice.convexOn_dilate`, `IsLocalPrice.exists_nearLimit`,
  `IsLocalPrice.exists_farLimit`);
* the lower and upper reductions and the reductions along every residue datum (README 4.4,
  `exists_isLowerReduction`, `exists_isUpperReduction`, `exists_isReductionAlong`);
* the strip for one price with a backing (README 5.3,
  `satisfiesStrip_totalVolume_of_hasBacking`);
* good laws from backings and the strip theorem: every law on the site space at a
  nonarchimedean tariff is good (README 5.4(d) and (e)(i), `Law.isGood_of_hasBacking`,
  `Law.isGood_of_arch_eq_false`).

Not statable at the pins:

* the diagonal step (README 1.5) and the induction step (README 2.1): Feedback, Speed and Trip
  of ArithmeticTensorProductFormulaPartIV §§6.4, 7.3 and 7.4 rest on taggable workers, plans,
  prepared networks and fast functions, defined through gate counts of maps between encoded types,
  that is derivations over the binary Boolean basis (BooleanCircuitsAndBitArithmetic §1.5);
  neither Mathlib nor the pinned Tau Ceti has Boolean circuits or derivations, and the induction
  is about flats;
* flats over `ℚ` in every dimension (README 2.2(c)) and flats on every real inner product space
  over every field of characteristic `0` (README 2.3): a flat is a dual-test price of
  ArithmeticTensorPricesPartII §8.4 whose wire pseudometric is the distance, a function on placed
  tensors up to relabelling subject to a transaction law that quantifies over asymptotic spans
  defined by dual tests, and neither Mathlib, Tau Ceti nor that roadmap's own Lean file defines
  these.

The statements (AP) and (BAP) of README 3.1 are the cases of
`exists_isExactPrice_forall_isThermalFamily` at the ℂ-family and the extended family of a totally
complex field; neither family is a declaration at the pins, and they are not restated. The other
targets of the README (among them the volume rules at every tariff of 5.1, the volume inequality
of 6.2 and the systems of Layer 7) are not restated here.
-/

@[expose] public section

noncomputable section

namespace TauCetiRoadmap.ArithmeticTensorProductFormulaPartIX

open MeasureTheory Filter Topology Real TauCeti
open scoped Classical RealInnerProductSpace Matrix

/-! ## Conventions: tariffs, layouts, prices, scored prices, volumes and laws -/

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
for each site (the data at that site), is a layout when it separates points and, for nonempty
`X`, glues. -/
def IsLayout {X : Type*} (L : ι → Setoid X) : Prop :=
  (∀ x y, (∀ a, L a x y) → x = y) ∧ (Nonempty X → ∀ f : ι → X, ∃ x, ∀ a, L a x (f a))

/-- ArithmeticTensorProductFormula §2.2 (restated): the product of two families of data: a site
sees a pair when it sees both coordinates. -/
def prodData {X Y : Type*} (L : ι → Setoid X) (M : ι → Setoid Y) : ι → Setoid (X × Y) :=
  fun a => Setoid.comap Prod.fst (L a) ⊓ Setoid.comap Prod.snd (M a)

/-- ArithmeticTensorProductFormula §2.2 (restated): the atom `atom_a(X)`, equality at `a` and the
full relation elsewhere. -/
def atomData (a : ι) (X : Type*) : ι → Setoid X :=
  fun b => ⨅ _ : b = a, (⊥ : Setoid X)

/-- ArithmeticTensorProductFormula §3.1 (restated): the push-forward of data along a map `f` of
sites: the site `b` sees what every site over `b` sees (the full relation when no site lies over
`b`). Translates and dilates of data on a vector space are the push-forwards along `(· + e)` and
`(a • ·)`. -/
def mapData {I J X : Type*} (f : I → J) (L : I → Setoid X) : J → Setoid X :=
  fun b => ⨅ (a : I) (_ : f a = b), L a

/-- ArithmeticTensorProductFormula §3.1 (restated): the `n`-th power of the data, on `Fin n → X`:
a site sees a word when it sees each letter. -/
def powData {X : Type*} (V : ι → Setoid X) (n : ℕ) : ι → Setoid (Fin n → X) :=
  fun a => ⨅ i : Fin n, Setoid.comap (fun x : Fin n → X => x i) (V a)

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

/-- ArithmeticTensorProductFormula, Conventions (restated): the soft maximum
`soft_w(c) = w · ln Σ_i e^(c_i / w)` in `ℝ ∪ {−∞}` for `w > 0`, an entry `−∞` contributing nothing
and the value `−∞` when every entry is `−∞`; the maximum for `w ≤ 0`. -/
def soft {I : Type*} [Fintype I] (w : ℝ) (c : I → WithBot ℝ) : WithBot ℝ :=
  if 0 < w then
    if ∑ i, ((c i).map fun t => Real.exp (t / w)).unbotD 0 = 0 then ⊥
    else ((w * Real.log (∑ i, ((c i).map fun t => Real.exp (t / w)).unbotD 0) : ℝ) :
      WithBot ℝ)
  else Finset.univ.sup c

/-- ArithmeticTensorProductFormula §2.3 (restated): a candidate price on the sites `ι` over `K`:
a value in `ℝ ∪ {−∞}` for every index type, every family of data on it and every tensor. -/
abbrev PriceFn (K ι : Type*) : Type _ :=
  ∀ X : Type, (ι → Setoid X) → (X → K) → WithBot ℝ

/-- ArithmeticTensorProductFormula §2.3 (restated): `P` is a price at the tariff `C` on the sites
`ι` at the width function `W`: on layouts of finite index types it is `−∞` exactly at the zero
tensor, additive under products, moves by `charge|c|` under scaling by `c`, rises by at most
`charge‖A‖_op` under a local matrix `A`, satisfies the direct-sum law at width `W(u) + c_C` for
block families on every nonempty finite `u` containing the support, and rises by at most
`W({a, b}) · ln |X'|` when a leg `X'` moves from `a` to `b`. -/
structure IsPrice {K : Type*} [Field K] (C : Tariff K) (W : Finset ι → ℝ) (P : PriceFn K ι) :
    Prop where
  /-- The width function is nonnegative on nonempty sets. -/
  width_nonneg : ∀ u : Finset ι, u.Nonempty → 0 ≤ W u
  /-- The width function vanishes on single sites. -/
  width_singleton : ∀ a : ι, W {a} = 0
  /-- Law (1): the value `−∞` is taken exactly at the zero tensor. -/
  eq_bot_iff : ∀ (X : Type) [Fintype X] (L : ι → Setoid X), IsLayout L →
    ∀ T : X → K, P X L T = ⊥ ↔ T = 0
  /-- Law (2): additivity under tensor products. -/
  map_tmul : ∀ (X Y : Type) [Fintype X] [Fintype Y] (L : ι → Setoid X) (M : ι → Setoid Y),
    IsLayout L → IsLayout M → ∀ (T : X → K) (U : Y → K),
      P (X × Y) (prodData L M) (fun p => T p.1 * U p.2) = P X L T + P Y M U
  /-- Law (3): scaling by `c` adds `charge |c|`. -/
  map_smul : ∀ (X : Type) [Fintype X] (L : ι → Setoid X), IsLayout L → ∀ (c : K) (T : X → K),
    P X L (c • T) = C.charge (C.abv c) + P X L T
  /-- Law (4): a local matrix raises the price by at most the charge of its operator norm. -/
  map_local : ∀ (X Y : Type) [Fintype X] [Fintype Y] (L : ι → Setoid X) (M : ι → Setoid Y),
    IsLayout L → IsLayout M → ∀ A : Matrix Y X K, IsLocalMatrix L M A → ∀ T : X → K,
      P Y M (A *ᵥ T) ≤ P X L T + C.charge (C.opNorm A)
  /-- Law (5): the direct-sum law for block families. -/
  map_sum : ∀ (X I : Type) [Fintype X] [Fintype I] (L : ι → Setoid X), IsLayout L →
    ∀ u : Finset ι, u.Nonempty → (∀ a ∉ u, L a = ⊤) → ∀ T : I → X → K, IsBlockFamily L u T →
      P X L (∑ i, T i) = soft (W u + C.corr) (fun i => P X L (T i))
  /-- Law (6): moving a leg `X'` from the site `a` to the site `b`. -/
  move : ∀ (X X' : Type) [Fintype X] [Fintype X'] (L : ι → Setoid X), IsLayout L →
    ∀ (a b : ι) (T : X' × X → K),
      P (X' × X) (prodData (atomData b X') L) T ≤
        P (X' × X) (prodData (atomData a X') L) T +
          ((W {a, b} * Real.log (Fintype.card X') : ℝ) : WithBot ℝ)

end Layouts

section Width

/-- ArithmeticTensorProductFormula §1.1 (restated): the Gaussian width
`w(S) = √(2π) · ∫ max_(x ∈ S) ⟪g, x⟫ dγ_E(g)` of a finite set `S` in a finite-dimensional real
inner product space with its Borel σ-algebra, and `w(∅) = 0`; on `E` it is the first intrinsic
volume `V₁` (ArithmeticTensorProductFormula §1.3). -/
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

section ScoredPrices

variable {K : Type} [Field K] {ι X : Type}

/-- ArithmeticTensorProductFormula §3.1 (restated): a view separates when two elements seen
alike at every site are equal. -/
def IsSeparating (V : ι → Setoid X) : Prop :=
  ∀ x y, (∀ a, V a x y) → x = y

/-- ArithmeticTensorProductFormula §3.1 (restated): a view has finite support when only finitely
many sites see something. -/
def HasFiniteSupport (V : ι → Setoid X) : Prop :=
  {a | V a ≠ ⊤}.Finite

/-- ArithmeticTensorProductFormula §3.2 (restated): a score for the view `V`, a real function of
the form `c + Σ_(a ∈ u) s_a` with `u` finite and each `s_a` constant on the classes of `V a`. -/
def IsScore (V : ι → Setoid X) (s : X → ℝ) : Prop :=
  ∃ (c : ℝ) (u : Finset ι) (f : ι → X → ℝ), (∀ a ∈ u, ∀ x y, V a x y → f a x = f a y) ∧
    ∀ x, s x = c + ∑ a ∈ u, f a x

/-- ArithmeticTensorProductFormula §3.2 (restated): a box for the data `V`: a set `B` containing
every element that is matched, at each site separately, by some element of `B`. -/
def IsBox (V : ι → Setoid X) (B : Set X) : Prop :=
  ∀ x, (∀ a, ∃ y ∈ B, V a x y) → x ∈ B

/-- ArithmeticTensorProductFormula §3.2 (restated): the tuples of classes of the data `V`, one
class at each site. -/
abbrev ClassTuple (V : ι → Setoid X) : Type :=
  ∀ a, Quotient (V a)

/-- ArithmeticTensorProductFormula §3.2 (restated): the dense layout on the tuples of classes: a
site sees its own coordinate. -/
def denseData (V : ι → Setoid X) : ι → Setoid (ClassTuple V) :=
  fun a => Setoid.ker fun t : ClassTuple V => t a

/-- ArithmeticTensorProductFormula §3.2 (restated): the expansion `T̃(t) = Σ_(τ(x) = t) T(x)` of a
tensor on `X` to the tuples of classes, `τ(x)` being the tuple of classes of `x`. -/
def expand (V : ι → Setoid X) (T : X → K) : ClassTuple V → K :=
  fun t => ∑ᶠ x : {x : X // (fun a => Quotient.mk (V a) x) = t}, T x

/-- ArithmeticTensorProductFormula §3.2 (restated): the unscored price `P(V, T)`, the price of
the expansion on the dense layout. -/
def viewPrice (P : PriceFn K ι) (V : ι → Setoid X) (T : X → K) : WithBot ℝ :=
  P (ClassTuple V) (denseData V) (expand V T)

/-- ArithmeticTensorProductFormula §3.3 (restated): the real value `P°(V, s; T)` of the scored
price: the supremum of `(P(V^n, 1_B · T^⊗n) + b) / n` over `n ≥ 1`, boxes `B` of `V^n` and reals
`b` equal to the total score `Σ_i s(x_i)` at every `x ∈ B` with `T^⊗n(x) ≠ 0`, the members of value
`−∞` omitted; `0` when no member is real or the real members are unbounded. -/
def scoredPriceReal (P : PriceFn K ι) (V : ι → Setoid X) (s : X → ℝ) (T : X → K) : ℝ :=
  sSup {y : ℝ | ∃ n : ℕ, 0 < n ∧ ∃ B : Set (Fin n → X), IsBox (powData V n) B ∧ ∃ b : ℝ,
    (∀ x ∈ B, ∏ i, T (x i) ≠ 0 → ∑ i, s (x i) = b) ∧
    ∃ p : ℝ, viewPrice P (powData V n) (B.indicator fun x => ∏ i, T (x i)) = p ∧
      y = (p + b) / n}

end ScoredPrices

section Volume

/-- ArithmeticTensorProductFormula, Conventions (restated): the site space `ℝ × ℝ²`;
coordinate `0` is the hub axis. -/
abbrev Site : Type := EuclideanSpace ℝ (Fin 3)

/-- ArithmeticTensorProductFormula, Conventions (restated): the transverse plane `ℝ²`. -/
abbrev Plane : Type := EuclideanSpace ℝ (Fin 2)

/-- ArithmeticTensorProductFormula, Conventions (restated): the hub `hub(J) = (J, 0)`. -/
def hub (J : ℝ) : Site :=
  !₂[J, 0, 0]

/-- ArithmeticTensorProductFormula, Conventions (restated): the cloud point
`cloud_r(a) = (0, r · a)`. -/
def cloud (r : ℝ) (a : Plane) : Site :=
  !₂[0, r * a 0, r * a 1]

variable {K : Type} [Field K] {R X : Type}

/-- ArithmeticTensorProductFormula §5.3 (restated): the data of the hub view
`V_J = atom_(hub J)(R) × (cloud_r)_* V` on `R × X`. -/
def hubData (r J : ℝ) (R : Type) (V : Plane → Setoid X) : Site → Setoid (R × X) :=
  prodData (atomData (hub J) R) (mapData (cloud r) V)

/-- ArithmeticTensorProductFormula §5.3 (restated): the real hub price
`hub°_P(r, g, J) = P°(V_J, s ∘ pr₂; T)` of the generator with column data `V`, score `s` and
matrix `T`. -/
def hubPrice (P : PriceFn K Site) (r : ℝ) (V : Plane → Setoid X) (s : X → ℝ)
    (T : Matrix R X K) (J : ℝ) : ℝ :=
  scoredPriceReal P (hubData r J R V) (fun p => s p.2) (fun p => T p.1 p.2)

/-- ArithmeticTensorProductFormula §5.3 (restated): the volume per row
`v_P(r, g) = lim_(J → ∞) (hub°_P(r, g, J) − (J + c_C) · ln |R|)` (Mathlib's `limUnder`, an
arbitrary real when there is no limit), and `0` for empty `R`. -/
def volumePerRow [Fintype R] (C : Tariff K) (P : PriceFn K Site) (r : ℝ)
    (V : Plane → Setoid X) (s : X → ℝ) (T : Matrix R X K) : ℝ :=
  if IsEmpty R then 0
  else limUnder atTop fun J : ℝ =>
    hubPrice P r V s T J - (J + C.corr) * Real.log (Fintype.card R)

end Volume

section Generators

/-- ArithmeticTensorProductFormula §5.1 (restated): the data of a generator over `K` with rows
`R`: a finite set of columns with a view on the plane, a score and a matrix `K^(R × X)`. The
conditions on the view and the score are `Generator.IsGenerator`. -/
structure Generator (K R : Type) where
  /-- The columns. -/
  X : Type
  /-- The columns are finite. -/
  [instFintype : Fintype X]
  /-- The view of the columns on the plane. -/
  view : Plane → Setoid X
  /-- The score. -/
  score : X → ℝ
  /-- The matrix. -/
  mat : Matrix R X K

attribute [instance] Generator.instFintype

namespace Generator

variable {K K' R D : Type}

/-- ArithmeticTensorProductFormula §5.1 (restated): a generator: its view separates and has
finite support, and its score is a score for the view. -/
def IsGenerator (g : Generator K R) : Prop :=
  IsSeparating g.view ∧ HasFiniteSupport g.view ∧ IsScore g.view g.score

/-- ArithmeticTensorProductFormula §5.1 (restated): a full generator, one whose rows are linearly
independent. -/
def IsFull [Field K] (g : Generator K R) : Prop :=
  g.IsGenerator ∧ LinearIndependent K fun i => g.mat i

/-- ArithmeticTensorProductFormula §5.1 (restated): `g` is confined to the finite set `s₀` of the
plane when the support of its view lies in `{0} ∪ s₀`. -/
def ConfinedTo (g : Generator K R) (s₀ : Finset Plane) : Prop :=
  {a | g.view a ≠ ⊤} ⊆ insert 0 (s₀ : Set Plane)

/-- ArithmeticTensorProductFormula §5.4(c) (restated): `g` is tiled by `k` when some `b` from the
columns to a set of `k` elements has fibres that realise every choice of the data of their members
at the points, is seen at `0`, and has the score constant on its fibres. -/
def TiledBy (g : Generator K R) (k : ℕ) : Prop :=
  ∃ b : g.X → Fin k,
    (∀ (i : Fin k) (f : Plane → g.X), (∀ a, b (f a) = i) →
      ∃ x, b x = i ∧ ∀ a, g.view a x (f a)) ∧
    (∀ x y, g.view 0 x y → b x = b y) ∧
    (∀ x y, b x = b y → g.score x = g.score y)

/-- ArithmeticTensorProductFormula §5.1 (restated): new coefficients `f(T_ix)`, entrywise. -/
def mapCoeff (f : K → K') (g : Generator K R) : Generator K' R where
  X := g.X
  view := g.view
  score := g.score
  mat := g.mat.map f

/-- ArithmeticTensorProductFormula §5.1 (restated): the rows of `g` taken along `ρ : D → R`. -/
def rows (g : Generator K R) (ρ : D → R) : Generator K D where
  X := g.X
  view := g.view
  score := g.score
  mat := g.mat.submatrix ρ id

/-- ArithmeticTensorProductFormula §5.1 (restated): `g ⊗ h`, with rows `R × D`, columns `X × Y`,
the product view, the scores added and the Kronecker product. -/
def tmul [Mul K] (g : Generator K R) (h : Generator K D) : Generator K (R × D) where
  X := g.X × h.X
  view := prodData g.view h.view
  score := fun p => g.score p.1 + h.score p.2
  mat := Matrix.kroneckerMap (· * ·) g.mat h.mat

end Generator

/-- ArithmeticTensorProductFormula §5.4(c) (restated): the unit
`unit_C(r, s₀) = |r| · w({0} ∪ s₀) + (|s₀| + 2) · c_C`, with `w` on the plane. -/
def unit {K : Type} [Field K] (C : Tariff K) (r : ℝ) (s₀ : Finset Plane) : ℝ :=
  |r| * width (insert 0 s₀) + (s₀.card + 2) * C.corr

/-- README 5.3: the rows `(I × (B ⊔ D)) ⊔ (O × B)` of `g ⊗ h` in the strip, inside
`(I ⊔ O) × (B ⊔ D)`. -/
def stripRows {I O B D : Type} : (I × (B ⊕ D)) ⊕ (O × B) → (I ⊕ O) × (B ⊕ D)
  | .inl p => (.inl p.1, p.2)
  | .inr p => (.inr p.1, .inl p.2)

/-- README 5.3 and ArithmeticTensorProductFormula §5.4(c): the strip inequality for a total
volume `t` at `r`: for finite `I, O, B, D`, full generators `g` with rows `I ⊔ O` and `h` with rows
`B ⊔ D`, both confined to a finite `s₀`, `h` with as many columns as rows and tiled by `k`, the
quantity `|B| t(g) + |D| t(g_I) + |I| t(h) + |O| t(h_B)` minus the error
`1000 · unit_C(r, s₀) · ln(k + 2) · |I ⊔ O| · |B ⊔ D|` is at most `t` of `g ⊗ h` on the rows
`(I × (B ⊔ D)) ⊔ (O × B)`. As `|B| t(g) + |D| t(g_I) = |B ⊔ D| t(g_I) + |B| (t(g) − t(g_I))`,
this is the strip inequality of ArithmeticTensorProductFormula §5.4(c). -/
def SatisfiesStrip {K : Type} [Field K] (C : Tariff K) (r : ℝ)
    (t : ∀ (R : Type) [Fintype R], Generator K R → ℝ) : Prop :=
  ∀ (I O B D : Type) [Fintype I] [Fintype O] [Fintype B] [Fintype D]
    (g : Generator K (I ⊕ O)) (h : Generator K (B ⊕ D)) (s₀ : Finset Plane) (k : ℕ),
    g.IsFull → h.IsFull → g.ConfinedTo s₀ → h.ConfinedTo s₀ →
    Fintype.card h.X = Fintype.card (B ⊕ D) → h.TiledBy k →
    (Fintype.card B * t _ g + Fintype.card D * t _ (g.rows Sum.inl) + Fintype.card I * t _ h +
        Fintype.card O * t _ (h.rows Sum.inl) -
        1000 * unit C r s₀ * Real.log (k + 2) * Fintype.card (I ⊕ O) * Fintype.card (B ⊕ D)) ≤
      t _ ((g.tmul h).rows stripRows)

/-- ArithmeticTensorProductFormula §5.3 (restated): the total volume `t_P(r, g) = |R| · v_P(r, g)`
of a generator at one price. -/
def totalVolume {K R : Type} [Field K] [Fintype R] (C : Tariff K) (P : PriceFn K Site) (r : ℝ)
    (g : Generator K R) : ℝ :=
  Fintype.card R * volumePerRow C P r g.view g.score g.mat

end Generators

section Laws

/-- ArithmeticTensorProductFormulaPartIII §1.3 and ArithmeticTensorProductFormula §2.3
(restated): the space of prices at `C` on the sites `ι` at `W`, each recorded by its values at the
layouts of finite index types (the value `−∞` elsewhere), with the topology of pointwise
convergence of the real values. -/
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

/-- ArithmeticTensorProductFormula §5.4(c) (restated): a real function of prices is measurable
for the σ-algebra generated by the real values `P°(L, T)` at the layouts of finite index types. -/
def IsValueMeasurable {F ι : Type} [Field F] {C : Tariff F} {W : Finset ι → ℝ}
    (f : PriceSpace C W → ℝ) : Prop :=
  @Measurable _ ℝ (⨆ (X : Type) (_ : Finite X) (L : ι → Setoid X) (_ : IsLayout L) (T : X → F),
    MeasurableSpace.comap (fun P : PriceSpace C W => (P.1 X L T).unbotD 0) inferInstance) _ f

/-- ArithmeticTensorProductFormula §5.4(c) (restated): a law of prices at `C` on the sites `ι` at
`W`: a nonempty support set `Σ` of prices and a linear functional `f ↦ ⟨f⟩` on the real functions
of prices with `⟨a⟩ = a` for constants, `⟨f⟩ ≤ ⟨h⟩` for bounded `f, h` with `f ≤ h` on `Σ`, and
`⟨f_n⟩ → ⟨f⟩` when `f_n → f` pointwise and uniformly bounded, each `f_n` measurable for the
σ-algebra generated by the real values. -/
structure Law {F ι : Type} [Field F] (C : Tariff F) (W : Finset ι → ℝ) where
  /-- The support `Σ`. -/
  support : Set (PriceSpace C W)
  /-- The support is nonempty. -/
  support_nonempty : support.Nonempty
  /-- The average `f ↦ ⟨f⟩`. -/
  avg : (PriceSpace C W → ℝ) →ₗ[ℝ] ℝ
  /-- Constants average to themselves. -/
  avg_const : ∀ a : ℝ, avg (fun _ => a) = a
  /-- Monotonicity on the support, for bounded functions. -/
  avg_mono : ∀ f h : PriceSpace C W → ℝ, (∃ M, ∀ P, |f P| ≤ M) → (∃ M, ∀ P, |h P| ≤ M) →
    (∀ P ∈ support, f P ≤ h P) → avg f ≤ avg h
  /-- Bounded convergence for functions measurable for the σ-algebra of the real values. -/
  avg_tendsto : ∀ (f : ℕ → PriceSpace C W → ℝ) (g : PriceSpace C W → ℝ),
    (∀ n, IsValueMeasurable (f n)) → (∃ M, ∀ n P, |f n P| ≤ M) →
    (∀ P, Tendsto (fun n => f n P) atTop (𝓝 (g P))) →
    Tendsto (fun n => avg (f n)) atTop (𝓝 (avg g))

namespace Law

variable {K : Type} [Field K] {C : Tariff K}

/-- ArithmeticTensorProductFormula §5.4(c) (restated): the scored price `⟨P ↦ P°(V, s; T)⟩` of a
law on the site space. -/
def scored (L : Law C (width (E := Site))) {X : Type} (V : Site → Setoid X) (s : X → ℝ)
    (T : X → K) : ℝ :=
  L.avg fun P => scoredPriceReal P.1 V s T

/-- ArithmeticTensorProductFormula §5.4(c) (restated): the volume per row
`v_L(r, g) = ⟨P ↦ v_P(r, g)⟩` of a law. -/
def vol (L : Law C (width (E := Site))) (r : ℝ) {R : Type} [Fintype R] (g : Generator K R) : ℝ :=
  L.avg fun P => volumePerRow C P.1 r g.view g.score g.mat

/-- ArithmeticTensorProductFormula §5.4(c) (restated): the total volume
`t_L(r, g) = |R| · v_L(r, g)` of a law. -/
def total (L : Law C (width (E := Site))) (r : ℝ) {R : Type} [Fintype R] (g : Generator K R) :
    ℝ :=
  Fintype.card R * L.vol r g

/-- ArithmeticTensorProductFormula §5.4(c) (restated): an exact law, a law at the cold tariff
whose support consists of exact prices. -/
def IsExact {F : Type} [Field F] (L : Law (coldTariff F) (width (E := Site))) : Prop :=
  ∀ P ∈ L.support, IsExactPrice P.1

/-- ArithmeticTensorProductFormula §5.4(c) (restated), the first condition of a good law: its
scored prices of separating views of finite support, at every score, are invariant under
translating the view by every `e` in the site space. -/
def TranslationInvariant (L : Law C (width (E := Site))) : Prop :=
  ∀ (X : Type) [Fintype X] (V : Site → Setoid X), IsSeparating V → HasFiniteSupport V →
    ∀ s : X → ℝ, IsScore V s → ∀ (T : X → K) (e : Site),
      L.scored (mapData (· + e) V) s T = L.scored V s T

/-- ArithmeticTensorProductFormula §5.4(c) (restated): a good law, translation invariant and
satisfying the strip inequality for its total volume at every `r`. -/
def IsGood (L : Law C (width (E := Site))) : Prop :=
  L.TranslationInvariant ∧ ∀ r : ℝ, SatisfiesStrip C r fun _ _ g => L.total r g

end Law

end Laws

/-! ## Layer 3: the arithmetic statements without hypothesis -/

section Places

open TauCeti.GlobalNumberFields NumberField

variable {K : Type} [Field K] [NumberField K]

/-- ArithmeticTensorProductFormulaPartIII, Conventions (restated): the absolute value `|·|_v` at a
place `v`, extending the usual absolute value of `ℝ` or of `ℚ_p`. -/
def placeAbv : Place K → AbsoluteValue K ℝ
  | .inl v => (FinitePlace.mk v).relativeAbsValue ℚ
  | .inr w => w.1

/-- ArithmeticTensorProductFormulaPartIII, Conventions (restated): the weight
`n_v = [K_v : ℚ_p] / [K : ℚ]` of a place. -/
def weight : Place K → ℝ
  | .inl v => ((FinitePlace.mk v).localDegree ℚ : ℝ) / Module.finrank ℚ K
  | .inr w => (w.mult : ℝ) / Module.finrank ℚ K

/-- ArithmeticTensorProductFormulaPartIII, Conventions (restated): `‖T‖_v`, the Euclidean norm of
the entries at an infinite place and the largest `|T_x|_v` at a finite place. -/
def tensorNorm (v : Place K) {X : Type*} [Fintype X] (T : X → K) : ℝ :=
  match v with
  | .inl _ => ⨆ x, placeAbv v (T x)
  | .inr _ => √(∑ x, placeAbv v (T x) ^ 2)

/-- ArithmeticTensorProductFormulaPartIII §1.1 (restated): a coefficient field at the place `v`:
a nontrivially normed field `F` with a ring map `ι : K → F` such that `‖ι x‖ = |x|_v`, ultrametric
unless `v` is infinite. -/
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

/-- ArithmeticTensorProductFormulaPartIII §1.1 (restated): the tariff `C_t` of a coefficient field
at the temperature `t > 0`: the norm of `F`, the flag on exactly when `v` is infinite, and scale
`t`. -/
def CoeffField.tariff {v : Place K} (k : CoeffField K v) (t : ℝ) (ht : 0 < t) : Tariff k.F where
  abv := IsAbsoluteValue.toAbsoluteValue (norm : k.F → ℝ)
  arch := v.isRight
  scale := t
  scale_pos := ht
  isNonarchimedean_of_arch_eq_false h := by
    have : IsUltrametricDist k.F := k.isUltrametric (by cases v <;> simp_all)
    exact IsUltrametricDist.isNonarchimedean_norm

/-- ArithmeticTensorProductFormulaPartIII §1.1 (restated): a family of coefficient fields, one at
every place of `K`. -/
abbrev CoeffFamily (K : Type) [Field K] [NumberField K] : Type 1 :=
  ∀ v : Place K, CoeffField K v

/-- ArithmeticTensorProductFormulaPartIII §1.1 (restated): a family of coefficient fields is dense
at infinity when `ι_v` has dense range at every infinite place. -/
def CoeffFamily.DenseAtInfinity (k : CoeffFamily K) : Prop :=
  ∀ w : InfinitePlace K, DenseRange (k (.inr w)).emb

/-- ArithmeticTensorProductFormulaPartIII §1.2(b) (restated): the matrix `A` from `L` to `M` costs
at most `a` for `Q` when `Q(M × N, (A ⊗ 1) T) ≤ Q(L × N, T) + a` for every layout `N` of a finite
`Z` and every tensor `T` on `L × N`. -/
def CostsAtMost {F ι : Type} [Field F] (Q : PriceFn F ι) {X Y : Type} [Fintype X]
    (L : ι → Setoid X) (M : ι → Setoid Y) (A : Matrix Y X F) (a : WithBot ℝ) : Prop :=
  ∀ (Z : Type) [Fintype Z] (N : ι → Setoid Z), IsLayout N → ∀ T : X × Z → F,
    Q (Y × Z) (prodData M N) (Matrix.kroneckerMap (· * ·) A (1 : Matrix Z Z F) *ᵥ T) ≤
      Q (X × Z) (prodData L N) T + a

/-- ArithmeticTensorProductFormulaPartIII §1.2(c) (restated): a price `P` on `E` at the tariff
`C_t` of a coefficient field `(F, ι)` at `v` is compatible with `H`: `T ↦ exp P(L, T)` is
continuous, `P(L, ι ∘ T) ≤ H(L, T) + t · ln ‖T‖_v` for `T` over `K`, and a matrix that costs at
most `a` for `H` costs at most `a + t · ln ‖ι(A)‖_op` for `P`. -/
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

/-- ArithmeticTensorProductFormulaPartIII §1.3(d) (restated): a thermal family for `(H, k, t)`:
for every place `v` a Borel measure `μ_v` on the space of prices on `E` at the tariff of `k_v` at
`t` that is a regular probability, carried by prices compatible with `H`, preserved by the
translations of the placements, with integrable real values, and such that for every nonzero `T`
over `K` the family `v ↦ n_v · (∫ P°(L, ι_v ∘ T) dμ_v − H°(L, T))` is summable with sum `≥ 0`. -/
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

/-- README 3.1, the arithmetic statement without hypothesis: let `K` be a number field and `E` a
finite-dimensional real inner product space of dimension at least one. Then there is an exact
price `H` on `E` over `K` such that for every family `k` of coefficient fields dense at infinity
and every `t > 0` a thermal family for `(H, k, t)` exists. For the completions of `K` this holds
for every `K`; for a totally complex `K`, the ℂ-family and the extended family give the statements
(AP) and (BAP). -/
theorem exists_isExactPrice_forall_isThermalFamily {E : Type} [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]
    (hE : 1 ≤ Module.finrank ℝ E) :
    ∃ H : PriceFn K E, IsExactPrice H ∧
      ∀ k : CoeffFamily K, k.DenseAtInfinity → ∀ (t : ℝ) (ht : 0 < t),
        ∃ μ, IsThermalFamily H k t ht μ := by
  sorry

end Places

/-! ## Layer 4: reduction at a nonarchimedean tariff -/

section LocalPrices

variable {A : Type} [Field A]

/-- ArithmeticTensorPrices, Conventions (restated): a coordinate tensor is nonzero when some
coordinate is nonzero. -/
def IsNonzero {κ : Type*} (T : CoordTensor A κ) : Prop :=
  ∃ x, T.coeff x ≠ 0

/-- ArithmeticTensorPrices §8.3 (restated): padding a tensor on a finite set `S` of sites to a
larger finite set `S'`, the new sites getting dimension `1`. -/
def pad {ι : Type*} {S S' : Finset ι} (h : S ⊆ S') (T : CoordTensor A S) : CoordTensor A S' where
  dim s := if hs : (s : ι) ∈ S then T.dim ⟨s, hs⟩ else 1
  coeff x := T.coeff fun s => Fin.cast (by simp [s.2]) (x ⟨s, h s.2⟩)

/-- ArithmeticTensorPrices §8.1 (restated): the soft maximum in bits,
`w · log₂ Σ_i 2^(c_i / w)` for `w > 0` (an entry `−∞` contributing nothing, `−∞` when every entry
is `−∞`) and the maximum for `w ≤ 0`. -/
def softMaxBits (w : ℝ) {m : ℕ} (c : Fin m → WithBot ℝ) : WithBot ℝ :=
  if 0 < w then
    if ∑ i, ((c i).map fun a => (2 : ℝ) ^ (a / w)).unbotD 0 = 0 then ⊥
    else ((w * Real.logb 2 (∑ i, ((c i).map fun a => (2 : ℝ) ^ (a / w)).unbotD 0) : ℝ) :
      WithBot ℝ)
  else Finset.univ.sup c

/-- ArithmeticTensorPrices, Conventions (restated): `U` is an `O_v`-restriction of `T` when
`U = (⊗_s A_s) · T` with one matrix `A_s` over the valuation ring `O_v` at each site. -/
def IsIntegralRestriction (v : AbsoluteValue A ℝ) {κ : Type*} [Fintype κ]
    (U T : CoordTensor A κ) : Prop :=
  ∃ M : ∀ p, Matrix (Fin (U.dim p)) (Fin (T.dim p)) A,
    (∀ p i j, v (M p i j) ≤ 1) ∧ U.coeff = Matrix.kroneckerPi M *ᵥ T.coeff

/-- ArithmeticTensorPrices §8.2 (restated): tensors of one format form a block family when, at
every site, the indices occurring in the supports of two different members are disjoint. -/
def IsCoordBlockFamily {κ : Type*} {d : κ → ℕ} {m : ℕ} (f : Fin m → (∀ s, Fin (d s)) → A) :
    Prop :=
  ∀ i j, i ≠ j → ∀ x y, f i x ≠ 0 → f j y ≠ 0 → ∀ s, x s ≠ y s

/-- ArithmeticTensorPrices §8.3 (restated): a flexible price for a nonarchimedean absolute value
`v` on the sites `ι`: a value in `ℝ ∪ {−∞}` for every tensor on every finite set of sites, `−∞`
exactly at zero tensors, additive under the Kronecker product, moving by `log₂ v(c)` under scaling
by `c ≠ 0`, not increased by `O_v`-restrictions and unchanged by padding. -/
structure IsFlexiblePrice {ι : Type*} (v : AbsoluteValue A ℝ)
    (F : (S : Finset ι) → CoordTensor A S → WithBot ℝ) : Prop where
  /-- The absolute value is nonarchimedean. -/
  nonarchimedean : IsNonarchimedean v
  /-- The value `−∞` is taken exactly at zero tensors. -/
  eq_bot_iff : ∀ (S : Finset ι) (T : CoordTensor A S), F S T = ⊥ ↔ ¬ IsNonzero T
  /-- Additivity under the Kronecker product. -/
  map_mul : ∀ (S : Finset ι) (T U : CoordTensor A S), F S (T * U) = F S T + F S U
  /-- Scaling by `c ≠ 0` adds `log₂ v(c)`. -/
  map_smul : ∀ (S : Finset ι) (T : CoordTensor A S) (c : A), c ≠ 0 →
    F S ⟨T.dim, c • T.coeff⟩ = ((Real.logb 2 (v c) : ℝ) : WithBot ℝ) + F S T
  /-- Monotonicity under `O_v`-restrictions. -/
  mono : ∀ (S : Finset ι) (U T : CoordTensor A S), IsIntegralRestriction v U T → F S U ≤ F S T
  /-- Invariance under padding. -/
  map_pad : ∀ {S S' : Finset ι} (h : S ⊆ S') (T : CoordTensor A S), F S' (pad h T) = F S T

/-- ArithmeticTensorPrices §8.4 (restated): a local price for `v` at the width function `W`: a
flexible price with the exact direct-sum law `F(T₁ + ⋯ + T_m) = soft_(W S)(F T₁, …, F T_m)` in
bits for every block family on every nonempty finite set `S` of sites. -/
structure IsLocalPrice {ι : Type*} (v : AbsoluteValue A ℝ) (W : Finset ι → ℝ)
    (F : (S : Finset ι) → CoordTensor A S → WithBot ℝ) : Prop extends IsFlexiblePrice v F where
  /-- The width function is nonnegative on nonempty sets. -/
  width_nonneg : ∀ S : Finset ι, S.Nonempty → 0 ≤ W S
  /-- The width function vanishes on single sites. -/
  width_singleton : ∀ a : ι, W {a} = 0
  /-- The exact direct-sum law for block families. -/
  map_sum : ∀ S : Finset ι, S.Nonempty → ∀ (d : S → ℕ) (m : ℕ)
    (f : Fin m → (∀ s, Fin (d s)) → A), IsCoordBlockFamily f →
      F S ⟨d, ∑ i, f i⟩ = softMaxBits (W S) fun i => F S ⟨d, f i⟩

/-- ArithmeticTensorProductFormula §2.5 (restated, the grouping of SpectralPointsOfPlacedTensors
§1.1): the tensor on `J` obtained from a tensor `T` with legs `I` by grouping the legs of each
fibre of `σ : I → J` into one leg, through the numbering `Fintype.equivFin` of the index tuples
on the fibre. -/
def groupAlong {I J : Type*} [Fintype I] (σ : I → J) (T : CoordTensor A I) : CoordTensor A J where
  dim j := Fintype.card (∀ i : {i // σ i = j}, Fin (T.dim i))
  coeff x := T.coeff fun i =>
    (Fintype.equivFin (∀ k : {k // σ k = σ i}, Fin (T.dim k))).symm (x (σ i)) ⟨i, rfl⟩

/-- README 4.1: the tensor `T` on the finite set `S` of sites with its legs moved along `f`, on
the image of `S`; legs that meet at one site are grouped there. For `f = (a • ·)` this is `T` at
the placement `a · x`, and `0 · x` places every leg at the origin. -/
def placeAlong {E : Type} (f : E → E) (S : Finset E) (T : CoordTensor A S) :
    CoordTensor A (S.image f) :=
  groupAlong (fun s : S => (⟨f s, Finset.mem_image_of_mem f s.2⟩ : S.image f)) T

/-- README 4.1: new coefficients `f(T_x)` for a tensor `T`. -/
def mapCoeff {B : Type} {ι : Type*} (f : A → B) (T : CoordTensor A ι) : CoordTensor B ι :=
  ⟨T.dim, f ∘ T.coeff⟩

/-- README 4.1(i), the dilation of a local price on a Euclidean space: let `v` be a nonarchimedean
absolute value on a field `A` (in the README `v^λ`, `λ > 0`), `E` a finite-dimensional real inner
product space and `F` a local price for `v` on `E` at `w = V₁`. For every nonzero tensor `T` on a
finite set `S` of sites, `a ↦ F(T; a · x)` is convex on `[0, ∞)`, and the quotient
`(F(T; a · x) − F(T; 0 · x)) / a` is nondecreasing on `a > 0` and bounded in absolute value by
`Σ_(s ∈ S) ‖s‖ · log₂ q_s`, `q_s` the dimension at `s`. -/
theorem IsLocalPrice.convexOn_dilate {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E] {v : AbsoluteValue A ℝ}
    {F : (S : Finset E) → CoordTensor A S → WithBot ℝ} (hF : IsLocalPrice v width F)
    (S : Finset E) (T : CoordTensor A S) (hT : IsNonzero T) :
    ConvexOn ℝ (Set.Ici 0) (fun a : ℝ => (F _ (placeAlong (a • ·) S T)).unbotD 0) ∧
      MonotoneOn (fun a : ℝ => ((F _ (placeAlong (a • ·) S T)).unbotD 0 -
        (F _ (placeAlong ((0 : ℝ) • ·) S T)).unbotD 0) / a) (Set.Ioi 0) ∧
      ∀ a : ℝ, 0 < a → |((F _ (placeAlong (a • ·) S T)).unbotD 0 -
        (F _ (placeAlong ((0 : ℝ) • ·) S T)).unbotD 0) / a| ≤
          ∑ s : S, ‖(s : E)‖ * Real.logb 2 (T.dim s) := by
  sorry

/-- README 4.1(ii), the near end: with `v`, `E` and `F` as in 4.1(i), let `R` be a commutative
ring, `ι : R → A` a ring map with `v(ι ρ) ≤ 1` for all `ρ`, and `j : R → k` a surjection onto a
field with `j ρ = 0` exactly when `v(ι ρ) < 1`. There is a local price `J` for the trivial
absolute value of `k` on `E` at `w`, positively homogeneous and translation invariant, with
`J(j T) ≤ F(ι T)` for every tensor `T` over `R`, such that `F(ι T; a · x) / a` tends to
`J(j T; x)` as `a ↓ 0` when `j T ≠ 0`, and to `−∞` when `j T = 0` and `ι T ≠ 0`. -/
theorem IsLocalPrice.exists_nearLimit {E : Type} [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]
    {v : AbsoluteValue A ℝ} {F : (S : Finset E) → CoordTensor A S → WithBot ℝ}
    (hF : IsLocalPrice v width F) {R k : Type} [CommRing R] [Field k] (ι : R →+* A)
    (j : R →+* k) (hι : ∀ ρ, v (ι ρ) ≤ 1) (hj : Function.Surjective j)
    (hjv : ∀ ρ, j ρ = 0 ↔ v (ι ρ) < 1) :
    ∃ J : (S : Finset E) → CoordTensor k S → WithBot ℝ,
      IsLocalPrice AbsoluteValue.trivial width J ∧
      (∀ a : ℝ, 0 < a → ∀ (S : Finset E) (T : CoordTensor k S),
        J _ (placeAlong (a • ·) S T) = (J S T).map (a * ·)) ∧
      (∀ (e : E) (S : Finset E) (T : CoordTensor k S), J _ (placeAlong (· + e) S T) = J S T) ∧
      (∀ (S : Finset E) (T : CoordTensor R S), J S (mapCoeff j T) ≤ F S (mapCoeff ι T)) ∧
      (∀ (S : Finset E) (T : CoordTensor R S), IsNonzero (mapCoeff j T) →
        Tendsto (fun a : ℝ => (F _ (placeAlong (a • ·) S (mapCoeff ι T))).unbotD 0 / a)
          (𝓝[>] 0) (𝓝 ((J S (mapCoeff j T)).unbotD 0))) ∧
      (∀ (S : Finset E) (T : CoordTensor R S), IsNonzero (mapCoeff ι T) →
        ¬ IsNonzero (mapCoeff j T) →
        Tendsto (fun a : ℝ => (F _ (placeAlong (a • ·) S (mapCoeff ι T))).unbotD 0 / a)
          (𝓝[>] 0) atBot) := by
  sorry

/-- README 4.1(iii), the far end: with `v`, `E` and `F` as in 4.1(i), there is a local price `F⁺`
for the trivial absolute value of `A` on `E` at `w`, positively homogeneous and translation
invariant, such that `F(T; a · x) / a` tends to `F⁺(T; x)` as `a → ∞` for every nonzero `T`, and
`F(T; x) ≤ F⁺(T; x) + log₂ max_y v(T_y)`; so `F ≤ F⁺` on tensors whose entries have absolute value
at most `1`. -/
theorem IsLocalPrice.exists_farLimit {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E] {v : AbsoluteValue A ℝ}
    {F : (S : Finset E) → CoordTensor A S → WithBot ℝ} (hF : IsLocalPrice v width F) :
    ∃ G : (S : Finset E) → CoordTensor A S → WithBot ℝ,
      IsLocalPrice AbsoluteValue.trivial width G ∧
      (∀ a : ℝ, 0 < a → ∀ (S : Finset E) (T : CoordTensor A S),
        G _ (placeAlong (a • ·) S T) = (G S T).map (a * ·)) ∧
      (∀ (e : E) (S : Finset E) (T : CoordTensor A S), G _ (placeAlong (· + e) S T) = G S T) ∧
      (∀ (S : Finset E) (T : CoordTensor A S), IsNonzero T →
        Tendsto (fun a : ℝ => (F _ (placeAlong (a • ·) S T)).unbotD 0 / a) atTop
          (𝓝 ((G S T).unbotD 0))) ∧
      (∀ (S : Finset E) (T : CoordTensor A S), IsNonzero T →
        (F S T).unbotD 0 ≤ (G S T).unbotD 0 + Real.logb 2 (⨆ y, v (T.coeff y))) := by
  sorry

end LocalPrices

section Reductions

variable {K : Type}

/-- README 4.2: the valuation ring `O = {x : ‖x‖ ≤ 1}` of a field with an ultrametric norm, the
valuation subring of Mathlib's valuation of the norm. -/
abbrev integers (K : Type) [NormedField K] [IsUltrametricDist K] : ValuationSubring K :=
  (NormedField.valuation (K := K)).valuationSubring

/-- README 4.2: the residue field `κ = O/𝔪`. -/
abbrev residueField (K : Type) [NormedField K] [IsUltrametricDist K] : Type :=
  IsLocalRing.ResidueField (integers K)

/-- README 4.2: the residue map `x ↦ x̄` on `O`, extended by `x̄ = 0` off `O`. -/
def red [NormedField K] [IsUltrametricDist K] (x : K) : residueField K :=
  if h : x ∈ integers K then IsLocalRing.residue (integers K) ⟨x, h⟩ else 0

/-- README 4.2(a): a lower reduction of the tariff `C` on a field `K` with an ultrametric norm:
maps `P ↦ P↓`, to exact prices on the site space over the residue field `κ`, and `L ↦ L↓`, to
laws at the cold tariff of `κ`, such that (1) `P↓(V, s; T̄) ≤ P(V, s; T)` for every separating
view `V` of finite support, score `s` and `T` with entries of norm at most `1` (stated for
`T̄ ≠ 0`; for `T̄ = 0` the left side is `−∞`); (2) `L↓` is exact; (3) `⟨f⟩` under `L↓` is
`⟨P ↦ f(P↓)⟩` under `L`; (4) `v_(L↓)(r, ḡ) ≤ v_L(r, g)` for every generator `g` with entries of
norm at most `1` such that `g` and `ḡ` are full. -/
structure IsLowerReduction [NormedField K] [IsUltrametricDist K] (C : Tariff K)
    (down : PriceSpace C (width (E := Site)) →
      PriceSpace (coldTariff (residueField K)) (width (E := Site)))
    (downLaw : Law C (width (E := Site)) → Law (coldTariff (residueField K)) (width (E := Site))) :
    Prop where
  /-- `P↓` is an exact price. -/
  exact : ∀ P, IsExactPrice (down P).1
  /-- Clause (1). -/
  scored_le : ∀ (P : PriceSpace C (width (E := Site))) (X : Type) [Fintype X]
    (V : Site → Setoid X), IsSeparating V → HasFiniteSupport V → ∀ s : X → ℝ, IsScore V s →
    ∀ T : X → K, (∀ x, ‖T x‖ ≤ 1) → red ∘ T ≠ 0 →
      scoredPriceReal (down P).1 V s (red ∘ T) ≤ scoredPriceReal P.1 V s T
  /-- Clause (2). -/
  law_exact : ∀ L, (downLaw L).IsExact
  /-- Clause (3). -/
  law_avg : ∀ L f, (downLaw L).avg f = L.avg (f ∘ down)
  /-- Clause (4). -/
  vol_le : ∀ L (r : ℝ) (R : Type) [Fintype R] (g : Generator K R), (∀ i x, ‖g.mat i x‖ ≤ 1) →
    g.IsFull → (g.mapCoeff red).IsFull → (downLaw L).vol r (g.mapCoeff red) ≤ L.vol r g

/-- README 4.2(a): an upper reduction of the tariff `C` on a field `K`: maps `P ↦ P↑`, to exact
prices on the site space over `K`, and `L ↦ L↑`, to laws at the cold tariff of `K`, with
(1′) `P(V, s; T) ≤ P↑(V, s; T)` whenever `|T_x| ≤ 1` for the absolute value of `C`, (2), (3) and
(4′) `v_L(r, g) ≤ v_(L↑)(r, g)` for every full generator `g` with entries of absolute value at
most `1`. -/
structure IsUpperReduction [Field K] (C : Tariff K)
    (up : PriceSpace C (width (E := Site)) → PriceSpace (coldTariff K) (width (E := Site)))
    (upLaw : Law C (width (E := Site)) → Law (coldTariff K) (width (E := Site))) : Prop where
  /-- `P↑` is an exact price. -/
  exact : ∀ P, IsExactPrice (up P).1
  /-- Clause (1′). -/
  scored_le : ∀ (P : PriceSpace C (width (E := Site))) (X : Type) [Fintype X]
    (V : Site → Setoid X), IsSeparating V → HasFiniteSupport V → ∀ s : X → ℝ, IsScore V s →
    ∀ T : X → K, (∀ x, C.abv (T x) ≤ 1) →
      scoredPriceReal P.1 V s T ≤ scoredPriceReal (up P).1 V s T
  /-- Clause (2). -/
  law_exact : ∀ L, (upLaw L).IsExact
  /-- Clause (3). -/
  law_avg : ∀ L f, (upLaw L).avg f = L.avg (f ∘ up)
  /-- Clause (4′). -/
  vol_le : ∀ L (r : ℝ) (R : Type) [Fintype R] (g : Generator K R),
    (∀ i x, C.abv (g.mat i x) ≤ 1) → g.IsFull → L.vol r g ≤ (upLaw L).vol r g

/-- README 4.4(iii): a reduction of the tariff `C` on `K` along the residue datum
`(R, i : R → K, j : R → F)`: maps `P ↦ P↓`, to exact prices on the site space over `F`, and
`L ↦ L↓`, to laws at the cold tariff of `F`, with (2), (3),
`P↓(V, s; j ∘ T) ≤ P(V, s; i ∘ T)` for every separating view `V` of finite support, score `s` and
`T : X → R` (stated for `j ∘ T ≠ 0`; otherwise the left side is `−∞`), and
`v_(L↓)(r, j ∘ g) ≤ v_L(r, i ∘ g)` for every generator `g` over `R` such that `i ∘ g` and `j ∘ g`
are full. -/
structure IsReductionAlong [Field K] (C : Tariff K) {R F : Type} [CommRing R] [Field F]
    (i : R →+* K) (j : R →+* F)
    (down : PriceSpace C (width (E := Site)) → PriceSpace (coldTariff F) (width (E := Site)))
    (downLaw : Law C (width (E := Site)) → Law (coldTariff F) (width (E := Site))) : Prop where
  /-- `P↓` is an exact price. -/
  exact : ∀ P, IsExactPrice (down P).1
  /-- The scored prices descend. -/
  scored_le : ∀ (P : PriceSpace C (width (E := Site))) (X : Type) [Fintype X]
    (V : Site → Setoid X), IsSeparating V → HasFiniteSupport V → ∀ s : X → ℝ, IsScore V s →
    ∀ T : X → R, j ∘ T ≠ 0 →
      scoredPriceReal (down P).1 V s (j ∘ T) ≤ scoredPriceReal P.1 V s (i ∘ T)
  /-- Clause (2). -/
  law_exact : ∀ L, (downLaw L).IsExact
  /-- Clause (3). -/
  law_avg : ∀ L f, (downLaw L).avg f = L.avg (f ∘ down)
  /-- The volumes descend. -/
  vol_le : ∀ L (r : ℝ) (D : Type) [Fintype D] (g : Generator R D), (g.mapCoeff i).IsFull →
    (g.mapCoeff j).IsFull → (downLaw L).vol r (g.mapCoeff j) ≤ L.vol r (g.mapCoeff i)

/-- README 4.4(i): if `C` is a nonarchimedean tariff on a field `K` with an ultrametric norm and
the absolute value of `C` is that norm, a lower reduction of `C` exists. -/
theorem exists_isLowerReduction [NormedField K] [IsUltrametricDist K] (C : Tariff K)
    (hC : C.arch = false) (habv : ∀ x, C.abv x = ‖x‖) :
    ∃ down downLaw, IsLowerReduction C down downLaw := by
  sorry

/-- README 4.4(ii): for every field `K` and every nonarchimedean tariff `C` on `K`, an upper
reduction of `C` exists. -/
theorem exists_isUpperReduction [Field K] (C : Tariff K) (hC : C.arch = false) :
    ∃ up upLaw, IsUpperReduction C up upLaw := by
  sorry

/-- README 4.4(iii), along every residue datum: let `C` be a nonarchimedean tariff on a field
`K`, `R` a commutative ring, `i : R → K` a ring map with `|i ρ| ≤ 1` for all `ρ`, for the absolute
value of `C`, and `j : R → F` a surjection onto a field with `j ρ = 0` exactly when `|i ρ| < 1`.
Then a reduction of `C` along `(R, i, j)` exists. -/
theorem exists_isReductionAlong [Field K] (C : Tariff K) (hC : C.arch = false) {R F : Type}
    [CommRing R] [Field F] (i : R →+* K) (j : R →+* F) (hi : ∀ ρ, C.abv (i ρ) ≤ 1)
    (hj : Function.Surjective j) (hij : ∀ ρ, j ρ = 0 ↔ C.abv (i ρ) < 1) :
    ∃ down downLaw, IsReductionAlong C i j down downLaw := by
  sorry

end Reductions

/-! ## Layer 5: backings and the strip theorem -/

section Strip

variable {K : Type} [Field K]

/-- README 5.2(a): `(F, e, Q)` is a backing of the price `P` on `E` at the tariff `C`: `F` is a
field, `e : F → K` a ring map and `Q` a price on `E` at the cold tariff of `F` with
`P(M, e(A) · T) ≤ P(L, T) + Q(A) + charge‖e(A)‖_op` for all layouts `L` of a finite `X` and `M` of
a finite `Y`, every matrix `A ∈ F^(Y × X)` and every `T : X → K`, `Q(A)` being the price of `A`
read as a tensor on `Y × X` for the product of the data of `M` and `L`. -/
structure IsBacking {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E] (C : Tariff K) (P : PriceFn K E)
    (F : Type) [Field F] (e : F →+* K) (Q : PriceFn F E) : Prop where
  /-- `Q` is a price at the cold tariff of `F`. -/
  isPrice : IsPrice (coldTariff F) width Q
  /-- The backing inequality. -/
  le : ∀ (X Y : Type) [Fintype X] [Fintype Y] (L : E → Setoid X) (M : E → Setoid Y),
    IsLayout L → IsLayout M → ∀ (A : Matrix Y X F) (T : X → K),
      P Y M (A.map e *ᵥ T) ≤
        P X L T + Q (Y × X) (prodData M L) (fun p => A p.1 p.2) + C.charge (C.opNorm (A.map e))

/-- README 5.2(a): the price `P` has a backing. -/
def HasBacking {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E] (C : Tariff K)
    (P : PriceFn K E) : Prop :=
  ∃ (F : Type) (_ : Field F) (e : F →+* K) (Q : PriceFn F E), IsBacking C P F e Q

/-- README 5.3, the strip for one price: let `C` be a tariff on a field `K`, full or not, and `P`
a price on the site space at `C` with a backing. Then the strip inequality holds for the total
volume `t_P(r, ·)` at every `r`. -/
theorem satisfiesStrip_totalVolume_of_hasBacking (C : Tariff K) {P : PriceFn K Site}
    (hP : IsPrice C width P) (hB : HasBacking C P) (r : ℝ) :
    SatisfiesStrip C r fun _ _ g => totalVolume C P r g := by
  sorry

/-- README 5.4(d): a law on the site space at a tariff `C`, each of whose support prices has a
backing and whose scored prices of separating views are invariant under translating the view by
every `e` in the site space, is good. -/
theorem Law.isGood_of_hasBacking (C : Tariff K) (L : Law C (width (E := Site)))
    (hB : ∀ P ∈ L.support, HasBacking C P.1) (hL : L.TranslationInvariant) : L.IsGood := by
  sorry

/-- README 5.4(e)(i), the strip theorem: for every field `K` and every nonarchimedean tariff `C`
on `K`, every law on the site space at `C` is good. -/
theorem Law.isGood_of_arch_eq_false (C : Tariff K) (hC : C.arch = false)
    (L : Law C (width (E := Site))) : L.IsGood := by
  sorry

end Strip

end TauCetiRoadmap.ArithmeticTensorProductFormulaPartIX
