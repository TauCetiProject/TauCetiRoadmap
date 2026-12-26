module

public import Mathlib.Analysis.SpecialFunctions.Log.Base
public import Mathlib.NumberTheory.Zsqrtd.GaussianInt
public import TauCeti.Algebra.Order.AsymptoticSpectrum.Spectrum
public import TauCeti.Geometry.Euclidean.IntegralGeometry.IntrinsicVolume
public import TauCeti.LinearAlgebra.CoordTensor.Basic
public import TauCeti.NumberTheory.NumberField.Global.Places.Basic

/-!
# Arithmetic tensor prices, part II: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the few definitions they
need.

Tensors are Tau Ceti's coordinate tensors `TauCeti.CoordTensor K ι` (Kronecker product `*`,
restriction `TauCeti.CoordTensor.restrictLE`), and powers are `npowRec`. As in
ArithmeticTensorPrices and SpectralPointsOfPlacedTensors, a tensor on a finite set `S` of sites is a
coordinate tensor whose parties are the points of `S`: a placed tensor with its legs grouped at
their sites. A function of placed tensors (a flexible, local or geometric price) is a family of
functions on the tensors on the finite sets of sites. The plane is `EuclideanSpace ℝ (Fin 2)`. The
parties `1, 2, 3, 4` of README Layers 5 and 8 are `0, 1, 2, 3` of `Fin 4` here.

The definitions `IsNonzero`, `pad`, `softMax`, `IsIntegralRestriction`, `IsBlockFamily`,
`IsFlexiblePrice`, `IsLocalPrice`, `archNorm`, `arch`, `HasArchObstruction`, `HeightInequality`,
`IsSample`, `IsPClose`, `IsDyadic`, `IsDyadicOfHeight` and `DyadicLE` restate those of
ArithmeticTensorPrices, and `label`, `IsPrice`, `HasExactSupply`, `HasShortSupply`, `upperPrice`,
`firstIntrinsicVolume`, `PriceSystem`, `PriceSystem.sharedBitPrice` and `HasCheapResolutions` those
of SpectralPointsOfPlacedTensors, which a roadmap file cannot import. Spectral points are the
members of `TauCeti.asymptoticSpectrum` for restriction, as there. The geometric prices
(`IsGeometricPrice`), the local weights `n_v` (`localWeight`) and the product formula
(`ProductFormulaAt`) of ArithmeticTensorPrices 8.5 and 12.1, which its file does not state, and
the crossing rule of its 5.1 (`CrossingRule`) are written here from its README.

Stated here:

* translation invariance of local prices on a real normed space (README 1.2(a),
  `IsLocalPrice.map_addRight`);
* the obstruction implies the height inequality (README 2.1,
  `IsLocalPrice.heightInequality_of_hasArchObstruction`);
* the height inequality and the upper-price bound imply the product formula (README 2.2,
  `IsGeometricPrice.productFormulaAt`);
* the product formula passes to subfields (README 2.3(a), `ProductFormulaAt.comp`) and, from the
  number fields containing `i`, to one geometric price over every field of characteristic `0`
  algebraic over `ℚ` (README 2.4(a), `exists_isGeometricPrice_forall_productFormulaAt`);
* placewise choice for geometric prices with the obstruction at natural rates (README 3.1,
  `IsGeometricPrice.placewise_choice`);
* duality of `⪯₂` and modular functionals (README 5.2,
  `dyadicLE_iff_forall_isModularFunctional`);
* the wire laws of prices (README 6.1, `IsPrice.isBusemannConvex_and_crossingInequality`);
* the tensor-free metric theorem (README 6.2(a), `IsWireMetricClass.dist_mem`);
* the failure of the two-error crossing rule (README 8.1, `not_crossingRule`) and a modular
  functional with a non-tree wire pseudometric (README 8.2(a),
  `exists_isModularFunctional_not_treeLike`);
* a geometric price over `ℂ` with the height property (README 9.1,
  `exists_isGeometricPrice_hasHeightProperty`);
* a geometric price over every number field with the archimedean obstruction at all rates and
  the bound by the upper price over `ℂ` (README 9.2(a),
  `exists_isGeometricPrice_hasArchObstruction`);
* a spectral point on four parties over `ℚ` with a non-tree wire pseudometric (README 9.3(a),
  `exists_spectralPoint_not_treeLike`);
* a Euclidean price system with shared-bit price `V₁` over every field of characteristic `0`
  (README 9.3(b), `exists_priceSystem_sharedBitPrice_eq`), and no cheap resolutions of the
  crossing there (README 9.3(c), `not_hasCheapResolutions`).

Not statable at the pins: joint convexity of local prices in the placement (README 1.1), the
subadditivity of geometric prices in the placement (README 1.2(b)), the dual-test price on the plane
(README 8.4(d)) and residue recovery (README 3.3), and with it README 9.2(b) as a whole. Each
places several legs of a tensor at one site: the convex combination `(1 - t) x + t y` or the sum
`x + y` of two placements, the transport of tensors along maps of sites in the transaction law of
a dual-test price, and the midpoint placement of the midpoint rule may send distinct legs to one
point. That is the grouping of legs of SpectralPointsOfPlacedTensors 1.1 (an encoding of products of
index sets through `finPiFinEquiv`), which neither Mathlib nor Tau Ceti has. The statable parts of
README 9.2(b), the obstruction, the height inequality, the upper-price bound, the product formula
and placewise choice, are `exists_isGeometricPrice_hasArchObstruction` with
`IsLocalPrice.heightInequality_of_hasArchObstruction`, `IsGeometricPrice.productFormulaAt` and
`IsGeometricPrice.placewise_choice`; residue recovery is the one clause that is not statable.
The first sentence of README 9.2(c) is not restated: it is the conclusion of
`exists_isGeometricPrice_forall_productFormulaAt`, whose hypothesis
`exists_isGeometricPrice_hasArchObstruction` (at the inclusion of each number field `K ⊆ ℂ`),
`IsLocalPrice.heightInequality_of_hasArchObstruction` and `IsGeometricPrice.productFormulaAt`
give. The other targets of the README are not restated here.
-/

