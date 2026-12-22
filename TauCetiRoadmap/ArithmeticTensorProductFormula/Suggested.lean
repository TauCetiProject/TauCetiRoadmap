module

public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.SpecialFunctions.Log.Base
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.MeasureTheory.Measure.WithDensity
public import Mathlib.Order.Setoid.Basic
public import Mathlib.Probability.Distributions.Gaussian.Multivariate
public import TauCeti.Geometry.Euclidean.IntegralGeometry.IntrinsicVolume
public import TauCeti.LinearAlgebra.CoordTensor.Basic
public import TauCeti.LinearAlgebra.Matrix.Kronecker.Pi

/-!
# Arithmetic tensor product formula: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the few definitions they
need.

Data on a set `X` of indices over a type `ι` of sites is a family `ι → Setoid X`: what each site
sees. A layout (README 2.2) is such a family that separates and glues (`IsLayout`). A candidate
price (`PriceFn`) assigns a value in `ℝ ∪ {−∞}` to every finite index type, every family of data
on it and every tensor; `IsPrice` states the six laws of README 2.3 at the layouts, which are the
only arguments the laws constrain. Views (README 3.1) are families of data that need not glue,
and the unscored price of a view is the price of its expansion on the dense layout of tuples of
classes (`viewPrice`). The site space `ℝ × ℝ²` is `EuclideanSpace ℝ (Fin 3)`, its coordinate `0`
the hub axis, and the plane is `EuclideanSpace ℝ (Fin 2)`.

`firstIntrinsicVolume` restates the first intrinsic volume of SpectralPointsOfPlacedTensors 8.1,
`groupAlong` the grouping of legs of SpectralPointsOfPlacedTensors 1.1 (with its own numbering of
index tuples), and `IsNonzero`, `pad`, `softMaxBits`, `IsIntegralRestriction`,
`IsCoordBlockFamily`, `IsFlexiblePrice` and `IsLocalPrice` restate the local prices of
ArithmeticTensorPrices 8.1–8.4, and `l2OpNorm` and `IsArchLocalPrice` the archimedean local prices
of ArithmeticTensorPrices 8.6 (README 2.5), which a roadmap file cannot import.

Stated here:

* the Gaussian formula of the first intrinsic volume and its limit at a far point (README 1.2,
  `firstIntrinsicVolume_eq_sqrt_two_pi_mul_integral_sup'` and
  `tendsto_firstIntrinsicVolume_insert_smul_sub`);
* the dictionary between prices at a nonarchimedean tariff and local prices (README 2.4,
  `isPrice_iff_isLocalPrice`);
* the dictionary between prices at an archimedean tariff and archimedean local prices (README 2.5,
  `isPrice_iff_isArchLocalPrice`);
* the hinge integrals of the Bose measures and their homogeneous integrals (README 9.5,
  `integral_hinge_boseMeasure` and `integral_boseMeasure_of_homogeneous`);
* the determination of the Bose measure `B_0` by its hinge integrals, and of every s-finite
  measure with no mass at `0` on a separable real Hilbert space (README 11.5,
  `eq_boseMeasure_zero_of_integral_hinge_eq` and `measure_eq_of_integral_hinge_eq`);
* the weighted bound on the Bose density near its Gaussian limit (README 12.1,
  `boseDensity_bound`);
* the two-wire estimate (README 13.1, `exists_abs_volumePerRow_switch_sub_le`).

Every headline theorem of the README is statable at the pins and stated here. The other targets of
the README are not restated here.
-/

@[expose] public section

noncomputable section

namespace TauCetiRoadmap.ArithmeticTensorProductFormula

open MeasureTheory ProbabilityTheory Filter Topology Real TauCeti
open scoped Classical RealInnerProductSpace Matrix

/-! ## Layer 1: the Gaussian width -/

section GaussianWidth

