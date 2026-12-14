module

public import Mathlib
public import TauCeti.Combinatorics.ButcherTree.Basic
public import TauCeti.Combinatorics.Tree.Plane.Address
public import TauCeti.Combinatorics.Tree.LocallyFinite

/-!
# Markov branching trees

**This file is not the roadmap.** The specification is in `README.md`. These are suggested
interfaces for the main results. Theorems with `sorry` are targets. Definitions use the
pinned unordered trees and multisets, with a single ambient space for all first splits.
The address formulas are local copies from BienaymeGaltonWatsonTrees §2.3 and
ContinuumRandomTrees §3.1 at c52d9ca41, applied to zero-based words.
The index of a splitting law is always the size of the parent.
-/

@[expose] public section

noncomputable section

open Filter Topology MeasureTheory ProbabilityTheory Set TauCeti
open scoped ENNReal NNReal

namespace TauCetiRoadmap.MarkovBranchingTrees

/-- Finite unordered rooted trees. -/
abbrev Tree := TauCeti.ButcherTree

/-- Ambient space of splits, including the empty split. -/
abbrev Split := Multiset ℕ

/-- All subsets of the countable set of shapes are measurable. -/
scoped instance treeMeasurable : MeasurableSpace Tree := ⊤

/-- Discrete singletons of shapes. -/
scoped instance treeSingleton : MeasurableSingletonClass Tree := ⟨fun _ => trivial⟩

/-- All subsets of the countable set of finite splits are measurable. -/
scoped instance splitMeasurable : MeasurableSpace Split := ⊤

/-- Discrete singletons of splits. -/
scoped instance splitSingleton : MeasurableSingletonClass Split := ⟨fun _ => trivial⟩

/-- The tree with just a root. -/
def leaf : Tree := ButcherTree.node 0

/-- Count vertices with no children on a representative. -/
def orderedLeaves : OrderedTree → ℕ
  | .node m c => if m = 0 then 1 else ∑ i, orderedLeaves (c i)

/-- The number of leaves. -/
def leafCount (t : Tree) : ℕ := orderedLeaves t.out

/-- Keep all vertices within distance r of the root. -/
def trunc : ℕ → Tree → Tree
  | 0, _ => leaf
  | r + 1, t => ButcherTree.node (t.children.map (trunc r))

/-- The two ways of indexing the laws. -/
inductive Size where
  | leaves
  | vertices
  deriving DecidableEq

/-- Size of the tree, including the root in the vertex convention. -/
def size : Size → Tree → ℕ
  | .leaves => leafCount
  | .vertices => ButcherTree.order

/-- First split, retaining repeated sizes. -/
def rootSplit (b : Size) (t : Tree) : Split := t.children.map (size b)

/-- All positive parent sizes. -/
def allSizes : Set ℕ := {n | 0 < n}

/-- Allowed child sizes and their sum, with a terminal atom for a single leaf. -/
def Allowed (b : Size) (A : Set ℕ) (n : ℕ) (s : Split) : Prop :=
  (∀ i ∈ s, i ∈ A) ∧ match b with
  | .vertices => s.sum + 1 = n
  | .leaves => s.sum = n ∨ (n = 1 ∧ s = 0)

/-- Splitting laws on a possibly sparse set of parent sizes. -/
structure Valid (b : Size) (A : Set ℕ) (q : ℕ → Measure Split) : Prop where
  infinite : A.Infinite
  positive : A ⊆ allSizes
  one : 1 ∈ A
  prob : ∀ n ∈ A, IsProbabilityMeasure (q n)
  support : ∀ n ∈ A, ∀ᵐ s ∂q n, Allowed b A n s
  progress : b = .leaves → ∀ n ∈ A, q n {{n}} < 1

/-- Graft independent trees indexed by the occurrences of a list of parts. -/
def graftLaw (T : ℕ → Measure Tree) (l : List ℕ) : Measure Tree :=
  (Measure.pi (fun i : Fin l.length => T (l.get i))).map
    (fun f => ButcherTree.node (List.ofFn f : Multiset Tree))

/-- A Markov branching family specified by its laws on the admissible sizes. -/
structure IsFamily (b : Size) (A : Set ℕ) (q : ℕ → Measure Split)
    (T : ℕ → Measure Tree) : Prop extends Valid b A q where
  law : ∀ n ∈ A, IsProbabilityMeasure (T n)
  sized : ∀ n ∈ A, ∀ᵐ t ∂T n, size b t = n
  branch : ∀ n ∈ A, T n = (q n).bind (fun s => graftLaw T s.toList)

/-- Addresses in a plane representative, indexed from zero. -/
def vertices : OrderedTree → Finset (List ℕ)
  | .node m c => insert [] (Finset.univ.biUnion
      (fun i : Fin m => (vertices (c i)).image (fun w => i.val :: w)))

/-- Addresses of the leaves, including the root of the singleton tree. -/
def leaves : OrderedTree → Finset (List ℕ)
  | .node m c => if m = 0 then {[]} else Finset.univ.biUnion
      (fun i : Fin m => (leaves (c i)).image (fun w => i.val :: w))