@[expose] public section

noncomputable section

open TauCeti Filter IsDedekindDomain NumberField
open scoped NumberField Matrix

namespace TauCetiRoadmap.ArithmeticTensorPricesPartII

/-! ## Carriers of the suppliers -/

section Carriers

variable {K : Type*} [Field K]

/-- A tensor is nonzero when some coordinate is nonzero (SpectralPointsOfPlacedTensors,
Conventions, restated). -/
def IsNonzero {ι : Type*} (T : CoordTensor K ι) : Prop :=
  ∃ x, T.coeff x ≠ 0

/-- SpectralPointsOfPlacedTensors 1.2, restated: the label `Δ_S(q)`, of dimension `q` at the
parties of `S` and `1` elsewhere, with coordinate `1` where all the indices at the parties of `S`
agree and `0` elsewhere. For `S = {a, b}` with `a ≠ b` it is the wire `E_ab(q)`. -/
def label {ι : Type*} [DecidableEq ι] (S : Finset ι) (q : ℕ) : CoordTensor K ι where
  dim i := if i ∈ S then q else 1
  coeff x := if ∀ i ∈ S, ∀ j ∈ S, (x i : ℕ) = x j then 1 else 0

variable {X : Type*} [DecidableEq X]

/-- Padding a tensor on a finite set `S` of sites to a larger finite set `S'`, the new sites
getting dimension `1` (SpectralPointsOfPlacedTensors 1.1, restated). -/
def pad {S S' : Finset X} (h : S ⊆ S') (T : CoordTensor K S) : CoordTensor K S' where
  dim s := if hs : (s : X) ∈ S then T.dim ⟨s, hs⟩ else 1
  coeff x := T.coeff fun s => Fin.cast (by simp [s.2]) (x ⟨s, h s.2⟩)

/-- Moving the sites of a tensor on a finite set `S` of sites by a bijection `e` of the set of
sites: the tensor on `e(S)` whose dimension and coordinates at `e s` are those of `T` at `s`. -/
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

/-! ## Layer 1: Local prices in the placement -/

/-- README 1.2(a), translation invariance: let `E` be a real normed space and `W` a width function
on `E` with `W {a, b} = ‖a - b‖` for all `a, b`. Every local price `F` at `W`, for an absolute value
`v` of a field `A` (nonarchimedean, as a local price requires), is unchanged when the sites of a
tensor are translated by any `c ∈ E`. -/
theorem IsLocalPrice.map_addRight {A : Type*} [Field A] {E : Type*} [NormedAddCommGroup E]
    [NormedSpace ℝ E] [DecidableEq E] {v : AbsoluteValue A ℝ} {W : Finset E → ℝ}
    (hW : ∀ a b : E, W {a, b} = ‖a - b‖)
    {F : (S : Finset E) → CoordTensor A S → WithBot ℝ} (hF : IsLocalPrice v W F) (c : E)
    (S : Finset E) (T : CoordTensor A S) :
    F (S.map (Equiv.addRight c).toEmbedding) (moveSites (Equiv.addRight c) T) = F S T := by
  sorry

/-! ## Layer 2: The arithmetic predicates of one price -/

section Predicates

variable {K : Type*} [Field K] [NumberField K] {X : Type*} [DecidableEq X]

/-- ArithmeticTensorPrices, Conventions, restated: at an infinite place `w`, the Euclidean norm
`‖f‖_w` of a finite family of elements of `K` under an embedding inducing `w`. -/
def archNorm (w : InfinitePlace K) {κ : Type*} [Fintype κ] (f : κ → K) : ℝ :=
  √(∑ x, w (f x) ^ 2)

/-- ArithmeticTensorPrices, Conventions, restated:
`arch(f) = Σ_(w | ∞) n_w log₂ ‖f‖_w`, with `n_w = mult w / [K : ℚ]`. -/
def arch {κ : Type*} [Fintype κ] (f : κ → K) : ℝ :=
  ∑ w : InfinitePlace K, (w.mult : ℝ) / Module.finrank ℚ K * Real.logb 2 (archNorm w f)

/-- ArithmeticTensorPrices 11.1, restated: `H` has the archimedean obstruction at the tensor `T`
at rates `(α, γ)` when it is not the case that every power `T^⊗k` is `E + Z` with
`‖E‖_w ≤ 2^(-α k)` at every infinite place `w` and `H(Z) ≤ k (H(T) - γ)`. -/
def HasArchObstruction (H : (S : Finset X) → CoordTensor K S → WithBot ℝ) (S : Finset X)
    (T : CoordTensor K S) (α γ : ℝ) : Prop :=
  ¬ ∀ k : ℕ, ∃ E Z : (∀ s, Fin ((npowRec k T).dim s)) → K,
    (npowRec k T).coeff = E + Z ∧ (∀ w : InfinitePlace K, archNorm w E ≤ 2 ^ (-(α * k))) ∧
      H S ⟨_, Z⟩ + ((k * γ : ℝ) : WithBot ℝ) ≤ k • H S T

/-- ArithmeticTensorPrices 11.1, restated: `H` satisfies the height inequality at `T` with bound
`c` when, for every finite set `s` of finite places, all reals `β_v` and every `δ > 0`, if for
infinitely many `k` and every `v ∈ s` some `Z_v` has `H(Z_v) ≤ k (H(T) - δ)` and
`normAbs v ((T^⊗k - Z_v)_x) ≤ 2^(k β_v)` at every entry, then `Σ_(v ∈ s) β_v + arch(T) ≥ c`. In
the notation of the README `β_v = n_v a_v`; the height inequality is the bound `0`. -/
def HeightInequality (H : (S : Finset X) → CoordTensor K S → WithBot ℝ) (S : Finset X)
    (T : CoordTensor K S) (c : ℝ) : Prop :=
  ∀ (s : Finset (HeightOneSpectrum (𝓞 K))) (β : HeightOneSpectrum (𝓞 K) → ℝ) (δ : ℝ), 0 < δ →
    (∃ᶠ k in atTop, ∀ v ∈ s, ∃ Z : (∀ s, Fin ((npowRec k T).dim s)) → K,
      H S ⟨_, Z⟩ + ((k * δ : ℝ) : WithBot ℝ) ≤ k • H S T ∧
        ∀ x, GlobalNumberFields.normAbs (Sum.inl v) ((npowRec k T).coeff x - Z x) ≤
          2 ^ (k * β v)) →
    c ≤ ∑ v ∈ s, β v + arch T.coeff

