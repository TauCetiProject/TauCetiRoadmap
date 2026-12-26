module

public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.MeasureTheory.Integral.IntegrableOn
public import Mathlib.MeasureTheory.Measure.Haar.OfBasis
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Sublattice
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import TauCeti.Topology.MetricSpace.CATZero

/-!
# Continuous rank lattices and their filtrations, part II: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the few definitions
they need. Section numbers refer to the README.

Every headline of the README is statable at the pins and is stated here:

* geodesic points (1.1): `existsUnique_isGeodesicPoint`, `IsGeodesicPoint.map`;
* metric cones (4.1, 4.2, 4.5, 4.6): `IsConeStructure.basedPairing_smul_smul`,
  `IsConeStructure.basedPairing_add_le`, `IsConeStructure.boxSum_isometry_of_opposite`,
  `IsConeStructure.exists_isFlatSet_of_compatible`;
* three inequalities (5.1–5.3): `sum_dist_sq_compl_le`, `sum_prod_mul_dist_sq_le`,
  `infDist_sq_le_add_of_nearest_mem`;
* rescaled ultralimits (6.2, 6.3): `exists_pseudoMetricSpace_admissibleFamily`,
  `separationQuotient_admissibleFamily_hadamard`, `exists_isConeStructure_separationQuotient`;
* the cone theorem (7.2, 7.3): `isCATZeroSpace_squareIntegrableFiltration`,
  `exists_isConeStructure_squareIntegrableFiltration`,
  `integral_mul_add_integral_mul_le_supConv`;
* opposite filtrations (9.1, 9.2): `supConv_eq_constFiltration_zero_iff`,
  `integral_mul_add_integral_mul_eq_zero_iff`;
* the canonical filtration (10.3): `existsUnique_canonicalFiltration`,
  `degreeIntegral_le_mul_of_canonical`.

Conventions of the formal statements:

* CAT(0) is Tau Ceti's `TauCeti.IsCATZeroSpace`; a Hadamard space is a complete one.
* Geodesic points, box sums and projections are given by predicates (`IsGeodesicPoint`,
  `IsBoxSum`, nearest points written out), never by choice; in a CAT(0) metric space they
  determine their point (1.1).
* A cone structure is a base point `o` with a map `smul : ℝ≥0 → X → X` satisfying the laws of a
  monoid action and the metric axioms of 4.1 (`IsConeStructure`). For a type with
  `[MulAction ℝ≥0 X]` it is `IsConeStructure o (· • ·)`.
* The filtration strand restates, with the same bodies, the definitions of
  ContinuousRankLatticesAndFiltrations it needs (`IsRealValuedLattice`, `IsContinuousRankLattice`,
  `rankDist`, `relRank`, `IsSquareIntegrableFiltration`, `SquareIntegrableFiltration`,
  `IsJointRankMeasure`, `filtrationDist`, `supConv`, `degreeIntegral`), since this file cannot
  import another roadmap. As there, a continuous rank lattice carries its complete-lattice
  structure, and a metric on the filtrations is a binder tied to `filtrationDist` by a hypothesis.
* The rescaled ultralimit is the separation quotient of the type of admissible families, for a
  pseudometric that is a binder tied to the `𝒰`-limit by a hypothesis; its existence is
  `exists_pseudoMetricSpace_admissibleFamily`.

Targets other than the headlines are not restated here; README.md states them.
-/

@[expose] public section

noncomputable section

open MeasureTheory Filter Topology Set TauCeti
open scoped NNReal ENNReal

namespace TauCetiRoadmap.ContinuousRankLatticesAndFiltrationsPartII

/-! ## Layer 1: Geodesic points and a dense criterion -/

/-- README 1.1(a): `p` is a geodesic point of `x, y` at time `t` if
`d(z, p)² ≤ (1 − t)·d(z, x)² + t·d(z, y)² − t(1 − t)·d(x, y)²` for every `z`. -/
def IsGeodesicPoint {X : Type*} [PseudoMetricSpace X] (t : ℝ) (x y p : X) : Prop :=
  ∀ z, dist z p ^ 2 ≤
    (1 - t) * dist z x ^ 2 + t * dist z y ^ 2 - t * (1 - t) * dist x y ^ 2

/-- README 1.1(a): in a CAT(0) metric space, two points have exactly one geodesic point at each
time `t ∈ [0, 1]`. -/
theorem existsUnique_isGeodesicPoint {X : Type*} [MetricSpace X] [IsCATZeroSpace X] (x y : X)
    {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1) : ∃! p, IsGeodesicPoint t x y p := by
  sorry