/-! ## Shapes, representatives and first splits -/

/-- The quotient on the implemented plane carrier, with unit labels. -/
def forgetPlane (t : PlaneTree Unit) : Tree :=
  PlaneTree.rec' (motive := fun _ => Tree)
    (fun _ ts ih => ButcherTree.node ((ts.attach.map fun u => ih u.val u.property) : Multiset Tree)) t

/-- §1.1. Independent of the chosen representative. -/
theorem leafCount_mk (t : OrderedTree) : leafCount (ButcherTree.mk t) = orderedLeaves t := by
  sorry

/-- §1.1. Compatibility of the balls about the root. -/
theorem trunc_trunc (r s : ℕ) (t : Tree) : trunc r (trunc s t) = trunc (min r s) t := by
  sorry

/-- §1.2. The root sizes have a partition witness, except for leaf termination. -/
theorem partition_of_split (b : Size) (t : Tree) (h : b = .leaves → t ≠ leaf) :
    ∃ p : Nat.Partition (size b t - (if b = .vertices then 1 else 0)),
      p.parts = rootSplit b t := by
  sorry

/-- §1.3. Common prefix length from BienaymeGaltonWatsonTrees §2.3. -/
def commonPrefixLength : List ℕ → List ℕ → ℕ
  | a :: u, b :: v => if a = b then commonPrefixLength u v + 1 else 0
  | _, _ => 0

/-- Address distance from ContinuumRandomTrees §3.1. -/
def addressDist (u v : List ℕ) : ℕ :=
  u.length + v.length - 2 * commonPrefixLength u v

/-- Discrete σ-algebra on finite addresses. -/
scoped instance addressMeasurable : MeasurableSpace (List ℕ) := ⊤

/-- Uniform probability on the selected addresses. -/
def sampleLaw (b : Size) (t : OrderedTree) : Measure (List ℕ) :=
  Measure.uniformOfFinset (if b = .vertices then vertices t else leaves t)

/-- §1.3. A change of representative gives a single relabelling for both measures. -/
theorem representative_iso {s t : OrderedTree} (h : ButcherTree.mk s = ButcherTree.mk t) :
    ∃ f : List ℕ → List ℕ, Set.BijOn f (↑(vertices s)) (↑(vertices t)) ∧ f [] = [] ∧
      (∀ u ∈ vertices s, ∀ v ∈ vertices s, addressDist (f u) (f v) = addressDist u v) ∧
      ∀ b : Size, (sampleLaw b s).map f = sampleLaw b t := by
  sorry

/-- §1.3. Ulam–Harris addresses on plane trees start at one. -/
theorem plane_addresses (t : PlaneTree Unit) :
    ∃ s : OrderedTree, ButcherTree.mk s = forgetPlane t ∧
      (vertices s).image (List.map Nat.succ) = t.vertices.toFinset ∧
      (leaves s).image (List.map Nat.succ) =
        t.vertices.toFinset.filter (fun v => t.degreeAt v = 0) := by
  sorry

/-! ## Splitting and reconstruction -/

section Reconstruction

variable {b : Size} {A : Set ℕ} {q : ℕ → Measure Split} {T U : ℕ → Measure Tree}

/-- §2.1. Permuting occurrences preserves the grafted law. -/
theorem graftLaw_perm (hT : ∀ i ∈ A, IsProbabilityMeasure (T i))
    {l l' : List ℕ} (hl : ∀ i ∈ l, i ∈ A) (he : l.Perm l') :
    graftLaw T l = graftLaw T l' := by
  sorry

/-- §2.2. Existence even with unary stems of unbounded length. -/
theorem Valid.exists_family (h : Valid b A q) :
    ∃ T : ℕ → Measure Tree, IsFamily b A q T := by
  sorry

/-- §2.2. The recursion fixes the law on every admissible size. -/
theorem IsFamily.unique (h : IsFamily b A q T) (g : IsFamily b A q U) :
    Set.EqOn T U A := by
  sorry

/-- Attach a fresh unary root. -/
def unary (t : Tree) : Tree := ButcherTree.node {t}

/-- §2.2. The part of the law with at least k unary steps. -/
theorem IsFamily.stem {n : ℕ} (h : IsFamily .leaves A q T) (hn : n ∈ A) (k : ℕ) :
    (T n).restrict (Set.range (unary^[k])) =
      (q n {{n}}) ^ k • (T n).map (unary^[k]) := by
  sorry

/-- §2.2. A sure unary continuation cannot support a probability law on finite shapes. -/
theorem no_sure_unary (μ : Measure Tree) [IsProbabilityMeasure μ] :
    μ ≠ μ.map unary := by
  sorry

/-- §2.3. A joint law statement valid also at zero-probability splits. -/
theorem IsFamily.joint {n : ℕ} (h : IsFamily b A q T) (hn : n ∈ A)
    (s : Split) (E : Set Tree) :
    T n ({t | rootSplit b t = s} ∩ E) = q n {s} * graftLaw T s.toList E := by
  sorry