/-- README 2.1, the obstruction implies the height inequality: let `K` be a number field, `W` a
width function on a set `X` of sites, `H` a local price for the trivial absolute value of `K` at
`W`, and `α, γ > 0`. If `H` has the archimedean obstruction at rates `(α, γ)` at every nonzero
integral tensor, it satisfies the height inequality at every nonzero integral tensor. -/
theorem IsLocalPrice.heightInequality_of_hasArchObstruction [DecidableEq K]
    {W : Finset X → ℝ} {H : (S : Finset X) → CoordTensor K S → WithBot ℝ}
    (hH : IsLocalPrice AbsoluteValue.trivial W H) {α γ : ℝ} (hα : 0 < α) (hγ : 0 < γ)
    (hobs : ∀ (S : Finset X) (T : CoordTensor K S), IsNonzero T →
      (∀ x, IsIntegral ℤ (T.coeff x)) → HasArchObstruction H S T α γ)
    (S : Finset X) (T : CoordTensor K S) (hT : IsNonzero T)
    (hTi : ∀ x, IsIntegral ℤ (T.coeff x)) :
    HeightInequality H S T 0 := by
  sorry

end Predicates

section GeometricPrices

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

variable {X : Type*} [PseudoMetricSpace X] [DecidableEq X]

/-- SpectralPointsOfPlacedTensors 6.1, restated: an exact supply of cost `p` of a tensor `T` on a
finite set `S` of sites: on some finite `S' ⊇ S`, the padding of `T` is a restriction of the
Kronecker product of the wires of a wire system on `S'` (wires `(a, b, q)` with alphabets `q ≥ 1`)
of cost `∑ d(a, b) · log₂ q ≤ p`. -/
def HasExactSupply {S : Finset X} (T : CoordTensor K S) (p : ℝ) : Prop :=
  ∃ (S' : Finset X) (h : S ⊆ S') (ws : List (S' × S' × ℕ)), (∀ w ∈ ws, 1 ≤ w.2.2) ∧
    (ws.map fun w => dist (w.1 : X) w.2.1 * Real.logb 2 w.2.2).sum ≤ p ∧
    (pad h T).restrictLE (ws.map fun w => label {w.1, w.2.1} w.2.2).prod

/-- SpectralPointsOfPlacedTensors 6.1, restated: a short supply of cost `p` with `r` bits: `T` is
an ordinary sum of at most `2^r` tensors of its format, each with an exact supply of cost `p`. -/
def HasShortSupply {S : Finset X} (T : CoordTensor K S) (p r : ℝ) : Prop :=
  ∃ (m : ℕ) (f : Fin m → (∀ s, Fin (T.dim s)) → K), (m : ℝ) ≤ 2 ^ r ∧ T.coeff = ∑ k, f k ∧
    ∀ k, HasExactSupply (⟨T.dim, f k⟩ : CoordTensor K S) p

/-- SpectralPointsOfPlacedTensors 6.1, restated: the upper price, the infimum of the `p ≥ 0` such
that for every `ε > 0` and all large `n` the `n`-th power of `T` has a short supply of cost
`(p + ε) n` with `ε n` bits. -/
def upperPrice {S : Finset X} (T : CoordTensor K S) : ℝ :=
  sInf {p : ℝ | 0 ≤ p ∧ ∀ ε : ℝ, 0 < ε →
    ∀ᶠ n : ℕ in atTop, HasShortSupply (npowRec n T) ((p + ε) * n) (ε * n)}

end GeometricPrices

section ProductFormula

variable {K : Type*} [Field K] [NumberField K] {X : Type*} [DecidableEq X]

/-- ArithmeticTensorPrices, Conventions: the local weight `n_v = [K_v : ℚ_p] / [K : ℚ]` of a
finite place `v` of `K` above the prime `p`, the characteristic of the residue field. The adapter
`n_v · log |x|_v = log normAbs v x`, where `|·|_v` extends the usual absolute value of `ℚ_p`,
gives `n_v = -log_p (normAbs v p)`, since `|p|_v = 1/p`. -/
def localWeight (v : HeightOneSpectrum (𝓞 K)) : ℝ :=
  -Real.logb (ringChar (𝓞 K ⧸ v.asIdeal))
    (GlobalNumberFields.normAbs (Sum.inl v) (ringChar (𝓞 K ⧸ v.asIdeal) : K))

/-- ArithmeticTensorPrices 12.1, restated: a sample of `H` (a function of tensors over a field `A`
containing `K` through `ι`) at the finite place `v` and the exponent `e` of `normAbs`: an
absolute value `u` on `A` with `u(ι x) = normAbs v x ^ e` for `x ∈ K`, and a local price `P` for
`u` at the width `W` with `P(T) ≤ H(T)` for every tensor `T` whose entries have `u ≤ 1`. In the
README's normalisation this is a sample at `(ι, t, v)` with `t = n_v e`. -/
structure IsSample {A : Type*} [Field A] (ι : K →+* A)
    (H : (S : Finset X) → CoordTensor A S → WithBot ℝ) (W : Finset X → ℝ)
    (v : HeightOneSpectrum (𝓞 K)) (e : ℝ) (u : AbsoluteValue A ℝ)
    (P : (S : Finset X) → CoordTensor A S → WithBot ℝ) : Prop where
  /-- `u` restricts to `normAbs v ^ e` on `K`. -/
  map_apply : ∀ x : K, u (ι x) = GlobalNumberFields.normAbs (Sum.inl v) x ^ e
  /-- `P` is a local price for `u` at the width `W`. -/
  isLocalPrice : IsLocalPrice u W P
  /-- `P` is at most `H` on `u`-integral tensors. -/
  le : ∀ (S : Finset X) (T : CoordTensor A S), (∀ x, u (T.coeff x) ≤ 1) → P S T ≤ H S T