/-- README 1.1(d): a 1-Lipschitz map between CAT(0) metric spaces that preserves `d(x, y)` maps
the geodesic points of `x, y` to those of `f x, f y`. -/
theorem IsGeodesicPoint.map {X Y : Type*} [MetricSpace X] [IsCATZeroSpace X] [MetricSpace Y]
    [IsCATZeroSpace Y] {f : X → Y} (hf : LipschitzWith 1 f) {x y p : X}
    (hxy : dist (f x) (f y) = dist x y) {t : ℝ} (ht : t ∈ Icc (0 : ℝ) 1)
    (hp : IsGeodesicPoint t x y p) : IsGeodesicPoint t (f x) (f y) (f p) := by
  sorry

/-! ## Layer 4: Metric cone structures -/

/-- README 4.1: a cone structure on `X` is a point `o` and an action `smul` of the multiplicative
monoid `ℝ≥0` with `0·x = o`, `d(a·x, a·y) = a·d(x, y)` and `d(a·x, b·x) = |a − b|·d(x, o)`. -/
structure IsConeStructure {X : Type*} [PseudoMetricSpace X] (o : X) (smul : ℝ≥0 → X → X) :
    Prop where
  one_smul : ∀ x, smul 1 x = x
  mul_smul : ∀ a b x, smul (a * b) x = smul a (smul b x)
  zero_smul : ∀ x, smul 0 x = o
  dist_smul : ∀ a x y, dist (smul a x) (smul a y) = a * dist x y
  dist_smul_smul : ∀ a b x, dist (smul a x) (smul b x) = |(a : ℝ) - b| * dist x o

/-- README 4.1: the pairing based at `o`, `⟨x, y⟩ = (‖x‖² + ‖y‖² − d(x, y)²)/2` with
`‖x‖ = d(x, o)`. -/
def basedPairing {X : Type*} [PseudoMetricSpace X] (o x y : X) : ℝ :=
  (dist x o ^ 2 + dist y o ^ 2 - dist x y ^ 2) / 2

/-- README 4.2: `s` is the box sum of `x` and `y`, `s = 2·m` for the geodesic point `m` of `x, y`
at time `1/2`. -/
def IsBoxSum {X : Type*} [PseudoMetricSpace X] (smul : ℝ≥0 → X → X) (x y s : X) : Prop :=
  ∃ m, IsGeodesicPoint (1 / 2) x y m ∧ smul 2 m = s

