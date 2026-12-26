module

public import Mathlib.Analysis.SpecialFunctions.Log.Base
public import TauCeti.Algebra.Order.AsymptoticSpectrum.Spectrum
public import TauCeti.Geometry.Euclidean.IntegralGeometry.IntrinsicVolume
public import TauCeti.LinearAlgebra.CoordTensor.Basic

/-!
# Planar prices in positive characteristic: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the few definitions they
need.

Tensors are Tau Ceti's coordinate tensors `TauCeti.CoordTensor R ι` (Kronecker product `*`,
restriction `TauCeti.CoordTensor.restrictLE`), spectral points are the members of
`TauCeti.asymptoticSpectrum` for restriction, and powers are `npowRec`. As in
SpectralPointsOfPlacedTensors and ArithmeticTensorPrices, a tensor on a finite set `S` of sites is
a coordinate tensor whose parties are the points of `S`: a placed tensor with its legs grouped at
their sites. A function of placed tensors (a local or geometric price) is a family of functions on
the tensors on the finite sets of sites. The plane is `EuclideanSpace ℝ (Fin 2)`, and the parties
`1, 2, 3, 4` of README Layer 3 are `0, 1, 2, 3` of `Fin 4`.

A roadmap file cannot import another, so the definitions of the suppliers that the statements use
are restated here under their names there: `IsNonzero`, `label`, `pad`, `IsPrice`, `PriceSystem`,
`PriceSystem.sharedBitPrice`, `firstIntrinsicVolume` and `HasCheapResolutions` of
SpectralPointsOfPlacedTensors (`label` over any type with `0` and `1`, so that it also gives the
crossing tensor over `ℤ`), and `softMax`, `IsIntegralRestriction`, `IsBlockFamily`,
`IsFlexiblePrice`, `IsLocalPrice`, `moveSites` and `IsGeometricPrice` of ArithmeticTensorPrices, in
the form ArithmeticTensorPricesPartII gives them. `crossingTensor` and `squareTensor` are the
tensors of SpectralPointsOfPlacedTensors 9.1 over a commutative ring.

Stated here:

* for every `m ≥ 2` the crossing has no exact resolution modulo `m` (README 3.3,
  `not_hasExactResolutionMod`);
* on a convex set of a real inner product space, the shared-bit price of every price system is the
  first intrinsic volume (README 5.2, `PriceSystem.sharedBitPrice_eq_firstIntrinsicVolume`);
* over every field: a geometric price (README 6.4(b), `exists_isGeometricPrice`), a price system on
  the plane with Euclidean wires and shared-bit price `V₁` (README 6.4(c),
  `exists_priceSystem_sharedBitPrice_eq`), Euclidean spectral points on finite planar sets (README
  6.4(d), `exists_spectralPoint_firstIntrinsicVolume_mul_logb_eq_dist`) and no cheap resolutions of
  the crossing (README 6.4(f), `not_hasCheapResolutions`).

Not statable at the pins: the planar dual-test prices of README 4.3 and 6.4(a), the passage from
minimal planar dual-test prices to geometric prices (README 5.4), and with them the equivalence of
the five planar forms (README 6.1), whose form `(P_L)_p` is a statement on dual-test prices. A
dual-test price is a function of placed tensors whose transaction law transports tensors along maps
of sites, which may send distinct legs to one site; that is the grouping of legs of
SpectralPointsOfPlacedTensors 1.1 (an encoding of products of index sets through
`finPiFinEquiv`), which neither Mathlib nor Tau Ceti has, and ArithmeticTensorPricesPartII leaves
its planar dual-test price (its 8.4(d)) out of its Lean file for the same reason. The other four planar
forms hold by 6.3 and 6.4 and are stated through them: `(P)_p`, `(S)_p` and `(N)_p` are
`exists_isGeometricPrice`, `exists_priceSystem_sharedBitPrice_eq` and `not_hasCheapResolutions` at
the algebraic closure of `𝔽_p` and at `𝔽_p`, and `(P′)_p` is
`exists_spectralPoint_firstIntrinsicVolume_mul_logb_eq_dist` at the algebraic closure of `𝔽_p`, with
`a = V₁(S)`, which is positive as `V₁(S) ≥ diam S > 0`; so neither they nor their equivalence is
restated. README 6.2 is the characteristic-`p` case of 6.4, and 6.4(e) follows from 6.4(d) at the
corners of a unit square; neither is restated. The reading of a price system as a local price for
the trivial absolute value, used in README 1.4 and 5.1, is ArithmeticTensorPrices 9.4 and is not
restated. The other targets of the README (among them the comparisons of Layer 1, the residue
reading of Layer 2 with its local certificates and polygons, 3.1, 3.2, the dual-test
statements of Layers 4 and 5, and joint convexity 5.1, which places several legs at one site) are
not restated here.
-/