/-- ArithmeticTensorPrices 12.1, restated: `H` satisfies the product formula at `ι` when, for
every nonzero integral tensor `T` over `K`, every finite set `s` of finite places of `K` and every
`t > 0`, there are samples `(u_v, P_v)` of `H` at `(ι, t, v)` for `v ∈ s`, that is at the exponent
`t / n_v` of `normAbs`, with `Σ_(v ∈ s) n_v (P_v(ιT) - H(ιT)) + t · arch(T) ≥ 0`. Both values at
the nonzero tensor `ιT` are finite; they are read as reals by `WithBot.unbotD`. -/
def ProductFormulaAt {A : Type*} [Field A] (ι : K →+* A) (W : Finset X → ℝ)
    (H : (S : Finset X) → CoordTensor A S → WithBot ℝ) : Prop :=
  ∀ (S : Finset X) (T : CoordTensor K S), IsNonzero T → (∀ x, IsIntegral ℤ (T.coeff x)) →
    ∀ (s : Finset (HeightOneSpectrum (𝓞 K))) (t : ℝ), 0 < t →
      ∃ (u : HeightOneSpectrum (𝓞 K) → AbsoluteValue A ℝ)
        (P : HeightOneSpectrum (𝓞 K) → (S : Finset X) → CoordTensor A S → WithBot ℝ),
        (∀ v ∈ s, IsSample ι H W v (t / localWeight v) (u v) (P v)) ∧
        0 ≤ ∑ v ∈ s, localWeight v *
            ((P v S ⟨T.dim, fun x => ι (T.coeff x)⟩).unbotD 0 -
              (H S ⟨T.dim, fun x => ι (T.coeff x)⟩).unbotD 0) +
          t * arch T.coeff

/-- README 2.2, the height inequality and the upper price give the product formula: let `K` be a
number field and `H` a geometric price over `K` that satisfies the height inequality at every
nonzero integral tensor and `H(T) ≤ UP_ℂ(T)` for every nonzero tensor `T` with entries in `ℤ`,
where `UP_ℂ` is the upper price over `ℂ` of the plane with its Euclidean distance. Then `H`
satisfies the product formula at the identity of `K`. -/
theorem IsGeometricPrice.productFormulaAt [DecidableEq K]
    {H : (S : Finset (EuclideanSpace ℝ (Fin 2))) → CoordTensor K S → WithBot ℝ}
    (hH : IsGeometricPrice H)
    (hhgt : ∀ (S : Finset (EuclideanSpace ℝ (Fin 2))) (T : CoordTensor K S), IsNonzero T →
      (∀ x, IsIntegral ℤ (T.coeff x)) → HeightInequality H S T 0)
    (hup : ∀ (S : Finset (EuclideanSpace ℝ (Fin 2))) (d : S → ℕ) (f : (∀ s, Fin (d s)) → ℤ),
      (∃ x, f x ≠ 0) →
        H S ⟨d, fun x => (f x : K)⟩ ≤
          ((upperPrice (⟨d, fun x => (f x : ℂ)⟩ : CoordTensor ℂ S) : ℝ) : WithBot ℝ)) :
    ProductFormulaAt (RingHom.id K) firstIntrinsicVolume H := by
  sorry

/-- README 2.3(a), subfields: let `A` be a field, `W` a function on the finite sets of a set `X`
of sites and `H` any function of tensors over `A` on the finite subsets of `X` (for instance a
local price for the trivial absolute value of `A` at `W`; the statement uses no law of `H`). If
`H` satisfies the product formula at an embedding `ι : F → A` of a number field, it satisfies it
at `ι ∘ κ` for every embedding `κ : K → F` of a number field. -/
theorem ProductFormulaAt.comp {A : Type*} [Field A] {F : Type*} [Field F]
    [NumberField F] {W : Finset X → ℝ} {H : (S : Finset X) → CoordTensor A S → WithBot ℝ}
    {ι : F →+* A} (hpf : ProductFormulaAt ι W H)
    (κ : K →+* F) : ProductFormulaAt (ι.comp κ) W H := by
  sorry

end ProductFormula

section Limits

/-- README 2.4(a), for geometric prices: suppose every number field `K ⊆ ℂ` containing `i`
carries a geometric price over `K` with the product formula at the identity. Then every field `A`
of characteristic `0` that is algebraic over `ℚ` carries one geometric price with the product
formula at every embedding of a number field into `A`. -/
theorem exists_isGeometricPrice_forall_productFormulaAt
    (hK : ∀ (K : Subfield ℂ) [NumberField K], Complex.I ∈ K →
      ∃ H : (S : Finset (EuclideanSpace ℝ (Fin 2))) → CoordTensor K S → WithBot ℝ,
        IsGeometricPrice H ∧ ProductFormulaAt (RingHom.id K) firstIntrinsicVolume H)
    (A : Type*) [Field A] [CharZero A] [DecidableEq A] [Algebra.IsAlgebraic ℚ A] :
    ∃ H : (S : Finset (EuclideanSpace ℝ (Fin 2))) → CoordTensor A S → WithBot ℝ,
      IsGeometricPrice H ∧
        ∀ (K : Type*) [Field K] [NumberField K] (ι : K →+* A),
          ProductFormulaAt ι firstIntrinsicVolume H := by
  sorry

end Limits

/-! ## Layer 3: Placewise choice and residue recovery -/

section PlacewiseChoice

variable {K : Type*} [Field K] [NumberField K]