/-- README 4.5: the cancellation set `E(x, x′) = {z : ⟨z, x⟩ + ⟨z, x′⟩ = 0}`. -/
def cancellationSet {X : Type*} [PseudoMetricSpace X] (o x x' : X) : Set X :=
  {z | basedPairing o z x + basedPairing o z x' = 0}

/-- README 4.4: a flat set contains `o`, is closed under scaling and box sums, and the pairing
`⟨z, ·⟩` is additive on box sums of its points for each of its points `z`. -/
structure IsFlatSet {X : Type*} [PseudoMetricSpace X] (o : X) (smul : ℝ≥0 → X → X) (K : Set X) :
    Prop where
  zero_mem : o ∈ K
  smul_mem : ∀ (a : ℝ≥0) {x}, x ∈ K → smul a x ∈ K
  boxSum_mem : ∀ {x y s}, x ∈ K → y ∈ K → IsBoxSum smul x y s → s ∈ K
  basedPairing_boxSum : ∀ {z x y s}, z ∈ K → x ∈ K → y ∈ K → IsBoxSum smul x y s →
    basedPairing o z s = basedPairing o z x + basedPairing o z y

/-- README 4.1(b): on a CAT(0) metric space with a cone structure, the pairing is homogeneous:
`⟨a·x, b·y⟩ = ab·⟨x, y⟩`. -/
theorem IsConeStructure.basedPairing_smul_smul {X : Type*} [MetricSpace X] [IsCATZeroSpace X]
    {o : X} {smul : ℝ≥0 → X → X} (hc : IsConeStructure o smul) (a b : ℝ≥0) (x y : X) :
    basedPairing o (smul a x) (smul b y) = a * b * basedPairing o x y := by
  sorry

/-- README 4.2(b): on a CAT(0) metric space with a cone structure, the pairing is superadditive
for the box sum: `⟨z, x⟩ + ⟨z, y⟩ ≤ ⟨z, x ⊞ y⟩`. -/
theorem IsConeStructure.basedPairing_add_le {X : Type*} [MetricSpace X] [IsCATZeroSpace X]
    {o : X} {smul : ℝ≥0 → X → X} (hc : IsConeStructure o smul) {x y s : X}
    (hs : IsBoxSum smul x y s) (z : X) :
    basedPairing o z x + basedPairing o z y ≤ basedPairing o z s := by
  sorry

/-- README 4.5(b): let `x ⊞ x′ = o`. For `z, w` in the cancellation set `E = E(x, x′)`, the box sum
`z ⊞ x` lies in `E`, `d(z ⊞ x, w ⊞ x) = d(z, w)`, and `(z ⊞ x) ⊞ x′ = z`: translation by `x` is an
isometry of `E`, inverted by translation by `x′`. -/
theorem IsConeStructure.boxSum_isometry_of_opposite {X : Type*} [MetricSpace X]
    [IsCATZeroSpace X] {o : X} {smul : ℝ≥0 → X → X} (hc : IsConeStructure o smul) {x x' : X}
    (hopp : IsBoxSum smul x x' o) {z w s u : X} (hz : z ∈ cancellationSet o x x')
    (hw : w ∈ cancellationSet o x x') (hs : IsBoxSum smul z x s) (hu : IsBoxSum smul w x u) :
    s ∈ cancellationSet o x x' ∧ dist s u = dist z w ∧ IsBoxSum smul s x' z := by
  sorry

/-- README 4.6: a family of opposite pairs `(x j, x' j)` that are compatible, each pair lying in
the cancellation set of every pair, lies in one flat set on which every pairing sum
`⟨·, x j⟩ + ⟨·, x' j⟩` vanishes. -/
theorem IsConeStructure.exists_isFlatSet_of_compatible {X : Type*} [MetricSpace X]
    [IsCATZeroSpace X] {o : X} {smul : ℝ≥0 → X → X} (hc : IsConeStructure o smul) {J : Type*}
    (x x' : J → X) (hopp : ∀ j, IsBoxSum smul (x j) (x' j) o)
    (hcompat : ∀ j k, x k ∈ cancellationSet o (x j) (x' j) ∧
      x' k ∈ cancellationSet o (x j) (x' j)) :
    ∃ K : Set X, IsFlatSet o smul K ∧ (∀ j, x j ∈ K ∧ x' j ∈ K) ∧
      ∀ z ∈ K, ∀ j, z ∈ cancellationSet o (x j) (x' j) := by
  sorry

/-! ## Layer 5: Three inequalities -/

/-- README 5.1, the cube inequality (Enflo type 2 with constant 1): in a pseudometric space with
the quadrilateral inequality, let `v` be a map from the vertices of the cube `{0, 1}^q`, a vertex
written as the set `A` of its coordinates equal to 1. Then the sum of the squared diagonals
`d(v A, v Aᶜ)²` is at most the sum over vertices of the squared edges `d(v A, v (A ∆ {k}))²` at
them. -/
theorem sum_dist_sq_compl_le {X : Type*} [PseudoMetricSpace X]
    (hquad : ∀ w x y z : X, dist w y ^ 2 + dist x z ^ 2 ≤
      dist w x ^ 2 + dist x y ^ 2 + dist y z ^ 2 + dist z w ^ 2)
    (q : ℕ) (v : Finset (Fin q) → X) :
    ∑ A, dist (v A) (v Aᶜ) ^ 2 ≤ ∑ A, ∑ k, dist (v A) (v (symmDiff A {k})) ^ 2 := by
  sorry

/-- README 5.2, inductive means: in a CAT(0) metric space let `b` minimise
`y ↦ Σ_j w_j·d(y, z_j)²` for a probability vector `w`. Let `m k j` be the inductive mean of
`z (j 0), …, z (j k)`: `m 0 j = z (j 0)`, and `m (k + 1) j` is the geodesic point at time
`1/(k + 2)` of `m k` of the first `k + 1` indices and the last sample. Then the `w`-weighted mean
square distance of the `n`-th inductive mean to `b` is at most `V/(n + 1)`, where
`V = Σ_j w_j·d(z_j, b)²`. -/
theorem sum_prod_mul_dist_sq_le {X ι : Type*} [MetricSpace X] [IsCATZeroSpace X] [Fintype ι]
    (z : ι → X) (w : ι → ℝ) (hw0 : ∀ j, 0 ≤ w j) (hw1 : ∑ j, w j = 1) {b : X}
    (hb : ∀ y, ∑ j, w j * dist b (z j) ^ 2 ≤ ∑ j, w j * dist y (z j) ^ 2)
    (m : (k : ℕ) → (Fin (k + 1) → ι) → X) (hm0 : ∀ j, m 0 j = z (j 0))
    (hm : ∀ (k : ℕ) (j : Fin (k + 2) → ι),
      IsGeodesicPoint (1 / ((k : ℝ) + 2)) (m k (Fin.init j)) (z (j (Fin.last (k + 1))))
        (m (k + 1) j))
    (n : ℕ) :
    ∑ j : Fin (n + 1) → ι, (∏ i, w (j i)) * dist (m n j) b ^ 2 ≤
      (∑ j, w j * dist (z j) b ^ 2) / ((n : ℝ) + 1) := by
  sorry

/-- CATZeroSpaces 3.1, restated: `C` is geodesically convex if every geodesic segment between two
of its points stays in it. -/
def IsGeodesicallyConvexSet {X : Type*} [PseudoMetricSpace X] (C : Set X) : Prop :=
  ∀ ⦃x⦄, x ∈ C → ∀ ⦃y⦄, y ∈ C → ∀ ⦃γ : ℝ → X⦄, IsGeodesicSegment γ x y →
    ∀ t ∈ Icc (0 : ℝ) 1, γ t ∈ C

/-- README 5.3, projections onto three sets: in a Hadamard space let `A` be closed, geodesically
convex and nonempty, `B` nonempty, and `C` contain the nearest point in `A` of every point of
`B`. Then `d(y, C)² ≤ d(y, A)² + d(y, B)²` for every `y`. -/
theorem infDist_sq_le_add_of_nearest_mem {X : Type*} [MetricSpace X] [CompleteSpace X]
    [IsCATZeroSpace X] {A B C : Set X} (hA : IsClosed A) (hAc : IsGeodesicallyConvexSet A)
    (hAn : A.Nonempty) (hBn : B.Nonempty)
    (hC : ∀ b ∈ B, ∀ p ∈ A, (∀ q ∈ A, dist b p ≤ dist b q) → p ∈ C) (y : X) :
    Metric.infDist y C ^ 2 ≤ Metric.infDist y A ^ 2 + Metric.infDist y B ^ 2 := by
  sorry

/-! ## Layer 6: Products, rescaling and ultralimits -/

/-- README 6.2: the admissible families for an ultrafilter `𝒰`, base points `o` and scales `s`,
as a subtype of the product: the families `x` along which `|s i|·d(x i, o i)` is bounded above
with respect to `𝒰`, that is, bounded on a member of `𝒰`. -/
def AdmissibleFamily {I : Type*} {X : I → Type*} [∀ i, PseudoMetricSpace (X i)]
    (𝒰 : Ultrafilter I) (o : ∀ i, X i) (s : I → ℝ) : Type _ :=
  {x : ∀ i, X i // IsBoundedUnder (· ≤ ·) (𝒰 : Filter I) fun i => |s i| * dist (x i) (o i)}

/-- README 6.2(a): `ρ(x, y) = 𝒰-lim |s i|·d(x i, y i)` exists and is a pseudometric on the
admissible families. -/
theorem exists_pseudoMetricSpace_admissibleFamily {I : Type*} {X : I → Type*}
    [∀ i, PseudoMetricSpace (X i)] (𝒰 : Ultrafilter I) (o : ∀ i, X i) (s : I → ℝ) :
    ∃ m : PseudoMetricSpace (AdmissibleFamily 𝒰 o s), ∀ x y : AdmissibleFamily 𝒰 o s,
      Tendsto (fun i => |s i| * dist (x.val i) (y.val i)) (𝒰 : Filter I) (𝓝 (m.dist x y)) := by
  sorry

/-- README 6.3(a): for every ultrafilter on every index set and all scales, the rescaled
ultralimit of Hadamard spaces, the metric quotient of the admissible families, is a Hadamard
space whose geodesic points are taken coordinatewise. -/
theorem separationQuotient_admissibleFamily_hadamard {I : Type*} (𝒰 : Ultrafilter I)
    {X : I → Type*} [∀ i, MetricSpace (X i)] [∀ i, CompleteSpace (X i)]
    [∀ i, IsCATZeroSpace (X i)] (o : ∀ i, X i) (s : I → ℝ)
    [PseudoMetricSpace (AdmissibleFamily 𝒰 o s)]
    (hd : ∀ x y : AdmissibleFamily 𝒰 o s,
      Tendsto (fun i => |s i| * dist (x.val i) (y.val i)) (𝒰 : Filter I) (𝓝 (dist x y))) :
    CompleteSpace (SeparationQuotient (AdmissibleFamily 𝒰 o s)) ∧
      IsCATZeroSpace (SeparationQuotient (AdmissibleFamily 𝒰 o s)) ∧
      ∀ t ∈ Icc (0 : ℝ) 1, ∀ x y p : AdmissibleFamily 𝒰 o s,
        (∀ᶠ i in (𝒰 : Filter I), IsGeodesicPoint t (x.val i) (y.val i) (p.val i)) →
          IsGeodesicPoint t (SeparationQuotient.mk x) (SeparationQuotient.mk y)
            (SeparationQuotient.mk p) := by
  sorry

/-- README 6.3(b): if every factor is a metric space with a cone structure whose cone point is
the base point, coordinatewise scaling is a cone structure on the rescaled ultralimit, with the
class of the cone points as its cone point, and a family of box sums of the factors, on a member
of `𝒰`, is a box sum in the ultralimit. Neither completeness nor CAT(0) of the factors is needed;
for Hadamard factors the box sums exist (README 4.2). -/
theorem exists_isConeStructure_separationQuotient {I : Type*} (𝒰 : Ultrafilter I)
    {X : I → Type*} [∀ i, MetricSpace (X i)]
    (o : ∀ i, X i) (s : I → ℝ) (smul : ∀ i, ℝ≥0 → X i → X i)
    (hc : ∀ i, IsConeStructure (o i) (smul i)) [PseudoMetricSpace (AdmissibleFamily 𝒰 o s)]
    (hd : ∀ x y : AdmissibleFamily 𝒰 o s,
      Tendsto (fun i => |s i| * dist (x.val i) (y.val i)) (𝒰 : Filter I) (𝓝 (dist x y))) :
    ∃ sm : ℝ≥0 → SeparationQuotient (AdmissibleFamily 𝒰 o s) →
        SeparationQuotient (AdmissibleFamily 𝒰 o s),
      (∀ (a : ℝ≥0) (x y : AdmissibleFamily 𝒰 o s), (∀ i, y.val i = smul i a (x.val i)) →
        sm a (SeparationQuotient.mk x) = SeparationQuotient.mk y) ∧
      (∀ z : AdmissibleFamily 𝒰 o s, (∀ i, z.val i = o i) →
        IsConeStructure (SeparationQuotient.mk z) sm) ∧
      ∀ x y u : AdmissibleFamily 𝒰 o s,
        (∀ᶠ i in (𝒰 : Filter I), IsBoxSum (smul i) (x.val i) (y.val i) (u.val i)) →
          IsBoxSum sm (SeparationQuotient.mk x) (SeparationQuotient.mk y)
            (SeparationQuotient.mk u) := by
  sorry

/-! ## Layer 7: The cone of L² filtrations

The definitions of ContinuousRankLatticesAndFiltrations that the statements need, with the same
bodies. -/

/-- ContinuousRankLatticesAndFiltrations 1.1: a real-valued lattice is a lattice with a function
`val : L → ℝ` that is modular, strictly monotone, and has limits along monotone sequences on which
it is bounded. -/
structure IsRealValuedLattice {L : Type*} [Lattice L] (val : L → ℝ) : Prop where
  sup_add_inf : ∀ a b, val (a ⊔ b) + val (a ⊓ b) = val a + val b
  strictMono : StrictMono val
  upper_limit : ∀ u : ℕ → L, Monotone u → BddAbove (range (val ∘ u)) →
    ∃ b, (∀ n, u n ≤ b) ∧ Tendsto (val ∘ u) atTop (𝓝 (val b))
  lower_limit : ∀ u : ℕ → L, Antitone u → BddBelow (range (val ∘ u)) →
    ∃ b, (∀ n, b ≤ u n) ∧ Tendsto (val ∘ u) atTop (𝓝 (val b))

/-- ContinuousRankLatticesAndFiltrations 1.1: a continuous rank lattice is a bounded real-valued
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

/-- ContinuousRankLatticesAndFiltrations 3.1: an L² filtration is a decreasing, left-continuous
map `x : ℝ → L` with join `⊤` and meet `⊥` such that `a ↦ a · val (x a)` is integrable on
`(0, ∞)` and `a ↦ a · (val ⊤ − val (x a))` on `(−∞, 0)`. -/
structure IsSquareIntegrableFiltration {L : Type*} [CompleteLattice L] (val : L → ℝ)
    (x : ℝ → L) : Prop where
  antitone : Antitone x
  eq_iInf_lt : ∀ a, x a = ⨅ b ∈ Iio a, x b
  iSup_eq_top : ⨆ a, x a = ⊤
  iInf_eq_bot : ⨅ a, x a = ⊥
  integrableOn_Ioi : IntegrableOn (fun a => a * val (x a)) (Ioi 0)
  integrableOn_Iio : IntegrableOn (fun a => a * (val ⊤ - val (x a))) (Iio 0)

/-- ContinuousRankLatticesAndFiltrations 3.1: the set `𝔉(L)` of L² filtrations, as a type. -/
abbrev SquareIntegrableFiltration {L : Type*} [CompleteLattice L] (val : L → ℝ) : Type _ :=
  {x : ℝ → L // IsSquareIntegrableFiltration val x}

/-- ContinuousRankLatticesAndFiltrations 4.2: `ν` is a joint rank measure of `x` and `y` if it is a
finite Borel measure on `ℝ²` with `ν([a, ∞) × [b, ∞)) = val (x a ⊓ y b)` for all `a, b`. -/
def IsJointRankMeasure {L : Type*} [Lattice L] (val : L → ℝ) (x y : ℝ → L)
    (ν : Measure (ℝ × ℝ)) : Prop :=
  IsFiniteMeasure ν ∧ ∀ a b, ν (Ici a ×ˢ Ici b) = ENNReal.ofReal (val (x a ⊓ y b))

/-- ContinuousRankLatticesAndFiltrations 5.1: the L² distance
`d(x, y) = (2 ∫_0^∞ [I(x, y, r) + I(y, x, r)] dr)^(1/2)`, where
`I(x, y, r) = ∫ rel(x_a, y_(a − r)) da`. -/
def filtrationDist {L : Type*} [Lattice L] (val : L → ℝ) (x y : ℝ → L) : ℝ :=
  Real.sqrt (2 * ∫ r in Ioi 0,
    ((∫ a, relRank val (x a) (y (a - r))) + ∫ a, relRank val (y a) (x (a - r))))

/-- ContinuousRankLatticesAndFiltrations 7.1: the sup-convolution
`(x ∗ y)_c = ⨅_(c' < c) ⨆_b (x_b ⊓ y_(c' − b))`. -/
def supConv {L : Type*} [CompleteLattice L] (x y : ℝ → L) : ℝ → L :=
  fun c => ⨅ c' ∈ Iio c, ⨆ b, x b ⊓ y (c' - b)

/-- ContinuousRankLatticesAndFiltrations, Layer 8: the integrated degree
`ID_deg(z) = ∫_(a > 0) deg(z_a) da + ∫_(a ≤ 0) (deg(z_a) − deg(⊤)) da`. -/
def degreeIntegral {L : Type*} [CompleteLattice L] (deg : L → ℝ) (z : ℝ → L) : ℝ :=
  (∫ a in Ioi 0, deg (z a)) + ∫ a in Iic 0, (deg (z a) - deg ⊤)

/-- ContinuousRankLatticesAndFiltrations 3.2: the constant filtration `const_c`, which is `⊤` for
`a ≤ c` and `⊥` for `a > c`. -/
def constFiltration {L : Type*} [Lattice L] [BoundedOrder L] (c : ℝ) : ℝ → L :=
  fun a => if a ≤ c then ⊤ else ⊥

/-- ContinuousRankLatticesAndFiltrations 3.3(b): the dilation `t·x`, with `(t·x)_a = x_(a/t)` for
`t > 0` and `0·x = const_0`. -/
def filtrationDilation {L : Type*} [Lattice L] [BoundedOrder L] (t : ℝ≥0) (x : ℝ → L) : ℝ → L :=
  fun a => if t = 0 then constFiltration 0 a else x (a / t)

/-- README 7.2(a): the L² filtrations of a continuous rank lattice, with the L² distance, form a
Hadamard space. -/
theorem isCATZeroSpace_squareIntegrableFiltration {L : Type*} [CompleteLattice L] {val : L → ℝ}
    [MetricSpace (SquareIntegrableFiltration val)] (hL : IsContinuousRankLattice val)
    (hd : ∀ x y : SquareIntegrableFiltration val, dist x y = filtrationDist val x.1 y.1) :
    CompleteSpace (SquareIntegrableFiltration val) ∧
      IsCATZeroSpace (SquareIntegrableFiltration val) := by
  sorry

/-- README 7.2(b), the cone theorem: dilation of filtrations, with the cone point `const_0`, is a
cone structure on `𝔉(L)`; for it, `x ⊞ y = x ∗ y`, and the pairing is the mixed moment
`⟨x, y⟩ = ∫ st dν_(x,y)`. -/
theorem exists_isConeStructure_squareIntegrableFiltration {L : Type*} [CompleteLattice L]
    {val : L → ℝ} [MetricSpace (SquareIntegrableFiltration val)]
    (hL : IsContinuousRankLattice val)
    (hd : ∀ x y : SquareIntegrableFiltration val, dist x y = filtrationDist val x.1 y.1) :
    ∃ sm : ℝ≥0 → SquareIntegrableFiltration val → SquareIntegrableFiltration val,
      (∀ a x, (sm a x).1 = filtrationDilation a x.1) ∧
      (∀ o : SquareIntegrableFiltration val, o.1 = constFiltration 0 → IsConeStructure o sm) ∧
      (∀ x y u : SquareIntegrableFiltration val, u.1 = supConv x.1 y.1 → IsBoxSum sm x y u) ∧
      ∀ o x y : SquareIntegrableFiltration val, o.1 = constFiltration 0 →
        ∀ ν, IsJointRankMeasure val x.1 y.1 ν → basedPairing o x y = ∫ p, p.1 * p.2 ∂ν := by
  sorry

/-- README 7.3: for all L² filtrations `x`, `y`, `z`, the mixed moments satisfy
`M(z, x) + M(z, y) ≤ M(z, x ∗ y)`, where `M(z, w) = ∫ st dν_(z,w)`. -/
theorem integral_mul_add_integral_mul_le_supConv {L : Type*} [CompleteLattice L] {val : L → ℝ}
    (hL : IsContinuousRankLattice val) {x y z : ℝ → L} (hz : IsSquareIntegrableFiltration val z)
    (hx : IsSquareIntegrableFiltration val x) (hy : IsSquareIntegrableFiltration val y)
    {ν₁ ν₂ ν₃ : Measure (ℝ × ℝ)} (h₁ : IsJointRankMeasure val z x ν₁)
    (h₂ : IsJointRankMeasure val z y ν₂) (h₃ : IsJointRankMeasure val z (supConv x y) ν₃) :
    ∫ p, p.1 * p.2 ∂ν₁ + ∫ p, p.1 * p.2 ∂ν₂ ≤ ∫ p, p.1 * p.2 ∂ν₃ := by
  sorry

/-! ## Layer 9: Opposite filtrations -/

/-- README 9.1(a): two L² filtrations are opposite, `x ∗ x′ = const_0`, exactly when their joint
rank measure is carried by the antidiagonal `s + t = 0`. -/
theorem supConv_eq_constFiltration_zero_iff {L : Type*} [CompleteLattice L] {val : L → ℝ}
    (hL : IsContinuousRankLattice val) {x x' : ℝ → L} (hx : IsSquareIntegrableFiltration val x)
    (hx' : IsSquareIntegrableFiltration val x') {ν : Measure (ℝ × ℝ)}
    (hν : IsJointRankMeasure val x x' ν) :
    supConv x x' = constFiltration 0 ↔ ∀ᵐ p ∂ν, p.1 + p.2 = 0 := by
  sorry

/-- README 9.2(a), (b): let `x`, `x′` be opposite. For an L² filtration `z`,
`M(z, x) + M(z, x′) = 0` exactly when every value `S` of `z` satisfies
`S = (S ⊓ x_a) ⊔ (S ⊓ x′_(−a))` at every `a` that is not an atom of the rank measure of `x`, that
is, every `a` with `val(x_a) = val(⨆_(c > a) x_c)`. -/
theorem integral_mul_add_integral_mul_eq_zero_iff {L : Type*} [CompleteLattice L] {val : L → ℝ}
    (hL : IsContinuousRankLattice val) {x x' z : ℝ → L} (hx : IsSquareIntegrableFiltration val x)
    (hx' : IsSquareIntegrableFiltration val x') (hz : IsSquareIntegrableFiltration val z)
    (hopp : supConv x x' = constFiltration 0) {ν₁ ν₂ : Measure (ℝ × ℝ)}
    (h₁ : IsJointRankMeasure val z x ν₁) (h₂ : IsJointRankMeasure val z x' ν₂) :
    ∫ p, p.1 * p.2 ∂ν₁ + ∫ p, p.1 * p.2 ∂ν₂ = 0 ↔
      ∀ b a, val (x a) = val (⨆ c ∈ Ioi a, x c) → z b = (z b ⊓ x a) ⊔ (z b ⊓ x' (-a)) := by
  sorry

/-! ## Layer 10: Slope maximisers and the canonical filtration -/

/-- README 10.2: `deg` is closed on `P`: if `S n ∈ P` tend to `T` in rank distance and
`lim inf deg (S n) ≥ c`, then `T ∈ P` and `deg T ≥ c`. -/
def IsClosedDegree {L : Type*} [Lattice L] (val : L → ℝ) (P : Set L) (deg : L → ℝ) : Prop :=
  ∀ (S : ℕ → L) (T : L) (c : ℝ), (∀ n, S n ∈ P) →
    Tendsto (fun n => rankDist val (S n) T) atTop (𝓝 0) →
    (∀ ε > 0, ∀ᶠ n in atTop, c - ε ≤ deg (S n)) → T ∈ P ∧ c ≤ deg T

/-- ContinuousRankLatticesAndFiltrations 3.2: the one-step filtration `1_S`, which is `⊤` for
`a ≤ 0`, `S` for `0 < a ≤ 1` and `⊥` for `a > 1`. -/
def oneStepFiltration {L : Type*} [Lattice L] [BoundedOrder L] (S : L) : ℝ → L :=
  fun a => if a ≤ 0 then ⊤ else if a ≤ 1 then S else ⊥

/-- README 7.2: the pairing of the cone of L² filtrations,
`⟨x, y⟩ = (d(x, const_0)² + d(y, const_0)² − d(x, y)²)/2`. -/
def filtrationPairing {L : Type*} [CompleteLattice L] (val : L → ℝ) (x y : ℝ → L) : ℝ :=
  (filtrationDist val x (constFiltration 0) ^ 2 + filtrationDist val y (constFiltration 0) ^ 2 -
    filtrationDist val x y ^ 2) / 2

/-- README 10.3(b), (c), the canonical filtration: let `P` be a sublattice containing `⊥` and `⊤`,
and `deg` supermodular and closed on `P` with `deg ⊥ = 0`, such that `ID_deg(y) ≤ B·‖y‖` for every
finite-step filtration `y` with values in `P`. Then there is an L² filtration `h` with
`deg S ≤ ⟨1_S, h⟩` on `P`, every value `h a` in `P` with `deg (h a) = ⟨1_(h a), h⟩`, and
`deg ⊤ = ⟨1_⊤, h⟩ = m(h)`; its norm is at most `max B 0`; and every L² filtration with the first
two properties is `h`. -/
theorem existsUnique_canonicalFiltration {L : Type*} [CompleteLattice L] {val : L → ℝ}
    (hL : IsContinuousRankLattice val) (P : Sublattice L) (hbot : ⊥ ∈ P) (htop : ⊤ ∈ P)
    (deg : L → ℝ) (hsuper : ∀ S ∈ P, ∀ T ∈ P, deg S + deg T ≤ deg (S ⊔ T) + deg (S ⊓ T))
    (hclosed : IsClosedDegree val P deg) (hdeg : deg ⊥ = 0) (B : ℝ)
    (hB : ∀ y : ℝ → L, IsSquareIntegrableFiltration val y → (range y).Finite → (∀ a, y a ∈ P) →
      degreeIntegral deg y ≤ B * filtrationDist val y (constFiltration 0)) :
    ∃ h : ℝ → L, IsSquareIntegrableFiltration val h ∧
      (∀ S ∈ P, deg S ≤ filtrationPairing val (oneStepFiltration S) h) ∧
      (∀ a, h a ∈ P ∧ deg (h a) = filtrationPairing val (oneStepFiltration (h a)) h) ∧
      deg ⊤ = filtrationPairing val (oneStepFiltration ⊤) h ∧
      filtrationDist val h (constFiltration 0) ≤ max B 0 ∧
      ∀ h' : ℝ → L, IsSquareIntegrableFiltration val h' →
        (∀ S ∈ P, deg S ≤ filtrationPairing val (oneStepFiltration S) h') →
        (∀ a, h' a ∈ P ∧ deg (h' a) = filtrationPairing val (oneStepFiltration (h' a)) h') →
        h' = h := by
  sorry

/-- README 10.3(c), the converse: if an L² filtration `h` satisfies `deg S ≤ ⟨1_S, h⟩` on `P` and
`deg ⊤ = ⟨1_⊤, h⟩`, and `deg ⊥ = 0`, then `ID_deg(y) ≤ ‖h‖·‖y‖` for every finite-step filtration
`y` with values in `P`; so `‖h‖` is the least nonnegative admissible bound. -/
theorem degreeIntegral_le_mul_of_canonical {L : Type*} [CompleteLattice L] {val : L → ℝ}
    (hL : IsContinuousRankLattice val) (P : Set L) (deg : L → ℝ) (hdeg : deg ⊥ = 0) {h : ℝ → L}
    (hh : IsSquareIntegrableFiltration val h)
    (h₁ : ∀ S ∈ P, deg S ≤ filtrationPairing val (oneStepFiltration S) h)
    (h₃ : deg ⊤ = filtrationPairing val (oneStepFiltration ⊤) h) {y : ℝ → L}
    (hy : IsSquareIntegrableFiltration val y) (hyf : (range y).Finite) (hyP : ∀ a, y a ∈ P) :
    degreeIntegral deg y ≤
      filtrationDist val h (constFiltration 0) * filtrationDist val y (constFiltration 0) := by
  sorry

end TauCetiRoadmap.ContinuousRankLatticesAndFiltrationsPartII
