module

public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.MeasureTheory.Integral.IntegrableOn
public import Mathlib.MeasureTheory.Measure.Haar.OfBasis
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.RingTheory.Length
public import TauCeti.Topology.MetricSpace.Busemann
public import TauCeti.Topology.MetricSpace.CATZero

/-!
# Lattice systems with a real scaling, and places: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the few definitions
they need. Section numbers refer to the README.

Every headline of the README is statable at the pins and is stated here:

* the Hadamard space of L² points (2.1, 2.2): `IsShiftLattice.exists_metricSpace`,
  `IsShiftLattice.completeSpace_and_isCATZeroSpace`,
  `IsShiftLattice.isLUB_range_inf_shift_of_isGeodesicSegment`;
* lattice and closed systems (3.2, 5.2, 5.4, 7.2): `IsLatticeSystem.isShiftLattice`,
  `IsClosedSystem.rel_scale_eq_mul_scalingRate`,
  `IsClosedSystem.scalingRate_sup_add_scalingRate_inf`,
  `IsClosedSystem.scalingRate_eq_add_scalingRate_inf_ker`, `IsClosedSystem.exists_saturation`,
  `IsClosedSystem.rel_coordPower_map_eq`;
* the real filtrations of a module of finite positive length (6.1, 6.2, 12.5):
  `isClosedSystem_finiteLength`, `isRealisation_unitStep_and_unitBracket`;
* the closed system around a lattice system with chain and tails (10.1):
  `IsLatticeSystem.exists_isClosedSystem`;
* filtrations into the Hadamard space (11.2, 11.4): `IsClosedSystem.exists_isFiltrationLattice`,
  `IsClosedSystem.latticeDist_le_filtrationDist`;
* squared Busemann limits and the pairing (12.1, 12.2, 12.3): `exists_tendsto_sqBusemann`,
  `IsClosedSystem.integral_centred_mul_le_sqBusemann`.

The reduction to a finite-mass system of mass 1 (README 9.1), on which the downstream consumers
rest, is stated as well: `IsClosedSystem.exists_reduction`.

Conventions of the formal statements:

* Real-valued and continuous rank lattices, L² filtrations, joint rank measures, the distance of
  filtrations, the matrix action, submodule systems and measured systems are those of
  ContinuousRankLatticesAndFiltrations (1.1, 3.1, 4.2, 5.1, Conventions, 9.1, 10.1). Their
  definitions are restated here with the same bodies, since this file cannot import another
  roadmap; `IsStrictCompleteSystem` adds that roadmap's completeness and strictness conditions of
  10.1 without finite mass. As there, a continuous rank lattice carries its complete-lattice
  structure.
* A shift lattice is a predicate on a lattice with `val`, a real `rank`, a family of maps `shift`
  and a base point (`IsShiftLattice`); each `shift s` is an order automorphism because
  `shift 0` is the identity, `shift (s + t) = shift s ∘ shift t`, and `shift s` reflects and
  preserves the order. Its L² points are a subtype (`IsSquareIntegrablePoint`), with the distance
  `shiftDist` of README 1.4; a metric on them is a binder tied to `shiftDist` by a hypothesis, and
  its existence is `IsShiftLattice.exists_metricSpace`.
* Submodule systems are indexed by all types `ι : Type` with axioms for finite ones. The unit
  lattice is a submodule `o` of `W`, and its power `o^ι` is `coordPower o ι`; one-coordinate
  subspaces are submodules of `Unit → W`. Lattices, closed subspaces, shifts and the scaling flow
  are families of sets and of total maps on submodules (`IsLatticeSystem`, `IsClosedSystem`),
  with their axioms required on lattices and closed subspaces.
* The space `X` of README 3.4 is cut out by the predicate `IsSquareIntegrableLattice`, with the
  distance `latticeDist`; its relative ranks are the relative sizes of the system (README 3.2).
* Least closed upper bounds, saturations and squared Busemann limits are given by predicates
  (`IsFiltrationLattice`, `IsPureSubspace` with leastness, `Tendsto`), never by choice.
* The finite-mass system of README 9.1 is existentially quantified together with its module and
  the maps `e ι`; mass 1 is `rel(W', 0) = 1` in one coordinate.
* The closed system of README 10.1 is existentially quantified together with its module, its
  data and the comparison maps `e ι`; chain and tails are hypotheses written out.
* The finite-length system of README 6.1 is written out: a submodule of `ι → ℝ → E` is read
  levelwise through `levelEval`, and `[V]` is `levelBracket V`.

Other targets are not restated here; README.md states them. They include the computation of the
pairing by local heights (README 13.5), which serves later roadmaps and is not a headline.
-/

@[expose] public section

noncomputable section

open MeasureTheory Filter Topology Set TauCeti
open scoped ENNReal NNReal

universe u v

namespace TauCetiRoadmap.LatticeSystemsWithRealScalingAndPlaces

/-! ## Definitions of ContinuousRankLatticesAndFiltrations -/

/-- ContinuousRankLatticesAndFiltrations 1.1: a real-valued lattice is a lattice with a function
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

/-- ContinuousRankLatticesAndFiltrations 1.1: a continuous rank lattice is a bounded real-valued
lattice with `val ⊥ = 0`. -/
structure IsContinuousRankLattice {L : Type*} [Lattice L] [BoundedOrder L] (val : L → ℝ) : Prop
    extends IsRealValuedLattice val where
  val_bot : val ⊥ = 0

/-- ContinuousRankLatticesAndFiltrations, Conventions: the relative rank
`rel(a, b) = val(a) − val(a ⊓ b)`. -/
def relRank {L : Type*} [Lattice L] (val : L → ℝ) (a b : L) : ℝ :=
  val a - val (a ⊓ b)

/-- ContinuousRankLatticesAndFiltrations 3.1: an L² filtration of a continuous rank lattice `L`,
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

/-- ContinuousRankLatticesAndFiltrations, Conventions: a `κ × ι` matrix `t` over `R` acts on
`W^ι` by `(t · x)_k = Σ_i t_(k i) • x_i`. -/
def matrixAct {R W : Type*} [CommRing R] [AddCommGroup W] [Module R W] {ι κ : Type*}
    [Fintype ι] (t : Matrix κ ι R) : (ι → W) →ₗ[R] (κ → W) :=
  LinearMap.pi fun k => ∑ i, t k i • LinearMap.proj i

