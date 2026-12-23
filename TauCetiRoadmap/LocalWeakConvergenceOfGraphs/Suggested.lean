import Mathlib.Combinatorics.SimpleGraph.Acyclic
import Mathlib.Combinatorics.SimpleGraph.Metric
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.Probability.ConditionalProbability
import Mathlib.Probability.UniformOn
import TauCeti.Combinatorics.ButcherTree.Basic
import TauCeti.Combinatorics.Tree.LocallyFinite
import TauCeti.Probability.Combinatorics.BinomialRandomGraph.Basic
import TauCeti.Probability.GaltonWatson.Extinction
import TauCeti.Probability.Distributions.Poisson.Basic
import TauCetiRoadmap.BienaymeGaltonWatsonTrees.Suggested
import TauCetiRoadmap.BranchingProcessesAndRandomGraphs.Suggested
import TauCetiRoadmap.MarkovBranchingTrees.Suggested

/-!
# Local weak convergence of graphs

**This file is not the roadmap.** The specification is in `README.md`. These are suggested
definitions and theorem statements for the main targets. The proofs of the targets are `sorry`.
The roadmap imports keep the interfaces shared with their suppliers. We use `bgwLaw` and
`kestenLaw` on the pinned `TauCeti.LocallyFiniteTree`, `componentSize`, `maxComponentSize`
and `edgeProb` for the giant, and `Coherent` and `planeBall` for the comparison with
unordered trees. The last two use `TauCeti.ButcherTree` with the supplier's discrete
topology. No supplier theorem is used to define data.
-/

noncomputable section

open MeasureTheory ProbabilityTheory Filter Topology
open scoped ENNReal NNReal BoundedContinuousFunction
open TauCetiRoadmap.BienaymeGaltonWatsonTrees
open TauCetiRoadmap.BranchingProcessesAndRandomGraphs (componentSize maxComponentSize edgeProb)

namespace TauCetiRoadmap.LocalWeakConvergenceOfGraphs

/-! ## Layer 1. Rooted balls -/

/-- 1.1. A labelled finite graph with a root and a possible additional vertex mark. -/
abbrev Piece := Σ n : ℕ, SimpleGraph (Fin n) × Fin n × Option (Fin n)

/-- 1.1. Any fixed injection suffices. The codes depend on it, but equality of
observations and the resulting convergence criteria are independent of it. -/
def number : Piece → ℕ := (exists_injective_nat Piece).choose

/-- 1.1. Labelled presentations of the whole induced ball. An invisible mark is absent. -/
def Presents {V : Type} (G : SimpleGraph V) (x : V) (y : Option V) (r : ℕ) (p : Piece) : Prop :=
  ∃ e : p.2.1 ≃g G.induce (G.ball x (r + 1)),
    (e p.2.2.1).val = x ∧ ∀ z, p.2.2.2 = some z ↔ y = some (e z).val

/-- 1.1. The least code of each ball. The finiteness hypotheses ensure nonempty code sets. -/
def traceAt {V : Type} (G : SimpleGraph V) (x : V) (y : Option V) (r : ℕ) : ℕ :=
  sInf (number '' {p | Presents G x y r p})

/-- 1.1. A representative. Components other than that of the root do not affect its class. -/
structure Model where
  /-- Vertex type. -/
  V : Type
  /-- Underlying simple graph. -/
  G : SimpleGraph V
  /-- Distinguished vertex. -/
  root : V
  /-- Local finiteness, without a choice of enumeration. -/
  finite : ∀ v, (G.neighborSet v).Finite

/-- 1.1. The component containing the root. -/
abbrev Model.Vert (M : Model) := ↥(M.G.connectedComponentMk M.root).supp

/-- 1.1. Records every unmarked ball. -/
def Model.record (M : Model) : ℕ → ℕ := traceAt M.G M.root none

/-- 1.1. Every coordinate has a minimizing presentation. -/
theorem exists_presentation (M : Model) (y : Option M.V) (r : ℕ) :
    ∃ p, Presents M.G M.root y r p ∧ number p = traceAt M.G M.root y r := by
  sorry

