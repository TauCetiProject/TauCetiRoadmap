import Mathlib
import TauCeti.Combinatorics.Graph.Serre.Basic
import TauCeti.Geometry.Manifold.Basic
import TauCeti.LowDimTopology.SeifertFibration
import TauCeti.LowDimTopology.JSJDecomposition
import TauCeti.LowDimTopology.Plumbing.IntersectionForm

/-!
# Graph manifolds: target signatures

This file is not the roadmap: the roadmap is `README.md`. This file states suggested forms of some
of the roadmap's definitions and theorems against the pinned Mathlib and Tau Ceti, each with
`sorry`. It is not an exhaustive checklist; the markdown is definitive.

The carriers are Tau Ceti's Seifert fibrations `TauCeti.IsSeifertFibered`, compact connected
topological `3`-manifolds with boundary `TauCeti.IsCompactConnectedThreeManifold`, the JSJ
carriers `TauCeti.IsJSJDecomposition` and `TauCeti.JSJTheorem`, Serre graphs
`TauCeti.SerreGraph` and plumbing graphs `TauCeti.PlumbingGraph`.

Stated here: the internal graph-manifold decomposition (§4.1), the comparison of Seifert
fibrations of a compact piece and of its interior (§2.1), the characterization of closed graph
manifolds by their JSJ pieces and by graph torus decompositions (§6.1), Waldhausen's uniqueness of
the minimal graph torus decomposition of a closed manifold (§6.2), and Neumann's plumbing graphs
with their intersection matrix and the comparison with Tau Ceti's plumbing graphs (§5.1, §5.3).
The theorems of Layer 6 take `TauCeti.JSJTheorem` as a hypothesis, as Tau Ceti's own consequences
of the JSJ theorem do.

The following headline theorems are not stated here, each for the reason given.
- The relative Euler number and its change-of-section, filling, homology and additivity theorems
  (§§2.4–2.5), and the classification relative to boundary sections (§2.6): they need the
  boundary tori of `M` as oriented `TauCeti.BoundaryTorus`es carrying their fibre slopes and
  boundary sections, which is the construction of §§1.2 and 2.1, together with the orientations
  of Convention 2.
- The `H₁` and `π₁` computations of Layer 4, Waldhausen's classification (§6.3), and the
  plumbing statements of Layers 5 and 6 (the plumbed manifold `M(Γ)`, the moves, Neumann's
  theorem): they are about the gluing along boundary tori of §1.3 and the plumbed manifold of
  §5.2, whose constructions are targets of the README.
- The case of §6.1 and §6.2 with nonempty boundary: Tau Ceti's JSJ carriers are written for
  closed manifolds and for interiors (GeometricTopology 8.5.1), and the comparison with the
  compact core is a target there.
-/

universe u

namespace TauCetiRoadmap.GraphManifolds

open TauCeti Set Function
open scoped Manifold ContDiff

/-! ## Layer 2: Seifert fibrations of a compact piece and of its interior -/

/-- A compact connected `3`-manifold whose boundary components are tori is Seifert fibred exactly
when its interior is (README §2.1). -/
theorem isSeifertFibered_interior_iff (N : Type u) [TopologicalSpace N]
    [ChartedSpace (EuclideanHalfSpace 3) N] (hN : IsCompactConnectedThreeManifold N)
    (hT : ∀ x ∈ (𝓡∂ 3).boundary N,
      Nonempty (connectedComponentIn ((𝓡∂ 3).boundary N) x ≃ₜ Circle × Circle)) :
    IsSeifertFibered ((𝓡∂ 3).interior N) ↔ IsSeifertFibered N := by
  sorry

/-! ## Layer 4: graph-manifold decompositions -/

/-- An internal graph-manifold decomposition of a space `M` (README §4.1): finitely many compact
connected Seifert fibred `3`-manifolds with boundary, embedded as closed subsets covering `M`, any
two of which meet in a union of whole boundary tori of both. Pieces glued to themselves are
excluded by the embedding condition; README §4.1 subdivides such a gluing by a product
`T² × [0, 1]`. -/
structure GraphManifoldDecomposition (M : Type u) [TopologicalSpace M] where
  /-- The index type of the pieces. -/
  ι : Type
  [finite : Finite ι]
  /-- The pieces. -/
  piece : ι → Type u
  [topologicalSpace : ∀ i, TopologicalSpace (piece i)]
  [chartedSpace : ∀ i, ChartedSpace (EuclideanHalfSpace 3) (piece i)]
  /-- The inclusions of the pieces. -/
  incl : ∀ i, piece i → M
  isCompactConnectedThreeManifold : ∀ i, IsCompactConnectedThreeManifold (piece i)
  isSeifertFibered : ∀ i, IsSeifertFibered (piece i)
  isClosedEmbedding_incl : ∀ i, Topology.IsClosedEmbedding (incl i)
  iUnion_range_incl : ⋃ i, range (incl i) = univ
  /-- Two distinct pieces meet in whole boundary tori: a point of piece `i` lying in piece `j` is
  a boundary point of piece `i` whose boundary component is a torus lying in piece `j`. Applied
  to `j, i` this gives the same for piece `j`. -/
  mem_boundary_of_mem_range : ∀ i j, i ≠ j → ∀ x : piece i, incl i x ∈ range (incl j) →
    x ∈ (𝓡∂ 3).boundary (piece i) ∧
      connectedComponentIn ((𝓡∂ 3).boundary (piece i)) x ⊆ incl i ⁻¹' range (incl j) ∧
      Nonempty (connectedComponentIn ((𝓡∂ 3).boundary (piece i)) x ≃ₜ Circle × Circle)