/-- README 3.1, placewise choice: let `H` be a geometric price over a number field `K` with the
obstruction at natural rates (`log₂ e`, `log₂ e`) at every nonzero integral tensor, and `T` a tensor
over `K` on a nonempty finite set `S` of sites, with index set `X`. Let `ζ, h, p` be reals and
`(a_v)` reals indexed by the places of `K`, almost all zero, with `0 < ζ ≤ 1`, `ζ h ≥ 16`,
`ln #X ≤ ζ h / 8` and `Σ_v n_v a_v ≤ -ζ h / 2`. Suppose every entry of `T` has absolute value at
most `e^(10 h)` at every infinite place and at most `1` at every finite place, and at every place
`v` some tensor `Y_v` of the format of `T` has `H_e(Y_v) ≤ p` and `|(T - Y_v)_x|_v ≤ e^(a_v)` for
all `x`. Then `H_e(T) ≤ p + 300 (V₁(S) + 1) / ζ`. The statement is in nats, `H_e = (ln 2) H`; with
the degree-normalised `normAbs = |·|_v^(n_v)` the rates are `β_v = n_v a_v`. -/
theorem IsGeometricPrice.placewise_choice [DecidableEq K]
    {H : (S : Finset (EuclideanSpace ℝ (Fin 2))) → CoordTensor K S → WithBot ℝ}
    (hH : IsGeometricPrice H)
    (hobs : ∀ (S : Finset (EuclideanSpace ℝ (Fin 2))) (T : CoordTensor K S), IsNonzero T →
      (∀ x, IsIntegral ℤ (T.coeff x)) →
        HasArchObstruction H S T (Real.logb 2 (Real.exp 1)) (Real.logb 2 (Real.exp 1)))
    (S : Finset (EuclideanSpace ℝ (Fin 2))) (hS : S.Nonempty) (T : CoordTensor K S)
    (ζ h p : ℝ) (β : GlobalNumberFields.Place K → ℝ) (hβ : (Function.support β).Finite)
    (hζ : 0 < ζ) (hζ₁ : ζ ≤ 1) (hh : 16 ≤ ζ * h)
    (hX : Real.log (∏ s, (T.dim s : ℝ)) ≤ ζ * h / 8) (hmean : ∑ᶠ v, β v ≤ -(ζ * h) / 2)
    (hinf : ∀ (w : InfinitePlace K) x, w (T.coeff x) ≤ Real.exp (10 * h))
    (hfin : ∀ (v : HeightOneSpectrum (𝓞 K)) x,
      GlobalNumberFields.normAbs (Sum.inl v) (T.coeff x) ≤ 1)
    (hY : ∀ v, ∃ Y : (∀ s, Fin (T.dim s)) → K,
      H S ⟨T.dim, Y⟩ ≤ ((p / Real.log 2 : ℝ) : WithBot ℝ) ∧
        ∀ x, GlobalNumberFields.normAbs v (T.coeff x - Y x) ≤ Real.exp (β v)) :
    H S T ≤ (((p + 300 * (firstIntrinsicVolume S + 1) / ζ) / Real.log 2 : ℝ) : WithBot ℝ) := by
  sorry

end PlacewiseChoice

/-! ## Layer 5: The two-error comparison on many parties -/

section Comparison

/-- ArithmeticTensorPrices 3.1, restated: for an integer `P ≥ 0`, complex numbers `x` and `y` are
`P`-close if `x - y = 2^P g + e` with `g` a Gaussian integer and `|e| ≤ 2^(-P)`. -/
def IsPClose (P : ℕ) (x y : ℂ) : Prop :=
  ∃ (g : GaussianInt) (e : ℂ), x - y = 2 ^ P * GaussianInt.toComplex g + e ∧
    ‖e‖ ≤ (2 : ℝ) ^ (-(P : ℝ))

/-- ArithmeticTensorPrices 3.1, restated: a rational number is dyadic if its denominator is a
power of `2`. -/
def IsDyadic (x : ℚ) : Prop :=
  ∃ k : ℕ, x.den = 2 ^ k

/-- ArithmeticTensorPrices 3.1, restated: a dyadic rational has height at most `h` if its
denominator and its absolute value are at most `2^h`. -/
def IsDyadicOfHeight (h : ℝ) (x : ℚ) : Prop :=
  IsDyadic x ∧ (x.den : ℝ) ≤ 2 ^ h ∧ |(x : ℝ)| ≤ 2 ^ h

variable {J : Type*} [Fintype J] [DecidableEq J]

/-- ArithmeticTensorPrices 4.1, restated: the comparison `X ⪯₂ Y` of tensors with dyadic entries:
for every `ε > 0` and every integer `c ≥ 1` there is `C` such that, for all large `n`, `X^⊗n` is
`(c n)`-close to an ordinary sum of at most `2^(ε n)` restrictions of `Y^⊗n` by matrices with dyadic
entries of height at most `C n`, one matrix per party. -/
def DyadicLE (X Y : CoordTensor ℚ J) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∀ c : ℕ, 1 ≤ c → ∃ C : ℝ, ∀ᶠ n : ℕ in atTop,
    ∃ (m : ℕ) (A : Fin m → ∀ p,
        Matrix (Fin ((npowRec n X).dim p)) (Fin ((npowRec n Y).dim p)) ℚ),
      (m : ℝ) ≤ 2 ^ (ε * n) ∧ (∀ k p i j, IsDyadicOfHeight (C * n) (A k p i j)) ∧
      ∀ x, IsPClose (c * n) ((npowRec n X).coeff x)
        (∑ k, (Matrix.kroneckerPi (A k) *ᵥ (npowRec n Y).coeff) x)

/-- README 5.2: a tensor has entries `0` and `1`. -/
def IsZeroOne (X : CoordTensor ℚ J) : Prop :=
  ∀ x, X.coeff x = 0 ∨ X.coeff x = 1

/-- README 5.2: a modular functional on the parties `J` is a real function `φ` that, on nonzero
tensors with entries `0` and `1`, is additive under `⊗` and monotone for `⪯₂`. Its values at other
tensors are not constrained; invariance under relabelling of indices follows from monotonicity,
since a relabelling and its inverse are restrictions by permutation matrices. -/
structure IsModularFunctional (φ : CoordTensor ℚ J → ℝ) : Prop where
  /-- Additivity under the Kronecker product. -/
  map_mul : ∀ X Y : CoordTensor ℚ J, IsZeroOne X → IsZeroOne Y → IsNonzero X → IsNonzero Y →
    φ (X * Y) = φ X + φ Y
  /-- Monotonicity for the two-error comparison. -/
  mono : ∀ X Y : CoordTensor ℚ J, IsZeroOne X → IsZeroOne Y → IsNonzero X → IsNonzero Y →
    DyadicLE X Y → φ X ≤ φ Y