/-- §2.3. Recovery of the splitting law. -/
theorem IsFamily.map_split {n : ℕ} (h : IsFamily b A q T) (hn : n ∈ A) :
    (T n).map (rootSplit b) = q n := by
  sorry

end Reconstruction

/-! ## Layer 3. Sampling leaves -/

/-- §3.1. Clusters of descendant labels, with one occurrence per vertex. -/
abbrev Clusters (n : ℕ) := Multiset (Finset (Fin n))

/-- The discrete σ-algebra on finite multisets of clusters. -/
scoped instance clusterMeasurable (n : ℕ) : MeasurableSpace (Clusters n) := ⊤

/-- Descendant labels at each vertex, in a specified labelling. -/
def clusters {n : ℕ} (t : OrderedTree) (e : Fin n ≃ ↥(leaves t)) : Clusters n :=
  (vertices t).val.map fun v => Finset.univ.filter fun i => v <+: (e i).val

/-- Root and singleton clusters, laminarity, and exclusion of empty clusters. -/
def IsHierarchy {n : ℕ} (C : Clusters n) : Prop :=
  Finset.univ ∈ C ∧ (∀ i : Fin n, {i} ∈ C) ∧ (∀ B ∈ C, B.Nonempty) ∧
  ∀ B ∈ C, ∀ D ∈ C, B ⊆ D ∨ D ⊆ B ∨ Disjoint B D

/-- §3.1. Arbitrary positive multiplicities encode the unsuppressed chains. -/
theorem isHierarchy_iff {n : ℕ} (hn : 0 < n) (C : Clusters n) :
    IsHierarchy C ↔ ∃ (t : OrderedTree) (e : Fin n ≃ ↥(leaves t)), clusters t e = C := by
  sorry

/-- Average over label bijections. The measure vanishes for a wrong leaf count. -/
def labelLaw (n : ℕ) (t : OrderedTree) : Measure (Clusters n) :=
  (n.factorial : ℝ≥0∞)⁻¹ • ∑ e : Fin n ≃ ↥(leaves t), Measure.dirac (clusters t e)

/-- Uniformly label the leaves given the tree. -/
def labelled (T : ℕ → Measure Tree) (n : ℕ) : Measure (Clusters n) :=
  (T n).bind fun t => labelLaw n t.out

/-- Keep the root and every vertex on a path to a retained label. -/
def spanLabels {k n : ℕ} (f : Fin k ↪ Fin n) (C : Clusters n) : Clusters k :=
  (C.map (fun B => Finset.univ.filter fun i => f i ∈ B)).filter (· ≠ ∅)

/-- The construction is independent of the order of the children. -/
theorem labelLaw_congr (n : ℕ) {s t : OrderedTree} (h : ButcherTree.mk s = ButcherTree.mk t) :
    labelLaw n s = labelLaw n t := by sorry

/-- Equality of cluster multisets recovers even the lengths of unary stems. -/
theorem mk_eq_of_clusters_eq {n : ℕ} {s t : OrderedTree}
    (e : Fin n ≃ ↥(leaves s)) (f : Fin n ≃ ↥(leaves t)) (h : clusters s e = clusters t f) :
    ButcherTree.mk s = ButcherTree.mk t := by sorry

/-- Sampling distinct leaves in a specified order depends only on the sample size. -/
theorem spanLabels_exchangeable (T : ℕ → Measure Tree) {k n : ℕ} (f g : Fin k ↪ Fin n) :
    (labelled T n).map (spanLabels f) = (labelled T n).map (spanLabels g) := by sorry

/-- Remove one root occurrence. Maximal remaining clusters are the root blocks. -/
def rootBlocks {n : ℕ} (C : Clusters n) : Finset (Finset (Fin n)) :=
  let D := (C.erase Finset.univ).toFinset
  D.filter fun B => ∀ B' ∈ D, B ⊆ B' → B = B'

/-- The probability of a labelled root partition, accounting for repeated sizes. -/
theorem labelled_root {A : Set ℕ} {q : ℕ → Measure Split} {T : ℕ → Measure Tree}
    (h : IsFamily .leaves A q T) {n : ℕ} (hn : n ∈ A)
    (π : Finpartition (Finset.univ : Finset (Fin n))) :
    let s : Split := π.parts.val.map Finset.card
    labelled T n {C | rootBlocks C = π.parts} =
      q n {s} * (s.map Nat.factorial).prod * (∏ j ∈ s.toFinset, (s.count j).factorial) /
        n.factorial := by sorry

/-- Joint atom form of independence of the labelled children given the root blocks. -/
theorem labelled_branch {A : Set ℕ} {q : ℕ → Measure Split} {T : ℕ → Measure Tree}
    (h : IsFamily .leaves A q T) {n : ℕ} (hn : n ∈ A)
    (t : OrderedTree) (e : Fin n ≃ ↥(leaves t)) :
    let C := clusters t e
    labelled T n {C} = labelled T n {D | rootBlocks D = rootBlocks C} *
      ∏ B ∈ rootBlocks C, labelled T B.card
        {spanLabels (B.orderEmbOfFin rfl).toEmbedding (C.erase Finset.univ)} := by sorry

