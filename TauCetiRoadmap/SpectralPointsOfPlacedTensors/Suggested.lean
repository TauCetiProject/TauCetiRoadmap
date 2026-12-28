module

public import Mathlib.Analysis.SpecialFunctions.Log.Base
public import Mathlib.RingTheory.Nullstellensatz
public import TauCeti.Algebra.Order.AsymptoticSpectrum.Spectrum
public import TauCeti.Algebra.Order.AsymptoticSpectrum.StrassenPreorder
public import TauCeti.Geometry.Euclidean.IntegralGeometry.IntrinsicVolume
public import TauCeti.LinearAlgebra.CoordTensor.BorderRank

/-!
# Spectral points of placed tensors: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the few definitions they
need. Tensors are Tau Ceti's coordinate tensors `TauCeti.CoordTensor K ι` (direct sum `+`,
Kronecker product `*`, restriction `TauCeti.CoordTensor.restrictLE`), spectral points are the
members of `TauCeti.asymptoticSpectrum` for restriction, and powers are `npowRec`. A tensor on a
finite set `S` of sites is a coordinate tensor whose parties are the points of `S`: a placed
tensor with its legs grouped at their sites (README 1.3, 6.1). The parties `1, 2, 3, 4` of
README Layer 9 are `0, 1, 2, 3` of `Fin 4` here.

Stated here:

* strict comparison in every Strassen preorder (README 2.1,
  `exists_le_unaryCast_mul_npowRec`);
* border restriction over an extension field (README 3.3, `le_of_mem_zeroLocus_restrictions`)
  and the bound of every spectral point by the border rank (README 3.4,
  `le_borderRank`);
* the normalisation lemma for prices (README 4.2, `IsPrice.normalisation`);
* the upper price on two sites (README 6.4, rule (R10), `upperPrice_pair`) and the
  half-perimeter width of a closed path (README 6.5, `isWidth_halfPerimeter`);
* the shared-bit laws of a price system: monotonicity, intersecting submodularity and the
  triangle bound (README 7.2(a), 7.3, 7.4, `PriceSystem.sharedBitPrice_laws`);
* the characterisation of the first intrinsic volume by the five laws (README 8.3,
  `eq_firstIntrinsicVolume`);
* the four-point criterion (README 9.2, `hasCheapResolutions_iff`).

Not stated here: the copying inequality of README 7.2(b), whose statement concerns a placed tensor
with several legs at one site and a copy of one leg; placing several legs at a site is the
grouping of legs of README 1.1 (an encoding of products of index sets through `finPiFinEquiv`),
which neither Mathlib nor Tau Ceti has. Its consequence, intersecting submodularity, is stated.
The consequence in README 8.3 for price systems on a convex set is the combination of
`PriceSystem.sharedBitPrice_laws` with `eq_firstIntrinsicVolume` and is not restated. Neither are
the bound of README 3.4 for general degenerations nor the combinatorial degeneration of README 3.5,
consequences of border restriction, nor the rules (R1)–(R9) of README 6.2–6.4, the calculus from
which (R10) and the half-perimeter width are proved.
-/

@[expose] public section

noncomputable section

open TauCeti Filter MeasureTheory
open scoped Pointwise RealInnerProductSpace

namespace TauCetiRoadmap.SpectralPointsOfPlacedTensors

section Tensors

variable {K : Type*} [Field K] {ι : Type*}

/-- A tensor is nonzero when some coordinate is nonzero (README, Conventions). -/
def IsNonzero (T : CoordTensor K ι) : Prop :=
  ∃ x, T.coeff x ≠ 0

/-- README 1.2: the label `Δ_S(q)`, of dimension `q` at the parties of `S` and `1` elsewhere, with
coordinate `1` where all the indices at the parties of `S` agree and `0` elsewhere. For
`S = {a, b}` with `a ≠ b` it is the wire `E_ab(q)`. -/
def label [DecidableEq ι] (S : Finset ι) (q : ℕ) : CoordTensor K ι where
  dim i := if i ∈ S then q else 1
  coeff x := if ∀ i ∈ S, ∀ j ∈ S, (x i : ℕ) = x j then 1 else 0