/-- 1.1. Agreement through radius r is determined at r alone. -/
theorem traceAt_restrict (M N : Model) (y : Option M.V) (z : Option N.V)
    {s r : ℕ} (h : s ≤ r)
    (he : traceAt M.G M.root y r = traceAt N.G N.root z r) :
    traceAt M.G M.root y s = traceAt N.G N.root z s := by
  sorry

/-- 1.2. Equality of observations detects rooted component isomorphism, with or without a mark. -/
theorem traceAt_eq_iff (M N : Model) (y : Option M.V) (z : Option N.V) :
    traceAt M.G M.root y = traceAt N.G N.root z ↔
      ∃ e : M.G.induce (M.G.connectedComponentMk M.root).supp ≃g
          N.G.induce (N.G.connectedComponentMk N.root).supp,
        (∀ v, v.val = M.root ↔ (e v).val = N.root) ∧
        ∀ v, y = some v.val ↔ z = some (e v).val := by
  sorry

/-- 1.2. The space of rooted classes as a subspace of Baire space. -/
abbrev Rooted := ↥(Set.range Model.record)

/-- 1.2. Pass to the isomorphism class. -/
def Model.toRooted (M : Model) : Rooted := ⟨M.record, M, rfl⟩

/-- 1.2. Realize all consistent finite observations. -/
theorem isClosed_range_record : IsClosed (Set.range Model.record) := by
  sorry

/-- 1.2. Check on the topology, using the closedness target. -/
theorem rooted_polish : PolishSpace Rooted := isClosed_range_record.polishSpace

/-- 1.2. Rooted cylinder of height r and code i. -/
def cylinder (r i : ℕ) : Set Rooted := {x | x.val r = i}

open Classical in
/-- 1.2. Reciprocal of the first radius at which the balls differ. -/
def localDist (x y : Rooted) : ℝ :=
  if x = y then 0 else (↑(sInf {r : ℕ | x.val r ≠ y.val r}) : ℝ)⁻¹

/-- 1.2. Strong triangle inequality and exact identification of metric balls. -/
theorem localDist_spec (x y z : Rooted) :
    localDist x z ≤ max (localDist x y) (localDist y z) ∧
    ∀ r : ℕ, localDist x y ≤ ((r : ℝ) + 1)⁻¹ ↔ y ∈ cylinder r (x.val r) := by
  sorry

/-- 1.2. Degree bounded by d throughout the component. -/
def boundedDegree (d : ℕ) : Set Rooted :=
  {x | ∃ M : Model, M.toRooted = x ∧ ∀ v : M.Vert, (M.G.neighborSet v.val).ncard ≤ d}

/-- 1.2. Compactness at bounded degree. -/
theorem isCompact_boundedDegree (d : ℕ) : IsCompact (boundedDegree d) := by
  sorry

/-- 1.3. Test weak convergence of probability laws by all ball probabilities. -/
theorem weak_iff_cylinders (μ : ℕ → Measure Rooted) (ν : Measure Rooted)
    [∀ n, IsProbabilityMeasure (μ n)] [IsProbabilityMeasure ν] :
    (∀ f : Rooted →ᵇ ℝ, Tendsto (fun n ↦ ∫ x, f x ∂μ n) atTop (𝓝 (∫ x, f x ∂ν))) ↔
    ∀ r i, Tendsto (fun n ↦ (μ n).real (cylinder r i)) atTop (𝓝 (ν.real (cylinder r i))) := by
  sorry

/-! ## Layer 2. Sampling -/

/-- 2.1. Root a finite graph at any vertex. -/
def atVertex {V : Type} [Finite V] (G : SimpleGraph V) (v : V) : Rooted :=
  Model.toRooted ⟨V, G, v, fun _ ↦ Set.toFinite _⟩

/-- 2.1. Choose a uniform root in a finite set. The empty set gives the zero measure. -/
def empirical {V : Type} [Finite V] (G : SimpleGraph V) (s : Finset V) : Measure Rooted :=
  (s.card : ℝ≥0∞)⁻¹ • ∑ v ∈ s, Measure.dirac (atVertex G v)