attribute [instance] GraphManifoldDecomposition.finite GraphManifoldDecomposition.topologicalSpace
  GraphManifoldDecomposition.chartedSpace

/-- A space is a **graph manifold** when it has a graph-manifold decomposition (Waldhausen's
definition, README §4.1). -/
def IsGraphManifold (M : Type u) [TopologicalSpace M] : Prop :=
  Nonempty (GraphManifoldDecomposition M)

/-- A compact connected Seifert fibred `3`-manifold is a graph manifold, with one piece. -/
theorem isGraphManifold_of_isSeifertFibered (M : Type u) [TopologicalSpace M]
    [ChartedSpace (EuclideanHalfSpace 3) M] (hM : IsCompactConnectedThreeManifold M)
    (hS : IsSeifertFibered M) : IsGraphManifold M := by
  sorry

/-- Being a graph manifold is invariant under homeomorphism. -/
theorem _root_.Homeomorph.isGraphManifold_iff {M N : Type u} [TopologicalSpace M]
    [TopologicalSpace N] (φ : M ≃ₜ N) : IsGraphManifold M ↔ IsGraphManifold N := by
  sorry

/-! ## Layer 6: graph torus decompositions and the JSJ decomposition -/

section Closed

variable {M : Type u} [TopologicalSpace M]

/-- A **graph torus decomposition** of `M` (README Convention 11, §6.1): a finite family of
disjoint locally flat incompressible tori every connected component of whose complement is
Seifert fibred. It has the shape of `TauCeti.IsTorusDecomposition` without atoroidal pieces. -/
structure IsGraphTorusDecomposition {ι : Type*} (T : ι → C(Circle × Circle, M)) : Prop where
  finite : Finite ι
  isLocallyFlat (i : ι) : IsLocallyFlat (EuclideanSpace ℝ (Fin 2)) ℝ (T i)
  isIncompressible (i : ι) : IsIncompressible (T i)
  pairwise_disjoint : Pairwise (Disjoint on fun i ↦ range (T i))
  isSeifertFibered (x : M) (hx : x ∉ ⋃ i, range (T i)) (U : TopologicalSpace.Opens M)
    (hU : (U : Set M) = connectedComponentIn (⋃ i, range (T i))ᶜ x) : IsSeifertFibered U

/-- A graph torus decomposition is **minimal** when no proper subfamily is one (README §6.2), as
in `TauCeti.IsJSJDecomposition`. -/
structure IsMinimalGraphTorusDecomposition {ι : Type*} (T : ι → C(Circle × Circle, M)) :
    Prop where
  isGraphTorusDecomposition : IsGraphTorusDecomposition T
  eq_univ_of_isGraphTorusDecomposition (s : Set ι) :
    IsGraphTorusDecomposition (fun i : s ↦ T i) → s = univ

end Closed

/-- A closed orientable irreducible `3`-manifold is a graph manifold exactly when every piece of
its JSJ decomposition is Seifert fibred (README §6.1). The pieces are the connected components of
the complement of the JSJ tori, as in `TauCeti.IsTorusDecomposition`. -/
theorem isGraphManifold_iff_of_isJSJDecomposition (hJSJ : JSJTheorem.{u}) (M : Type u)
    [MetricSpace M] [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M] [IsManifold (𝓡 3) ∞ M]
    [CompactSpace M] [ConnectedSpace M] [Orientable (𝓡 3) M] (hM : IsSphereBoundsBall M)
    {n : ℕ} {T : Fin n → C(Circle × Circle, M)} (hT : IsJSJDecomposition T) :
    IsGraphManifold M ↔ ∀ x ∉ ⋃ i, range (T i), ∀ U : TopologicalSpace.Opens M,
      (U : Set M) = connectedComponentIn (⋃ i, range (T i))ᶜ x → IsSeifertFibered U := by
  sorry

