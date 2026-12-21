module

public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.MeasureTheory.Integral.IntegrableOn
public import Mathlib.MeasureTheory.Measure.Haar.OfBasis
public import Mathlib.Order.CompletePartialOrder

/-!
# Continuous rank lattices and their filtrations, part IV: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the few definitions
they need. Section numbers refer to the README.

Every headline theorem of the README is statable at the pins; these are stated here:

* the sorting inequality of exponent 2 (2.2, 2.3):
  `IsShiftLattice.shiftDist_inf_sq_add_shiftDist_sup_sq_le`,
  `filtrationDist_inf_sq_add_filtrationDist_sup_sq_le`;
* dominated and monotone convergence (3.1–3.3):
  `tendsto_filtrationDist_of_ae_tendsto_of_ae_mem_Icc`,
  `IsShiftLattice.exists_isLUB_tendsto_shiftDist_of_monotone`,
  `isSquareIntegrableFiltration_iInf_iSup_and_tendsto_of_monotone`;
* convolution as a meet of joins (4.1, 4.2): `integrable_and_integral_triangleDefect`,
  `supConv_eq_iInf_sup`, `rankDist_add_rankDist_supConv`;
* the subsets of a weighted finite set and the Lovász extension (5.3):
  `isSquareIntegrableFiltration_iff_existsUnique_eq_setOf_le`,
  `degreeIntegral_sub_eq_lovaszExtension`.

Conventions of the formal statements:

* The definitions of ContinuousRankLatticesAndFiltrations (real-valued and continuous rank
  lattices, `rankDist`, `relRank`, L² filtrations, `constFiltration`, `filtrationDist`, `supConv`,
  `degreeIntegral`), of LatticeSystemsWithRealScalingAndPlaces (`IsShiftLattice`,
  `IsSquareIntegrablePoint`, `shiftDist`) and of MatroidOptimization (`lovaszExtension`) that the
  statements use are restated with the same bodies, since this file cannot import another
  roadmap. `constFiltration` is restated as LatticeSystemsWithRealScalingAndPlaces restates it.
* A continuous rank lattice carries its complete-lattice structure, the one whose order, `⊔`,
  `⊓`, `⊥` and `⊤` are the given ones (README Conventions). Levelwise order, meets and joins of
  filtrations are Mathlib's pointwise structure on `ℝ → L`.
* Distances are the formulas `filtrationDist` and `shiftDist`, applied to L² filtrations and to
  L² points. Convergence in `L` (3.1) is for a metric on `L` tied to the rank distance by a
  hypothesis `hd`; such a metric exists by ContinuousRankLatticesAndFiltrations §1.2(b).
* The subsets of a finite type `α` (5.3) are `Set α`, ranked by `A ↦ ∑ i, A.indicator w i`. The
  Lovász extension, a function of set functions on `Finset α`, is applied to a function `χ` on
  `Set α` through the coercion `Finset α → Set α`.

Pythagoras for L² filtrations (2.3(b)), `d(x ⊓ y, x)² + d(x, x ⊔ y)² = d(x, y)²`, follows from
`filtrationDist_inf_sq_add_filtrationDist_sup_sq_le` at three quadruples (README 2.1(b)), with
`d(u, u) = 0`, the symmetry of `d` and the closure of L² filtrations under levelwise `⊓` and
`⊔`, and is not restated.
The extremal properties of convolution (4.3(b)), which the README draws from the meet-of-joins
formula, follow from `supConv_eq_iInf_sup` and the definition of `supConv` in a few lines and are
not restated. Targets other than the headlines are not restated here; README.md states them.
-/

@[expose] public section

noncomputable section

open MeasureTheory Filter Topology Set

namespace TauCetiRoadmap.ContinuousRankLatticesAndFiltrationsPartIV

/-! ## Definitions of ContinuousRankLatticesAndFiltrations, restated -/