/-- 2.1. Benjamini–Schramm convergence of a deterministic sequence of finite graphs. -/
def BenjaminiSchramm {V : ℕ → Type} [∀ n, Fintype (V n)] (G : ∀ n, SimpleGraph (V n))
    (μ : Measure Rooted) : Prop :=
  ∀ f : Rooted →ᵇ ℝ, Tendsto (fun n ↦ ∫ x, f x ∂empirical (G n) Finset.univ)
    atTop (𝓝 (∫ x, f x ∂μ))

/-- 2.1. The ball-frequency criterion for deterministic graphs. -/
theorem benjaminiSchramm_iff {V : ℕ → Type} [∀ n, Fintype (V n)] [∀ n, Nonempty (V n)]
    (G : ∀ n, SimpleGraph (V n)) (μ : Measure Rooted) [IsProbabilityMeasure μ] :
    BenjaminiSchramm G μ ↔ ∀ r i, Tendsto (fun n : ℕ ↦
      (({v : V n | atVertex (G n) v ∈ cylinder r i} : Set (V n)).ncard : ℝ) / Fintype.card (V n))
      atTop (𝓝 (μ.real (cylinder r i))) := by
  sorry

/-- 2.1. A sample law on n labelled vertices at every n. -/
abbrev GraphLaws := (n : ℕ) → Measure (SimpleGraph (Fin n))

/-- 2.1. A graph-dependent choice of eligible roots. -/
abbrev Pools := (n : ℕ) → SimpleGraph (Fin n) → Finset (Fin n)

/-- 2.1. Rooting in the entire graph. -/
def allVertices : Pools := fun _ _ ↦ Finset.univ

/-- 2.1. Average the rooted law over the random input graph. -/
def annealed (P : GraphLaws) (s : Pools) (n : ℕ) : Measure Rooted :=
  (P n).bind fun G ↦ empirical G (s n G)

/-- 2.1. The graph's empirical probability of an observation. -/
def freq (s : Pools) (r i n : ℕ) (G : SimpleGraph (Fin n)) : ℝ :=
  (empirical G (s n G)).real (cylinder r i)

/-- 2.1. Local convergence in probability of the empirical laws, by cylinders. -/
def LocallyInProbability (P : GraphLaws) (s : Pools) (μ : Measure Rooted) : Prop :=
  ∀ r i, ∀ ε : ℝ, 0 < ε → Tendsto (fun n : ℕ ↦
    (P n).real {G | ε < |freq s r i n G - μ.real (cylinder r i)|}) atTop (𝓝 0)

/-- 2.1. Equivalent testing by arbitrary bounded continuous observables. -/
theorem locallyInProbability_iff_tests (P : GraphLaws) (s : Pools) (μ : Measure Rooted)
    (hP : ∀ᶠ n : ℕ in atTop, IsProbabilityMeasure (P n)) [IsProbabilityMeasure μ] :
    LocallyInProbability P s μ ↔ ∀ (f : Rooted →ᵇ ℝ) (ε : ℝ), 0 < ε →
      Tendsto (fun n : ℕ ↦ (P n).real
        {G | ε < |(∫ x, f x ∂empirical G (s n G)) - ∫ x, f x ∂μ|}) atTop (𝓝 0) := by
  sorry

/-- 2.2. One and two conditionally independent uniform roots in the same graph. -/
theorem locallyInProbability_iff_two_roots (P : GraphLaws) (s : Pools) (μ : Measure Rooted)
    (hP : ∀ᶠ n : ℕ in atTop, IsProbabilityMeasure (P n)) [IsProbabilityMeasure μ] :
    LocallyInProbability P s μ ↔
      (∀ r i, Tendsto (fun n ↦ ∫ G, freq s r i n G ∂P n) atTop (𝓝 (μ.real (cylinder r i)))) ∧
      ∀ r i t j, Tendsto (fun n ↦ ∫ G, freq s r i n G * freq s t j n G ∂P n)
        atTop (𝓝 (μ.real (cylinder r i) * μ.real (cylinder t j))) := by
  sorry

