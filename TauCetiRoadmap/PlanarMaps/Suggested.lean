import Mathlib
import TauCeti.Combinatorics.Graph.Orientation.Hakimi
import TauCeti.Combinatorics.PermutationTriple.EulerCharacteristic
import TauCeti.Combinatorics.Tree.LocallyFinite
import TauCeti.Combinatorics.Tree.Plane.Address
import TauCeti.Probability.GaltonWatson.Kernel

/-!
# Planar maps: enumeration and bijections with labelled trees: target signatures

The definitive roadmap is `README.md`. This file gives definitions and selected theorem
signatures against the pinned Mathlib and Tau Ceti. Each definition has a body. Theorems
specified for implementation use `sorry`. Six basic comparisons have proofs: `edgeOf_eq_iff`,
which the fields of `multigraph` use, and five sanity checks that the definitions say what is
meant, which ask the implementer for nothing.

Conventions (README, Conventions). A map with `n` darts is a Tau Ceti `PermutationTriple n` whose
second permutation is a fixed-point-free involution (`IsMapTriple`): `σ0` is the rotation, `σ1`
the edge involution, and `σinf = (σ1 σ0)⁻¹` carries the faces through `σ1`: the face of the dart
`d` (its cycle under `φ = σ0 σ1`) is the `σinf`-cycle of `σ1 d`. The constructions of Layers 2
and 3 build maps on other finite dart types; there a map is a `CombinatorialMap D` (rotation `σ`,
fixed-point-free involution `α`, face permutation `φ = σ * α`), read as a map triple through the
equivalence `equivMapTriple`. Its Euler characteristic, connectedness and genus are those of its
triple. Maps with `n` edges are counted on `Fin (2 * n)`, rooted at `0`, up to relabellings that
fix the root. Plane trees, their weights, the Bienaymé–Galton–Watson (BGW) law and the
size-conditioned law are those of BienaymeGaltonWatsonTrees, restated here on Tau Ceti's plane
trees with unit labels and Tau Ceti's locally finite trees, as no roadmap module is imported;
identities between weights are stated in `ℝ≥0∞`. The JS offspring and two-type theorems and
the global tree pushforward `map_boltzmannLaw` assume the README's weight
hypothesis (W) as `hq2 : ∃ k : ℕ, 2 ≤ k ∧ q k ≠ 0` together with `IsAdmissible q` (which forces
`q k < ∞` for `k ≥ 1`); by `one_lt_jsPartition` they then have `1 < Z < ∞`. The total weights
and the fixed-size tree pushforward are stated for every `q`. The identification of the
fixed-size map law with global conditioning uses `1 < Z < ∞` and positive size weight. The
simply generated law `simplyGeneratedLaw` (BienaymeGaltonWatsonTrees 4.1) is the zero measure
for a size of zero or infinite weight.

Coverage. Stated here: the comparison with permutation triples (one theorem whose clauses the
README places in 1.1, 1.2 and 1.3), Euler's inequality (with a real proof from Tau Ceti), the
rooted count, duality and the mirror image (1.4, with its bipartite and distance clauses in 1.5
and 1.6), the incidence multigraph on edge orbits, its simple adjacency and the planar
bridge–dual-loop criterion, the transport of a map along a bijection of dart types, the plane tree as a map
(`IsContourMap`, a predicate on maps over `Fin (2 n)`, with its existence, uniqueness and
surjectivity onto rooted tree maps), the successor closure with the planarity, face and
distance-to-`v*` statements of the CVS and BDG closures and the two-point CVS contour and
tree-path bounds (with the root face of the BDG closure, and
the bijectivity of the closure rotation for labelled trees and for mobiles), the class-level CVS
and BDG bijections (`IsCVSEquiv`, `exists_cvs_equiv`, `IsBDGEquiv` and `exists_bdg_equiv`), the
equivalence of fixed-tree CVS labellings with their edge increments, the labellings of mobiles
with their count, the bridge labellings of the one-type tree with their count, the
Janson–Stefánsson bijection with its vertex correspondence, its bijection of labellings
(`IsJSLabellingEquiv`) and the root face read on the one-type tree, Tutte's bijection as an equivalence of rooted classes, the
counting formulas of Layer 3, including rerooting by face degree, the root-edge deletion
equivalence for disks of general boundary, the perimeter polynomial recurrence
(`diskPerimeterPolynomial_tutte`), the count of positive label shifts by height, and the
unique minimal 3-orientation of a rooted simple triangulation on Tau Ceti's `Graph.Orientation`,
and its opening into a blossoming-tree contour word, whose closure and injectivity are derived
from the contour code of GeometricTopology 4.14.
The disk targets include the deletion rule for inner-face weights, Tutte's equation,
the Dyck-word decomposition with geodesic slices, and its identification with the
positive-label counts at quadrangulation weights, at fixed size
(`positiveLabelCount_eq_natCard_descendingRoot`) and as series. The probabilistic targets include
the Boltzmann law on rooted pointed maps (with `n` edges and on all
of `𝓜`), their total weights, the size conditioning and the pushforwards to the tree, the
conditional uniform law on bridge labellings and signs and the conditional product law of CVS
increments, the tree-level laws of Layer 4, the two-type normalization, the weight of the mirror
image, and the root sign of a rooted pointed bipartite class with the mirror followed by root
reversal on these classes (4.4). Stated in the README only: the two-point bounds for mobiles
(2.5), the identification of the opening word of 3.6 with the contour code of GeometricTopology
4.14 (which has no Lean carrier at the pin), and the root-face law and the conditionings by
faces, vertices and edges of 4.4.
-/

noncomputable section

open Equiv Function MeasureTheory ProbabilityTheory
open scoped ENNReal NNReal

namespace TauCetiRoadmap.PlanarMaps

open TauCeti (LocallyFiniteTree prune)

/-! ## Layer 1: combinatorial maps -/

/-- 1.1: the permutation triples that are maps: `σ1` is a fixed-point-free involution. A map with
`n` darts is a Tau Ceti `PermutationTriple n` with this property, `σ0` being the rotation, `σ1` the
edge involution and `σinf = (σ1 σ0)⁻¹`; the face of `d` is the `σinf`-cycle of `σ1 d`. -/
def IsMapTriple {n : ℕ} (t : TauCeti.PermutationTriple n) : Prop :=
  Function.Involutive t.σ1 ∧ ∀ i, t.σ1 i ≠ i

/-- 1.1: a map on an arbitrary finite dart type `D`, for the constructions whose darts are not
numbered: the rotation `σ` (the next dart clockwise around the vertex of a dart) and the edge
involution `α`, fixed-point free. It is read as a map triple through `equivMapTriple`. -/
structure CombinatorialMap (D : Type*) [Fintype D] [DecidableEq D] where
  /-- The rotation around vertices. -/
  σ : Perm D
  /-- The edge involution. -/
  α : Perm D
  /-- `α` is an involution: crossing an edge twice returns to the dart. -/
  α_involutive : Function.Involutive α
  /-- `α` has no fixed point: every edge has two darts. -/
  α_free : ∀ d, α d ≠ d

namespace CombinatorialMap

variable {D : Type*} [Fintype D] [DecidableEq D] (M : CombinatorialMap D)

/-- 1.1: the face permutation `φ = σ * α`: from `d`, cross its edge, then turn around the vertex
reached. -/
def facePerm : Perm D := M.σ * M.α

/-- 1.1: the vertices: the cycles of `σ`. -/
abbrev Vertex : Type _ := Quotient (Perm.SameCycle.setoid M.σ)

/-- 1.1: the edges are the two-dart cycles of the edge involution. -/
abbrev Edge : Type _ := Quotient (Perm.SameCycle.setoid M.α)

/-- 1.1: the faces: the cycles of `φ`. -/
abbrev Face : Type _ := Quotient (Perm.SameCycle.setoid M.facePerm)

/-- 1.1: the vertex at which the dart `d` starts. -/
def vertexOf (d : D) : M.Vertex := Quotient.mk _ d

/-- 1.1: the edge containing a dart. -/
def edgeOf (d : D) : M.Edge := Quotient.mk _ d