/-- README 1.1: the Gaussian width `w(S) = √(2π) · ∫ max_(x ∈ S) ⟪g, x⟫ dγ_E(g)` of a finite set
`S` in a finite-dimensional real inner product space, and `w(∅) = 0`. It is `√(2π)` times the
Gaussian width of LowRankRandomizedAndTensorApproximation 3.1, carried to `E` by a linear
isometry. -/
def width {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
    [MeasurableSpace E] [BorelSpace E] (S : Finset E) : ℝ :=
  if h : S.Nonempty then √(2 * π) * ∫ g, S.sup' h (fun x => ⟪g, x⟫) ∂(stdGaussian E) else 0

/-- README 1.2: the first intrinsic volume `W(S)` of a finite set `S` in a real inner product
space, as SpectralPointsOfPlacedTensors 8.1 defines it: the Tau Ceti intrinsic volume
`TauCeti.intrinsicVolume 1` of the convex hull of `S`, read in `ℝ^d` through the standard
orthonormal basis of the span of `S`, `d` its dimension. -/
def firstIntrinsicVolume {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (S : Finset E) : ℝ :=
  intrinsicVolume 1
    ((stdOrthonormalBasis ℝ (Submodule.span ℝ (S : Set E))).repr ''
      {v | (v : E) ∈ convexHull ℝ (S : Set E)})

/-- README 1.2(c), the Gaussian formula of the first intrinsic volume: for a nonempty finite set
`S` in a real inner product space and every finite-dimensional subspace `V` containing `S`,
`W(S) = √(2π) · ∫ max_(s ∈ S) ⟪g, s⟫ dγ_V(g)`. -/
theorem firstIntrinsicVolume_eq_sqrt_two_pi_mul_integral_sup' {E : Type*} [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] (V : Submodule ℝ E) [FiniteDimensional ℝ V] [MeasurableSpace V]
    [BorelSpace V] {S : Finset E} (hS : S.Nonempty) (hSV : (S : Set E) ⊆ V) :
    firstIntrinsicVolume S =
      √(2 * π) * ∫ g : V, S.sup' hS (fun s => ⟪(g : E), s⟫) ∂(stdGaussian V) := by
  sorry

/-- README 1.2(c), the far point: for a nonempty finite set `S` in a real inner product space and
a unit vector `e` orthogonal to every point of `S`, `W(S ∪ {J • e}) − J → W(S)/2` as
`J → ∞`. -/
theorem tendsto_firstIntrinsicVolume_insert_smul_sub {E : Type*} [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] {S : Finset E} (hS : S.Nonempty) {e : E} (he : ‖e‖ = 1)
    (horth : ∀ s ∈ S, ⟪e, s⟫ = 0) :
    Tendsto (fun J : ℝ => firstIntrinsicVolume (insert (J • e) S) - J) atTop
      (𝓝 (firstIntrinsicVolume S / 2)) := by
  sorry

end GaussianWidth

/-! ## Layer 2: tariffs and prices -/

section Tariffs

/-- README 2.1: a tariff on a field `K`: an absolute value, a flag "archimedean" and a scale
`λ > 0`; when the flag is off the absolute value is nonarchimedean. -/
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

/-- README 2.1: the direct-sum correction `c_C`: `λ/2` when the flag is on, `0` otherwise. -/
def corr : ℝ :=
  if C.arch then C.scale / 2 else 0

/-- README 2.1: `charge(r) = λ · ln r` for `r ≠ 0` (used at `r > 0`), and `−∞` at `r = 0`. -/
def charge (r : ℝ) : WithBot ℝ :=
  if r = 0 then ⊥ else ((C.scale * Real.log r : ℝ) : WithBot ℝ)

/-- README 2.1: the tariff norm `‖x‖_C` of a finite family: `(Σ_i |x_i|²)^(1/2)` when the flag is
on, `max_i |x_i|` otherwise, and `0` for the empty family. -/
def vecNorm {X : Type*} [Fintype X] (x : X → K) : ℝ :=
  if C.arch then √(∑ i, C.abv (x i) ^ 2) else ⨆ i, C.abv (x i)

/-- README 2.1: the operator norm `‖A‖_op = sup_x ‖A x‖_C / ‖x‖_C` for the tariff norms (the
term at `x = 0` is `0`). -/
def opNorm {X Y : Type*} [Fintype X] [Fintype Y] (A : Matrix Y X K) : ℝ :=
  ⨆ x : X → K, C.vecNorm (A *ᵥ x) / C.vecNorm x

end Tariff

end Tariffs

section Layouts

variable {ι : Type*}

/-- README 2.2: a family `L` of equivalence relations on `X`, indexed by the sites (the data at
each site), is a layout when it separates points and, for nonempty `X`, glues: every choice of
one element at each site is matched sitewise by one element. -/
def IsLayout {X : Type*} (L : ι → Setoid X) : Prop :=
  (∀ x y, (∀ a, L a x y) → x = y) ∧ (Nonempty X → ∀ f : ι → X, ∃ x, ∀ a, L a x (f a))

/-- README 2.2 and 3.1: the product of two families of data, on `X × Y`: a site sees a pair when it
sees both coordinates. -/
def prodData {X Y : Type*} (L : ι → Setoid X) (M : ι → Setoid Y) : ι → Setoid (X × Y) :=
  fun a => Setoid.comap Prod.fst (L a) ⊓ Setoid.comap Prod.snd (M a)

/-- README 2.2: the atom `atom_a(X)`: equality at the site `a`, the full relation elsewhere. -/
def atomData (a : ι) (X : Type*) : ι → Setoid X :=
  fun b => ⨅ _ : b = a, (⊥ : Setoid X)

/-- README 2.2: a local matrix from the data `L` on `X` to the data `M` on `Y`: a scalar times a
finite product of factors, the factor at a site depending only on the data there. -/
def IsLocalMatrix {X Y K : Type*} [CommMonoid K] (L : ι → Setoid X) (M : ι → Setoid Y)
    (A : Matrix Y X K) : Prop :=
  ∃ (u : Finset ι) (c : K) (f : ι → Y → X → K),
    (∀ a y y' x x', M a y y' → L a x x' → f a y x = f a y' x') ∧
      ∀ y x, A y x = c * ∏ a ∈ u, f a y x

/-- README 2.3: a block family on the finite set `u` of sites: at every site of `u`, no two
different members are nonzero at elements with the same data there. -/
def IsBlockFamily {X I K : Type*} [Zero K] (L : ι → Setoid X) (u : Finset ι)
    (T : I → X → K) : Prop :=
  ∀ a ∈ u, ∀ i j x y, L a x y → T i x ≠ 0 → T j y ≠ 0 → i = j

/-- README, Conventions: the soft maximum `soft_w(c) = w · ln Σ_i e^(c_i / w)` in `ℝ ∪ {−∞}` for
`w > 0`, an entry `−∞` contributing nothing and the value `−∞` when every entry is `−∞`; for
`w ≤ 0` the maximum (no width function takes a negative value). -/
def soft {I : Type*} [Fintype I] (w : ℝ) (c : I → WithBot ℝ) : WithBot ℝ :=
  if 0 < w then
    if ∑ i, ((c i).map fun t => Real.exp (t / w)).unbotD 0 = 0 then ⊥
    else ((w * Real.log (∑ i, ((c i).map fun t => Real.exp (t / w)).unbotD 0) : ℝ) :
      WithBot ℝ)
  else Finset.univ.sup c

/-- README 2.3: a candidate price on the sites `ι` over `K`: a value in `ℝ ∪ {−∞}` for every
index type `X`, every family of data on `X` and every tensor `T : X → K`. The laws of a price
constrain its values at layouts of finite index types only. -/
abbrev PriceFn (K ι : Type*) : Type _ :=
  ∀ X : Type, (ι → Setoid X) → (X → K) → WithBot ℝ

/-- README 2.3: `P` is a price at the tariff `C` on the sites `ι` at the width function `W`
(`W(u) ≥ 0` for nonempty finite `u`, `W({a}) = 0`): on layouts of finite index types it is `−∞`
exactly at the zero tensor, additive under products, moves by `charge|c|` under scaling by `c`,
rises by at most `charge‖A‖_op` under a local matrix `A`, satisfies the direct-sum law at width
`W(u) + c_C` for block families on every nonempty finite `u` containing the support, and rises by
at most `W({a, b}) · ln |X'|` when a leg `X'` moves from `a` to `b`. -/
structure IsPrice {K ι : Type*} [Field K] (C : Tariff K) (W : Finset ι → ℝ) (P : PriceFn K ι) :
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

section LocalPrices

/-! The local prices of ArithmeticTensorPrices 8.1–8.4, restated. -/

variable {K : Type*} [Field K] {ι : Type*}

/-- ArithmeticTensorPrices, Conventions (restated): a coordinate tensor is nonzero when some
coordinate is nonzero. -/
def IsNonzero {κ : Type*} (T : CoordTensor K κ) : Prop :=
  ∃ x, T.coeff x ≠ 0

/-- ArithmeticTensorPrices 8.3 (restated): padding a tensor on a finite set `S` of sites to a
larger finite set `S'`, the new sites getting dimension `1`. -/
def pad {S S' : Finset ι} (h : S ⊆ S') (T : CoordTensor K S) : CoordTensor K S' where
  dim s := if hs : (s : ι) ∈ S then T.dim ⟨s, hs⟩ else 1
  coeff x := T.coeff fun s => Fin.cast (by simp [s.2]) (x ⟨s, h s.2⟩)

/-- ArithmeticTensorPrices 8.1 (restated): the soft maximum in bits,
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
def IsIntegralRestriction (v : AbsoluteValue K ℝ) {κ : Type*} [Fintype κ]
    (U T : CoordTensor K κ) : Prop :=
  ∃ A : ∀ p, Matrix (Fin (U.dim p)) (Fin (T.dim p)) K,
    (∀ p i j, v (A p i j) ≤ 1) ∧ U.coeff = Matrix.kroneckerPi A *ᵥ T.coeff

/-- ArithmeticTensorPrices 8.2 (restated): tensors of one format form a block family when, at
every site, the indices occurring in the supports of two different members are disjoint. -/
def IsCoordBlockFamily {κ : Type*} {d : κ → ℕ} {m : ℕ} (f : Fin m → (∀ s, Fin (d s)) → K) :
    Prop :=
  ∀ i j, i ≠ j → ∀ x y, f i x ≠ 0 → f j y ≠ 0 → ∀ s, x s ≠ y s

/-- ArithmeticTensorPrices 8.3 (restated): a flexible price for a nonarchimedean absolute value
`v` on the sites `ι`: a value in `ℝ ∪ {−∞}` for every tensor on every finite set of sites, `−∞`
exactly at zero tensors, additive under the Kronecker product, moving by `log₂ v(c)` under scaling
by `c ≠ 0`, not increased by `O_v`-restrictions and unchanged by padding. -/
structure IsFlexiblePrice (v : AbsoluteValue K ℝ)
    (F : (S : Finset ι) → CoordTensor K S → WithBot ℝ) : Prop where
  /-- The absolute value is nonarchimedean. -/
  nonarchimedean : IsNonarchimedean v
  /-- The value `−∞` is taken exactly at zero tensors. -/
  eq_bot_iff : ∀ (S : Finset ι) (T : CoordTensor K S), F S T = ⊥ ↔ ¬ IsNonzero T
  /-- Additivity under the Kronecker product. -/
  map_mul : ∀ (S : Finset ι) (T U : CoordTensor K S), F S (T * U) = F S T + F S U
  /-- Scaling by `c ≠ 0` adds `log₂ v(c)`. -/
  map_smul : ∀ (S : Finset ι) (T : CoordTensor K S) (c : K), c ≠ 0 →
    F S ⟨T.dim, c • T.coeff⟩ = ((Real.logb 2 (v c) : ℝ) : WithBot ℝ) + F S T
  /-- Monotonicity under `O_v`-restrictions. -/
  mono : ∀ (S : Finset ι) (U T : CoordTensor K S), IsIntegralRestriction v U T → F S U ≤ F S T
  /-- Invariance under padding. -/
  map_pad : ∀ {S S' : Finset ι} (h : S ⊆ S') (T : CoordTensor K S), F S' (pad h T) = F S T

/-- ArithmeticTensorPrices 8.4 (restated): a local price for `v` at the width function `W`: a
flexible price with the exact direct-sum law `F(T₁ + ⋯ + T_m) = soft_(W S)(F T₁, …, F T_m)` in
bits for every block family on every nonempty finite set `S` of sites. -/
structure IsLocalPrice (v : AbsoluteValue K ℝ) (W : Finset ι → ℝ)
    (F : (S : Finset ι) → CoordTensor K S → WithBot ℝ) : Prop extends IsFlexiblePrice v F where
  /-- The width function is nonnegative on nonempty sets. -/
  width_nonneg : ∀ S : Finset ι, S.Nonempty → 0 ≤ W S
  /-- The width function vanishes on single sites. -/
  width_singleton : ∀ a : ι, W {a} = 0
  /-- The exact direct-sum law for block families. -/
  map_sum : ∀ S : Finset ι, S.Nonempty → ∀ (d : S → ℕ) (m : ℕ)
    (f : Fin m → (∀ s, Fin (d s)) → K), IsCoordBlockFamily f →
      F S ⟨d, ∑ i, f i⟩ = softMaxBits (W S) fun i => F S ⟨d, f i⟩

/-- README 2.5 (the grouping of SpectralPointsOfPlacedTensors 1.1, restated): the tensor on `J`
obtained from a tensor `T` with legs `I` by grouping the legs of each fibre of `σ : I → J` into one
leg. Its dimension at `j` is the number of index tuples on the fibre `σ⁻¹(j)`, the product of the
dimensions there (`1` for an empty fibre); an index at `j` is decoded into one index at each leg of
the fibre through the numbering `Fintype.equivFin` of those tuples. -/
def groupAlong {I J : Type*} [Fintype I] (σ : I → J) (T : CoordTensor K I) : CoordTensor K J where
  dim j := Fintype.card (∀ i : {i // σ i = j}, Fin (T.dim i))
  coeff x := T.coeff fun i =>
    (Fintype.equivFin (∀ k : {k // σ k = σ i}, Fin (T.dim k))).symm (x (σ i)) ⟨i, rfl⟩

/-- ArithmeticTensorPrices 8.6 (restated, README 2.5): the operator norm `sup_x ‖A x‖ / ‖x‖` of a
matrix for the norms `‖x‖ = (Σ_i v(x_i)²)^(1/2)` built from an absolute value `v` (the term at
`x = 0` is `0`, and the norm is `0` when there are no columns). -/
def l2OpNorm (v : AbsoluteValue K ℝ) {X Y : Type*} [Fintype X] [Fintype Y] (A : Matrix Y X K) : ℝ :=
  ⨆ x : X → K, √(∑ i, v ((A *ᵥ x) i) ^ 2) / √(∑ i, v (x i) ^ 2)

/-- ArithmeticTensorPrices 8.6 (restated, README 2.5): an archimedean local price at `(v, λ, W)`,
for an absolute value `v` that may be archimedean, a scale `λ` and a width function `W`: a value in
`ℝ ∪ {−∞}` for every tensor on every finite set of sites, unchanged by padding (a function of
placed tensors), `−∞` exactly at zero tensors, additive under the Kronecker product, moving by
`λ · log₂ v(c)` under scaling by `c ≠ 0`, raised by at most `λ · log₂ ‖c · ⊗_s A_s‖` (`−∞` when
that norm is `0`) by the operator `c · ⊗_s A_s` for the `ℓ²` norms, with the direct-sum law at
width `W(S) + λ/2` in bits for block families on every nonempty finite `S`, and raised by at most
`W({a, b}) · log₂ q` when a leg of dimension `q` moves from the site `a` to the site `b`. -/
structure IsArchLocalPrice (v : AbsoluteValue K ℝ) (lam : ℝ) (W : Finset ι → ℝ)
    (F : (S : Finset ι) → CoordTensor K S → WithBot ℝ) : Prop where
  /-- The width function is nonnegative on nonempty sets. -/
  width_nonneg : ∀ S : Finset ι, S.Nonempty → 0 ≤ W S
  /-- The width function vanishes on single sites. -/
  width_singleton : ∀ a : ι, W {a} = 0
  /-- Invariance under padding. -/
  map_pad : ∀ {S S' : Finset ι} (h : S ⊆ S') (T : CoordTensor K S), F S' (pad h T) = F S T
  /-- The value `−∞` is taken exactly at zero tensors. -/
  eq_bot_iff : ∀ (S : Finset ι) (T : CoordTensor K S), F S T = ⊥ ↔ ¬ IsNonzero T
  /-- Additivity under the Kronecker product. -/
  map_mul : ∀ (S : Finset ι) (T U : CoordTensor K S), F S (T * U) = F S T + F S U
  /-- Scaling by `c ≠ 0` adds `λ · log₂ v(c)`. -/
  map_smul : ∀ (S : Finset ι) (T : CoordTensor K S) (c : K), c ≠ 0 →
    F S ⟨T.dim, c • T.coeff⟩ = ((lam * Real.logb 2 (v c) : ℝ) : WithBot ℝ) + F S T
  /-- The operator `c · ⊗_s A_s` raises the value by at most `λ · log₂` of its `ℓ²` norm. -/
  map_local : ∀ (S : Finset ι) (U T : CoordTensor K S) (c : K)
    (A : ∀ p, Matrix (Fin (U.dim p)) (Fin (T.dim p)) K),
    U.coeff = c • (Matrix.kroneckerPi A *ᵥ T.coeff) →
      F S U ≤ F S T + if l2OpNorm v (c • Matrix.kroneckerPi A) = 0 then ⊥ else
        ((lam * Real.logb 2 (l2OpNorm v (c • Matrix.kroneckerPi A)) : ℝ) : WithBot ℝ)
  /-- The direct-sum law at width `W(S) + λ/2` for block families. -/
  map_sum : ∀ S : Finset ι, S.Nonempty → ∀ (d : S → ℕ) (m : ℕ)
    (f : Fin m → (∀ s, Fin (d s)) → K), IsCoordBlockFamily f →
      F S ⟨d, ∑ i, f i⟩ = softMaxBits (W S + lam / 2) fun i => F S ⟨d, f i⟩
  /-- Moving a leg of dimension `q` from `a` to `b`: the extra leg `none` of a tensor with legs
  `Option S` is grouped with the leg at `b` on one side and with the leg at `a` on the other. -/
  move : ∀ (S : Finset ι) (a b : ι) (ha : a ∈ S) (hb : b ∈ S) (T : CoordTensor K (Option S)),
    F S (groupAlong (fun o => o.elim ⟨b, hb⟩ id) T) ≤
      F S (groupAlong (fun o => o.elim ⟨a, ha⟩ id) T) +
        ((W {a, b} * Real.logb 2 (T.dim none) : ℝ) : WithBot ℝ)

end LocalPrices

section Dictionary

variable {K : Type} [Field K] {ι : Type}

/-- README 2.2: the dense layout of a coordinate tensor on a finite set `S` of sites: a site
`a ∈ S` sees the index at `a`, other sites see nothing. -/
def coordData (S : Finset ι) (d : S → ℕ) : ι → Setoid (∀ s : S, Fin (d s)) :=
  fun a => ⨅ h : a ∈ S, Setoid.ker fun x : (∀ s : S, Fin (d s)) => x ⟨a, h⟩

/-- README 2.4: a candidate price read as a function of placed tensors in bits:
`F(T) = P(dense layout of T, T) / ln 2`. -/
def toBits (P : PriceFn K ι) (S : Finset ι) (T : CoordTensor K S) : WithBot ℝ :=
  (P (∀ s : S, Fin (T.dim s)) (coordData S T.dim) T.coeff).map (· / Real.log 2)

/-- README 2.4(d), the dictionary at a nonarchimedean tariff `C` with absolute value `|·|` and
scale `λ`: for the absolute value `v = |·|^λ`, a price at `C` on the sites `ι` at `W`, read in
bits on dense layouts, is a local price for `v` at `W`; every local price for `v` at `W` arises so
from a price; and a price is determined on all layouts by its values on dense layouts. -/
theorem isPrice_iff_isLocalPrice (C : Tariff K) (hC : C.arch = false) (v : AbsoluteValue K ℝ)
    (hv : ∀ x, v x = C.abv x ^ C.scale) (W : Finset ι → ℝ) :
    (∀ P : PriceFn K ι, IsPrice C W P → IsLocalPrice v W (toBits P)) ∧
    (∀ F : (S : Finset ι) → CoordTensor K S → WithBot ℝ, IsLocalPrice v W F →
      ∃ P : PriceFn K ι, IsPrice C W P ∧ toBits P = F) ∧
    (∀ P P' : PriceFn K ι, IsPrice C W P → IsPrice C W P' → toBits P = toBits P' →
      ∀ (X : Type) [Fintype X] (L : ι → Setoid X), IsLayout L → P X L = P' X L) := by
  sorry

/-- README 2.5(e), the dictionary at an archimedean tariff `C` with absolute value `|·|` and scale
`λ`: a price at `C` on the sites `ι` at `W`, read in bits on dense layouts, is an archimedean local
price at `(|·|, λ, W)`; every archimedean local price at `(|·|, λ, W)` arises so from a price; and a
price is determined on all layouts by its values on dense layouts. -/
theorem isPrice_iff_isArchLocalPrice (C : Tariff K) (hC : C.arch = true) (W : Finset ι → ℝ) :
    (∀ P : PriceFn K ι, IsPrice C W P → IsArchLocalPrice C.abv C.scale W (toBits P)) ∧
    (∀ F : (S : Finset ι) → CoordTensor K S → WithBot ℝ, IsArchLocalPrice C.abv C.scale W F →
      ∃ P : PriceFn K ι, IsPrice C W P ∧ toBits P = F) ∧
    (∀ P P' : PriceFn K ι, IsPrice C W P → IsPrice C W P' → toBits P = toBits P' →
      ∀ (X : Type) [Fintype X] (L : ι → Setoid X), IsLayout L → P X L = P' X L) := by
  sorry

end Dictionary

/-! ## Layer 3: views, scores and scored prices -/

section ScoredPrices

variable {K : Type} [Field K] {ι X : Type}

/-- README 3.1: the push-forward of data along a map `f` of sites: a site `b` sees what every site
`a` with `f a = b` sees. -/
def mapData {ι' : Type} (f : ι → ι') (V : ι → Setoid X) : ι' → Setoid X :=
  fun b => ⨅ (a : ι) (_ : f a = b), V a

/-- README 3.1: the `n`-th power of the data, on `Fin n → X`: a site sees a word when it sees
each letter. -/
def powData (V : ι → Setoid X) (n : ℕ) : ι → Setoid (Fin n → X) :=
  fun a => ⨅ i : Fin n, Setoid.comap (fun x : Fin n → X => x i) (V a)

/-- README 3.2: a box for the data `V`: a set `B` containing every element that is matched, at
each site separately, by some element of `B`. -/
def IsBox (V : ι → Setoid X) (B : Set X) : Prop :=
  ∀ x, (∀ a, ∃ y ∈ B, V a x y) → x ∈ B

/-- README 3.2: the tuples of classes of the data `V`, one class at each site. -/
abbrev ClassTuple (V : ι → Setoid X) : Type :=
  ∀ a, Quotient (V a)

/-- README 3.2: the dense layout on the tuples of classes: a site sees its own coordinate. -/
def denseData (V : ι → Setoid X) : ι → Setoid (ClassTuple V) :=
  fun a => Setoid.ker fun t : ClassTuple V => t a

/-- README 3.2: the expansion `T̃(t) = Σ_(τ(x) = t) T(x)` of a tensor on `X` to the tuples of
classes, `τ(x)` being the tuple of classes of `x`. -/
def expand (V : ι → Setoid X) (T : X → K) : ClassTuple V → K :=
  fun t => ∑ᶠ x : {x : X // (fun a => Quotient.mk (V a) x) = t}, T x

/-- README 3.2: the unscored price `P(V, T)` of the data `V`, the price of the expansion on the
dense layout. -/
def viewPrice (P : PriceFn K ι) (V : ι → Setoid X) (T : X → K) : WithBot ℝ :=
  P (ClassTuple V) (denseData V) (expand V T)

/-- README 3.3: the real value `P°(V, s; T)` of the scored price: the supremum of
`(P(V^n, 1_B · T^⊗n) + b) / n` over `n ≥ 1`, boxes `B` of `V^n` and reals `b` equal to the total
score `Σ_i s(x_i)` at every `x ∈ B` with `T^⊗n(x) ≠ 0`, the members of value `−∞` omitted; `0`
when no member is real or the real members are unbounded. -/
def scoredPriceReal (P : PriceFn K ι) (V : ι → Setoid X) (s : X → ℝ) (T : X → K) : ℝ :=
  sSup {y : ℝ | ∃ n : ℕ, 0 < n ∧ ∃ B : Set (Fin n → X), IsBox (powData V n) B ∧ ∃ b : ℝ,
    (∀ x ∈ B, ∏ i, T (x i) ≠ 0 → ∑ i, s (x i) = b) ∧
    ∃ p : ℝ, viewPrice P (powData V n) (B.indicator fun x => ∏ i, T (x i)) = p ∧
      y = (p + b) / n}

end ScoredPrices

/-! ## Layer 5: hub prices and the volume per row -/

section Volume

/-- README, Conventions: the site space `ℝ × ℝ²` with the Euclidean norm; coordinate `0` is the
hub axis. -/
abbrev Site : Type := EuclideanSpace ℝ (Fin 3)

/-- README, Conventions: the transverse plane `ℝ²`. -/
abbrev Plane : Type := EuclideanSpace ℝ (Fin 2)

/-- README, Conventions: the hub `hub(J) = (J, 0)`. -/
def hub (J : ℝ) : Site :=
  !₂[J, 0, 0]

/-- README, Conventions: the cloud point `cloud_r(a) = (0, r · a)`. -/
def cloud (r : ℝ) (a : Plane) : Site :=
  !₂[0, r * a 0, r * a 1]

variable {K : Type} [Field K] {R X : Type}

/-- README 5.3: the data of the hub view `V_J = atom_(hub J)(R) × (cloud_r)_* V` on `R × X`: the
rows are seen at `hub(J)` and the columns at the cloud points. -/
def hubData (r J : ℝ) (R : Type) (V : Plane → Setoid X) : Site → Setoid (R × X) :=
  prodData (atomData (hub J) R) (mapData (cloud r) V)

/-- README 5.3: the real hub price `hub°_P(r, g, J) = P°(V_J, s ∘ pr₂; T)` of the generator with
column data `V` on the plane, score `s` and matrix `T`. -/
def hubPrice (P : PriceFn K Site) (r : ℝ) (V : Plane → Setoid X) (s : X → ℝ)
    (T : Matrix R X K) (J : ℝ) : ℝ :=
  scoredPriceReal P (hubData r J R V) (fun p => s p.2) (fun p => T p.1 p.2)

/-- README 5.3: the volume per row `v_P(r, g) = lim_(J → ∞) (hub°_P(r, g, J) − (J + c_C) · ln |R|)`
(Mathlib's `limUnder`, an arbitrary real when there is no limit), and `0` for empty `R`. -/
def volumePerRow [Fintype R] (C : Tariff K) (P : PriceFn K Site) (r : ℝ)
    (V : Plane → Setoid X) (s : X → ℝ) (T : Matrix R X K) : ℝ :=
  if IsEmpty R then 0
  else limUnder atTop fun J : ℝ =>
    hubPrice P r V s T J - (J + C.corr) * Real.log (Fintype.card R)

end Volume

/-! ## Layer 9: the Bose measure -/

section Bose

/-- README 9.1: the Bose density `β(r) = cosh(r/2) / (8π r sinh³(r/2))`, with `β(0) = 0`. -/
def boseDensity (r : ℝ) : ℝ :=
  Real.cosh (r / 2) / (8 * π * r * Real.sinh (r / 2) ^ 3)

/-- README 9.1: the capped density `β_q(r) = β(r) − q⁴ β(q r)`; `β_0 = β`. -/
def cappedBoseDensity (q : ℕ) (r : ℝ) : ℝ :=
  boseDensity r - (q : ℝ) ^ 4 * boseDensity (q * r)

/-- README 9.1: the Bose measure `B_q`, Lebesgue measure on the site space with density
`β_q(‖x‖)`. -/
def boseMeasure (q : ℕ) : Measure Site :=
  volume.withDensity fun x => ENNReal.ofReal (cappedBoseDensity q ‖x‖)

/-- README 9.1: the occupation partition function `Z_q(a) = Σ_n e^(−a n)` over the allowed
occupations `n` (every `n` for `q = 0`, `n < q` otherwise); Mathlib's `tsum`, `0` when the series
diverges. -/
def occupationPartition (q : ℕ) (a : ℝ) : ℝ :=
  ∑' n : {n : ℕ // q = 0 ∨ n < q}, Real.exp (-a * n)

/-- README 9.5(f): for `u` in the site space and `a > 0`, or for `q ≥ 1` and `a ≥ 0`, the hinge
integral `∫ (⟪u, x⟫ − a)⁺ dB_q(x)` is `‖u‖ · ln Z_q(a / ‖u‖)` (both sides `0` at `u = 0`). -/
theorem integral_hinge_boseMeasure (q : ℕ) (u : Site) {a : ℝ} (ha : 0 < a ∨ (1 ≤ q ∧ 0 ≤ a)) :
    ∫ x, max (⟪u, x⟫ - a) 0 ∂(boseMeasure q) =
      ‖u‖ * Real.log (occupationPartition q (a / ‖u‖)) := by
  sorry

/-- README 9.5(h): for `q ≥ 1` and every Borel function `f` on the site space, positively
homogeneous of degree one and bounded on the unit sphere (in particular every positively
homogeneous piecewise-linear `f`), `∫ f dB_q = √(2π) · (∫ f dγ) · ln q`, `γ` the standard
Gaussian. -/
theorem integral_boseMeasure_of_homogeneous {q : ℕ} (hq : 1 ≤ q) (f : Site → ℝ)
    (hf : Measurable f) (hhom : ∀ t : ℝ, 0 < t → ∀ x, f (t • x) = t * f x)
    (hbdd : ∃ M, ∀ x : Site, ‖x‖ = 1 → |f x| ≤ M) :
    ∫ x, f x ∂(boseMeasure q) = √(2 * π) * (∫ x, f x ∂(stdGaussian Site)) * Real.log q := by
  sorry

end Bose

/-! ## Layer 11: test profiles, taps, masks and reads -/

/-- README 11.5(6), the determination of the Bose measure by its hinge integrals: an s-finite Borel
measure `μ` on the site space with no mass at `0`, for which every hinge `k ↦ (⟪x, k⟫ − a)⁺` with
`a > 0` is integrable with the same integral as for `B_0`, is `B_0`. -/
theorem eq_boseMeasure_zero_of_integral_hinge_eq (μ : Measure Site) [SFinite μ] (h0 : μ {0} = 0)
    (h : ∀ (x : Site) (a : ℝ), 0 < a →
      Integrable (fun k => max (⟪x, k⟫ - a) 0) μ ∧
        ∫ k, max (⟪x, k⟫ - a) 0 ∂μ = ∫ k, max (⟪x, k⟫ - a) 0 ∂(boseMeasure 0)) :
    μ = boseMeasure 0 := by
  sorry

/-- README 11.5(7), the determination of a measure by its hinge integrals: on a separable real
Hilbert space `H`, two s-finite Borel measures with no mass at `0` are equal when every hinge
`k ↦ (⟪x, k⟫ − a)⁺` with `a > 0` is integrable for both, with a common integral `f(x, a)`, and
`a ↦ f(x, a)` is integrable on `(0, ∞)` for every `x`. Separability is second countability of
the topology. -/
theorem measure_eq_of_integral_hinge_eq {H : Type*} [NormedAddCommGroup H]
    [InnerProductSpace ℝ H] [CompleteSpace H] [SecondCountableTopology H] [MeasurableSpace H]
    [BorelSpace H] (μ μ' : Measure H) [SFinite μ] [SFinite μ'] (hμ0 : μ {0} = 0)
    (hμ'0 : μ' {0} = 0)
    (hμ : ∀ (x : H) (a : ℝ), 0 < a → Integrable (fun k => max (⟪x, k⟫ - a) 0) μ)
    (hμ' : ∀ (x : H) (a : ℝ), 0 < a → Integrable (fun k => max (⟪x, k⟫ - a) 0) μ')
    (heq : ∀ (x : H) (a : ℝ), 0 < a →
      ∫ k, max (⟪x, k⟫ - a) 0 ∂μ = ∫ k, max (⟪x, k⟫ - a) 0 ∂μ')
    (hint : ∀ x : H, IntegrableOn (fun a => ∫ k, max (⟪x, k⟫ - a) 0 ∂μ) (Set.Ioi 0)) :
    μ = μ' := by
  sorry

/-! ## Layer 12: the limit of the Bose density -/

/-- README 12.1: for an integer `d ≥ 1` put `L = ln d`, `D = 2 ln(2 + L)`, `δ = L + D` and
`ℓ = d · ln(1 / (1 − e^(−δ)))`. For every `p = (p₁, p₂) ∈ ℝ × ℝ²` with `p₁ ≥ 0`, with
`‖p‖ = max(|p₁|, ‖p₂‖)`, `‖x(p)‖ = ((δ + p₁)² + δ ‖p₂‖²)^(1/2)`,
`cone(p) = δ e^(ℓ + δ) β(‖x(p)‖)` and `ideal(p) = e^(−(p₁ + ‖p₂‖²/2)) / (2π)`,
`(1 + ‖p‖)⁵ · δ · |cone(p) − ideal(p)| ≤ 32 e² 7! / (2π)`. -/
theorem boseDensity_bound {d : ℕ} (hd : 1 ≤ d) {p₁ : ℝ} (hp₁ : 0 ≤ p₁) (p₂ : Plane) :
    let L := Real.log d
    let δ := L + 2 * Real.log (2 + L)
    let ℓ := d * Real.log (1 / (1 - Real.exp (-δ)))
    (1 + max |p₁| ‖p₂‖) ^ 5 * δ *
        |δ * Real.exp (ℓ + δ) * boseDensity √((δ + p₁) ^ 2 + δ * ‖p₂‖ ^ 2) -
          Real.exp (-(p₁ + ‖p₂‖ ^ 2 / 2)) / (2 * π)| ≤
      32 * Real.exp 2 * (Nat.factorial 7) / (2 * π) := by
  sorry

/-! ## Layer 13: the two-wire estimate -/

section Switch

/-- README 13.1: the tag points of the switch on the rows `R` with destinations `a` and `b`: the
origin, together with `a` and `b` when there are at least two rows. -/
def switchTags (R : Type) [Fintype R] (a b : Plane) : Set Plane :=
  {0} ∪ if 2 ≤ Fintype.card R then {a, b} else ∅

/-- README 13.1: the data of the switch on its columns `R × Fin 2` (branch `0` the wire to `a`,
branch `1` the wire to `b`): a tag point sees the branch of a column, and also its row when the
point is the destination of that branch; other points see nothing. -/
def switchData (R : Type) [Fintype R] (a b : Plane) : Plane → Setoid (R × Fin 2) :=
  fun p => ⨅ _ : p ∈ switchTags R a b, Setoid.ker fun c : R × Fin 2 =>
    (c.2, if (c.2 = 0 ∧ p = a) ∨ (c.2 = 1 ∧ p = b) then some c.1 else none)

/-- README 13.1: the score of the switch: `0` on branch `0` and `−s` on branch `1`. -/
def switchScore (R : Type) (s : ℝ) : R × Fin 2 → ℝ :=
  fun c => if c.2 = 0 then 0 else -s

/-- README 13.1: the matrix `(I | I)` of the switch, rows `R` and columns `R × Fin 2`. -/
def switchMatrix (K R : Type) [Field K] : Matrix R (R × Fin 2) K :=
  fun i c => if c.1 = i then 1 else 0

/-- README 13.1, the two-wire estimate: there is a constant `C₀ ≥ 0` such that for every finite
nonempty set `R` of rows, field `K`, nonarchimedean tariff `C` on `K`, price `P` at `C` on the site
space at the Gaussian width, `r > 0`, `a, b` in the plane and `s ∈ ℝ`, with `L = ln |R|`, the
volume per row of the switch is within `C₀ · r · (‖a‖ + ‖b‖) · ln(2 + L)` of the Gaussian call
price `∫ (r ‖a − b‖ √L z − s)⁺ dγ(z)`. -/
theorem exists_abs_volumePerRow_switch_sub_le :
    ∃ C₀ : ℝ, 0 ≤ C₀ ∧ ∀ (R : Type) [Fintype R] [Nonempty R] (K : Type) [Field K]
      (C : Tariff K), C.arch = false → ∀ P : PriceFn K Site, IsPrice C width P →
      ∀ r : ℝ, 0 < r → ∀ (a b : Plane) (s : ℝ),
        |volumePerRow C P r (switchData R a b) (switchScore R s) (switchMatrix K R) -
            ∫ z, max (r * ‖a - b‖ * √(Real.log (Fintype.card R)) * z - s) 0
              ∂(gaussianReal 0 1)| ≤
          C₀ * r * (‖a‖ + ‖b‖) * Real.log (2 + Real.log (Fintype.card R)) := by
  sorry

end Switch

end TauCetiRoadmap.ArithmeticTensorProductFormula