/-- §3.2. Delete the last label and contract unary vertices, including a unary root. -/
def deleteLast {n : ℕ} (C : Clusters (n + 1)) : Clusters n :=
  (spanLabels Fin.castSuccEmb C).toFinset.val

/-- Projectivity under uniform deletion, for trees with no unary vertices. -/
def SamplingConsistent (T : ℕ → Measure Tree) : Prop :=
  ∀ n : ℕ, 0 < n → (labelled T (n + 1)).map deleteLast = labelled T n

/-- Root split after deleting in a part of size j. A collapsed root exposes a fresh split. -/
def afterDeletion (q : ℕ → Measure Split) (n : ℕ) (s : Split) (j : ℕ) : Measure Split :=
  let r := if j = 1 then s.erase j else (j - 1) ::ₘ s.erase j
  if r.card = 1 then q n else Measure.dirac r

/-- Average over occurrences, with probabilities proportional to their sizes. -/
def deletedSplit (q : ℕ → Measure Split) (n : ℕ) : Measure Split :=
  (q (n + 1)).bind fun s =>
    (s.map fun j : ℕ => ((j : ℝ≥0∞) / (n + 1 : ℝ≥0∞)) • afterDeletion q n s j).sum

/-- Exact first-split criterion for sampling consistency. -/
theorem samplingConsistent_iff {q : ℕ → Measure Split} {T : ℕ → Measure Tree}
    (h : IsFamily .leaves allSizes q T) (hu : ∀ n : ℕ, 0 < n → q n {{n}} = 0) :
    SamplingConsistent T ↔ ∀ n : ℕ, 0 < n → deletedSplit q n = q n := by sorry

/-- §3.3. Count leaves below the tagged ancestor, setting the count to zero past the tip. -/
def tagCount (t : Tree) (u : List ℕ) (k : ℕ) : ℕ :=
  if k ≤ u.length then ((leaves t.out).filter fun v => u.take k <+: v).card else 0

/-- Path law for a uniformly chosen leaf, averaging over addresses before forgetting the tree. -/
def tagged (μ : Measure Tree) : Measure (ℕ → ℕ) :=
  μ.bind fun t => (leafCount t : ℝ≥0∞)⁻¹ •
    ∑ u ∈ leaves t.out, Measure.dirac (tagCount t u)

/-- One-step probabilities including holding at one leaf and absorption at zero. -/
def tagProb (q : ℕ → Measure Split) (i j : ℕ) : ℝ≥0∞ :=
  if i = 0 then if j = 0 then 1 else 0
  else if j = 0 then q i {0}
  else ∫⁻ s, (s.count j : ℝ≥0∞) * j / i ∂q i

/-- Markov property on finite histories, including histories of probability zero. -/
theorem tag_markov {A : Set ℕ} {q : ℕ → Measure Split} {T : ℕ → Measure Tree}
    (h : IsFamily .leaves A q T) {n : ℕ} (hn : n ∈ A)
    (k : ℕ) (x : ℕ → ℕ) (j : ℕ) :
    let E := {p : ℕ → ℕ | ∀ r ≤ k, p r = x r}
    tagged (T n) (E ∩ {p | p (k+1) = j}) =
      tagged (T n) E * tagProb q (x k) j := by sorry

/-- The first zero occurs one step after the height of the tagged leaf. -/
theorem tag_absorbed_iff (t : Tree) {u : List ℕ} (hu : u ∈ leaves t.out) (k : ℕ) :
    tagCount t u k = 0 ↔ u.length + 1 ≤ k := by sorry

/-! ## 4.1. Conditioned Bienaymé–Galton–Watson trees -/

/-- The finite part of the tree law after erasing plane order. -/
def unorderedBGW (μ : Measure ℕ) : Measure Tree :=
  Measure.sum fun t : PlaneTree Unit =>
    (t.vertices.map fun v => μ {t.degreeAt v}).prod • Measure.dirac (forgetPlane t)

/-- Finite-tree size probabilities, allowing a defective law. -/
def bgwMass (b : Size) (μ : Measure ℕ) (n : ℕ) : ℝ≥0∞ :=
  unorderedBGW μ {t | size b t = n}

/-- Conditioning on the selected count. -/
def bgwFamily (b : Size) (μ : Measure ℕ) (n : ℕ) : Measure Tree :=
  ProbabilityTheory.cond (unorderedBGW μ) {t | size b t = n}

/-- Number of distinct orders of a multiset of sizes. -/
def arrangements (s : Split) : ℕ :=
  s.card.factorial / ∏ j ∈ s.toFinset, (s.count j).factorial

/-- Candidate split probabilities as an unordered multinomial mixture. -/
def bgwSplit (b : Size) (μ : Measure ℕ) (n : ℕ) : Measure Split :=
  Measure.sum fun s : Split => by
    classical
    exact (if Allowed b allSizes n s then
      (arrangements s : ℝ≥0∞) * μ {s.card} * (s.map (bgwMass b μ)).prod / bgwMass b μ n
      else 0) • Measure.dirac s

