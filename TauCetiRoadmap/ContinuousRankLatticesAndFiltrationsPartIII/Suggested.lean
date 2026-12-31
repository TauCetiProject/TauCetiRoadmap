module

public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.MeasureTheory.Measure.Haar.OfBasis
public import Mathlib.Order.Sublattice
public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Topology.Order.Lattice
public import TauCeti.Topology.Algebra.SeparationQuotient.Lattice

/-!
# Continuous rank lattices and their filtrations, part III: target signatures

The roadmap is `README.md`; this file is not the roadmap. It states the roadmap's headline
theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, with the few definitions
they need. Section numbers refer to the README.

Every headline theorem of the README is statable at the pins and is stated here:

* sorting lattices (1.2): `SatisfiesSortingInequality.completeSpace`;
* isotone valuations (2.2): `IsIsotoneValuation.exists_pseudoMetricSpace`,
  `IsIsotoneValuation.satisfiesSortingInequality`;
* metric lattices (3.1–3.3): `strictMono_iff_exists_metricSpace`,
  `sup_inf_eq_of_strictMonoOn_Icc`,
  `IsIsotoneValuation.exists_isPositiveValuation_separationQuotient`;
* completeness (4.1, 4.2): `IsPositiveValuation.isRealValuedLattice_iff_completeSpace`,
  `IsPositiveValuation.exists_isLUB_tendsto_of_monotone`;
* closed sets (5.1(a)): `IsClosed.isLUB_mem_of_supClosed`, `IsClosed.isGLB_mem_of_infClosed`;
* closed sublattices (5.3): `IsContinuousRankLattice.isContinuousRankLattice_of_isClosed`;
* extension from a dense sublattice (6.2): `existsUnique_isValPreserving_extension`;
* outer parts (7.1, 7.2): `IsContinuousRankLattice.intervalOuterPart_union`,
  `IsContinuousRankLattice.val_intervalOuterPart_le`.

Conventions of the formal statements:

* Isotone and positive valuations are predicates on a function `val : L → ℝ` on a lattice
  (`IsIsotoneValuation`, `IsPositiveValuation`). A metric lattice is a positive valuation with a
  `MetricSpace` instance and a hypothesis `hd` identifying `dist` with the rank distance; a
  pseudometric is used the same way for an isotone valuation. The existence of these metrics is
  stated on its own (2.2, 3.1).
* The definitions of ContinuousRankLatticesAndFiltrations that the statements use
  (`IsRealValuedLattice`, `IsContinuousRankLattice`, `rankDist`) are restated with the same bodies,
  since this file cannot import another roadmap.
* Layers 5 and 7 take a continuous rank lattice with its complete-lattice structure, the one whose
  order, `⊔`, `⊓`, `⊥` and `⊤` are the given ones (README Conventions), apart from 5.1(a), which
  takes a join- or meet-semilattice with a topology having the convergence class. Layer 6 takes
  continuous rank lattices with their bounded-lattice structure only.
* The separation quotient of 3.3 carries the lattice structure of Tau Ceti
  (`SeparationQuotient.instLattice`), which asks for a `TopologicalLattice` instance on `L`. For an
  isotone valuation and its rank pseudometric that instance always exists (README 2.2(e) and
  1.1(b)), so the binder restricts nothing.
* A closed sublattice is a Mathlib `Sublattice` whose carrier is closed. Its least and greatest
  elements are `sInf` and `sSup` of the carrier. 5.3(b) is stated as their membership in it and
  the existence of a `BoundedOrder` on it (necessarily the one with these elements) for which
  `val − val (sInf S)` makes it a continuous rank lattice. The constant does not affect the
  conditions of a real-valued lattice; it gives the least element the value `0`.

Targets other than the headlines are not restated here; README.md states them.
-/

@[expose] public section

noncomputable section

open Filter Topology Set MeasureTheory
open scoped ENNReal

namespace TauCetiRoadmap.ContinuousRankLatticesAndFiltrationsPartIII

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

/-! ## Layer 1: Sorting lattices -/

/-- README 1.1: a lattice with a pseudometric satisfies the sorting inequality of exponent `p` if
`d(x ⊓ y, x′ ⊓ y′)^p + d(x ⊔ y, x′ ⊔ y′)^p ≤ d(x, x′)^p + d(y, y′)^p` for all `x, x′, y, y′`. -/
def SatisfiesSortingInequality (X : Type*) [Lattice X] [PseudoMetricSpace X] (p : ℝ) : Prop :=
  ∀ x x' y y' : X,
    dist (x ⊓ y) (x' ⊓ y') ^ p + dist (x ⊔ y) (x' ⊔ y') ^ p ≤ dist x x' ^ p + dist y y' ^ p