/-- Two darts determine the same edge precisely when they agree or are opposite. -/
theorem edgeOf_eq_iff (d d' : D) :
    M.edgeOf d = M.edgeOf d' ↔ d' = d ∨ d' = M.α d := by
  constructor
  · intro he
    have hc : M.α.SameCycle d d' := Quotient.exact he
    obtain ⟨i, rfl⟩ := hc.exists_nat_pow_eq
    clear he hc
    induction i with
    | zero => exact Or.inl rfl
    | succ i ih =>
      rw [pow_succ', Perm.mul_apply]
      rcases ih with h | h
      · exact Or.inr (congrArg M.α h)
      · exact Or.inl ((congrArg M.α h).trans (M.α_involutive d))
  · rintro (rfl | rfl)
    · rfl
    · exact Quotient.sound Perm.SameCycle.rfl.apply_right

/-- 1.1: the multigraph has one edge for each pair of opposite darts. A dart witnesses incidence
with its initial and terminal vertices. -/
def multigraph : Graph M.Vertex M.Edge where
  vertexSet := Set.univ
  edgeSet := Set.univ
  IsLink e x y := ∃ d : D, M.edgeOf d = e ∧ M.vertexOf d = x ∧ M.vertexOf (M.α d) = y
  isLink_symm _ _ := ⟨by
    rintro x y ⟨d, rfl, rfl, rfl⟩
    exact ⟨M.α d, ((M.edgeOf_eq_iff d (M.α d)).2 (Or.inr rfl)).symm,
      rfl, congrArg M.vertexOf (M.α_involutive d)⟩⟩
  eq_or_eq_of_isLink_of_isLink := by
    rintro _ _ _ _ _ ⟨d, rfl, rfl, rfl⟩ ⟨d', he, rfl, rfl⟩
    rcases (M.edgeOf_eq_iff d' d).mp he with h | h
    · exact Or.inl (congrArg M.vertexOf h)
    · exact Or.inr (congrArg M.vertexOf h)
  edge_mem_iff_exists_isLink e := by
    obtain ⟨d, rfl⟩ := Quotient.mk_surjective e
    exact ⟨fun _ ↦ ⟨_, _, d, rfl, rfl, rfl⟩, fun _ ↦ Set.mem_univ _⟩

/-- 1.1: each dart exhibits its own edge and endpoints in the multigraph. A sanity check that
`multigraph` says what is meant; it is the definition unfolded and asks the implementer for
nothing. -/
theorem isLink_edgeOf (d : D) :
    M.multigraph.IsLink (M.edgeOf d) (M.vertexOf d) (M.vertexOf (M.α d)) :=
  ⟨d, rfl, rfl, rfl⟩

/-- 1.1: a dart lies on a loop iff crossing it returns to the same vertex. A sanity check that
`multigraph` says what is meant about loops, proved from `isLink_edgeOf`; it asks the
implementer for nothing. -/
theorem isLoopAt_edgeOf_iff (d : D) :
    M.multigraph.IsLoopAt (M.edgeOf d) (M.vertexOf d) ↔ M.vertexOf (M.α d) = M.vertexOf d := by
  constructor
  · intro h
    exact (M.isLink_edgeOf d).right_unique h
  · intro h
    simpa only [Graph.IsLoopAt, h] using M.isLink_edgeOf d

/-- 1.1: the face in which the dart `d` lies (on its left). -/
def faceOf (d : D) : M.Face := Quotient.mk _ d

/-- 1.1: the number of vertices, as a number of cycles (fixed points included). -/
def vertexCount : ℕ := TauCeti.orbitCount M.σ

/-- 1.1: the number of edges. -/
def edgeCount : ℕ := TauCeti.orbitCount M.α

/-- 1.1: the number of faces. -/
def faceCount : ℕ := TauCeti.orbitCount M.facePerm

/-- 1.1: the degree of the vertex of `d`: the length of its `σ`-cycle. -/
def vertexDegree (d : D) : ℕ := Function.minimalPeriod M.σ d

/-- 1.1: the degree of the face of `d`: the length of its `φ`-cycle. -/
def faceDegree (d : D) : ℕ := Function.minimalPeriod M.facePerm d

/-- 1.1: every edge has two darts. -/
theorem two_mul_edgeCount : 2 * M.edgeCount = Fintype.card D :=
  sorry

/-- 1.1: the permutation triple `(σ, α, (α σ)⁻¹)` of Tau Ceti, read through a numbering of the
darts. -/
def toPermutationTriple {n : ℕ} (e : D ≃ Fin n) : TauCeti.PermutationTriple n :=
  TauCeti.PermutationTriple.ofTwo (e.permCongr M.σ) (e.permCongr M.α)

/-- 1.1: **maps on `D` are the map triples of degree `|D|`**, through a numbering `e`. -/
def equivMapTriple {n : ℕ} (e : D ≃ Fin n) :
    CombinatorialMap D ≃ {t : TauCeti.PermutationTriple n // IsMapTriple t} where
  toFun M :=
    ⟨M.toPermutationTriple e,
      fun i ↦ by simp [toPermutationTriple, Equiv.permCongr_apply, M.α_involutive _],
      fun i h ↦ M.α_free (e.symm i) (by
        have h' := congrArg e.symm h
        simpa [toPermutationTriple, Equiv.permCongr_apply] using h')⟩
  invFun t :=
    { σ := e.symm.permCongr t.1.σ0
      α := e.symm.permCongr t.1.σ1
      α_involutive := fun d ↦ by simp [Equiv.permCongr_apply, t.2.1 _]
      α_free := fun d h ↦ t.2.2 (e d) (by
        have h' := congrArg e h
        simpa [Equiv.permCongr_apply] using h') }
  left_inv M := by
    obtain ⟨σ, α, h₁, h₂⟩ := M
    simp only [toPermutationTriple, TauCeti.PermutationTriple.ofTwo_σ0,
      TauCeti.PermutationTriple.ofTwo_σ1, CombinatorialMap.mk.injEq]
    exact ⟨Equiv.ext fun d ↦ by simp [Equiv.permCongr_apply],
      Equiv.ext fun d ↦ by simp [Equiv.permCongr_apply]⟩
  right_inv t := by
    apply Subtype.ext
    apply TauCeti.PermutationTriple.ext_of_two <;>
      exact Equiv.ext fun i ↦ by simp [toPermutationTriple, Equiv.permCongr_apply]

/-- 1.2: connected: the triple of `M` is connected (Tau Ceti): some dart, and the group generated
by `σ` and `α` is transitive. -/
def IsConnected : Prop := (M.toPermutationTriple (Fintype.equivFin D)).IsConnected

/-- 1.2: the Euler characteristic: that of the triple of `M` (Tau Ceti), equal to `V - E + F`. -/
def eulerChar : ℤ := (M.toPermutationTriple (Fintype.equivFin D)).eulerChar

/-- 1.2: the genus: that of the triple of `M` (Tau Ceti), `(2 - χ) / 2`; meaningful for connected
maps. -/
def genus : ℕ := (M.toPermutationTriple (Fintype.equivFin D)).genus

/-- 1.2: planar: connected of Euler characteristic `2`. -/
def IsPlanar : Prop := M.IsConnected ∧ M.eulerChar = 2

/-- 1.2: **Euler's inequality**: a connected map has `χ ≤ 2`, and `χ = 2 - 2 g`. This is Tau Ceti's
theorem for permutation triples. A sanity check that `IsConnected`, `eulerChar` and `genus` say
what is meant; it is the pair of Tau Ceti's two theorems for the triple and asks the implementer
for nothing. -/
theorem IsConnected.eulerChar_le_two {M : CombinatorialMap D} (h : M.IsConnected) :
    M.eulerChar ≤ 2 ∧ 2 - 2 * (M.genus : ℤ) = M.eulerChar :=
  ⟨TauCeti.PermutationTriple.IsConnected.eulerChar_le_two h,
    TauCeti.PermutationTriple.IsConnected.two_sub_two_mul_genus h⟩

/-- 1.3: relabel the darts by `τ`: conjugate both permutations. -/
def relabel (τ : Perm D) : CombinatorialMap D where
  σ := τ * M.σ * τ⁻¹
  α := τ * M.α * τ⁻¹
  α_involutive d := by simp [Perm.mul_apply, M.α_involutive (τ.symm d)]
  α_free d h := M.α_free (τ⁻¹ d) (by
    have h' := congrArg (⇑τ⁻¹) h
    simpa [Perm.mul_apply] using h')

/-- 1.3: the map carried to another dart type along a bijection `e`: both permutations are
conjugated by `e`. It places the constructions of Layers 2 and 3, whose darts are pairs, on
`Fin (2 n)`. -/
def transport {D' : Type*} [Fintype D'] [DecidableEq D'] (e : D ≃ D') : CombinatorialMap D' where
  σ := e.permCongr M.σ
  α := e.permCongr M.α
  α_involutive d := by simp [Equiv.permCongr_apply, M.α_involutive _]
  α_free d h := M.α_free (e.symm d) (by
    have h' := congrArg e.symm h
    simpa [Equiv.permCongr_apply] using h')

/-- 1.1–1.3: **the comparison with Tau Ceti's permutation triples**, for every numbering `e`:
vertices, edges and faces are the cycles of `σ0`, `σ1` and `σinf`, the face of `d` being the
`σinf`-cycle of `e (α d)`, with the same degrees; the Euler characteristic is `V - E + F` and both
it and connectedness are those of the triple; relabelling is Tau Ceti's action, and a relabelling
fixing `M` and the root `r` is an automorphism of the triple fixing the sheet `e r`. The README
states the cell clauses in 1.1, the Euler characteristic and connectedness in 1.2, and the
relabelling and root clauses in 1.3, after `relabel`. -/
theorem toPermutationTriple_spec {n : ℕ} (e : D ≃ Fin n) :
    TauCeti.orbitCount (M.toPermutationTriple e).σ0 = M.vertexCount ∧
    TauCeti.orbitCount (M.toPermutationTriple e).σ1 = M.edgeCount ∧
    TauCeti.orbitCount (M.toPermutationTriple e).σinf = M.faceCount ∧
    (∀ d d', M.facePerm.SameCycle d d' ↔
      (M.toPermutationTriple e).σinf.SameCycle (e (M.α d)) (e (M.α d'))) ∧
    (∀ d, M.vertexDegree d = Function.minimalPeriod (M.toPermutationTriple e).σ0 (e d) ∧
      M.faceDegree d = Function.minimalPeriod (M.toPermutationTriple e).σinf (e (M.α d))) ∧
    (M.toPermutationTriple e).eulerChar = M.eulerChar ∧
    M.eulerChar = (M.vertexCount : ℤ) - M.edgeCount + M.faceCount ∧
    ((M.toPermutationTriple e).IsConnected ↔ M.IsConnected) ∧
    (∀ τ : Perm D, (M.relabel τ).toPermutationTriple e = e.permCongr τ • M.toPermutationTriple e) ∧
    (∀ (τ : Perm D) (r : D), M.relabel τ = M ∧ τ r = r ↔
      e.permCongr τ ∈ (M.toPermutationTriple e).automorphismGroup ∧ e.permCongr τ (e r) = e r) :=
  sorry

/-- 1.4: the dual map: same darts and edges, rotation `φ`; its faces are the vertices of `M`. -/
def dual : CombinatorialMap D where
  σ := M.facePerm
  α := M.α
  α_involutive := M.α_involutive
  α_free := M.α_free

/-- 1.4: duality is an involution exchanging vertices and faces and preserving the genus. -/
theorem dual_dual_and_counts :
    M.dual.dual.σ = M.σ ∧ M.dual.vertexCount = M.faceCount ∧ M.dual.faceCount = M.vertexCount ∧
      M.dual.eulerChar = M.eulerChar ∧ (M.dual.IsConnected ↔ M.IsConnected) :=
  sorry

/-- 1.4: the **mirror image** of `M`: same darts and edges, rotation `σ⁻¹`. With the same root
dart it selects the face on the opposite side of the root edge; rooted at `α ρ` it keeps the
root face of `M` rooted at `ρ` (`mirror_spec`). 4.4 combines it with root reversal. -/
def mirror : CombinatorialMap D where
  σ := M.σ⁻¹
  α := M.α
  α_involutive := M.α_involutive
  α_free := M.α_free

/-- 1.4: **the mirror image** is an involution commuting with relabelling. Its face permutation
is `α φ⁻¹ α`, so the face of `d` in the mirror has the degree of the face of `α d` in `M`. In
particular, the mirror rooted at `α ρ` has the same root-face degree as `M` rooted at `ρ`. The
mirror has the same vertices, face count and Euler characteristic, and it is planar iff `M` is.
Its bipartite, distance and weight clauses are `isBipartite_mirror_iff` (1.5), `dist_mirror`
(1.6) and `boltzmannWeight_mirror` (4.4). -/
theorem mirror_spec :
    M.mirror.mirror = M ∧ (∀ τ : Perm D, (M.relabel τ).mirror = M.mirror.relabel τ) ∧
      M.mirror.facePerm = M.α * M.facePerm⁻¹ * M.α ∧
      (∀ d : D, M.mirror.faceDegree d = M.faceDegree (M.α d)) ∧
      (∀ d d' : D, M.mirror.vertexOf d = M.mirror.vertexOf d' ↔ M.vertexOf d = M.vertexOf d') ∧
      M.mirror.faceCount = M.faceCount ∧ M.mirror.eulerChar = M.eulerChar ∧
      (M.mirror.IsPlanar ↔ M.IsPlanar) :=
  sorry

/-- 1.5: bipartite: the vertices can be coloured with two colours so that every edge joins two
colours. -/
def IsBipartite : Prop :=
  ∃ c : D → Bool, (∀ d, c (M.σ d) = c d) ∧ ∀ d, c (M.α d) ≠ c d

/-- 1.5: **a planar map is bipartite iff all its faces have even degree** (Le Gall–Miermont,
Proposition 5.2). The README's route uses the incidence of `multigraph` over `𝔽₂`, with one
coordinate for each edge orbit, including loops and parallel edges. -/
theorem IsPlanar.isBipartite_iff {M : CombinatorialMap D} (h : M.IsPlanar) :
    M.IsBipartite ↔ ∀ d, Even (M.faceDegree d) :=
  sorry

/-- 1.5: the mirror image (1.4) is bipartite iff `M` is: a colouring is constant along `σ` iff
it is constant along `σ⁻¹`. -/
theorem isBipartite_mirror_iff : M.mirror.IsBipartite ↔ M.IsBipartite :=
  sorry

/-- 1.5: every face has degree `4`. -/
def IsQuadrangulation : Prop := ∀ d, M.faceDegree d = 4

/-- 1.5: a triangulation of the `m`-gon with simple boundary, rooted on its boundary: the face of
the root `r` (the hole) has degree `m`, every other face degree `3`, and the `m` darts of the hole
start at `m` distinct vertices. Loops and multiple edges are allowed. Planarity is a separate
hypothesis. -/
def IsSimpleBoundaryTriangulation (r : D) (m : ℕ) : Prop :=
  M.faceDegree r = m ∧ (∀ d, ¬ M.facePerm.SameCycle r d → M.faceDegree d = 3) ∧
    ∀ i j, i < m → j < m → M.σ.SameCycle ((M.facePerm ^ i) r) ((M.facePerm ^ j) r) → i = j

/-- 1.6: the graph of the map on its vertices (loops and multiplicities forgotten), for distances
only; parity arguments on cycles use the dart edges (1.5). -/
def graph : SimpleGraph M.Vertex :=
  SimpleGraph.fromRel fun x y ↦ ∃ d, M.vertexOf d = x ∧ M.vertexOf (M.α d) = y

/-- 1.6: two distinct vertices are adjacent in the distance graph exactly when an edge of the
multigraph joins them. A sanity check that `graph` says what is meant, by comparison with the
definitions of `graph` and `multigraph`; it asks the implementer for nothing. -/
theorem graph_adj_iff (x y : M.Vertex) :
    M.graph.Adj x y ↔ x ≠ y ∧ M.multigraph.Adj x y := by
  rw [graph, SimpleGraph.fromRel_adj]
  refine and_congr_right fun _ ↦ ⟨?_, ?_⟩
  · rintro (⟨d, rfl, rfl⟩ | ⟨d, rfl, rfl⟩)
    · exact ⟨_, M.isLink_edgeOf d⟩
    · exact ⟨_, (M.isLink_edgeOf d).symm⟩
  · rintro ⟨_, d, _, rfl, rfl⟩
    exact Or.inl ⟨d, rfl, rfl⟩

/-- 1.6: transitivity of the dart permutations is equivalent to connectedness of the distance
graph, including the empty-dart case. -/
theorem isConnected_iff_graph_connected : M.IsConnected ↔ M.graph.Connected :=
  sorry

/-- 1.6: in a planar map an edge is a bridge precisely when its dual edge is a loop. A bridge
is a singleton edge cut in the underlying multigraph. -/
theorem isEdgeCut_singleton_iff_dual_isLoopAt (h : M.IsPlanar) (d : D) :
    M.multigraph.IsEdgeCut {M.edgeOf d} ↔
      M.dual.multigraph.IsLoopAt (M.dual.edgeOf d) (M.dual.vertexOf d) :=
  sorry

/-- 1.6: the graph distance between two vertices (`0` between two vertices in different
components, Mathlib's junk value). -/
def dist (x y : M.Vertex) : ℕ := M.graph.dist x y

/-- 1.6: the mirror image (1.4) has the distances of `M`: it has the same vertices and edges. -/
theorem dist_mirror (d d' : D) :
    M.mirror.dist (M.mirror.vertexOf d) (M.mirror.vertexOf d') =
      M.dist (M.vertexOf d) (M.vertexOf d') :=
  sorry

/-- 1.7: a tree: a planar map with one face. -/
def IsTree : Prop := M.IsPlanar ∧ M.faceCount = 1

end CombinatorialMap

/-- 1.3: root-preserving relabelling classes of maps on `D` satisfying `P`, rooted at `r`. -/
def RootedClass {D : Type*} [Fintype D] [DecidableEq D] (P : CombinatorialMap D → Prop)
    (r : D) : Type _ :=
  Quot fun M M' : {M : CombinatorialMap D // P M} ↦
    ∃ τ : Perm D, τ r = r ∧ M.1.relabel τ = M'.1

/-- 1.3: rooted and pointed classes: a map with a dart `p` marking the pointed vertex. -/
def PointedRootedClass {D : Type*} [Fintype D] [DecidableEq D] (P : CombinatorialMap D → Prop)
    (r : D) : Type _ :=
  Quot fun x y : {M : CombinatorialMap D // P M} × D ↦
    ∃ τ : Perm D, τ r = r ∧ x.1.1.relabel τ = y.1.1 ∧ y.1.1.σ.SameCycle (τ x.2) y.2

/-- 1.3: **counting rooted maps by labelled maps**: for a relabelling-invariant property of
connected maps, `#classes · (|D| - 1)! = #maps`. -/
theorem natCard_rootedClass_mul {D : Type*} [Fintype D] [DecidableEq D]
    (P : CombinatorialMap D → Prop) (hP : ∀ M τ, P M → P (M.relabel τ))
    (hconn : ∀ M, P M → M.IsConnected) (r : D) :
    Nat.card (RootedClass P r) * (Fintype.card D - 1).factorial = Nat.card {M // P M} :=
  sorry

/-- 1.7: **rooted plane trees**: there are `catalan n` rooted trees with `n ≥ 1` edges, as many as
plane trees with `n + 1` vertices (BienaymeGaltonWatsonTrees 2.6). -/
theorem natCard_rootedClass_isTree {n : ℕ} (hn : 1 ≤ n) :
    Nat.card (RootedClass (D := Fin (2 * n)) (fun M ↦ M.IsTree) ⟨0, by omega⟩) = catalan n :=
  sorry

/-- 1.7: finite plane trees (BienaymeGaltonWatsonTrees 1.1) are Tau Ceti's plane trees with unit
labels; their `vertices`, `size` and `degreeAt` are the Ulam–Harris addresses in depth-first order
(children numbered from `1`), the number of vertices and the number of children of a vertex. -/
abbrev PlaneTree : Type := TauCeti.PlaneTree Unit

mutual
/-- 1.7: the contour walk with values in addresses: the vertices visited by the depth-first walk
that crosses every edge twice; its depths are the contour sequence of BienaymeGaltonWatsonTrees
2.3 (`contourAddresses_spec` there). -/
def PlaneTree.contourAddresses : PlaneTree → List (List ℕ)
  | .node _ ts => [] :: PlaneForest.childContourAddresses ts 1
/-- 1.7: the part of `contourAddresses` after the root, for the children of the root numbered
from `i`. -/
def PlaneForest.childContourAddresses : List PlaneTree → ℕ → List (List ℕ)
  | [], _ => []
  | t :: ts, i =>
    t.contourAddresses.map (i :: ·) ++ [] :: PlaneForest.childContourAddresses ts (i + 1)
end

/-- 1.7: the address `aᵢ` in the address-valued contour `t.contourAddresses = (a₀, …, a₂ₙ)` of a
plane tree with `n` edges (BienaymeGaltonWatsonTrees 2.3); the root `[]` past the end. -/
def contourAddr (t : PlaneTree) (i : ℕ) : List ℕ := t.contourAddresses.getD i []

/-- 1.7: **the plane tree `t` with `n` edges drawn as a map** on `Fin (2 n)`: dart `i` is the step
from `aᵢ` to `aᵢ₊₁`, the face permutation is `i ↦ i + 1 mod 2 n` (`finRotate`), and `α i` is the
step crossing the same edge backwards, from `aᵢ₊₁` to `aᵢ`. Since `σ = φ α`, these conditions
determine the map (`isContourMap_spec`). A predicate rather than a function, so that no proof that
`α` is a fixed-point-free involution enters a definition. -/
def IsContourMap {n : ℕ} (t : PlaneTree) (T : CombinatorialMap (Fin (2 * n))) : Prop :=
  t.size = n + 1 ∧ T.facePerm = finRotate (2 * n) ∧
    ∀ i : Fin (2 * n), contourAddr t (T.α i : ℕ) = contourAddr t ((i : ℕ) + 1) ∧
      contourAddr t ((T.α i : ℕ) + 1) = contourAddr t (i : ℕ)

/-- 1.7: **plane trees are rooted tree maps** (Le Gall–Miermont, p. 31, for the embedding): a plane
tree with `n ≥ 1` edges has exactly one contour map; it is a tree, the vertex of dart `i` is the
address `aᵢ`, and its degree is the number of neighbours of `aᵢ`; distinct trees have distinct
contour maps; and every tree map on `Fin (2 n)` is the contour map of a plane tree after a
relabelling fixing the root `0`. With `natCard_rootedClass_isTree`, this is the bijection between
plane trees with `n + 1` vertices and rooted tree maps with `n` edges. -/
theorem isContourMap_spec {n : ℕ} (hn : 1 ≤ n) :
    (∀ t : PlaneTree, t.size = n + 1 → ∃! T : CombinatorialMap (Fin (2 * n)), IsContourMap t T) ∧
    (∀ (t : PlaneTree) (T : CombinatorialMap (Fin (2 * n))), IsContourMap t T →
      T.IsTree ∧
        (∀ i j : Fin (2 * n), T.vertexOf i = T.vertexOf j ↔
          contourAddr t (i : ℕ) = contourAddr t (j : ℕ)) ∧
        (∀ i : Fin (2 * n), T.vertexDegree i =
          t.degreeAt (contourAddr t (i : ℕ)) + if contourAddr t (i : ℕ) = [] then 0 else 1) ∧
        ∀ t' : PlaneTree, IsContourMap t' T → t' = t) ∧
    ∀ T : CombinatorialMap (Fin (2 * n)), T.IsTree →
      ∃ (τ : Perm (Fin (2 * n))) (t : PlaneTree),
        τ ⟨0, by omega⟩ = ⟨0, by omega⟩ ∧ IsContourMap t (T.relabel τ) :=
  sorry

/-! ## Layer 2: labelled trees and bijections -/

/-- 2.1: a labelling of a plane tree: root label `0`, labels of a vertex and of its children differ
by at most `1`, and the label function vanishes off the vertices. -/
def IsLabelling (t : PlaneTree) (ℓ : List ℕ → ℤ) : Prop :=
  ℓ [] = 0 ∧ (∀ u : List ℕ, u ∈ t.vertices →
    ∀ j : ℕ, u ++ [j] ∈ t.vertices → |ℓ (u ++ [j]) - ℓ u| ≤ 1) ∧
    ∀ u : List ℕ, u ∉ t.vertices → ℓ u = 0

/-- 2.1: labelled trees with `n` edges. -/
def LabelledTree (n : ℕ) : Type :=
  {p : PlaneTree × (List ℕ → ℤ) // p.1.size = n + 1 ∧ IsLabelling p.1 p.2}

instance (n : ℕ) : MeasurableSpace (LabelledTree n) := ⊤

/-- 2.1: the labellings of a fixed tree are in bijection with assignments of an increment in
`{-1, 0, 1}` to each edge, indexed by its nonroot endpoint. The inverse sums the increments
along each path from the root (Le Gall–Miermont, proof of Corollary 5.6). -/
theorem exists_labelling_equiv_increments (t : PlaneTree) :
    ∃ g : {ℓ : List ℕ → ℤ // IsLabelling t ℓ} ≃
        (↥(t.vertices.toFinset.erase []) → {a : ℤ // |a| ≤ 1}),
      ∀ (ℓ : {ℓ : List ℕ → ℤ // IsLabelling t ℓ}) (u : ↥(t.vertices.toFinset.erase [])),
        (g ℓ u).1 = ℓ.1 u.1 - ℓ.1 u.1.dropLast :=
  sorry

/-- 2.1: a well-labelling (Chassaing–Schaeffer): positive labels, root label `1`. -/
def IsWellLabelling (t : PlaneTree) (ℓ : List ℕ → ℤ) : Prop :=
  ℓ [] = 1 ∧ (∀ u ∈ t.vertices, ∀ j : ℕ, u ++ [j] ∈ t.vertices → |ℓ (u ++ [j]) - ℓ u| ≤ 1) ∧
    (∀ u ∈ t.vertices, 1 ≤ ℓ u) ∧ ∀ u, u ∉ t.vertices → ℓ u = 0

/-- 2.1: well-labelled trees with `n` edges. -/
def WellLabelledTree (n : ℕ) : Type :=
  {p : PlaneTree × (List ℕ → ℤ) // p.1.size = n + 1 ∧ IsWellLabelling p.1 p.2}

/-- 2.1: there are `3 ^ n · catalan n` labelled trees with `n` edges. -/
theorem natCard_labelledTree (n : ℕ) : Nat.card (LabelledTree n) = 3 ^ n * catalan n :=
  sorry

/-- 2.1: a labelled tree as a map: a tree `T` with labels on darts, constant around vertices,
differing by at most `1` along edges, and `0` at the root dart. -/
def IsLabelledTreeMap {D : Type*} [Fintype D] [DecidableEq D] (T : CombinatorialMap D)
    (ℓ : D → ℤ) (r : D) : Prop :=
  T.IsTree ∧ (∀ d, ℓ (T.σ d) = ℓ d) ∧ (∀ d, |ℓ (T.α d) - ℓ d| ≤ 1) ∧ ℓ r = 0

/-- 2.1: the labels of a tree read on the darts of its contour map: dart `i` carries the label of
the vertex `aᵢ` at which it starts. -/
def contourLabel {n : ℕ} (t : PlaneTree) (ℓ : List ℕ → ℤ) (i : Fin (2 * n)) : ℤ :=
  ℓ (contourAddr t (i : ℕ))

/-- 2.1: the contour map of a labelled tree, with its labels read on darts, is a labelled tree map
rooted at `0`. -/
theorem isLabelledTreeMap_of_isContourMap {n : ℕ} (hn : 1 ≤ n) {x : LabelledTree n}
    {T : CombinatorialMap (Fin (2 * n))} (hT : IsContourMap x.1.1 T) :
    IsLabelledTreeMap T (contourLabel x.1.1 x.1.2) ⟨0, by omega⟩ :=
  sorry

section Closure

variable {D : Type*} [Fintype D] [DecidableEq D]

/-- 2.2: the least `k` with `lo ≤ k < N` and `p k`. -/
def findFrom (N lo : ℕ) (p : ℕ → Prop) [DecidablePred p] : Option ℕ :=
  (List.range N).find? fun k ↦ decide (lo ≤ k ∧ p k)

variable (T : CombinatorialMap D) (ℓ : D → ℤ) (A : D → Prop) [DecidablePred A]

/-- 2.2: the successor of the corner `d`: the number `k ≥ 1` of steps of the contour `φ` to the
first active corner with label `ℓ d - 1`, or `none` (the corner is then joined to the extra
vertex). -/
def closureSucc (d : D) : Option ℕ :=
  findFrom (Fintype.card D) 1 fun k ↦ A ((T.facePerm ^ k) d) ∧ ℓ ((T.facePerm ^ k) d) = ℓ d - 1

/-- 2.2: the first corner `φ^{-k} j`, `k ≥ lo`, whose successor is `j`. -/
def closureArrival (j : D) (lo : ℕ) : Option ℕ :=
  findFrom (Fintype.card D) lo fun k ↦
    A ((T.facePerm⁻¹ ^ k) j) ∧ closureSucc T ℓ A ((T.facePerm⁻¹ ^ k) j) = some k

/-- 2.2: the rotation of the closed map on the darts `(corner, end)`: `true` is the end of the arc
at its corner, `false` the end at the successor (or at the extra vertex). Clockwise around a
vertex: in each corner the arriving arcs by increasing contour distance, then the departing arc;
around the extra vertex, the minimal corners in decreasing contour order. -/
def closureRotation : {d // A d} × Bool → {d // A d} × Bool
  | (d, true) =>
      if h : A (T.σ d.1) then
        match closureArrival T ℓ A (T.σ d.1) 1 with
        | some k =>
            if h' : A ((T.facePerm⁻¹ ^ k) (T.σ d.1)) then (⟨_, h'⟩, false) else (d, true)
        | none => (⟨T.σ d.1, h⟩, true)
      else (d, true)
  | (i, false) =>
      match closureSucc T ℓ A i.1 with
      | some k =>
          match closureArrival T ℓ A ((T.facePerm ^ k) i.1) (k + 1) with
          | some k' =>
              if h' : A ((T.facePerm⁻¹ ^ k') ((T.facePerm ^ k) i.1)) then (⟨_, h'⟩, false)
              else (i, false)
          | none =>
              if h : A ((T.facePerm ^ k) i.1) then (⟨_, h⟩, true) else (i, false)
      | none =>
          match findFrom (Fintype.card D) 1 (fun k ↦ A ((T.facePerm⁻¹ ^ k) i.1) ∧
              closureSucc T ℓ A ((T.facePerm⁻¹ ^ k) i.1) = none) with
          | some k => if h : A ((T.facePerm⁻¹ ^ k) i.1) then (⟨_, h⟩, false) else (i, false)
          | none => (i, false)

/-- 2.2: exchanging the two ends of an arc. -/
def boolFlip (X : Type*) : Perm (X × Bool) where
  toFun p := (p.1, !p.2)
  invFun p := (p.1, !p.2)
  left_inv p := by simp
  right_inv p := by simp

/-- 2.2: **the closure** of a labelled one-face map along its active corners: one edge per active
corner, from the corner to its successor. Its rotation is a permutation under the hypotheses of
2.3 and 2.5, which are passed as the argument `h`. -/
def closureMap (h : Function.Bijective (closureRotation T ℓ A)) :
    CombinatorialMap ({d // A d} × Bool) where
  σ := Equiv.ofBijective _ h
  α := boolFlip _
  α_involutive p := by simp [boolFlip]
  α_free p hp := by
    obtain ⟨x, b⟩ := p
    cases b <;> simp [boolFlip] at hp

/-- 2.2: the closure rotation is a permutation for a labelled tree (all corners active). -/
theorem bijective_closureRotation_tree {T : CombinatorialMap D} {ℓ : D → ℤ} {r : D}
    (h : IsLabelledTreeMap T ℓ r) : Function.Bijective (closureRotation T ℓ fun _ ↦ True) :=
  sorry

/-- 2.3: **the CVS construction yields a planar quadrangulation** with one face per tree edge
(Le Gall–Miermont, Lemmas 5.3 and 5.4). -/
theorem closureMap_tree_isPlanar_isQuadrangulation {T : CombinatorialMap D} {ℓ : D → ℤ} {r : D}
    (h : IsLabelledTreeMap T ℓ r) :
    (closureMap T ℓ _ (bijective_closureRotation_tree h)).IsPlanar ∧
      (closureMap T ℓ _ (bijective_closureRotation_tree h)).IsQuadrangulation :=
  sorry

/-- 2.4: **distances from labels** (Le Gall–Miermont, Proposition 5.8): in the CVS
quadrangulation, a tree vertex is at distance `ℓ - min ℓ + 1` from the extra vertex, the vertex of
the arriving end of any minimal corner `d₀`. -/
theorem closureMap_tree_dist {T : CombinatorialMap D} {ℓ : D → ℤ} {r : D}
    (h : IsLabelledTreeMap T ℓ r) {d₀ : D} (hd₀ : ∀ d, ℓ d₀ ≤ ℓ d) (d : D) :
    ((closureMap T ℓ _ (bijective_closureRotation_tree h)).dist
        (CombinatorialMap.vertexOf _ (⟨d, trivial⟩, true))
        (CombinatorialMap.vertexOf _ (⟨d₀, trivial⟩, false)) : ℤ) = ℓ d - ℓ d₀ + 1 :=
  sorry

/-- 2.4: **contour upper bound** (Le Gall–Miermont, Proposition 5.9(i)). From corner `e`,
follow the face permutation for `k` steps, up to its first return. The minimum uses both
endpoints of this directed contour interval. -/
theorem closureMap_tree_dist_le_contour_min {T : CombinatorialMap D} {ℓ : D → ℤ} {r : D}
    (h : IsLabelledTreeMap T ℓ r) (e : D) (k : ℕ) (hk : k < T.faceDegree e) :
    let Q := closureMap T ℓ _ (bijective_closureRotation_tree h)
    let f := (T.facePerm ^ k) e
    let m := (Finset.range (k + 1)).inf' ⟨0, Finset.mem_range.mpr (Nat.zero_lt_succ k)⟩
      (fun i ↦ ℓ ((T.facePerm ^ i) e))
    (Q.dist (Q.vertexOf (⟨e, trivial⟩, true)) (Q.vertexOf (⟨f, trivial⟩, true)) : ℤ) ≤
      ℓ e + ℓ f - 2 * m + 2 :=
  sorry

/-- 2.4: **tree-path (cactus) lower bound** (Le Gall–Miermont, Proposition 5.9(ii)).
The corners in the minimum are precisely those based at vertices of the unique tree path
between the vertices of `e` and `f`. -/
theorem closureMap_tree_dist_ge_path_min {T : CombinatorialMap D} {ℓ : D → ℤ} {r : D}
    (h : IsLabelledTreeMap T ℓ r) (e f : D) :
    let Q := closureMap T ℓ _ (bijective_closureRotation_tree h)
    let distT (a b : D) := T.dist (T.vertexOf a) (T.vertexOf b)
    let path := Finset.univ.filter fun d : D ↦ distT e d + distT d f = distT e f
    let m := path.inf' ⟨e, Finset.mem_filter.mpr
      ⟨Finset.mem_univ e, by simp [distT, CombinatorialMap.dist]⟩⟩ ℓ
    ℓ e + ℓ f - 2 * m ≤
      (Q.dist (Q.vertexOf (⟨e, trivial⟩, true)) (Q.vertexOf (⟨f, trivial⟩, true)) : ℤ) :=
  sorry

end Closure

/-- 2.3: `f` is **the Cori–Vauquelin–Schaeffer bijection**: it sends `(x, ε)` to the closure of the
contour map of the labelled tree `x` with all corners active, carried to `Fin (4 n)` by any
numbering `e` that sends the root `(0, !ε)` to `0`, and pointed at the extra vertex `v*`, the
arriving end of a corner `d₀` of minimal label. Applying the specification uses the proof `hb`
from `isLabelledTreeMap_of_isContourMap` and `bijective_closureRotation_tree`. -/
def IsCVSEquiv {n : ℕ} (hn : 1 ≤ n)
    (f : LabelledTree n × Bool ≃ PointedRootedClass (D := Fin (4 * n))
      (fun M ↦ M.IsPlanar ∧ M.IsQuadrangulation) ⟨0, by omega⟩) : Prop :=
  ∀ (x : LabelledTree n) (ε : Bool) (T : CombinatorialMap (Fin (2 * n)))
    (_ : IsContourMap x.1.1 T)
    (hb : Function.Bijective
      (closureRotation T (contourLabel x.1.1 x.1.2) (fun _ : Fin (2 * n) ↦ True)))
    (d₀ : Fin (2 * n))
    (_ : ∀ d : Fin (2 * n), contourLabel x.1.1 x.1.2 d₀ ≤ contourLabel x.1.1 x.1.2 d)
    (e : {d : Fin (2 * n) // True} × Bool ≃ Fin (4 * n))
    (_ : e (⟨⟨0, by omega⟩, trivial⟩, !ε) = ⟨0, by omega⟩),
    ∃ Q : {M : CombinatorialMap (Fin (4 * n)) // M.IsPlanar ∧ M.IsQuadrangulation},
      Q.1 = (closureMap T _ _ hb).transport e ∧
        f (x, ε) = Quot.mk _ (Q, e (⟨d₀, trivial⟩, false))

/-- 2.3: **the Cori–Vauquelin–Schaeffer bijection exists** (Le Gall–Miermont, Theorem 5.5):
labelled trees with `n ≥ 1` edges times a sign are in bijection with rooted pointed planar
quadrangulations with `n` faces (`PointedRootedClass` on `Fin (4 n)`, rooted at `0`), through
the closure. -/
theorem exists_cvs_equiv {n : ℕ} (hn : 1 ≤ n) :
    ∃ f : LabelledTree n × Bool ≃ PointedRootedClass (D := Fin (4 * n))
        (fun M ↦ M.IsPlanar ∧ M.IsQuadrangulation) ⟨0, by omega⟩,
      IsCVSEquiv hn f :=
  sorry

/-- 2.5: a mobile drawn as a tree map: white vertices (colour `true`, the root's) carry labels;
around each black vertex, the label of the next white neighbour in the rotation is at least the
label of the previous one minus `1`. Black darts carry the junk label `0`, so that a labelling is
determined by its white values. -/
def IsMobileMap {D : Type*} [Fintype D] [DecidableEq D] (T : CombinatorialMap D)
    (c : D → Bool) (ℓ : D → ℤ) (r : D) : Prop :=
  T.IsTree ∧ (∀ d, c (T.σ d) = c d) ∧ (∀ d, c (T.α d) ≠ c d) ∧ c r = true ∧
    (∀ d, c d = true → ℓ (T.σ d) = ℓ d) ∧ (∀ d, c d = false → ℓ d = 0) ∧ ℓ r = 0 ∧
    ∀ d, c d = false → ℓ (T.α d) - 1 ≤ ℓ (T.α (T.σ d))

/-- 2.5: the closure rotation is a permutation for a mobile, with the white corners active: the
mobile constraint is the unit-drop condition of 2.2 for the white corners. -/
theorem bijective_closureRotation_mobile {D : Type*} [Fintype D] [DecidableEq D]
    {T : CombinatorialMap D} {c : D → Bool} {ℓ : D → ℤ} {r : D} (h : IsMobileMap T c ℓ r) :
    Function.Bijective (closureRotation T ℓ fun d ↦ c d = true) :=
  sorry

/-- 2.5: **the BDG closure** of a mobile along its white corners is a planar bipartite map whose
faces correspond to the black vertices, a black vertex of degree `k` giving a face of degree `2 k`,
and whose vertices are the white vertices and the extra vertex (Bouttier–Di Francesco–Guitter, §2;
Marckert–Miermont, Proposition 6). **Root face** (proved here): the face bijection sends the first
black child of the white root, the vertex of `α r`, to the face of the dart `(r, false)`, which is
the root for the sign `ε = true` (root oriented away from the extra vertex). The face of
`(r, true)` is not selected: on `node [leaf, node [leaf]]` with labels `0` it has degree `4`,
while the first black child is a leaf. -/
theorem bdg_closureMap {D : Type*} [Fintype D] [DecidableEq D] {T : CombinatorialMap D}
    {c : D → Bool} {ℓ : D → ℤ} {r : D} (h : IsMobileMap T c ℓ r) :
    (closureMap T ℓ _ (bijective_closureRotation_mobile h)).IsPlanar ∧
      (closureMap T ℓ _ (bijective_closureRotation_mobile h)).IsBipartite ∧
      Nat.card (closureMap T ℓ _ (bijective_closureRotation_mobile h)).Vertex =
        Nat.card {v : T.Vertex // c v.out = true} + 1 ∧
      ∃ f : {v : T.Vertex // c v.out = false} ≃
          (closureMap T ℓ _ (bijective_closureRotation_mobile h)).Face,
        (∀ v : {v : T.Vertex // c v.out = false},
          (closureMap T ℓ _ (bijective_closureRotation_mobile h)).faceDegree (f v).out =
            2 * T.vertexDegree v.1.out) ∧
        ∀ v : {v : T.Vertex // c v.out = false}, v.1 = T.vertexOf (T.α r) →
          f v = (closureMap T ℓ _ (bijective_closureRotation_mobile h)).faceOf
            (⟨r, h.2.2.2.1⟩, false) :=
  sorry

/-- 2.5: **distances from labels in the BDG closure** (Janson–Stefánsson, (2.4);
Marckert–Miermont, Proposition 6): a white vertex is at distance `ℓ - min ℓ + 1` from the extra
vertex, the vertex of the arriving end of any white corner `d₀` of minimal label. -/
theorem bdg_closureMap_dist {D : Type*} [Fintype D] [DecidableEq D] {T : CombinatorialMap D}
    {c : D → Bool} {ℓ : D → ℤ} {r : D} (h : IsMobileMap T c ℓ r) {d₀ : D}
    (hd₀ : c d₀ = true) (hmin : ∀ d : D, c d = true → ℓ d₀ ≤ ℓ d) {d : D} (hd : c d = true) :
    ((closureMap T ℓ _ (bijective_closureRotation_mobile h)).dist
        (CombinatorialMap.vertexOf _ (⟨d, hd⟩, true))
        (CombinatorialMap.vertexOf _ (⟨d₀, hd₀⟩, false)) : ℤ) = ℓ d - ℓ d₀ + 1 :=
  sorry

/-- 2.5: the number of labellings of a mobile with `k`-valent black vertices is
`∏ C(2k - 1, k - 1)` (Marckert–Miermont, (11)); here for a mobile whose black vertices are the
odd-depth vertices of a plane tree, labels being determined by their increments. -/
def mobileLabelCount (t : PlaneTree) : ℕ :=
  (((t.vertices.filter fun u ↦ decide (u.length % 2 = 1)).map fun u ↦
      Nat.choose (2 * (t.degreeAt u + 1) - 1) (t.degreeAt u))).prod

/-- 2.5: a **labelling of the mobile** `t` (Janson–Stefánsson, (2.1); Marckert–Miermont, (8)):
the white (even-depth) vertices carry integer labels, the root `0`; around every black vertex `u`,
its white parent `u₀` and white children `u₁, …, u_(k-1)`, read cyclically, satisfy
`ℓ(uⱼ₊₁) ≥ ℓ(uⱼ) - 1`. Reversing the cyclic order with labels fixed can violate this rule:
the clockwise labels `0, 2, 1` become `0, 1, 2`, with a drop of `2` from `2` to `0`.
Black vertices and non-vertices carry the junk label `0`. -/
def IsMobileLabelling (t : PlaneTree) (ℓ : List ℕ → ℤ) : Prop :=
  ℓ [] = 0 ∧ (∀ u : List ℕ, u ∉ t.vertices ∨ u.length % 2 = 1 → ℓ u = 0) ∧
    ∀ u : List ℕ, u ∈ t.vertices → u.length % 2 = 1 → ∀ j : ℕ, j ≤ t.degreeAt u →
      (if j = 0 then ℓ u.dropLast else ℓ (u ++ [j])) - 1 ≤
        (if j = t.degreeAt u then ℓ u.dropLast else ℓ (u ++ [j + 1]))

/-- 2.5: labelled mobiles with `n` edges. -/
def LabelledMobile (n : ℕ) : Type :=
  {p : PlaneTree × (List ℕ → ℤ) // p.1.size = n + 1 ∧ IsMobileLabelling p.1 p.2}

/-- 2.5: a mobile `t` has `mobileLabelCount t` labellings (Marckert–Miermont, (11)). -/
theorem natCard_mobileLabelling (t : PlaneTree) :
    Nat.card {ℓ : List ℕ → ℤ // IsMobileLabelling t ℓ} = mobileLabelCount t :=
  sorry

/-- 2.5: the colour of the dart `i` of a contour map: white (`true`) iff it starts at a vertex of
even depth. -/
def contourColour {n : ℕ} (t : PlaneTree) (i : Fin (2 * n)) : Bool :=
  decide ((contourAddr t (i : ℕ)).length % 2 = 0)

/-- 2.5: the contour map of a labelled mobile, coloured by depth parity and with its labels read on
darts, is a mobile map rooted at `0`. -/
theorem isMobileMap_of_isContourMap {n : ℕ} (hn : 1 ≤ n) {x : LabelledMobile n}
    {T : CombinatorialMap (Fin (2 * n))} (hT : IsContourMap x.1.1 T) :
    IsMobileMap T (contourColour x.1.1) (contourLabel x.1.1 x.1.2) ⟨0, by omega⟩ :=
  sorry

/-- 2.5: rooted pointed planar bipartite maps with `n` edges: classes on `Fin (2 n)` rooted at
`0`. -/
abbrev PointedBipartiteClass {n : ℕ} (hn : 1 ≤ n) : Type :=
  PointedRootedClass (D := Fin (2 * n)) (fun M ↦ M.IsPlanar ∧ M.IsBipartite) ⟨0, by omega⟩

/-- 2.5: `f` is **the Bouttier–Di Francesco–Guitter bijection**: it sends `(x, ε)` to the closure
of the contour map of the mobile `x` along its white corners, carried to `Fin (2 n)` by any
numbering `e` that sends the root `(0, !ε)` to `0` (the arc of the root corner, oriented away
from `v*` for `ε = true`), and pointed at the extra vertex `v*`, the arriving end of a white
corner `d₀` of minimal label. Applying the specification uses proofs `h` and `hb` from
`isMobileMap_of_isContourMap` and `bijective_closureRotation_mobile`. -/
def IsBDGEquiv {n : ℕ} (hn : 1 ≤ n) (f : LabelledMobile n × Bool ≃ PointedBipartiteClass hn) :
    Prop :=
  ∀ (x : LabelledMobile n) (ε : Bool) (T : CombinatorialMap (Fin (2 * n)))
    (_ : IsContourMap x.1.1 T)
    (h : IsMobileMap T (contourColour x.1.1) (contourLabel x.1.1 x.1.2) ⟨0, by omega⟩)
    (hb : Function.Bijective
      (closureRotation T (contourLabel x.1.1 x.1.2)
        (fun d : Fin (2 * n) ↦ contourColour x.1.1 d = true)))
    (d₀ : Fin (2 * n)) (hd₀ : contourColour x.1.1 d₀ = true)
    (_ : ∀ d : Fin (2 * n), contourColour x.1.1 d = true →
      contourLabel x.1.1 x.1.2 d₀ ≤ contourLabel x.1.1 x.1.2 d)
    (e : {d : Fin (2 * n) // contourColour x.1.1 d = true} × Bool ≃ Fin (2 * n))
    (_ : e (⟨⟨0, by omega⟩, h.2.2.2.1⟩, !ε) = ⟨0, by omega⟩),
    ∃ M : {M : CombinatorialMap (Fin (2 * n)) // M.IsPlanar ∧ M.IsBipartite},
      M.1 = (closureMap T _ _ hb).transport e ∧
        f (x, ε) = Quot.mk _ (M, e (⟨d₀, hd₀⟩, false))

/-- 2.5: **the BDG bijection exists** (Bouttier–Di Francesco–Guitter, §2.4;
Janson–Stefánsson, §2; Marzouk 2017, §2.3): labelled mobiles with `n ≥ 1` edges times a sign are
in bijection with rooted pointed planar bipartite maps with `n` edges, through the closure. -/
theorem exists_bdg_equiv {n : ℕ} (hn : 1 ≤ n) :
    ∃ f : LabelledMobile n × Bool ≃ PointedBipartiteClass hn, IsBDGEquiv hn f :=
  sorry

/-- 2.6: the child counts of the vertices in depth-first order (BienaymeGaltonWatsonTrees 2.1). -/
def PlaneTree.degrees (t : PlaneTree) : List ℕ := t.vertices.map t.degreeAt

/-- 2.6: the depths of the vertices in depth-first order (BienaymeGaltonWatsonTrees 2.2). -/
def PlaneTree.heights (t : PlaneTree) : List ℕ := t.vertices.map List.length

mutual
/-- 2.6: the Janson–Stefánsson tree of the subtree of a white vertex. -/
def jsWhite : PlaneTree → PlaneTree
  | .node _ bs => jsChain bs
/-- 2.6: the chain `b₁ → b₂ → ⋯ → b_m → w` built from the black children of a white vertex; each
`bᵢ` also carries the trees of its white children, before the continuation of the chain. -/
def jsChain : List PlaneTree → PlaneTree
  | [] => .leaf ()
  | .node _ ws :: bs => .node () (jsWhiteList ws ++ [jsChain bs])
/-- 2.6: `jsWhite` along a list. -/
def jsWhiteList : List PlaneTree → List PlaneTree
  | [] => []
  | w :: ws => jsWhite w :: jsWhiteList ws
end

/-- 2.6: a **bridge labelling** of a plane tree, the labels of the Janson–Stefánsson tree
(Marzouk 2018, §2.2, (1); Marzouk 2017, §2.2): root label `0`; at a vertex `u` with `k ≥ 1`
children, with `x₀ = 0` and `xⱼ = ℓ (u ++ [j]) - ℓ u`, every step `xⱼ - xⱼ₋₁` is at least `-1` and
`x_k = 0` (the last child carries its parent's label); `ℓ = 0` off the vertices. Unlike
`IsLabelling` (three labellings of the one-edge tree), the one-edge tree has one. -/
def IsBridgeLabelling (t : PlaneTree) (ℓ : List ℕ → ℤ) : Prop :=
  ℓ [] = 0 ∧
    (∀ u : List ℕ, u ∈ t.vertices → 1 ≤ t.degreeAt u → ℓ (u ++ [t.degreeAt u]) = ℓ u) ∧
    (∀ u : List ℕ, u ∈ t.vertices → ∀ j : ℕ, 1 ≤ j → j ≤ t.degreeAt u →
      (if j = 1 then ℓ u else ℓ (u ++ [j - 1])) - 1 ≤ ℓ (u ++ [j])) ∧
    ∀ u : List ℕ, u ∉ t.vertices → ℓ u = 0

/-- 2.6: bridge-labelled plane trees with `n` edges. -/
def BridgeLabelledTree (n : ℕ) : Type :=
  {p : PlaneTree × (List ℕ → ℤ) // p.1.size = n + 1 ∧ IsBridgeLabelling p.1 p.2}

/-- 2.6: a plane tree has `∏ C(2k - 1, k - 1)` bridge labellings, over its vertices with `k ≥ 1`
children (Marzouk 2017, Remark 2, (7)–(8)). -/
theorem natCard_bridgeLabelling (t : PlaneTree) :
    Nat.card {ℓ : List ℕ → ℤ // IsBridgeLabelling t ℓ} =
      ((t.vertices.filter fun u : List ℕ ↦ 1 ≤ t.degreeAt u).map fun u : List ℕ ↦
        Nat.choose (2 * t.degreeAt u - 1) (t.degreeAt u - 1)).prod :=
  sorry

/-- 2.6: **the Janson–Stefánsson bijection** (Janson–Stefánsson, §3; Marzouk 2017, §2.4): it
preserves the number of vertices, is a bijection of plane trees, sends the white (even-depth)
vertices to the leaves, and for every `k` the black (odd-depth) vertices with `k` children are as
many as the vertices with `k + 1` children of the image. -/
theorem jsWhite_bijective :
    Function.Bijective jsWhite ∧ ∀ t : PlaneTree, (jsWhite t).size = t.size ∧
      (jsWhite t).degrees.count 0 = (t.heights.filter fun h ↦ h % 2 = 0).length ∧
      ∀ k, (jsWhite t).degrees.count (k + 1) =
        ((t.vertices.filter fun u ↦ u.length % 2 = 1).map t.degreeAt).count k :=
  sorry

/-- 2.6: `g` is **the correspondence of labellings of the Janson–Stefánsson bijection**
(Marzouk 2017, §2.4 and Lemma 1): the labels of the vertices of `jsWhite t` in depth-first order
under `g ℓ` are those of the white contour sequence `c◦ₖ = a₂ₖ`, `0 ≤ k ≤ n`, of `t` under `ℓ`
(whose last term is the closing visit to the root). A bridge labelling vanishes off the vertices,
so this determines `g`. -/
def IsJSLabellingEquiv (t : PlaneTree)
    (g : {ℓ : List ℕ → ℤ // IsMobileLabelling t ℓ} ≃
      {ℓ : List ℕ → ℤ // IsBridgeLabelling (jsWhite t) ℓ}) : Prop :=
  ∀ ℓ : {ℓ : List ℕ → ℤ // IsMobileLabelling t ℓ}, (jsWhite t).vertices.map (g ℓ).1 =
    (List.range t.size).map fun k : ℕ ↦ ℓ.1 (contourAddr t (2 * k))

/-- 2.6: **labelled mobiles and bridge-labelled trees** (Marzouk 2017, §2.4 and Lemma 1): the
mobile labellings of `t` are in bijection with the bridge labellings of `jsWhite t` through the
white contour sequence (`IsJSLabellingEquiv`). -/
theorem exists_mobileLabelling_equiv_bridgeLabelling (t : PlaneTree) :
    ∃ g : {ℓ : List ℕ → ℤ // IsMobileLabelling t ℓ} ≃
        {ℓ : List ℕ → ℤ // IsBridgeLabelling (jsWhite t) ℓ},
      IsJSLabellingEquiv t g :=
  sorry

/-- 2.6: the bridge labellings of `jsWhite t` are as many as the mobile labellings of `t`. A
sanity check that `IsBridgeLabelling` and `mobileLabelCount` say what is meant: it follows from
`exists_mobileLabelling_equiv_bridgeLabelling` and `natCard_mobileLabelling`, and asks the
implementer for nothing. -/
theorem natCard_bridgeLabelling_jsWhite (t : PlaneTree) :
    Nat.card {ℓ : List ℕ → ℤ // IsBridgeLabelling (jsWhite t) ℓ} = mobileLabelCount t := by
  obtain ⟨g, _⟩ := exists_mobileLabelling_equiv_bridgeLabelling t
  exact (Nat.card_congr g.symm).trans (natCard_mobileLabelling t)

/-- 2.5–2.6: **the root face** (Marzouk 2018, p. 8, property (iii), in its conventions): for the
root oriented away from `v*` (`ε = true`, root dart `(0, false)`), the root face of the BDG
closure of a mobile has degree twice the number of children of the root of `jsWhite t`. -/
theorem faceDegree_root_closureMap_mobile {n : ℕ} (hn : 1 ≤ n) (x : LabelledMobile n)
    (T : CombinatorialMap (Fin (2 * n))) (hT : IsContourMap x.1.1 T)
    (h : IsMobileMap T (contourColour x.1.1) (contourLabel x.1.1 x.1.2) ⟨0, by omega⟩) :
    (closureMap T _ _ (bijective_closureRotation_mobile h)).faceDegree
        (⟨⟨0, by omega⟩, h.2.2.2.1⟩, false) =
      2 * (jsWhite x.1.1).degreeAt [] :=
  sorry

/-! ## Layer 3: enumeration -/

namespace CombinatorialMap

variable {D : Type*} [Fintype D] [DecidableEq D] (M : CombinatorialMap D)

/-- 3.1: the rotation of Tutte's quadrangulation: around a vertex of `M` as in `M`, around the
vertex of a face along `φ⁻¹`. -/
def quadRotation : Perm (D × Bool) where
  toFun p := if p.2 then (M.σ p.1, true) else (M.facePerm⁻¹ p.1, false)
  invFun p := if p.2 then (M.σ⁻¹ p.1, true) else (M.facePerm p.1, false)
  left_inv p := by obtain ⟨d, b⟩ := p; cases b <;> simp
  right_inv p := by obtain ⟨d, b⟩ := p; cases b <;> simp

/-- 3.1: **Tutte's quadrangulation of a map**: one vertex per vertex and per face of `M`, one edge
per corner. -/
def quadrangulation : CombinatorialMap (D × Bool) where
  σ := M.quadRotation
  α := boolFlip D
  α_involutive p := by simp [boolFlip]
  α_free p hp := by
    obtain ⟨x, b⟩ := p
    cases b <;> simp [boolFlip] at hp

/-- 3.1: it is a quadrangulation with the Euler characteristic of `M`, planar iff `M` is. -/
theorem quadrangulation_spec :
    M.quadrangulation.IsQuadrangulation ∧ M.quadrangulation.eulerChar = M.eulerChar ∧
      (M.quadrangulation.IsConnected ↔ M.IsConnected) ∧
      (M.quadrangulation.IsPlanar ↔ M.IsPlanar) :=
  sorry

end CombinatorialMap

/-- 3.1: **Tutte's bijection**: the quadrangulation of a planar map induces a bijection between
rooted planar maps with `n` edges and rooted planar quadrangulations with `n` faces, the root
`0` going to `(0, true)`. -/
theorem exists_rootedClass_equiv_quadrangulation {n : ℕ} (hn : 1 ≤ n) :
    ∃ f : RootedClass (D := Fin (2 * n)) (fun M ↦ M.IsPlanar) ⟨0, by omega⟩ ≃
        RootedClass (D := Fin (2 * n) × Bool) (fun M ↦ M.IsPlanar ∧ M.IsQuadrangulation)
          (⟨0, by omega⟩, true),
      ∀ (M : CombinatorialMap (Fin (2 * n))) (hM : M.IsPlanar),
        ∃ hQ : M.quadrangulation.IsPlanar ∧ M.quadrangulation.IsQuadrangulation,
          f (Quot.mk _ ⟨M, hM⟩) = Quot.mk _ ⟨M.quadrangulation, hQ⟩ :=
  sorry

/-- 3.2: **Tutte's formula for quadrangulations** (Le Gall–Miermont, Corollary 5.6). -/
theorem tutte_quadrangulations {n : ℕ} (hn : 1 ≤ n) :
    (n + 2) * Nat.card (RootedClass (D := Fin (4 * n))
      (fun M ↦ M.IsPlanar ∧ M.IsQuadrangulation) ⟨0, by omega⟩) = 2 * 3 ^ n * catalan n :=
  sorry

/-- 3.2: **Tutte's formula for planar maps** (Tutte 1963, (5.1)): `2 · 3ⁿ (2n)! / (n! (n+2)!)`. -/
theorem tutte_planarMaps {n : ℕ} (hn : 1 ≤ n) :
    (n + 2) * Nat.card (RootedClass (D := Fin (2 * n)) (fun M ↦ M.IsPlanar) ⟨0, by omega⟩) =
      2 * 3 ^ n * catalan n :=
  sorry

/-- 3.2: **well-labelled trees** (Chassaing–Schaeffer, Theorem 1 and (2), with Tutte's count):
`(n + 2)` times the number of well-labelled trees with `n` edges is `2 · 3 ^ n · catalan n`. -/
theorem natCard_wellLabelledTree (n : ℕ) :
    (n + 2) * Nat.card (WellLabelledTree n) = 2 * 3 ^ n * catalan n :=
  sorry

/-- 3.2: count labelled plane trees with `n` edges whose labels are positive after the
root label is shifted from zero to `i`. The positivity test is restricted to vertices. -/
def positiveLabelCount (i n : ℕ) : ℕ :=
  Nat.card {x : LabelledTree n // ∀ u ∈ x.1.1.vertices, 0 < (i : ℤ) + x.1.2 u}

/-- Splitting off the first child gives the coefficients of the distance-refined
quadrangulation series. Height zero is forbidden even for the one-vertex tree. -/
theorem positiveLabelCount_rec :
    (∀ n, positiveLabelCount 0 n = 0) ∧ (∀ i, positiveLabelCount (i + 1) 0 = 1) ∧
      ∀ i n, positiveLabelCount (i + 1) (n + 1) =
        ∑ k ∈ Finset.range (n + 1), positiveLabelCount (i + 1) (n - k) *
          (positiveLabelCount i k + positiveLabelCount (i + 1) k + positiveLabelCount (i + 2) k) :=
  sorry

/-- 3.3: **bipartite maps with prescribed face degrees**: `n_k` faces of degree `2 k` for
`1 ≤ k ≤ K`, `F = ∑ n_k` faces and `N = ∑ k n_k ≥ 1` edges. The number of rooted planar maps
times `(N + 2 - F)! ∏ n_k!` is `2 · N! · ∏ C(2k - 1, k - 1) ^ n_k`. -/
theorem card_rootedClass_faceDegrees {K : ℕ} (nk : Fin K → ℕ) {N : ℕ} (hN : 1 ≤ N)
    (hsum : ∑ k : Fin K, ((k : ℕ) + 1) * nk k = N) :
    Nat.card (RootedClass (D := Fin (2 * N)) (fun M ↦ M.IsPlanar ∧
        (∀ k : Fin K, Nat.card {f : M.Face // M.faceDegree f.out = 2 * ((k : ℕ) + 1)} = nk k) ∧
        ∀ d, ∃ k : Fin K, M.faceDegree d = 2 * ((k : ℕ) + 1)) ⟨0, by omega⟩) *
      ((N + 2 - ∑ k : Fin K, nk k).factorial * ∏ k : Fin K, (nk k).factorial) =
      2 * N.factorial * ∏ k : Fin K, Nat.choose (2 * ((k : ℕ) + 1) - 1) k ^ nk k :=
  sorry

/-- 3.3: reroot a connected map. If each map in the family has exactly `c` faces of degree
`b`, then `b * c` of its darts select such a root face. The identity also covers empty families. -/
theorem card_rootedClass_rootFaceDegree {D : Type*} [Fintype D] [DecidableEq D]
    (P : CombinatorialMap D → Prop) (hP : ∀ M τ, P M → P (M.relabel τ))
    (hconn : ∀ M, P M → M.IsConnected) (r : D) (b c : ℕ)
    (hcount : ∀ M, P M → Nat.card {f : M.Face // M.faceDegree f.out = b} = c) :
    Fintype.card D * Nat.card (RootedClass (fun M ↦ P M ∧ M.faceDegree r = b) r) =
      b * c * Nat.card (RootedClass P r) :=
  sorry

/-- 3.4: **Krikun's formula** for planar triangulations of the `m`-gon with simple boundary and
`p` inner vertices (Krikun, Theorem 1 with `r = 0`); they have `n = 2 m + 3 p - 3` edges. -/
theorem krikun {m p : ℕ} (hm : 1 ≤ m) (hmp : 2 ≤ m ∨ 1 ≤ p) :
    4 * p.factorial * (2 * m + p - 1).doubleFactorial *
      Nat.card (RootedClass (D := Fin (2 * (2 * m + 3 * p - 3)))
        (fun M ↦ M.IsPlanar ∧ M.IsSimpleBoundaryTriangulation ⟨0, by omega⟩ m) ⟨0, by omega⟩) =
      4 ^ p * (2 * m + 3 * p - 5).doubleFactorial * m * Nat.choose (2 * m) m :=
  sorry

/-! ### 3.5 Deleting and reinserting the root edge -/

/-- Rooted planar maps with `n` edges and root-face degree `p`. The boundary is the full face
walk, which may repeat vertices or edges. At zero edges there is just the vertex disk, at
perimeter zero. -/
def DiskClass : (n p : ℕ) → Type
  | 0, p => PLift (p = 0)
  | n + 1, p => RootedClass (D := Fin (2 * (n + 1)))
      (fun M ↦ M.IsPlanar ∧ M.faceDegree ⟨0, by omega⟩ = p) ⟨0, by omega⟩

/-- A numbered representative for reading the darts of a disk. The vertex disk has no darts. -/
def DiskClass.dartMap {n p : ℕ} : DiskClass n p → CombinatorialMap (Fin (2 * n)) :=
  match n with
  | 0 => fun _ ↦
      { σ := 1, α := 1, α_involutive := fun _ ↦ rfl, α_free := fun d ↦ Fin.elim0 d }
  | _ + 1 => fun c ↦ (Quot.out c).1

/-- Possible results of deleting the root edge of a disk with `n+1` edges and perimeter `p+1`.
In the split case the first disk is at the tail of the old root. In the merge case the deleted
inner face has degree `k+1`; its degree records the boundary position for reinsertion. -/
inductive DiskDeletion (n p : ℕ) : Type
  | split {i j a b : ℕ} (edges : i + j = n) (boundary : a + b + 2 = p + 1)
      (tail : DiskClass i a) (head : DiskClass j b)
  | merge (k : ℕ) (disk : DiskClass n (p + k))

/-- The first clockwise successor skipping the root pair, provided the cycle contains a
surviving dart. At most two successive darts can be skipped. -/
def CombinatorialMap.nextAfterRootDeletion {D : Type*} [Fintype D] [DecidableEq D]
    (M : CombinatorialMap D) (r d : D) : D :=
  let x := M.σ d
  if x = r ∨ x = M.α r then
    let y := M.σ x
    if y = r ∨ y = M.α r then M.σ y else y
  else x

/-- The dart embedding of a component after deleting the root pair intertwines its edge and
rotation permutations. A nonempty component is rooted immediately after `atDart` in the
old rotation, skipping deleted darts. -/
def IsRootDeletionPiece {D : Type*} [Fintype D] [DecidableEq D] (M : CombinatorialMap D)
    (r atDart : D) {n p : ℕ} (c : DiskClass n p) (e : Fin (2 * n) → D) : Prop :=
  (∀ d, e (c.dartMap.α d) = M.α (e d) ∧
    e (c.dartMap.σ d) = M.nextAfterRootDeletion r (e d)) ∧
  ∀ d : Fin (2 * n), d.val = 0 → e d = M.nextAfterRootDeletion r atDart

/-- The two darts of the deleted edge determine which case occurs. Exactly the remaining
darts are carried to the resulting disk or ordered pair of disks, with the inherited rotations,
edge pairs and roots. -/
def IsRootEdgeDeletion {n p : ℕ} (c : DiskClass (n + 1) (p + 1)) :
    DiskDeletion n p → Prop :=
  let M := c.dartMap
  let r : Fin (2 * (n + 1)) := ⟨0, by omega⟩
  let remaining := {d : Fin (2 * (n + 1)) // d ≠ r ∧ d ≠ M.α r}
  fun result ↦ match result with
  | .split (i := i) (j := j) _ _ tail head =>
      M.faceOf r = M.faceOf (M.α r) ∧
      ∃ e : (Fin (2 * i) ⊕ Fin (2 * j)) ≃ remaining,
        IsRootDeletionPiece M r r tail (fun d ↦ (e (Sum.inl d)).1) ∧
        IsRootDeletionPiece M r (M.α r) head (fun d ↦ (e (Sum.inr d)).1)
  | .merge k disk =>
      M.faceOf r ≠ M.faceOf (M.α r) ∧ M.faceDegree (M.α r) = k + 1 ∧
      ∃ e : Fin (2 * n) ≃ remaining, IsRootDeletionPiece M r r disk (fun d ↦ (e d).1)

/-- Reversible deletion on rooted classes of all finite planar disks, including monogons,
loops and bridges. The graph of the equivalence is the dart-level deletion relation. -/
theorem exists_rootEdgeDeletion_equiv (n p : ℕ) :
    ∃ f : DiskClass (n + 1) (p + 1) ≃ DiskDeletion n p,
      ∀ c result, f c = result ↔ IsRootEdgeDeletion c result :=
  sorry

/-- The perimeter polynomial of all rooted planar maps with `n` edges, with the vertex disk
counted at size and degree zero. -/
def diskPerimeterPolynomial (n : ℕ) : Polynomial ℕ :=
  ∑ b ∈ Finset.range (2 * n + 1), Polynomial.monomial b (Nat.card (DiskClass n b))

/-- 3.5: the edge-by-edge polynomial form of Tutte's equation with catalytic variable `X`
(Chapuy, Theorem 6). A disk of outer degree `b` admits one non-bridge insertion of each
new outer degree from 1 to `b+1`. -/
theorem diskPerimeterPolynomial_tutte :
    diskPerimeterPolynomial 0 = 1 ∧ ∀ n : ℕ,
      diskPerimeterPolynomial (n + 1) =
        Polynomial.X ^ 2 *
          (∑ i ∈ Finset.range (n + 1), diskPerimeterPolynomial i * diskPerimeterPolynomial (n - i)) +
        (∑ b ∈ Finset.range (2 * n + 1),
          (Nat.card (DiskClass n b)) •
            (∑ j ∈ Finset.range (b + 1), (Polynomial.X : Polynomial ℕ) ^ (j + 1))) :=
  sorry

/-! ### 3.6 Minimal orientations of simple triangulations -/

namespace CombinatorialMap

variable {D : Type*} [Fintype D] [DecidableEq D] (M : CombinatorialMap D)

/-- The root face is the outer triangle. Simplicity applies to the whole multigraph. -/
def IsSimpleTriangulation (r : D) : Prop :=
  M.IsPlanar ∧ M.multigraph.Simple ∧ M.IsSimpleBoundaryTriangulation r 3

/-- A vertex incident with the outer face. -/
def IsOuterVertex (r : D) (v : M.Vertex) : Prop :=
  ∃ d : D, M.vertexOf d = v ∧ M.faceOf d = M.faceOf r

/-- The spanning multigraph of edges not incident with the root face. -/
def innerGraph (r : D) : Graph M.Vertex M.Edge :=
  M.multigraph.restrict {e | ∀ d : D, M.edgeOf d = e → M.faceOf d ≠ M.faceOf r}

/-- The inner edges of a triangulation have prescribed outdegrees, three at interior vertices
and zero on the outer triangle. -/
def IsThreeOrientation (r : D) [Fintype (M.innerGraph r).edgeSet]
    (o : (M.innerGraph r).Orientation) : Prop :=
  ∀ v : (M.innerGraph r).vertexSet,
    (M.IsOuterVertex r v.1 → o.outdegree v = 0) ∧ (¬ M.IsOuterVertex r v.1 → o.outdegree v = 3)

/-- The dart traverses an inner edge in its chosen direction. -/
def FollowsInnerOrientation (r : D) (o : (M.innerGraph r).Orientation) (d : D) : Prop :=
  ∃ e : (M.innerGraph r).edgeSet, e.1 = M.edgeOf d ∧ (o.tail e).1 = M.vertexOf d ∧
    (o.head e).1 = M.vertexOf (M.α d)

/-- One dual step crossing an edge outside the forbidden set. The two darts of the edge allow
both directions of travel. -/
def DualStepAvoiding (forbidden : Set M.Edge) (f g : M.Face) : Prop :=
  ∃ d : D, M.edgeOf d ∉ forbidden ∧ M.faceOf d = f ∧ M.faceOf (M.α d) = g

/-- A simple directed cycle with its bounded side on the left. After deleting the duals of its
edges, a left incident face cannot reach the outer face. -/
def HasCounterclockwiseInnerCycle (r : D) (o : (M.innerGraph r).Orientation) : Prop :=
  ∃ (k : ℕ) (c : Fin (k + 3) → D),
    Function.Injective (M.vertexOf ∘ c) ∧
    (∀ i, M.vertexOf (M.α (c i)) = M.vertexOf (c (finRotate (k + 3) i))) ∧
    (∀ i, M.FollowsInnerOrientation r o (c i)) ∧
    ¬ Relation.ReflTransGen (M.DualStepAvoiding (Set.range (M.edgeOf ∘ c)))
        (M.faceOf (c 0)) (M.faceOf r)

/-- A rooted simple planar triangulation has a unique inner-edge 3-orientation without a
counterclockwise cycle, relative to its root face (Felsner, Lemma 10). -/
theorem existsUnique_minimalThreeOrientation (r : D) (h : M.IsSimpleTriangulation r)
    [Fintype (M.innerGraph r).edgeSet] :
    ∃! o : (M.innerGraph r).Orientation,
      M.IsThreeOrientation r o ∧ ¬ M.HasCounterclockwiseInnerCycle r o :=
  sorry

end CombinatorialMap

/-- Letters encountered on the clockwise tour of a blossoming tree. Tree edges and cut
edges each have their own opening and closing letter. In the contour code of GeometricTopology
4.14, `down`, `up`, `openingStem` and `closingStem` are the letters `a`, `A`, `b` and `B`. -/
inductive BlossomLetter
  | down | up | openingStem | closingStem
  deriving DecidableEq

/-- Pair the selected two letters by a stack, returning their zero-based positions in the
original word. An unmatched closing or opening letter makes the result `none`. -/
def blossomPairs (w : List BlossomLetter) (opening closing : BlossomLetter) :
    Option (List (ℕ × ℕ)) := do
  let mut stack : List ℕ := []
  let mut pairs : List (ℕ × ℕ) := []
  for (a, i) in w.zipIdx do
    if a = opening then
      stack := i :: stack
    else if a = closing then
      match stack with
      | [] => return ← none
      | j :: rest =>
        stack := rest
        pairs := (j, i) :: pairs
  if stack.isEmpty then return pairs else none

/-- Intermediate state of the clockwise opening tour. `revWord` stores the visited letters
in reverse order of traversal. -/
structure BlossomTrace (D E : Type*) where
  dart : D
  tree : Finset E
  cut : Finset E
  revWord : List BlossomLetter

namespace CombinatorialMap

variable {D : Type*} [Fintype D] [DecidableEq D] (M : CombinatorialMap D)

/-- Open the 3-oriented triangulation for exactly one full dart tour. On the outer triangle
the dart with outer face on its left is outgoing. -/
noncomputable def triangulationOpening (r : D) (o : (M.innerGraph r).Orientation) :
    BlossomTrace D M.Edge := by
  classical
  let step (s : BlossomTrace D M.Edge) : BlossomTrace D M.Edge :=
    let d := s.dart
    let e := M.edgeOf d
    let outgoing := M.faceOf d = M.faceOf r ∨ M.FollowsInnerOrientation r o d
    if e ∈ s.tree then
      ⟨M.σ (M.α d), s.tree, s.cut, .up :: s.revWord⟩
    else if e ∈ s.cut then
      ⟨M.σ d, s.tree, s.cut, .closingStem :: s.revWord⟩
    else if outgoing then
      ⟨M.σ d, s.tree, insert e s.cut, .openingStem :: s.revWord⟩
    else
      ⟨M.σ (M.α d), insert e s.tree, s.cut, .down :: s.revWord⟩
  exact step^[Fintype.card D] ⟨r, ∅, ∅, []⟩

/-- Close the word in contour numbering: the decoder of the contour code of GeometricTopology
4.14, written on this roadmap's darts. The two letter matchings determine the edge
involution. At a tree letter the tour crosses before rotating, and at a stem it just rotates.
The first position marks the original root. -/
def IsBlossomClosure (r : D) (w : List BlossomLetter) : Prop :=
  ∃ (t s : List (ℕ × ℕ)), blossomPairs w .down .up = some t ∧
    blossomPairs w .openingStem .closingStem = some s ∧
    ∃ (e : Fin w.length ≃ D) (i₀ : Fin w.length), i₀.val = 0 ∧ e i₀ = r ∧
      (∀ i j : Fin w.length, M.α (e i) = e j ↔
        (i.val, j.val) ∈ t ++ s ∨ (j.val, i.val) ∈ t ++ s) ∧
      ∀ i : Fin w.length,
        (match w[i.val] with
          | .down | .up => M.σ (M.α (e i))
          | .openingStem | .closingStem => M.σ (e i)) = e (finRotate w.length i)

/-- The completed tour cuts every non-tree edge into paired stems, and the tree spans the
vertices (Albenque–Poulalhon, Theorem 2.3, Corollary 2.4 and Proposition 2.5). The last clause,
in which the two stack matchings recover the input map and its root, is derived: by the README's
identification of the word with the contour code of GeometricTopology 4.14 for this tree, it is
the decoder of that bijection read on the darts of `M`. -/
theorem triangulationOpening_spec (r : D) (h : M.IsSimpleTriangulation r)
    [Fintype (M.innerGraph r).edgeSet] (o : (M.innerGraph r).Orientation)
    (ho : M.IsThreeOrientation r o) (hmin : ¬ M.HasCounterclockwiseInnerCycle r o) :
    let s := M.triangulationOpening r o
    s.dart = r ∧ Disjoint s.tree s.cut ∧ (∀ e : M.Edge, e ∈ s.tree ∨ e ∈ s.cut) ∧
      s.tree.card + 1 = M.vertexCount ∧ s.cut.card + 1 = M.faceCount ∧
      (∀ x y : M.Vertex, Relation.ReflTransGen
        (fun u v ↦ ∃ e ∈ s.tree, M.multigraph.IsLink e u v) x y) ∧
      M.IsBlossomClosure r s.revWord.reverse :=
  sorry

/-- The canonical opening word determines the rooted simple triangulation up to dart relabelling.
This is derived, not proved independently: the README identifies the opening word with the
contour code of GeometricTopology 4.14 for the tree of `triangulationOpening_spec`, read clockwise
from the root corner, so equal words are equal codes, and the bijection of 4.14 onto shuffles of
two Dyck words gives the root-preserving isomorphism `e`. 4.14 has no Lean carrier at the pin,
so the identification is stated in the README only. -/
theorem triangulationOpening_injective {D' : Type*} [Fintype D'] [DecidableEq D']
    (N : CombinatorialMap D') (r : D) (r' : D') (hM : M.IsSimpleTriangulation r)
    (hN : N.IsSimpleTriangulation r') [Fintype (M.innerGraph r).edgeSet]
    [Fintype (N.innerGraph r').edgeSet] (o : (M.innerGraph r).Orientation)
    (p : (N.innerGraph r').Orientation) (ho : M.IsThreeOrientation r o)
    (hp : N.IsThreeOrientation r' p) (hmin : ¬ M.HasCounterclockwiseInnerCycle r o)
    (hmin' : ¬ N.HasCounterclockwiseInnerCycle r' p)
    (hw : (M.triangulationOpening r o).revWord = (N.triangulationOpening r' p).revWord) :
    ∃ e : D ≃ D', e r = r' ∧ M.transport e = N :=
  sorry

end CombinatorialMap

/-! ## Layer 4: Boltzmann maps -/

/-- 4.1: every set of plane trees is measurable (the type is countable). -/
instance : MeasurableSpace PlaneTree := ⊤

/-- 4.1: the product weight `w(t) = ∏_{v ∈ t} w(k_v(t))` (BienaymeGaltonWatsonTrees 4.1). -/
def PlaneTree.weight (w : ℕ → ℝ≥0∞) (t : PlaneTree) : ℝ≥0∞ := (t.degrees.map w).prod

/-- 4.1: the partition function `Z_n(w) = ∑_{|t| = n} w(t)` (BienaymeGaltonWatsonTrees 4.1). -/
def partitionFunction (w : ℕ → ℝ≥0∞) (n : ℕ) : ℝ≥0∞ :=
  ∑' t : {t : PlaneTree // t.size = n}, t.1.weight w

/-- 4.1: the simply generated law on trees with `n` vertices: mass `w(t) / Z_n(w)` at each `t`, and
the zero measure when `Z_n(w)` is `0` or `∞` (BienaymeGaltonWatsonTrees 4.1). -/
def simplyGeneratedLaw (w : ℕ → ℝ≥0∞) (n : ℕ) : Measure PlaneTree :=
  (partitionFunction w n)⁻¹ •
    Measure.sum fun t : {t : PlaneTree // t.size = n} ↦ t.1.weight w • Measure.dirac t.1

/-- 4.2: the BGW tree with offspring law `ν` conditioned to have `n` vertices, as a law on plane
trees (BienaymeGaltonWatsonTrees 4.2; its tilting and geometric cases are that roadmap's
`sizeConditionedLaw_tiltedLaw` (4.3) and `sizeConditionedLaw_geometric` (4.4)). -/
def sizeConditionedLaw (ν : Measure ℕ) (n : ℕ) : Measure PlaneTree :=
  simplyGeneratedLaw (fun k ↦ ν {k}) n

/-- 4.2: the locally finite tree of a plane tree: its degree function, pruned. -/
def PlaneTree.toLocallyFinite (t : PlaneTree) : LocallyFiniteTree := prune t.degreeAt

/-- 4.2: the BGW law with offspring law `ν`: the image under `prune` of independent offspring
numbers of law `ν` at all addresses (Neveu's construction; BienaymeGaltonWatsonTrees 3.1). For a
probability measure `ν` the tree is finite with probability the extinction probability of `ν`
(`bgwLaw_isFinite`, 3.3 there), and a finite tree `t` has probability `∏_{v ∈ t} ν{k_v(t)}`
(`bgwLaw_singleton`, 3.4). -/
def bgwLaw (ν : Measure ℕ) : Measure LocallyFiniteTree :=
  (Measure.infinitePi fun _ : List ℕ ↦ ν).map prune

open Classical in
/-- 4.1: the Boltzmann weight `∏_f q_{deg f / 2}` of a map, `0` if a face has odd degree. -/
def boltzmannWeight {D : Type*} [Fintype D] [DecidableEq D] (q : ℕ → ℝ≥0∞)
    (M : CombinatorialMap D) : ℝ≥0∞ :=
  ∏ f : M.Face, if Even (M.faceDegree f.out) then q (M.faceDegree f.out / 2) else 0

/-- 4.1: the Janson–Stefánsson weights `w_0 = 1`, `w_k = C(2k - 1, k - 1) q_k`. -/
def jsWeight (q : ℕ → ℝ≥0∞) (k : ℕ) : ℝ≥0∞ :=
  if k = 0 then 1 else (Nat.choose (2 * k - 1) (k - 1) : ℝ≥0∞) * q k

/-- 4.1: **the partition function of pointed rooted maps with `n` edges**: summing the weight of
every labelled planar map on `2 n` darts once per vertex gives `(2n - 1)! · 2 · Zₙ₊₁(w)`. An
identity in `ℝ≥0∞` for every `q`, with no law involved; both sides vanish exactly for the sizes of
zero weight (odd `n` for quadrangulations). -/
theorem sum_boltzmannWeight {n : ℕ} (hn : 1 ≤ n) (q : ℕ → ℝ≥0∞) :
    ∑' M : {M : CombinatorialMap (Fin (2 * n)) // M.IsPlanar},
        (M.1.vertexCount : ℝ≥0∞) * boltzmannWeight q M.1 =
      (2 * n - 1).factorial * 2 * partitionFunction (jsWeight q) (n + 1) :=
  sorry

/-- 4.1: admissible weights: the total JS weight of all plane trees is finite. -/
def IsAdmissible (q : ℕ → ℝ≥0∞) : Prop :=
  ∑' t : PlaneTree, t.weight (jsWeight q) ≠ ⊤

/-- 4.1: the total JS weight `Z_q` of all plane trees, the one-vertex tree included. -/
def jsPartition (q : ℕ → ℝ≥0∞) : ℝ≥0∞ := ∑' t : PlaneTree, t.weight (jsWeight q)

/-- 4.1: **`Z > 1` under the positivity clause of (W)**. The one-vertex
tree has weight `w₀ = 1`, and the tree whose root has `k` leaf children has weight
`w_k = C(2k - 1, k - 1) q_k > 0`. The hypothesis `hq2` is the positivity half of (W).
In the statements below, `IsAdmissible` gives the finiteness half, `q k < ∞` for `k ≥ 1`.
For `q = 0`, `Z = 1`. -/
theorem one_lt_jsPartition (q : ℕ → ℝ≥0∞) (hq2 : ∃ k : ℕ, 2 ≤ k ∧ q k ≠ 0) :
    1 < jsPartition q :=
  sorry

/-- 4.1: every set of rooted pointed classes is measurable. -/
instance {D : Type*} [Fintype D] [DecidableEq D] (P : CombinatorialMap D → Prop) (r : D) :
    MeasurableSpace (PointedRootedClass P r) := ⊤

/-- 4.1: the Boltzmann weight of a rooted pointed class: the weight of its representatives, which
relabelling does not change (it preserves the face degrees, 1.3), written as a supremum over the
class so that no representative is chosen. -/
def classWeight {D : Type*} [Fintype D] [DecidableEq D] (q : ℕ → ℝ≥0∞)
    {P : CombinatorialMap D → Prop} {r : D} (c : PointedRootedClass P r) : ℝ≥0∞ :=
  ⨆ (x : {M : CombinatorialMap D // P M} × D) (_ : Quot.mk _ x = c), boltzmannWeight q x.1.1

/-- 4.1: the Boltzmann law on rooted pointed planar bipartite maps with `n` edges: each class has
mass proportional to its weight (the zero measure when the total weight is `0` or `∞`). -/
def boltzmannLawOfEdges (q : ℕ → ℝ≥0∞) {n : ℕ} (hn : 1 ≤ n) :
    Measure (PointedBipartiteClass hn) :=
  (∑' c : PointedBipartiteClass hn, classWeight q c)⁻¹ •
    Measure.sum fun c : PointedBipartiteClass hn ↦ classWeight q c • Measure.dirac c

/-- 4.1: the total weight of the rooted pointed bipartite classes with `n` edges is
`2 Zₙ₊₁(w)`, for every `q`, by `sum_boltzmannWeight` and the pointed count of 1.3. -/
theorem tsum_classWeightOfEdges {n : ℕ} (hn : 1 ≤ n) (q : ℕ → ℝ≥0∞) :
    ∑' c : PointedBipartiteClass hn, classWeight q c = 2 * partitionFunction (jsWeight q) (n + 1) :=
  sorry

/-- 4.1: the set `𝓜` of rooted pointed planar bipartite maps with at least one edge: the classes
with `n + 1` edges, over `n : ℕ`. -/
def PointedBipartiteMap : Type := Σ n : ℕ, PointedBipartiteClass (Nat.le_add_left 1 n)

/-- 4.1: every set of maps in `𝓜` is measurable. -/
instance : MeasurableSpace PointedBipartiteMap := ⊤

/-- 4.1: **the Boltzmann law** `P(q)` on `𝓜`: each map has mass proportional to its weight.
The definition gives the zero measure when the total weight is `0` or `∞`. -/
def boltzmannLaw (q : ℕ → ℝ≥0∞) : Measure PointedBipartiteMap :=
  (∑' c : PointedBipartiteMap, classWeight q c.2)⁻¹ •
    Measure.sum fun c : PointedBipartiteMap ↦ classWeight q c.2 • Measure.dirac c

/-- 4.1: **the total weight of `𝓜`** is `2 (Z - 1)`, for every `q`, by
`tsum_classWeightOfEdges` and `Z₁(w) = w₀ = 1`. Under
admissibility and (W) it lies in `(0, ∞)` (`one_lt_jsPartition`), so `P(q)` is a probability
law. -/
theorem tsum_classWeight (q : ℕ → ℝ≥0∞) :
    ∑' c : PointedBipartiteMap, classWeight q c.2 = 2 * (jsPartition q - 1) :=
  sorry

/-- 4.1: when the global normalizer is positive and finite and the size has positive weight,
the fixed-size Boltzmann law embeds into `𝓜` as the global law conditioned on `n + 1` edges. -/
theorem map_boltzmannLawOfEdges_eq_cond (q : ℕ → ℝ≥0∞) (n : ℕ)
    (hZ₁ : 1 < jsPartition q) (hZ₂ : jsPartition q < ∞)
    (hn : 0 < partitionFunction (jsWeight q) (n + 2)) :
    (boltzmannLawOfEdges q (Nat.le_add_left 1 n)).map (β := PointedBipartiteMap)
        (fun c : PointedBipartiteClass (Nat.le_add_left 1 n) ↦
          (⟨n, c⟩ : PointedBipartiteMap)) =
      (boltzmannLaw q)[|{c : PointedBipartiteMap | c.1 = n}] :=
  sorry

/-- 4.2: **the tree of a Boltzmann map with `n` edges is simply generated** (Janson–Stefánsson,
(2.7)–(2.9) and (3.1); Marzouk 2018, §2.4): the BDG bijection `f` followed by `jsWhite` carries
the Boltzmann law on maps with `n` edges to the simply generated law with weights `jsWeight q` and
`n + 1` vertices. An identity for every `q`: both sides are probability laws when
`0 < Zₙ₊₁(w) < ∞` (for instance under (W) when `Zₙ₊₁(w) > 0`), and both are the zero measure
otherwise by the Lean definitions. -/
theorem map_boltzmannLawOfEdges {n : ℕ} (hn : 1 ≤ n) (q : ℕ → ℝ≥0∞)
    (f : LabelledMobile n × Bool ≃ PointedBipartiteClass hn) (hf : IsBDGEquiv hn f) :
    (boltzmannLawOfEdges q hn).map (fun c : PointedBipartiteClass hn ↦ jsWhite (f.symm c).1.1.1) =
      simplyGeneratedLaw (jsWeight q) (n + 1) :=
  sorry

/-- 4.2: conditional on a positive-mass JS tree `jsWhite t`, the bridge labelling and sign are
uniform on their product. Here `g` is the correspondence of labellings of 2.6
(`IsJSLabellingEquiv t g`), between the labels of the white contour sequence of the mobile and
those of the Janson–Stefánsson tree, and the uniform law is carried back to the map classes by
`g.symm` and BDG
(Janson–Stefánsson, (2.8); Marzouk 2018, §2.4). The product of labellings and signs has its
inherited measurable structure, whose singletons are measurable; the product is finite
(`natCard_bridgeLabelling`), so `uniformOn` is the uniform law on it and every map from it is
measurable. -/
theorem cond_boltzmannLawOfEdges_eq_map_uniformOn_bridgeLabelling {n : ℕ} (hn : 1 ≤ n)
    (q : ℕ → ℝ≥0∞) (f : LabelledMobile n × Bool ≃ PointedBipartiteClass hn) (hf : IsBDGEquiv hn f)
    (t : PlaneTree) (ht : t.size = n + 1)
    (g : {ℓ : List ℕ → ℤ // IsMobileLabelling t ℓ} ≃
      {ℓ : List ℕ → ℤ // IsBridgeLabelling (jsWhite t) ℓ}) (hg : IsJSLabellingEquiv t g)
    (hpos : 0 < boltzmannLawOfEdges q hn
      {c : PointedBipartiteClass hn | jsWhite (f.symm c).1.1.1 = jsWhite t}) :
    (boltzmannLawOfEdges q hn)[|{c : PointedBipartiteClass hn |
        jsWhite (f.symm c).1.1.1 = jsWhite t}] =
      (uniformOn (Set.univ : Set ({ℓ : List ℕ → ℤ // IsBridgeLabelling (jsWhite t) ℓ} × Bool))).map
        (fun p : {ℓ : List ℕ → ℤ // IsBridgeLabelling (jsWhite t) ℓ} × Bool ↦
          f (⟨(t, (g.symm p.1).1), ht, (g.symm p.1).2⟩, p.2)) :=
  sorry

/-- 4.2: the offspring law `p₀ = 1/Z` and `p_k = w_k Z^(k-1)` for `k ≥ 1`
(Janson–Stefánsson, (A.8)). -/
def jsOffspringLaw (q : ℕ → ℝ≥0∞) : Measure ℕ :=
  Measure.sum fun k : ℕ ↦ (jsWeight q k * jsPartition q ^ k / jsPartition q) • Measure.dirac k

/-- 4.2: **the JS tree of a Boltzmann map is a BGW tree** (Janson–Stefánsson, (A.9)–(A.10);
Marzouk 2018, (2)): for admissible weights satisfying (W) (`hq`, `hq2`), `p` is a probability
measure with `p₀ = 1 / Z < 1` (so the event `T ≠ leaf`, on which the README conditions the
unconditioned map, has positive probability), and the BGW tree is the tree `t` with probability
`w(t) / Z`. Its size-conditioned law with `n + 1` vertices is `simplyGeneratedLaw (jsWeight q)
(n + 1)` for every `n`: both sides are probability measures iff `Z_{n+1}(w) > 0`, and the zero
measure otherwise. It is critical iff `Z² f'(Z) = 1`, where `f(x) = ∑ w_(k+1) x^k`
(Marckert–Miermont, Definition 1). -/
theorem jsOffspringLaw_spec (q : ℕ → ℝ≥0∞) (hq : IsAdmissible q) (hq2 : ∃ k, 2 ≤ k ∧ q k ≠ 0) :
    IsProbabilityMeasure (jsOffspringLaw q) ∧
      jsOffspringLaw q {0} < 1 ∧
      (∀ n : ℕ, sizeConditionedLaw (jsOffspringLaw q) (n + 1) =
        simplyGeneratedLaw (jsWeight q) (n + 1)) ∧
      (∀ n : ℕ, IsProbabilityMeasure (simplyGeneratedLaw (jsWeight q) (n + 1)) ↔
        partitionFunction (jsWeight q) (n + 1) ≠ 0) ∧
      (∀ t : PlaneTree, bgwLaw (jsOffspringLaw q) {t.toLocallyFinite} =
        t.weight (jsWeight q) / jsPartition q) ∧
      ((jsOffspringLaw q).offspringMean = 1 ↔
        jsPartition q ^ 2 * ∑' k : ℕ, ((k : ℝ≥0∞) + 1) * jsWeight q (k + 2) * jsPartition q ^ k = 1) :=
  sorry

/-- 4.2: **the tree of a Boltzmann map is a conditioned BGW tree** (Janson–Stefánsson, (A.9)–(A.10)
and (3.1)): for admissible weights satisfying (W), under `P(q)` the tree `jsWhite` of the mobile of
the map, given by the BDG bijections `f n` for every number `n + 1` of edges, is the BGW tree with
offspring law `jsOffspringLaw q` conditioned to have at least one edge, an event of probability
`1 - 1/Z > 0`. -/
theorem map_boltzmannLaw (q : ℕ → ℝ≥0∞) (hq : IsAdmissible q) (hq2 : ∃ k : ℕ, 2 ≤ k ∧ q k ≠ 0)
    (f : ∀ n : ℕ, LabelledMobile (n + 1) × Bool ≃ PointedBipartiteClass (Nat.le_add_left 1 n))
    (hf : ∀ n : ℕ, IsBDGEquiv (Nat.le_add_left 1 n) (f n)) :
    (boltzmannLaw q).map
        (fun c : PointedBipartiteMap ↦ (jsWhite ((f c.1).symm c.2).1.1.1).toLocallyFinite) =
      (bgwLaw (jsOffspringLaw q))[|{T : LocallyFiniteTree |
        T ≠ PlaneTree.toLocallyFinite (.leaf ())}] :=
  sorry

/-- 4.3: the alternating two-type weight of a plane tree: `μ₀` at even depth, `μ₁` at odd depth
(Marckert–Miermont, (6) and Proposition 5). -/
def twoTypeWeight (μ₀ μ₁ : Measure ℕ) (t : PlaneTree) : ℝ≥0∞ :=
  (t.vertices.map fun u ↦ if u.length % 2 = 0 then μ₀ {t.degreeAt u} else μ₁ {t.degreeAt u}).prod

/-- 4.3: the offspring law of the white vertices of the mobile of a Boltzmann map:
`μ₀(k) = Z⁻¹ (1 - Z⁻¹)^k`, Mathlib's geometric law of parameter `1 / Z`. -/
def whiteOffspringLaw (q : ℕ → ℝ≥0∞) : Measure ℕ :=
  Measure.sum fun k ↦ ((jsPartition q)⁻¹ * (1 - (jsPartition q)⁻¹) ^ k) • Measure.dirac k

/-- 4.3: the offspring law of the black vertices: `μ₁(k) = p_(k+1) / (1 - p_0)`. The normalizer
`1 - p_0 = 1 - 1 / Z` is positive under (W) (`one_lt_jsPartition`), which the statements using
this law assume. -/
def blackOffspringLaw (q : ℕ → ℝ≥0∞) : Measure ℕ :=
  Measure.sum fun k ↦ (jsOffspringLaw q {k + 1} / (1 - jsOffspringLaw q {0})) • Measure.dirac k

/-- 4.3: **the two-type law of the mobile is carried to the one-type BGW law by the JS bijection**
(Marckert–Miermont, Proposition 7; Janson–Stefánsson, Appendix), for admissible weights
satisfying (W). -/
theorem twoTypeWeight_eq_bgwLaw_jsWhite (q : ℕ → ℝ≥0∞) (hq : IsAdmissible q)
    (hq2 : ∃ k, 2 ≤ k ∧ q k ≠ 0) (t : PlaneTree) :
    twoTypeWeight (whiteOffspringLaw q) (blackOffspringLaw q) t =
      bgwLaw (jsOffspringLaw q) {(jsWhite t).toLocallyFinite} :=
  sorry

/-- 4.3: **the Boltzmann two-type weights sum to `1`** over finite trees: the alternating
two-type BGW tree with these laws is almost surely finite (admissible weights satisfying (W)). -/
theorem tsum_twoTypeWeight (q : ℕ → ℝ≥0∞) (hq : IsAdmissible q) (hq2 : ∃ k, 2 ≤ k ∧ q k ≠ 0) :
    ∑' t : PlaneTree, twoTypeWeight (whiteOffspringLaw q) (blackOffspringLaw q) t = 1 :=
  sorry

namespace CombinatorialMap

variable {D : Type*} [Fintype D] [DecidableEq D] (M : CombinatorialMap D)

/-- 4.4: the mirror image (1.4) has the Boltzmann weight of `M`, for every `q`: `α` carries its
faces onto those of `M` with their degrees (`mirror_spec`). -/
theorem boltzmannWeight_mirror (q : ℕ → ℝ≥0∞) : boltzmannWeight q M.mirror = boltzmannWeight q M :=
  sorry

/-- 4.4: the **mirror image followed by root reversal**, on a representative rooted at `r`: mirror
the rotations (1.4), then relabel by the transposition `swap r (α r)`, which carries the
reversed root `α r` back to `r`. A marked dart `p` goes to `swap r (α r) p`. -/
def mirrorReverse (r : D) : CombinatorialMap D :=
  M.mirror.relabel (Equiv.swap r (M.α r))

end CombinatorialMap

/-- 4.4: the **root sign** of a rooted pointed bipartite class (2.5): `true` iff the root dart
ends farther from the marked vertex than it starts. In a planar bipartite map the two ends of
the root edge are at distances differing by exactly `1` (1.6), so `false` means that the root
dart descends towards the marked vertex. For the BDG image of `(x, ε)` the sign is `ε`. Read on
the representative `Quot.out c`, as `IsDescendingRootAt` does. -/
def rootSign {n : ℕ} (hn : 1 ≤ n) (c : PointedBipartiteClass hn) : Bool :=
  let x := Quot.out c
  let M := x.1.1
  let r : Fin (2 * n) := ⟨0, by omega⟩
  let point := M.vertexOf x.2
  decide (M.dist (M.vertexOf (M.α r)) point = M.dist (M.vertexOf r) point + 1)

/-- 4.4: **the mirror followed by root reversal is an involution of the rooted pointed bipartite
classes** with `n` edges. On a representative it is `mirrorReverse` with the marked dart moved
by `swap 0 (α 0)`, and it keeps the root-face degree, since the mirror face of `α 0` has the
degree of the face of `0` (`mirror_spec`). It exchanges the two root signs and preserves the
class weight for every `q`. -/
theorem exists_mirrorReverse_involution {n : ℕ} (hn : 1 ≤ n) :
    let r : Fin (2 * n) := ⟨0, by omega⟩
    ∃ ι : PointedBipartiteClass hn → PointedBipartiteClass hn, Function.Involutive ι ∧
      (∀ (M : {M : CombinatorialMap (Fin (2 * n)) // M.IsPlanar ∧ M.IsBipartite})
          (p : Fin (2 * n)),
        (M.1.mirrorReverse r).faceDegree r = M.1.faceDegree r ∧
          ∃ h : (M.1.mirrorReverse r).IsPlanar ∧ (M.1.mirrorReverse r).IsBipartite,
            ι (Quot.mk _ (M, p)) =
              Quot.mk _ (⟨M.1.mirrorReverse r, h⟩, Equiv.swap r (M.1.α r) p)) ∧
      (∀ c : PointedBipartiteClass hn, rootSign hn (ι c) = !rootSign hn c) ∧
      ∀ (q : ℕ → ℝ≥0∞) (c : PointedBipartiteClass hn), classWeight q (ι c) = classWeight q c :=
  sorry

/-- 4.5: **uniform quadrangulations**: the tree of a uniform labelled tree with `n` edges, the
CVS code of a uniform pointed quadrangulation, is the BGW tree with geometric offspring of
parameter `1/2` conditioned to have `n + 1` vertices. No hypothesis on `n` is needed: under the
geometric law every size has positive probability, and `LabelledTree n` is nonempty. -/
theorem map_uniformOn_labelledTree (n : ℕ) :
    (uniformOn (Set.univ : Set (LabelledTree n))).map (fun x ↦ x.1.1) =
      sizeConditionedLaw (geometricMeasure ⟨2⁻¹, by norm_num, by norm_num⟩) (n + 1) :=
  sorry

/-- 4.5: given its CVS tree, a uniform rooted pointed quadrangulation has independent uniform
label increments on the edges. Here `f` is the CVS bijection (`IsCVSEquiv hn f`, 2.3), so the
tree and labels are those of the quadrangulation. The vector determines the labels by
`exists_labelling_equiv_increments` (Le Gall–Miermont, p. 24 and Theorem 5.5). -/
theorem map_cond_uniformOn_quadrangulation_increments {n : ℕ} (hn : 1 ≤ n)
    (f : LabelledTree n × Bool ≃ PointedRootedClass (D := Fin (4 * n))
      (fun M : CombinatorialMap (Fin (4 * n)) ↦ M.IsPlanar ∧ M.IsQuadrangulation)
      ⟨0, by omega⟩) (hf : IsCVSEquiv hn f)
    (t : PlaneTree) (ht : t.size = n + 1) :
    let Q : Type := PointedRootedClass
      (fun M : CombinatorialMap (Fin (4 * n)) ↦ M.IsPlanar ∧ M.IsQuadrangulation)
      ⟨0, by omega⟩
    let μ : Measure Q := uniformOn Set.univ
    (μ[|{c : Q | (f.symm c).1.1.1 = t}]).map
        (fun (c : Q) (u : ↥(t.vertices.toFinset.erase [])) ↦
          (f.symm c).1.1.2 u.1 - (f.symm c).1.1.2 u.1.dropLast) =
      Measure.pi (fun _ : ↥(t.vertices.toFinset.erase []) ↦ uniformOn ({-1, 0, 1} : Set ℤ)) :=
  sorry

/-! ### 4.6 Tutte’s equation for bipartite disks -/

open Classical in
/-- Product of weights over the inner faces, each counted once, even when two faces have the
same degree. The vertex disk has weight one. -/
def diskInnerWeight (q : ℕ → ℝ≥0∞) {n p : ℕ} : DiskClass n p → ℝ≥0∞ :=
  match n with
  | 0 => fun _ ↦ 1
  | n + 1 => fun c ↦
      let M := c.dartMap
      let r : Fin (2 * (n + 1)) := ⟨0, by omega⟩
      ∏ f : {f : M.Face // f ≠ M.faceOf r},
        if Even (M.faceDegree f.1.out) then q (M.faceDegree f.1.out / 2) else 0

/-- Under root deletion the inner-face weight factors over the two bridge components. Merging
two faces removes just the face opposite the root, whose degree is `k+1`. -/
theorem diskInnerWeight_rootEdgeDeletion (q : ℕ → ℝ≥0∞) {n p : ℕ}
    {c : DiskClass (n + 1) (p + 1)} {result : DiskDeletion n p}
    (h : IsRootEdgeDeletion c result) :
    diskInnerWeight q c = match result with
      | .split _ _ tail head => diskInnerWeight q tail * diskInnerWeight q head
      | .merge k disk =>
          (if Even (k + 1) then q ((k + 1) / 2) else 0) * diskInnerWeight q disk :=
  sorry

/-- Total inner-face weight of unpointed rooted bipartite disks of half-perimeter `ℓ`,
summed over every edge count. -/
def diskPartition (q : ℕ → ℝ≥0∞) (ℓ : ℕ) : ℝ≥0∞ :=
  ∑' n : ℕ, ∑' c : {c : DiskClass n (2 * ℓ) // c.dartMap.IsBipartite}, diskInnerWeight q c.1

/-- Tutte's disk equation (Curien, (2.9)). In the first sum the exposed inner face has degree
`2(k+1)`. The finite convolution lists all ordered bridge splits. The identity of nonnegative
sums also applies to non-admissible weights. -/
theorem diskPartition_tutte (q : ℕ → ℝ≥0∞) :
    diskPartition q 0 = 1 ∧ ∀ ℓ : ℕ,
      diskPartition q (ℓ + 1) =
        (∑' k : ℕ, q (k + 1) * diskPartition q (ℓ + k + 1)) +
          ∑ i ∈ Finset.range (ℓ + 1), diskPartition q i * diskPartition q (ℓ - i) :=
  sorry

/-! ### 4.7 Geodesic slices of bipartite disks -/

/-- The distance from the root vertex to the vertex at boundary time `j`, read around
the complete root-face walk. The vertex disk has constant height zero. -/
def DiskClass.boundaryHeight {n p : ℕ} : DiskClass n p → ℕ → ℕ :=
  match n with
  | 0 => fun _ _ ↦ 0
  | n + 1 => fun c j ↦
      let M := c.dartMap
      let r : Fin (2 * (n + 1)) := ⟨0, by omega⟩
      M.dist (M.vertexOf r) (M.vertexOf ((M.facePerm ^ j) r))

/-- The nonnegative height just before step `j` of a Dyck word (at the length, height zero). -/
def dyckPrefixHeight (w : DyckWord) (j : ℕ) : ℕ :=
  let prefixSteps := w.toList.take j
  prefixSteps.count DyckStep.U - prefixSteps.count DyckStep.D

/-- Occurrences of down-steps, distinguished by their position even at equal heights. -/
abbrev DyckDownStep (w : DyckWord) :=
  {j : Fin w.toList.length // w.toList.get j = DyckStep.D}

/-- The boundary conditions of a bipartite elementary slice on a disk, rooted at its base
`B → C`. The outer face walk reads `B,C,…,A,…,B`, with apex at time `i`. The side from `B` to
`A` is geodesic; the side from `C` to `A` is the unique geodesic, with uniqueness on darts
(including parallel edges). The two sides meet only at `A`. The predicate does not ask for a
disk: on an arbitrary map it also admits two disjoint single edges, rooted on one of them, at
depth one. `GeodesicSlice` supplies the disk through `DiskClass`. -/
def IsGeodesicSlice {D : Type*} [Fintype D] [DecidableEq D] (M : CombinatorialMap D)
    (r : D) (i : ℕ) : Prop :=
  let dart (j : ℕ) := (M.facePerm ^ j) r
  let v (j : ℕ) := M.vertexOf (dart j)
  0 < i ∧ M.IsBipartite ∧ M.faceDegree r = 2 * i ∧
  M.dist (v 0) (v i) = i ∧ M.dist (v 1) (v i) = i - 1 ∧
  (∀ j, 1 ≤ j → j < i → ∀ e : D, M.vertexOf e = v j →
    M.dist (M.vertexOf (M.α e)) (v i) + 1 = M.dist (v j) (v i) → e = dart j) ∧
  ∀ a b, 1 ≤ a → a < i → i < b → b ≤ 2 * i → v a ≠ v b

/-- A rooted slice of exact depth `i` on its rooted disk class. The one-edge slice of
depth one has no inner faces and supplies the empty filling. -/
structure GeodesicSlice (i : ℕ) where
  /-- The number of edges in addition to the base edge. -/
  extraEdges : ℕ
  /-- The slice with its base as root. -/
  disk : DiskClass (extraEdges + 1) (2 * i)
  /-- Both boundary sides satisfy the geodesic conditions. -/
  isSlice : IsGeodesicSlice disk.dartMap ⟨0, by omega⟩ i

/-- A slice whose actual depth lies in `1,…,m`. -/
abbrev BoundedSlice (m : ℕ) := (i : Fin m) × GeodesicSlice (i.val + 1)

/-- The weight of all slices of depth at most `m`; only inner faces are weighted. -/
def boundedSlicePartition (q : ℕ → ℝ≥0∞) (m : ℕ) : ℝ≥0∞ :=
  ∑' s : BoundedSlice m, diskInnerWeight q s.2.disk

/-- Scan darts counterclockwise from the corner immediately before `c` in the clockwise
rotation: `σ⁻¹ c, σ⁻² c, …, c`. Take the first dart decreasing the distance to the target.
After crossing it use its reverse as reference. Starting with fuel equal to the distance
gives the canonical geodesic in the face-on-the-left convention. -/
def CombinatorialMap.sliceGeodesic {D : Type*} [Fintype D] [DecidableEq D]
    (M : CombinatorialMap D) (target : M.Vertex) (corner : D) : ℕ → List D
  | 0 => []
  | k + 1 =>
      let darts := (List.range (M.vertexDegree corner)).map fun j ↦ (M.σ⁻¹ ^ (j + 1)) corner
      match darts.find? (fun d ↦ decide
        (M.dist (M.vertexOf (M.α d)) target + 1 = M.dist (M.vertexOf corner) target)) with
      | none => []
      | some d => d :: M.sliceGeodesic target (M.α d) k

/-- The code of a disk of half-perimeter `ℓ`: a Dyck word and a bounded slice at each
down-step, its bound being the height just before the step. -/
abbrev DiskSliceCode (ℓ : ℕ) :=
  (w : {w : DyckWord // w.semilength = ℓ}) ×
    ((j : DyckDownStep w.1) → BoundedSlice (dyckPrefixHeight w.1 j.1.val))

/-- Darts of a slice which have an inner face on their left. -/
abbrev GeodesicSlice.InnerDart {i : ℕ} (s : GeodesicSlice i) :=
  {d : Fin (2 * (s.extraEdges + 1)) //
    s.disk.dartMap.faceOf d ≠ s.disk.dartMap.faceOf ⟨0, by omega⟩}

/-- The projection of a cut slice to the original disk takes its base to the chosen
boundary dart, preserves incidences, and leaves each inner face intact. Its right and
left sides, both read towards the apex, project to the initial portions of the
canonical geodesics from the head and tail boundary corners respectively. -/
def IsSliceProjection {D : Type*} [Fintype D] [DecidableEq D] (M : CombinatorialMap D)
    (r e : D) {i : ℕ} (s : GeodesicSlice i) (π : Fin (2 * (s.extraEdges + 1)) → D) : Prop :=
  let S := s.disk.dartMap
  let base : Fin (2 * (s.extraEdges + 1)) := ⟨0, by omega⟩
  let origin := M.vertexOf r
  let geo (c : D) := M.sliceGeodesic origin c (M.dist (M.vertexOf c) origin)
  let side (j : ℕ) := (S.facePerm ^ j) base
  π base = e ∧ (∀ d, π (S.α d) = M.α (π d)) ∧
  (∃ v : S.Vertex → M.Vertex, ∀ d, v (S.vertexOf d) = M.vertexOf (π d)) ∧
  (∀ d : s.InnerDart, M.faceOf (π d.1) ≠ M.faceOf r ∧
    π (S.facePerm d.1) = M.facePerm (π d.1)) ∧
  (∀ j < i - 1, (geo (M.facePerm e))[j]? = some (π (side (1 + j)))) ∧
  (∀ j < i, (geo e)[j]? = some (π (S.α (side (2 * i - 1 - j))))) ∧
  ∀ a b, 1 ≤ a → a < i → i < b → b ≤ 2 * i →
    M.vertexOf (π (side a)) ≠ M.vertexOf (π (side b))

/-- Cutting a positive-size disk along canonical geodesics partitions the darts with an
inner face on their left among the slices. All boundary occurrences retain their positions. -/
def IsDiskSliceCut {n ℓ : ℕ} (c : DiskClass (n + 1) (2 * ℓ)) (code : DiskSliceCode ℓ) : Prop :=
  let M := c.dartMap
  let r : Fin (2 * (n + 1)) := ⟨0, by omega⟩
  let piece (j : DyckDownStep code.1.1) := (code.2 j).2
  ∃ π : (j : DyckDownStep code.1.1) → Fin (2 * ((piece j).extraEdges + 1)) → Fin (2 * (n + 1)),
    (∀ j, IsSliceProjection M r ((M.facePerm ^ j.1.val) r) (piece j) (π j)) ∧
    ∀ d, M.faceOf d ≠ M.faceOf r →
      ∃! a : (j : DyckDownStep code.1.1) × (piece j).InnerDart, π a.1 a.2.1 = d

/-- The general-boundary disk/slice bijection, including the vertex disk and empty word.
It reads the true boundary heights, cuts along canonical geodesics, and distributes
the inner-face weight multiplicatively for every face-weight sequence. -/
theorem exists_diskSlice_equiv (ℓ : ℕ) :
    ∃ f : ((n : ℕ) × {c : DiskClass n (2 * ℓ) // c.dartMap.IsBipartite}) ≃ DiskSliceCode ℓ,
      (∀ x j, j ≤ 2 * ℓ → dyckPrefixHeight (f x).1.1 j = x.2.1.boundaryHeight j) ∧
      (∀ (n : ℕ) (c : {c : DiskClass (n + 1) (2 * ℓ) // c.dartMap.IsBipartite}),
        IsDiskSliceCut c.1 (f ⟨n + 1, c⟩)) ∧
      ∀ x (q : ℕ → ℝ≥0∞), diskInnerWeight q x.2.1 =
        ∏ j : DyckDownStep (f x).1.1, diskInnerWeight q ((f x).2 j).2.disk :=
  sorry

/-- Bouttier–Guitter’s bipartite disk formula (§2.3, Fig. 3, and Appendix A): sum over Dyck
words and multiply one bounded-slice partition at the starting height of each down-step. -/
theorem diskPartition_dyck (q : ℕ → ℝ≥0∞) (ℓ : ℕ) :
    diskPartition q ℓ = ∑ w : {w : DyckWord // w.semilength = ℓ},
      ∏ j : DyckDownStep w.1, boundedSlicePartition q (dyckPrefixHeight w.1 j.1.val) :=
  sorry

/-- The descending sign and the exact distance of the root tail to the point: the root sign of
4.4 is `false` and the root tail is at distance `i`. In a planar bipartite map the root head is
then at distance `i - 1` (1.6), and `i ≥ 1`. -/
def IsDescendingRootAt {n : ℕ} (hn : 1 ≤ n) (i : ℕ) (c : PointedBipartiteClass hn) : Prop :=
  let x := Quot.out c
  let M := x.1.1
  let r : Fin (2 * n) := ⟨0, by omega⟩
  let point := M.vertexOf x.2
  rootSign hn c = false ∧ M.dist (M.vertexOf r) point = i

/-- Gluing identifies the `i` steps from the base tail to the apex on the long boundary
with the base followed by the short boundary. The inner face darts of the slice then
correspond bijectively to all darts of the closed map, retaining their face successors. -/
def IsPointedSliceGluing {n i : ℕ} (hn : 1 ≤ n) (s : GeodesicSlice i)
    (c : PointedBipartiteClass hn) : Prop :=
  let x := Quot.out c
  let M := x.1.1
  let r : Fin (2 * n) := ⟨0, by omega⟩
  let S := s.disk.dartMap
  let base : Fin (2 * (s.extraEdges + 1)) := ⟨0, by omega⟩
  let side (j : ℕ) := (S.facePerm ^ j) base
  ∃ π : Fin (2 * (s.extraEdges + 1)) → Fin (2 * n),
    π base = r ∧ M.vertexOf (π (side i)) = M.vertexOf x.2 ∧
    (∀ d, π (S.α d) = M.α (π d)) ∧
    (∃ v : S.Vertex → M.Vertex, ∀ d, v (S.vertexOf d) = M.vertexOf (π d)) ∧
    (∀ j < i, π (S.α (side (2 * i - 1 - j))) = π (side j)) ∧
    (∀ d : s.InnerDart, π (S.facePerm d.1) = M.facePerm (π d.1)) ∧
    Function.Bijective (fun d : s.InnerDart ↦ π d.1)

/-- The only slice with as many edges as its depth is the weight-one, single-edge slice
of depth one. It is excluded from the gluing of `exists_geodesicSlice_pointed_equiv`, which
needs `1 ≤ n` closed edges, and supplies the constant term `1` of `boundedSlicePartition q m`
for every `m ≥ 1` separately (Bouttier–Guitter, Appendix A, p. 41); `BoundedSlice 0` is empty.
Every other slice of depth `i` has `n + i`
edges with `1 ≤ n`. -/
theorem geodesicSlice_empty_spec :
    (∃! s : GeodesicSlice 1, s.extraEdges = 0) ∧
    ∀ (i : ℕ) (s : GeodesicSlice i), i ≤ s.extraEdges + 1 ∧
      (s.extraEdges + 1 = i ↔ i = 1 ∧ s.extraEdges = 0) :=
  sorry

/-- For every positive distance `i` and positive number `n` of closed edges, cutting the
canonical geodesic starting with a descending root and gluing the two sides are inverse.
All closed faces become inner faces of the slice and have the same weight. -/
theorem exists_geodesicSlice_pointed_equiv (i n : ℕ) (hi : 1 ≤ i) (hn : 1 ≤ n) :
    ∃ f : {s : GeodesicSlice i // s.extraEdges + 1 = n + i} ≃
        {c : PointedBipartiteClass hn // IsDescendingRootAt hn i c},
      (∀ s c, f s = c ↔ IsPointedSliceGluing hn s.1 c.1) ∧
      ∀ s (q : ℕ → ℝ≥0∞), diskInnerWeight q s.1.disk = classWeight q (f s).1 :=
  sorry

/-- 3.2 and 4.7: **the fixed-size count of positive label shifts**. For `n ≥ 1`, the labelled
trees with `n` edges whose labels become positive after adding `i` are as many as the rooted
pointed planar quadrangulations with `n` faces, read among the bipartite classes with `2 n`
edges, whose root descends towards the marked vertex from a tail at distance at most `i`.
Route: CVS with the sign `false` roots the map at the arc of the root corner, from the tree root
towards its successor, and the tree root is at distance `1 - min ℓ` (`closureMap_tree_dist`);
then `1 - min ℓ ≤ i` iff `0 < i + ℓ u` at every vertex `u`. -/
theorem positiveLabelCount_eq_natCard_descendingRoot {n : ℕ} (hn : 1 ≤ n) (i : ℕ) :
    positiveLabelCount i n =
      Nat.card {c : PointedBipartiteClass (n := 2 * n) (by omega) //
        (Quot.out c).1.1.IsQuadrangulation ∧
          ∃ j : ℕ, j ≤ i ∧ IsDescendingRootAt (n := 2 * n) (by omega) j c} :=
  sorry

/-- At quadrangular face weights, slices of depth at most `i` are counted by the
positive-labelled trees of 3.2, with one power of `t` per inner quadrangle. -/
theorem boundedSlicePartition_quadrangulations (t : ℝ≥0∞) (i : ℕ) (hi : 1 ≤ i) :
    boundedSlicePartition (fun k ↦ if k = 2 then t else 0) i =
      ∑' n : ℕ, (positiveLabelCount i n : ℝ≥0∞) * t ^ n :=
  sorry

end TauCetiRoadmap.PlanarMaps

/-- 1.8: a map with stubs on a finite dart type `D`: a rotation `σ` and an involution `α` which, unlike
the edge involution of a `CombinatorialMap`, may fix darts; its fixed points are the stubs. -/
structure TauCetiRoadmap.PlanarMaps.MapWithStubs (D : Type*) [Fintype D] [DecidableEq D] where
  /-- The rotation around vertices. -/
  σ : Equiv.Perm D
  /-- The edge involution; its fixed points are the stubs. -/
  α : Equiv.Perm D
  /-- `α` is an involution. -/
  α_involutive : Function.Involutive α

/-- 1.8: a map of 1.1 read as a map with stubs: one without stubs. -/
def TauCetiRoadmap.PlanarMaps.CombinatorialMap.toMapWithStubs {D : Type*} [Fintype D]
    [DecidableEq D] (M : TauCetiRoadmap.PlanarMaps.CombinatorialMap D) :
    TauCetiRoadmap.PlanarMaps.MapWithStubs D :=
  ⟨M.σ, M.α, M.α_involutive⟩

/-- 1.8: the face permutation `φ = σ * α` of a map with stubs. -/
def TauCetiRoadmap.PlanarMaps.MapWithStubs.facePerm {D : Type*} [Fintype D] [DecidableEq D]
    (M : TauCetiRoadmap.PlanarMaps.MapWithStubs D) : Equiv.Perm D :=
  M.σ * M.α

/-- 1.8: the permutation triple `(σ, α, (α σ)⁻¹)` of a map with stubs (Tau Ceti), read through a
numbering of the darts. -/
def TauCetiRoadmap.PlanarMaps.MapWithStubs.toPermutationTriple {D : Type*} [Fintype D]
    [DecidableEq D] (M : TauCetiRoadmap.PlanarMaps.MapWithStubs D) {n : ℕ} (e : D ≃ Fin n) :
    TauCeti.PermutationTriple n :=
  TauCeti.PermutationTriple.ofTwo (e.permCongr M.σ) (e.permCongr M.α)

/-- 1.8: connected: the triple of the map with stubs is connected (Tau Ceti): some dart, and the
group generated by `σ` and `α` is transitive. -/
def TauCetiRoadmap.PlanarMaps.MapWithStubs.IsConnected {D : Type*} [Fintype D] [DecidableEq D]
    (M : TauCetiRoadmap.PlanarMaps.MapWithStubs D) : Prop :=
  (M.toPermutationTriple (Fintype.equivFin D)).IsConnected

/-- 1.8: the Euler characteristic: that of the triple of the map with stubs (Tau Ceti). -/
def TauCetiRoadmap.PlanarMaps.MapWithStubs.eulerChar {D : Type*} [Fintype D] [DecidableEq D]
    (M : TauCetiRoadmap.PlanarMaps.MapWithStubs D) : ℤ :=
  (M.toPermutationTriple (Fintype.equivFin D)).eulerChar

/-- 1.8: the genus: that of the triple of the map with stubs (Tau Ceti), `(2 - χ) / 2`; meaningful
for connected maps with stubs. -/
def TauCetiRoadmap.PlanarMaps.MapWithStubs.genus {D : Type*} [Fintype D] [DecidableEq D]
    (M : TauCetiRoadmap.PlanarMaps.MapWithStubs D) : ℕ :=
  (M.toPermutationTriple (Fintype.equivFin D)).genus

/-- 1.8: the number of vertices: the cycles of `σ`, fixed points included. -/
def TauCetiRoadmap.PlanarMaps.MapWithStubs.vertexCount {D : Type*} [Fintype D] [DecidableEq D]
    (M : TauCetiRoadmap.PlanarMaps.MapWithStubs D) : ℕ :=
  TauCeti.orbitCount M.σ

/-- 1.8: the number of edges: the two-element cycles of `α`. -/
def TauCetiRoadmap.PlanarMaps.MapWithStubs.edgeCount {D : Type*} [Fintype D] [DecidableEq D]
    (M : TauCetiRoadmap.PlanarMaps.MapWithStubs D) : ℕ :=
  (Finset.univ.filter fun d : D => M.α d ≠ d).card / 2

/-- 1.8: the number of faces: the cycles of `φ = σ α`, fixed points included. -/
def TauCetiRoadmap.PlanarMaps.MapWithStubs.faceCount {D : Type*} [Fintype D] [DecidableEq D]
    (M : TauCetiRoadmap.PlanarMaps.MapWithStubs D) : ℕ :=
  TauCeti.orbitCount M.facePerm

/-- 1.8: the number `z` of cycles of `σ` made of stubs. -/
noncomputable def TauCetiRoadmap.PlanarMaps.MapWithStubs.stubVertexCount {D : Type*} [Fintype D]
    [DecidableEq D] (M : TauCetiRoadmap.PlanarMaps.MapWithStubs D) : ℕ :=
  Nat.card {c : Quotient (Equiv.Perm.SameCycle.setoid M.σ) //
    ∀ d : D, Quotient.mk (Equiv.Perm.SameCycle.setoid M.σ) d = c → M.α d = d}

/-- 1.8: `M₀` is the stub deletion of `M`: a map of 1.1 on the darts that are not stubs, whose edge
involution is the restriction of `α` and whose rotation sends a dart to the first of
`σ d, σ² d, …` that is not a stub. -/
def TauCetiRoadmap.PlanarMaps.MapWithStubs.IsStubDeletion {D : Type*} [Fintype D] [DecidableEq D]
    (M : TauCetiRoadmap.PlanarMaps.MapWithStubs D)
    (M₀ : TauCetiRoadmap.PlanarMaps.CombinatorialMap {d : D // M.α d ≠ d}) : Prop :=
  (∀ x : {d : D // M.α d ≠ d}, (M₀.α x : D) = M.α x) ∧
    ∀ x : {d : D // M.α d ≠ d}, ∃ k : ℕ, 0 < k ∧ (M.σ ^ k) (x : D) = (M₀.σ x : D) ∧
      ∀ j : ℕ, 0 < j → j < k → M.α ((M.σ ^ j) (x : D)) = (M.σ ^ j) (x : D)

/-- 1.8: the Euler characteristic of a map with stubs is `V - E + F`, with `V`, `E` and `F` the
numbers of cycles of `σ`, of two-element cycles of `α` and of cycles of `φ`. -/
theorem TauCetiRoadmap.PlanarMaps.MapWithStubs.eulerChar_eq {D : Type*} [Fintype D] [DecidableEq D]
    (M : TauCetiRoadmap.PlanarMaps.MapWithStubs D) :
    M.eulerChar = (M.vertexCount : ℤ) - M.edgeCount + M.faceCount :=
  sorry

/-- 1.8: **the stub deletion**. It exists and is unique; its face permutation sends a dart that is
not a stub to the first of `φ d, φ² d, …` that is not a stub; the Euler characteristic of `M` is
that of its stub deletion plus `2 z`, `z` the number of cycles of `σ` made of stubs; and a connected
map with stubs either has no edge and one vertex, or has `z = 0` and a connected stub deletion with
the same Euler characteristic. -/
theorem TauCetiRoadmap.PlanarMaps.MapWithStubs.stubDeletion_spec {D : Type*} [Fintype D]
    [DecidableEq D] (M : TauCetiRoadmap.PlanarMaps.MapWithStubs D) :
    (∃! M₀, M.IsStubDeletion M₀) ∧
      ∀ M₀, M.IsStubDeletion M₀ →
        (∀ x : {d : D // M.α d ≠ d}, ∃ k : ℕ, 0 < k ∧
          (M.facePerm ^ k) (x : D) = (M₀.facePerm x : D) ∧
          ∀ j : ℕ, 0 < j → j < k → M.α ((M.facePerm ^ j) (x : D)) = (M.facePerm ^ j) (x : D)) ∧
        M.eulerChar = M₀.eulerChar + 2 * M.stubVertexCount ∧
        (M.IsConnected → (M.α = 1 ∧ M.vertexCount = 1) ∨
          (M.stubVertexCount = 0 ∧ M₀.IsConnected ∧ M₀.eulerChar = M.eulerChar)) :=
  sorry

/-- 1.8: a connected map with stubs has Euler characteristic `2` exactly when it has no edge or its
stub deletion is planar. -/
theorem TauCetiRoadmap.PlanarMaps.MapWithStubs.eulerChar_eq_two_iff {D : Type*} [Fintype D]
    [DecidableEq D] (M : TauCetiRoadmap.PlanarMaps.MapWithStubs D) (hM : M.IsConnected)
    (M₀ : TauCetiRoadmap.PlanarMaps.CombinatorialMap {d : D // M.α d ≠ d})
    (h₀ : M.IsStubDeletion M₀) :
    M.eulerChar = 2 ↔ M.α = 1 ∨ M₀.IsPlanar :=
  sorry

/-- 1.8: `(M, t)` is a disc with boundary `t = (t₀, …, t_(b-1))`, `b ≥ 1`: the `tᵢ` are distinct
stubs, `M` is connected with Euler characteristic `2`, and for every `i` the first `tⱼ` among
`φ(tᵢ), φ²(tᵢ), …` is `t_(i+1)`, indices read modulo `b`. -/
def TauCetiRoadmap.PlanarMaps.MapWithStubs.IsDiscWithBoundary {D : Type*} [Fintype D]
    [DecidableEq D] (M : TauCetiRoadmap.PlanarMaps.MapWithStubs D) {b : ℕ} [NeZero b]
    (t : Fin b → D) : Prop :=
  Function.Injective t ∧ (∀ i, M.α (t i) = t i) ∧ M.IsConnected ∧ M.eulerChar = 2 ∧
    ∀ i : Fin b, ∃ k : ℕ, 0 < k ∧ (M.facePerm ^ k) (t i) = t (i + 1) ∧
      ∀ j : ℕ, 0 < j → j < k → (M.facePerm ^ j) (t i) ∉ Set.range t