/-- §4.1. Both conditionings, along exactly the sizes of positive mass. -/
theorem isFamily_bgw (b : Size) (μ : Measure ℕ) [IsProbabilityMeasure μ]
    (h₀ : 0 < μ {0}) (h₂ : ∃ k : ℕ, 2 ≤ k ∧ 0 < μ {k}) :
    IsFamily b {n | 0 < bgwMass b μ n} (bgwSplit b μ) (bgwFamily b μ) := by
  sorry

/-! ## 4.2–4.4 Binary models -/

/-- Push the weights of ordered splits to unordered pairs. Size one terminates. -/
def binarySplit (p : ℕ → ℕ → ℝ) (n : ℕ) : Measure Split :=
  if n = 1 then Measure.dirac 0 else
    ∑ k ∈ Finset.Ico 1 n, ENNReal.ofReal (p n k) • Measure.dirac ({k, n - k} : Split)

/-- Symmetric probabilities for the first of two children. -/
def BinaryProb (p : ℕ → ℕ → ℝ) : Prop :=
  ∀ n : ℕ, 2 ≤ n → (∑ k ∈ Finset.Ico 1 n, p n k) = 1 ∧
    ∀ k ∈ Finset.Ico 1 n, 0 ≤ p n k ∧ p n k = p n (n - k)

/-- §4.2. First splits for unordered binary trees. -/
theorem valid_binarySplit {p : ℕ → ℕ → ℝ} (hp : BinaryProb p) :
    Valid .leaves allSizes (binarySplit p) := by sorry

/-- §4.2. The two child occurrences both count in the tagged chain, even at a tie. -/
theorem tagProb_binarySplit {p : ℕ → ℕ → ℝ} (hp : BinaryProb p)
    {n k : ℕ} (hk : k ∈ Finset.Ico 1 n) :
    tagProb (binarySplit p) n k = ENNReal.ofReal (2 * p n k * k / n) := by sorry

/-- §4.2. A scalar test for uniform deletion in the binary case. -/
theorem samplingConsistent_binary_iff {p : ℕ → ℕ → ℝ} (hp : BinaryProb p)
    {T : ℕ → Measure Tree} (hT : IsFamily .leaves allSizes (binarySplit p) T) :
    SamplingConsistent T ↔ ∀ a b : ℕ, 0 < a → 0 < b →
      let n := a + b
      ((n : ℝ) + 1 - 2 * p (n + 1) 1) * p n a =
        ((a : ℝ) + 1) * p (n + 1) (a + 1) + ((b : ℝ) + 1) * p (n + 1) a := by sorry

/-- Unnormalised weight of the ordered split at k in Aldous's model. -/
def betaWeight (β : ℝ) (n k : ℕ) : ℝ :=
  Real.Gamma (k + β + 1) * Real.Gamma ((↑(n - k) : ℝ) + β + 1) /
    ((k.factorial : ℝ) * (n - k).factorial)

/-- The normaliser sums over both orders, counting a tie once. -/
def betaZ (β : ℝ) (n : ℕ) : ℝ := ∑ k ∈ Finset.Ico 1 n, betaWeight β n k

/-- 4.2 Aldous's β-splitting probabilities. -/
def betaSplit (β : ℝ) : ℕ → Measure Split :=
  binarySplit fun n k => betaWeight β n k / betaZ β n

/-- 4.2 Admissibility for every β > −2. -/
theorem valid_betaSplit (β : ℝ) (hβ : -2 < β) :
    Valid .leaves allSizes (betaSplit β) := by sorry

/-- 4.2 Uniform leaf deletion for the β-splitting family. -/
theorem samplingConsistent_betaSplit (β : ℝ) (hβ : -2 < β) (T : ℕ → Measure Tree)
    (hT : IsFamily .leaves allSizes (betaSplit β) T) : SamplingConsistent T := by sorry

/-- 4.3 Ford's product, including the empty product at one. -/
def fordProduct (α : ℝ) (n : ℕ) : ℝ := ∏ j ∈ Finset.Ico 1 n, ((j : ℝ) - α)

/-- Ford's unordered split law, with the comb endpoint defined separately. -/
def fordSplit (α : ℝ) (n : ℕ) : Measure Split :=
  if α = 1 ∧ 2 ≤ n then Measure.dirac ({1, n - 1} : Split) else
    binarySplit (fun m k =>
      fordProduct α k * fordProduct α (m - k) / fordProduct α m *
        (α / 2 * m.choose k + (1 - 2 * α) * (m - 2).choose (k - 1))) n

open scoped Classical in
/-- Each vertex supplies an insertion site just above it, including the virtual root edge. -/
def fordSites (α : ℝ) : ℕ → Tree → Multiset (Tree × ℝ)
  | 0, _ => 0
  | r + 1, t =>
    (ButcherTree.node {t, leaf}, if t.children = 0 then 1 - α else α) ::ₘ
      (t.children.bind fun u => (fordSites α r u).map fun z =>
        (ButcherTree.node (z.1 ::ₘ t.children.erase u), z.2))

