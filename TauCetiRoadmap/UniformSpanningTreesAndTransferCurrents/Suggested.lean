import Mathlib
import TauCeti.Combinatorics.ElectricalNetwork.Flow
import TauCeti.Combinatorics.ElectricalNetwork.RandomWalk
import TauCeti.Combinatorics.SimpleGraph.RootedForest
import TauCeti.Probability.Process.MarkovChain
import TauCeti.LinearAlgebra.ExteriorPower.Plucker

/-!
# Uniform spanning trees and transfer currents: target signatures

**This file is not the roadmap.** The roadmap is `README.md`. This file states the roadmap's
headline theorems against the pinned Mathlib and Tau Ceti, each with `sorry`, together with the
definitions they need; every definition has a real body. The README's remarks, Examples and Checks
are not restated.

Networks are Tau Ceti's `TauCeti.ElectricalNetwork`: symmetric nonnegative conductance functions
on a finite type, loops allowed, with the graph of the pairs `x ≠ y` of positive conductance, the
random walk `TauCeti.ElectricalNetwork.walk`, the voltage `TauCeti.ElectricalNetwork.voltage` of
the unit current from `a` to `z`, read off the inverse of the Laplacian grounded at `z`, the unit
current `TauCeti.ElectricalNetwork.current` that this voltage drives, and the effective resistance.
On a disconnected network every voltage and every current takes the junk value `0`. The transfer
current `transferCurrent` is Tau Ceti's unit current read as a matrix on ordered pairs. Spanning
trees and rooted forests are Tau Ceti's edge sets `SimpleGraph.spanningTrees` and
`SimpleGraph.rootedForests`, weighted by the product of their conductances; the weighted uniform
spanning tree `ust` gives each spanning tree its weight divided by the total weight, and it is the
zero measure on a disconnected network, which has no spanning tree.

The product weight `forestWeight` is a verbatim copy of the definition of
LaplacianSpectraAndSpanningTrees 2.1, made in this namespace because a roadmap's file cannot import
another roadmap's module; it is to be replaced by that declaration. The routes of the README rest
on theorems that are not restated here, among them `effResistance_eq_sum_rootedForests_div`
(LaplacianSpectraAndSpanningTrees 3.1), `voltage_eq_effResistance`
(CoverTimeBoundsByEffectiveResistance 1.1), Tau Ceti's
`TauCeti.ElectricalNetwork.effResistance_comm`, `TauCeti.ElectricalNetwork.laplacian_mulVec_voltage`
and `SimpleGraph.numSpanningTrees_pos_iff`, and Mathlib's
`SimpleGraph.isTree_iff_connected_and_card`.
-/

noncomputable section

open MeasureTheory ProbabilityTheory TauCeti TauCeti.Probability Finset
open scoped ENNReal

namespace TauCetiRoadmap.UniformSpanningTreesAndTransferCurrents

/-! ## Local copy: LaplacianSpectraAndSpanningTrees, 2.1 -/

namespace SimpleGraph

open _root_.SimpleGraph

variable {V : Type*} [Fintype V] [DecidableEq V]

section Layer2

/-- 1.1 (copied verbatim from LaplacianSpectraAndSpanningTrees 2.1) The weight `∏_{e ∈ F} w e` of
an edge set. -/
def forestWeight (w : Sym2 V → ℝ) (F : Finset (Sym2 V)) : ℝ := ∏ e ∈ F, w e

end Layer2

end SimpleGraph

open _root_.SimpleGraph
open TauCetiRoadmap.UniformSpanningTreesAndTransferCurrents.SimpleGraph (forestWeight)

/-! ## Layer 1: the uniform spanning tree and the transfer-current matrix -/

section Layer1

variable {V : Type*} [Fintype V] [DecidableEq V]

open Classical in
/-- 1.1 The weighted uniform spanning tree of `N`: the measure on edge sets giving each spanning
tree `T` of the graph of `N` the mass `w(T) / ∑_{T'} w(T')`, where `w(T) = ∏_{e ∈ T} c(e)`. It is
a probability measure exactly when `N` is connected, and the zero measure otherwise. -/
def ust (N : ElectricalNetwork V) : Measure (Finset (Sym2 V)) :=
  ∑ T ∈ N.graph.spanningTrees,
    ENNReal.ofReal (forestWeight N.edgeCond T /
      ∑ T' ∈ N.graph.spanningTrees, forestWeight N.edgeCond T') • Measure.dirac T

/-- 1.1 The transfer current `Y(e, f)` between ordered pairs `e` and `f`: Tau Ceti's unit current
`TauCeti.ElectricalNetwork.current` from `e.1` to `e.2`, evaluated across `f` from `f.1` to `f.2`,
which is `c(f) (v(f.1) − v(f.2))` with `v` the voltage of that current. -/
def transferCurrent (N : ElectricalNetwork V) (e f : V × V) : ℝ :=
  N.current e.1 e.2 f.1 f.2