/-- README 1.2: a lattice with a metric satisfying the sorting inequality of some exponent `p > 0`
is complete as soon as every increasing Cauchy sequence and every decreasing Cauchy sequence
converges. -/
theorem SatisfiesSortingInequality.completeSpace {X : Type*} [Lattice X] [MetricSpace X] {p : ℝ}
    (hp : 0 < p) (h : SatisfiesSortingInequality X p)
    (hmono : ∀ u : ℕ → X, Monotone u → CauchySeq u → ∃ a, Tendsto u atTop (𝓝 a))
    (hanti : ∀ u : ℕ → X, Antitone u → CauchySeq u → ∃ a, Tendsto u atTop (𝓝 a)) :
    CompleteSpace X := by
  sorry

/-! ## Layer 2: Isotone valuations -/

/-- README Conventions and 2.1: an isotone valuation on a lattice is a function `val : L → ℝ` that
is modular, `val(a ⊔ b) + val(a ⊓ b) = val(a) + val(b)`, and monotone. -/
structure IsIsotoneValuation {L : Type*} [Lattice L] (val : L → ℝ) : Prop where
  sup_add_inf : ∀ a b, val (a ⊔ b) + val (a ⊓ b) = val a + val b
  monotone : Monotone val

/-- README 2.2(b): the rank distance of an isotone valuation is a pseudometric. -/
theorem IsIsotoneValuation.exists_pseudoMetricSpace {L : Type*} [Lattice L] {val : L → ℝ}
    (h : IsIsotoneValuation val) :
    ∃ m : PseudoMetricSpace L, ∀ a b, m.dist a b = rankDist val a b := by
  sorry

/-- README 2.2(e): a lattice with an isotone valuation and its rank pseudometric satisfies the
sorting inequality of exponent `1`:
`rd(a ⊓ a′, b ⊓ b′) + rd(a ⊔ a′, b ⊔ b′) ≤ rd(a, b) + rd(a′, b′)`. -/
theorem IsIsotoneValuation.satisfiesSortingInequality {L : Type*} [Lattice L] [PseudoMetricSpace L]
    {val : L → ℝ} (h : IsIsotoneValuation val) (hd : ∀ a b, dist a b = rankDist val a b) :
    SatisfiesSortingInequality L 1 := by
  sorry

/-! ## Layer 3: Positive valuations and metric lattices -/

/-- README Conventions and 3.1: a positive valuation on a lattice is a function `val : L → ℝ` that
is modular and strictly monotone. -/
structure IsPositiveValuation {L : Type*} [Lattice L] (val : L → ℝ) : Prop where
  sup_add_inf : ∀ a b, val (a ⊔ b) + val (a ⊓ b) = val a + val b
  strictMono : StrictMono val

/-- README 3.1: for a modular function `val` on a lattice, the rank distance is a metric exactly
when `val` is strictly monotone. -/
theorem strictMono_iff_exists_metricSpace {L : Type*} [Lattice L] {val : L → ℝ}
    (hval : ∀ a b, val (a ⊔ b) + val (a ⊓ b) = val a + val b) :
    StrictMono val ↔ ∃ m : MetricSpace L, ∀ a b, m.dist a b = rankDist val a b := by
  sorry

/-- README 3.2: let `f` map a lattice to a preordered type with a right-cancellative addition, with
`f (a ⊔ b) + f (a ⊓ b) = f a + f b` for all `a`, `b`. If `f` is strictly monotone on the interval
`[x, z]`, the modular identity holds at `x ≤ z` for every `y`. Strict monotonicity on the whole
lattice gives Tau Ceti `StrictMono.isModularLattice`. -/
theorem sup_inf_eq_of_strictMonoOn_Icc {L M : Type*} [Lattice L] [Add M] [IsRightCancelAdd M]
    [Preorder M] {f : L → M} (hf : ∀ a b, f (a ⊔ b) + f (a ⊓ b) = f a + f b) {x z : L}
    (hxz : x ≤ z) (hs : StrictMonoOn f (Icc x z)) (y : L) : (x ⊔ y) ⊓ z = x ⊔ (y ⊓ z) := by
  sorry