/-- 2.2. Averaging the empirical convergence gives the one-root weak limit. -/
theorem LocallyInProbability.tendsto_annealed {P : GraphLaws} {s : Pools} {μ : Measure Rooted}
    (h : LocallyInProbability P s μ) (hP : ∀ᶠ n : ℕ in atTop, IsProbabilityMeasure (P n))
    [IsProbabilityMeasure μ] (f : Rooted →ᵇ ℝ) :
    Tendsto (fun n ↦ ∫ x, f x ∂annealed P s n) atTop (𝓝 (∫ x, f x ∂μ)) := by
  sorry

/-! ## Layer 3. Mass transport -/

/-- 3.1. Send from the root (false) or receive there (true). The mark records the addressee. -/
def Model.traffic (M : Model) (receive : Bool) (F : (ℕ → ℕ) → ℝ≥0∞) : ℝ≥0∞ :=
  ∑' w : M.Vert, F (if receive then traceAt M.G w.val (some M.root)
    else traceAt M.G M.root (some w.val))

/-- 3.1. Total traffic on the class space. -/
def traffic (receive : Bool) (F : (ℕ → ℕ) → ℝ≥0∞) (x : Rooted) : ℝ≥0∞ :=
  x.property.choose.traffic receive F

/-- 3.1. Independence of representative and measurability, with no moment hypothesis. -/
theorem traffic_spec (b : Bool) (F : (ℕ → ℕ) → ℝ≥0∞) (h : Measurable F) :
    (∀ M : Model, traffic b F M.toRooted = M.traffic b F) ∧ Measurable (traffic b F) := by
  sorry

/-- 3.2. The mass-transport principle. -/
def IsUnimodular (μ : Measure Rooted) : Prop :=
  ∀ F : (ℕ → ℕ) → ℝ≥0∞, Measurable F →
    ∫⁻ x, traffic false F x ∂μ = ∫⁻ x, traffic true F x ∂μ

/-- 3.2. Finite graphs with a uniform root satisfy mass transport. -/
theorem empirical_unimodular {V : Type} [Fintype V] (G : SimpleGraph V) :
    IsUnimodular (empirical G Finset.univ) := by
  sorry

/-- 3.2. Weak closure. -/
theorem unimodular_of_tendsto (μ : ℕ → Measure Rooted) (ν : Measure Rooted)
    [∀ n, IsProbabilityMeasure (μ n)] [IsProbabilityMeasure ν]
    (hμ : ∀ n, IsUnimodular (μ n))
    (h : ∀ f : Rooted →ᵇ ℝ, Tendsto (fun n ↦ ∫ x, f x ∂μ n) atTop (𝓝 (∫ x, f x ∂ν))) :
    IsUnimodular ν := by
  sorry

/-- 3.2. A random finite graph seen from a uniform vertex has unimodular weak limits. -/
theorem unimodular_of_annealed (P : GraphLaws)
    (hP : ∀ᶠ n : ℕ in atTop, IsProbabilityMeasure (P n))
    (μ : Measure Rooted) [IsProbabilityMeasure μ]
    (h : ∀ f : Rooted →ᵇ ℝ, Tendsto (fun n ↦ ∫ x, f x ∂annealed P allVertices n)
      atTop (𝓝 (∫ x, f x ∂μ))) : IsUnimodular μ := by
  sorry

/-! ## Layer 4. Trees without an order on children -/

/-- 4.1. Parent and child adjacency. Unused addresses are isolated. -/
def addressGraph (T : TauCeti.LocallyFiniteTree) : SimpleGraph (List ℕ) :=
  SimpleGraph.fromRel fun u v ↦ ∃ j, (1 ≤ j ∧ j ≤ T.val u) ∧ v = u ++ [j]

