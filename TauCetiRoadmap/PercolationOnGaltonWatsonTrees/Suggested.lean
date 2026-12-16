import Mathlib
import TauCeti.Combinatorics.Tree.LocallyFinite
import TauCeti.Probability.Distributions.Binomial.Basic
import TauCeti.Probability.GaltonWatson.Extinction

/-!
# Percolation on Bienaymé–Galton–Watson trees: target signatures

The README is the roadmap; this file is not, and it is not an exhaustive checklist. It states the
headline theorems against the pinned APIs: trees are the pinned locally finite plane trees
`TauCeti.LocallyFiniteTree`, offspring laws are probability measures on `ℕ` with the pinned
`MeasureTheory.Measure.offspringMean` and `MeasureTheory.Measure.extinctionProb`, and percolation
configurations are Mathlib's Bernoulli random sets of words.

Every headline is statable at the pins and stated. The results of sections 1.1, 1.2 and 2.1 are
proved here, to be moved to the library with the definitions; the other thirteen theorems are
`sorry` targets.

Copied definitions. `bgwLaw` and `IsBGW` are copied verbatim from the roadmap
BienaymeGaltonWatsonTrees (sections 3.1 and 3.2), where they are declared on that roadmap's copy of
the locally finite trees; here they elaborate on the pinned type, which has the same definition.
`IsRay`, `IsCutset`, `branchingNumber`, `lowerGrowth`, `percolationLaw`, `rootCluster`,
`percolationProb` and `criticalProb` are copied verbatim from the roadmap
BranchingNumberAndTreePercolation (sections 1.1, 1.2, 2.1, 2.2, 3.1 and 3.4). Each copy is to be
replaced by the owner's declaration.
-/

noncomputable section

open TauCeti MeasureTheory ProbabilityTheory unitInterval Filter Topology TauCeti.Probability
open scoped ENNReal NNReal

namespace TauCetiRoadmap.PercolationOnGaltonWatsonTrees

section CopiedFromBienaymeGaltonWatsonTrees

/-- 3.1 of BienaymeGaltonWatsonTrees (copied verbatim, to be replaced by that declaration): the BGW
law with offspring law `ν`, the image under `prune` of independent offspring numbers of law `ν` at
all addresses. -/
def bgwLaw (ν : Measure ℕ) : Measure LocallyFiniteTree :=
  (Measure.infinitePi fun _ : List ℕ ↦ ν).map prune