/-- ContinuousRankLatticesAndFiltrations §1.1: a real-valued lattice is a lattice with a function
`val : L → ℝ` that is modular, strictly monotone, and has limits along monotone sequences on which
it is bounded: an increasing sequence with `val` bounded above has an upper bound `b` with
`val (u n) → val b`, and dually. -/
structure IsRealValuedLattice {L : Type*} [Lattice L] (val : L → ℝ) : Prop where
  sup_add_inf : ∀ a b, val (a ⊔ b) + val (a ⊓ b) = val a + val b
  strictMono : StrictMono val
  upper_limit : ∀ u : ℕ → L, Monotone u → BddAbove (range (val ∘ u)) →
    ∃ b, (∀ n, u n ≤ b) ∧ Tendsto (val ∘ u) atTop (𝓝 (val b))
  lower_limit : ∀ u : ℕ → L, Antitone u → BddBelow (range (val ∘ u)) →
    ∃ b, (∀ n, b ≤ u n) ∧ Tendsto (val ∘ u) atTop (𝓝 (val b))

/-- ContinuousRankLatticesAndFiltrations §1.1: a continuous rank lattice is a bounded real-valued
lattice with `val ⊥ = 0`. -/
structure IsContinuousRankLattice {L : Type*} [Lattice L] [BoundedOrder L] (val : L → ℝ) : Prop
    extends IsRealValuedLattice val where
  val_bot : val ⊥ = 0

/-- ContinuousRankLatticesAndFiltrations, Conventions: the rank distance
`rd(a, b) = val(a ⊔ b) − val(a ⊓ b)`. -/
def rankDist {L : Type*} [Lattice L] (val : L → ℝ) (a b : L) : ℝ :=
  val (a ⊔ b) - val (a ⊓ b)

/-- ContinuousRankLatticesAndFiltrations, Conventions: the relative rank
`rel(a, b) = val(a) − val(a ⊓ b)`. -/
def relRank {L : Type*} [Lattice L] (val : L → ℝ) (a b : L) : ℝ :=
  val a - val (a ⊓ b)

/-- ContinuousRankLatticesAndFiltrations §3.1: an L² filtration of a continuous rank lattice `L`,
taken with its complete-lattice structure, is a decreasing, left-continuous map `x : ℝ → L` with
join `⊤` and meet `⊥` such that `a ↦ a · val (x a)` is integrable on `(0, ∞)` and
`a ↦ a · (val ⊤ − val (x a))` on `(−∞, 0)`. -/
structure IsSquareIntegrableFiltration {L : Type*} [CompleteLattice L] (val : L → ℝ)
    (x : ℝ → L) : Prop where
  antitone : Antitone x
  eq_iInf_lt : ∀ a, x a = ⨅ b ∈ Iio a, x b
  iSup_eq_top : ⨆ a, x a = ⊤
  iInf_eq_bot : ⨅ a, x a = ⊥
  integrableOn_Ioi : IntegrableOn (fun a => a * val (x a)) (Ioi 0)
  integrableOn_Iio : IntegrableOn (fun a => a * (val ⊤ - val (x a))) (Iio 0)

/-- ContinuousRankLatticesAndFiltrations §3.2: the constant filtration `const_c`, equal to `⊤` for
`a ≤ c` and to `⊥` for `a > c`. -/
def constFiltration {𝔏 : Type*} [Lattice 𝔏] [BoundedOrder 𝔏] (c : ℝ) : ℝ → 𝔏 :=
  fun a => if a ≤ c then ⊤ else ⊥

/-- ContinuousRankLatticesAndFiltrations §5.1: the L² distance
`d(x, y) = (2 ∫_0^∞ [I(x, y, r) + I(y, x, r)] dr)^(1/2)`, where
`I(x, y, r) = ∫ rel(x_a, y_(a − r)) da`. -/
def filtrationDist {L : Type*} [Lattice L] (val : L → ℝ) (x y : ℝ → L) : ℝ :=
  Real.sqrt (2 * ∫ r in Ioi 0,
    ((∫ a, relRank val (x a) (y (a - r))) + ∫ a, relRank val (y a) (x (a - r))))

/-- ContinuousRankLatticesAndFiltrations §7.1: the sup-convolution
`(x ∗ y)_c = ⨅_(c' < c) ⨆_b (x_b ⊓ y_(c' − b))`. -/
def supConv {L : Type*} [CompleteLattice L] (x y : ℝ → L) : ℝ → L :=
  fun c => ⨅ c' ∈ Iio c, ⨆ b, x b ⊓ y (c' - b)

/-- ContinuousRankLatticesAndFiltrations, Layer 8: the integrated degree
`ID_deg(z) = ∫_(a > 0) deg(z_a) da + ∫_(a ≤ 0) (deg(z_a) − deg(⊤)) da`. -/
def degreeIntegral {L : Type*} [CompleteLattice L] (deg : L → ℝ) (z : ℝ → L) : ℝ :=
  (∫ a in Ioi 0, deg (z a)) + ∫ a in Iic 0, (deg (z a) - deg ⊤)