@[expose] public section

noncomputable section

open TauCeti Filter
open scoped Matrix

namespace TauCetiRoadmap.PlanarPricesInPositiveCharacteristic

/-! ## Carriers of the suppliers -/

section Carriers

/-- SpectralPointsOfPlacedTensors, Conventions, restated: a tensor is nonzero when some
coordinate is nonzero. -/
def IsNonzero {K : Type*} [Field K] {ι : Type*} (T : CoordTensor K ι) : Prop :=
  ∃ x, T.coeff x ≠ 0

/-- SpectralPointsOfPlacedTensors 1.2, restated over any type with `0` and `1`: the label
`Δ_S(q)`, of dimension `q` at the parties of `S` and `1` elsewhere, with coordinate `1` where all
the indices at the parties of `S` agree and `0` elsewhere. For `S = {a, b}` with `a ≠ b` it is the
wire `E_ab(q)`. -/
def label {R : Type*} [Zero R] [One R] {ι : Type*} [DecidableEq ι] (S : Finset ι) (q : ℕ) :
    CoordTensor R ι where
  dim i := if i ∈ S then q else 1
  coeff x := if ∀ i ∈ S, ∀ j ∈ S, (x i : ℕ) = x j then 1 else 0

variable {K : Type*} [Field K] {X : Type*} [DecidableEq X]

/-- SpectralPointsOfPlacedTensors 1.1, restated: padding a tensor on a finite set `S` of sites to
a larger finite set `S'`, the new sites getting dimension `1`. -/
def pad {S S' : Finset X} (h : S ⊆ S') (T : CoordTensor K S) : CoordTensor K S' where
  dim s := if hs : (s : X) ∈ S then T.dim ⟨s, hs⟩ else 1
  coeff x := T.coeff fun s => Fin.cast (by simp [s.2]) (x ⟨s, h s.2⟩)

/-- ArithmeticTensorPricesPartII, restated: moving the sites of a tensor on a finite set `S` of
sites by a bijection `e` of the set of sites, giving the tensor on `e(S)` whose dimension and
coordinates at `e s` are those of `T` at `s`. -/
def moveSites (e : X ≃ X) {S : Finset X} (T : CoordTensor K S) :
    CoordTensor K (S.map e.toEmbedding) where
  dim s := T.dim ⟨e.symm s, Finset.mem_map_equiv.mp s.2⟩
  coeff x := T.coeff fun s => Fin.cast (by simp) (x ⟨e s, Finset.mem_map_of_mem _ s.2⟩)

/-- ArithmeticTensorPrices 8.1, restated: the soft maximum `soft_w` of a finite family in
`ℝ ∪ {-∞}`. For `w > 0` it is `w · log₂ Σ_i 2^(c_i / w)`, an entry `-∞` contributing `0`, and
`-∞` when every entry is `-∞`; for `w = 0` it is the maximum, `-∞` for the empty family.
(Negative `w`, which no width function takes on a nonempty set, is read as `0`.) -/
def softMax (w : ℝ) {m : ℕ} (c : Fin m → WithBot ℝ) : WithBot ℝ :=
  if 0 < w then
    if ∑ i, ((c i).map fun a => (2 : ℝ) ^ (a / w)).unbotD 0 = 0 then ⊥
    else ((w * Real.logb 2 (∑ i, ((c i).map fun a => (2 : ℝ) ^ (a / w)).unbotD 0) : ℝ) :
      WithBot ℝ)
  else Finset.univ.sup c

