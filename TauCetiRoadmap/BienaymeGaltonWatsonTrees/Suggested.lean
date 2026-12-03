import Mathlib
import TauCeti.MeasureTheory.Group.Convolution.Power
import TauCeti.MeasureTheory.Measure.Weighted
import TauCetiRoadmap.PopulationDynamics.Suggested
import TauCetiRoadmap.RungeKuttaOrderTheoryAndBSeries.Suggested

/-!
# Random plane trees and Bienaymé–Galton–Watson trees: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need; every definition has a real body. The README's remaining targets, API
lists and Checks are not restated.

Conventions (README, Conventions). A finite plane tree is a root with the ordered list of the
subtrees of its children (`PlaneTree.node`); a forest is a list of trees. A locally finite plane
tree is an Ulam–Harris degree function `d : List ℕ → ℕ`: addresses are words of positive integers,
the root is `[]`, the children of `u` are `u ++ [j]` for `1 ≤ j ≤ d u`, and `d` vanishes off the
vertex set (`IsCanonical`). Depth-first order is the lexicographic order of addresses. The
Łukasiewicz path of a word `w` of child counts is `W_k = ∑_{i < k} (w_i - 1)`, so that a tree with
`n` vertices has `W_0 = 0, …, W_n = -1` (Le Gall, §1.1). Offspring laws are probability measures
`ν` on `ℕ`, with the mean `offspringMean ν` of PopulationDynamics; PopulationDynamics'
`IsGaltonWatson` is the Bienaymé–Galton–Watson (BGW) process of generation sizes. Identities
between probabilities are stated in `ℝ≥0∞`. A finite variance is `MemLp (fun k ↦ (k : ℝ)) 2 ν`
with the real `Var`; where the variance may be infinite, the extended `eVar` is used.

Suppliers used by the statements: PopulationDynamics `offspringMean`, `IsGaltonWatson` and
`extinctionProb` (imported from its `Suggested.lean`); RungeKuttaOrderTheoryAndBSeries
`OrderedTree` (imported from its `Suggested.lean`); Tau Ceti `Measure.convolutionPower` and
`Measure.weighted`; Mathlib `Measure.infinitePi`, `Measure.pi`, `ProbabilityTheory.cond`,
`Measure.tilted`, `geometricMeasure`, `variance`, `evariance`, `catalan`, `DyckWord`,
`List.rotate`, `PolishSpace`, `BorelSpace`.
-/

noncomputable section

open Filter Topology MeasureTheory ProbabilityTheory Set
open scoped NNReal ENNReal BoundedContinuousFunction

namespace TauCetiRoadmap.BienaymeGaltonWatsonTrees

open TauCetiRoadmap.PopulationDynamics

/-! ## Layer 1: plane trees -/

/-- 1.1: finite plane trees: a root together with the ordered list of the subtrees rooted at its
children. -/
inductive PlaneTree : Type
  | node (children : List PlaneTree) : PlaneTree

/-- 1.1: plane forests: ordered lists of plane trees. -/
abbrev PlaneForest : Type := List PlaneTree

/-- 1.1: every set of finite plane trees is measurable (the type is countable). -/
instance : MeasurableSpace PlaneTree := ⊤

namespace PlaneTree

/-- 1.1: the tree with one vertex. -/
def leaf : PlaneTree := node []

/-- 1.1: the ordered list of the subtrees rooted at the children of the root. -/
def children : PlaneTree → List PlaneTree
  | node ts => ts

end PlaneTree

mutual
/-- 2.1: the numbers of children of the vertices, in depth-first order. -/
def PlaneTree.degrees : PlaneTree → List ℕ
  | .node ts => ts.length :: PlaneForest.degrees ts
/-- 2.1: the depth-first list of numbers of children of a forest: the concatenation of those of
its trees. -/
def PlaneForest.degrees : List PlaneTree → List ℕ
  | [] => []
  | t :: ts => t.degrees ++ PlaneForest.degrees ts
end

mutual
/-- 2.2: the height function: the depths of the vertices, in depth-first order. -/
def PlaneTree.heights : PlaneTree → List ℕ
  | .node ts => 0 :: (PlaneForest.heights ts).map (· + 1)
/-- 2.2: the height function of a forest: the concatenation of those of its trees. -/
def PlaneForest.heights : List PlaneTree → List ℕ
  | [] => []
  | t :: ts => t.heights ++ PlaneForest.heights ts
end

mutual
/-- 1.1: the Ulam–Harris addresses of the vertices, in depth-first order; the root is `[]` and
the `j`-th child of `u` is `u ++ [j]`, `j ≥ 1`. -/
def PlaneTree.vertices : PlaneTree → List (List ℕ)
  | .node ts => [] :: PlaneForest.verticesFrom ts 1
/-- 1.1: the addresses of the vertices of a forest whose first tree is numbered `i`. -/
def PlaneForest.verticesFrom : List PlaneTree → ℕ → List (List ℕ)
  | [], _ => []
  | t :: ts, i => t.vertices.map (i :: ·) ++ PlaneForest.verticesFrom ts (i + 1)
end

mutual
/-- 1.1: the number of children of the vertex at address `u`, and `0` if `u` is not a vertex. -/
def PlaneTree.degreeAt : PlaneTree → List ℕ → ℕ
  | .node ts, [] => ts.length
  | .node ts, j :: u => PlaneForest.degreeAt ts j u
/-- 1.1: `degreeAt` in the `j`-th tree (`j ≥ 1`) of a forest. -/
def PlaneForest.degreeAt : List PlaneTree → ℕ → List ℕ → ℕ
  | [], _, _ => 0
  | _ :: _, 0, _ => 0
  | t :: _, 1, u => t.degreeAt u
  | _ :: ts, j + 2, u => PlaneForest.degreeAt ts (j + 1) u
end

mutual
/-- 1.1: the fringe subtree rooted at the vertex with address `u`, or `none`. -/
def PlaneTree.fringe? : PlaneTree → List ℕ → Option PlaneTree
  | t, [] => some t
  | .node ts, j :: u => PlaneForest.fringe? ts j u
/-- 1.1: `fringe?` in the `j`-th tree (`j ≥ 1`) of a forest. -/
def PlaneForest.fringe? : List PlaneTree → ℕ → List ℕ → Option PlaneTree
  | [], _, _ => none
  | _ :: _, 0, _ => none
  | t :: _, 1, u => t.fringe? u
  | _ :: ts, j + 2, u => PlaneForest.fringe? ts (j + 1) u
end

mutual
/-- 1.1: `t.graft u s` replaces the fringe subtree at the vertex `u` by `s` (and is `t` if `u`
is not a vertex); at a leaf `u` it is the grafting `t ⊛_u s` of Abraham–Delmas. -/
def PlaneTree.graft : PlaneTree → List ℕ → PlaneTree → PlaneTree
  | _, [], s => s
  | .node ts, j :: u, s => .node (PlaneForest.graft ts j u s)