/-! ## Definitions of LatticeSystemsWithRealScalingAndPlaces, restated -/

/-- LatticeSystemsWithRealScalingAndPlaces §1.1: a shift lattice is a real-valued lattice with a
real `rank`, a flow of order automorphisms `shift s` (`shift 0` is the identity,
`shift (s + t) = shift s ∘ shift t`, and each `shift s` preserves and reflects the order) raising
`val` by `s · rank`, and a base point of `val` zero with `base ≤ shift s base` for `s ≥ 0`. -/
structure IsShiftLattice {L : Type*} [Lattice L] (val : L → ℝ) (rank : ℝ) (shift : ℝ → L → L)
    (base : L) : Prop extends IsRealValuedLattice val where
  shift_zero : ∀ a, shift 0 a = a
  shift_add_apply : ∀ s t a, shift (s + t) a = shift s (shift t a)
  shift_le_shift_iff : ∀ s a b, shift s a ≤ shift s b ↔ a ≤ b
  val_shift_apply : ∀ s a, val (shift s a) = val a + s * rank
  val_base_eq_zero : val base = 0
  base_le_shift_base : ∀ s, 0 ≤ s → base ≤ shift s base

/-- LatticeSystemsWithRealScalingAndPlaces §1.2: `F` is an L² point if `F ≤ shift s F` for `s ≥ 0`
and both `r ↦ rel(F, shift_r base)` and `r ↦ rel(base, shift_r F)` are integrable on `(0, ∞)`. -/
structure IsSquareIntegrablePoint {L : Type*} [Lattice L] (val : L → ℝ) (shift : ℝ → L → L)
    (base F : L) : Prop where
  le_shift : ∀ s, 0 ≤ s → F ≤ shift s F
  integrableOn_relRank_shift_base : IntegrableOn (fun r => relRank val F (shift r base)) (Ioi 0)
  integrableOn_relRank_base_shift : IntegrableOn (fun r => relRank val base (shift r F)) (Ioi 0)

/-- LatticeSystemsWithRealScalingAndPlaces §1.4: the distance
`d(F, G) = (2 ∫_0^∞ (rel(F, shift_r G) + rel(G, shift_r F)) dr)^(1/2)` of two L² points. -/
def shiftDist {L : Type*} [Lattice L] (val : L → ℝ) (shift : ℝ → L → L) (F G : L) : ℝ :=
  Real.sqrt (2 * ∫ r in Ioi 0, (relRank val F (shift r G) + relRank val G (shift r F)))

/-! ## Definition of MatroidOptimization, restated -/

/-- MatroidOptimization §4.2: the Lovász extension of a set function `f` at `w : α → ℝ`, the sum
over the values `t` of `w` of `t * (f {w ≥ t} - f {w > t})`. -/
def lovaszExtension {α : Type*} [Fintype α] (f : Finset α → ℝ) (w : α → ℝ) : ℝ :=
  ∑ t ∈ Finset.univ.image w,
    t * (f (Finset.univ.filter fun i => t ≤ w i) - f (Finset.univ.filter fun i => t < w i))

/-! ## Layer 2: The sorting inequality of exponent 2 -/

/-- README 2.2: in a shift lattice, the L² points satisfy the sorting inequality of exponent 2:
`d(F ⊓ G, F′ ⊓ G′)² + d(F ⊔ G, F′ ⊔ G′)² ≤ d(F, F′)² + d(G, G′)²`. -/
theorem IsShiftLattice.shiftDist_inf_sq_add_shiftDist_sup_sq_le {L : Type*} [Lattice L]
    {val : L → ℝ} {rank : ℝ} {shift : ℝ → L → L} {base : L}
    (h : IsShiftLattice val rank shift base) {F G F' G' : L}
    (hF : IsSquareIntegrablePoint val shift base F) (hG : IsSquareIntegrablePoint val shift base G)
    (hF' : IsSquareIntegrablePoint val shift base F')
    (hG' : IsSquareIntegrablePoint val shift base G') :
    shiftDist val shift (F ⊓ G) (F' ⊓ G') ^ 2 + shiftDist val shift (F ⊔ G) (F' ⊔ G') ^ 2 ≤
      shiftDist val shift F F' ^ 2 + shiftDist val shift G G' ^ 2 := by
  sorry