/-- A closed orientable irreducible `3`-manifold is a graph manifold exactly when it has a graph
torus decomposition (README §6.1). -/
theorem isGraphManifold_iff_exists_isGraphTorusDecomposition (hJSJ : JSJTheorem.{u})
    (M : Type u) [MetricSpace M] [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M]
    [IsManifold (𝓡 3) ∞ M] [CompactSpace M] [ConnectedSpace M] [Orientable (𝓡 3) M]
    (hM : IsSphereBoundsBall M) :
    IsGraphManifold M ↔
      ∃ (n : ℕ) (T : Fin n → C(Circle × Circle, M)), IsGraphTorusDecomposition T := by
  sorry

/-- Waldhausen's uniqueness theorem (README §6.2), closed case: two minimal graph torus
decompositions of a closed orientable irreducible `3`-manifold are carried onto each other by an
ambient isotopy. -/
theorem exists_ambientIsotopy_of_isMinimalGraphTorusDecomposition (hJSJ : JSJTheorem.{u})
    (M : Type u) [MetricSpace M] [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M]
    [IsManifold (𝓡 3) ∞ M] [CompactSpace M] [ConnectedSpace M] [Orientable (𝓡 3) M]
    (hM : IsSphereBoundsBall M) {n n' : ℕ} {T : Fin n → C(Circle × Circle, M)}
    {T' : Fin n' → C(Circle × Circle, M)} (hT : IsMinimalGraphTorusDecomposition T)
    (hT' : IsMinimalGraphTorusDecomposition T') :
    ∃ Φ : AmbientIsotopy M, Φ.final '' ⋃ i, range (T i) = ⋃ j, range (T' j) := by
  sorry

/-! ## Layer 5: Neumann's plumbing graphs -/

/-- A plumbing graph in Neumann's sense (README §5.1): a finite Serre graph with loops and
multiple edges, a genus `g_v ∈ ℤ` (negative for nonorientable) and an Euler number `e_v ∈ ℤ` at
each vertex, a sign on each edge, shared by a dart and its reverse, and a number of boundary
arrows at each vertex. -/
structure NeumannPlumbingGraph where
  /-- The underlying Serre graph. -/
  graph : SerreGraph.{0, 0}
  [fintypeV : Fintype graph.V]
  [fintypeE : Fintype graph.E]
  [decEqV : DecidableEq graph.V]
  /-- Neumann's genus of the base surface of each vertex. -/
  genus : graph.V → ℤ
  /-- The Euler number of each vertex. -/
  euler : graph.V → ℤ
  /-- The sign of each dart. -/
  sign : graph.E → ℤ
  sign_mem : ∀ e, sign e = 1 ∨ sign e = -1
  sign_rev : ∀ e, sign (graph.rev e) = sign e
  /-- The number of boundary tori at each vertex. -/
  arrows : graph.V → ℕ

attribute [instance] NeumannPlumbingGraph.fintypeV NeumannPlumbingGraph.fintypeE
  NeumannPlumbingGraph.decEqV

namespace NeumannPlumbingGraph

variable (Γ : NeumannPlumbingGraph)

/-- The intersection matrix (README §5.3): `A_vv = e_v + Σ` (signs of the darts of loops at `v`),
so a loop of sign `ε` contributes `2ε`, and `A_vw = Σ` (signs of the darts from `v` to `w`). -/
def intersectionMatrix : Matrix Γ.graph.V Γ.graph.V ℤ := fun v w ↦
  (if v = w then Γ.euler v else 0) +
    ∑ e ∈ Finset.univ.filter (fun e ↦ Γ.graph.src e = v ∧ Γ.graph.tgt e = w), Γ.sign e

/-- The Neumann plumbing graph of a Tau Ceti plumbing graph: genus `0`, every edge `+`, no
boundary arrows (README §5.1). -/
noncomputable def ofPlumbingGraph {n : ℕ} (P : PlumbingGraph (Fin n)) : NeumannPlumbingGraph where
  graph := P.toSimpleGraph.toSerreGraph
  fintypeV := inferInstanceAs (Fintype (Fin n))
  fintypeE := inferInstanceAs (Fintype P.toSimpleGraph.Dart)
  decEqV := inferInstanceAs (DecidableEq (Fin n))
  genus _ := 0
  euler := P.weight
  sign _ := 1
  sign_mem _ := Or.inl rfl
  sign_rev _ := rfl
  arrows _ := 0

/-- The intersection matrix of the Neumann graph of a Tau Ceti plumbing graph is Tau Ceti's
`TauCeti.PlumbingGraph.intersectionMatrix` (README §5.1). -/
theorem intersectionMatrix_ofPlumbingGraph {n : ℕ} (P : PlumbingGraph (Fin n)) :
    (ofPlumbingGraph P).intersectionMatrix = P.intersectionMatrix := by
  sorry

end NeumannPlumbingGraph

end TauCetiRoadmap.GraphManifolds