/-- 4.1. A vertex has at most one parent in addition to its children. -/
theorem finite_address_neighbors (T : TauCeti.LocallyFiniteTree) (u : List ℕ) :
    ((addressGraph T).neighborSet u).Finite := by
  refine (((Set.finite_Icc 1 (T.val u)).image (fun j ↦ u ++ [j])).insert u.dropLast).subset ?_
  intro v hv
  change (addressGraph T).Adj u v at hv
  rw [addressGraph, SimpleGraph.fromRel_adj] at hv
  rcases hv.2 with ⟨j, hj, hv⟩ | ⟨j, _, hu⟩
  · exact Or.inr ⟨j, hj, hv.symm⟩
  · exact Or.inl (by simp [hu])

/-- 4.1. The underlying rooted graph, forgetting the child order. -/
def forgetOrder (T : TauCeti.LocallyFiniteTree) : Rooted :=
  Model.toRooted ⟨_, addressGraph T, [], finite_address_neighbors T⟩

/-- 4.1. The ball contains exactly the addresses through that generation. -/
theorem ball_addressGraph (T : TauCeti.LocallyFiniteTree) (r : ℕ) :
    (addressGraph T).ball [] (r + 1) = {u | T.IsVertex u ∧ u.length ≤ r} := by
  sorry

/-- 4.1. The projection preserves local convergence. -/
theorem continuous_forgetOrder : Continuous forgetOrder := by
  sorry

/-- 4.1. Classes whose root component is a tree. Other components are immaterial. -/
def treeClasses : Set Rooted :=
  {x | ∃ M : Model, M.toRooted = x ∧
    (M.G.induce (M.G.connectedComponentMk M.root).supp).IsTree}

open MarkovBranchingTrees (Coherent planeBall)