end Tensors

section Sites

variable {K : Type*} [Field K] {X : Type*} [DecidableEq X]

/-- README 1.1: padding a tensor on a finite set `S` of sites to a larger finite set `S'`: the new
sites get dimension `1`. -/
def pad {S S' : Finset X} (h : S ⊆ S') (T : CoordTensor K S) : CoordTensor K S' where
  dim s := if hs : (s : X) ∈ S then T.dim ⟨s, hs⟩ else 1
  coeff x := T.coeff fun s => Fin.cast (by simp [s.2]) (x ⟨s, h s.2⟩)

end Sites

/-! ## Layer 2: Strict comparison -/

section StrictComparison

variable {R : Type*} [Zero R] [One R] [Add R] [Mul R]

/-- README 2.1, strict comparison: in a Strassen preorder, if `φ a < φ b` at every point `φ` of
the asymptotic spectrum, then `aⁿ ≤ k bⁿ` for one natural number `k ≥ 1` and every `n`
(OpenAI 2026, Lemma 2.2, for tensors; Fritz 2021, Corollary 2.18, the catalytic form; Strassen
1988, Theorem 2.4 and Corollary 2.6, the duality behind it). -/
theorem exists_le_unaryCast_mul_npowRec {le : R → R → Prop} (hP : IsStrassenPreorder le)
    {a b : R} (hab : ∀ φ ∈ asymptoticSpectrum le, φ a < φ b) :
    ∃ k : ℕ, 1 ≤ k ∧ ∀ n : ℕ, le (npowRec n a) (Nat.unaryCast k * npowRec n b) := by
  sorry

end StrictComparison

/-! ## Layer 3: Powers, Zariski closure and degeneration -/

section BorderRestriction