/-- 1.2 **The projection identity.** On every network, for ordered pairs `e` and `f`,
`½ ∑_{x, y} Y(e, (x, y)) Y((x, y), f) = Y(e, f)`, the sum running over all ordered pairs, so that
every edge is counted twice. No connectivity is assumed: on a disconnected network every transfer
current is `0`. -/
theorem sum_transferCurrent_mul_transferCurrent (N : ElectricalNetwork V) (e f : V × V) :
    (1 / 2 : ℝ) * ∑ x, ∑ y, transferCurrent N e (x, y) * transferCurrent N (x, y) f =
      transferCurrent N e f := by
  sorry

end Layer1

/-! ## Layer 2: voltages and currents through trees -/

section Layer2

variable {V : Type*} [Fintype V] [DecidableEq V]

open Classical in
/-- 2.1 **The voltage through two-component forests.** On every network, for `a ≠ z` and every
vertex `x`, the voltage at `x` of the unit current from `a` to `z` is the weight of the spanning
forests rooted at `{a, z}` in which `x` is joined to `a`, divided by the weight of the spanning
trees. On a disconnected network both sides are `0`. -/
theorem voltage_eq_sum_rootedForests_div (N : ElectricalNetwork V) {a z : V} (haz : a ≠ z)
    (x : V) :
    N.voltage a z x =
      (∑ F ∈ (N.graph.rootedForests {a, z}).filter (fun F : Finset (Sym2 V) =>
          (fromEdgeSet (F : Set (Sym2 V))).Reachable x a),
          forestWeight N.edgeCond F) /
        ∑ T ∈ N.graph.spanningTrees, forestWeight N.edgeCond T := by
  sorry

open Classical in
/-- 2.2 The signed crossing of the pair `(x, y)` by the path of `T` from `a` to `z`: when
`s(x, y) ∈ T` and `T` is a tree, removing `s(x, y)` leaves two components, and the value is `1`
if `a, x` lie in one and `y, z` in the other, `-1` if `a, y` lie in one and `x, z` in the other,
and `0` otherwise; it is `0` when `s(x, y) ∉ T`. -/
def pathCrossing (T : Finset (Sym2 V)) (a z x y : V) : ℝ :=
  if s(x, y) ∈ T then
    (if (fromEdgeSet ((T.erase s(x, y) : Finset (Sym2 V)) : Set (Sym2 V))).Reachable a x ∧
        (fromEdgeSet ((T.erase s(x, y) : Finset (Sym2 V)) : Set (Sym2 V))).Reachable y z
      then 1 else 0) -
      (if (fromEdgeSet ((T.erase s(x, y) : Finset (Sym2 V)) : Set (Sym2 V))).Reachable a y ∧
          (fromEdgeSet ((T.erase s(x, y) : Finset (Sym2 V)) : Set (Sym2 V))).Reachable x z
        then 1 else 0)
  else 0

/-- 2.2 **Kirchhoff's current theorem.** On every network, for all vertices `a`, `z`, `x`, `y`,
the current across `(x, y)` of the unit current from `a` to `z` is the expected signed crossing
of `(x, y)` by the path from `a` to `z` in the weighted uniform spanning tree. No connectivity is
assumed: on a disconnected network both sides are `0`. -/
theorem transferCurrent_eq_integral_pathCrossing (N : ElectricalNetwork V) (a z x y : V) :
    transferCurrent N (a, z) (x, y) = ∫ T, pathCrossing T a z x y ∂ust N := by
  sorry

end Layer2

/-! ## Layer 3: determinantal formulas -/

/-- 3.1 **The determinantal identity for projections.** For a real `p × E` matrix `A` with
Plücker coordinates `pl_s(A)`, every set `S ⊆ E` and every `x : E → ℝ`,
`∑_s pl_s(A)² ∏_{e ∈ S} ([e ∈ s] + x_e) = det(A Aᵀ) · det((Aᵀ (A Aᵀ)⁻¹ A + diag x)_{S,S})`.
No hypothesis on `A`: when `A Aᵀ` is singular both sides are `0`. -/
theorem sum_plucker_sq_mul_prod_eq {E : Type*} [Fintype E] [LinearOrder E] {p : ℕ}
    (A : Matrix (Fin p) E ℝ) (S : Finset E) (x : E → ℝ) :
    ∑ s : Set.powersetCard E p,
        TauCeti.plucker A.row s ^ 2 * ∏ e ∈ S, ((if e ∈ (s : Finset E) then 1 else 0) + x e) =
      (A * A.transpose).det *
        ((A.transpose * (A * A.transpose)⁻¹ * A + Matrix.diagonal x).submatrix
          (fun e : S => (e : E)) (fun e : S => (e : E))).det := by
  sorry