open scoped MarkovBranchingTrees in
/-- 4.1. The comparison sends every projected plane tree to its unordered balls. -/
theorem treeClasses_homeomorph :
    ∃ e : ↥treeClasses ≃ₜ {b : ℕ → TauCeti.ButcherTree // Coherent b},
      ∀ T : TauCeti.LocallyFiniteTree, ∃ h : forgetOrder T ∈ treeClasses,
        (e ⟨forgetOrder T, h⟩).val = fun r ↦ planeBall r T := by
  sorry

open scoped MarkovBranchingTrees in
/-- 4.1. Check that the comparison and the supplier's surjectivity give every tree class. -/
theorem treeClasses_eq_range : treeClasses = Set.range forgetOrder := by
  obtain ⟨e, he⟩ := treeClasses_homeomorph
  ext x
  constructor
  · intro hx
    have hb := (e ⟨x, hx⟩).property
    change (e ⟨x, hx⟩).val ∈ {b | Coherent b} at hb
    rw [← MarkovBranchingTrees.planeBall_quotient.2] at hb
    obtain ⟨T, hT⟩ := hb
    obtain ⟨h, heT⟩ := he T
    have hEq : e ⟨forgetOrder T, h⟩ = e ⟨x, hx⟩ := Subtype.ext (heT.trans hT)
    exact ⟨T, congrArg Subtype.val (e.injective hEq)⟩
  · rintro ⟨T, rfl⟩
    exact (he T).choose

/-- 4.2. Tree shapes that can be observed up to radius r. -/
structure Pattern (r : ℕ) where
  /-- Number of vertices. -/
  k : ℕ
  /-- The finite tree on this many labels. -/
  H : SimpleGraph (Fin k)
  /-- Its distinguished vertex. -/
  x : Fin k
  /-- Tree condition. -/
  tree : H.IsTree
  /-- Vertices may stop short of the last level. -/
  radius : ∀ v, v ∈ H.ball x (r + 1)

namespace Pattern

variable {r : ℕ} (T : Pattern r)

/-- 4.2. Number of vertices strictly inside the observation radius. -/
def inside : ℕ := (T.H.ball T.x r).ncard

/-- 4.2. Number at distance exactly r. -/
def boundary : ℕ := T.k - T.inside

/-- 4.2. Number of automorphisms fixing the root. -/
def symmetries : ℕ := Nat.card {e : T.H ≃g T.H // e T.x = T.x}

/-- 4.2. Event of observing this pattern. -/
def event : Set Rooted := cylinder r (traceAt T.H T.x none r)

/-- 4.2. The unordered ball representing a labelled pattern has exactly its rooted
automorphism count as symmetry factor. -/
theorem existsUnique_shape :
    ∃! t : TauCeti.ButcherTree, t.order = T.k ∧ t.symmetry = T.symmetries ∧
      ∀ U : TauCeti.LocallyFiniteTree, forgetOrder U ∈ T.event ↔ planeBall r U = t := by
  sorry

/-- 4.2. Observation at one specified label. -/
def occurs {n : ℕ} (v : Fin n) : Set (SimpleGraph (Fin n)) :=
  {G | atVertex G v ∈ T.event}

/-- 4.2. Observations at two specified labels with disjoint vertex sets. -/
def twice {n : ℕ} (v w : Fin n) : Set (SimpleGraph (Fin n)) :=
  {G | G ∈ T.occurs v ∧ G ∈ T.occurs w ∧ Disjoint (G.ball v (r + 1)) (G.ball w (r + 1))}

/-- 4.2. Labelled copies with prescribed root, recording both vertex and edge sets. -/
def copies {n : ℕ} (v : Fin n) : Set (Set (Fin n) × Set (Sym2 (Fin n))) :=
  {p | ∃ e : Fin T.k ↪ Fin n, e T.x = v ∧ p.1 = Set.range e ∧ p.2 = Sym2.map e '' T.H.edgeSet}

/-- 4.2. Ordered pairs of such copies with disjoint label sets. -/
def disjointCopies {n : ℕ} (v w : Fin n) :
    Set ((Set (Fin n) × Set (Sym2 (Fin n))) × (Set (Fin n) × Set (Sym2 (Fin n)))) :=
  {p | p.1 ∈ T.copies v ∧ p.2 ∈ T.copies w ∧ Disjoint p.1.1 p.2.1}

/-- 4.2. Injections differ by a rooted automorphism exactly when they give the same copy. -/
theorem ncard_copies {n : ℕ} (v : Fin n) :
    (T.copies v).ncard * T.symmetries = (n - 1).descFactorial (T.k - 1) := by
  sorry

/-- 4.2. Ordered disjoint copies use independent automorphisms. -/
theorem ncard_disjointCopies {n : ℕ} (v w : Fin n) (hvw : v ≠ w) :
    (T.disjointCopies v w).ncard * T.symmetries ^ 2 =
      (n - 2).descFactorial (2 * (T.k - 1)) := by
  sorry

end Pattern

/-- 4.2. Rooted graph law of a Poisson Bienaymé–Galton–Watson tree. -/
def poissonTree (c : ℝ≥0) : Measure Rooted := (bgwLaw (poissonMeasure c)).map forgetOrder

/-- 4.2. Rooted graph law of the critical Poisson Kesten tree. -/
def kestenTree : Measure Rooted := (kestenLaw (poissonMeasure 1)).map forgetOrder

/-- 4.2. The tree laws meet the support hypotheses for disjoint pattern tests. -/
theorem tree_laws (c : ℝ≥0) :
    IsProbabilityMeasure (poissonTree c) ∧ IsProbabilityMeasure kestenTree ∧
    (∀ r : ℕ, ∀ᵐ x ∂poissonTree c, ∃ T : Pattern r, x ∈ T.event) ∧
    (∀ r : ℕ, ∀ᵐ x ∂kestenTree, ∃ T : Pattern r, x ∈ T.event) := by
  sorry

/-- 4.2. Unordered neighbourhood probabilities, including the size-biased version. -/
theorem tree_probabilities {r : ℕ} (T : Pattern r) (c : ℝ≥0) :
    (poissonTree c).real T.event =
      (c : ℝ) ^ (T.k - 1) * Real.exp (-(c : ℝ) * T.inside) / T.symmetries ∧
    kestenTree.real T.event =
      T.boundary * Real.exp (-(T.inside : ℝ)) / T.symmetries := by
  sorry

/-- 4.3. A one-root limit and a disjoint two-root limit on the same pattern suffice. -/
theorem of_disjoint_patterns (P : GraphLaws) (hP : ∀ᶠ n : ℕ in atTop, IsProbabilityMeasure (P n))
    (μ : Measure Rooted) [IsProbabilityMeasure μ]
    (hs : ∀ r : ℕ, ∀ᵐ x ∂μ, ∃ T : Pattern r, x ∈ T.event)
    (h₁ : ∀ {r : ℕ} (T : Pattern r) (ε : ℝ), 0 < ε → ∀ᶠ n : ℕ in atTop,
      ∀ v : Fin n, |(P n).real (T.occurs v) - μ.real T.event| < ε)
    (h₂ : ∀ {r : ℕ} (T : Pattern r) (ε : ℝ), 0 < ε → ∀ᶠ n : ℕ in atTop,
      ∀ v w : Fin n, v ≠ w → |(P n).real (T.twice v w) - (μ.real T.event)^2| < ε) :
    LocallyInProbability P allVertices μ := by
  sorry

/-! ## Layer 5. Erdős–Rényi -/

/-- 5.1. Number of absent edges forced by one embedded ball. -/
def Pattern.absent {r : ℕ} (T : Pattern r) (n : ℕ) : ℕ :=
  (T.k.choose 2 - (T.k - 1)) + T.inside * (n - T.k)

/-- 5.1. Exact probability for one rooted tree ball. -/
theorem binomial_pattern {r n : ℕ} (T : Pattern r) (p : unitInterval) (v : Fin n)
    (h : T.k ≤ n) :
    (SimpleGraph.binomialRandom (Fin n) p).real (T.occurs v) =
      ((n - 1).descFactorial (T.k - 1) : ℝ) / T.symmetries *
      (p : ℝ) ^ (T.k - 1) * (1 - (p : ℝ)) ^ T.absent n := by
  sorry

/-- 5.1. Absent edges between the two interiors are counted only once. -/
theorem binomial_twice {r n : ℕ} (T : Pattern r) (p : unitInterval) (v w : Fin n)
    (hvw : v ≠ w) (h : 2 * T.k ≤ n) :
    (SimpleGraph.binomialRandom (Fin n) p).real (T.twice v w) =
      ((n - 2).descFactorial (2 * (T.k - 1)) : ℝ) / (T.symmetries : ℝ)^2 *
      (p : ℝ) ^ (2 * (T.k - 1)) * (1 - (p : ℝ)) ^ (2 * T.absent n - T.inside^2) := by
  sorry

/-- 5.1. Convergence of the empirical neighbourhood frequencies. -/
theorem locally_binomial (p : ℕ → unitInterval) (c : ℝ≥0)
    (h : Tendsto (fun n : ℕ ↦ n * (p n : ℝ)) atTop (𝓝 (c : ℝ))) :
    LocallyInProbability (fun n ↦ SimpleGraph.binomialRandom (Fin n) (p n))
      allVertices (poissonTree c) := by
  sorry

/-- 5.2. All infinite rooted graphs. -/
def infiniteComponent : Set Rooted :=
  {x | ∃ M : Model, M.toRooted = x ∧ Infinite M.Vert}

/-- 5.2. The event used for conditioning on survival is Borel. -/
theorem measurableSet_infiniteComponent : MeasurableSet infiniteComponent := by
  sorry

open Classical in
/-- 5.2. The largest component with ties broken by the least vertex label. -/
def largest : Pools := fun n G ↦
  let candidates := Finset.univ.filter (fun v : Fin n ↦ componentSize G v = maxComponentSize G)
  if h : candidates.Nonempty then
    Finset.univ.filter fun w ↦ G.Reachable (candidates.min' h) w
  else ∅

/-- 5.2. Size and component property of the selected root set. -/
theorem largest_spec {n : ℕ} (G : SimpleGraph (Fin n)) :
    (largest n G).card = maxComponentSize G ∧
    (0 < n → ∃ v, ↑(largest n G) = (G.connectedComponentMk v).supp) := by
  sorry

/-- 5.2. A giant with the full infinite-component mass selects the survival law. -/
theorem split_largest (P : GraphLaws) (hP : ∀ᶠ n : ℕ in atTop, IsProbabilityMeasure (P n))
    (μ : Measure Rooted) [IsProbabilityMeasure μ]
    (h : LocallyInProbability P allVertices μ)
    (h₀ : 0 < μ.real infiniteComponent) (h₁ : μ.real infiniteComponent < 1)
    (hs : ∀ ε : ℝ, 0 < ε → Tendsto (fun n : ℕ ↦ (P n).real
      {G | ε < |(maxComponentSize G : ℝ) / n - μ.real infiniteComponent|}) atTop (𝓝 0)) :
    LocallyInProbability P largest (ProbabilityTheory.cond μ infiniteComponent) ∧
    LocallyInProbability P (fun n G ↦ (largest n G)ᶜ)
      (ProbabilityTheory.cond μ infiniteComponentᶜ) := by
  sorry

/-- 5.3. The mass carried by infinite components equals the survival probability. -/
theorem poissonTree_infinite (c : ℝ≥0) :
    (poissonTree c).real infiniteComponent = 1 - (poissonMeasure c).extinctionProb := by
  sorry

/-- 5.3. The law of the supercritical tree conditioned to be finite. -/
theorem poissonTree_cond_finite (c : ℝ≥0) (h : 1 < c) :
    ProbabilityTheory.cond (poissonTree c) infiniteComponentᶜ =
      poissonTree (c * (poissonMeasure c).extinctionProb.toNNReal) := by
  sorry

/-- 5.3. Both conditional local limits for a binomial graph at fixed supercritical mean. -/
theorem locally_giant (c : ℝ≥0) (h : 1 < c) :
    let P : GraphLaws := fun n ↦ SimpleGraph.binomialRandom (Fin n) (edgeProb c n)
    LocallyInProbability P largest (ProbabilityTheory.cond (poissonTree c) infiniteComponent) ∧
    LocallyInProbability P (fun n G ↦ (largest n G)ᶜ)
      (poissonTree (c * (poissonMeasure c).extinctionProb.toNNReal)) := by
  sorry

/-! ## Layer 6. Cayley trees -/

open Classical in
/-- 6.1. The weighted Prüfer sum used after contracting prescribed tree balls. -/
theorem weighted_trees {m : ℕ} (h : 2 ≤ m) (b : Fin m → ℕ) :
    ∑ G : SimpleGraph (Fin m),
      (if G.IsTree then ∏ v, b v ^ (G.neighborSet v).ncard else 0) =
      (∏ v, b v) * (∑ v, b v) ^ (m - 2) := by
  sorry

/-- 6.1. The uniform labelled tree law, zero for the empty vertex set. -/
def cayley : GraphLaws := fun n ↦ uniformOn {G : SimpleGraph (Fin n) | G.IsTree}

/-- 6.1. Exact one-root count divided by Cayley's number. -/
theorem cayley_pattern {r n : ℕ} (T : Pattern r) (v : Fin n) (h : T.k < n) :
    (cayley n).real (T.occurs v) =
      ((n - 1).descFactorial (T.k - 1) : ℝ) / T.symmetries *
      T.boundary * (↑(n - T.k + T.boundary) : ℝ) ^ (n - T.k - 1) / (n : ℝ) ^ (n - 2) := by
  sorry

/-- 6.1. Disjoint observations at fixed distinct labels. -/
theorem cayley_twice {r n : ℕ} (T : Pattern r) (v w : Fin n) (hvw : v ≠ w)
    (h : 2 * T.k ≤ n) :
    (cayley n).real (T.twice v w) =
      ((n - 2).descFactorial (2 * (T.k - 1)) : ℝ) / (T.symmetries : ℝ)^2 *
      (T.boundary : ℝ)^2 * (↑(n - 2 * T.k + 2 * T.boundary) : ℝ) ^ (n - 2 * T.k) /
        (n : ℝ) ^ (n - 2) := by
  sorry

/-- 6.2. Convergence in probability of a uniform tree's empirical rooted law. -/
theorem locally_cayley : LocallyInProbability cayley allVertices kestenTree := by
  sorry

end TauCetiRoadmap.LocalWeakConvergenceOfGraphs