variable {K : Type*} [Field K] {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- README 3.3, border restriction over an extension field: let `E` be any field extension of
`K`. If the coordinate vector of `T`, read in `E`, lies in the Zariski closure over `E` of the
coordinate vectors of the restrictions of `S` over `E` of the format of `T`, then `F T ≤ F S` for
every spectral point `F` on at least two parties over `K`. -/
theorem le_of_mem_zeroLocus_restrictions (hι : 2 ≤ Fintype.card ι) {E : Type*} [Field E]
    [Algebra K E] {S T : CoordTensor K ι}
    (hT : (fun x => algebraMap K E (T.coeff x)) ∈ MvPolynomial.zeroLocus E
      (MvPolynomial.vanishingIdeal E
        {v | ∃ A : ∀ p, Matrix (Fin (T.dim p)) (Fin (S.dim p)) E,
          v = (Matrix.kroneckerPi A).mulVec fun y => algebraMap K E (S.coeff y)}))
    {F : CoordTensor K ι → ℝ}
    (hF : F ∈ asymptoticSpectrum (CoordTensor.restrictLE : CoordTensor K ι → _ → Prop)) :
    F T ≤ F S := by
  sorry

/-- README 3.4: every spectral point on at least two parties is at most the border rank (Tau
Ceti's `TauCeti.CoordTensor.borderRank`, through approximate decompositions); Christandl, Vrana
and Zuiddam 2023, Remark 1.2. -/
theorem le_borderRank (hι : 2 ≤ Fintype.card ι) (T : CoordTensor K ι)
    {F : CoordTensor K ι → ℝ}
    (hF : F ∈ asymptoticSpectrum (CoordTensor.restrictLE : CoordTensor K ι → _ → Prop)) :
    F T ≤ T.borderRank := by
  sorry

end BorderRestriction

/-! ## Layer 4: Prices on a finite party set -/

section Prices

variable {K : Type*} [Field K] {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- README 4.1: a price on the parties `ι`: a real function on tensors that, on nonzero tensors,
is monotone under restriction, additive under the Kronecker product, and has a sum constant
`c ≥ 0` for ordinary sums of tensors of one format. -/
structure IsPrice (H : CoordTensor K ι → ℝ) : Prop where
  /-- Monotone under restriction on nonzero tensors. -/
  mono : ∀ {U T : CoordTensor K ι}, IsNonzero U → IsNonzero T → U.restrictLE T → H U ≤ H T
  /-- Additive under the Kronecker product on nonzero tensors. -/
  map_mul : ∀ {T U : CoordTensor K ι}, IsNonzero T → IsNonzero U → H (T * U) = H T + H U
  /-- A sum constant for ordinary sums of nonzero tensors of one format. -/
  exists_sum_const : ∃ c : ℝ, 0 ≤ c ∧ ∀ (n : ι → ℕ) (f g : (∀ i, Fin (n i)) → K),
    IsNonzero (⟨n, f⟩ : CoordTensor K ι) → IsNonzero (⟨n, g⟩ : CoordTensor K ι) →
      IsNonzero (⟨n, f + g⟩ : CoordTensor K ι) →
        H ⟨n, f + g⟩ ≤ max (H ⟨n, f⟩) (H ⟨n, g⟩) + c

/-- README 4.2, the normalisation lemma: let `H` be a price on at least two parties, with scale
`δ = H(Δ(2))`. If `δ = 0`, `H` vanishes on nonzero tensors; if `δ > 0`, there is a spectral point
`F` with `H = δ · log₂ F` on nonzero tensors (OpenAI 2026, Section 2.2). -/
theorem IsPrice.normalisation (hι : 2 ≤ Fintype.card ι) {H : CoordTensor K ι → ℝ}
    (hH : IsPrice H) :
    (H (label Finset.univ 2) = 0 → ∀ T, IsNonzero T → H T = 0) ∧
      (0 < H (label Finset.univ 2) →
        ∃ F ∈ asymptoticSpectrum (CoordTensor.restrictLE : CoordTensor K ι → _ → Prop),
          ∀ T, IsNonzero T → H T = H (label Finset.univ 2) * Real.logb 2 (F T)) := by
  sorry

end Prices

/-! ## Layer 5: Price systems -/

section PriceSystems

/-- README 5.1: a price system on a pseudometric space `X` over `K`: a price on every finite set
of at least two points, the zero function on sets of at most one point, the value `0` at zero
tensors, compatibility with padding on nonzero tensors, and the value `d(a, b)` at the binary wire
between distinct points `a`, `b`. -/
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

/-- README 5.1: the shared-bit price `δ(S) = H_S(Δ_S(2))` of a finite set `S`; it is `0` when `S`
has at most one point. -/
def PriceSystem.sharedBitPrice (H : PriceSystem K X) (S : Finset X) : ℝ :=
  H.price S (label Finset.univ 2)

end PriceSystems

/-! ## Layer 6: Wire systems and the upper price -/

section UpperPrice

variable {K : Type*} [Field K] {X : Type*} [PseudoMetricSpace X] [DecidableEq X]

/-- README 6.1: an exact supply of cost `p` of a tensor `T` on a finite set `S` of sites: on some
finite `S' ⊇ S`, the padding of `T` is a restriction of the Kronecker product of the wires of a
wire system on `S'` (wires `(a, b, q)` with alphabets `q ≥ 1`) of cost
`∑ d(a, b) · log₂ q ≤ p`. -/
def HasExactSupply {S : Finset X} (T : CoordTensor K S) (p : ℝ) : Prop :=
  ∃ (S' : Finset X) (h : S ⊆ S') (ws : List (S' × S' × ℕ)), (∀ w ∈ ws, 1 ≤ w.2.2) ∧
    (ws.map fun w => dist (w.1 : X) w.2.1 * Real.logb 2 w.2.2).sum ≤ p ∧
    (pad h T).restrictLE (ws.map fun w => label {w.1, w.2.1} w.2.2).prod

/-- README 6.1: a short supply of cost `p` with `r` bits: `T` is an ordinary sum of at most `2^r`
tensors of its format, each with an exact supply of cost `p`. -/
def HasShortSupply {S : Finset X} (T : CoordTensor K S) (p r : ℝ) : Prop :=
  ∃ (m : ℕ) (f : Fin m → (∀ s, Fin (T.dim s)) → K), (m : ℝ) ≤ 2 ^ r ∧ T.coeff = ∑ k, f k ∧
    ∀ k, HasExactSupply (⟨T.dim, f k⟩ : CoordTensor K S) p

/-- README 6.1: the upper price, the infimum of the `p ≥ 0` such that for every `ε > 0` and all
large `n` the `n`-th power of `T` has a short supply of cost `(p + ε) n` with `ε n` bits. -/
def upperPrice {S : Finset X} (T : CoordTensor K S) : ℝ :=
  sInf {p : ℝ | 0 ≤ p ∧ ∀ ε : ℝ, 0 < ε →
    ∀ᶠ n : ℕ in atTop, HasShortSupply (npowRec n T) ((p + ε) * n) (ε * n)}

variable (K) in
/-- README 6.1: `w ≥ 0` is a width of `A ⊆ X` when the label `Δ_S(q)` on every nonempty finite
`S ⊆ A` has upper price at most `w · log₂ q`, for every `q ≥ 1`. -/
def IsWidth (A : Set X) (w : ℝ) : Prop :=
  0 ≤ w ∧ ∀ S : Finset X, S.Nonempty → (S : Set X) ⊆ A → ∀ q : ℕ, 1 ≤ q →
    upperPrice (label (Finset.univ : Finset S) q : CoordTensor K S) ≤ w * Real.logb 2 q

/-- README 6.4, rule (R10): a nonzero tensor on two sites `a`, `b` has upper price
`d(a, b) · log₂ R(T)`, where `R(T)`, the tensor rank, is the rank of `T` as a matrix. -/
theorem upperPrice_pair (a b : X) (T : CoordTensor K ({a, b} : Finset X)) (hT : IsNonzero T) :
    upperPrice T = dist a b * Real.logb 2 T.tensorRank := by
  sorry

/-- README 6.5: for points `f₀, …, f_n` with `n ≥ 1`, half the length
`L = d(f₀, f₁) + ⋯ + d(f_(n−1), f_n) + d(f_n, f₀)` of the closed path through them is a width of
`{f₀, …, f_n}`, over every field. -/
theorem isWidth_halfPerimeter {n : ℕ} (hn : 1 ≤ n) (f : Fin (n + 1) → X) :
    IsWidth K (Set.range f)
      ((∑ i : Fin n, dist (f i.castSucc) (f i.succ) + dist (f (Fin.last n)) (f 0)) / 2) := by
  sorry

end UpperPrice

/-! ## Layer 7: Shared-bit prices -/

section SharedBit

/-- README 7.1: a real function on the finite subsets of `α` is intersecting submodular when
`f (A ∪ B) + f (A ∩ B) ≤ f A + f B` whenever `A ∩ B` is nonempty. -/
def IsIntersectingSubmodular {α : Type*} [DecidableEq α] (f : Finset α → ℝ) : Prop :=
  ∀ A B : Finset α, (A ∩ B).Nonempty → f (A ∪ B) + f (A ∩ B) ≤ f A + f B

variable {K : Type*} [Field K] {X : Type*} [PseudoMetricSpace X] [DecidableEq X]

/-- README 7.2(a), 7.3 and 7.4: the shared-bit price of a price system is monotone and
intersecting submodular, and on three points it is at most half the perimeter (OpenAI 2026,
Proposition 5.2 and Section 5.1; Strassen 1987, Corollary 6.7). -/
theorem PriceSystem.sharedBitPrice_laws (H : PriceSystem K X) :
    Monotone H.sharedBitPrice ∧ IsIntersectingSubmodular H.sharedBitPrice ∧
      ∀ a b c : X, 2 * H.sharedBitPrice {a, b, c} ≤ dist a b + dist b c + dist c a := by
  sorry

end SharedBit

/-! ## Layer 8: The first intrinsic volume of finite point sets -/

section FirstIntrinsicVolume

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- README 8.1: the first intrinsic volume `W(S)` of a finite set `S` in a real inner product
space: the Tau Ceti intrinsic volume `TauCeti.intrinsicVolume 1` (IntegralGeometryOfConvexBodies
1.2) of the convex hull of `S`, read in `ℝ^d` through the standard orthonormal basis of the span
`V` of `S`, `d = dim V`. There `V₁(M)` is the coefficient of `r^(d−1)` of the Steiner polynomial
(interpolating `r ↦ vol(M + r B)` at `r = 0, …, d`) divided by the volume `κ_(d−1)` of the unit
ball of `ℝ^(d−1)`, and `0` when `d = 0`. -/
def firstIntrinsicVolume (S : Finset E) : ℝ :=
  TauCeti.intrinsicVolume 1
    ((stdOrthonormalBasis ℝ (Submodule.span ℝ (S : Set E))).repr ''
      {v | (v : E) ∈ convexHull ℝ (S : Set E)})

/-- README 8.3, the five laws characterise `W`: let `C` be a convex set in a real inner product
space and `δ` a real function on finite sets that, on finite subsets of `C`, is monotone,
intersecting submodular, jointly convex, equal to the distance on pairs and at most half the
perimeter on triples. Then `δ S = W(S)` for every nonempty finite `S ⊆ C`. -/
theorem eq_firstIntrinsicVolume [DecidableEq E] {C : Set E} (hC : Convex ℝ C)
    (δ : Finset E → ℝ)
    (hmono : ∀ A B : Finset E, (B : Set E) ⊆ C → A ⊆ B → δ A ≤ δ B)
    (hsub : ∀ A B : Finset E, (A : Set E) ⊆ C → (B : Set E) ⊆ C → (A ∩ B).Nonempty →
      δ (A ∪ B) + δ (A ∩ B) ≤ δ A + δ B)
    (hconv : ∀ P : Finset (E × E), P.Nonempty → (∀ q ∈ P, q.1 ∈ C ∧ q.2 ∈ C) →
      ∀ t : ℝ, 0 ≤ t → t ≤ 1 →
        δ (P.image fun q => (1 - t) • q.1 + t • q.2) ≤
          (1 - t) * δ (P.image Prod.fst) + t * δ (P.image Prod.snd))
    (hpair : ∀ a ∈ C, ∀ b ∈ C, δ {a, b} = ‖a - b‖)
    (htri : ∀ a ∈ C, ∀ b ∈ C, ∀ c ∈ C, δ {a, b, c} ≤ (‖a - b‖ + ‖b - c‖ + ‖c - a‖) / 2)
    {S : Finset E} (hS : S.Nonempty) (hSC : (S : Set E) ⊆ C) :
    δ S = firstIntrinsicVolume S := by
  sorry

end FirstIntrinsicVolume

/-! ## Layer 9: Four sites and three sites -/

section FourSites

variable (K : Type*) [Field K]

/-- README 9.1–9.2: the crossing has cheap resolutions over `K` when for every `D ≥ 1` and all
large `w`, the crossing tensor `X_w`, the `w`-th power of the product of the binary wires `0–2`
and `1–3`, is an ordinary sum of at most `2^(w/D)` square terms of load at most `w`: tensors of its
format that are restrictions of `Y₁^u ⊗ Y₂^v` with `u + v ≤ w`, where `Y₁` is the product of the
binary wires `0–1` and `2–3` and `Y₂` that of `1–2` and `3–0`. -/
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

/-- README 9.2, the four-point criterion: the crossing has cheap resolutions over `K` exactly when
the wire pseudometric `d_F(a, b) = log₂ F(E_ab(2))` of every spectral point `F` on four parties
over `K` satisfies `d_F(0, 2) + d_F(1, 3) ≤ max(d_F(0, 1) + d_F(2, 3), d_F(1, 2) + d_F(3, 0))`. -/
theorem hasCheapResolutions_iff :
    HasCheapResolutions K ↔
      ∀ F ∈ asymptoticSpectrum (CoordTensor.restrictLE : CoordTensor K (Fin 4) → _ → Prop),
        Real.logb 2 (F (label {0, 2} 2)) + Real.logb 2 (F (label {1, 3} 2)) ≤
          max (Real.logb 2 (F (label {0, 1} 2)) + Real.logb 2 (F (label {2, 3} 2)))
            (Real.logb 2 (F (label {1, 2} 2)) + Real.logb 2 (F (label {3, 0} 2))) := by
  sorry

end FourSites

end TauCetiRoadmap.SpectralPointsOfPlacedTensors