/-- The first insertion is deterministic, including at α = 1. -/
def fordStep (α : ℝ) (t : Tree) : Measure Tree :=
  if t.order = 1 then Measure.dirac (ButcherTree.node {leaf, leaf}) else
    ((fordSites α t.order t).map fun z =>
      ENNReal.ofReal (z.2 / ((leafCount t : ℝ) - α)) • Measure.dirac z.1).sum

/-- Law after growth to n leaves. Only positive sizes are used. -/
def fordGrowth (α : ℝ) : ℕ → Measure Tree
  | 0 => 0
  | 1 => Measure.dirac leaf
  | n + 2 => (fordGrowth α (n + 1)).bind (fordStep α)

/-- 4.3 Insertion and recursive splitting give the same laws. -/
theorem isFamily_fordGrowth (α : ℝ) (hα : α ∈ Set.Icc (0 : ℝ) 1) :
    IsFamily .leaves allSizes (fordSplit α) (fordGrowth α) := by sorry

/-- 4.3 All Ford models are consistent under uniform leaf deletion. -/
theorem samplingConsistent_fordGrowth (α : ℝ) (hα : α ∈ Set.Icc (0 : ℝ) 1) :
    SamplingConsistent (fordGrowth α) := by sorry

/-- 4.3 The Yule and Rémy coincidences at positive sizes. -/
theorem fordSplit_special (n : ℕ) (hn : 0 < n) :
    fordSplit 0 n = betaSplit 0 n ∧ fordSplit (1 / 2) n = betaSplit (-3 / 2) n := by sorry

/-- 4.4 Cayley disconnection probabilities with the first edge oriented uniformly. -/
def cayleySplit : ℕ → Measure Split :=
  binarySplit fun n k =>
    (n.choose k : ℝ) * (k : ℝ) ^ (k - 1) * (↑(n - k) : ℝ) ^ (n - k - 1) /
      (2 * (↑(n - 1) : ℝ) * (n : ℝ) ^ (n - 2))

/-- A forest state records the component and the tree of cuts seen from each vertex. -/
def joinCut {n : ℕ} (e : Fin n × Fin n)
    (f : Fin n → Finset (Fin n) × Tree) (v : Fin n) : Finset (Fin n) × Tree :=
  let s := (f e.1).1 ∪ (f e.2).1
  if v ∈ s then (s, ButcherTree.node {(f e.1).2, (f e.2).2}) else f v

/-- Apply the inverse cuts from last to first. Use the final component of vertex zero. -/
def cutTree {n : ℕ} (e : Fin (n - 1) → Fin n × Fin n) : Tree :=
  if hn : 0 < n then
    ((List.ofFn e).foldr joinCut (fun v => ({v}, leaf)) ⟨0, hn⟩).2
  else leaf

open scoped Classical in
/-- Average over all ordered, oriented edge lists spanning a tree. -/
def cayleyCuts (n : ℕ) : Measure Tree :=
  let E := Finset.univ.filter fun e : Fin (n - 1) → Fin n × Fin n =>
    (SimpleGraph.fromEdgeSet (Set.range fun i => Sym2.mk (e i).1 (e i).2)).IsTree
  (E.card : ℝ≥0∞)⁻¹ • ∑ e ∈ E, Measure.dirac (cutTree e)

/-- 4.4 The cut tree of a uniform Cayley tree is Markov branching by leaves. -/
theorem isFamily_cayleyCuts :
    IsFamily .leaves allSizes cayleySplit cayleyCuts := by sorry

/-- 4.4 Uniform deletion already fails between sizes five and four. -/
theorem not_samplingConsistent_cayleyCuts : ¬ SamplingConsistent cayleyCuts := by sorry

/-! ## Layer 5. Local limits -/

/-- Finite shapes have the discrete topology. -/
scoped instance treeTopology : TopologicalSpace Tree := ⊥

/-- The selected topology is discrete. -/
scoped instance treeDiscrete : DiscreteTopology Tree := ⟨rfl⟩

/-- Open sets are measurable on finite shapes. -/
scoped instance treeOpens : OpensMeasurableSpace Tree := ⟨fun _ _ => trivial⟩

/-- Finite splits have the discrete topology. -/
scoped instance splitTopology : TopologicalSpace Split := ⊥

/-- Finite multisets with finite or infinite entries. -/
abbrev Profile := Multiset ℕ∞

/-- Retain the degree even at cap zero. -/
def cap (K : ℕ) (s : Profile) : Split := s.map fun j => (min j (K : ℕ∞)).toNat

/-- Capped coordinates define the topology. -/
scoped instance profileTopology : TopologicalSpace Profile :=
  TopologicalSpace.induced (fun s => fun K => cap K s) inferInstance

/-- All subsets of the countable space of profiles are measurable. -/
scoped instance profileMeasurable : MeasurableSpace Profile := ⊤