/-- ContinuousRankLatticesAndFiltrations 9.1: a family `D ι` of submodules of `W^ι`, one for each
finite type `ι`, is a submodule system if it contains `0` and is closed under intersections, sums,
and images and preimages under matrices over `R`. -/
structure IsSubmoduleSystem {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (D : (ι : Type) → Set (Submodule R (ι → W))) : Prop where
  zero_mem : ∀ (ι : Type) [Finite ι], ⊥ ∈ D ι
  inf_closed : ∀ {ι : Type} [Finite ι] {A B}, A ∈ D ι → B ∈ D ι → A ⊓ B ∈ D ι
  sup_closed : ∀ {ι : Type} [Finite ι] {A B}, A ∈ D ι → B ∈ D ι → A ⊔ B ∈ D ι
  image_mem : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {A},
    A ∈ D ι → A.map (matrixAct t) ∈ D κ
  preimage_mem : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {B},
    B ∈ D κ → B.comap (matrixAct t) ∈ D ι

/-- ContinuousRankLatticesAndFiltrations 10.1: a relative size `rel` on a submodule system `D`, with
values in `[0, ∞]`, makes it a measured system if `rel(A, B) = 0` for `A ⊆ B`,
`rel(A, A ∩ B) = rel(A, B)`, `rel(A, C) = rel(A, B) + rel(B, C)` for `C ⊆ B ⊆ A`, and
`rel(tA + E, E) = rel(A, t⁻¹E)` for every matrix `t`. -/
structure IsMeasuredSystem {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (D : (ι : Type) → Set (Submodule R (ι → W)))
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞) : Prop
    extends IsSubmoduleSystem D where
  rel_of_le : ∀ {ι : Type} [Finite ι] {A B}, A ∈ D ι → B ∈ D ι → A ≤ B → rel ι A B = 0
  rel_inf_right : ∀ {ι : Type} [Finite ι] {A B}, A ∈ D ι → B ∈ D ι → rel ι A (A ⊓ B) = rel ι A B
  rel_chain : ∀ {ι : Type} [Finite ι] {A B C}, A ∈ D ι → B ∈ D ι → C ∈ D ι → C ≤ B → B ≤ A →
    rel ι A C = rel ι A B + rel ι B C
  rel_image_sup : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {A E}, A ∈ D ι →
    E ∈ D κ → rel κ (A.map (matrixAct t) ⊔ E) E = rel ι A (E.comap (matrixAct t))

/-- ContinuousRankLatticesAndFiltrations 10.1: a measured system is complete (increasing sequences
of bounded relative size have a distinguished upper limit, and dually) and strict
(`rel(A, B) = 0` forces `A ⊆ B`); its mass may be infinite. -/
structure IsStrictCompleteSystem {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W]
    [Module R W] (D : (ι : Type) → Set (Submodule R (ι → W)))
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞) : Prop
    extends IsMeasuredSystem D rel where
  complete_up : ∀ (ι : Type) [Finite ι] (A : ℕ → Submodule R (ι → W)), (∀ n, A n ∈ D ι) →
    Monotone A → (⨆ n, rel ι (A n) (A 0)) < ∞ →
      ∃ B ∈ D ι, (∀ n, rel ι (A n) B = 0) ∧ Tendsto (fun n => rel ι B (A n)) atTop (𝓝 0)
  complete_down : ∀ (ι : Type) [Finite ι] (A : ℕ → Submodule R (ι → W)), (∀ n, A n ∈ D ι) →
    Antitone A → (⨆ n, rel ι (A 0) (A n)) < ∞ →
      ∃ B ∈ D ι, (∀ n, rel ι B (A n) = 0) ∧ Tendsto (fun n => rel ι (A n) B) atTop (𝓝 0)
  strict : ∀ {ι : Type} [Finite ι] {A B}, A ∈ D ι → B ∈ D ι → rel ι A B = 0 → A ≤ B

/-! ## Layer 1: Shift lattices and their L² points -/

/-- README 1.1: a shift lattice is a real-valued lattice with a real `rank`, a flow of order
automorphisms `shift s` (`shift 0` is the identity, `shift (s + t) = shift s ∘ shift t`, and each
`shift s` preserves and reflects the order) raising `val` by `s · rank`, and a base point of
`val` zero with `base ≤ shift s base` for `s ≥ 0`. -/
structure IsShiftLattice {L : Type*} [Lattice L] (val : L → ℝ) (rank : ℝ) (shift : ℝ → L → L)
    (base : L) : Prop extends IsRealValuedLattice val where
  shift_zero : ∀ a, shift 0 a = a
  shift_add_apply : ∀ s t a, shift (s + t) a = shift s (shift t a)
  shift_le_shift_iff : ∀ s a b, shift s a ≤ shift s b ↔ a ≤ b
  val_shift_apply : ∀ s a, val (shift s a) = val a + s * rank
  val_base_eq_zero : val base = 0
  base_le_shift_base : ∀ s, 0 ≤ s → base ≤ shift s base

/-- README 1.2: `F` is an L² point if `F ≤ shift s F` for `s ≥ 0` and both
`r ↦ rel(F, shift_r base)` and `r ↦ rel(base, shift_r F)` are integrable on `(0, ∞)`. -/
structure IsSquareIntegrablePoint {L : Type*} [Lattice L] (val : L → ℝ) (shift : ℝ → L → L)
    (base F : L) : Prop where
  le_shift : ∀ s, 0 ≤ s → F ≤ shift s F
  integrableOn_relRank_shift_base : IntegrableOn (fun r => relRank val F (shift r base)) (Ioi 0)
  integrableOn_relRank_base_shift : IntegrableOn (fun r => relRank val base (shift r F)) (Ioi 0)

/-- README 1.4: the distance `d(F, G) = (2 ∫_0^∞ (rel(F, shift_r G) + rel(G, shift_r F)) dr)^(1/2)`
of two L² points. -/
def shiftDist {L : Type*} [Lattice L] (val : L → ℝ) (shift : ℝ → L → L) (F G : L) : ℝ :=
  Real.sqrt (2 * ∫ r in Ioi 0, (relRank val F (shift r G) + relRank val G (shift r F)))

