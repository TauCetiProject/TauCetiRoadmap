import Mathlib
import TauCeti.Topology.PathSpace.Moore
import TauCeti.Probability.RandomField.GaussianField.Basic
import TauCeti.Probability.Process.Kolmogorov.Basic
import TauCeti.Probability.Process.Kolmogorov.Chentsov
import TauCeti.Probability.Process.PathLaw.Continuous
import TauCetiRoadmap.ContinuumRandomTrees.Suggested
import TauCetiRoadmap.PlanarMaps.Suggested

/-!
# The normalized Brownian snake and spatial trees

**This file is not the roadmap.** The README gives the definitive statements and routes.
Theorems with `sorry` are targets. The two roadmap imports keep the same coded trees,
excursion law, interpolation, labelled trees, map classes and CVS predicate throughout.
These interfaces are prototypes. Individual Tau Ceti imports provide the implemented APIs.
The proof of continuity in `distanceTrace` uses the supplier's projection theorem, and
`reroot` also uses the continuity proof in the supplier's cyclic shift.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Filter Topology
open scoped ENNReal NNReal BoundedContinuousFunction unitInterval
open TauCeti (MoorePath)
open TauCetiRoadmap.ContinuumRandomTrees

namespace TauCetiRoadmap.BrownianSnake

/-! ## Layer 1. Stopped paths, codes and reconstruction -/

/-- §1.1. The lifetime difference plus the uniform distance after constant extension. -/
def stoppedDist (p q : MoorePath ℝ) : ℝ :=
  dist p.length q.length + ⨆ a : ℝ≥0, dist (p a) (q a)

/-- §1.1. The stopped-path distance is a complete metric for the existing Moore topology. -/
theorem exists_complete_metric_stoppedDist :
    ∃ m : MetricSpace (MoorePath ℝ),
      m.toUniformSpace.toTopologicalSpace = MoorePath.instTopologicalSpace ∧
      @CompleteSpace (MoorePath ℝ) m.toUniformSpace ∧
      ∀ p q : MoorePath ℝ, @dist _ m.toDist p q = stoppedDist p q :=
  sorry

/-- §1.1. The stopping condition cuts out a closed subspace of the length and path product. -/
theorem isClosedEmbedding_stoppedPath :
    Topology.IsClosedEmbedding (fun p : MoorePath ℝ ↦ (p.length, p.toContinuousMap)) :=
  sorry

/-- §1.1. Polishness follows from the closed embedding of stopped paths. -/
theorem polishSpace_stoppedPath : PolishSpace (MoorePath ℝ) :=
  isClosedEmbedding_stoppedPath.polishSpace

/-- §1.1. Equip the existing real Moore paths with their Borel measurable space. -/
instance : MeasurableSpace (MoorePath ℝ) := borel (MoorePath ℝ)

/-- §1.1. The measurable structure on real Moore paths is Borel by definition. -/
instance : BorelSpace (MoorePath ℝ) := ⟨rfl⟩

/-- §1.1. On a compact exploration interval, convergence in the existing topology
is uniform convergence in the stopped-path metric. -/
theorem tendsto_iff_uniform_stoppedDist {α : Type*} {l : Filter α}
    {W : α → C(I, MoorePath ℝ)} {w : C(I, MoorePath ℝ)} :
    Tendsto W l (𝓝 w) ↔ Tendsto (fun i ↦ ⨆ s : I, stoppedDist (W i s) (w s)) l (𝓝 0) := by
  obtain ⟨m, hm, _, hd⟩ := exists_complete_metric_stoppedDist
  let : MetricSpace (MoorePath ℝ) :=
    @MetricSpace.replaceTopology _ MoorePath.instTopologicalSpace m hm.symm
  have he : ∀ p q : MoorePath ℝ, dist p q = stoppedDist p q := hd
  rw [tendsto_iff_dist_tendsto_zero]
  simp only [ContinuousMap.dist_eq_iSup, he]

/-- §1.2. The lifetime is nonnegative and zero at both ends of the observation interval. -/
def GoodContour (g : C(I, ℝ)) : Prop :=
  (∀ s : I, 0 ≤ g s) ∧ g 0 = 0 ∧ g 1 = 0

/-- §1.2. All visits to the same tree vertex carry the same label. -/
def Compatible (g z : C(I, ℝ)) : Prop :=
  ∀ s t : I, codingDist g s t = 0 → z s = z t