/-- The opens are measurable in the full σ-algebra. -/
scoped instance profileOpens : OpensMeasurableSpace Profile := ⟨fun _ _ => trivial⟩

/-- Include an ordinary split in the profile space. -/
def includeSplit (s : Split) : Profile := s.map Nat.cast

/-- A locally finite unordered tree represented by its finite balls. -/
def Coherent (x : ℕ → Tree) : Prop := ∀ r k, trunc r (x k) = x (min r k)

/-- Forget sibling order in each ball of a locally finite plane tree. -/
def planeBall : ℕ → LocallyFiniteTree → Tree
  | 0, _ => leaf
  | r + 1, t => ButcherTree.node
      (List.ofFn (fun i : Fin t.rootDegree => planeBall r (t.child (i.val + 1))) : Multiset Tree)

/-- §5.1. Forgetting order is continuous and gives exactly the coherent sequences. -/
theorem planeBall_quotient :
    Continuous (fun t : LocallyFiniteTree => fun r => planeBall r t) ∧
    Set.range (fun t : LocallyFiniteTree => fun r => planeBall r t) = {x | Coherent x} := by
  sorry

/-- 5.1 Weak convergence on profiles. -/
theorem tendsto_profile_iff (μ : ℕ → ProbabilityMeasure Profile) (ν : ProbabilityMeasure Profile) :
    Tendsto μ atTop (𝓝 ν) ↔ ∀ K s,
      Tendsto (fun n => (μ n : Measure Profile) {x | cap K x = s}) atTop
        (𝓝 ((ν : Measure Profile) {x | cap K x = s})) := by sorry

/-- 5.1 Weak convergence for laws carried by coherent balls. -/
theorem tendsto_balls_iff (hc : Countable Tree)
    (μ : ℕ → ProbabilityMeasure (ℕ → Tree)) (ν : ProbabilityMeasure (ℕ → Tree))
    (hμ : ∀ n, ∀ᵐ x ∂(μ n : Measure (ℕ → Tree)), Coherent x)
    (hν : ∀ᵐ x ∂(ν : Measure (ℕ → Tree)), Coherent x) :
    Tendsto μ atTop (𝓝 ν) ↔ ∀ r t,
      Tendsto (fun n => (μ n : Measure (ℕ → Tree)) {x | x r = t}) atTop
        (𝓝 ((ν : Measure (ℕ → Tree)) {x | x r = t})) := by sorry

/-- An infinite child is required and every finite size must be admissible. -/
def AdmissibleProfile (A : Set ℕ) (Q : Measure Profile) : Prop :=
  IsProbabilityMeasure Q ∧ ∀ᵐ s ∂Q, ⊤ ∈ s ∧ ∀ j ∈ s, j = ⊤ ∨ j.toNat ∈ A

/-- Radius-r ball of a single child indexed by a finite or infinite size. -/
def childBall (T : ℕ → Measure Tree) (L : Measure (ℕ → Tree)) (r : ℕ) (j : ℕ∞) :
    Measure Tree := if j = ⊤ then L.map (fun x => x r) else (T j.toNat).map (trunc r)

/-- Concatenate one independent ball per occurrence. -/
def nextBall (T : ℕ → Measure Tree) (L : Measure (ℕ → Tree)) (r : ℕ) (l : List ℕ∞) :
    Measure Tree :=
  (Measure.pi (fun i : Fin l.length => childBall T L r (l.get i))).map
    (fun f => ButcherTree.node (List.ofFn f : Multiset Tree))

/-- The branching law at infinity, specified simultaneously at every radius. -/
structure InfiniteLaw (T : ℕ → Measure Tree) (Q : Measure Profile)
    (L : Measure (ℕ → Tree)) : Prop where
  prob : IsProbabilityMeasure L
  balls : ∀ᵐ x ∂L, Coherent x
  branch : ∀ r, L.map (fun x => x (r + 1)) = Q.bind (fun s => nextBall T L r s.toList)

section LocalLimits

variable {b : Size} {A : Set ℕ} {q : ℕ → Measure Split} {T : ℕ → Measure Tree}
  {Q : Measure Profile} {L : Measure (ℕ → Tree)}

/-- 5.2 Existence and uniqueness of the infinite branching law. -/
theorem existsUnique_infiniteLaw (h : IsFamily b A q T) (hQ : AdmissibleProfile A Q) :
    ∃! M, InfiniteLaw T Q M := by sorry

/-- 5.2 The ball orders are unbounded almost surely. -/
theorem infiniteLaw_infinite (h : IsFamily b A q T) (hQ : AdmissibleProfile A Q)
    (hL : InfiniteLaw T Q L) : ∀ᵐ x ∂L, ∀ r, r < (x r).order := by sorry

/-- Read the profile visible at depth r + 1, marking children that reach its boundary. -/
def visibleProfile (b : Size) (r : ℕ) (x : ℕ → Tree) : Profile := by
  classical
  exact (x (r + 1)).children.map fun t =>
    if r = 0 ∨ trunc (r - 1) t ≠ t then ⊤ else (size b t : ℕ∞)