/-- ArithmeticTensorPrices, Conventions, restated: `U` is an `O_v`-restriction of `T`, for the
valuation ring `O_v = {x : v x ≤ 1}`, when `U = (⊗_s A_s) · T` with one matrix `A_s` over `O_v` at
each site. -/
def IsIntegralRestriction (v : AbsoluteValue K ℝ) {ι : Type*} [Fintype ι] [DecidableEq ι]
    (U T : CoordTensor K ι) : Prop :=
  ∃ A : ∀ p, Matrix (Fin (U.dim p)) (Fin (T.dim p)) K,
    (∀ p i j, v (A p i j) ≤ 1) ∧ U.coeff = Matrix.kroneckerPi A *ᵥ T.coeff

/-- ArithmeticTensorPrices 8.2, restated on the grouped indices: tensors `f₁, …, f_m` of one
format form a block family when, at every site, the indices occurring in the supports of two
different members are disjoint. -/
def IsBlockFamily {ι : Type*} {d : ι → ℕ} {m : ℕ} (f : Fin m → (∀ s, Fin (d s)) → K) : Prop :=
  ∀ i j, i ≠ j → ∀ x y, f i x ≠ 0 → f j y ≠ 0 → ∀ s, x s ≠ y s

/-- ArithmeticTensorPrices 8.3, restated: a flexible price for a nonarchimedean absolute value `v`
on the set `X` of sites: a value in `ℝ ∪ {-∞}` for every tensor on every finite set of sites,
`-∞` exactly at zero tensors, additive under `⊗`, moving by `log₂ v(c)` under scaling by `c ≠ 0`,
not increased by `O_v`-restrictions, and unchanged by padding. -/
structure IsFlexiblePrice (v : AbsoluteValue K ℝ)
    (F : (S : Finset X) → CoordTensor K S → WithBot ℝ) : Prop where
  /-- The absolute value is nonarchimedean. -/
  nonarchimedean : IsNonarchimedean v
  /-- The value `-∞` is taken exactly at zero tensors. -/
  eq_bot_iff : ∀ (S : Finset X) (T : CoordTensor K S), F S T = ⊥ ↔ ¬ IsNonzero T
  /-- Additivity under the Kronecker product. -/
  map_mul : ∀ (S : Finset X) (T U : CoordTensor K S), F S (T * U) = F S T + F S U
  /-- Scaling by `c ≠ 0` adds `log₂ v(c)`. -/
  map_smul : ∀ (S : Finset X) (T : CoordTensor K S) (c : K), c ≠ 0 →
    F S ⟨T.dim, c • T.coeff⟩ = ((Real.logb 2 (v c) : ℝ) : WithBot ℝ) + F S T
  /-- Monotonicity under `O_v`-restrictions. -/
  mono : ∀ (S : Finset X) (U T : CoordTensor K S), IsIntegralRestriction v U T → F S U ≤ F S T
  /-- Invariance under padding. -/
  map_pad : ∀ {S S' : Finset X} (h : S ⊆ S') (T : CoordTensor K S), F S' (pad h T) = F S T

/-- ArithmeticTensorPrices 8.4, restated: a local price for `v` at the width function `W`
(`W S ≥ 0` for nonempty `S`, `W {a} = 0`) is a flexible price with the exact direct-sum law
`F(T₁ + ⋯ + T_m) = soft_(W S)(F T₁, …, F T_m)` for every block family on every nonempty finite
`S`. -/
structure IsLocalPrice (v : AbsoluteValue K ℝ) (W : Finset X → ℝ)
    (F : (S : Finset X) → CoordTensor K S → WithBot ℝ) : Prop extends IsFlexiblePrice v F where
  /-- The width function is nonnegative on nonempty sets. -/
  width_nonneg : ∀ S : Finset X, S.Nonempty → 0 ≤ W S
  /-- The width function vanishes on single points. -/
  width_singleton : ∀ a : X, W {a} = 0
  /-- The exact direct-sum law for block families. -/
  map_sum : ∀ S : Finset X, S.Nonempty → ∀ (d : S → ℕ) (m : ℕ)
    (f : Fin m → (∀ s, Fin (d s)) → K), IsBlockFamily f →
      F S ⟨d, ∑ i, f i⟩ = softMax (W S) fun i => F S ⟨d, f i⟩

end Carriers

section Prices

variable {K : Type*} [Field K] {J : Type*} [Fintype J] [DecidableEq J]