section Layer3

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- 3.2 **The transfer-current theorem** (Burton–Pemantle). On a connected network, for ordered
pairs `e 1, …, e k` with distinct underlying unordered pairs and every `t : Fin k → ℝ`,
`E ∏_i ([s(e i) ∈ T] + t i) = det(Y_e + diag t)` with `Y_e = (Y(e i, e j))`; in particular the
probability that the weighted uniform spanning tree contains every `s(e i)` is `det Y_e`. -/
theorem integral_prod_add_eq_det_and_ust_real_eq_det (N : ElectricalNetwork V)
    (hN : N.graph.Connected) {k : ℕ} (e : Fin k → V × V)
    (he : Function.Injective fun i => s((e i).1, (e i).2)) :
    (∀ t : Fin k → ℝ,
      ∫ T, ∏ i, ((if s((e i).1, (e i).2) ∈ T then 1 else 0) + t i) ∂ust N =
        (Matrix.of (fun i j => transferCurrent N (e i) (e j)) + Matrix.diagonal t).det) ∧
      (ust N).real {T | ∀ i, s((e i).1, (e i).2) ∈ T} =
        (Matrix.of fun i j => transferCurrent N (e i) (e j)).det := by
  sorry

/-- 3.3 **Negative correlation of disjoint edge sets.** On every network, for disjoint sets `S₁`,
`S₂` of unordered pairs, the probability that the weighted uniform spanning tree contains
`S₁ ∪ S₂` is at most the product of the probabilities that it contains `S₁` and that it contains
`S₂`. On a disconnected network both sides are `0`. -/
theorem ust_real_union_subset_le (N : ElectricalNetwork V) {S₁ S₂ : Finset (Sym2 V)}
    (h : Disjoint S₁ S₂) :
    (ust N).real {T | S₁ ∪ S₂ ⊆ T} ≤ (ust N).real {T | S₁ ⊆ T} * (ust N).real {T | S₂ ⊆ T} := by
  sorry

end Layer3

/-! ## Layer 4: the walk and the tree -/

section Layer4

variable {V : Type*} [Fintype V] [DecidableEq V]

open Classical in
/-- 4.1 One step of the rooted-tree chain: the root of the edge set `T` moves from `r` to `r'`.
If `r' = r` nothing changes; otherwise `s(r, r')` is added and the edges at `r'` whose removal
separates `r'` from `r` are deleted; when `T` is a spanning tree there is exactly one such edge,
the first edge of the path from `r'` to `r`. -/
def treeStep (T : Finset (Sym2 V)) (r r' : V) : Finset (Sym2 V) :=
  if r' = r then T
  else insert s(r, r') (T.filter fun e =>
    r' ∉ e ∨ (fromEdgeSet ((T.erase e : Finset (Sym2 V)) : Set (Sym2 V))).Reachable r' r)

open Classical in
/-- 4.1 **The rooted weight is stationary for the rooted-tree chain.** On every network, for every
vertex `r'` and every spanning tree `T'`, the weight `c(r) w(T)` of the rooted spanning trees
`(r, T)`, carried by one step of the chain from `r` to `r'` with conductance `c(r, r')`, adds up
at `(r', T')` to `c(r') w(T')`. -/
theorem sum_cond_mul_forestWeight_treeStep (N : ElectricalNetwork V) (r' : V)
    {T' : Finset (Sym2 V)} (hT' : T' ∈ N.graph.spanningTrees) :
    ∑ r, ∑ T ∈ N.graph.spanningTrees with treeStep T r r' = T',
        N.cond r r' * forestWeight N.edgeCond T =
      N.weight r' * forestWeight N.edgeCond T' := by
  sorry

open Classical in
/-- 4.2 The first-entrance tree of a path `ω : ℕ → V`: for every vertex `u ≠ ω 0` that the path
visits, the pair joining `u` to the state just before the first visit to `u`. -/
def firstEntranceTree (ω : ℕ → V) : Finset (Sym2 V) :=
  Finset.univ.biUnion fun u =>
    if h : ∃ n, ω n = u then (if u = ω 0 then ∅ else {s(u, ω (Nat.find h - 1))}) else ∅

/-- 4.2 **The Aldous–Broder theorem.** On a connected network, for every starting vertex `x`, the
first-entrance tree of the random walk started at `x` has the law of the weighted uniform spanning
tree. -/
theorem map_firstEntranceTree [MeasurableSpace V] [MeasurableSingletonClass V]
    (N : ElectricalNetwork V) (hN : N.graph.Connected) (x : V) :
    (markovChainLaw (Measure.dirac x) N.walk).map firstEntranceTree = ust N := by
  sorry

end Layer4

end TauCetiRoadmap.UniformSpanningTreesAndTransferCurrents