/-- 1.1: `graft` in the `j`-th tree (`j ≥ 1`) of a forest. -/
def PlaneForest.graft : List PlaneTree → ℕ → List ℕ → PlaneTree → List PlaneTree
  | [], _, _, _ => []
  | t :: ts, 0, _, _ => t :: ts
  | t :: ts, 1, u, s => t.graft u s :: ts
  | t :: ts, j + 2, u, s => t :: PlaneForest.graft ts (j + 1) u s
end

mutual
/-- 2.3: the contour sequence `C_0, …, C_{2(|t| - 1)}`: the depths visited by the depth-first
walk that crosses every edge twice. -/
def PlaneTree.contour : PlaneTree → List ℕ
  | .node ts => 0 :: PlaneForest.childContour ts
/-- 2.3: the part of a contour sequence after the root, for the forest of children of the root. -/
def PlaneForest.childContour : List PlaneTree → List ℕ
  | [] => []
  | t :: ts => t.contour.map (· + 1) ++ 0 :: PlaneForest.childContour ts
end

mutual
/-- 2.3: the contour walk with values in addresses: the vertices visited by the depth-first
walk, so that `contour` is its sequence of depths. -/
def PlaneTree.contourAddresses : PlaneTree → List (List ℕ)
  | .node ts => [] :: PlaneForest.childContourAddresses ts 1
/-- 2.3: the part of the address-valued contour after the root, for the forest of children of
the root, whose first tree is numbered `i`. -/
def PlaneForest.childContourAddresses : List PlaneTree → ℕ → List (List ℕ)
  | [], _ => []
  | t :: ts, i =>
    t.contourAddresses.map (i :: ·) ++ [] :: PlaneForest.childContourAddresses ts (i + 1)
end

mutual
/-- 2.3: the contour as up and down steps: `U` along an edge away from the root, `D` back. -/
def PlaneTree.dyckSteps : PlaneTree → List DyckStep
  | .node ts => PlaneForest.dyckSteps ts
/-- 2.3: the steps of the contour of `node f`, for a forest `f`. -/
def PlaneForest.dyckSteps : List PlaneTree → List DyckStep
  | [] => []
  | t :: ts => (DyckStep.U :: t.dyckSteps ++ [DyckStep.D]) ++ PlaneForest.dyckSteps ts
end

mutual
/-- 2.3: the mirror image of a tree: the order of the children is reversed at every vertex. -/
def PlaneTree.mirror : PlaneTree → PlaneTree
  | .node ts => .node (PlaneForest.mirror ts)
/-- 2.3: the mirror image of a forest: the mirrors of its trees, in reverse order. -/
def PlaneForest.mirror : List PlaneTree → List PlaneTree
  | [] => []
  | t :: ts => PlaneForest.mirror ts ++ [t.mirror]
end

namespace PlaneTree

/-- 1.1: the number of vertices `|t|`. -/
def size (t : PlaneTree) : ℕ := t.degrees.length

/-- 1.1: the height: the largest depth of a vertex. -/
def height (t : PlaneTree) : ℕ := t.heights.foldr max 0

/-- 1.1: the number of vertices at depth `h`. -/
def generationSize (t : PlaneTree) (h : ℕ) : ℕ := t.heights.count h

open Classical in
/-- 4.6: the number of vertices of `t` whose fringe subtree is `s`. -/
def fringeCount (s t : PlaneTree) : ℕ :=
  (t.vertices.filter fun u ↦ decide (t.fringe? u = some s)).length

/-- 4.6: the additive functional `∑_{v ∈ t} f(t_v)` with toll function `f`. -/
def fringeSum (f : PlaneTree → ℝ) (t : PlaneTree) : ℝ :=
  (t.vertices.map fun u ↦ (t.fringe? u).elim 0 f).sum

/-- 2.3: the contour function, interpolated linearly between the integer times
`0, 1, …, 2(|t| - 1)` and run on `[0, 1]` at speed `2(|t| - 1)`; it is `0` for the one-vertex
tree. -/
def contourFunction (t : PlaneTree) : C(unitInterval, ℝ) where
  toFun s := ∑ k ∈ Finset.range t.contour.length,
    (t.contour.getD k 0 : ℝ) * max 0 (1 - |((t.contour.length : ℝ) - 1) * (s : ℝ) - k|)
  continuous_toFun := continuous_finsetSum _ fun _ _ ↦ by fun_prop

/-- 4.1: the product weight `w(t) = ∏_{v ∈ t} w(k_v(t))`. -/
def weight (w : ℕ → ℝ≥0∞) (t : PlaneTree) : ℝ≥0∞ := (t.degrees.map w).prod

end PlaneTree

/-- 1.1: the number of vertices of a forest. -/
def PlaneForest.size (f : PlaneForest) : ℕ := (PlaneForest.degrees f).length

/-- 2.3: the contour sequence of a forest: the concatenation of those of its trees. -/
def PlaneForest.contour (f : PlaneForest) : List ℕ := (f.map PlaneTree.contour).flatten

/-- 1.2: **bridge with RungeKuttaOrderTheoryAndBSeries 2.1.** Plane trees are in canonical
bijection with that roadmap's ordered trees, preserving the number of vertices. -/
theorem PlaneTree.exists_equiv_orderedTree :
    ∃ e : PlaneTree ≃ RungeKuttaOrderTheoryAndBSeries.OrderedTree,
      (∀ ts : List PlaneTree, e (.node ts) = .node ts.length fun i ↦ e (ts.get i)) ∧
        ∀ t : PlaneTree, (e t).order = t.size :=
  sorry

/-- 1.3: a degree function is canonical when a word that is not a child of a vertex has no
children: `d (u ++ [j]) = 0` unless `1 ≤ j ≤ d u`. -/
def IsCanonical (d : List ℕ → ℕ) : Prop :=
  ∀ (u : List ℕ) (j : ℕ), ¬(1 ≤ j ∧ j ≤ d u) → d (u ++ [j]) = 0