/-- README 3.3(a)–(c): for an isotone valuation with its rank pseudometric, `val` descends to a
positive valuation on the separation quotient (with the lattice structure of Tau Ceti), and the
metric of the quotient is the rank distance of the descended function. -/
theorem IsIsotoneValuation.exists_isPositiveValuation_separationQuotient {L : Type*} [Lattice L]
    [PseudoMetricSpace L] [TopologicalLattice L] {val : L → ℝ} (h : IsIsotoneValuation val)
    (hd : ∀ a b, dist a b = rankDist val a b) :
    ∃ v : SeparationQuotient L → ℝ, (∀ a, v (SeparationQuotient.mk a) = val a) ∧
      IsPositiveValuation v ∧ ∀ x y, dist x y = rankDist v x y := by
  sorry

/-! ## Layer 4: Metric lattices with complete metric -/

/-- README 4.1: a metric lattice is a real-valued lattice (it has the limits along bounded monotone
sequences) exactly when its metric is complete. -/
theorem IsPositiveValuation.isRealValuedLattice_iff_completeSpace {L : Type*} [Lattice L]
    [MetricSpace L] {val : L → ℝ} (h : IsPositiveValuation val)
    (hd : ∀ a b, dist a b = rankDist val a b) :
    IsRealValuedLattice val ↔ CompleteSpace L := by
  sorry

/-- README 4.2(a): in a metric lattice whose metric is complete, every increasing net with `val`
bounded above has a least upper bound and converges to it. Decreasing nets are the same in the
order dual (README 3.1(c)). -/
theorem IsPositiveValuation.exists_isLUB_tendsto_of_monotone {L : Type*} [Lattice L]
    [MetricSpace L] [CompleteSpace L] {val : L → ℝ} (h : IsPositiveValuation val)
    (hd : ∀ a b, dist a b = rankDist val a b) {ι : Type*} [Preorder ι] [IsDirectedOrder ι]
    [Nonempty ι] {u : ι → L} (hu : Monotone u) (hb : BddAbove (range (val ∘ u))) :
    ∃ a, IsLUB (range u) a ∧ Tendsto u atTop (𝓝 a) := by
  sorry

/-! ## Layer 5: Closed sets -/

/-- README 5.1(a): in a join-semilattice with a topology having `SupConvergenceClass`, a closed set
that is closed under `⊔` contains every least upper bound of each of its nonempty subsets. In a
complete lattice this gives `sSup A ∈ C`, with `isLUB_sSup A`. Route: the joins of the nonempty
finite subsets of `A` form a nonempty directed subset of `C` with least upper bound `a`; as a net
indexed by itself it tends to `a`, so `a ∈ C` by Mathlib's `IsClosed.mem_of_tendsto`. For a linear
order with its order topology and `A = C` this is Mathlib's `IsLUB.mem_of_isClosed`. -/
theorem IsClosed.isLUB_mem_of_supClosed {K : Type*} [SemilatticeSup K] [TopologicalSpace K]
    [SupConvergenceClass K] {C : Set K} (hC : IsClosed C) (hsup : SupClosed C) {A : Set K}
    (hAC : A ⊆ C) (hA : A.Nonempty) {a : K} (ha : IsLUB A a) : a ∈ C := by
  sorry

/-- README 5.1(a), dual half: in a meet-semilattice with a topology having `InfConvergenceClass`, a
closed set that is closed under `⊓` contains every greatest lower bound of each of its nonempty
subsets. For a complete linear order with its order topology and `A = C` this gives Mathlib's
`IsClosed.sInf_mem`. -/
theorem IsClosed.isGLB_mem_of_infClosed {K : Type*} [SemilatticeInf K] [TopologicalSpace K]
    [InfConvergenceClass K] {C : Set K} (hC : IsClosed C) (hinf : InfClosed C) {A : Set K}
    (hAC : A ⊆ C) (hA : A.Nonempty) {a : K} (ha : IsGLB A a) : a ∈ C := by
  sorry