/-- README 5.2, duality: on a finite set `J` of at least two parties, for nonzero tensors `X` and
`Y` with entries `0` and `1`, `X ⪯₂ Y` holds if and only if `φ X ≤ φ Y` for every modular
functional `φ` on `J`. -/
theorem dyadicLE_iff_forall_isModularFunctional (hJ : 2 ≤ Fintype.card J)
    {X Y : CoordTensor ℚ J} (hX : IsZeroOne X) (hY : IsZeroOne Y) (hX₀ : IsNonzero X)
    (hY₀ : IsNonzero Y) :
    DyadicLE X Y ↔ ∀ φ : CoordTensor ℚ J → ℝ, IsModularFunctional φ → φ X ≤ φ Y := by
  sorry

end Comparison

/-! ## Layer 6: Wire geometry of prices -/

section WireGeometry

/-- README 6.1: a real function `d` of pairs is Busemann convex when, for `t ∈ [0, 1]`, points `z`
and `z'` at the fraction `t` of the way from `a` to `b` and from `a'` to `b'`
(`d(a, z) = t d(a, b)`, `d(z, b) = (1 - t) d(a, b)`, and likewise) satisfy
`d(z, z') ≤ (1 - t) d(a, a') + t d(b, b')`. -/
def IsBusemannConvex {I : Type*} (d : I → I → ℝ) : Prop :=
  ∀ (a b z a' b' z' : I) (t : ℝ), 0 ≤ t → t ≤ 1 →
    d a z = t * d a b → d z b = (1 - t) * d a b →
    d a' z' = t * d a' b' → d z' b' = (1 - t) * d a' b' →
    d z z' ≤ (1 - t) * d a a' + t * d b b'

/-- README 6.1, the crossing inequality: for reals `t, u > 0` and `δ` with `|δ| < t² + u²`, and
points `x, y, z, w, p, p', m, m'`, `t d(x, y) + u d(z, w)` is at most the larger of
`t (d(x, p) + d(y, p')) + u (d(z, p) + d(w, p')) + √(t² + u² + δ) d(p, p')` and
`t (d(x, m) + d(y, m')) + u (d(w, m) + d(z, m')) + √(t² + u² - δ) d(m, m')`. -/
def SatisfiesCrossingInequality {I : Type*} (d : I → I → ℝ) : Prop :=
  ∀ (t u δ : ℝ), 0 < t → 0 < u → |δ| < t ^ 2 + u ^ 2 → ∀ x y z w p p' m m' : I,
    t * d x y + u * d z w ≤
      max (t * (d x p + d y p') + u * (d z p + d w p') + √(t ^ 2 + u ^ 2 + δ) * d p p')
        (t * (d x m + d y m') + u * (d w m + d z m') + √(t ^ 2 + u ^ 2 - δ) * d m m')

/-- A real function `d` of pairs satisfies the four-point condition when, for all points
`x, y, z, w`, `d(x, y) + d(z, w)` is at most the larger of `d(x, z) + d(y, w)` and
`d(x, w) + d(y, z)`: the largest of the three sums on four points is attained at least twice. -/
def IsTreeLike {I : Type*} (d : I → I → ℝ) : Prop :=
  ∀ x y z w : I, d x y + d z w ≤ max (d x z + d y w) (d x w + d y z)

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

/-- README 6.1, the wire laws: for every price `H` on a finite set `J` of at least two parties over
any field, the wire pseudometric `d(a, b) = H(E_ab(2))` (the value at the label of `{a, b}` at level
`2`, which is `0` for `a = b`) is Busemann convex and satisfies the crossing inequality. -/
theorem IsPrice.isBusemannConvex_and_crossingInequality (hJ : 2 ≤ Fintype.card J)
    {H : CoordTensor K J → ℝ} (hH : IsPrice H) :
    IsBusemannConvex (fun a b : J => H (label {a, b} 2)) ∧
      SatisfiesCrossingInequality (fun a b : J => H (label {a, b} 2)) := by
  sorry

/-- README 6.2: the hypotheses of the tensor-free metric theorem on a class `C` of real functions
of pairs on nonempty finite types: its members are pseudometrics with the two laws of README 6.1;
it is closed in each space `ℝ^(I × I)`, stable under pull-back along maps of nonempty finite types
and under multiplication by positive reals; and it allows a point to be inserted at any fraction
`t ∈ [0, 1]` of a segment. -/
structure IsWireMetricClass (C : ∀ I : Type, Set (I → I → ℝ)) : Prop where
  /-- Members are pseudometrics. -/
  pseudometric : ∀ (I : Type) [Finite I] [Nonempty I], ∀ d ∈ C I,
    (∀ a, d a a = 0) ∧ (∀ a b, d a b = d b a) ∧ ∀ a b c, d a c ≤ d a b + d b c
  /-- Members are Busemann convex. -/
  isBusemannConvex : ∀ (I : Type) [Finite I] [Nonempty I], ∀ d ∈ C I, IsBusemannConvex d
  /-- Members satisfy the crossing inequality. -/
  crossing : ∀ (I : Type) [Finite I] [Nonempty I], ∀ d ∈ C I, SatisfiesCrossingInequality d
  /-- The class is closed in each space of matrices. -/
  isClosed : ∀ (I : Type) [Finite I] [Nonempty I], IsClosed (C I)
  /-- Stability under pull-back along maps of nonempty finite types. -/
  comap_mem : ∀ (I J : Type) [Finite I] [Nonempty I] [Finite J] [Nonempty J] (f : I → J),
    ∀ d ∈ C J, (fun x y => d (f x) (f y)) ∈ C I
  /-- Stability under positive multiples. -/
  smul_mem : ∀ (I : Type) [Finite I] [Nonempty I] (s : ℝ), 0 < s → ∀ d ∈ C I, s • d ∈ C I
  /-- Insertion of a point at the fraction `t` of the way from `a` to `b`. -/
  exists_insert : ∀ (I : Type) [Finite I] [Nonempty I], ∀ d ∈ C I, ∀ (a b : I) (t : ℝ),
    0 ≤ t → t ≤ 1 → ∃ d' ∈ C (Option I), (∀ x y, d' (some x) (some y) = d x y) ∧
      d' (some a) none = t * d a b ∧ d' none (some b) = (1 - t) * d a b

/-- README 6.2(a), the tensor-free metric theorem: if a class `C` as in `IsWireMetricClass` has a
member that violates the four-point condition, then for every map `p` of a nonempty finite type
`J` into the plane, the pulled-back Euclidean distance `dist (p x) (p y)` lies in `C`. In
particular every finite subset of the plane with its Euclidean distance lies in `C`. -/
theorem IsWireMetricClass.dist_mem {C : ∀ I : Type, Set (I → I → ℝ)}
    (hC : IsWireMetricClass C)
    (hnt : ∃ (I : Type) (_ : Finite I) (_ : Nonempty I), ∃ d ∈ C I, ¬ IsTreeLike d)
    {J : Type} [Finite J] [Nonempty J] (p : J → EuclideanSpace ℝ (Fin 2)) :
    (fun x y => dist (p x) (p y)) ∈ C J := by
  sorry

end WireGeometry

/-! ## Layer 8: Existence on four parties and in the plane -/

section FourParties

/-- ArithmeticTensorPrices 5.1 and SpectralPointsOfPlacedTensors 9.1: the crossing tensor, the
`w`-th power of the product of the binary wires `0–2` and `1–3` on the parties `0, 1, 2, 3`, over
`ℂ`. It has the format of `X_w` and differs from it by a relabelling of the indices at each
party. -/
def crossingTensor (w : ℕ) : CoordTensor ℂ (Fin 4) :=
  npowRec w (label {0, 2} 2 * label {1, 3} 2)

/-- ArithmeticTensorPrices 5.1: the tensor `Y₁^⊗u ⊗ Y₂^⊗v`, where `Y₁` is the product of the binary
wires `0–1` and `2–3` and `Y₂` that of `1–2` and `3–0`; its restrictions by four tables are the
square terms of widths `(u, v)`. -/
def squareTensor (u v : ℕ) : CoordTensor ℂ (Fin 4) :=
  npowRec u (label {0, 1} 2 * label {2, 3} 2) * npowRec v (label {1, 2} 2 * label {3, 0} 2)

/-- ArithmeticTensorPrices 5.1, the two-error crossing rule: for all integers `A ≥ 0` and `D ≥ 1`
there is an integer `C` such that, for all large `w`, `X_w` is `(A w)`-close to a sum of at most
`2^⌊w/D⌋` terms of height `C` at width `w` and load at most `w`: terms `2^e τ` with `|e| ≤ C w` and
`τ` a square term of widths `(u, v)`, `u + v ≤ w`, whose four tables are integral and bounded by
`2^(C w)` in absolute value. -/
def CrossingRule : Prop :=
  ∀ A D : ℕ, 1 ≤ D → ∃ C : ℕ, ∀ᶠ w : ℕ in atTop,
    ∃ (m : ℕ) (u v : Fin m → ℕ) (e : Fin m → ℤ)
      (t : ∀ k p,
        Matrix (Fin ((crossingTensor w).dim p)) (Fin ((squareTensor (u k) (v k)).dim p)) ℤ),
      m ≤ 2 ^ (w / D) ∧
      (∀ k, u k + v k ≤ w ∧ |e k| ≤ ((C * w : ℕ) : ℤ) ∧ ∀ p i j, |t k p i j| ≤ 2 ^ (C * w)) ∧
      ∀ x, IsPClose (A * w) ((crossingTensor w).coeff x)
        (∑ k, (2 : ℂ) ^ e k *
          (Matrix.kroneckerPi (fun p => (t k p).map (Int.cast : ℤ → ℂ)) *ᵥ
            (squareTensor (u k) (v k)).coeff) x)

/-- README 8.1: the two-error crossing rule fails. There are integers `A ≥ 0` and `D ≥ 1` such
that, for every `C`, `X_w` is not `(A w)`-close to any sum of at most `2^⌊w/D⌋` terms of height `C`
at width `w` and load at most `w`, for infinitely many `w`. -/
theorem not_crossingRule : ¬ CrossingRule := by
  sorry

/-- README 8.2(a): some modular functional on four parties has a wire pseudometric
`d(a, b) = φ(E_ab(2))` that violates the four-point condition, with
`d(0, 2) + d(1, 3) > max (d(0, 1) + d(2, 3)) (d(1, 2) + d(3, 0))`. -/
theorem exists_isModularFunctional_not_treeLike :
    ∃ φ : CoordTensor ℚ (Fin 4) → ℝ, IsModularFunctional φ ∧
      max (φ (label {0, 1} 2) + φ (label {2, 3} 2)) (φ (label {1, 2} 2) + φ (label {3, 0} 2)) <
        φ (label {0, 2} 2) + φ (label {1, 3} 2) := by
  sorry

end FourParties

/-! ## Layer 9: Arithmetic geometric prices -/

section HeightProperty

variable {K : Type*} [Field K] [NumberField K]

/-- README 9.0–9.1, the height property along an embedding `σ : K → ℂ` of a function `H` of
tensors over `ℂ` on the plane: for every nonzero integral tensor `T` over `K`, all reals `a_τ`
indexed by the embeddings `τ : K → ℂ`, and reals `b` and `δ > 0` with `Σ_τ (a_τ + b) < 0`, it is
false that for all large `n` both (i) for every `τ` some `E` over `K` has
`H(σ(T^⊗n - E)) ≤ n (H(σT) - δ)` and Euclidean norm `‖τ(E)‖ ≤ 2^(n a_τ)`, and (ii) some `E` over
`K` has `H(σ(T^⊗n - E)) ≤ n (H(σT) - δ)` and, for an integer `k` with `2^(-k) ≤ 2^(n b)`,
`2^(-k) E` integral at every place above `2` (some odd integer `d` makes `d 2^(-k) E` integral). -/
def HasHeightProperty (σ : K →+* ℂ)
    (H : (S : Finset (EuclideanSpace ℝ (Fin 2))) → CoordTensor ℂ S → WithBot ℝ) : Prop :=
  ∀ (S : Finset (EuclideanSpace ℝ (Fin 2))) (T : CoordTensor K S), IsNonzero T →
    (∀ x, IsIntegral ℤ (T.coeff x)) →
    ∀ (a : (K →+* ℂ) → ℝ) (b δ : ℝ), 0 < δ → ∑ τ, (a τ + b) < 0 →
      ¬ ∀ᶠ n : ℕ in atTop,
        (∀ τ : K →+* ℂ, ∃ E : (∀ s, Fin ((npowRec n T).dim s)) → K,
          H S ⟨_, fun x => σ ((npowRec n T).coeff x - E x)⟩ + ((n * δ : ℝ) : WithBot ℝ) ≤
              n • H S ⟨T.dim, fun x => σ (T.coeff x)⟩ ∧
            √(∑ x, ‖τ (E x)‖ ^ 2) ≤ (2 : ℝ) ^ (n * a τ)) ∧
        ∃ (E : (∀ s, Fin ((npowRec n T).dim s)) → K) (k : ℤ),
          H S ⟨_, fun x => σ ((npowRec n T).coeff x - E x)⟩ + ((n * δ : ℝ) : WithBot ℝ) ≤
              n • H S ⟨T.dim, fun x => σ (T.coeff x)⟩ ∧
            (2 : ℝ) ^ (-k) ≤ (2 : ℝ) ^ (n * b) ∧
            ∃ d : ℤ, Odd d ∧ ∀ x, IsIntegral ℤ ((d : K) * (2 : K) ^ (-k) * E x)

/-- README 9.1, a height obstruction: for every number field `K` and every embedding
`σ : K → ℂ` there is a geometric price over `ℂ` with the height property along `σ`. -/
theorem exists_isGeometricPrice_hasHeightProperty (σ : K →+* ℂ) :
    ∃ H : (S : Finset (EuclideanSpace ℝ (Fin 2))) → CoordTensor ℂ S → WithBot ℝ,
      IsGeometricPrice H ∧ HasHeightProperty σ H := by
  sorry

/-- README 9.2(a): for every number field `K` and every embedding `σ : K → ℂ` there is a geometric
price `H` over `K` with the archimedean obstruction at all rates at every nonzero integral tensor,
and with `H(T) ≤ UP_ℂ(σ T)` for every nonzero tensor `T` over `K` on the plane. -/
theorem exists_isGeometricPrice_hasArchObstruction [DecidableEq K] (σ : K →+* ℂ) :
    ∃ H : (S : Finset (EuclideanSpace ℝ (Fin 2))) → CoordTensor K S → WithBot ℝ,
      IsGeometricPrice H ∧
      (∀ (S : Finset (EuclideanSpace ℝ (Fin 2))) (T : CoordTensor K S), IsNonzero T →
        (∀ x, IsIntegral ℤ (T.coeff x)) → ∀ α γ : ℝ, 0 < α → 0 < γ →
          HasArchObstruction H S T α γ) ∧
      ∀ (S : Finset (EuclideanSpace ℝ (Fin 2))) (T : CoordTensor K S), IsNonzero T →
        H S T ≤ ((upperPrice (⟨T.dim, fun x => σ (T.coeff x)⟩ : CoordTensor ℂ S) : ℝ) :
          WithBot ℝ) := by
  sorry

end HeightProperty

/-- README 9.3(a): some spectral point `F` on four parties over `ℚ`, a member of the asymptotic
spectrum of the tensors on `Fin 4` for restriction, has a wire pseudometric
`d_F(a, b) = log₂ F(E_ab(2))` that violates the four-point condition, with
`d_F(0, 2) + d_F(1, 3) > max (d_F(0, 1) + d_F(2, 3)) (d_F(1, 2) + d_F(3, 0))`. -/
theorem exists_spectralPoint_not_treeLike :
    ∃ F ∈ asymptoticSpectrum (CoordTensor.restrictLE : CoordTensor ℚ (Fin 4) → _ → Prop),
      max (Real.logb 2 (F (label {0, 1} 2)) + Real.logb 2 (F (label {2, 3} 2)))
          (Real.logb 2 (F (label {1, 2} 2)) + Real.logb 2 (F (label {3, 0} 2))) <
        Real.logb 2 (F (label {0, 2} 2)) + Real.logb 2 (F (label {1, 3} 2)) := by
  sorry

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

/-- SpectralPointsOfPlacedTensors 5.1, restated: the shared-bit price `δ(S) = H_S(Δ_S(2))` of a
finite set `S`; it is `0` when `S` has at most one point. -/
def PriceSystem.sharedBitPrice {K : Type*} [Field K] {X : Type*} [PseudoMetricSpace X]
    [DecidableEq X] (H : PriceSystem K X) (S : Finset X) : ℝ :=
  H.price S (label Finset.univ 2)

/-- README 9.3(b): over every field `A` of characteristic `0` there is a price system on the plane
whose wire pseudometric is the Euclidean distance (built into `PriceSystem`) and whose shared-bit
price is the first intrinsic volume `V₁`. -/
theorem exists_priceSystem_sharedBitPrice_eq (A : Type*) [Field A] [CharZero A] :
    ∃ H : PriceSystem A (EuclideanSpace ℝ (Fin 2)),
      ∀ S, H.sharedBitPrice S = firstIntrinsicVolume S := by
  sorry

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

/-- README 9.3(c): over every field `A` of characteristic `0` the crossing has no cheap
resolutions. -/
theorem not_hasCheapResolutions (A : Type*) [Field A] [CharZero A] :
    ¬ HasCheapResolutions A := by
  sorry

end PriceSystems

end TauCetiRoadmap.ArithmeticTensorPricesPartII