/-- README 1.4(b): the distance of README 1.4 is a metric on the L² points of a shift lattice. -/
theorem IsShiftLattice.exists_metricSpace {L : Type*} [Lattice L] {val : L → ℝ} {rank : ℝ}
    {shift : ℝ → L → L} {base : L} (h : IsShiftLattice val rank shift base) :
    ∃ m : MetricSpace {F // IsSquareIntegrablePoint val shift base F},
      ∀ F G, m.dist F G = shiftDist val shift F.1 G.1 := by
  sorry

/-! ## Layer 2: The Hadamard space of L² points -/

/-- README 2.2(a): the L² points of a shift lattice, with the distance of README 1.4, form a
complete CAT(0) metric space: a Hadamard space. -/
theorem IsShiftLattice.completeSpace_and_isCATZeroSpace {L : Type*} [Lattice L] {val : L → ℝ}
    {rank : ℝ} {shift : ℝ → L → L} {base : L}
    [MetricSpace {F // IsSquareIntegrablePoint val shift base F}]
    (h : IsShiftLattice val rank shift base)
    (hd : ∀ F G : {F // IsSquareIntegrablePoint val shift base F},
      dist F G = shiftDist val shift F.1 G.1) :
    CompleteSpace {F // IsSquareIntegrablePoint val shift base F} ∧
      IsCATZeroSpace {F // IsSquareIntegrablePoint val shift base F} := by
  sorry

/-- README 2.1(a) and 2.2(b): for L² points `F, G` of a shift lattice and `τ ∈ [0, 1]`, the point
at time `τ` of every geodesic segment from `F` to `G` is the least upper bound in `L` of the
shifted meets `shift_(τ s) F ⊓ shift_(−(1 − τ) s) G`, `s ∈ ℝ`. -/
theorem IsShiftLattice.isLUB_range_inf_shift_of_isGeodesicSegment {L : Type*} [Lattice L]
    {val : L → ℝ} {rank : ℝ} {shift : ℝ → L → L} {base : L}
    [MetricSpace {F // IsSquareIntegrablePoint val shift base F}]
    (h : IsShiftLattice val rank shift base)
    (hd : ∀ F G : {F // IsSquareIntegrablePoint val shift base F},
      dist F G = shiftDist val shift F.1 G.1)
    {F G : {F // IsSquareIntegrablePoint val shift base F}}
    {γ : ℝ → {F // IsSquareIntegrablePoint val shift base F}} (hγ : IsGeodesicSegment γ F G)
    {τ : ℝ} (hτ : τ ∈ Icc (0 : ℝ) 1) :
    IsLUB (range fun s : ℝ => shift (τ * s) F.1 ⊓ shift (-((1 - τ) * s)) G.1) (γ τ).1 := by
  sorry

/-! ## Layer 3: Lattice systems -/

/-- README Conventions and ContinuousRankLatticesAndFiltrations 9.2: the power
`o^ι = {x ∈ W^ι : x_i ∈ o for every i}` of a submodule `o` of `W`. -/
def coordPower {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (o : Submodule R W) (ι : Type) : Submodule R (ι → W) :=
  Submodule.pi Set.univ fun _ => o

/-- README Conventions and ContinuousRankLatticesAndFiltrations 9.2: the direct sum
`A ⊕ B ⊆ W^(ι ⊕ κ)` of `A ⊆ W^ι` and `B ⊆ W^κ`. -/
def coordSum {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W] {ι κ : Type}
    (A : Submodule R (ι → W)) (B : Submodule R (κ → W)) : Submodule R (ι ⊕ κ → W) :=
  A.comap (LinearMap.funLeft R W Sum.inl) ⊓ B.comap (LinearMap.funLeft R W Sum.inr)

/-- README 3.1: a lattice system over `R` is a complete strict measured submodule system with
the unit lattice `o` (axiom (L1): `o^1` is a lattice, hence distinguished), sublattices `L ι` of
lattices containing `o^ι` at finite relative size from it (L2), closed under the operations of
(L3) and under limits (L4), and a flow `shift` of order automorphisms of each `L ι` preserving
`rel` (L5), with `o^ι ⊆ shift_s(o^ι)` of relative size `s · card ι` for `s ≥ 0` (L6), commuting
with the operations (L7). -/
structure IsLatticeSystem {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (D : (ι : Type) → Set (Submodule R (ι → W)))
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (o : Submodule R W) (L : (ι : Type) → Set (Submodule R (ι → W)))
    (shift : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)) : Prop
    extends IsStrictCompleteSystem D rel where
  lattices_subset : ∀ (ι : Type) [Finite ι], L ι ⊆ D ι
  coordPower_mem : ∀ (ι : Type) [Finite ι], coordPower o ι ∈ L ι
  inf_mem_lattices : ∀ {ι : Type} [Finite ι] {A B}, A ∈ L ι → B ∈ L ι → A ⊓ B ∈ L ι
  sup_mem_lattices : ∀ {ι : Type} [Finite ι] {A B}, A ∈ L ι → B ∈ L ι → A ⊔ B ∈ L ι
  rel_coordPower_lt_top : ∀ {ι : Type} [Finite ι] {A}, A ∈ L ι → rel ι A (coordPower o ι) < ∞
  rel_coordPower_lt_top' : ∀ {ι : Type} [Finite ι] {A}, A ∈ L ι → rel ι (coordPower o ι) A < ∞
  inf_comap_mem_lattices : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {A B}, A ∈ L ι →
    B ∈ L κ → A ⊓ B.comap (matrixAct t) ∈ L ι
  map_sup_mem_lattices : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {A B}, A ∈ L ι →
    B ∈ L κ → A.map (matrixAct t) ⊔ B ∈ L κ
  coordSum_mem : ∀ {ι κ : Type} [Finite ι] [Finite κ] {A B}, A ∈ L ι → B ∈ L κ →
    coordSum A B ∈ L (ι ⊕ κ)
  map_mem_of_mul_eq_one : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] [DecidableEq κ]
    (t : Matrix κ ι R) (s : Matrix ι κ R), t * s = 1 → ∀ {A}, A ∈ L ι →
      A.map (matrixAct t) ∈ L κ
  comap_mem_of_mul_eq_one : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] [DecidableEq κ]
    (t : Matrix κ ι R) (s : Matrix ι κ R), t * s = 1 → ∀ {A}, A ∈ L ι →
      A.comap (matrixAct s) ∈ L κ
  mem_of_tendsto : ∀ {ι : Type} [Finite ι] {B} (A : ℕ → Submodule R (ι → W)), B ∈ D ι →
    (∀ n, A n ∈ L ι) → Tendsto (fun n => rel ι (A n) B + rel ι B (A n)) atTop (𝓝 0) → B ∈ L ι
  shift_mem : ∀ {ι : Type} [Finite ι] (s : ℝ) {A}, A ∈ L ι → shift ι s A ∈ L ι
  shift_zero : ∀ {ι : Type} [Finite ι] {A}, A ∈ L ι → shift ι 0 A = A
  shift_add_apply : ∀ {ι : Type} [Finite ι] (s t : ℝ) {A}, A ∈ L ι →
    shift ι (s + t) A = shift ι s (shift ι t A)
  shift_le_shift_iff : ∀ {ι : Type} [Finite ι] (s : ℝ) {A B}, A ∈ L ι → B ∈ L ι →
    (shift ι s A ≤ shift ι s B ↔ A ≤ B)
  rel_shift : ∀ {ι : Type} [Finite ι] (s : ℝ) {A B}, A ∈ L ι → B ∈ L ι →
    rel ι (shift ι s A) (shift ι s B) = rel ι A B
  coordPower_le_shift : ∀ (ι : Type) [Finite ι] {s : ℝ}, 0 ≤ s →
    coordPower o ι ≤ shift ι s (coordPower o ι)
  rel_shift_coordPower : ∀ (ι : Type) [Finite ι] {s : ℝ}, 0 ≤ s →
    rel ι (shift ι s (coordPower o ι)) (coordPower o ι) = ENNReal.ofReal (s * Nat.card ι)
  shift_map_sup_eq : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) (u : ℝ) {A B},
    A ∈ L ι → B ∈ L κ →
      shift κ u (A.map (matrixAct t) ⊔ B) = (shift ι u A).map (matrixAct t) ⊔ shift κ u B
  shift_inf_comap_eq : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) (u : ℝ) {A B},
    A ∈ L ι → B ∈ L κ →
      shift ι u (A ⊓ B.comap (matrixAct t)) = shift ι u A ⊓ (shift κ u B).comap (matrixAct t)
  shift_map_of_mul_eq_one : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] [DecidableEq κ]
    (t : Matrix κ ι R) (s : Matrix ι κ R), t * s = 1 → ∀ (u : ℝ) {A}, A ∈ L ι →
      shift κ u (A.map (matrixAct t)) = (shift ι u A).map (matrixAct t)
  shift_comap_of_mul_eq_one : ∀ {ι κ : Type} [Fintype ι] [Fintype κ] [DecidableEq κ]
    (t : Matrix κ ι R) (s : Matrix ι κ R), t * s = 1 → ∀ (u : ℝ) {A}, A ∈ L ι →
      shift κ u (A.comap (matrixAct s)) = (shift ι u A).comap (matrixAct s)
  shift_coordSum : ∀ {ι κ : Type} [Finite ι] [Finite κ] (u : ℝ) {A B}, A ∈ L ι → B ∈ L κ →
    shift (ι ⊕ κ) u (coordSum A B) = coordSum (shift ι u A) (shift κ u B)

/-- README 3.1: the log index `ind(A) = rel(A, o^ι) − rel(o^ι, A)`. -/
def latticeLogIndex {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (o : Submodule R W) (ι : Type) (A : Submodule R (ι → W)) : ℝ :=
  (rel ι A (coordPower o ι)).toReal - (rel ι (coordPower o ι) A).toReal

/-- README 3.2(c): the lattices `L ι` of a lattice system, as a sublattice of the submodules of
`W^ι`. -/
def latticesSublattice {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    {D : (ι : Type) → Set (Submodule R (ι → W))}
    {rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞}
    {o : Submodule R W} {L : (ι : Type) → Set (Submodule R (ι → W))}
    {shift : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)}
    (h : IsLatticeSystem D rel o L shift) (ι : Type) [Finite ι] :
    Sublattice (Submodule R (ι → W)) where
  carrier := L ι
  supClosed' _ ha _ hb := h.sup_mem_lattices ha hb
  infClosed' _ ha _ hb := h.inf_mem_lattices ha hb

/-- README 3.2(c): in a lattice system, the lattices `L ι`, with `val` the log index, rank
`card ι`, the shifts and the base `o^ι`, form a shift lattice, and its relative rank is the
relative size of the system. -/
theorem IsLatticeSystem.isShiftLattice {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W]
    [Module R W] {D : (ι : Type) → Set (Submodule R (ι → W))}
    {rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞}
    {o : Submodule R W} {L : (ι : Type) → Set (Submodule R (ι → W))}
    {shift : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)}
    (h : IsLatticeSystem D rel o L shift) (ι : Type) [Finite ι] :
    IsShiftLattice (fun A : latticesSublattice h ι => latticeLogIndex rel o ι A) (Nat.card ι)
        (fun s A => ⟨shift ι s A, h.shift_mem s A.2⟩)
        ⟨coordPower o ι, h.coordPower_mem ι⟩ ∧
      ∀ A ∈ L ι, ∀ B ∈ L ι,
        rel ι A B =
          ENNReal.ofReal (latticeLogIndex rel o ι A - latticeLogIndex rel o ι (A ⊓ B)) := by
  sorry

/-- README 3.4: `F` is a point of `X`: a one-coordinate lattice with `F ⊆ shift_s(F)` for
`s ≥ 0` such that `r ↦ rel(F, shift_r o)` and `r ↦ rel(o, shift_r F)` are integrable on
`(0, ∞)`. -/
structure IsSquareIntegrableLattice {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W]
    [Module R W] (L : (ι : Type) → Set (Submodule R (ι → W)))
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (o : Submodule R W) (shift : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W))
    (F : Submodule R (Unit → W)) : Prop where
  mem_lattices : F ∈ L Unit
  le_shift : ∀ s : ℝ, 0 ≤ s → F ≤ shift Unit s F
  integrableOn_rel_shift_unit :
    IntegrableOn (fun r => (rel Unit F (shift Unit r (coordPower o Unit))).toReal) (Ioi 0)
  integrableOn_rel_unit_shift :
    IntegrableOn (fun r => (rel Unit (coordPower o Unit) (shift Unit r F)).toReal) (Ioi 0)

/-- README 3.4 and 1.4: the distance of `X`,
`d(F, G) = (2 ∫_0^∞ (rel(F, shift_r G) + rel(G, shift_r F)) dr)^(1/2)`. -/
def latticeDist {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (shift : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W))
    (F G : Submodule R (Unit → W)) : ℝ :=
  Real.sqrt (2 * ∫ r in Ioi 0,
    ((rel Unit F (shift Unit r G)).toReal + (rel Unit G (shift Unit r F)).toReal))

/-! ## Layer 4: Closed systems -/

/-- README 4.1: a closed system over `R` is a lattice system with sublattices `C ι` of closed
subspaces containing the lattices and `0`, closed under images, under `S ∩ t⁻¹B` for closed `B` and
under direct sums (C1), and a scaling flow `scale` preserving closed subspaces, equal to
`shift (−t)` on lattices and shrinking closed subspaces for `t ≥ 0` (C2), with the identities of
(C3), lattice truncations (C4), relative sizes computed by truncations (C5), gluing of compatible
truncations (C6) and the convergence of lattices to `o^ι` under the flow (C7). -/
structure IsClosedSystem {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (D : (ι : Type) → Set (Submodule R (ι → W)))
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (o : Submodule R W) (L : (ι : Type) → Set (Submodule R (ι → W)))
    (shift : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W))
    (C : (ι : Type) → Set (Submodule R (ι → W)))
    (scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)) : Prop
    extends IsLatticeSystem D rel o L shift where
  closed_subset : ∀ (ι : Type) [Finite ι], C ι ⊆ D ι
  lattices_subset_closed : ∀ (ι : Type) [Finite ι], L ι ⊆ C ι
  bot_mem_closed : ∀ (ι : Type) [Finite ι], ⊥ ∈ C ι
  closed_inf_mem : ∀ {ι : Type} [Finite ι] {S S'}, S ∈ C ι → S' ∈ C ι → S ⊓ S' ∈ C ι
  closed_sup_mem : ∀ {ι : Type} [Finite ι] {S S'}, S ∈ C ι → S' ∈ C ι → S ⊔ S' ∈ C ι
  closed_map_mem : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {S}, S ∈ C ι →
    S.map (matrixAct t) ∈ C κ
  closed_inf_comap_mem : ∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R) {S B},
    S ∈ C ι → B ∈ C κ → S ⊓ B.comap (matrixAct t) ∈ C ι
  closed_coordSum_mem : ∀ {ι κ : Type} [Finite ι] [Finite κ] {S B}, S ∈ C ι → B ∈ C κ →
    coordSum S B ∈ C (ι ⊕ κ)
  scale_mem : ∀ {ι : Type} [Finite ι] (t : ℝ) {S}, S ∈ C ι → scale ι t S ∈ C ι
  scale_eq_shift : ∀ {ι : Type} [Finite ι] (t : ℝ) {A}, A ∈ L ι → scale ι t A = shift ι (-t) A
  scale_le_self : ∀ {ι : Type} [Finite ι] {t : ℝ} {S}, 0 ≤ t → S ∈ C ι → scale ι t S ≤ S
  scale_sup_scale_coordPower : ∀ {ι : Type} [Finite ι] (t φ : ℝ) {S}, S ∈ C ι →
    scale ι t S ⊔ scale ι φ (coordPower o ι) = scale ι t (S ⊔ scale ι (φ - t) (coordPower o ι))
  trunc_mem : ∀ {ι : Type} [Finite ι] (φ : ℝ) {S}, S ∈ C ι →
    S ⊔ scale ι φ (coordPower o ι) ∈ L ι
  rel_eq_iSup : ∀ {ι : Type} [Finite ι] {S S'}, S ∈ C ι → S' ∈ C ι →
    rel ι S S' = ⨆ n : ℕ, rel ι (S ⊔ S' ⊔ scale ι n (coordPower o ι))
      (S' ⊔ scale ι n (coordPower o ι))
  exists_trunc_eq : ∀ {ι : Type} [Finite ι] (A : ℕ → Submodule R (ι → W)), (∀ n, A n ∈ L ι) →
    (∀ n : ℕ, A n = A (n + 1) ⊔ scale ι n (coordPower o ι)) →
      ∃ S ∈ C ι, ∀ n : ℕ, S ⊔ scale ι n (coordPower o ι) = A n
  tendsto_rel_scale : ∀ {ι : Type} [Finite ι] {A}, A ∈ L ι →
    Tendsto (fun φ : ℝ => rel ι A (scale ι (-φ) (coordPower o ι)) +
      rel ι (scale ι φ (coordPower o ι)) A) atTop (𝓝 0)

/-- README 4.2: `S` is pure if it is closed, `S ⊆ o^ι`, and `S ∩ scale_t(o^ι) = scale_t(S)` for
every `t ≥ 0`. -/
def IsPureSubspace {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (C : (ι : Type) → Set (Submodule R (ι → W))) (o : Submodule R W)
    (scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)) (ι : Type)
    (S : Submodule R (ι → W)) : Prop :=
  S ∈ C ι ∧ S ≤ coordPower o ι ∧ ∀ t : ℝ, 0 ≤ t → S ⊓ scale ι t (coordPower o ι) = scale ι t S

/-- README 4.2: the local rank `lr(S) = rel(S, scale_1(o^ι))` of a closed `S ⊆ o^ι`. -/
def closedLocalRank {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (o : Submodule R W) (scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W))
    (ι : Type) (S : Submodule R (ι → W)) : ℝ :=
  (rel ι S (scale ι 1 (coordPower o ι))).toReal

/-- README 4.2: the rate `rate(S) = rel(S, scale_1 S)` of a closed subspace `S`. -/
def scalingRate {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W))
    (ι : Type) (S : Submodule R (ι → W)) : ℝ :=
  (rel ι S (scale ι 1 S)).toReal

/-- README 4.2: the `v`-scalar condition: `v` is additive on nonzero integers, and
`q · S = scale_(v(q))(S)` for every closed `S` and every integer `q ≠ 0`, acting through
`ℤ → R`. -/
def IsScalarCondition {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (C : (ι : Type) → Set (Submodule R (ι → W)))
    (scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)) (v : ℤ → ℝ) : Prop :=
  (∀ q q' : ℤ, q ≠ 0 → q' ≠ 0 → v (q * q') = v q + v q') ∧
    ∀ (ι : Type) [Finite ι] (q : ℤ), q ≠ 0 → ∀ S ∈ C ι,
      S.map ((q : R) • (LinearMap.id : (ι → W) →ₗ[R] (ι → W))) = scale ι (v q) S

/-! ## Layer 5: Monotone families, rate, purity and saturation -/

/-- README 5.2(b): in a closed system, every closed `S` in `ι` coordinates has
`rel(S, scale_t S) = t · rate(S)` for `t ≥ 0`, a finite value, and `rate(S) ≤ card ι`. -/
theorem IsClosedSystem.rel_scale_eq_mul_scalingRate {R : Type u} {W : Type v} [CommRing R]
    [AddCommGroup W] [Module R W] {D : (ι : Type) → Set (Submodule R (ι → W))}
    {rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞}
    {o : Submodule R W} {L : (ι : Type) → Set (Submodule R (ι → W))}
    {shift : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)}
    {C : (ι : Type) → Set (Submodule R (ι → W))}
    {scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)}
    (h : IsClosedSystem D rel o L shift C scale) {ι : Type} [Finite ι]
    {S : Submodule R (ι → W)} (hS : S ∈ C ι) :
    scalingRate rel scale ι S ≤ Nat.card ι ∧
      ∀ t : ℝ, 0 ≤ t → rel ι S (scale ι t S) = ENNReal.ofReal (t * scalingRate rel scale ι S) := by
  sorry

/-- README 5.2(c): in a closed system the rate is modular on closed subspaces:
`rate(S + S′) + rate(S ∩ S′) = rate(S) + rate(S′)`. -/
theorem IsClosedSystem.scalingRate_sup_add_scalingRate_inf {R : Type u} {W : Type v} [CommRing R]
    [AddCommGroup W] [Module R W] {D : (ι : Type) → Set (Submodule R (ι → W))}
    {rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞}
    {o : Submodule R W} {L : (ι : Type) → Set (Submodule R (ι → W))}
    {shift : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)}
    {C : (ι : Type) → Set (Submodule R (ι → W))}
    {scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)}
    (h : IsClosedSystem D rel o L shift C scale) {ι : Type} [Finite ι]
    {S S' : Submodule R (ι → W)} (hS : S ∈ C ι) (hS' : S' ∈ C ι) :
    scalingRate rel scale ι (S ⊔ S') + scalingRate rel scale ι (S ⊓ S') =
      scalingRate rel scale ι S + scalingRate rel scale ι S' := by
  sorry

/-- README 5.2(c): rank–nullity for the rate: for a closed `S` in `ι` coordinates and every
`κ × ι` matrix `g` over `R`, `rate(S) = rate(gS) + rate(S ∩ ker g)`. -/
theorem IsClosedSystem.scalingRate_eq_add_scalingRate_inf_ker {R : Type u} {W : Type v}
    [CommRing R] [AddCommGroup W] [Module R W] {D : (ι : Type) → Set (Submodule R (ι → W))}
    {rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞}
    {o : Submodule R W} {L : (ι : Type) → Set (Submodule R (ι → W))}
    {shift : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)}
    {C : (ι : Type) → Set (Submodule R (ι → W))}
    {scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)}
    (h : IsClosedSystem D rel o L shift C scale) {ι κ : Type} [Fintype ι] [Finite κ]
    (g : Matrix κ ι R) {S : Submodule R (ι → W)} (hS : S ∈ C ι) :
    scalingRate rel scale ι S = scalingRate rel scale κ (S.map (matrixAct g)) +
      scalingRate rel scale ι (S ⊓ LinearMap.ker (matrixAct (W := W) g)) := by
  sorry

/-- README 5.4(a): in a closed system, every closed `S ⊆ o^ι` has a saturation: a pure subspace
containing `S`, contained in every pure subspace containing `S`, whose local rank is the rate of
`S`. -/
theorem IsClosedSystem.exists_saturation {R : Type u} {W : Type v} [CommRing R]
    [AddCommGroup W] [Module R W] {D : (ι : Type) → Set (Submodule R (ι → W))}
    {rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞}
    {o : Submodule R W} {L : (ι : Type) → Set (Submodule R (ι → W))}
    {shift : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)}
    {C : (ι : Type) → Set (Submodule R (ι → W))}
    {scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)}
    (h : IsClosedSystem D rel o L shift C scale) {ι : Type} [Finite ι]
    {S : Submodule R (ι → W)} (hS : S ∈ C ι) (hSo : S ≤ coordPower o ι) :
    ∃ P, IsPureSubspace C o scale ι P ∧ S ≤ P ∧
      (∀ Q, IsPureSubspace C o scale ι Q → S ≤ Q → P ≤ Q) ∧
      closedLocalRank rel o scale ι P = scalingRate rel scale ι S := by
  sorry

/-! ## Layer 6: Real filtrations of a module of finite length -/

/-- README 6.1: the value `f ↦ (f_i(ω))_i` at level `ω` of a family of functions `ℝ → E`. -/
def levelEval (R : Type u) (E : Type v) [CommRing R] [AddCommGroup E] [Module R E] (ι : Type)
    (ω : ℝ) : (ι → ℝ → E) →ₗ[R] (ι → E) :=
  LinearMap.pi fun i =>
    (LinearMap.proj ω : (ℝ → E) →ₗ[R] E).comp (LinearMap.proj i : (ι → ℝ → E) →ₗ[R] (ℝ → E))

/-- README 6.1: `[V] = {f : f(ω) ∈ V_ω for all ω}` for a family `V` of submodules of `E^ι`. -/
def levelBracket {R : Type u} {E : Type v} [CommRing R] [AddCommGroup E] [Module R E]
    {ι : Type} (V : ℝ → Submodule R (ι → E)) : Submodule R (ι → ℝ → E) :=
  ⨅ ω, (V ω).comap (levelEval R E ι ω)

/-- README 6.1: the distinguished subspaces `[V]`, for `V` decreasing and left-continuous. -/
def finiteLengthDist (R : Type u) (E : Type v) [CommRing R] [AddCommGroup E] [Module R E]
    (ι : Type) : Set (Submodule R (ι → ℝ → E)) :=
  {A | ∃ V : ℝ → Submodule R (ι → E), Antitone V ∧ (∀ ω, V ω = ⨅ ω' ∈ Iio ω, V ω') ∧
    A = levelBracket V}

/-- README 6.1: `rel(A, B) = (1 / len E) ∫ len(A_ω / (A_ω ∩ B_ω)) dω`, with `A_ω` the levels. -/
def finiteLengthRel (R : Type u) (E : Type v) [CommRing R] [AddCommGroup E] [Module R E]
    (ι : Type) (A B : Submodule R (ι → ℝ → E)) : ℝ≥0∞ :=
  (∫⁻ ω, (((Module.length R (A.map (levelEval R E ι ω)) -
    Module.length R ↥(A.map (levelEval R E ι ω) ⊓ B.map (levelEval R E ι ω)) : ℕ∞)) : ℝ≥0∞)) /
    (Module.length R E : ℝ≥0∞)

/-- README 6.1: the unit lattice, the functions `ℝ → E` vanishing on `(0, ∞)`. -/
def finiteLengthUnit (R : Type u) (E : Type v) [CommRing R] [AddCommGroup E] [Module R E] :
    Submodule R (ℝ → E) :=
  ⨅ ω ∈ Ioi (0 : ℝ), LinearMap.ker (LinearMap.proj ω : (ℝ → E) →ₗ[R] E)

/-- README 6.1: the lattices, the `[V]` equal to `E^ι` for small `ω` and to `0` for large `ω`. -/
def finiteLengthLattices (R : Type u) (E : Type v) [CommRing R] [AddCommGroup E] [Module R E]
    (ι : Type) : Set (Submodule R (ι → ℝ → E)) :=
  {A | A ∈ finiteLengthDist R E ι ∧ ∃ a b : ℝ, ∀ ω,
    (ω ≤ a → A.map (levelEval R E ι ω) = ⊤) ∧ (b < ω → A.map (levelEval R E ι ω) = ⊥)}

/-- README 6.1: the closed subspaces, the `[V]` equal to `0` for large `ω`. -/
def finiteLengthClosed (R : Type u) (E : Type v) [CommRing R] [AddCommGroup E] [Module R E]
    (ι : Type) : Set (Submodule R (ι → ℝ → E)) :=
  {A | A ∈ finiteLengthDist R E ι ∧ ∃ b : ℝ, ∀ ω, b < ω → A.map (levelEval R E ι ω) = ⊥}

/-- README 6.1: the shift `shift_s[V] = [V_(· − s)]`, the preimage under `f ↦ f(· + s)`. -/
def finiteLengthShift (R : Type u) (E : Type v) [CommRing R] [AddCommGroup E] [Module R E]
    (ι : Type) (s : ℝ) (A : Submodule R (ι → ℝ → E)) : Submodule R (ι → ℝ → E) :=
  A.comap (LinearMap.pi fun i => (LinearMap.funLeft R E fun ω => ω + s).comp (LinearMap.proj i))

/-- README 6.1(a): for a module `E` of finite positive length over a commutative ring `R`, the
real filtrations of `E` form a closed system over `R`, with `scale_t = shift_(−t)`. -/
theorem isClosedSystem_finiteLength {R : Type u} {E : Type v} [CommRing R] [AddCommGroup E]
    [Module R E] (hE : IsFiniteLength R E) [Nontrivial E] :
    IsClosedSystem (finiteLengthDist R E) (finiteLengthRel R E) (finiteLengthUnit R E)
      (finiteLengthLattices R E) (finiteLengthShift R E) (finiteLengthClosed R E)
      (fun ι t A => finiteLengthShift R E ι (-t) A) := by
  sorry

/-! ## Layer 7: Scalar conditions and determinants -/

/-- README 7.2: under the `v`-scalar condition, an integer matrix `p` with `det p ≠ 0` satisfies
`rel(o^ι, p·o^ι) = v(det p)` and `rel(o^ι, pY) = v(det p) + rel(o^ι, Y)` for closed `Y ⊆ o^ι`. -/
theorem IsClosedSystem.rel_coordPower_map_eq {R : Type u} {W : Type v} [CommRing R]
    [AddCommGroup W] [Module R W] {D : (ι : Type) → Set (Submodule R (ι → W))}
    {rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞}
    {o : Submodule R W} {L : (ι : Type) → Set (Submodule R (ι → W))}
    {shift : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)}
    {C : (ι : Type) → Set (Submodule R (ι → W))}
    {scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)}
    (h : IsClosedSystem D rel o L shift C scale) {v : ℤ → ℝ} (hv : IsScalarCondition C scale v)
    {ι : Type} [Fintype ι] [DecidableEq ι] (p : Matrix ι ι ℤ) (hp : p.det ≠ 0) :
    rel ι (coordPower o ι) ((coordPower o ι).map (matrixAct (p.map (Int.castRingHom R)))) =
        ENNReal.ofReal (v p.det) ∧
      ∀ Y ∈ C ι, Y ≤ coordPower o ι →
        rel ι (coordPower o ι) (Y.map (matrixAct (p.map (Int.castRingHom R)))) =
          ENNReal.ofReal (v p.det) + rel ι (coordPower o ι) Y := by
  sorry