/-- §5.2. The eventual profile and any fixed ball have the mixture's joint law. -/
theorem infiniteLaw_joint (h : IsFamily b A q T) (hQ : AdmissibleProfile A Q)
    (hL : InfiniteLaw T Q L) (s : Profile) (k : ℕ) (E : Set Tree) :
    L {x | (∀ᶠ r : ℕ in atTop, visibleProfile b r x = s) ∧ x (k + 1) ∈ E} =
      Q {s} * nextBall T L k s.toList E := by
  sorry

/-- Convergence along the admissible parent sizes, tested by all caps. -/
def SplitLimit (A : Set ℕ) (q : ℕ → Measure Split) (Q : Measure Profile) : Prop :=
  ∀ K s, Tendsto (fun n => q n {p | cap K (includeSplit p) = s}) (atTop ⊓ 𝓟 A)
    (𝓝 (Q {x | cap K x = s}))

/-- Local convergence along the admissible parent sizes. -/
def LocalLimit (A : Set ℕ) (T : ℕ → Measure Tree) (L : Measure (ℕ → Tree)) : Prop :=
  ∀ r t, Tendsto (fun n => T n {u | trunc r u = t}) (atTop ⊓ 𝓟 A) (𝓝 (L {x | x r = t}))

/-- 5.3 Pagnard's local limit theorem. -/
theorem localLimit_of_splitLimit (h : IsFamily b A q T) (hQ : AdmissibleProfile A Q)
    (hL : InfiniteLaw T Q L) (hs : SplitLimit A q Q) : LocalLimit A T L := by sorry

/-- 5.3 The converse for trees indexed by vertices. -/
theorem splitLimit_of_localLimit (h : IsFamily .vertices A q T) (hQ : AdmissibleProfile A Q)
    (hL : InfiniteLaw T Q L) (ht : LocalLimit A T L) : SplitLimit A q Q := by sorry

/-- At each spine vertex identify the root of its decoration with that vertex. -/
def decorate : ℕ → (ℕ → Tree) → Tree
  | 0, _ => leaf
  | r + 1, f => ButcherTree.node (decorate r (fun i => f (i + 1)) ::ₘ
      (f 0).children.map (trunc r))

/-- Finite trees of side branches with a common auxiliary root. -/
def decorationLaw (T : ℕ → Measure Tree) (Q : Measure Profile) : Measure Tree :=
  Q.bind fun s => graftLaw T ((s.erase ⊤).map ENat.toNat).toList

/-- 5.4 Independent identically distributed decorations of a single spine. -/
theorem infiniteLaw_spine (h : IsFamily b A q T) (hQ : AdmissibleProfile A Q)
    (hL : InfiniteLaw T Q L) (h1 : ∀ᵐ s ∂Q, s.count ⊤ = 1) :
    L = (Measure.infinitePi (fun _ : ℕ => decorationLaw T Q)).map
      (fun f => fun r => decorate r f) := by sorry

/-- 5.4 The atom test for one infinite part. -/
theorem splitLimit_iff_onePart (h : Valid b A q) (hQ : AdmissibleProfile A Q)
    (h1 : ∀ᵐ s ∂Q, s.count ⊤ = 1) :
    SplitLimit A q Q ↔ ∀ s : Split,
      Tendsto (fun n => q n {((if b = .leaves then n else n - 1) - s.sum) ::ₘ s})
        (atTop ⊓ 𝓟 A) (𝓝 (Q {⊤ ::ₘ includeSplit s})) := by sorry

/-- The limiting first split for Aldous's β-splitting model. -/
def betaProfile (β : ℝ) : Measure Profile :=
  if -1 ≤ β then Measure.dirac {⊤, ⊤} else
    Measure.sum fun j : ℕ =>
      ENNReal.ofReal ((-1 - β) * Real.Gamma ((j : ℝ) + 2 + β) /
        (Real.Gamma (2 + β) * (j + 1).factorial)) • Measure.dirac {⊤, (↑(j + 1) : ℕ∞)}

/-- 5.5 Local phase transition at β = −1. -/
theorem betaProfile_limit (β : ℝ) (hβ : -2 < β) :
    AdmissibleProfile allSizes (betaProfile β) ∧
    SplitLimit allSizes (betaSplit β) (betaProfile β) := by sorry

/-- Finite balls of the complete infinite binary tree. -/
def fullBinary : ℕ → Tree
  | 0 => leaf
  | r + 1 => ButcherTree.node {fullBinary r, fullBinary r}

/-- 5.5 The deterministic limit throughout the regime β ≥ −1. -/
theorem beta_fullBinary (β : ℝ) (hβ : -1 ≤ β)
    (h : IsFamily .leaves allSizes (betaSplit β) T) :
    InfiniteLaw T (betaProfile β) (Measure.dirac fullBinary) ∧
    LocalLimit allSizes T (Measure.dirac fullBinary) := by sorry

end LocalLimits

end TauCetiRoadmap.MarkovBranchingTrees