/-- README 2.3: the L² filtrations of a continuous rank lattice, with levelwise meets and joins and
the distance `d`, satisfy the sorting inequality of exponent 2. -/
theorem filtrationDist_inf_sq_add_filtrationDist_sup_sq_le {L : Type*} [CompleteLattice L]
    {val : L → ℝ} (hL : IsContinuousRankLattice val) {x x' y y' : ℝ → L}
    (hx : IsSquareIntegrableFiltration val x) (hx' : IsSquareIntegrableFiltration val x')
    (hy : IsSquareIntegrableFiltration val y) (hy' : IsSquareIntegrableFiltration val y') :
    filtrationDist val (x ⊓ y) (x' ⊓ y') ^ 2 + filtrationDist val (x ⊔ y) (x' ⊔ y') ^ 2 ≤
      filtrationDist val x x' ^ 2 + filtrationDist val y y' ^ 2 := by
  sorry

/-! ## Layer 3: Dominated and monotone convergence -/

/-- README 3.1, dominated convergence: let `x`, `u`, `v` and `w i` be L² filtrations. If at almost
every level `a` the values `w i a` converge to `x a` for the rank distance and lie between `u a`
and `v a` for every `i`, then `d(w i, x) → 0`. -/
theorem tendsto_filtrationDist_of_ae_tendsto_of_ae_mem_Icc {L : Type*} [CompleteLattice L]
    [MetricSpace L] {val : L → ℝ} (hL : IsContinuousRankLattice val)
    (hd : ∀ a b, dist a b = rankDist val a b) {x u v : ℝ → L} {w : ℕ → ℝ → L}
    (hx : IsSquareIntegrableFiltration val x) (hu : IsSquareIntegrableFiltration val u)
    (hv : IsSquareIntegrableFiltration val v) (hw : ∀ i, IsSquareIntegrableFiltration val (w i))
    (hlim : ∀ᵐ a, Tendsto (fun i => w i a) atTop (𝓝 (x a)))
    (hbd : ∀ᵐ a, ∀ i, w i a ∈ Icc (u a) (v a)) :
    Tendsto (fun i => filtrationDist val (w i) x) atTop (𝓝 0) := by
  sorry

/-- README 3.2, monotone convergence of L² points: in a shift lattice, an increasing sequence of
L² points at bounded distance from the base point has a least upper bound in `L`, which is an L²
point and the limit of the sequence. -/
theorem IsShiftLattice.exists_isLUB_tendsto_shiftDist_of_monotone {L : Type*} [Lattice L]
    {val : L → ℝ} {rank : ℝ} {shift : ℝ → L → L} {base : L}
    (h : IsShiftLattice val rank shift base) {F : ℕ → L} (hmono : Monotone F)
    (hF : ∀ n, IsSquareIntegrablePoint val shift base (F n))
    (hbdd : BddAbove (range fun n => shiftDist val shift (F n) base)) :
    ∃ G, IsLUB (range F) G ∧ IsSquareIntegrablePoint val shift base G ∧
      Tendsto (fun n => shiftDist val shift (F n) G) atTop (𝓝 0) := by
  sorry

/-- README 3.3, monotone convergence of filtrations: an increasing sequence of L² filtrations at
bounded distance from `const_0` converges to the family `a ↦ ⨅_(b < a) ⨆_n x_n(b)`, which is an
L² filtration. -/
theorem isSquareIntegrableFiltration_iInf_iSup_and_tendsto_of_monotone {L : Type*}
    [CompleteLattice L] {val : L → ℝ} (hL : IsContinuousRankLattice val) {x : ℕ → ℝ → L}
    (hmono : Monotone x) (hx : ∀ n, IsSquareIntegrableFiltration val (x n))
    (hbdd : BddAbove (range fun n => filtrationDist val (x n) (constFiltration 0))) :
    IsSquareIntegrableFiltration val (fun a => ⨅ b ∈ Iio a, ⨆ n, x n b) ∧
      Tendsto (fun n => filtrationDist val (x n) (fun a => ⨅ b ∈ Iio a, ⨆ n, x n b)) atTop
        (𝓝 0) := by
  sorry

/-! ## Layer 4: Convolution as a meet of joins -/