/-- README 5.3(a), (b): a nonempty closed sublattice `S` of a continuous rank lattice contains its
meet `s₀` and its join, and `S`, with these as least and greatest elements and with
`val − val(s₀)`, is a continuous rank lattice. With `val` itself the least element would have
value `val(s₀)`, which is not `0` unless `s₀ = ⊥`. Route: the metric of `L` is complete
(README 4.1), so `S` is complete as a closed subset (Mathlib's `IsClosed.completeSpace_coe`), and
README 4.1 applies to `S`. -/
theorem IsContinuousRankLattice.isContinuousRankLattice_of_isClosed {L : Type*}
    [CompleteLattice L] [MetricSpace L] {val : L → ℝ} (h : IsContinuousRankLattice val)
    (hd : ∀ a b, dist a b = rankDist val a b) (S : Sublattice L) (hS : IsClosed (S : Set L))
    (hne : (S : Set L).Nonempty) :
    sInf (S : Set L) ∈ S ∧ sSup (S : Set L) ∈ S ∧
      ∃ _ : BoundedOrder S,
        IsContinuousRankLattice (fun x : S => val x - val (sInf (S : Set L))) := by
  sorry

/-! ## Layer 6: Val-preserving maps -/

/-- README 6.1: a val-preserving map of continuous rank lattices is a monotone `f : L → L′` with
`val′ ∘ f = val` and `f ⊤ = ⊤`. -/
structure IsValPreserving {L L' : Type*} [Lattice L] [BoundedOrder L] [Lattice L']
    [BoundedOrder L'] (val : L → ℝ) (val' : L' → ℝ) (f : L → L') : Prop where
  monotone : Monotone f
  val_map : ∀ a, val' (f a) = val a
  map_top : f ⊤ = ⊤

/-- README 6.2: let `S` be a dense sublattice of a continuous rank lattice `L`, and `g : S → L′` a
monotone map into a continuous rank lattice with `val′ (g a) = val a` on `S`, and suppose
`val′ ⊤ ≤ val ⊤`. Then exactly one val-preserving map `L → L′` agrees with `g` on `S`. -/
theorem existsUnique_isValPreserving_extension {L L' : Type*} [Lattice L] [BoundedOrder L]
    [MetricSpace L] [Lattice L'] [BoundedOrder L'] {val : L → ℝ} {val' : L' → ℝ}
    (h : IsContinuousRankLattice val) (hd : ∀ a b, dist a b = rankDist val a b)
    (h' : IsContinuousRankLattice val') (S : Sublattice L) (hS : Dense (S : Set L))
    (g : S → L') (hg : Monotone g) (hgv : ∀ a : S, val' (g a) = val a)
    (htop : val' ⊤ ≤ val ⊤) :
    ∃! f : L → L', IsValPreserving val val' f ∧ ∀ a : S, f a = g a := by
  sorry

/-! ## Layer 7: Outer parts over subsets of the line -/

/-- README 7.1: the outer part of `U ⊆ ℝ` for a family `e` of elements attached to intervals is the
meet of the elements `b` admissible for `U`: every `x ∈ U` has `e (x − δ) (x + δ) ≤ b` for all
small `δ > 0`. -/
def intervalOuterPart {L : Type*} [CompleteLattice L] (e : ℝ → ℝ → L) (U : Set ℝ) : L :=
  sInf {b | ∀ x ∈ U, ∀ᶠ δ in 𝓝[>] (0 : ℝ), e (x - δ) (x + δ) ≤ b}

/-- README 7.1(d): in a continuous rank lattice, the outer part of a union of two sets is the join
of their outer parts. -/
theorem IsContinuousRankLattice.intervalOuterPart_union {L : Type*} [CompleteLattice L]
    {val : L → ℝ} (h : IsContinuousRankLattice val) (e : ℝ → ℝ → L) (U V : Set ℝ) :
    intervalOuterPart e (U ∪ V) = intervalOuterPart e U ⊔ intervalOuterPart e V := by
  sorry

/-- README 7.2: if `e` is monotone for inclusion of intervals and
`val (e u v) ≤ c · ℓ_k` whenever `u < v < u + ℓ_k`, for some `c ≥ 0` and lengths `ℓ_k > 0` tending
to `0`, then `val (P_e U) ≤ c · λ(U)` in `[0, ∞]` for every `U ⊆ ℝ`, with `λ` Lebesgue outer
measure. -/
theorem IsContinuousRankLattice.val_intervalOuterPart_le {L : Type*} [CompleteLattice L]
    {val : L → ℝ} (h : IsContinuousRankLattice val) {e : ℝ → ℝ → L}
    (hmono : ∀ u v u' v', u' ≤ u → u < v → v ≤ v' → e u v ≤ e u' v') {c : ℝ} (hc : 0 ≤ c)
    {ℓ : ℕ → ℝ} (hℓ : ∀ k, 0 < ℓ k) (hℓ0 : Tendsto ℓ atTop (𝓝 0))
    (hshort : ∀ k u v, u < v → v < u + ℓ k → val (e u v) ≤ c * ℓ k) (U : Set ℝ) :
    ENNReal.ofReal (val (intervalOuterPart e U)) ≤ ENNReal.ofReal c * volume U := by
  sorry

end TauCetiRoadmap.ContinuousRankLatticesAndFiltrationsPartIII