/-- SpectralPointsOfPlacedTensors 4.1, restated: a price on the parties `J`: a real function on
tensors that, on nonzero tensors, is monotone under restriction, additive under the Kronecker
product, and has a sum constant `c ≥ 0` for ordinary sums of tensors of one format. -/
structure IsPrice (H : CoordTensor K J → ℝ) : Prop where
  /-- Monotone under restriction on nonzero tensors. -/
  mono : ∀ {U T : CoordTensor K J}, IsNonzero U → IsNonzero T → U.restrictLE T → H U ≤ H T
  /-- Additive under the Kronecker product on nonzero tensors. -/
  map_mul : ∀ {T U : CoordTensor K J}, IsNonzero T → IsNonzero U → H (T * U) = H T + H U
  /-- A sum constant for ordinary sums of nonzero tensors of one format. -/
  exists_sum_const : ∃ c : ℝ, 0 ≤ c ∧ ∀ (n : J → ℕ) (f g : (∀ i, Fin (n i)) → K),
    IsNonzero (⟨n, f⟩ : CoordTensor K J) → IsNonzero (⟨n, g⟩ : CoordTensor K J) →
      IsNonzero (⟨n, f + g⟩ : CoordTensor K J) →
        H ⟨n, f + g⟩ ≤ max (H ⟨n, f⟩) (H ⟨n, g⟩) + c

end Prices

section PriceSystems

/-- SpectralPointsOfPlacedTensors 5.1, restated: a price system on a pseudometric space `X` over
`K`: a price on every finite set of at least two points, the zero function on sets of at most one
point, the value `0` at zero tensors, compatibility with padding on nonzero tensors, and the value
`d(a, b)` at the binary wire between distinct points `a`, `b`. -/
structure PriceSystem (K : Type*) [Field K] (X : Type*) [PseudoMetricSpace X] [DecidableEq X]
    where
  /-- The price on each finite set of sites. -/
  price : (S : Finset X) → CoordTensor K S → ℝ
  /-- On at least two points it is a price. -/
  isPrice : ∀ S : Finset X, 2 ≤ S.card → IsPrice (price S)
  /-- On at most one point it is zero. -/
  price_eq_zero_of_card_le_one : ∀ S : Finset X, S.card ≤ 1 → price S = 0
  /-- It vanishes at zero tensors. -/
  price_eq_zero_of_not_isNonzero : ∀ (S : Finset X) (T : CoordTensor K S),
    ¬ IsNonzero T → price S T = 0
  /-- Padding does not change the price of a nonzero tensor. -/
  price_pad : ∀ {S S' : Finset X} (h : S ⊆ S') (T : CoordTensor K S),
    IsNonzero T → price S' (pad h T) = price S T
  /-- The binary wire between distinct points costs their distance. -/
  price_wire : ∀ a b : X, a ≠ b →
    price {a, b} (label (Finset.univ : Finset ({a, b} : Finset X)) 2) = dist a b

variable {K : Type*} [Field K] {X : Type*} [PseudoMetricSpace X] [DecidableEq X]

/-- SpectralPointsOfPlacedTensors 5.1, restated: the shared-bit price `δ(S) = H_S(Δ_S(2))` of a
finite set `S`; it is `0` when `S` has at most one point. -/
def PriceSystem.sharedBitPrice (H : PriceSystem K X) (S : Finset X) : ℝ :=
  H.price S (label Finset.univ 2)

end PriceSystems

section FirstIntrinsicVolume