/-! ## Layer 9: Reduction to a finite-mass system of mass 1 -/

/-- README 9.1: every closed system over `R` has a reduction to mass 1: a finite-mass system `M`
over `R` of mass 1 (a strict complete measured system with `rel(W', 0) = 1` in one coordinate), on
an `R`-module `W'`, and order embeddings `e ι` of its distinguished subspaces onto the closed `S`
with `scale_1(o^ι) ⊆ S ⊆ o^ι`, such that `rank(X') = lr(e X')`, `e(⊤) = o^ι`,
`e(0) = scale_1(o^ι)`, `e` preserves `∩`, `+` and `⊕`, and `e(tX') = t·e(X') + scale_1(o^κ)` and
`e(t⁻¹Y') = t⁻¹e(Y') ∩ o^ι` for every `κ × ι` matrix `t` over `R`. -/
theorem IsClosedSystem.exists_reduction {R : Type u} {W : Type v} [CommRing R]
    [AddCommGroup W] [Module R W] {D : (ι : Type) → Set (Submodule R (ι → W))}
    {rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞}
    {o : Submodule R W} {L : (ι : Type) → Set (Submodule R (ι → W))}
    {shift : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)}
    {C : (ι : Type) → Set (Submodule R (ι → W))}
    {scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)}
    (h : IsClosedSystem D rel o L shift C scale) :
    ∃ (W' : Type v) (_ : AddCommGroup W') (_ : Module R W')
      (D' : (ι : Type) → Set (Submodule R (ι → W')))
      (rel' : (ι : Type) → Submodule R (ι → W') → Submodule R (ι → W') → ℝ≥0∞)
      (e : (ι : Type) → Submodule R (ι → W') → Submodule R (ι → W)),
      IsStrictCompleteSystem D' rel' ∧ rel' Unit ⊤ ⊥ = 1 ∧
      (∀ (ι : Type) [Finite ι],
        e ι '' D' ι = {S | S ∈ C ι ∧ scale ι 1 (coordPower o ι) ≤ S ∧ S ≤ coordPower o ι} ∧
        e ι ⊤ = coordPower o ι ∧ e ι ⊥ = scale ι 1 (coordPower o ι) ∧
        ∀ X ∈ D' ι,
          rel' ι X ⊥ = ENNReal.ofReal (closedLocalRank rel o scale ι (e ι X)) ∧
          ∀ Y ∈ D' ι, (e ι X ≤ e ι Y ↔ X ≤ Y) ∧ e ι (X ⊓ Y) = e ι X ⊓ e ι Y ∧
            e ι (X ⊔ Y) = e ι X ⊔ e ι Y) ∧
      (∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R),
        (∀ X ∈ D' ι, e κ (X.map (matrixAct t)) =
          (e ι X).map (matrixAct t) ⊔ scale κ 1 (coordPower o κ)) ∧
        ∀ Y ∈ D' κ, e ι (Y.comap (matrixAct t)) = (e κ Y).comap (matrixAct t) ⊓ coordPower o ι) ∧
      ∀ {ι κ : Type} [Finite ι] [Finite κ], ∀ X ∈ D' ι, ∀ Y ∈ D' κ,
        e (ι ⊕ κ) (coordSum X Y) = coordSum (e ι X) (e κ Y) := by
  sorry

/-! ## Layer 10: The closed system around a lattice system -/

/-- README 10.1: let a lattice system over `R` satisfy chain (`A ⊆ shift_s(A)` for every lattice
`A` and `s ≥ 0`) and tails (`rel(A, shift_φ(o^ι)) + rel(shift_(−φ)(o^ι), A) → 0` as `φ → ∞` for
every lattice `A`). Then there are a closed system over `R`, on an `R`-module `W'`, and maps
`e ι` sending the lattices in `ι` coordinates bijectively onto those of the closed system, with
`e ι (o^ι) = o'^ι`, preserving and reflecting inclusion, preserving relative sizes, and commuting
with the shifts, with images under matrices with a right inverse, with `(A, B) ↦ A ∩ t⁻¹B` and
with direct sums. -/
theorem IsLatticeSystem.exists_isClosedSystem {R : Type u} {W : Type v} [CommRing R]
    [AddCommGroup W] [Module R W] {D : (ι : Type) → Set (Submodule R (ι → W))}
    {rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞}
    {o : Submodule R W} {L : (ι : Type) → Set (Submodule R (ι → W))}
    {shift : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)}
    (h : IsLatticeSystem D rel o L shift)
    (chain : ∀ (ι : Type) [Finite ι], ∀ A ∈ L ι, ∀ s : ℝ, 0 ≤ s → A ≤ shift ι s A)
    (tails : ∀ (ι : Type) [Finite ι], ∀ A ∈ L ι, Tendsto (fun φ : ℝ =>
      rel ι A (shift ι φ (coordPower o ι)) + rel ι (shift ι (-φ) (coordPower o ι)) A) atTop
        (𝓝 0)) :
    ∃ (W' : Type v) (_ : AddCommGroup W') (_ : Module R W')
      (D' : (ι : Type) → Set (Submodule R (ι → W')))
      (rel' : (ι : Type) → Submodule R (ι → W') → Submodule R (ι → W') → ℝ≥0∞)
      (o' : Submodule R W') (L' : (ι : Type) → Set (Submodule R (ι → W')))
      (shift' : (ι : Type) → ℝ → Submodule R (ι → W') → Submodule R (ι → W'))
      (C' : (ι : Type) → Set (Submodule R (ι → W')))
      (scale' : (ι : Type) → ℝ → Submodule R (ι → W') → Submodule R (ι → W'))
      (e : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W')),
      IsClosedSystem D' rel' o' L' shift' C' scale' ∧
      (∀ (ι : Type) [Finite ι], Set.BijOn (e ι) (L ι) (L' ι) ∧
        e ι (coordPower o ι) = coordPower o' ι ∧
        ∀ A ∈ L ι, ∀ B ∈ L ι, (e ι A ≤ e ι B ↔ A ≤ B) ∧ rel' ι (e ι A) (e ι B) = rel ι A B ∧
          ∀ s : ℝ, e ι (shift ι s A) = shift' ι s (e ι A)) ∧
      (∀ {ι κ : Type} [Fintype ι] [Fintype κ] [DecidableEq κ] (t : Matrix κ ι R)
        (s : Matrix ι κ R), t * s = 1 → ∀ A ∈ L ι,
          e κ (A.map (matrixAct t)) = (e ι A).map (matrixAct t)) ∧
      (∀ {ι κ : Type} [Fintype ι] [Finite κ] (t : Matrix κ ι R), ∀ A ∈ L ι, ∀ B ∈ L κ,
        e ι (A ⊓ B.comap (matrixAct t)) = e ι A ⊓ (e κ B).comap (matrixAct t)) ∧
      ∀ {ι κ : Type} [Finite ι] [Finite κ], ∀ A ∈ L ι, ∀ B ∈ L κ,
        e (ι ⊕ κ) (coordSum A B) = coordSum (e ι A) (e κ B) := by
  sorry

/-! ## Layer 11: The lattice of a filtration -/

/-- README 11.1: a realisation of a lattice `𝔏` with rank `val` is an increasing map `r` to the
one-coordinate subspaces such that every `r S` is pure with local rank `val S`. -/
structure IsRealisation {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (C : (ι : Type) → Set (Submodule R (ι → W)))
    (rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞)
    (o : Submodule R W) (scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W))
    {𝔏 : Type*} [Lattice 𝔏] (val : 𝔏 → ℝ) (r : 𝔏 → Submodule R (Unit → W)) : Prop where
  monotone : Monotone r
  isPureSubspace : ∀ S, IsPureSubspace C o scale Unit (r S)
  closedLocalRank_eq : ∀ S, closedLocalRank rel o scale Unit (r S) = val S

/-- README 11.2: `n` is the least closed upper bound `n(s)` of the family
`F_s = {scale_(−β)(r(s(β))) : β ∈ ℝ}`. -/
def IsFiltrationLattice {R : Type u} {W : Type v} [CommRing R] [AddCommGroup W] [Module R W]
    (C : (ι : Type) → Set (Submodule R (ι → W)))
    (scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W))
    {𝔏 : Type*} (r : 𝔏 → Submodule R (Unit → W)) (s : ℝ → 𝔏)
    (n : Submodule R (Unit → W)) : Prop :=
  IsLeast {U | U ∈ C Unit ∧ ∀ β : ℝ, scale Unit (-β) (r (s β)) ≤ U} n

/-- ContinuousRankLatticesAndFiltrations 3.2: the constant filtration `const_c`, equal to `⊤` for
`a ≤ c` and to `⊥` for `a > c`. -/
def constFiltration {𝔏 : Type*} [Lattice 𝔏] [BoundedOrder 𝔏] (c : ℝ) : ℝ → 𝔏 :=
  fun a => if a ≤ c then ⊤ else ⊥

/-- README 11.2(b): in a closed system with a realisation of a continuous rank lattice of total
rank 1, every L² filtration `y` has a least closed upper bound `n(y)` of its rescaled realised
values; it is a lattice, and its log index is the first moment `m(y) = ∫ s dν_(y,y)`. -/
theorem IsClosedSystem.exists_isFiltrationLattice {R : Type u} {W : Type v} [CommRing R]
    [AddCommGroup W] [Module R W] {D : (ι : Type) → Set (Submodule R (ι → W))}
    {rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞}
    {o : Submodule R W} {L : (ι : Type) → Set (Submodule R (ι → W))}
    {shift : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)}
    {C : (ι : Type) → Set (Submodule R (ι → W))}
    {scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)}
    (h : IsClosedSystem D rel o L shift C scale) {𝔏 : Type*} [CompleteLattice 𝔏]
    {val : 𝔏 → ℝ} (hL : IsContinuousRankLattice val) (hval : val ⊤ = 1)
    {r : 𝔏 → Submodule R (Unit → W)} (hr : IsRealisation C rel o scale val r) {y : ℝ → 𝔏}
    (hy : IsSquareIntegrableFiltration val y) {ν : Measure (ℝ × ℝ)}
    (hν : IsJointRankMeasure val y y ν) :
    ∃ n, IsFiltrationLattice C scale r y n ∧ n ∈ L Unit ∧
      latticeLogIndex rel o Unit n = ∫ p, p.1 ∂ν := by
  sorry

/-- README 11.4(a): for L² filtrations `y, y′` with least closed upper bounds `n, n′`, the bound
`n` is a point of `X`, `d(n, n′) ≤ d(y, y′)`, and `d(n, o) = d(y, const_0)`. -/
theorem IsClosedSystem.latticeDist_le_filtrationDist {R : Type u} {W : Type v} [CommRing R]
    [AddCommGroup W] [Module R W] {D : (ι : Type) → Set (Submodule R (ι → W))}
    {rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞}
    {o : Submodule R W} {L : (ι : Type) → Set (Submodule R (ι → W))}
    {shift : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)}
    {C : (ι : Type) → Set (Submodule R (ι → W))}
    {scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)}
    (h : IsClosedSystem D rel o L shift C scale) {𝔏 : Type*} [CompleteLattice 𝔏]
    {val : 𝔏 → ℝ} (hL : IsContinuousRankLattice val) (hval : val ⊤ = 1)
    {r : 𝔏 → Submodule R (Unit → W)} (hr : IsRealisation C rel o scale val r) {y y' : ℝ → 𝔏}
    (hy : IsSquareIntegrableFiltration val y) (hy' : IsSquareIntegrableFiltration val y')
    {n n' : Submodule R (Unit → W)} (hn : IsFiltrationLattice C scale r y n)
    (hn' : IsFiltrationLattice C scale r y' n') :
    IsSquareIntegrableLattice L rel o shift n ∧
      latticeDist rel shift n n' ≤ filtrationDist val y y' ∧
      latticeDist rel shift n (coordPower o Unit) = filtrationDist val y (constFiltration 0) := by
  sorry

/-! ## Layer 12: Places, the point ev(y) and the pairing b -/

/-- README 12.1: let `γ` be a ray of speed `c ≥ 0` in a pseudometric space. The functions
`f_t(n) = (d(γ 0, γ t)² − d(n, γ t)²)/(2t)` converge as `t → ∞` to a function `b`, the squared
Busemann limit: `c` times the Busemann function of the unit-speed ray `t ↦ γ(t/c)` when `c > 0`,
and `0` when `c = 0`. It vanishes at `γ 0` and is `c`-Lipschitz. If the space is CAT(0), `b` is
concave along every geodesic segment and `d(n, γ 1)² ≤ d(n, γ 0)² + c² − 2 b(n)`. -/
theorem exists_tendsto_sqBusemann {X : Type*} [PseudoMetricSpace X] {c : ℝ}
    (hc : 0 ≤ c) {γ : ℝ → X} (hγ : ∀ s t, 0 ≤ s → 0 ≤ t → dist (γ s) (γ t) = c * |s - t|) :
    ∃ b : X → ℝ,
      (∀ n, Tendsto (fun t => (dist (γ 0) (γ t) ^ 2 - dist n (γ t) ^ 2) / (2 * t)) atTop
        (𝓝 (b n))) ∧
      (0 < c → ∀ n, b n = c * busemann (fun t : Ici (0 : ℝ) => γ ((t : ℝ) / c)) n) ∧
      (c = 0 → ∀ n, b n = 0) ∧ b (γ 0) = 0 ∧ LipschitzWith (Real.toNNReal c) b ∧
      (IsCATZeroSpace X →
        (∀ (σ : ℝ → X) (x x' : X), IsGeodesicSegment σ x x' → ConcaveOn ℝ (Icc 0 1) (b ∘ σ)) ∧
        ∀ n, dist n (γ 1) ^ 2 ≤ dist n (γ 0) ^ 2 + c ^ 2 - 2 * b n) := by
  sorry

/-- README 12.2(d) and 12.3(a), (b), (d): in a closed system with a realisation of a continuous
rank lattice of total rank 1, take a metric on `X` whose distance is `latticeDist`. Let `y, z` be
L² filtrations with joint rank measure `ν`, `y°` and `z°` their centred filtrations, and
`ray t = n(t·y°)` for `t > 0`, with `ray 0 = o`. Then `ray` has speed `‖y°‖` on `[0, ∞)`, and its
squared Busemann limit `b_y` exists on `X`, vanishes at `o`, is `‖y°‖`-Lipschitz and concave along
every geodesic segment, and at `n(z°)` it is at least the mixed moment
`M(y°, z°) = ∫ (s − m(y))(t − m(z)) dν(s, t)`. -/
theorem IsClosedSystem.integral_centred_mul_le_sqBusemann {R : Type u} {W : Type v} [CommRing R]
    [AddCommGroup W] [Module R W] {D : (ι : Type) → Set (Submodule R (ι → W))}
    {rel : (ι : Type) → Submodule R (ι → W) → Submodule R (ι → W) → ℝ≥0∞}
    {o : Submodule R W} {L : (ι : Type) → Set (Submodule R (ι → W))}
    {shift : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)}
    {C : (ι : Type) → Set (Submodule R (ι → W))}
    {scale : (ι : Type) → ℝ → Submodule R (ι → W) → Submodule R (ι → W)}
    (h : IsClosedSystem D rel o L shift C scale)
    [MetricSpace {F // IsSquareIntegrableLattice L rel o shift F}]
    (hd : ∀ F G : {F // IsSquareIntegrableLattice L rel o shift F},
      dist F G = latticeDist rel shift F.1 G.1)
    {𝔏 : Type*} [CompleteLattice 𝔏] {val : 𝔏 → ℝ} (hL : IsContinuousRankLattice val)
    (hval : val ⊤ = 1) {r : 𝔏 → Submodule R (Unit → W)} (hr : IsRealisation C rel o scale val r)
    {y z : ℝ → 𝔏} (hy : IsSquareIntegrableFiltration val y)
    (hz : IsSquareIntegrableFiltration val z) {ν : Measure (ℝ × ℝ)}
    (hν : IsJointRankMeasure val y z ν)
    {ray : ℝ → {F // IsSquareIntegrableLattice L rel o shift F}}
    (hray0 : (ray 0).1 = coordPower o Unit)
    (hray : ∀ t, 0 < t →
      IsFiltrationLattice C scale r (fun a => y (a / t + ∫ p, p.1 ∂ν)) (ray t).1)
    {nz : {F // IsSquareIntegrableLattice L rel o shift F}}
    (hnz : IsFiltrationLattice C scale r (fun a => z (a + ∫ p, p.2 ∂ν)) nz.1) :
    (∀ s t, 0 ≤ s → 0 ≤ t → dist (ray s) (ray t) =
      |s - t| * filtrationDist val (fun a => y (a + ∫ p, p.1 ∂ν)) (constFiltration 0)) ∧
    ∃ b : {F // IsSquareIntegrableLattice L rel o shift F} → ℝ,
      (∀ n, Tendsto (fun t => (dist (ray 0) (ray t) ^ 2 - dist n (ray t) ^ 2) / (2 * t)) atTop
        (𝓝 (b n))) ∧
      b (ray 0) = 0 ∧
      LipschitzWith
        (Real.toNNReal (filtrationDist val (fun a => y (a + ∫ p, p.1 ∂ν)) (constFiltration 0)))
        b ∧
      (∀ (σ : ℝ → {F // IsSquareIntegrableLattice L rel o shift F}) (x x' :
          {F // IsSquareIntegrableLattice L rel o shift F}),
        IsGeodesicSegment σ x x' → ConcaveOn ℝ (Icc 0 1) (b ∘ σ)) ∧
      ∫ p, (p.1 - ∫ q, q.1 ∂ν) * (p.2 - ∫ q, q.2 ∂ν) ∂ν ≤ b nz := by
  sorry

/-- README 6.2(b) and 12.5: the rank `len S / len E` on the submodule lattice of `E`. -/
def lengthRatio (R : Type u) (E : Type v) [CommRing R] [AddCommGroup E] [Module R E]
    (S : Submodule R E) : ℝ :=
  ((Module.length R S).toNat : ℝ) / (Module.length R E).toNat

/-- README 12.5: the realisation `r(S) = [S on (−∞, 0], 0 after]` in the finite-length system. -/
def unitStep (R : Type u) (E : Type v) [CommRing R] [AddCommGroup E] [Module R E]
    (S : Submodule R E) : Submodule R (Unit → ℝ → E) :=
  levelBracket fun ω => if ω ≤ 0 then Submodule.pi Set.univ (fun _ : Unit => S) else ⊥

/-- README 6.2(b): the one-coordinate subspace `[y]` of a family `y` of submodules of `E`. -/
def unitBracket (R : Type u) (E : Type v) [CommRing R] [AddCommGroup E] [Module R E]
    (y : ℝ → Submodule R E) : Submodule R (Unit → ℝ → E) :=
  levelBracket fun ω => Submodule.pi Set.univ (fun _ : Unit => y ω)

/-- README 6.2(b) and 12.5: in the closed system of a module `E` of finite positive length,
`r(S) = [S on (−∞, 0], 0 after]` is a realisation of the submodule lattice of `E` ranked by
`len / len E`; for every L² filtration `y`, `[y]` is its least closed upper bound `n(y)` and a
point of `X`; every point of `X` is some `[y]`; and `y ↦ [y]` preserves distances. -/
theorem isRealisation_unitStep_and_unitBracket {R : Type u} {E : Type v} [CommRing R]
    [AddCommGroup E] [Module R E] (hE : IsFiniteLength R E) [Nontrivial E] :
    IsRealisation (finiteLengthClosed R E) (finiteLengthRel R E) (finiteLengthUnit R E)
        (fun ι t A => finiteLengthShift R E ι (-t) A) (lengthRatio R E) (unitStep R E) ∧
      (∀ y : ℝ → Submodule R E, IsSquareIntegrableFiltration (lengthRatio R E) y →
        IsFiltrationLattice (finiteLengthClosed R E) (fun ι t A => finiteLengthShift R E ι (-t) A)
            (unitStep R E) y (unitBracket R E y) ∧
          IsSquareIntegrableLattice (finiteLengthLattices R E) (finiteLengthRel R E)
            (finiteLengthUnit R E) (finiteLengthShift R E) (unitBracket R E y)) ∧
      (∀ F, IsSquareIntegrableLattice (finiteLengthLattices R E) (finiteLengthRel R E)
          (finiteLengthUnit R E) (finiteLengthShift R E) F →
        ∃ y, IsSquareIntegrableFiltration (lengthRatio R E) y ∧ unitBracket R E y = F) ∧
      ∀ y y' : ℝ → Submodule R E, IsSquareIntegrableFiltration (lengthRatio R E) y →
        IsSquareIntegrableFiltration (lengthRatio R E) y' →
          latticeDist (finiteLengthRel R E) (finiteLengthShift R E) (unitBracket R E y)
            (unitBracket R E y') = filtrationDist (lengthRatio R E) y y' := by
  sorry

end TauCetiRoadmap.LatticeSystemsWithRealScalingAndPlaces