/-- §1.2. Lifetime and tip codes inherit the subspace topology of uniform convergence. -/
abbrev SnakeCode :=
  {p : C(I, ℝ) × C(I, ℝ) // GoodContour p.1 ∧ Compatible p.1 p.2}

/-- §1.2. The contour constraints are closed under uniform convergence. -/
theorem isClosed_goodContour : IsClosed {g : C(I, ℝ) | GoodContour g} := by
  have h : IsClosed {g : C(I, ℝ) | ∀ s : I, 0 ≤ g s} := by
    rw [Set.ofPred_forall]
    exact isClosed_iInter fun s ↦ isClosed_le continuous_const (continuous_eval_const s)
  exact h.inter ((isClosed_eq (continuous_eval_const (0 : I)) continuous_const).inter
    (isClosed_eq (continuous_eval_const (1 : I)) continuous_const))

/-- §1.2. Compatibility is a countable intersection of open conditions on the pair. -/
theorem isGδ_compatible :
    IsGδ {p : C(I, ℝ) × C(I, ℝ) | Compatible p.1 p.2} :=
  sorry

/-- §1.2. In particular the domain of the reconstruction is Borel. -/
theorem isGδ_snakeCode :
    IsGδ {p : C(I, ℝ) × C(I, ℝ) | GoodContour p.1 ∧ Compatible p.1 p.2} :=
  (isClosed_goodContour.isGδ.preimage continuous_fst).inter isGδ_compatible

/-- §1.2. The space of admissible codes is Polish in its subspace topology. -/
theorem polishSpace_snakeCode : PolishSpace SnakeCode :=
  isGδ_snakeCode.polishSpace

/-- §1.2. Compatible labels descend uniquely to a continuous function on the coded tree. -/
theorem Compatible.existsUnique_label {g z : C(I, ℝ)} (hz : Compatible g z) :
    ∃! f : C(CodedTree g, ℝ), ∀ s : I, f (CodedTree.proj g s) = z s :=
  sorry

/-- §1.3. Lifetimes of the stopped paths in a continuous family. -/
def lifetimeTrace (w : C(I, MoorePath ℝ)) : C(I, ℝ) :=
  ⟨fun s ↦ ((w s).length : ℝ), by fun_prop⟩

/-- §1.3. Positions at the tips of the stopped paths. -/
def tipTrace (w : C(I, MoorePath ℝ)) : C(I, ℝ) :=
  ⟨fun s ↦ (w s).target, by fun_prop⟩

/-- §1.3. A history starts and ends at lifetime zero. Every pair of paths agrees
through the minimum intervening lifetime. -/
def IsHistory (w : C(I, MoorePath ℝ)) : Prop :=
  (w 0).length = 0 ∧ (w 1).length = 0 ∧
    ∀ (s t : I) (a : ℝ≥0), (a : ℝ) ≤ codingMin (lifetimeTrace w) s t → w s a = w t a

/-- §1.3. Histories have the subspace topology on continuous families of Moore paths. -/
abbrev History := {w : C(I, MoorePath ℝ) // IsHistory w}

/-- §1.3. The snake property and endpoint conditions persist under limits. -/
theorem isClosed_isHistory : IsClosed {w : C(I, MoorePath ℝ) | IsHistory w} :=
  sorry

/-- §1.3. Read the lifetime and tip of a history on the fixed time interval. -/
def historyCode (w : History) : C(I, ℝ) × C(I, ℝ) :=
  (lifetimeTrace w.val, tipTrace w.val)

/-- §1.3. For an ancestral height, the last time at this height before or at the visit. -/
def lastVisit (g : C(I, ℝ)) (s : I) (a : ℝ≥0) : I :=
  sSup {u : I | u ≤ s ∧ g u = (a : ℝ)}

/-- §1.3. Every ancestral height is reached, including the endpoints of the branch. -/
theorem GoodContour.isGreatest_lastVisit {g : C(I, ℝ)} (hg : GoodContour g)
    (s : I) (a : ℝ≥0) (ha : (a : ℝ) ≤ g s) :
    IsGreatest {u : I | u ≤ s ∧ g u = (a : ℝ)} (lastVisit g s a) :=
  sorry

/-- §1.3. Reconstruction reads ancestral labels at last visits. Its inverse reads
lifetimes and tips. Heights beyond the lifetime follow by the Moore stopping rule. -/
def IsReconstruction (e : SnakeCode ≃ₜ History) : Prop :=
  (∀ w : History, (e.symm w).val = historyCode w) ∧
    ∀ (p : SnakeCode) (s : I) (a : ℝ≥0), (a : ℝ) ≤ p.val.1 s →
      (e p).val s a = p.val.2 (lastVisit p.val.1 s a)

/-- §1.3. Continuous reconstruction from the pair of lifetime and tip paths. -/
theorem exists_reconstruction :
    ∃ e : SnakeCode ≃ₜ History, IsReconstruction e :=
  sorry

/-- §1.3. Polishness transports along the inverse homeomorphism. -/
theorem polishSpace_history : PolishSpace History := by
  obtain ⟨e, _⟩ := exists_reconstruction
  have : PolishSpace SnakeCode := polishSpace_snakeCode
  exact e.symm.isClosedEmbedding.polishSpace

/-! ## Layer 2. Brownian labels conditional on the lifetime -/

/-- §2.1. The domain on which the Gaussian label kernel is prescribed. -/
def Admissible (g : C(I, ℝ)) : Prop :=
  GoodContour g ∧ ∃ γ C : ℝ≥0, 0 < γ ∧ HolderWith C γ g

/-- §2.1. The kernel can be extended measurably off its natural domain. -/
theorem measurableSet_admissible : MeasurableSet {g : C(I, ℝ) | Admissible g} :=
  sorry

/-- §2.1. The coding minimum defines a positive semidefinite covariance matrix. -/
theorem codingMin_posSemidef {g : C(I, ℝ)} (hg : ∀ t : I, 0 ≤ g t) :
    (Matrix.of (codingMin g)).PosSemidef :=
  sorry

/-- §2.2. The centered Gaussian law with covariance given by common ancestral height. -/
def IsLabelLaw (g : C(I, ℝ)) (P : Measure C(I, ℝ)) : Prop :=
  IsGaussianProcess (fun (t : I) (z : C(I, ℝ)) ↦ z t) P ∧
    (∀ t : I, ∫ z, z t ∂P = 0) ∧
    ∀ s t : I, cov[fun z ↦ z s, fun z ↦ z t; P] = codingMin g s t

/-- §2.2. The Gaussian kernel has a fixed value at each inadmissible input. -/
def IsLabelKernel (K : Kernel C(I, ℝ) C(I, ℝ)) : Prop :=
  IsMarkovKernel K ∧ (∀ g, Admissible g → IsLabelLaw g (K g)) ∧
    ∀ g, ¬ Admissible g → K g = Measure.dirac 0

/-- §2.2. Uniqueness for every admissible deterministic lifetime. -/
theorem existsUnique_labelLaw {g : C(I, ℝ)} (hg : Admissible g) :
    ∃! P : Measure C(I, ℝ), IsLabelLaw g P :=
  sorry

/-- §2.2. Existence and pointwise uniqueness of the measurable family. -/
theorem existsUnique_labelKernel : ∃! K, IsLabelKernel K :=
  sorry

/-- §2.3. All subcritical Hölder estimates for the descended label in tree distance. -/
def TreeRegular (g z : C(I, ℝ)) : Prop :=
  ∀ β : ℝ≥0, 0 < β → β < 1 / 2 → ∃ C : ℝ≥0, ∀ s t : I,
    |z s - z t| ≤ (C : ℝ) * (codingDist g s t) ^ (β : ℝ)

/-- §2.3. Zero variance gives simultaneous compatibility whenever a label law exists. -/
theorem IsLabelLaw.ae_compatible {g : C(I, ℝ)} {P : Measure C(I, ℝ)}
    (hP : IsLabelLaw g P) : ∀ᵐ z ∂P, Compatible g z :=
  sorry

/-- §2.3. A single event controls the root, all fibres and all pairs of vertices. -/
theorem IsLabelLaw.ae_regular {g : C(I, ℝ)} {P : Measure C(I, ℝ)}
    (hP : IsLabelLaw g P) (hg : Admissible g) :
    ∀ᵐ z ∂P, z 0 = 0 ∧ Compatible g z ∧ TreeRegular g z :=
  sorry

/-- §2.3. Label increments along segments meeting pairwise in at most one point are
independent Brownian increments, including zero-length segments. -/
theorem IsLabelLaw.branch_increments {g : C(I, ℝ)} {P : Measure C(I, ℝ)}
    (hP : IsLabelLaw g P) (hg : GoodContour g) (d : ℕ) (s t : Fin d → I)
    (h : Pairwise fun i j ↦
      (treeSegment (CodedTree.proj g (s i)) (CodedTree.proj g (t i)) ∩
       treeSegment (CodedTree.proj g (s j)) (CodedTree.proj g (t j))).Subsingleton) :
    iIndepFun (fun i (z : C(I, ℝ)) ↦ z (t i) - z (s i)) P ∧
      ∀ i, P.map (fun z ↦ z (t i) - z (s i)) = gaussianReal 0 (codingDist g (s i) (t i)).toNNReal :=
  sorry

/-- §2.3. Fixed compact sets of visits with disjoint tree images have distinct minima. -/
theorem IsLabelLaw.ae_distinct_minima {g : C(I, ℝ)} {P : Measure C(I, ℝ)}
    (hP : IsLabelLaw g P) {A B : Set I} (hA : IsCompact A) (ha : A.Nonempty)
    (hB : IsCompact B) (hb : B.Nonempty)
    (hsep : ∀ s ∈ A, ∀ t ∈ B, 0 < codingDist g s t) :
    ∀ᵐ z : C(I, ℝ) ∂P, sInf (z '' A) ≠ sInf (z '' B) :=
  sorry

/-- §2.3. All minimizing visits represent the same vertex. Multiple visits are allowed. -/
theorem IsLabelLaw.ae_minimizers_same_vertex {g : C(I, ℝ)} {P : Measure C(I, ℝ)}
    (hP : IsLabelLaw g P) :
    ∀ᵐ z ∂P, ∀ s t : I, (∀ u, z s ≤ z u) → (∀ u, z t ≤ z u) → codingDist g s t = 0 :=
  sorry

/-- §2.4. Position on a stopped ancestral path, extended constantly above its lifetime. -/
def ancestralValue (g z : C(I, ℝ)) (t : I) (a : ℝ≥0) : ℝ :=
  z (lastVisit g t (min a (g t).toNNReal))

/-- §2.4. The last-visit formula evaluates a history even above its lifetime. -/
theorem IsReconstruction.apply_eq_ancestralValue {e : SnakeCode ≃ₜ History}
    (he : IsReconstruction e) (w : History) (s : I) (a : ℝ≥0) :
    w.val s a = ancestralValue (lifetimeTrace w.val) (tipTrace w.val) s a := by
  have h := he.2 (e.symm w) s (min a (w.val s).length)
  rw [e.apply_symm_apply, he.1] at h
  have hle : ((min a (w.val s).length : ℝ≥0) : ℝ) ≤ (historyCode w).1 s :=
    min_le_right a (w.val s).length
  unfold ancestralValue
  change _ = tipTrace w.val (lastVisit (lifetimeTrace w.val) s
    (min a (((w.val s).length : ℝ).toNNReal)))
  rw [Real.toNNReal_coe, ← MoorePath.apply_min_length (w.val s) a]
  exact h hle

/-- §2.4. The displacement on the part of the path grown between visits `s` and `t`. -/
def regrowth (g : C(I, ℝ)) (s t : I) (a : ℝ≥0) (z : C(I, ℝ)) : ℝ :=
  let m := (codingMin g s t).toNNReal
  ancestralValue g z t (m + a) - ancestralValue g z t m

/-- §2.4. Given the lifetime function, the new piece is Brownian motion stopped at its
length and independent of all labels observed up to the earlier visit. -/
theorem IsLabelLaw.regrowth {g : C(I, ℝ)} {P : Measure C(I, ℝ)}
    (hP : IsLabelLaw g P) (hg : GoodContour g) {s t : I} (hst : s ≤ t) :
    let X := regrowth g s t
    IsGaussianProcess X P ∧ (∀ a, ∫ z, X a z ∂P = 0) ∧
      (∀ a b : ℝ≥0, cov[X a, X b; P] =
        min (min (a : ℝ) (b : ℝ)) (g t - codingMin g s t)) ∧
      IndepFun (fun (z : C(I, ℝ)) (r : Set.Iic s) ↦ z r.val) (fun z a ↦ X a z) P :=
  sorry

/-- §2.5. Freeze exploration at `u`. The terminal lifetime can be positive. -/
def stopHistory (u : I) (w : History) : C(I, MoorePath ℝ) :=
  w.val.comp ⟨fun s ↦ min s u, by fun_prop⟩

/-- §2.5. Restriction is continuous into the ambient space of path families. -/
theorem continuous_stopHistory (u : I) : Continuous (stopHistory u) :=
  (ContinuousMap.continuous_precomp _).comp continuous_subtypeVal

/-- §2.5. Reconstruction up to a fixed time uses only the code up to that time. -/
theorem IsReconstruction.stopHistory_eq {e : SnakeCode ≃ₜ History} (he : IsReconstruction e)
    {p q : SnakeCode} {u : I} (hg : Set.EqOn p.val.1 q.val.1 (Set.Iic u))
    (hz : Set.EqOn p.val.2 q.val.2 (Set.Iic u)) :
    stopHistory u (e p) = stopHistory u (e q) :=
  sorry

/-- §2.5. A kernel of whole histories with the prescribed lifetime and tip law.
Its values at inadmissible lifetimes are immaterial. -/
def IsHistoryKernel (K : Kernel C(I, ℝ) C(I, ℝ)) (L : Kernel C(I, ℝ) History) : Prop :=
  IsMarkovKernel L ∧ ∀ g, Admissible g →
    (∀ᵐ w ∂L g, lifetimeTrace w.val = g) ∧ (L g).map (fun w ↦ tipTrace w.val) = K g

/-- §2.5. The label kernel lifts measurably to whole histories. -/
theorem IsLabelKernel.exists_historyKernel {K : Kernel C(I, ℝ) C(I, ℝ)}
    (hK : IsLabelKernel K) : ∃ L, IsHistoryKernel K L :=
  sorry

/-- §2.5. Any two admissible extensions of a lifetime prefix give the same stopped tip law. -/
theorem IsLabelKernel.map_stopAt {K : Kernel C(I, ℝ) C(I, ℝ)} (hK : IsLabelKernel K)
    {g h : C(I, ℝ)} (hg : Admissible g) (hh : Admissible h)
    {u : I} (heq : Set.EqOn g h (Set.Iic u)) :
    (K g).map (stopAt u) = (K h).map (stopAt u) :=
  sorry

/-- §2.5. The conditional law of the whole past depends only on the lifetime prefix. -/
theorem IsHistoryKernel.map_stopHistory {K : Kernel C(I, ℝ) C(I, ℝ)}
    {L : Kernel C(I, ℝ) History} (hL : IsHistoryKernel K L) (hK : IsLabelKernel K)
    {g h : C(I, ℝ)} (hg : Admissible g) (hh : Admissible h)
    {u : I} (heq : Set.EqOn g h (Set.Iic u)) :
    (L g).map (stopHistory u) = (L h).map (stopHistory u) :=
  sorry

/-! ## Layer 3. The normalized Brownian snake -/

/-- §3.1. The joint law of the duration-one excursion and the real head, starting at zero. -/
def IsSnakeLaw (μ : Measure (C(I, ℝ) × C(I, ℝ))) : Prop :=
  ∃ (ν : Measure C(I, ℝ)) (K : Kernel C(I, ℝ) C(I, ℝ)),
    IsNormalizedExcursion id ν ∧ IsLabelKernel K ∧ μ = ν ⊗ₘ K

/-- §3.1. The pair law is uniquely determined by the two prescriptions. -/
theorem existsUnique_snakeLaw : ∃! μ, IsSnakeLaw μ :=
  sorry

/-- §3.1. The normalized law is supported on reconstructible codes, with the time and
tree Hölder bounds in the excursion normalization. -/
theorem IsSnakeLaw.regularity {μ : Measure (C(I, ℝ) × C(I, ℝ))} (hμ : IsSnakeLaw μ) :
    IsProbabilityMeasure μ ∧ ∀ᵐ p ∂μ, Admissible p.1 ∧ p.2 0 = 0 ∧ Compatible p.1 p.2 ∧
      TreeRegular p.1 p.2 ∧
      (∀ α : ℝ≥0, 0 < α → α < 1 / 2 → ∃ C : ℝ≥0, HolderWith C α p.1) ∧
      (∀ β : ℝ≥0, 0 < β → β < 1 / 4 → ∃ C : ℝ≥0, HolderWith C β p.2) :=
  sorry

/-- §3.1. The law of the full stopped paths is determined by the pair. -/
theorem IsSnakeLaw.existsUnique_history {μ : Measure (C(I, ℝ) × C(I, ℝ))} (hμ : IsSnakeLaw μ) :
    ∃! ν : Measure History, ν.map historyCode = μ :=
  sorry

/-- §3.2. Distance from the new root as a function of the old visit time. -/
def distanceTrace (g : C(I, ℝ)) (u : I) : C(I, ℝ) :=
  ⟨codingDist g u, by
    change Continuous (fun t ↦ dist (CodedTree.proj g u) (CodedTree.proj g t))
    exact continuous_const.dist (continuous_codedTreeProj g)⟩

/-- §3.2. Move the root to time `u`, rotate contour order and recenter the labels.
The drift correction in `cyclicShift` vanishes on the two loops used for a snake code. -/
def reroot (u : I) (p : C(I, ℝ) × C(I, ℝ)) : C(I, ℝ) × C(I, ℝ) :=
  (cyclicShift (distanceTrace p.1 u) u, cyclicShift p.2 u)

/-- §3.2. The rerooting operation is continuous jointly in the time and both paths. -/
theorem continuous_reroot : Continuous (Function.uncurry reroot) :=
  sorry

/-- §3.2. Moving the root preserves the code conditions and centers the new labels. -/
theorem reroot_mem (u : I) (p : SnakeCode) :
    GoodContour (reroot u p.val).1 ∧ Compatible (reroot u p.val).1 (reroot u p.val).2 ∧
      (reroot u p.val).2 0 = 0 :=
  sorry

/-- §3.2. Successive changes of root add the contour times modulo one. -/
theorem reroot_reroot (u v : I) (p : SnakeCode) :
    reroot v (reroot u p.val) =
      reroot (Set.projIcc 0 1 zero_le_one (Int.fract ((u : ℝ) + v))) p.val :=
  sorry

/-- §3.2. Either endpoint acts by subtracting the original root label. -/
theorem reroot_endpoints (p : SnakeCode) :
    reroot 1 p.val = reroot 0 p.val ∧
    reroot 0 p.val = (p.val.1, p.val.2 - ContinuousMap.const I (p.val.2 0)) :=
  sorry

/-- §3.2. The reverse rotation restores the original code when it starts at zero. -/
theorem reroot_inverse (u : I) (p : SnakeCode) (hp : p.val.2 0 = 0) :
    reroot (unitInterval.symm u) (reroot u p.val) = p.val := by
  rw [reroot_reroot, show (u : ℝ) + (unitInterval.symm u : ℝ) = 1 from
    add_sub_cancel _ _, Int.fract_one, Set.projIcc_left]
  change reroot 0 p.val = p.val
  rw [(reroot_endpoints p).2, hp]
  exact Prod.ext rfl (ContinuousMap.ext fun _ ↦ sub_zero _)

/-- §3.2. Rerooting transports each conditional label law to the appropriate new law. -/
theorem IsLabelLaw.reroot {P : Measure C(I, ℝ)} {g : C(I, ℝ)}
    (hP : IsLabelLaw g P) (hg : Admissible g) (u : I) :
    Admissible (cyclicShift (distanceTrace g u) u) ∧
      IsLabelLaw (cyclicShift (distanceTrace g u) u) (P.map (fun z ↦ cyclicShift z u)) :=
  sorry

/-- §3.2. Reverse both coordinates in time. -/
def reverseCode (p : C(I, ℝ) × C(I, ℝ)) : C(I, ℝ) × C(I, ℝ) :=
  (p.1.comp unitInterval.symmHomeomorph.toContinuousMap,
   p.2.comp unitInterval.symmHomeomorph.toContinuousMap)

/-- §3.2. Time reversal preserves the pair law. -/
theorem IsSnakeLaw.map_reverseCode {μ : Measure (C(I, ℝ) × C(I, ℝ))} (hμ : IsSnakeLaw μ) :
    μ.map reverseCode = μ :=
  sorry

/-- §3.3. Occupation over the full unit time interval. -/
def occupation (z : C(I, ℝ)) : ProbabilityMeasure ℝ :=
  ⟨(volume : Measure I).map z, inferInstance⟩

/-- §3.3. Translate the head to have minimum zero for the map distance profile. -/
def centerAtMin (z : C(I, ℝ)) : C(I, ℝ) :=
  z - ContinuousMap.const I (sInf (Set.range z))

/-- §3.3. Occupation depends continuously on the path in the weak topology. -/
theorem continuous_occupation : Continuous occupation :=
  sorry

/-- §3.3. Occupation gives positive mass to every neighborhood of each visited value. -/
theorem support_occupation (z : C(I, ℝ)) :
    (occupation z : Measure ℝ).support = Set.Icc (sInf (Set.range z)) (sSup (Set.range z)) :=
  sorry

/-- §3.3. Mean of integrated super-Brownian excursion in the normalization of the coding tree. -/
theorem IsSnakeLaw.mean_occupation {μ : Measure (C(I, ℝ) × C(I, ℝ))} (hμ : IsSnakeLaw μ)
    (f : ℝ →ᵇ ℝ) :
    (∫ p, (∫ x, f x ∂(occupation p.2 : Measure ℝ)) ∂μ) =
      ∫ h in Set.Ioi (0 : ℝ), 4 * h * Real.exp (-2 * h ^ 2) *
        (∫ x, f x ∂gaussianReal 0 h.toNNReal) :=
  sorry

/-! ## Layer 4: discrete spatial trees -/

open TauCetiRoadmap.PlanarMaps
open TauCetiRoadmap.BienaymeGaltonWatsonTrees

/-- §4.1. Labels read in contour order, interpolated over the two traversals of each edge. -/
def labelContour {n : ℕ} (x : LabelledTree n) : C(I, ℝ) :=
  interpolate (2 * n) fun i ↦ (x.1.2 (contourAddr x.1.1 i) : ℝ)

/-- §4.1. The factor converting labels to the normalization of Brownian motion on the tree
coded by the excursion. At zero edges this is zero. -/
def labelScale (n : ℕ) : ℝ := (9 / (8 * (n : ℝ))) ^ (1 / 4 : ℝ)

/-- §4.1. Jointly scaled contour and label paths on the unit interval. -/
def scaledContours {n : ℕ} (x : LabelledTree n) : C(I, ℝ) × C(I, ℝ) :=
  ((Real.sqrt (2 * (n : ℝ)))⁻¹ • x.1.1.contourFunction, labelScale n • labelContour x)

/-- §4.1. Reading a label at any grid point, including the final return to the root. -/
theorem labelContour_grid {n : ℕ} (x : LabelledTree n) (i : ℕ) (s : I)
    (hs : 2 * (n : ℝ) * (s : ℝ) = i) :
    labelContour x s = (x.1.2 (contourAddr x.1.1 i) : ℝ) :=
  sorry

/-- §4.1. The pair of paths determines the entire rooted labelled plane tree. -/
theorem scaledContours_injective (n : ℕ) : Function.Injective (@scaledContours n) :=
  sorry

/-- §4.1. The minimum over two arbitrary visits gives the common ancestral depth. -/
theorem contourAddr_codingDist {n : ℕ} (x : LabelledTree n) (i j : ℕ) (s t : I)
    (hs : 2 * (n : ℝ) * (s : ℝ) = i) (ht : 2 * (n : ℝ) * (t : ℝ) = j) :
    codingDist x.1.1.contourFunction s t =
      (addressDist (contourAddr x.1.1 i) (contourAddr x.1.1 j) : ℝ) :=
  sorry

/-- §4.1. Labels agree on all fibres, also at interior points of the traversed edges. -/
theorem scaledContours_mem {n : ℕ} (x : LabelledTree n) :
    GoodContour (scaledContours x).1 ∧ Compatible (scaledContours x).1 (scaledContours x).2 :=
  sorry

/-- §4.2. Time of a corner on the unit interval, omitting the duplicate terminal visit. -/
def cornerTime {n : ℕ} (k : Fin (2 * n)) : I :=
  ⟨(k.val : ℝ) / (2 * (n : ℝ)), by positivity, by
    have hn : 0 < n := by have hk := k.isLt; omega
    exact (div_le_one (by positivity)).2 (by exact_mod_cast k.isLt.le)⟩

/-- §4.2. Rerooting at a fixed corner acts by a permutation on the labelled trees.
Its action includes subtracting the label at the new root. -/
theorem exists_cornerReroot {n : ℕ} (k : Fin (2 * n)) :
    ∃! R : Equiv.Perm (LabelledTree n),
      ∀ x : LabelledTree n, scaledContours (R x) = reroot (cornerTime k) (scaledContours x) :=
  sorry

/-- §4.3. Moments of the tree distance between visits on the raw contour grid. -/
theorem contourAddr_moment (p : ℕ) (hp : 1 ≤ p) :
    ∃ K : ℝ, 0 < K ∧ ∀ (n i j : ℕ), i ≤ j → j ≤ 2 * n →
      (∫ x : LabelledTree n,
        (addressDist (contourAddr x.1.1 i) (contourAddr x.1.1 j) : ℝ) ^ (2 * p)
        ∂uniformOn Set.univ) ≤ K * ((j - i : ℕ) : ℝ) ^ p :=
  sorry

/-- §4.3. The interpolated scaled labels satisfy this estimate uniformly in the size. -/
theorem labelContour_moment (p : ℕ) (hp : 1 ≤ p) :
    ∃ K : ℝ, 0 < K ∧ ∀ (n : ℕ) (s t : I),
      (∫ x : LabelledTree n, |(scaledContours x).2 s - (scaledContours x).2 t| ^ (4 * p)
        ∂uniformOn Set.univ) ≤ K * |(s : ℝ) - t| ^ p :=
  sorry

/-- §4.3. Tightness of the entire family of scaled head laws in the uniform topology. -/
theorem isTightMeasureSet_scaledLabels :
    IsTightMeasureSet (Set.range fun n : ℕ ↦
      (uniformOn (Set.univ : Set (LabelledTree n))).map (fun x ↦ (scaledContours x).2)) :=
  sorry

/-! ## Layer 5: convergence of discrete snakes -/

/-- §5.1. The conditional characteristic function of a linear combination of scaled labels.
Every deterministic tree of the stipulated size has positive mass under the uniform tree law. -/
theorem tendsto_condLabel_charFun (T : ℕ → PlaneTree) (hT : ∀ n : ℕ, (T n).size = n + 1)
    (g : C(I, ℝ))
    (hg : Tendsto (fun n : ℕ ↦ (Real.sqrt (2 * (n : ℝ)))⁻¹ • (T n).contourFunction)
      atTop (𝓝 g))
    (d : ℕ) (s : Fin d → I) (θ : Fin d → ℝ) :
    Tendsto (fun n : ℕ ↦
      let ν : Measure (LabelledTree n) := uniformOn Set.univ
      charFun ((ν[|{x : LabelledTree n | x.1.1 = T n}]).map
        (fun x ↦ ∑ i : Fin d, θ i * (scaledContours x).2 (s i))) 1)
      atTop (𝓝 ((Real.exp (-(∑ i : Fin d, ∑ j : Fin d,
        θ i * θ j * codingMin g (s i) (s j)) / 2)) : ℂ)) :=
  sorry

/-- §5.2. Joint convergence in law of contour and labels in the uniform topology. -/
theorem tendsto_scaledContours (μ : Measure (C(I, ℝ) × C(I, ℝ))) (hμ : IsSnakeLaw μ)
    (F : C(I, ℝ) × C(I, ℝ) →ᵇ ℝ) :
    Tendsto (fun n : ℕ ↦ ∫ x : LabelledTree n, F (scaledContours x) ∂uniformOn Set.univ)
      atTop (𝓝 (∫ p, F p ∂μ)) :=
  sorry

/-- §5.3. Each interpolated discrete code is represented by a unique history. -/
theorem existsUnique_scaledHistory {n : ℕ} (x : LabelledTree n) :
    ∃! w : History, historyCode w = scaledContours x :=
  sorry

/-- §5.3. Convergence of the whole path-valued snake in the topology of histories. -/
theorem tendsto_scaledHistory (ν : Measure History) (hν : IsSnakeLaw (ν.map historyCode))
    (H : ∀ n : ℕ, LabelledTree n → History)
    (hH : ∀ (n : ℕ) (x : LabelledTree n), historyCode (H n x) = scaledContours x)
    (F : History →ᵇ ℝ) :
    Tendsto (fun n : ℕ ↦ ∫ x : LabelledTree n, F (H n x) ∂uniformOn Set.univ)
      atTop (𝓝 (∫ w, F w ∂ν)) :=
  sorry

/-- §5.4. Rerooting at any fixed deterministic time preserves the joint law. -/
theorem IsSnakeLaw.map_reroot {μ : Measure (C(I, ℝ) × C(I, ℝ))} (hμ : IsSnakeLaw μ) (u : I) :
    μ.map (reroot u) = μ :=
  sorry

/-! ## Layer 6: distances from a uniform vertex of a quadrangulation -/

/-- §6.1. The empirical law of the values of a function on a nonempty finite set.
Coincident values retain their multiplicities. -/
def uniformValues {α : Type*} [Finite α] [Nonempty α] (f : α → ℝ) : ProbabilityMeasure ℝ :=
  letI : Fintype α := Fintype.ofFinite α
  letI : MeasurableSpace α := ⊤
  letI : MeasurableSingletonClass α := ⟨fun _ ↦ trivial⟩
  haveI : IsProbabilityMeasure (Measure.uniformOfFinset (Finset.univ : Finset α)) :=
    ⟨by rw [Measure.uniformOfFinset_apply]; simp [ENNReal.div_self]⟩
  ⟨(Measure.uniformOfFinset Finset.univ).map f, inferInstance⟩

/-- §6.1. Rooted pointed planar quadrangulations with a positive number of faces. -/
abbrev PointedQuad {n : ℕ} (hn : 1 ≤ n) : Type :=
  PointedRootedClass (D := Fin (4 * n))
    (fun M ↦ M.IsPlanar ∧ M.IsQuadrangulation) ⟨0, by omega⟩

/-- §6.1. Scaled eccentricity and empirical distances from the vertex of the marked dart. -/
def pointedStatsRep {n : ℕ} (M : CombinatorialMap (Fin (4 * n))) (d : Fin (4 * n)) :
    ℝ × ProbabilityMeasure ℝ :=
  letI : Nonempty M.Vertex := ⟨M.vertexOf d⟩
  let f : M.Vertex → ℝ := fun v ↦ labelScale n * (M.dist (M.vertexOf d) v : ℝ)
  (sSup (Set.range f), uniformValues f)

/-- §6.1. Statistics of the pointed class, read on one representative. -/
def pointedStats {n : ℕ} {hn : 1 ≤ n} (q : PointedQuad hn) : ℝ × ProbabilityMeasure ℝ :=
  let x := Quot.out q
  pointedStatsRep x.1.1 x.2

/-- §6.1. All representatives give the same statistics, including all darts of the marked vertex. -/
theorem pointedStats_mk {n : ℕ} (hn : 1 ≤ n) (M : CombinatorialMap (Fin (4 * n)))
    (hM : M.IsPlanar ∧ M.IsQuadrangulation) (d : Fin (4 * n)) :
    pointedStats (hn := hn) (Quot.mk _ (⟨M, hM⟩, d)) = pointedStatsRep M d :=
  sorry

/-- §6.1. Exact statistics of the CVS quadrangulation. The marked vertex contributes the
single additional observation at zero. -/
theorem pointedStats_cvs {n : ℕ} (hn : 1 ≤ n) (f : LabelledTree n × Bool ≃ PointedQuad hn)
    (hf : IsCVSEquiv hn f) (x : LabelledTree n) (b : Bool) :
    let z := (scaledContours x).2
    let m := sInf (Set.range z)
    pointedStats (f (x, b)) = (sSup (Set.range z) - m + labelScale n,
      uniformValues (fun v : Option (TreeVertex x.1.1) ↦
        v.elim 0 (fun u ↦ labelScale n * ((x.1.2 u.1 : ℝ) + 1) - m))) :=
  sorry

/-- §6.1. Return the corner at the deeper endpoint of a contour step. -/
def stepChildCorner {n : ℕ} (t : PlaneTree) (i : Fin (2 * n)) : Fin (2 * n) :=
  if (contourAddr t i.val).length < (contourAddr t (i.val + 1)).length then
    finRotate (2 * n) i
  else i

/-- §6.1. Every nonroot address gets two steps. The child's label is within one
of the interpolated label throughout the step. -/
theorem stepChildCorner_spec {n : ℕ} (x : LabelledTree n) :
    let t := x.1.1
    let child := fun i : Fin (2 * n) ↦ contourAddr t (stepChildCorner t i).val
    (∀ i : Fin (2 * n), child i ∈ t.vertices ∧ child i ≠ [] ∧
      ∀ s : I, 2 * (n : ℝ) * (s : ℝ) ∈ Set.Icc (i.val : ℝ) (i.val + 1 : ℝ) →
        |labelContour x s - (x.1.2 (child i) : ℝ)| ≤ 1) ∧
    ∀ v : TreeVertex t, v.val ≠ [] → Nat.card {i : Fin (2 * n) // child i = v.val} = 2 :=
  sorry

/-- §6.1. The second coordinate sends two outcomes to the pointed vertex
and the tree root respectively, keeping the step's child on all other outcomes. -/
def cvsSampleVertex {n : ℕ} (t : PlaneTree)
    (Q : CombinatorialMap ({_i : Fin (2 * n) // True} × Bool)) (d₀ : Fin (2 * n))
    (w : Fin (2 * n) × Fin (n + 2)) : Q.Vertex :=
  if w.2.val = 0 then Q.vertexOf (⟨d₀, trivial⟩, false)
  else if w.2.val = 1 then
    Q.vertexOf (⟨⟨0, Nat.zero_lt_of_lt d₀.isLt⟩, trivial⟩, true)
  else Q.vertexOf (⟨stepChildCorner t w.1, trivial⟩, true)

/-- §6.1. The child lies within two map edges of the starting corner.
Independent corrected samples are uniform on the full vertex set, with a
simultaneous bound on the probability of exceeding that distance. -/
theorem cvsSampleVertex_spec {n : ℕ} (x : LabelledTree n)
    (T : CombinatorialMap (Fin (2 * n))) (hT : IsContourMap x.1.1 T)
    (hb : Function.Bijective
      (closureRotation T (contourLabel x.1.1 x.1.2) (fun _ : Fin (2 * n) ↦ True)))
    (d₀ : Fin (2 * n))
    (hd₀ : ∀ i : Fin (2 * n),
      contourLabel x.1.1 x.1.2 d₀ ≤ contourLabel x.1.1 x.1.2 i) :
    let Q := closureMap T _ _ hb
    let v := fun i : Fin (2 * n) ↦ Q.vertexOf (⟨i, trivial⟩, true)
    (∀ i : Fin (2 * n), Q.dist (v i) (v (stepChildCorner x.1.1 i)) ≤ 2) ∧
    ∀ m : ℕ,
      let μ := uniformOn (Set.univ : Set (Fin m → Fin (2 * n) × Fin (n + 2)))
      let V := cvsSampleVertex x.1.1 Q d₀
      μ.map (fun w j ↦ V (w j)) = uniformOn (Set.univ : Set (Fin m → Q.Vertex)) ∧
      μ {w | ∃ j, 2 < Q.dist (v (w j).1) (V (w j))} ≤
        2 * (m : ℝ≥0∞) / ((n : ℝ≥0∞) + 2) :=
  sorry

/-- §6.1. Assign both traversals of an edge to its child. The error accounts for interpolation,
the label shift by one, and the two omitted vertices. -/
theorem profile_le_cvs {n : ℕ} (hn : 1 ≤ n) (f : LabelledTree n × Bool ≃ PointedQuad hn)
    (hf : IsCVSEquiv hn f) (x : LabelledTree n) (b : Bool) :
    levyProkhorovDist ((pointedStats (f (x, b))).2 : Measure ℝ)
      (occupation (centerAtMin (scaledContours x).2) : Measure ℝ) ≤
      2 * labelScale n + 2 / ((n : ℝ) + 2) :=
  sorry

/-- §6.2. Joint limit of the scaled radius and empirical distance profile about the uniform
marked vertex. Size is indexed by n + 1 faces to keep every law a probability law. -/
theorem tendsto_pointedStats (μ : Measure (C(I, ℝ) × C(I, ℝ))) (hμ : IsSnakeLaw μ)
    (F : ℝ × ProbabilityMeasure ℝ →ᵇ ℝ) :
    Tendsto (fun n : ℕ ↦ ∫ q : PointedQuad (Nat.le_add_left 1 n),
      F (pointedStats q) ∂uniformOn Set.univ)
      atTop (𝓝 (∫ p, F (sSup (Set.range p.2) - sInf (Set.range p.2),
        occupation (centerAtMin p.2)) ∂μ)) :=
  sorry

/-- §6.3. A second independent uniform vertex sampled with replacement gives a distance whose
scaled limit has the law of the maximum of the snake head. -/
theorem tendsto_dist_uniform_pair (μ : Measure (C(I, ℝ) × C(I, ℝ))) (hμ : IsSnakeLaw μ)
    (F : ℝ →ᵇ ℝ) :
    Tendsto (fun n : ℕ ↦ ∫ q : PointedQuad (Nat.le_add_left 1 n),
      (∫ r, F r ∂((pointedStats q).2 : Measure ℝ)) ∂uniformOn Set.univ)
      atTop (𝓝 (∫ p, F (sSup (Set.range p.2)) ∂μ)) :=
  sorry

end TauCetiRoadmap.BrownianSnake