/-- README 4.1(a), (b): for L² filtrations `x`, `y`, `z`, the triangle defect
`T(a, b) = rd(x_a, z_(a+b)) + rd(z_(a+b), y_b) − rd(x_a, y_b)` is integrable on `ℝ²`, and its
integral is the square defect
`‖x‖² + ‖y‖² − ‖z‖² − d(x, y)² + d(z, x)² + d(z, y)²`, with `‖x‖ = d(x, const_0)`. -/
theorem integrable_and_integral_triangleDefect {L : Type*} [CompleteLattice L] {val : L → ℝ}
    (hL : IsContinuousRankLattice val) {x y z : ℝ → L} (hx : IsSquareIntegrableFiltration val x)
    (hy : IsSquareIntegrableFiltration val y) (hz : IsSquareIntegrableFiltration val z) :
    Integrable (fun p : ℝ × ℝ => rankDist val (x p.1) (z (p.1 + p.2)) +
      rankDist val (z (p.1 + p.2)) (y p.2) - rankDist val (x p.1) (y p.2)) ∧
    ∫ p : ℝ × ℝ, (rankDist val (x p.1) (z (p.1 + p.2)) +
      rankDist val (z (p.1 + p.2)) (y p.2) - rankDist val (x p.1) (y p.2)) =
        filtrationDist val x (constFiltration 0) ^ 2 + filtrationDist val y (constFiltration 0) ^ 2 -
          filtrationDist val z (constFiltration 0) ^ 2 - filtrationDist val x y ^ 2 +
          filtrationDist val z x ^ 2 + filtrationDist val z y ^ 2 := by
  sorry

/-- README 4.2: the convolution of two L² filtrations is a meet of joins,
`(x ∗ y)_c = ⨅_a (x_a ⊔ y_(c − a))`. -/
theorem supConv_eq_iInf_sup {L : Type*} [CompleteLattice L] {val : L → ℝ}
    (hL : IsContinuousRankLattice val) {x y : ℝ → L} (hx : IsSquareIntegrableFiltration val x)
    (hy : IsSquareIntegrableFiltration val y) (c : ℝ) :
    supConv x y c = ⨅ a, x a ⊔ y (c - a) := by
  sorry

/-- README 4.2: the triangle defect vanishes at `z = x ∗ y`:
`rd(x_a, (x ∗ y)_(a+b)) + rd((x ∗ y)_(a+b), y_b) = rd(x_a, y_b)` for all `a`, `b`. -/
theorem rankDist_add_rankDist_supConv {L : Type*} [CompleteLattice L] {val : L → ℝ}
    (hL : IsContinuousRankLattice val) {x y : ℝ → L} (hx : IsSquareIntegrableFiltration val x)
    (hy : IsSquareIntegrableFiltration val y) (a b : ℝ) :
    rankDist val (x a) (supConv x y (a + b)) + rankDist val (supConv x y (a + b)) (y b) =
      rankDist val (x a) (y b) := by
  sorry

/-! ## Layer 5: Integrated degrees of arbitrary functions -/

/-- README 5.3(a): on the subsets of a finite set `α`, ranked by weights `w`, the L² filtrations
are exactly the families `a ↦ {i | a ≤ X i}`, each for exactly one `X : α → ℝ`. Positive weights
make the subsets a continuous rank lattice; the equivalence itself holds for every `w`. -/
theorem isSquareIntegrableFiltration_iff_existsUnique_eq_setOf_le {α : Type*} [Fintype α]
    (w : α → ℝ) (x : ℝ → Set α) :
    IsSquareIntegrableFiltration (fun A : Set α => ∑ i, A.indicator w i) x ↔
      ∃! X : α → ℝ, x = fun a => {i | a ≤ X i} := by
  sorry

/-- README 5.3(b): for every function `χ` on the subsets of a finite set `α` and every
`X : α → ℝ`, the integrated degree of `χ − χ(∅)` at the family `a ↦ {i | a ≤ X i}` is the Lovász
extension of `χ` at `X`. -/
theorem degreeIntegral_sub_eq_lovaszExtension {α : Type*} [Fintype α] (χ : Set α → ℝ)
    (X : α → ℝ) :
    degreeIntegral (fun A => χ A - χ ∅) (fun a => {i | a ≤ X i}) =
      lovaszExtension (fun S : Finset α => χ S) X := by
  sorry

end TauCetiRoadmap.ContinuousRankLatticesAndFiltrationsPartIV