/-- 3.2 of BienaymeGaltonWatsonTrees (copied verbatim, to be replaced by that declaration): `μ` has
the branching property with root offspring law `ν`. -/
def IsBGW (μ : Measure LocallyFiniteTree) (ν : Measure ℕ) : Prop :=
  μ.map LocallyFiniteTree.rootDegree = ν ∧
    ∀ k : ℕ, ν {k} ≠ 0 →
      (μ[|LocallyFiniteTree.rootDegree ⁻¹' {k}]).map
          (fun T (i : Fin k) ↦ T.child ((i : ℕ) + 1)) =
        Measure.pi fun _ : Fin k ↦ μ

end CopiedFromBienaymeGaltonWatsonTrees

section CopiedFromBranchingNumberAndTreePercolation

variable (T : LocallyFiniteTree)

/-- 1.1 of BranchingNumberAndTreePercolation (copied verbatim, to be replaced by that declaration):
a ray of `T`. -/
def IsRay (r : ℕ → List ℕ) : Prop :=
  r 0 = [] ∧ ∀ n, T.IsVertex (r (n + 1)) ∧ ∃ j, r (n + 1) = r n ++ [j]

/-- 1.2 of BranchingNumberAndTreePercolation (copied verbatim, to be replaced by that declaration):
a cutset of `T`, a set of non-root vertices that every ray meets. -/
def IsCutset (C : Set (List ℕ)) : Prop :=
  (∀ x ∈ C, T.IsVertex x ∧ x ≠ []) ∧ ∀ r, IsRay T r → ∃ n, r n ∈ C

/-- 2.1 of BranchingNumberAndTreePercolation (copied verbatim, to be replaced by that declaration):
the branching number `br T ∈ [0, ∞]`. -/
noncomputable def branchingNumber : ℝ≥0∞ :=
  sSup {t : ℝ≥0∞ |
    0 < ⨅ (C : Set (List ℕ)) (_ : IsCutset T C), ∑' x : C, t⁻¹ ^ (x : List ℕ).length}

/-- 2.2 of BranchingNumberAndTreePercolation (copied verbatim, to be replaced by that declaration):
the lower growth rate `liminf_n |T_n| ^ (1/n)` in `[0, ∞]`. -/
noncomputable def lowerGrowth : ℝ≥0∞ :=
  liminf (fun n : ℕ ↦ (T.generationSize n : ℝ≥0∞) ^ ((n : ℝ)⁻¹)) atTop

/-- 3.1 of BranchingNumberAndTreePercolation (copied verbatim, to be replaced by that declaration):
Bernoulli(`p`) bond percolation on `T`, the random set of open non-root vertices. -/
noncomputable def percolationLaw (p : I) : Measure (Set (List ℕ)) :=
  setBer({x : List ℕ | T.IsVertex x ∧ x ≠ []}, p)

/-- 3.1 of BranchingNumberAndTreePercolation (copied verbatim, to be replaced by that declaration):
the open cluster of the root. -/
def rootCluster (ω : Set (List ℕ)) : Set (List ℕ) :=
  {x | T.IsVertex x ∧ ∀ k, 1 ≤ k → k ≤ x.length → x.take k ∈ ω}

/-- 3.1 of BranchingNumberAndTreePercolation (copied verbatim, to be replaced by that declaration):
the percolation probability `θ_T(p)`. -/
noncomputable def percolationProb (p : I) : ℝ :=
  (percolationLaw T p).real {ω | (rootCluster T ω).Infinite}

/-- 3.4 of BranchingNumberAndTreePercolation (copied verbatim, to be replaced by that declaration):
the critical probability `p_c(T)`. -/
noncomputable def criticalProb : ℝ :=
  sSup (Subtype.val '' {p : I | percolationProb T p = 0})

end CopiedFromBranchingNumberAndTreePercolation

/-! ## Layer 1: the thinned offspring law -/

/-- 1.1: the binomial thinning of `ν`: the law of `Bin(L, p)` with `L` of law `ν`. -/
def thinLaw (p : I) (ν : Measure ℕ) : Measure ℕ :=
  ν.bind fun k ↦ binomial k p

/-- 1.1: the thinning of a probability measure is a probability measure. -/
instance (p : I) (ν : Measure ℕ) [IsProbabilityMeasure ν] :
    IsProbabilityMeasure (thinLaw p ν) :=
  isProbabilityMeasure_bind (measurable_of_countable _).aemeasurable
    (Filter.Eventually.of_forall fun _ ↦ inferInstance)

/-- 1.1: the mean of `Bin(n, p)` is `n p`, in `[0, ∞]`. -/
private theorem lintegral_natCast_binomial (n : ℕ) (p : I) :
    ∫⁻ k, (k : ℝ≥0∞) ∂(binomial n p) = n * ENNReal.ofReal p := by
  have h1 : ∫ k, (k : ℝ) ∂(binomial n p) = p * n := by
    have := integral_of_hasLaw_binomial (P := Bin(ℝ, n, p)) (X := id) (n := n) (p := p) (HasLaw.id)
    rw [← this, integral_map .of_discrete (by fun_prop)]
    rfl
  have h2 : ∫⁻ k, (k : ℝ≥0∞) ∂(binomial n p) = ∫⁻ k, ENNReal.ofReal (k : ℝ) ∂(binomial n p) := by
    simp
  rw [h2, ← ofReal_integral_eq_lintegral_ofReal (integrable_binomial _)
    (Filter.Eventually.of_forall fun k ↦ Nat.cast_nonneg k), h1,
    ENNReal.ofReal_mul p.2.1, ENNReal.ofReal_natCast, mul_comm]

/-- 1.1: the mean of the thinned law is `p m`, in `[0, ∞]`, for every offspring law. -/
theorem offspringMean_thinLaw (p : I) (ν : Measure ℕ) :
    (thinLaw p ν).offspringMean = ENNReal.ofReal p * ν.offspringMean := by
  rw [Measure.offspringMean_def, thinLaw,
    Measure.lintegral_bind (measurable_of_countable _).aemeasurable
      (measurable_of_countable _).aemeasurable]
  simp_rw [lintegral_natCast_binomial, Measure.offspringMean_def]
  rw [← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  congr 1; funext k; ring

/-- 1.2: on `[-1, 1]` the generating function of the thinned law is `s ↦ f(1 - p + p s)`. -/
theorem pgf_thinLaw (p : I) (ν : Measure ℕ) [IsProbabilityMeasure ν] {s : ℝ} (hs : |s| ≤ 1) :
    pgf id (thinLaw p ν) s = pgf id ν (1 - p + p * s) := by
  let κ : Kernel ℕ ℕ := Kernel.ofFunOfCountable fun k ↦ binomial k p
  have hκ : IsMarkovKernel κ := ⟨fun k ↦ by
    change IsProbabilityMeasure (binomial k p); infer_instance⟩
  have hb : thinLaw p ν = (ν ⊗ₘ κ).snd := by
    rw [Measure.snd_compProd]; rfl
  have hint : Integrable (fun x : ℕ × ℕ ↦ s ^ x.2) (ν ⊗ₘ κ) := by
    refine Integrable.of_bound (C := 1) (by fun_prop) (Filter.Eventually.of_forall fun x ↦ ?_)
    rw [Real.norm_eq_abs, abs_pow]; exact pow_le_one₀ (abs_nonneg _) hs
  rw [pgf_def, pgf_def, hb, Measure.snd, integral_map (by fun_prop) (by fun_prop)]
  simp only [id_eq]
  rw [Measure.integral_compProd hint]
  congr 1; funext k
  have := pgf_binomial k p s
  rw [pgf_def] at this
  exact this

/-! ## Layer 2: percolation on the random tree -/

/-- 2.1: the bond field: the Bernoulli(`p`) random set of non-root words, shared by all trees. -/
def bondField (p : I) : Measure (Set (List ℕ)) :=
  setBer({x : List ℕ | x ≠ []}, p)

/-- 2.1: for every tree, the probability under the bond field that the open cluster of the root is
infinite is the percolation probability `θ_T(p)`. -/
theorem percolationProb_eq_bondField (T : LocallyFiniteTree) (p : I) :
    (bondField p).real {ω | (rootCluster T ω).Infinite} = percolationProb T p := by
  set V : Set (List ℕ) := {x | T.IsVertex x ∧ x ≠ []} with hV
  set E : Set (Set (List ℕ)) := {ω | (rootCluster T ω).Infinite} with hEdef
  -- the cluster only reads the configuration on the non-root vertices
  have hclu : ∀ ω, rootCluster T (ω ∩ V) = rootCluster T ω := by
    intro ω
    ext x
    simp only [rootCluster, Set.mem_ofPred_eq, Set.mem_inter_iff]
    refine and_congr_right fun hx => forall_congr' fun k => forall_congr' fun hk1 =>
      forall_congr' fun hk2 => ?_
    have hv : x.take k ∈ V := by
      refine ⟨LocallyFiniteTree.IsVertex.of_append (v := x.drop k)
        (by rw [List.take_append_drop]; exact hx), fun h => ?_⟩
      have := congrArg List.length h
      rw [List.length_take, List.length_nil] at this
      omega
    exact and_iff_left hv
  -- the event is measurable (as in the proof of the monotonicity of `θ_T`)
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
  have hEm : MeasurableSet E := by
    have hset : E = ⋂ n : ℕ, ⋃ x : List ℕ, {ω | x ∈ rootCluster T ω ∧ x.length = n} := by
      ext ω
      simp only [hEdef, Set.mem_ofPred_eq, Set.mem_iInter, Set.mem_iUnion, hlev ω]
    rw [hset]
    refine MeasurableSet.iInter fun n => MeasurableSet.iUnion fun x => ?_
    by_cases hxn : x.length = n
    · simp only [hxn, and_true, rootCluster, Set.mem_ofPred_eq]
      exact measurableSet_setOfPred.2 <| Measurable.and measurable_const <|
        Measurable.forall fun k => Measurable.imp measurable_const <|
          Measurable.imp measurable_const (measurable_set_mem _)
    · simp [hxn]
  -- restricting the field on all non-root words to `V` gives the field of `T`
  have hr : Measurable fun ω : Set (List ℕ) => ω ∩ V :=
    measurable_set_iff.2 fun a => (measurable_set_mem a).and measurable_const
  have hVu : V ⊆ {x : List ℕ | x ≠ []} := fun x hx => hx.2
  have hg : Measurable fun (f : List ℕ → Prop) (i : List ℕ) => f i ∧ i ∈ V :=
    measurable_pi_iff.2 fun i => (measurable_pi_apply i).and measurable_const
  have hcomp : (fun ω : Set (List ℕ) => ω ∩ V) ∘ (fun f : List ℕ → Prop => {i | f i}) =
      (fun f : List ℕ → Prop => {i | f i}) ∘ fun f i => f i ∧ i ∈ V := by
    funext f
    ext i
    simp
  have hmap : (bondField p).map (fun ω => ω ∩ V) = percolationLaw T p := by
    rw [bondField, percolationLaw, setBernoulli_eq_map, setBernoulli_eq_map,
      Measure.map_map (f := fun f : List ℕ → Prop => {i | f i}) hr
        MeasurableEquiv.setOfPred.measurable, hcomp,
      ← Measure.map_map (g := fun f : List ℕ → Prop => {i | f i})
        MeasurableEquiv.setOfPred.measurable hg,
      Measure.infinitePi_map_pi (f := fun (i : List ℕ) (P : Prop) => P ∧ i ∈ V) _
        (fun i => measurable_id.and measurable_const)]
    congr 2
    funext i
    rw [map_bernoulliMeasure' (f := fun P : Prop => P ∧ i ∈ V) _ _
      (measurable_id.and measurable_const)]
    congr 1
    · exact propext ⟨fun h => h.2, fun h => ⟨hVu h, h⟩⟩
    · exact propext ⟨fun h => h.1, fun h => h.elim⟩
  have hpreE : (fun ω => ω ∩ V) ⁻¹' E = E := by
    ext ω
    simp only [Set.mem_preimage, hEdef, Set.mem_ofPred_eq, hclu]
  rw [percolationProb, ← hmap, measureReal_def, measureReal_def, Measure.map_apply hr hEm, hpreE]

open Classical in
/-- 2.2: the kept children of the word `x` of `T` for the predicate `keep`: the `i ∈ [1, d(x)]` with
`keep (x ++ [i])`, in increasing order. -/
def keptChildren (T : LocallyFiniteTree) (keep : List ℕ → Prop) (x : List ℕ) : List ℕ :=
  (List.range' 1 (T.val x)).filter fun i ↦ keep (x ++ [i])

/-- 2.2: the word of `T` that the word `u` of the kept subtree stands for: the letter `j` selects
the `j`-th kept child. -/
def keptAddress (T : LocallyFiniteTree) (keep : List ℕ → Prop) (u : List ℕ) : List ℕ :=
  u.foldl (fun x j ↦ x ++ [(keptChildren T keep x).getD (j - 1) 0]) []

/-- 2.2: the kept subtree: the vertices of `T` all of whose non-root prefixes satisfy `keep`, with
the kept children of each vertex renumbered `1, 2, …` in order. -/
def keptTree (T : LocallyFiniteTree) (keep : List ℕ → Prop) : LocallyFiniteTree :=
  prune fun u ↦ (keptChildren T keep (keptAddress T keep u)).length

/-- 2.2: the cluster tree: the open cluster of the root of `T` for the configuration `ω`, relabelled
as a plane tree. -/
def clusterTree (T : LocallyFiniteTree) (ω : Set (List ℕ)) : LocallyFiniteTree :=
  keptTree T (· ∈ ω)

/-- 2.2: under the product of the BGW law of `ν` and the bond field, the cluster tree is a BGW tree
with the thinned offspring law. -/
theorem map_clusterTree (ν : Measure ℕ) [IsProbabilityMeasure ν] (p : I) :
    ((bgwLaw ν).prod (bondField p)).map (fun Tω ↦ clusterTree Tω.1 Tω.2) =
      bgwLaw (thinLaw p ν) :=
  sorry

/-- 2.3 (Lyons–Peres (5.7)): `T ↦ θ_T(p)` is measurable and its mean under the BGW law of `ν` is
the survival probability of the thinned law. -/
theorem integral_percolationProb (ν : Measure ℕ) [IsProbabilityMeasure ν] (p : I) :
    Measurable (fun T ↦ percolationProb T p) ∧
      ∫ T, percolationProb T p ∂bgwLaw ν = 1 - (thinLaw p ν).extinctionProb :=
  sorry

/-! ## Layer 3: the critical point of a BGW tree -/

/-- 3.1: on every locally finite tree, `θ_T(p) = 1 - ∏_{j ≤ d([])} (1 - p θ_{T_j}(p))`. -/
theorem percolationProb_eq_one_sub_prod (T : LocallyFiniteTree) (p : I) :
    percolationProb T p =
      1 - ∏ j ∈ Finset.Icc 1 T.rootDegree, (1 - p * percolationProb (T.child j) p) :=
  sorry

/-- 3.2: a set of trees is inherited when it contains every finite tree and, with a tree, the
subtrees at the children of its root. -/
def IsInherited (A : Set LocallyFiniteTree) : Prop :=
  (∀ T : LocallyFiniteTree, T.IsFinite → T ∈ A) ∧
    ∀ T ∈ A, ∀ j ∈ Finset.Icc 1 T.rootDegree, T.child j ∈ A

/-- 3.2 (Lyons–Peres, Proposition 5.6): a measurable inherited set has BGW probability `q` or
`1`. -/
theorem bgwLaw_eq_extinctionProb_or_eq_one (ν : Measure ℕ) [IsProbabilityMeasure ν]
    {A : Set LocallyFiniteTree} (hA : MeasurableSet A) (hinh : IsInherited A) :
    bgwLaw ν A = ENNReal.ofReal ν.extinctionProb ∨ bgwLaw ν A = 1 :=
  sorry

/-- 3.3: unless `ν = δ_1`, almost surely `θ_T(p) = 0` for every `p` with `p m ≤ 1` at once. -/
theorem ae_percolationProb_eq_zero (ν : Measure ℕ) [IsProbabilityMeasure ν] (h1 : ν {1} ≠ 1) :
    ∀ᵐ T ∂bgwLaw ν, ∀ p : I, ENNReal.ofReal p * ν.offspringMean ≤ 1 →
      percolationProb T p = 0 :=
  sorry

/-- 3.4 (Lyons–Peres, Proposition 5.9): almost surely on survival, `θ_T(p) > 0` for every `p` with
`p m > 1` at once, and `p_c(T) = 1/m`. -/
theorem ae_criticalProb_eq_inv_offspringMean (ν : Measure ℕ) [IsProbabilityMeasure ν] :
    ∀ᵐ T ∂bgwLaw ν, ¬T.IsFinite →
      (∀ p : I, 1 < ENNReal.ofReal p * ν.offspringMean → 0 < percolationProb T p) ∧
        ENNReal.ofReal (criticalProb T) = ν.offspringMean⁻¹ :=
  sorry

/-- 3.5: unless `ν = δ_1`, almost surely there is no percolation at `p_c(T)`. -/
theorem ae_percolationProb_criticalProb (ν : Measure ℕ) [IsProbabilityMeasure ν]
    (h1 : ν {1} ≠ 1) :
    ∀ᵐ T ∂bgwLaw ν, ∀ p : I, (p : ℝ) = criticalProb T → percolationProb T p = 0 :=
  sorry

/-- 3.6 (Lyons–Peres, Corollary 5.10): almost surely on survival, `br T = m`. -/
theorem ae_branchingNumber_eq (ν : Measure ℕ) [IsProbabilityMeasure ν] :
    ∀ᵐ T ∂bgwLaw ν, ¬T.IsFinite → branchingNumber T = ν.offspringMean :=
  sorry

/-! ## Layer 4: the growth of the generations -/

/-- 4.1: almost surely `limsup_n |T_n| ^ (1/n) ≤ m`. -/
theorem ae_limsup_generationSize_le (ν : Measure ℕ) [IsProbabilityMeasure ν] :
    ∀ᵐ T ∂bgwLaw ν,
      limsup (fun n : ℕ ↦ (T.generationSize n : ℝ≥0∞) ^ ((n : ℝ)⁻¹)) atTop ≤ ν.offspringMean :=
  sorry

/-- 4.2 (Lyons–Peres, Exercise 5.4): almost surely on survival, `|T_n| ^ (1/n) → m` and the lower
growth rate is `m`. -/
theorem ae_tendsto_generationSize (ν : Measure ℕ) [IsProbabilityMeasure ν] :
    ∀ᵐ T ∂bgwLaw ν, ¬T.IsFinite →
      Tendsto (fun n : ℕ ↦ (T.generationSize n : ℝ≥0∞) ^ ((n : ℝ)⁻¹)) atTop
        (𝓝 ν.offspringMean) ∧ lowerGrowth T = ν.offspringMean :=
  sorry

/-! ## Layer 5: surviving trees -/

/-- 5.1: the reduced tree: the vertices of `T` with infinitely many descendants (the root always
kept), relabelled as a plane tree. -/
def reducedTree (T : LocallyFiniteTree) : LocallyFiniteTree :=
  keptTree T fun x ↦ {y : List ℕ | T.IsVertex (x ++ y)}.Infinite

/-- 5.1 (Lyons–Peres, Proposition 5.28 (iii)): with `L` the root degree and `L*` the number of
children with an infinite line of descent, `E[s ^ (L - L*) t ^ L*] = f(q s + (1 - q) t)`. -/
theorem integral_reducedTree_rootDegree (ν : Measure ℕ) [IsProbabilityMeasure ν] {s t : ℝ}
    (hs : |s| ≤ 1) (ht : |t| ≤ 1) :
    ∫ T, s ^ (T.rootDegree - (reducedTree T).rootDegree) * t ^ (reducedTree T).rootDegree
        ∂bgwLaw ν =
      pgf id ν (ν.extinctionProb * s + (1 - ν.extinctionProb) * t) :=
  sorry

/-- 5.2: the offspring law of the reduced tree: the thinning of `ν` with parameter `1 - q`,
conditioned to be positive (the zero measure when `q = 1`). -/
def reducedLaw (ν : Measure ℕ) [IsProbabilityMeasure ν] : Measure ℕ :=
  (thinLaw (σ ⟨ν.extinctionProb, Measure.extinctionProb_nonneg, Measure.extinctionProb_le_one⟩)
    ν)[|{0}ᶜ]

/-- 5.2 (Lyons–Peres, Proposition 5.28 (i)): if `q < 1`, given survival, the reduced tree is a BGW
tree with offspring law `reducedLaw ν`. -/
theorem map_reducedTree (ν : Measure ℕ) [IsProbabilityMeasure ν] (hq : ν.extinctionProb < 1) :
    ((bgwLaw ν)[|{T | ¬T.IsFinite}]).map reducedTree = bgwLaw (reducedLaw ν) :=
  sorry

/-- 5.3: `T` has a `d`-ary subtree at the root: some set of vertices contains the root and each of
its elements has at least `d` children in it. -/
def HasRootedArySubtree (d : ℕ) (T : LocallyFiniteTree) : Prop :=
  ∃ S : Set (List ℕ), [] ∈ S ∧ ∀ x ∈ S, T.IsVertex x ∧
    d ≤ {j | j ∈ Finset.Icc 1 (T.val x) ∧ x ++ [j] ∈ S}.ncard

/-- 5.3 (Lyons–Peres, Theorem 5.29): the probability of having no `d`-ary subtree at the root is the
least `s ∈ [0, 1]` with `P(Bin(L, 1 - s) < d) = s`, `L` of law `ν`. -/
theorem isLeast_bgwLaw_hasRootedArySubtree (ν : Measure ℕ) [IsProbabilityMeasure ν] (d : ℕ) :
    IsLeast (Subtype.val '' {s : I | (thinLaw (σ s) ν).real (Set.Iio d) = s})
      (1 - (bgwLaw ν).real {T | HasRootedArySubtree d T}) :=
  sorry

end TauCetiRoadmap.PercolationOnGaltonWatsonTrees