/-- SpectralPointsOfPlacedTensors 8.1, restated: the first intrinsic volume `V₁(S)` of a finite set
`S` in a real inner product space, the Tau Ceti intrinsic volume `TauCeti.intrinsicVolume 1` of the
convex hull of `S`, read in `ℝ^d` through the standard orthonormal basis of the span of `S`
(`d` its dimension). It is the length of a segment, half the perimeter of a triangle and `0` for a
point. -/
def firstIntrinsicVolume {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (S : Finset E) : ℝ :=
  TauCeti.intrinsicVolume 1
    ((stdOrthonormalBasis ℝ (Submodule.span ℝ (S : Set E))).repr ''
      {v | (v : E) ∈ convexHull ℝ (S : Set E)})

variable {K : Type*} [Field K]

/-- ArithmeticTensorPrices 8.5, restated: a geometric price over `K` is a local price for the
trivial absolute value of `K` on the plane at the width function `V₁` that is positively
homogeneous: dilating the sites by a factor `a > 0` multiplies its value by `a` (the value `-∞`
staying `-∞`). -/
structure IsGeometricPrice [DecidableEq K]
    (H : (S : Finset (EuclideanSpace ℝ (Fin 2))) → CoordTensor K S → WithBot ℝ) : Prop
    extends IsLocalPrice AbsoluteValue.trivial firstIntrinsicVolume H where
  /-- Positive homogeneity under dilations of the sites. -/
  map_dilate : ∀ (a : ℝ) (ha : 0 < a) (S : Finset (EuclideanSpace ℝ (Fin 2)))
    (T : CoordTensor K S),
    H (S.map (LinearEquiv.smulOfNeZero ℝ _ a ha.ne').toEquiv.toEmbedding)
        (moveSites (LinearEquiv.smulOfNeZero ℝ _ a ha.ne').toEquiv T) =
      (H S T).map (a * ·)

end FirstIntrinsicVolume

section Crossing

/-- SpectralPointsOfPlacedTensors 9.1, over a commutative ring `R`: the crossing tensor, the
`w`-th power of the product of the binary wires `0–2` and `1–3` on the parties `0, 1, 2, 3`. It
has the format of `X_w` and differs from it by a relabelling of the indices at each party. -/
def crossingTensor (R : Type*) [CommRing R] (w : ℕ) : CoordTensor R (Fin 4) :=
  npowRec w (label {0, 2} 2 * label {1, 3} 2)

/-- SpectralPointsOfPlacedTensors 9.1, over a commutative ring `R`: the tensor
`Y₁^⊗u ⊗ Y₂^⊗v`, where `Y₁` is the product of the binary wires `0–1` and `2–3` and `Y₂` that of
`1–2` and `3–0`; its restrictions by four tables are the square terms of widths `(u, v)`. -/
def squareTensor (R : Type*) [CommRing R] (u v : ℕ) : CoordTensor R (Fin 4) :=
  npowRec u (label {0, 1} 2 * label {2, 3} 2) * npowRec v (label {1, 2} 2 * label {3, 0} 2)

variable (K : Type*) [Field K]

/-- SpectralPointsOfPlacedTensors 9.2, restated: the crossing has cheap resolutions over `K` when
for every `D ≥ 1` and all large `w`, the crossing tensor `X_w`, the `w`-th power of the product of
the binary wires `0–2` and `1–3`, is an ordinary sum of at most `2^(w/D)` square terms of load at
most `w`: tensors of its format that are restrictions of `Y₁^u ⊗ Y₂^v` with `u + v ≤ w`, where `Y₁`
is the product of the binary wires `0–1` and `2–3` and `Y₂` that of `1–2` and `3–0`. -/
def HasCheapResolutions : Prop :=
  ∀ D : ℕ, 1 ≤ D → ∀ᶠ w : ℕ in atTop,
    ∃ (m : ℕ) (f : Fin m → (∀ i, Fin ((npowRec w
        (label {0, 2} 2 * label {1, 3} 2 : CoordTensor K (Fin 4))).dim i)) → K) (u v : Fin m → ℕ),
      (m : ℝ) ≤ 2 ^ ((w : ℝ) / D) ∧
      (npowRec w (label {0, 2} 2 * label {1, 3} 2 : CoordTensor K (Fin 4))).coeff = ∑ k, f k ∧
      ∀ k, u k + v k ≤ w ∧
        (⟨_, f k⟩ : CoordTensor K (Fin 4)).restrictLE
          (npowRec (u k) (label {0, 1} 2 * label {2, 3} 2) *
            npowRec (v k) (label {1, 2} 2 * label {3, 0} 2))

end Crossing

/-! ## Layer 3: Exact resolutions of the crossing modulo an integer -/

/-- README 3.1: the crossing has an exact resolution modulo `m` when for every `D ≥ 1` and all
large `w` there are at most `2^⌊w/D⌋` square terms of load at most `w`, contractions of four
integral tables bounded by `2^w` in absolute value with `Y₁^⊗u ⊗ Y₂^⊗v`, whose sum is congruent to
`X_w` modulo `m` at every coordinate. -/
def HasExactResolutionMod (m : ℕ) : Prop :=
  ∀ D : ℕ, 1 ≤ D → ∀ᶠ w : ℕ in atTop,
    ∃ (n : ℕ) (u v : Fin n → ℕ)
      (t : ∀ k p, Matrix (Fin ((crossingTensor ℤ w).dim p))
        (Fin ((squareTensor ℤ (u k) (v k)).dim p)) ℤ),
      n ≤ 2 ^ (w / D) ∧
      (∀ k, u k + v k ≤ w ∧ ∀ p i j, |t k p i j| ≤ 2 ^ w) ∧
      ∀ x, (((crossingTensor ℤ w).coeff x : ℤ) : ZMod m) =
        (((∑ k, Matrix.kroneckerPi (t k) *ᵥ (squareTensor ℤ (u k) (v k)).coeff) x : ℤ) : ZMod m)

/-- README 3.3: for every integer `m ≥ 2` the crossing has no exact resolution modulo `m`: for
some `D ≥ 1`, for infinitely many `w`, no sum of at most `2^⌊w/D⌋` square terms of load at most
`w` with integral tables bounded by `2^w` is congruent to `X_w` modulo `m`. -/
theorem not_hasExactResolutionMod {m : ℕ} (hm : 2 ≤ m) : ¬ HasExactResolutionMod m := by
  sorry

/-! ## Layer 5: Convexity, the shared bit and geometric prices from dual-test prices -/

section SharedBit

variable {K : Type*} [Field K] {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [DecidableEq E]

/-- README 5.2: let `C` be a convex set in a real inner product space `E` and `H` a price system
over a field `K` on `C` with the distance of `E`. Then its shared-bit price is the first intrinsic
volume: `δ(S) = V₁(S)` for every nonempty finite `S ⊆ C`. -/
theorem PriceSystem.sharedBitPrice_eq_firstIntrinsicVolume {C : Set E} (hC : Convex ℝ C)
    (H : PriceSystem K C) {S : Finset C} (hS : S.Nonempty) :
    H.sharedBitPrice S = firstIntrinsicVolume (S.map (Function.Embedding.subtype (· ∈ C))) := by
  sorry

end SharedBit

/-! ## Layer 6: The planar forms -/

section EveryField

variable (K : Type*) [Field K]

/-- README 6.4(b): over every field `K` there is a geometric price. -/
theorem exists_isGeometricPrice [DecidableEq K] :
    ∃ H : (S : Finset (EuclideanSpace ℝ (Fin 2))) → CoordTensor K S → WithBot ℝ,
      IsGeometricPrice H := by
  sorry

/-- README 6.4(c), for one price system: over every field `K` there is a price system on the plane
whose wire pseudometric is the Euclidean distance (built into `PriceSystem`), and its shared-bit
price is the first intrinsic volume `V₁`, by the second clause of 6.4(c) (README 5.2 with
`C = ℝ²`). -/
theorem exists_priceSystem_sharedBitPrice_eq :
    ∃ H : PriceSystem K (EuclideanSpace ℝ (Fin 2)),
      ∀ S, H.sharedBitPrice S = firstIntrinsicVolume S := by
  sorry

/-- README 6.4(d): over every field `K`, every finite set `S` of at least two points of the plane
carries a spectral point `F` over `K` with `V₁(S) · log₂ F(E_xy(2)) = ‖x - y‖` for all distinct
`x, y ∈ S`. -/
theorem exists_spectralPoint_firstIntrinsicVolume_mul_logb_eq_dist
    (S : Finset (EuclideanSpace ℝ (Fin 2))) (hS : 2 ≤ S.card) :
    ∃ F ∈ asymptoticSpectrum (CoordTensor.restrictLE : CoordTensor K S → _ → Prop),
      ∀ x y : S, x ≠ y →
        firstIntrinsicVolume S * Real.logb 2 (F (label {x, y} 2)) =
          dist (x : EuclideanSpace ℝ (Fin 2)) y := by
  sorry

/-- README 6.4(f): over every field `K` the crossing has no cheap resolutions. -/
theorem not_hasCheapResolutions : ¬ HasCheapResolutions K := by
  sorry

end EveryField

end TauCetiRoadmap.PlanarPricesInPositiveCharacteristic