/-- 1.3, 1.4: locally finite plane trees, as canonical Ulam–Harris degree functions, with the
topology of pointwise convergence of degrees (the local topology) and the product σ-algebra. -/
abbrev LocallyFiniteTree : Type := {d : List ℕ → ℕ // IsCanonical d}

/-- 1.3: `u` is the address of a vertex for the degree function `d`: every letter `j` of `u` is
between `1` and the degree of the prefix before it. -/
def IsAddress (d : List ℕ → ℕ) : List ℕ → Prop
  | [] => True
  | j :: u => 1 ≤ j ∧ j ≤ d [] ∧ IsAddress (fun v ↦ d (j :: v)) u

/-- 1.3: `u ++ [j]` is an address of `d` exactly when `u` is one and `1 ≤ j ≤ d u`: the last
letter is checked against the degree of the prefix before it. -/
theorem isAddress_append_singleton (d : List ℕ → ℕ) (u : List ℕ) (j : ℕ) :
    IsAddress d (u ++ [j]) ↔ IsAddress d u ∧ 1 ≤ j ∧ j ≤ d u := by
  induction u generalizing d with
  | nil => simp [IsAddress]
  | cons k u ih =>
    simp only [List.cons_append, IsAddress, ih]
    tauto

open Classical in
/-- 1.3: keeping the values of `d` on its addresses and setting it to `0` elsewhere gives a
canonical degree function; this is the body of `prune`. -/
theorem isCanonical_prune (d : List ℕ → ℕ) :
    IsCanonical (fun u ↦ if IsAddress d u then d u else 0) := by
  intro u j hj
  have h : ¬ IsAddress d (u ++ [j]) := by
    rw [isAddress_append_singleton]
    rintro ⟨hu, h1, h2⟩
    exact hj ⟨h1, by simpa [hu] using h2⟩
  simp [h]

open Classical in
/-- 1.3: the tree of the vertices of `d`, with the degrees that `d` gives them (Neveu's map from
offspring fields to trees). -/
def prune (d : List ℕ → ℕ) : LocallyFiniteTree :=
  ⟨fun u ↦ if IsAddress d u then d u else 0, isCanonical_prune d⟩

namespace LocallyFiniteTree

/-- 1.3: the vertices of a locally finite tree. -/
def IsVertex (T : LocallyFiniteTree) (u : List ℕ) : Prop := IsAddress T.1 u

/-- 1.3: the number of children of the root. -/
def rootDegree (T : LocallyFiniteTree) : ℕ := T.1 []

/-- 1.3: the subtree rooted at the child `[j]` of the root (the one-vertex tree if `j` is not a
child). -/
def child (T : LocallyFiniteTree) (j : ℕ) : LocallyFiniteTree :=
  ⟨fun u ↦ T.1 (j :: u), fun u k hk ↦ T.2 (j :: u) k hk⟩

/-- 1.3: the number of vertices, in `ℕ∞`. -/
def vertexCount (T : LocallyFiniteTree) : ℕ∞ := {u : List ℕ | T.IsVertex u}.encard

/-- 1.3: the tree has finitely many vertices. -/
def IsFinite (T : LocallyFiniteTree) : Prop := {u : List ℕ | T.IsVertex u}.Finite

/-- 1.3: the number of vertices at depth `n`. -/
def generationSize (T : LocallyFiniteTree) (n : ℕ) : ℕ :=
  {u : List ℕ | T.IsVertex u ∧ u.length = n}.ncard

/-- 1.3: the truncation `r_h(T)`: the finite tree of the vertices of depth at most `h`. -/
def truncate : ℕ → LocallyFiniteTree → PlaneTree
  | 0, _ => PlaneTree.leaf
  | h + 1, T => .node (List.ofFn fun i : Fin T.rootDegree ↦ truncate h (T.child ((i : ℕ) + 1)))

end LocallyFiniteTree

/-- 1.3: the locally finite tree of a finite plane tree. -/
def PlaneTree.toLocallyFinite (t : PlaneTree) : LocallyFiniteTree := prune t.degreeAt

open Classical in
/-- 1.3: the finite plane tree of a finite locally finite tree, and `none` for an infinite one. -/
def LocallyFiniteTree.toPlaneTree? (T : LocallyFiniteTree) : Option PlaneTree :=
  if h : ∃ t : PlaneTree, t.toLocallyFinite = T then some h.choose else none

/-- 1.3: finite plane trees are exactly the finite locally finite trees. -/
theorem PlaneTree.toLocallyFinite_injective :
    Function.Injective PlaneTree.toLocallyFinite ∧
      Set.range PlaneTree.toLocallyFinite = {T : LocallyFiniteTree | T.IsFinite} ∧
        ∀ t : PlaneTree, t.toLocallyFinite.vertexCount = t.size :=
  sorry

/-- 1.4: the space of locally finite plane trees is Polish. -/
theorem LocallyFiniteTree.polishSpace : PolishSpace LocallyFiniteTree :=
  sorry

/-- 1.4: its product σ-algebra is the Borel σ-algebra of the local topology. This is a check,
not a target: instance search finds it (a countable product of countable discrete spaces, then
a subtype), so it is proved by `infer_instance`. -/
instance LocallyFiniteTree.borelSpace : BorelSpace LocallyFiniteTree := by
  infer_instance

/-- 1.4: local convergence is eventual agreement of the truncations at every height (Janson,
Lemma 6.2). -/
theorem LocallyFiniteTree.tendsto_nhds_iff_truncate {T : ℕ → LocallyFiniteTree}
    {S : LocallyFiniteTree} :
    Tendsto T atTop (𝓝 S) ↔ ∀ h : ℕ, ∀ᶠ n : ℕ in atTop, (T n).truncate h = S.truncate h :=
  sorry

/-! ## Layer 2: codings -/

/-- 2.1: the Łukasiewicz path `W_k = ∑_{i < k} (w_i - 1)` of a word of numbers of children. -/
def lukasiewiczPath (w : List ℕ) (k : ℕ) : ℤ :=
  ((w.take k).map fun a ↦ (a : ℤ) - 1).sum

/-- 2.1: `w` codes a forest of `r` trees: its Łukasiewicz path stays above `-r` before its end and
ends at `-r`. For `r = 1` these are Le Gall's Łukasiewicz paths of trees. -/
def IsForestCode (r : ℕ) (w : List ℕ) : Prop :=
  (∀ k : ℕ, k < w.length → -(r : ℤ) < lukasiewiczPath w k) ∧ lukasiewiczPath w w.length = -(r : ℤ)

/-- 2.1: **coding of forests.** A word codes a forest of `r` trees exactly when it is the
depth-first list of numbers of children of a unique forest of `r` trees. -/
theorem isForestCode_iff_existsUnique (r : ℕ) (w : List ℕ) :
    IsForestCode r w ↔ ∃! f : PlaneForest, f.length = r ∧ PlaneForest.degrees f = w :=
  sorry

/-- 2.2: **height function from the Łukasiewicz path** (Le Gall, Proposition 1.2): `H_n` counts
the `j < n` at which the path is at its minimum over `[j, n]`. -/
theorem PlaneTree.heights_getD_eq (t : PlaneTree) {n : ℕ} (hn : n < t.size) :
    t.heights.getD n 0 = ((Finset.range n).filter fun j : ℕ ↦ ∀ l : ℕ, l ∈ Finset.Icc j n →
      lukasiewiczPath t.degrees j ≤ lukasiewiczPath t.degrees l).card :=
  sorry

/-- 2.2: **height function of a forest from its Łukasiewicz path**: the formula of
`PlaneTree.heights_getD_eq` holds for the height function and the path of a forest. A `j` in an
earlier tree is not counted, since the path at the start of the tree of `n` is strictly smaller. -/
theorem PlaneForest.heights_getD_eq (f : PlaneForest) {n : ℕ} (hn : n < PlaneForest.size f) :
    (PlaneForest.heights f).getD n 0 = ((Finset.range n).filter fun j : ℕ ↦
      ∀ l : ℕ, l ∈ Finset.Icc j n →
        lukasiewiczPath (PlaneForest.degrees f) j ≤ lukasiewiczPath (PlaneForest.degrees f) l).card :=
  sorry

/-- 2.2: admissible height sequences of forests of `r` trees: they start at `0` (when nonempty),
rise by at most one at each step, and have one zero for each tree (the roots). -/
def IsForestHeights (r : ℕ) (H : List ℕ) : Prop :=
  H.count 0 = r ∧ H.head?.getD 0 = 0 ∧
    ∀ i : ℕ, i + 1 < H.length → H.getD (i + 1) 0 ≤ H.getD i 0 + 1

/-- 2.2: **coding by the height function.** A list is the height function of a forest of `r`
trees exactly when it is admissible, and the forest is then unique. -/
theorem isForestHeights_iff_existsUnique (r : ℕ) (H : List ℕ) :
    IsForestHeights r H ↔ ∃! f : PlaneForest, f.length = r ∧ PlaneForest.heights f = H :=
  sorry

/-- 2.3: the contour sequence has `2|t| - 1` terms, and at the step `2i - H_i` its value is the
depth `H_i` of the `i`-th vertex in depth-first order. This gives depths only: siblings have the
same depth. That the `i`-th vertex is first visited at that step is
`PlaneTree.contourAddresses_spec`. -/
theorem PlaneTree.contour_spec (t : PlaneTree) :
    t.contour.length = 2 * t.size - 1 ∧ ∀ i : ℕ, i < t.size →
      t.contour.getD (2 * i - t.heights.getD i 0) 0 = t.heights.getD i 0 :=
  sorry

/-- 2.3: **first visits on the address-valued contour**: the contour is its sequence of depths,
and the `i`-th vertex in depth-first order first occurs at the step `2i - H_i`. -/
theorem PlaneTree.contourAddresses_spec (t : PlaneTree) :
    t.contourAddresses.map List.length = t.contour ∧ ∀ i : ℕ, i < t.size →
      t.contourAddresses.idxOf (t.vertices.getD i []) = 2 * i - t.heights.getD i 0 :=
  sorry

/-- 2.3: the length of the longest common prefix of two addresses, which is the depth of the
most recent common ancestor of the two vertices. -/
def commonPrefixLength : List ℕ → List ℕ → ℕ
  | a :: u, b :: v => if a = b then commonPrefixLength u v + 1 else 0
  | _, _ => 0

/-- 2.3: **the contour minimum between two first visits is the depth of the most recent common
ancestor**: for `i ≤ j < |t|`, the least value of the contour on the steps from `2i - H_i` to
`2j - H_j` is the length of the longest common prefix of the addresses of the `i`-th and the
`j`-th vertices in depth-first order. -/
theorem PlaneTree.isLeast_contour_commonAncestor (t : PlaneTree) {i j : ℕ} (hij : i ≤ j)
    (hj : j < t.size) :
    IsLeast ((fun k : ℕ ↦ t.contour.getD k 0) ''
        Set.Icc (2 * i - t.heights.getD i 0) (2 * j - t.heights.getD j 0))
      (commonPrefixLength (t.vertices.getD i []) (t.vertices.getD j [])) :=
  sorry

/-- 2.3: **the contour between two consecutive first visits**: for `i + 1 < |t|` and
`2i - H_i ≤ k ≤ 2(i + 1) - H_{i+1}`, `|C_k - H_i| ≤ |H_{i+1} - H_i| + 1`. -/
theorem PlaneTree.abs_contour_sub_heights_le (t : PlaneTree) {i k : ℕ} (hi : i + 1 < t.size)
    (hk : 2 * i - t.heights.getD i 0 ≤ k) (hk' : k ≤ 2 * (i + 1) - t.heights.getD (i + 1) 0) :
    |(t.contour.getD k 0 : ℤ) - t.heights.getD i 0| ≤
      |(t.heights.getD (i + 1) 0 : ℤ) - t.heights.getD i 0| + 1 :=
  sorry

/-- 2.3: **coding by the contour.** The contour steps are a bijection from plane trees with `n`
vertices onto Mathlib's Dyck words of semilength `n - 1`, and the contour is the walk of the
steps. -/
theorem PlaneTree.exists_equiv_dyckWord :
    ∃ e : PlaneTree ≃ DyckWord, ∀ t : PlaneTree,
      (e t).toList = t.dyckSteps ∧ (e t).semilength + 1 = t.size ∧
        ∀ i : ℕ, i < t.contour.length → (t.contour.getD i 0 : ℤ) =
          ((t.dyckSteps.take i).count .U : ℤ) - (t.dyckSteps.take i).count .D :=
  sorry

/-- 2.3: **the largest term of the contour is the height.** With `PlaneTree.contour_spec` this
controls the heights by the contour. -/
theorem PlaneTree.foldr_max_contour (t : PlaneTree) : t.contour.foldr max 0 = t.height :=
  sorry

/-- 2.3: **mirror image**: `mirror` is an involution, preserves the number of vertices, permutes
the depth-first degrees (so it preserves product weights), and reverses the contour. It does not
reverse the height function: `node [node [leaf], leaf]` has heights `[0, 1, 2, 1]` and its mirror
`[0, 1, 1, 2]`. -/
theorem PlaneTree.mirror_spec (t : PlaneTree) :
    t.mirror.mirror = t ∧ t.mirror.size = t.size ∧ t.mirror.degrees.Perm t.degrees ∧
      t.mirror.contour = t.contour.reverse :=
  sorry

open Classical in
/-- 2.4: **the cycle lemma** (Pitman, Lemma 6.1): a word of numbers of children of length `n`
whose path ends at `-r`, `r ≥ 1`, has exactly `r` rotations, counted by their index, that code a
forest of `r` trees. -/
theorem card_filter_isForestCode_rotate {w : List ℕ} {r : ℕ} (hr : 1 ≤ r)
    (hsum : w.sum + r = w.length) :
    ((Finset.range w.length).filter fun i : ℕ ↦ IsForestCode r (w.rotate i)).card = r :=
  sorry

/-- 2.5: the discrete Vervaat index: the first time `M ∈ [1, n]` at which the Łukasiewicz path
attains its minimum over `[1, n]`. -/
def vervaatIndex (w : List ℕ) : ℕ :=
  ((List.range w.length).find? fun i : ℕ ↦
    decide (∀ j : ℕ, j < w.length → lukasiewiczPath w (i + 1) ≤ lukasiewiczPath w (j + 1))).getD
      0 + 1

/-- 2.5: **the discrete Vervaat transform**: for a word of length `n ≥ 1` whose path ends at `-1`,
the rotation by the Vervaat index is the only rotation that codes a tree. -/
theorem isForestCode_one_rotate_iff {w : List ℕ} (hw : w ≠ []) (hsum : w.sum + 1 = w.length)
    {i : ℕ} (hi : i < w.length) :
    IsForestCode 1 (w.rotate i) ↔ i = vervaatIndex w % w.length :=
  sorry

/-- 2.5: trees of size `n` with a marked index are in bijection with the words of length `n`
summing to `n - 1`, by rotating the depth-first word. -/
theorem injective_rotate_degrees (n : ℕ) :
    Function.Injective (fun p : {t : PlaneTree // t.size = n} × Fin n ↦ p.1.1.degrees.rotate p.2)
      ∧ Set.range (fun p : {t : PlaneTree // t.size = n} × Fin n ↦ p.1.1.degrees.rotate p.2) =
        {w : List ℕ | w.length = n ∧ w.sum + 1 = n} :=
  sorry

/-- 2.6: **enumeration of plane trees**: there are `catalan (n - 1)` plane trees with `n ≥ 1`
vertices. -/
theorem card_planeTree_size {n : ℕ} (hn : 1 ≤ n) :
    Nat.card {t : PlaneTree // t.size = n} = catalan (n - 1) :=
  sorry

/-- 2.6: **enumeration of plane forests**: for `1 ≤ r ≤ n`, there are
`(r / n) C(2n - r - 1, n - 1)` plane forests of `r` trees with `n` vertices. -/
theorem natCast_mul_card_planeForest {r n : ℕ} (hr : 1 ≤ r) (hrn : r ≤ n) :
    n * Nat.card {f : PlaneForest // f.length = r ∧ PlaneForest.size f = n} =
      r * Nat.choose (2 * n - r - 1) (n - 1) :=
  sorry

/-! ## Layer 3: the Bienaymé–Galton–Watson law -/

/-- 3.1: the BGW law with offspring law `ν`: the image under `prune` of independent offspring
numbers of law `ν` at all addresses (Neveu's construction). -/
def bgwLaw (ν : Measure ℕ) : Measure LocallyFiniteTree :=
  (Measure.infinitePi fun _ : List ℕ ↦ ν).map prune

/-- 3.2: `μ` has the branching property with root offspring law `ν`: the root has `ν` children,
and given `k` children their subtrees are independent with law `μ`. -/
def IsBGW (μ : Measure LocallyFiniteTree) (ν : Measure ℕ) : Prop :=
  μ.map LocallyFiniteTree.rootDegree = ν ∧
    ∀ k : ℕ, ν {k} ≠ 0 →
      (μ[|LocallyFiniteTree.rootDegree ⁻¹' {k}]).map
          (fun T (i : Fin k) ↦ T.child ((i : ℕ) + 1)) =
        Measure.pi fun _ : Fin k ↦ μ

/-- 3.1: the cylinder formula (Abraham–Delmas, (10)): the truncation at height `h` is a given
tree of height at most `h` with probability the product of `ν{k_u}` over its vertices of depth
less than `h`. -/
theorem bgwLaw_truncate (ν : Measure ℕ) [IsProbabilityMeasure ν] {h : ℕ} {t : PlaneTree}
    (ht : t.height ≤ h) :
    bgwLaw ν {T : LocallyFiniteTree | T.truncate h = t} =
      ((t.vertices.filter fun u : List ℕ ↦ u.length < h).map fun u ↦ ν {t.degreeAt u}).prod :=
  sorry

/-- 3.2: **the branching property and uniqueness** (Neveu, Proposition): `bgwLaw ν` is the only
probability measure with the branching property and root offspring law `ν`. -/
theorem isBGW_bgwLaw_iff (ν : Measure ℕ) [IsProbabilityMeasure ν] (μ : Measure LocallyFiniteTree)
    [IsProbabilityMeasure μ] : IsBGW μ ν ↔ μ = bgwLaw ν :=
  sorry

/-- 3.3: **bridge with PopulationDynamics 1.2.** Under the BGW law the generation sizes are a
BGW process (`IsGaltonWatson`) with offspring law `ν`. -/
theorem isGaltonWatson_generationSize (ν : Measure ℕ) [IsProbabilityMeasure ν] :
    IsGaltonWatson ν (fun (n : ℕ) (T : LocallyFiniteTree) ↦ T.generationSize n) (bgwLaw ν) :=
  sorry

/-- 3.3: the BGW tree is finite with the extinction probability of PopulationDynamics 1.4. -/
theorem bgwLaw_isFinite (ν : Measure ℕ) [IsProbabilityMeasure ν] :
    (bgwLaw ν).real {T : LocallyFiniteTree | T.IsFinite} = extinctionProb ν :=
  sorry

/-- 3.4: a finite tree has probability `∏_{u ∈ t} ν{k_u(t)}` (Le Gall, Proposition 1.4). -/
theorem bgwLaw_singleton (ν : Measure ℕ) [IsProbabilityMeasure ν] (t : PlaneTree) :
    bgwLaw ν {t.toLocallyFinite} = (t.degrees.map fun k ↦ ν {k}).prod :=
  sorry

open Classical in
/-- 3.4: the first-passage word of an infinite offspring sequence `x`: `some [x_0, …, x_{τ-1}]`,
where `τ` is the first time the walk `∑_{i < τ} (x_i - 1)` equals `-1`, and `none` on the
sequences whose walk never reaches `-1`. -/
def firstPassageWord (x : ℕ → ℕ) : Option (List ℕ) :=
  if h : ∃ n : ℕ, IsForestCode 1 (List.ofFn fun i : Fin n ↦ x i) then
    some (List.ofFn fun i : Fin (Nat.find h) ↦ x i)
  else none

/-- 3.4: **the Łukasiewicz path of a BGW tree** (Le Gall, Corollary 1.6): its depth-first word
has the law of an independent sequence of law `ν` stopped when its walk first reaches `-1`. -/
theorem bgwLaw_degrees_eq (ν : Measure ℕ) [IsProbabilityMeasure ν] (w : List ℕ) :
    bgwLaw ν {T : LocallyFiniteTree | T.toPlaneTree?.map PlaneTree.degrees = some w} =
      Measure.infinitePi (fun _ : ℕ ↦ ν) {x : ℕ → ℕ | firstPassageWord x = some w} :=
  sorry

/-- 3.5: **Dwass's formula for trees**: `n P(|T| = n) = P(ξ_1 + ⋯ + ξ_n = n - 1)` for `n ≥ 1`;
through 3.3 this is BranchingProcessesAndRandomGraphs 1.2. -/
theorem natCast_mul_bgwLaw_vertexCount (ν : Measure ℕ) [IsProbabilityMeasure ν] {n : ℕ}
    (hn : 1 ≤ n) :
    (n : ℝ≥0∞) * bgwLaw ν {T : LocallyFiniteTree | T.vertexCount = n} =
      ν.convolutionPower n {n - 1} :=
  sorry

/-- 3.5: the law of a forest of `r` independent BGW trees. -/
def bgwForestLaw (ν : Measure ℕ) (r : ℕ) : Measure (Fin r → LocallyFiniteTree) :=
  Measure.pi fun _ : Fin r ↦ bgwLaw ν

/-- 3.5: **Kemperman's formula for forests**: for `1 ≤ r ≤ n`,
`n P(|F_r| = n) = r P(ξ_1 + ⋯ + ξ_n = n - r)`; through 3.4 and 2.1 this is
BranchingProcessesAndRandomGraphs 1.1. -/
theorem natCast_mul_bgwForestLaw (ν : Measure ℕ) [IsProbabilityMeasure ν] {r n : ℕ}
    (hr : 1 ≤ r) (hrn : r ≤ n) :
    (n : ℝ≥0∞) * bgwForestLaw ν r
        {F : Fin r → LocallyFiniteTree | ∑ i : Fin r, (F i).vertexCount = n} =
      r * ν.convolutionPower n {n - r} :=
  sorry

/-! ## Layer 4: weights and conditioning -/

/-- 4.1: the partition function `Z_n(w) = ∑_{|t| = n} w(t)`. -/
def partitionFunction (w : ℕ → ℝ≥0∞) (n : ℕ) : ℝ≥0∞ :=
  ∑' t : {t : PlaneTree // t.size = n}, t.1.weight w

/-- 4.1: the simply generated law on trees with `n` vertices: mass `w(t) / Z_n(w)` at each `t`
(the zero measure when `Z_n(w)` is `0` or `∞`). -/
def simplyGeneratedLaw (w : ℕ → ℝ≥0∞) (n : ℕ) : Measure PlaneTree :=
  (partitionFunction w n)⁻¹ •
    Measure.sum fun t : {t : PlaneTree // t.size = n} ↦ t.1.weight w • Measure.dirac t.1

/-- 4.1: **equivalent weights** (Janson, (4.1)–(4.3)): `a b^k w_k` defines the same simply
generated law as `w_k`, for `a, b ∈ (0, ∞)`. -/
theorem simplyGeneratedLaw_tilt (w : ℕ → ℝ≥0∞) {a b : ℝ≥0∞} (ha : a ≠ 0) (ha' : a ≠ ⊤)
    (hb : b ≠ 0) (hb' : b ≠ ⊤) (n : ℕ) :
    simplyGeneratedLaw (fun k ↦ a * b ^ k * w k) n = simplyGeneratedLaw w n :=
  sorry

/-- 4.1: **mirror invariance**: a simply generated law, in particular `sizeConditionedLaw ν n`,
is invariant under the mirror image, which permutes the degrees (`PlaneTree.mirror_spec`). -/
theorem map_mirror_simplyGeneratedLaw (w : ℕ → ℝ≥0∞) (n : ℕ) :
    (simplyGeneratedLaw w n).map PlaneTree.mirror = simplyGeneratedLaw w n :=
  sorry

/-- 4.2: the BGW tree conditioned to have `n` vertices, as a law on finite plane trees. -/
def sizeConditionedLaw (ν : Measure ℕ) (n : ℕ) : Measure PlaneTree :=
  simplyGeneratedLaw (fun k ↦ ν {k}) n

/-- 4.2: the size-conditioned law is the BGW law conditioned on `{|T| = n}`. -/
theorem map_sizeConditionedLaw (ν : Measure ℕ) [IsProbabilityMeasure ν] (n : ℕ) :
    (sizeConditionedLaw ν n).map PlaneTree.toLocallyFinite =
      (bgwLaw ν)[|{T : LocallyFiniteTree | T.vertexCount = n}] :=
  sorry

/-- 4.2: the span of an offspring law: the largest `d` dividing every `k` with `ν{k} ≠ 0`. -/
def offspringSpan (ν : Measure ℕ) : ℕ := sSup {d : ℕ | ∀ k : ℕ, ν {k} ≠ 0 → d ∣ k}

/-- 4.2: **the span condition** (Janson, Corollary 14.6): if `ν{0} > 0` and `ν{k} > 0` for some
`k ≥ 2`, then `P(|T| = n) > 0` forces `n ≡ 1` modulo the span, and holds for all large such `n`.
The hypothesis `ν{0} > 0` is necessary (`δ_1`). The branching hypothesis `h2` is the case used in
4.5 and 5.4, not a necessary one: for `ν = ½ δ_0 + ½ δ_1` every `n ≥ 1` has probability `2^(-n)`,
and both conclusions hold (README 4.2). -/
theorem bgwLaw_vertexCount_ne_zero (ν : Measure ℕ) [IsProbabilityMeasure ν] (h0 : ν {0} ≠ 0)
    (h2 : ∃ k : ℕ, 2 ≤ k ∧ ν {k} ≠ 0) :
    (∀ n : ℕ, bgwLaw ν {T : LocallyFiniteTree | T.vertexCount = n} ≠ 0 →
        n ≡ 1 [MOD offspringSpan ν]) ∧
      ∀ᶠ j : ℕ in atTop,
        bgwLaw ν {T : LocallyFiniteTree | T.vertexCount = offspringSpan ν * j + 1} ≠ 0 :=
  sorry

/-- 4.2: **Vervaat representation**: the depth-first word of the size-conditioned tree is the
discrete Vervaat transform of `n` independent offspring numbers conditioned to add up to `n - 1`. -/
theorem sizeConditionedLaw_degrees_eq (ν : Measure ℕ) [IsProbabilityMeasure ν] {n : ℕ}
    (hn : bgwLaw ν {T : LocallyFiniteTree | T.vertexCount = n} ≠ 0) (w : List ℕ) :
    sizeConditionedLaw ν n {t : PlaneTree | t.degrees = w} =
      ((Measure.pi fun _ : Fin n ↦ ν)[|{x : Fin n → ℕ | ∑ i : Fin n, x i + 1 = n}])
        {x : Fin n → ℕ | (List.ofFn x).rotate (vervaatIndex (List.ofFn x)) = w} :=
  sorry

/-- 4.3: the tilted law `t^k w_k / Φ(t)` of a weight sequence, `Φ(t) = ∑ w_k t^k`. -/
def tiltedLaw (w : ℕ → ℝ≥0∞) (t : ℝ≥0∞) : Measure ℕ :=
  Measure.sum fun k ↦ (w k * t ^ k / ∑' j, w j * t ^ j) • Measure.dirac k

/-- 4.3: **conditioned BGW trees from weights** (Janson, Lemmas 4.1 and 4.2): for `0 < t < ∞`
with `0 < Φ(t) < ∞`, the tilted law is an offspring law whose size-conditioned trees are the
simply generated trees of `w`, and whose mean is the extended series `∑ k w_k t^k / Φ(t)` in
`ℝ≥0∞`. Inside the radius of convergence `ρ` of `Φ` this is `t Φ'(t) / Φ(t)`; at `t = ρ` it is
the one-sided limit and may be `∞` (for example `w_k = (k + 1)⁻²`, `t = 1`). -/
theorem sizeConditionedLaw_tiltedLaw (w : ℕ → ℝ≥0∞) {t : ℝ≥0∞} (ht : t ≠ 0) (ht' : t ≠ ⊤)
    (hΦ : ∑' k, w k * t ^ k ≠ 0) (hΦ' : ∑' k, w k * t ^ k ≠ ⊤) (n : ℕ) :
    IsProbabilityMeasure (tiltedLaw w t) ∧
      sizeConditionedLaw (tiltedLaw w t) n = simplyGeneratedLaw w n ∧
      offspringMean (tiltedLaw w t) = (∑' k, k * w k * t ^ k) / ∑' k, w k * t ^ k :=
  sorry

/-- 4.3: **bridge with Mathlib's exponential tilt**: for finite weights and `t > 0` with
`Φ(t) < ∞`, the tilted law is Mathlib's tilt of the weight measure `∑ w_k δ_k` by `k log t`. -/
theorem tiltedLaw_eq_tilted (w : ℕ → ℝ≥0) {t : ℝ} (ht : 0 < t)
    (hΦ : Summable fun k ↦ (w k : ℝ) * t ^ k) :
    tiltedLaw (fun k ↦ w k) (ENNReal.ofReal t) =
      (Measure.sum fun k ↦ (w k : ℝ≥0∞) • Measure.dirac k).tilted
        fun k ↦ (k : ℝ) * Real.log t :=
  sorry

/-- 4.4: **uniform plane trees**: with geometric offspring, the tree conditioned to have `n`
vertices is uniform on the `catalan (n - 1)` plane trees of that size. No hypothesis `1 ≤ n` is
needed: every tree has at least one vertex, so `t.size = n` forces it. -/
theorem sizeConditionedLaw_geometric {p : unitInterval} (hp : p ≠ 0) (hp' : p ≠ 1) {n : ℕ}
    {t : PlaneTree} (ht : t.size = n) :
    sizeConditionedLaw (geometricMeasure p) n {t} = ((catalan (n - 1) : ℕ) : ℝ≥0∞)⁻¹ :=
  sorry

/-- 4.5: **`P(|T| = n) ∼ c n^(-3/2)`**: for a critical offspring law with finite variance
`σ² > 0` and span `d`, `n^(3/2) P(|T| = n) → d / √(2π σ²)` along `n ≡ 1 (mod d)`. -/
theorem tendsto_bgwLaw_vertexCount (ν : Measure ℕ) [IsProbabilityMeasure ν]
    (hcrit : offspringMean ν = 1) (hν : MemLp (fun k : ℕ ↦ (k : ℝ)) 2 ν) (h1 : ν {1} ≠ 1) :
    Tendsto (fun j : ℕ ↦ ((offspringSpan ν * j + 1 : ℕ) : ℝ) ^ ((3 : ℝ) / 2) *
        (bgwLaw ν).real {T : LocallyFiniteTree | T.vertexCount = offspringSpan ν * j + 1}) atTop
      (𝓝 (offspringSpan ν / Real.sqrt (2 * Real.pi * Var[fun k : ℕ ↦ (k : ℝ); ν]))) :=
  sorry

/-- 4.6: **Janson's fringe identity**: for a tree `s` with `k ≤ n` vertices, the expected number
of fringe subtrees equal to `s` in the size-conditioned tree is
`n P(S_{n-k} = n - k) / P(S_n = n - 1) · P(T = s)`, `S_m` a sum of `m` offspring numbers. -/
theorem lintegral_fringeCount (ν : Measure ℕ) [IsProbabilityMeasure ν] {n : ℕ}
    (hn : bgwLaw ν {T : LocallyFiniteTree | T.vertexCount = n} ≠ 0) {s : PlaneTree}
    (hs : s.size ≤ n) :
    ∫⁻ t, (s.fringeCount t : ℝ≥0∞) ∂(sizeConditionedLaw ν n) =
      n * ν.convolutionPower (n - s.size) {n - s.size} / ν.convolutionPower n {n - 1} *
        bgwLaw ν {s.toLocallyFinite} :=
  sorry

/-- 4.7: **subexponential lower bound** (Janson, Lemmas 13.3 and 13.4): for a critical offspring
law other than `δ_1`, with span `d`, `P(ξ_1 + ⋯ + ξ_n = n - 1) ≥ e^(-εn)` for every `ε > 0` and
all large `n ≡ 1 (mod d)`. No moment beyond the mean is assumed. -/
theorem eventually_exp_neg_le_convolutionPower (ν : Measure ℕ) [IsProbabilityMeasure ν]
    (hcrit : offspringMean ν = 1) (h1 : ν {1} ≠ 1) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ j : ℕ in atTop, ENNReal.ofReal (Real.exp (-ε * (offspringSpan ν * j + 1 : ℕ))) ≤
      ν.convolutionPower (offspringSpan ν * j + 1) {offspringSpan ν * j} :=
  sorry

/-- 4.7: **the first conditioned offspring numbers** (Janson, Theorem 10.7 with `λ = 1`): for a
critical offspring law other than `δ_1`, with span `d`, the first `ℓ` of `n` independent
offspring numbers conditioned on adding up to `n - 1` converge jointly to independent ones of
law `ν` as `n → ∞` along `n ≡ 1 (mod d)`. -/
theorem tendsto_cond_offspring_prefix (ν : Measure ℕ) [IsProbabilityMeasure ν]
    (hcrit : offspringMean ν = 1) (h1 : ν {1} ≠ 1) {ℓ : ℕ} (y : Fin ℓ → ℕ) :
    Tendsto (fun j : ℕ ↦ ((Measure.infinitePi fun _ : ℕ ↦ ν)[|{x : ℕ → ℕ |
        ∑ i ∈ Finset.range (offspringSpan ν * j + 1), x i + 1 = offspringSpan ν * j + 1}])
          {x : ℕ → ℕ | ∀ i : Fin ℓ, x i = y i}) atTop (𝓝 (∏ i : Fin ℓ, ν {y i})) :=
  sorry

/-! ## Layer 5: local limits -/

/-- 5.1: one step of the spine: the number `k` of children of a spine vertex and the position
`1 ≤ j ≤ k` of the next spine vertex, with mass `ν{k} / m`. -/
def spineStepLaw (ν : Measure ℕ) : Measure (ℕ × ℕ) :=
  Measure.sum fun p : ℕ × ℕ ↦
    (if 1 ≤ p.2 ∧ p.2 ≤ p.1 then ν {p.1} / offspringMean ν else 0) • Measure.dirac p

/-- 5.1: the spine address `(j_0, …, j_{n-1})` read from the spine steps. -/
def spineAddress (s : ℕ → ℕ × ℕ) (n : ℕ) : List ℕ := List.ofFn fun i : Fin n ↦ (s i).2

open Classical in
/-- 5.1: the degree field of Kesten's tree: spine vertices take their numbers of children from
the spine steps, all other addresses from an independent offspring field. -/
def spinalDegrees (s : ℕ → ℕ × ℕ) (f : List ℕ → ℕ) (u : List ℕ) : ℕ :=
  if u = spineAddress s u.length then (s u.length).1 else f u

/-- 5.1: **Kesten's tree** (the size-biased BGW tree, without its spine marked). -/
def kestenLaw (ν : Measure ℕ) : Measure LocallyFiniteTree :=
  ((Measure.infinitePi fun _ : ℕ ↦ spineStepLaw ν).prod
      (Measure.infinitePi fun _ : List ℕ ↦ ν)).map
    fun x ↦ prune (spinalDegrees x.1 x.2)

/-- 5.1: **size biasing** (Abraham–Delmas, Lemma 2.11; Lyons–Peres, (12.2)): for `0 < m < ∞`,
`P(r_h(T*) = t) = Z_h(t) m^(-h) P(r_h(T) = t)` for every tree `t` of height at most `h`. -/
theorem kestenLaw_truncate (ν : Measure ℕ) [IsProbabilityMeasure ν]
    (hm : offspringMean ν ≠ 0) (hm' : offspringMean ν ≠ ⊤) {h : ℕ} {t : PlaneTree}
    (ht : t.height ≤ h) :
    kestenLaw ν {T : LocallyFiniteTree | T.truncate h = t} =
      t.generationSize h / offspringMean ν ^ h *
        bgwLaw ν {T : LocallyFiniteTree | T.truncate h = t} :=
  sorry

/-- 5.1: **the spine step is size-biased**: for `0 < m < ∞`, the number of children of a spine
vertex has Tau Ceti's weighted law `ν.weighted (k ↦ k)`, with mass `k ν{k} / m` at `k`. -/
theorem map_fst_spineStepLaw (ν : Measure ℕ) [IsProbabilityMeasure ν]
    (hm : offspringMean ν ≠ 0) (hm' : offspringMean ν ≠ ⊤) :
    (spineStepLaw ν).map Prod.fst = ν.weighted fun k ↦ (k : ℝ≥0) :=
  sorry

/-- 5.1: **expected generation sizes of Kesten's tree** (Janson, (5.7)): for a critical offspring
law, `E Z_k(T*) = 1 + k σ²`, with the extended variance `σ² ∈ [0, ∞]`. -/
theorem lintegral_generationSize_kestenLaw (ν : Measure ℕ) [IsProbabilityMeasure ν]
    (hcrit : offspringMean ν = 1) (k : ℕ) :
    ∫⁻ T, (T.generationSize k : ℝ≥0∞) ∂(kestenLaw ν) =
      1 + k * eVar[fun j : ℕ ↦ (j : ℝ); ν] :=
  sorry

/-- 5.2: **convergence in distribution through truncations** (Abraham–Delmas, (21)–(22)):
probability measures on locally finite trees converge in distribution exactly when the
probabilities of every truncation cylinder `{truncate h = t}` converge. -/
theorem tendsto_integral_iff_truncate (μ : ℕ → Measure LocallyFiniteTree)
    (μ₀ : Measure LocallyFiniteTree) [∀ n : ℕ, IsProbabilityMeasure (μ n)]
    [IsProbabilityMeasure μ₀] :
    (∀ g : LocallyFiniteTree →ᵇ ℝ,
        Tendsto (fun n : ℕ ↦ ∫ T, g T ∂(μ n)) atTop (𝓝 (∫ T, g T ∂μ₀))) ↔
      ∀ (h : ℕ) (t : PlaneTree),
        Tendsto (fun n : ℕ ↦ μ n {T : LocallyFiniteTree | T.truncate h = t}) atTop
          (𝓝 (μ₀ {T : LocallyFiniteTree | T.truncate h = t})) :=
  sorry

/-- 5.3: **Kesten's theorem** (Kesten, Lemma (1.14); Abraham–Delmas, Theorem 3.1): a critical
BGW tree conditioned to reach height `n` converges locally to Kesten's tree. -/
theorem tendsto_integral_cond_survival (ν : Measure ℕ) [IsProbabilityMeasure ν]
    (hcrit : offspringMean ν = 1) (h1 : ν {1} ≠ 1) (g : LocallyFiniteTree →ᵇ ℝ) :
    Tendsto (fun n : ℕ ↦
        ∫ T, g T ∂((bgwLaw ν)[|{T : LocallyFiniteTree | T.generationSize n ≠ 0}])) atTop
      (𝓝 (∫ T, g T ∂(kestenLaw ν))) :=
  sorry

/-- 5.3: **Kesten's theorem, subcritical case** (Abraham–Delmas, Theorem 3.1): for
`0 < m < 1`, the BGW tree conditioned to reach height `n` converges locally to Kesten's tree. -/
theorem tendsto_integral_cond_survival_of_subcritical (ν : Measure ℕ) [IsProbabilityMeasure ν]
    (hm : offspringMean ν ≠ 0) (hm' : offspringMean ν < 1) (g : LocallyFiniteTree →ᵇ ℝ) :
    Tendsto (fun n : ℕ ↦
        ∫ T, g T ∂((bgwLaw ν)[|{T : LocallyFiniteTree | T.generationSize n ≠ 0}])) atTop
      (𝓝 (∫ T, g T ∂(kestenLaw ν))) :=
  sorry

/-- 5.4: **local limit of size-conditioned critical trees** (Abraham–Delmas, Corollary 3.21;
Janson, Theorem 7.1): for every critical offspring law other than `δ_1`, with span `d`, the tree
conditioned to have `d j + 1` vertices converges locally to Kesten's tree. No moment beyond the
mean is assumed. -/
theorem tendsto_integral_sizeConditionedLaw (ν : Measure ℕ) [IsProbabilityMeasure ν]
    (hcrit : offspringMean ν = 1) (h1 : ν {1} ≠ 1) (g : LocallyFiniteTree →ᵇ ℝ) :
    Tendsto (fun j : ℕ ↦ ∫ t, g t.toLocallyFinite ∂(sizeConditionedLaw ν (offspringSpan ν * j + 1)))
      atTop (𝓝 (∫ T, g T ∂(kestenLaw ν))) :=
  sorry

/-- 5.5: **the ratio limit for sizes** (Abraham–Delmas, Lemma 3.20): for a critical offspring
law other than `δ_1`, with span `d`, `P(|T| = n + d) / P(|T| = n) → 1` along `n ≡ 1 (mod d)`. -/
theorem tendsto_bgwLaw_vertexCount_ratio (ν : Measure ℕ) [IsProbabilityMeasure ν]
    (hcrit : offspringMean ν = 1) (h1 : ν {1} ≠ 1) :
    Tendsto (fun j : ℕ ↦
        bgwLaw ν {T : LocallyFiniteTree | T.vertexCount = offspringSpan ν * (j + 1) + 1} /
          bgwLaw ν {T : LocallyFiniteTree | T.vertexCount = offspringSpan ν * j + 1}) atTop
      (𝓝 1) :=
  sorry

end TauCetiRoadmap.BienaymeGaltonWatsonTrees
