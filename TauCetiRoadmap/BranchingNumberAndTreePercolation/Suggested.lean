import Mathlib.Analysis.SpecialFunctions.Pow.NNReal
import Mathlib.Probability.Distributions.SetBernoulli
import TauCeti.Combinatorics.Tree.LocallyFinite
import TauCeti.Probability.Distributions.SetBernoulli

/-!
# The branching number of a tree and Bernoulli percolation on trees: target signatures

The README is the roadmap; this file is not, and it is not an exhaustive checklist. It states the
headline theorems against the pinned APIs: trees are the pinned locally finite plane trees
`TauCeti.LocallyFiniteTree` (Ulam–Harris words, root `[]`), percolation configurations are
Mathlib's Bernoulli random sets `ProbabilityTheory.setBernoulli` of non-root vertices (a non-root
vertex is open when the edge to its parent is open).

Every headline is statable at the pins and stated. The results of sections 1.1, 1.2, 2.1, 2.2,
3.1 and 3.2 are proved here; the pinned libraries do not have them, and the README asks for
these proofs to be moved to the library with the definitions.
-/

namespace TauCetiRoadmap.BranchingNumberAndTreePercolation

open TauCeti MeasureTheory ProbabilityTheory unitInterval Filter
open scoped ENNReal NNReal

variable (T : LocallyFiniteTree)

/-! ## Layer 1: rays, cutsets and flows -/

/-- 1.1: a ray of `T`: a sequence of vertices starting at the root `[]`, each term a child of the
previous one. -/
def IsRay (r : ℕ → List ℕ) : Prop :=
  r 0 = [] ∧ ∀ n, T.IsVertex (r (n + 1)) ∧ ∃ j, r (n + 1) = r n ++ [j]

/-- 1.1: a locally finite tree has a ray exactly when it is infinite (König's lemma). -/
theorem exists_isRay_iff : (∃ r, IsRay T r) ↔ ¬T.IsFinite := by
  constructor
  · rintro ⟨r, hr⟩ hfin
    have hray : ∀ n, T.IsVertex (r n) ∧ (r n).length = n := by
      intro n
      induction n with
      | zero => simp [hr.1]
      | succ n ih =>
        obtain ⟨hv, j, hj⟩ := hr.2 n
        exact ⟨hv, by simp [hj, ih.2]⟩
    have hinj : Function.Injective r := fun m n h => by
      rw [← (hray m).2, ← (hray n).2, h]
    exact Set.infinite_of_injective_forall_mem hinj (fun n => (hray n).1) hfin
  · intro hinf
    -- `x` has infinitely many descendants
    let P : List ℕ → Prop := fun x => {y | T.IsVertex y ∧ x <+: y}.Infinite
    have hstep : ∀ x, T.IsVertex x → P x → ∃ j, T.IsVertex (x ++ [j]) ∧ P (x ++ [j]) := by
      intro x hx hPx
      by_contra hcon
      push Not at hcon
      apply hPx
      refine ((Set.finite_singleton x).union ((Finset.Icc 1 (T.val x)).finite_toSet.biUnion
        (t := fun j => {y | T.IsVertex y ∧ x ++ [j] <+: y}) fun j hj => ?_)).subset ?_
      · exact (hcon j)
          (LocallyFiniteTree.isVertex_append_singleton.2 ⟨hx, (Finset.mem_Icc.1 hj).1,
            (Finset.mem_Icc.1 hj).2⟩) |> not_not.1
      · rintro y ⟨hy, z, rfl⟩
        rcases z with _ | ⟨j, z⟩
        · simp
        · right
          have hv : T.IsVertex (x ++ [j]) :=
            LocallyFiniteTree.IsVertex.of_append (v := z) (by simpa using hy)
          obtain ⟨-, h1, h2⟩ := LocallyFiniteTree.isVertex_append_singleton.1 hv
          simp only [Set.mem_iUnion, Finset.coe_Icc, Set.mem_Icc]
          exact ⟨j, ⟨h1, h2⟩, hy, z, by simp⟩
    have hroot : P [] := by
      refine Set.Infinite.mono (fun y hy => ⟨hy, List.nil_prefix⟩) hinf
    let S := {x : List ℕ // T.IsVertex x ∧ P x}
    let f : S → S := fun x =>
      ⟨x.1 ++ [(hstep x.1 x.2.1 x.2.2).choose], (hstep x.1 x.2.1 x.2.2).choose_spec⟩
    let r : ℕ → List ℕ := fun n => (f^[n] ⟨[], LocallyFiniteTree.isVertex_nil, hroot⟩).1
    refine ⟨r, rfl, fun n => ?_⟩
    simp only [r, Function.iterate_succ_apply']
    exact ⟨(f _).2.1, _, rfl⟩

/-- 1.2: a cutset of `T`: a set of non-root vertices that every ray meets. -/
def IsCutset (C : Set (List ℕ)) : Prop :=
  (∀ x ∈ C, T.IsVertex x ∧ x ≠ []) ∧ ∀ r, IsRay T r → ∃ n, r n ∈ C

/-- 1.2: a cutset separates the root from a whole level: there is `N` such that every vertex of
length `N` has a prefix of length between `1` and `N` in the cutset. -/
theorem IsCutset.exists_level {C : Set (List ℕ)} (hC : IsCutset T C) :
    ∃ N, ∀ y, T.IsVertex y → y.length = N → ∃ k, 1 ≤ k ∧ k ≤ N ∧ y.take k ∈ C := by
  -- the vertices with no nonempty prefix in `C`
  let U := {x : List ℕ | T.IsVertex x ∧ ∀ k, 1 ≤ k → k ≤ x.length → x.take k ∉ C}
  have hUpre : ∀ x z, x ++ z ∈ U → x ∈ U := by
    intro x z hxz
    refine ⟨LocallyFiniteTree.IsVertex.of_append hxz.1, fun k hk1 hk2 hk => hxz.2 k hk1
      (hk2.trans (by simp)) ?_⟩
    rwa [List.take_append_of_le_length hk2]
  have hUfin : U.Finite := by
    by_contra hinf
    let P : List ℕ → Prop := fun x => {y | y ∈ U ∧ x <+: y}.Infinite
    have hstep : ∀ x, x ∈ U → P x → ∃ j, x ++ [j] ∈ U ∧ P (x ++ [j]) := by
      intro x hx hPx
      by_contra hcon
      push Not at hcon
      have hfin : ∀ j ∈ Finset.Icc 1 (T.val x), {y | y ∈ U ∧ x ++ [j] <+: y}.Finite := by
        intro j _
        by_contra hj
        obtain ⟨y, hy, z, rfl⟩ := (Set.not_finite.1 hj).nonempty
        exact hcon j (hUpre _ z hy) hj
      apply hPx
      refine ((Set.finite_singleton x).union ((Finset.Icc 1 (T.val x)).finite_toSet.biUnion
        (t := fun j => {y | y ∈ U ∧ x ++ [j] <+: y}) hfin)).subset ?_
      rintro y ⟨hy, z, rfl⟩
      rcases z with _ | ⟨j, z⟩
      · simp
      · right
        have hv : T.IsVertex (x ++ [j]) :=
          LocallyFiniteTree.IsVertex.of_append (v := z) (by simpa using hy.1)
        obtain ⟨-, h1, h2⟩ := LocallyFiniteTree.isVertex_append_singleton.1 hv
        simp only [Set.mem_iUnion, Finset.coe_Icc, Set.mem_Icc]
        exact ⟨j, ⟨h1, h2⟩, hy, z, by simp⟩
    have hroot : P [] := Set.Infinite.mono (fun y hy => ⟨hy, List.nil_prefix⟩) hinf
    have hnil : [] ∈ U := ⟨LocallyFiniteTree.isVertex_nil, fun k hk1 hk2 => by simp at hk2; omega⟩
    let S := {x : List ℕ // x ∈ U ∧ P x}
    let f : S → S := fun x =>
      ⟨x.1 ++ [(hstep x.1 x.2.1 x.2.2).choose], (hstep x.1 x.2.1 x.2.2).choose_spec⟩
    let r : ℕ → List ℕ := fun n => (f^[n] ⟨[], hnil, hroot⟩).1
    have hrU : ∀ n, r n ∈ U := fun n => (f^[n] ⟨[], hnil, hroot⟩).2.1
    have hr : IsRay T r := by
      refine ⟨rfl, fun n => ?_⟩
      simp only [r, Function.iterate_succ_apply']
      exact ⟨(f _).2.1.1, _, rfl⟩
    obtain ⟨n, hn⟩ := hC.2 r hr
    rcases Nat.eq_zero_or_pos (r n).length with h0 | hpos
    · exact (hC.1 _ hn).2 (List.length_eq_zero_iff.1 h0)
    · exact (hrU n).2 (r n).length hpos le_rfl (by simpa using hn)
  obtain ⟨B, hB⟩ := (hUfin.image List.length).bddAbove
  refine ⟨B + 1, fun y hy hyl => ?_⟩
  by_contra hcon
  push Not at hcon
  have : y ∈ U := ⟨hy, fun k hk1 hk2 => hcon k hk1 (hyl ▸ hk2)⟩
  have := hB ⟨y, this, rfl⟩
  omega

/-- 1.3: a flow on `T`: a nonnegative function on words that, at every non-root vertex, equals
its sum over the children (so it vanishes at non-root leaves); the value at `x` is the flow
through the edge from `x` to its parent. -/
def IsFlow (θ : List ℕ → ℝ≥0) : Prop :=
  ∀ x, T.IsVertex x → x ≠ [] → θ x = ∑ j ∈ Finset.Icc 1 (T.val x), θ (x ++ [j])

/-- 1.3: the strength of a flow: its total over the children of the root. -/
def strength (θ : List ℕ → ℝ≥0) : ℝ≥0 :=
  ∑ j ∈ Finset.Icc 1 T.rootDegree, θ [j]

/-- 1.3 (max-flow min-cut on a locally finite tree, Lyons–Peres Theorem 3.1): for capacities `c`
on the non-root vertices, the strengths of the flows bounded by `c` have a greatest element, and it
is the infimum over cutsets of the total capacity. -/
theorem isGreatest_strength (c : List ℕ → ℝ≥0) :
    IsGreatest ((fun θ ↦ (strength T θ : ℝ≥0∞)) ''
        {θ | IsFlow T θ ∧ ∀ x, T.IsVertex x → x ≠ [] → θ x ≤ c x})
      (⨅ (C : Set (List ℕ)) (_ : IsCutset T C), ∑' x : C, (c x : ℝ≥0∞)) :=
  sorry

/-! ## Layer 2: the branching number and the growth rate -/

/-- 2.1: the branching number `br T ∈ [0, ∞]`: the supremum of the `t ∈ [0, ∞]` for which the
cutset sums `∑_{x ∈ C} t⁻¹ ^ |x|` have a positive infimum. -/
noncomputable def branchingNumber : ℝ≥0∞ :=
  sSup {t : ℝ≥0∞ |
    0 < ⨅ (C : Set (List ℕ)) (_ : IsCutset T C), ∑' x : C, t⁻¹ ^ (x : List ℕ).length}

/-- 2.1: an infinite locally finite tree has branching number at least `1`. -/
theorem one_le_branchingNumber (hT : ¬T.IsFinite) : 1 ≤ branchingNumber T := by
  obtain ⟨r, hr⟩ := (exists_isRay_iff T).2 hT
  refine le_sSup ?_
  simp only [Set.mem_ofPred_eq, inv_one, one_pow, ENNReal.tsum_set_const, mul_one]
  refine lt_of_lt_of_le zero_lt_one (le_iInf₂ fun C hC => ?_)
  obtain ⟨n, hn⟩ := hC.2 r hr
  exact_mod_cast Set.one_le_encard_iff_nonempty.2 ⟨_, hn⟩

/-- 2.2: the lower exponential growth rate `liminf_n |T_n| ^ (1/n)` in `[0, ∞]`. -/
noncomputable def lowerGrowth : ℝ≥0∞ :=
  liminf (fun n : ℕ ↦ (T.generationSize n : ℝ≥0∞) ^ ((n : ℝ)⁻¹)) atTop

/-- 2.2 (Lyons–Peres (1.1)): the branching number is at most the lower growth rate. -/
theorem branchingNumber_le_lowerGrowth : branchingNumber T ≤ lowerGrowth T := by
  refine sSup_le fun t ht => ?_
  by_contra hlt
  push Not at hlt
  obtain ⟨μ, hgμ, hμt⟩ := exists_between hlt
  have hμtop : μ ≠ ⊤ := ne_top_of_lt hμt
  have ht0 : t ≠ 0 := ne_bot_of_gt hμt
  -- a ray passes through every level
  have hray : ∀ r, IsRay T r → ∀ n, T.IsVertex (r n) ∧ (r n).length = n := by
    intro r hr n
    induction n with
    | zero => simp [hr.1]
    | succ n ih =>
      obtain ⟨hv, j, hj⟩ := hr.2 n
      exact ⟨hv, by simp [hj, ih.2]⟩
  -- the level `n ≥ 1` is a cutset with sum `|T_n| t⁻¹ ^ n`
  have hlevel : ∀ n, 1 ≤ n →
      (⨅ (C : Set (List ℕ)) (_ : IsCutset T C), ∑' x : C, t⁻¹ ^ (x : List ℕ).length) ≤
        (T.generationSize n : ℝ≥0∞) * t⁻¹ ^ n := by
    intro n hn
    have hcut : IsCutset T {x | T.IsVertex x ∧ x.length = n} := by
      refine ⟨fun x hx => ⟨hx.1, fun h => by simp [h] at hx; omega⟩, fun r hr => ⟨n, hray r hr n⟩⟩
    refine (iInf₂_le _ hcut).trans_eq ?_
    have : ∀ x : {x : List ℕ | T.IsVertex x ∧ x.length = n},
        t⁻¹ ^ (x : List ℕ).length = t⁻¹ ^ n := fun x => by rw [x.2.2]
    rw [tsum_congr this, ENNReal.tsum_set_const, ← LocallyFiniteTree.natCast_generationSize]
    rfl
  have hfreq : ∃ᶠ n in atTop, (T.generationSize n : ℝ≥0∞) ^ ((n : ℝ)⁻¹) < μ :=
    frequently_lt_of_liminf_lt (by isBoundedDefault) hgμ
  have hr1 : μ * t⁻¹ < 1 := by
    rw [← div_eq_mul_inv]
    exact ENNReal.div_lt_of_lt_mul (by rwa [one_mul])
  have htend := ENNReal.tendsto_pow_atTop_nhds_zero_of_lt_one hr1
  have hev := htend.eventually (gt_mem_nhds ht)
  obtain ⟨n, hn, hev', hn1⟩ := (hfreq.and_eventually (hev.and (eventually_ge_atTop 1))).exists
  have hpos : (0 : ℝ) < n := by exact_mod_cast hn1
  have hTn : (T.generationSize n : ℝ≥0∞) ≤ μ ^ n := by
    have h1 : (T.generationSize n : ℝ≥0∞) =
        ((T.generationSize n : ℝ≥0∞) ^ ((n : ℝ)⁻¹)) ^ (n : ℝ) := by
      rw [← ENNReal.rpow_mul, inv_mul_cancel₀ hpos.ne', ENNReal.rpow_one]
    rw [h1, ENNReal.rpow_natCast]
    exact pow_le_pow_left' hn.le n
  have := (hlevel n hn1).trans (mul_le_mul_left hTn _)
  rw [← mul_pow] at this
  exact absurd (this.trans_lt hev') (lt_irrefl _)

/-- 2.3 (Lyons–Peres (3.4)): the branching number is the supremum of the `t > 0` admitting a flow
of positive strength bounded by `t⁻¹ ^ |x|` at every non-root vertex `x`. -/
theorem branchingNumber_eq_sSup_flow :
    branchingNumber T = sSup ((fun t : ℝ≥0 ↦ (t : ℝ≥0∞)) '' {t | ∃ θ, IsFlow T θ ∧
      0 < strength T θ ∧ ∀ x, T.IsVertex x → x ≠ [] → θ x ≤ (t ^ x.length)⁻¹}) :=
  sorry

/-- 2.4: `T` is spherically symmetric: vertices of the same length have the same number of
children. -/
def IsSphericallySymmetric : Prop :=
  ∀ u v, T.IsVertex u → T.IsVertex v → u.length = v.length → T.val u = T.val v

/-- 2.4 (Lyons–Peres, Exercise 1.2): a spherically symmetric tree has branching number equal to
its lower growth rate. -/
theorem branchingNumber_eq_lowerGrowth (hT : IsSphericallySymmetric T) :
    branchingNumber T = lowerGrowth T :=
  sorry

/-- 2.5 (Lyons–Peres, Example 1.3): the branching number is the largest branching number of the
subtrees at the children of the root (`0` for the one-vertex tree). -/
theorem branchingNumber_eq_iSup_child :
    branchingNumber T = ⨆ j ∈ Finset.Icc 1 T.rootDegree, branchingNumber (T.child j) :=
  sorry

/-- 2.6: the comb: the spine `[1, …, 1]` with two children at every spine vertex, the second child
of the spine vertex of length `n` carrying a complete binary tree of height `n`. -/
def comb : LocallyFiniteTree :=
  prune fun u ↦ if u.length ≤ 2 * (u.takeWhile (· == 1)).length then 2 else 0

/-- 2.6: the comb has branching number `1` and lower growth rate `√2`. -/
theorem branchingNumber_comb :
    branchingNumber comb = 1 ∧ lowerGrowth comb = (2 : ℝ≥0∞) ^ ((1 : ℝ) / 2) :=
  sorry

/-! ## Layer 3: Bernoulli percolation on a tree -/

/-- 3.1: Bernoulli(`p`) bond percolation on `T`: the random set of open non-root vertices, each
open with probability `p` independently (the vertex stands for the edge to its parent). -/
noncomputable def percolationLaw (p : I) : Measure (Set (List ℕ)) :=
  setBer({x : List ℕ | T.IsVertex x ∧ x ≠ []}, p)

/-- 3.1: the open cluster of the root: the vertices all of whose non-root prefixes are open. -/
def rootCluster (ω : Set (List ℕ)) : Set (List ℕ) :=
  {x | T.IsVertex x ∧ ∀ k, 1 ≤ k → k ≤ x.length → x.take k ∈ ω}

/-- 3.1: the percolation probability `θ_T(p)`: the probability that the open cluster of the root
is infinite. -/
noncomputable def percolationProb (p : I) : ℝ :=
  (percolationLaw T p).real {ω | (rootCluster T ω).Infinite}

/-- 3.1: the percolation probability is nondecreasing in `p`. -/
theorem percolationProb_mono : Monotone (percolationProb T) := by
  -- the open cluster is prefix-closed
  have hpre : ∀ ω x m, x ∈ rootCluster T ω → m ≤ x.length → x.take m ∈ rootCluster T ω := by
    intro ω x m hx hm
    refine ⟨LocallyFiniteTree.IsVertex.of_append (v := x.drop m)
      (by rw [List.take_append_drop]; exact hx.1),
      fun k hk1 hk2 => ?_⟩
    have hkm : k ≤ m := by simpa [List.length_take, hm] using hk2
    rw [List.take_take, min_eq_left hkm]
    exact hx.2 k hk1 (hkm.trans hm)
  -- an infinite cluster meets every level, and conversely
  have hlev : ∀ ω, (rootCluster T ω).Infinite ↔ ∀ n, ∃ x ∈ rootCluster T ω, x.length = n := by
    intro ω
    constructor
    · intro hinf n
      have hfin : {x | x ∈ rootCluster T ω ∧ x.length < n}.Finite := by
        refine (Set.Finite.biUnion (Set.finite_lt_nat n)
          fun m _ => T.finite_setOf_isVertex_length m).subset ?_
        intro x hx
        simp only [Set.mem_iUnion, Set.mem_ofPred_eq]
        exact ⟨x.length, hx.2, hx.1.1, rfl⟩
      obtain ⟨x, hx, hxn⟩ := (hinf.sdiff hfin).nonempty
      have hle : n ≤ x.length := by
        by_contra h
        exact hxn ⟨hx, by omega⟩
      exact ⟨x.take n, hpre ω x n hx hle, by simp [List.length_take, hle]⟩
    · intro h hfin
      obtain ⟨B, hB⟩ := (hfin.image List.length).bddAbove
      obtain ⟨x, hx, hxl⟩ := h (B + 1)
      have := hB ⟨x, hx, rfl⟩
      omega
  have hS : MeasurableSet {ω : Set (List ℕ) | (rootCluster T ω).Infinite} := by
    have hset : {ω : Set (List ℕ) | (rootCluster T ω).Infinite} =
        ⋂ n : ℕ, ⋃ x : List ℕ, {ω | x ∈ rootCluster T ω ∧ x.length = n} := by
      ext ω
      simp only [Set.mem_ofPred_eq, Set.mem_iInter, Set.mem_iUnion, hlev ω]
    rw [hset]
    refine MeasurableSet.iInter fun n => MeasurableSet.iUnion fun x => ?_
    by_cases hxn : x.length = n
    · simp only [hxn, and_true, rootCluster, Set.mem_ofPred_eq]
      exact measurableSet_setOfPred.2 <| Measurable.and measurable_const <|
        Measurable.forall fun k => Measurable.imp measurable_const <|
          Measurable.imp measurable_const (measurable_set_mem _)
    · simp [hxn]
  have hU : IsUpperSet {ω : Set (List ℕ) | (rootCluster T ω).Infinite} := by
    intro ω ω' hωω' hω
    exact Set.Infinite.mono (fun x (hx : x ∈ rootCluster T ω) =>
      (⟨hx.1, fun k h1 h2 => hωω' (hx.2 k h1 h2)⟩ : x ∈ rootCluster T ω')) hω
  intro p q hpq
  simp only [percolationProb, percolationLaw, measureReal_def]
  exact ENNReal.toReal_mono (measure_ne_top _ _)
    ((stochasticLE_setBernoulli hpq).measure_le hS hU)

/-- 3.1: the probability that the open cluster of the root reaches level `n` is nonincreasing in
`n` and tends to `θ_T(p)`. -/
theorem antitone_tendsto_reachLevel (p : I) :
    Antitone (fun n : ℕ ↦ (percolationLaw T p).real
        {ω | ∃ x ∈ rootCluster T ω, x.length = n}) ∧
      Tendsto (fun n : ℕ ↦ (percolationLaw T p).real
        {ω | ∃ x ∈ rootCluster T ω, x.length = n}) atTop (nhds (percolationProb T p)) := by
  have hpre : ∀ ω x m, x ∈ rootCluster T ω → m ≤ x.length → x.take m ∈ rootCluster T ω := by
    intro ω x m hx hm
    refine ⟨LocallyFiniteTree.IsVertex.of_append (v := x.drop m)
      (by rw [List.take_append_drop]; exact hx.1), fun k hk1 hk2 => ?_⟩
    have hkm : k ≤ m := by simpa [List.length_take, hm] using hk2
    rw [List.take_take, min_eq_left hkm]
    exact hx.2 k hk1 (hkm.trans hm)
  have hlev : ∀ ω, (rootCluster T ω).Infinite ↔ ∀ n, ∃ x ∈ rootCluster T ω, x.length = n := by
    intro ω
    constructor
    · intro hinf n
      have hfin : {x | x ∈ rootCluster T ω ∧ x.length < n}.Finite := by
        refine (Set.Finite.biUnion (Set.finite_lt_nat n)
          fun m _ => T.finite_setOf_isVertex_length m).subset ?_
        intro x hx
        simp only [Set.mem_iUnion, Set.mem_ofPred_eq]
        exact ⟨x.length, hx.2, hx.1.1, rfl⟩
      obtain ⟨x, hx, hxn⟩ := (hinf.sdiff hfin).nonempty
      have hle : n ≤ x.length := by
        by_contra h
        exact hxn ⟨hx, by omega⟩
      exact ⟨x.take n, hpre ω x n hx hle, by simp [List.length_take, hle]⟩
    · intro h hfin
      obtain ⟨B, hB⟩ := (hfin.image List.length).bddAbove
      obtain ⟨x, hx, hxl⟩ := h (B + 1)
      have := hB ⟨x, hx, rfl⟩
      omega
  let E : ℕ → Set (Set (List ℕ)) := fun n => {ω | ∃ x ∈ rootCluster T ω, x.length = n}
  have hanti : Antitone E := by
    intro m n hmn ω hω
    obtain ⟨x, hx, hxl⟩ := hω
    exact ⟨x.take m, hpre ω x m hx (hxl ▸ hmn), by simp [List.length_take, hxl, hmn]⟩
  have hmeas : ∀ n, MeasurableSet (E n) := by
    intro n
    have hset : E n = ⋃ x : List ℕ, {ω | x ∈ rootCluster T ω ∧ x.length = n} := by
      ext ω
      simp only [E, Set.mem_iUnion, Set.mem_ofPred_eq]
    rw [hset]
    refine MeasurableSet.iUnion fun x => ?_
    by_cases hxn : x.length = n
    · simp only [hxn, and_true, rootCluster, Set.mem_ofPred_eq]
      exact measurableSet_setOfPred.2 <| Measurable.and measurable_const <|
        Measurable.forall fun k => Measurable.imp measurable_const <|
          Measurable.imp measurable_const (measurable_set_mem _)
    · simp [hxn]
  have hinter : ⋂ n, E n = {ω | (rootCluster T ω).Infinite} := by
    ext ω
    simp only [E, Set.mem_iInter, Set.mem_ofPred_eq, hlev ω]
  have hprob : IsProbabilityMeasure (percolationLaw T p) := by
    rw [percolationLaw]
    infer_instance
  refine ⟨fun m n hmn => ?_, ?_⟩
  · simp only [measureReal_def]
    exact ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono (hanti hmn))
  · have h := tendsto_measure_iInter_atTop (μ := percolationLaw T p)
      (fun n => (hmeas n).nullMeasurableSet) hanti ⟨0, measure_ne_top _ _⟩
    rw [hinter] at h
    have h' := (ENNReal.tendsto_toReal (measure_ne_top _ _)).comp h
    simp only [percolationProb, measureReal_def]
    exact h'

/-- 3.2 (first-moment bound, Lyons–Peres (5.6)): `θ_T(p)` is at most every cutset sum
`∑_{x ∈ C} p ^ |x|`. -/
theorem ofReal_percolationProb_le_cutset (p : I) :
    ENNReal.ofReal (percolationProb T p) ≤
      ⨅ (C : Set (List ℕ)) (_ : IsCutset T C),
        ∑' x : C, ENNReal.ofReal p ^ (x : List ℕ).length := by
  have hpre : ∀ ω x m, x ∈ rootCluster T ω → m ≤ x.length → x.take m ∈ rootCluster T ω := by
    intro ω x m hx hm
    refine ⟨LocallyFiniteTree.IsVertex.of_append (v := x.drop m)
      (by rw [List.take_append_drop]; exact hx.1), fun k hk1 hk2 => ?_⟩
    have hkm : k ≤ m := by simpa [List.length_take, hm] using hk2
    rw [List.take_take, min_eq_left hkm]
    exact hx.2 k hk1 (hkm.trans hm)
  have hlev : ∀ ω, (rootCluster T ω).Infinite → ∀ n, ∃ x ∈ rootCluster T ω, x.length = n := by
    intro ω hinf n
    have hfin : {x | x ∈ rootCluster T ω ∧ x.length < n}.Finite := by
      refine (Set.Finite.biUnion (Set.finite_lt_nat n)
        fun m _ => T.finite_setOf_isVertex_length m).subset ?_
      intro x hx
      simp only [Set.mem_iUnion, Set.mem_ofPred_eq]
      exact ⟨x.length, hx.2, hx.1.1, rfl⟩
    obtain ⟨x, hx, hxn⟩ := (hinf.sdiff hfin).nonempty
    have hle : n ≤ x.length := by
      by_contra h
      exact hxn ⟨hx, by omega⟩
    exact ⟨x.take n, hpre ω x n hx hle, by simp [List.length_take, hle]⟩
  have hp : ENNReal.ofReal p = (toNNReal p : ℝ≥0∞) := by
    rw [ENNReal.ofReal, Real.toNNReal_of_nonneg p.2.1]; rfl
  refine le_iInf₂ fun C hC => ?_
  obtain ⟨N, hN⟩ := hC.exists_level
  simp only [percolationProb, percolationLaw, measureReal_def]
  rw [ENNReal.ofReal_toReal (measure_ne_top _ _)]
  -- every infinite cluster contains a vertex of `C`
  have hsub : {ω : Set (List ℕ) | (rootCluster T ω).Infinite} ⊆
      ⋃ x : C, {ω | (Finset.image (fun k => (x : List ℕ).take k)
        (Finset.Icc 1 (x : List ℕ).length) : Set (List ℕ)) ⊆ ω} := by
    intro ω hω
    obtain ⟨y, hy, hyl⟩ := hlev ω hω N
    obtain ⟨k, hk1, hkN, hkC⟩ := hN y hy.1 hyl
    have hx := hpre ω y k hy (hyl ▸ hkN)
    simp only [Set.mem_iUnion]
    refine ⟨⟨_, hkC⟩, ?_⟩
    intro z hz
    simp only [Finset.coe_image, Finset.coe_Icc, Set.mem_image, Set.mem_Icc] at hz
    obtain ⟨m, ⟨hm1, hm2⟩, rfl⟩ := hz
    exact hx.2 m hm1 hm2
  refine (measure_mono hsub).trans ((measure_iUnion_le _).trans (tsum_le_tsum fun x => ?_))
  have hxC := hC.1 x x.2
  have hF : (Finset.image (fun k => (x : List ℕ).take k) (Finset.Icc 1 (x : List ℕ).length) :
      Set (List ℕ)) ⊆ {x : List ℕ | T.IsVertex x ∧ x ≠ []} := by
    intro z hz
    simp only [Finset.coe_image, Finset.coe_Icc, Set.mem_image, Set.mem_Icc] at hz
    obtain ⟨m, ⟨hm1, hm2⟩, rfl⟩ := hz
    refine ⟨LocallyFiniteTree.IsVertex.of_append (v := (x : List ℕ).drop m)
      (by rw [List.take_append_drop]; exact hxC.1), fun h => ?_⟩
    have := congrArg List.length h
    have hpos := List.length_pos_iff.2 hxC.2
    rw [List.length_take, List.length_nil] at this
    omega
  have hcard : (Finset.image (fun k => (x : List ℕ).take k)
      (Finset.Icc 1 (x : List ℕ).length)).card = (x : List ℕ).length := by
    rw [Finset.card_image_of_injOn]
    · simp
    · intro a ha b hb hab
      simp only [Finset.coe_Icc, Set.mem_Icc] at ha hb
      have := congrArg List.length hab
      simp only [List.length_take] at this
      omega
  rw [setBernoulli_setOf_subset p hF, hcard, hp]

/-- 3.3 (weighted second moment): a flow `θ` of strength `s` bounded by `t⁻¹ ^ |x|` at every
non-root vertex, with `t p > 1`, gives `θ_T(p) ≥ s (t p − 1) / (s (t p − 1) + 1)`. -/
theorem le_percolationProb_of_flow (p : I) {t : ℝ} (ht : 1 < t * p) {θ : List ℕ → ℝ≥0}
    (hθ : IsFlow T θ) (hcap : ∀ x, T.IsVertex x → x ≠ [] → (θ x : ℝ) ≤ (t ^ x.length)⁻¹) :
    (strength T θ : ℝ) * (t * p - 1) / ((strength T θ : ℝ) * (t * p - 1) + 1) ≤
      percolationProb T p :=
  sorry

/-- 3.4: the critical probability `p_c(T)`: the supremum of the `p ∈ [0, 1]` with `θ_T(p) = 0`. -/
noncomputable def criticalProb : ℝ :=
  sSup (Subtype.val '' {p : I | percolationProb T p = 0})

/-- 3.4 (Lyons's theorem, Lyons–Peres Theorem 5.15): on an infinite locally finite tree,
`θ_T(p) = 0` when `p · br T < 1`, `θ_T(p) > 0` when `p · br T > 1`, and `p_c(T) = 1 / br T`. -/
theorem criticalProb_eq_inv_branchingNumber (hT : ¬T.IsFinite) :
    (∀ p : I, ENNReal.ofReal p * branchingNumber T < 1 → percolationProb T p = 0) ∧
      (∀ p : I, 1 < ENNReal.ofReal p * branchingNumber T → 0 < percolationProb T p) ∧
      ENNReal.ofReal (criticalProb T) = (branchingNumber T)⁻¹ :=
  sorry

end TauCetiRoadmap.BranchingNumberAndTreePercolation
