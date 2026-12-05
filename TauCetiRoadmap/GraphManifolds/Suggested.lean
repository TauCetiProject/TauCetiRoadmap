import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.NormNum
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Multiset
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Geometry.Manifold.IsManifold.InteriorBoundary
import Mathlib.Geometry.Manifold.Instances.Real
import TauCeti.Combinatorics.Graph.Serre.Basic
import TauCeti.Geometry.Manifold.Basic
import TauCeti.LowDimTopology.SeifertFibration
import TauCeti.LowDimTopology.JSJDecomposition
import TauCeti.LowDimTopology.DehnSurgery.Slope
import TauCeti.LowDimTopology.Plumbing.IntersectionForm
import TauCeti.LowDimTopology.Plumbing.E8

/-!
# Graph manifolds: target signatures

This file is not the roadmap: the roadmap is `README.md`. This file states suggested forms of some
of the roadmap's definitions and theorems against the pinned Mathlib and Tau Ceti, each with
`sorry`. It is not an exhaustive checklist; the markdown is definitive.

The carriers are Tau Ceti's Seifert fibrations `TauCeti.IsSeifertFibration` and
`TauCeti.IsSeifertFibered`, compact connected topological `3`-manifolds with boundary
`TauCeti.IsCompactConnectedThreeManifold`, slopes `TauCeti.Slope` and framed boundary tori
`TauCeti.FramedBoundaryTorus`, Serre graphs `TauCeti.SerreGraph` and plumbing graphs
`TauCeti.PlumbingGraph`.

The combinatorial objects stated here are Neumann's unnormalized Seifert invariant
(README §2.6) with its Euler number `e = -Σ βᵢ / αᵢ`, the change of section in invariant form
(§2.4: a change of boundary section by `n` fibres adds a pair `(1, -n)`), the trefoil exterior
(§3.3), the order of the first homology of a closed Seifert manifold over `S²` (§2.7), Neumann's
plumbing graphs with their intersection matrix (§5.1, §5.3), and the comparison with Tau Ceti's
plumbing graphs. The topological objects are the internal graph-manifold decomposition (§4.1),
the characterization of closed graph manifolds by their JSJ pieces (§6.1), and the relative Euler
number, whose definition is a target of §2.4 and is recorded here only by its type.

The remaining headline theorems (the `H₁` and `π₁` computations of Layer 4, Waldhausen's
classification, and the plumbing statements of Layers 5 and 6) are about the gluing of §1.3 and
the plumbed manifold `M(Γ)` of §5.2, whose constructions are targets of the README; their
signatures follow those constructions.
-/

universe u

namespace TauCetiRoadmap.GraphManifolds

open TauCeti Set
open scoped Manifold ContDiff

/-! ## Layer 1: intersection numbers in framed coordinates -/

/-- The intersection number of two classes of `H₁(T; ℤ)` written in the coordinates of a
positively oriented basis `(μ, λ)` of an oriented torus `T` (README §1.1): `μ · λ = 1`. -/
def torusIntersection (a b : ℤ × ℤ) : ℤ := a.1 * b.2 - a.2 * b.1

/-- The intersection pairing is alternating. -/
theorem torusIntersection_swap (a b : ℤ × ℤ) :
    torusIntersection b a = -torusIntersection a b := by
  unfold torusIntersection; ring

/-- `μ · λ = 1` in the positive basis. -/
theorem torusIntersection_basis : torusIntersection (1, 0) (0, 1) = 1 := by
  decide

/-! ## Layer 2: Seifert pairs and Neumann's unnormalized invariant -/

/-- A Seifert pair `(α, β)` (README §2.2): `α ≥ 1` is the multiplicity of the fibre and `β` is
coprime to `α`. A pair with `α = 1` records a regular fibre with a chosen section. -/
structure SeifertPair where
  /-- The multiplicity. -/
  α : ℕ
  /-- The second invariant, relative to a section. -/
  β : ℤ
  one_le_α : 1 ≤ α
  coprime : Int.gcd α β = 1

namespace SeifertPair

/-- The rational number `β / α`. -/
def ratio (p : SeifertPair) : ℚ := p.β / p.α

end SeifertPair

/-- Neumann's unnormalized Seifert invariant of an oriented Seifert fibred space with boundary
sections (README §2.6): the base genus `g` (negative for a nonorientable base, `|g|` cross-caps),
the number `r` of boundary tori, and a finite multiset of Seifert pairs. -/
structure SeifertInvariant where
  /-- Neumann's genus: `g ≥ 0` orientable of genus `g`, `g < 0` nonorientable with `-g`
  cross-caps. -/
  genus : ℤ
  /-- The number of boundary tori. -/
  numBoundary : ℕ
  /-- The Seifert pairs of the marked fibres. -/
  pairs : Multiset SeifertPair

namespace SeifertInvariant

/-- The Euler number `e = -Σ βᵢ / αᵢ` (README §2.4); for `r ≥ 1` boundary tori it is the
relative Euler number with respect to the boundary sections. -/
def eulerNumber (S : SeifertInvariant) : ℚ := -(S.pairs.map SeifertPair.ratio).sum

/-- The pair `(1, b)`. -/
def regular (b : ℤ) : SeifertPair := ⟨1, b, le_rfl, by simp⟩

/-- The Poincaré homology sphere `Σ(2, 3, 5)`, oriented as the link of `x² + y³ + z⁵ = 0`, in
Neumann's normalized form `M(0; (1, -1), (2, 1), (3, 1), (5, 1))` (README §2.6, Checks). -/
def poincare : SeifertInvariant where
  genus := 0
  numBoundary := 0
  pairs := {regular (-1), ⟨2, 1, by norm_num, by decide⟩, ⟨3, 1, by norm_num, by decide⟩,
    ⟨5, 1, by norm_num, by decide⟩}

/-- Change of section (README §2.4): changing the boundary section on one boundary torus by `n`
fibres adds the pair `(1, -n)` to the invariant and adds `n` to the relative Euler number. -/
theorem eulerNumber_cons_regular (S : SeifertInvariant) (n : ℤ) :
    ({ S with pairs := regular (-n) ::ₘ S.pairs } : SeifertInvariant).eulerNumber =
      S.eulerNumber + n := by
  simp [eulerNumber, regular, SeifertPair.ratio]

/-- The exterior of the right-handed trefoil relative to its meridian (README §3.3, Checks):
`M(0; 1; (2, 1), (3, -1))`. -/
def trefoilExterior : SeifertInvariant where
  genus := 0
  numBoundary := 1
  pairs := {⟨2, 1, by norm_num, by decide⟩, ⟨3, -1, by norm_num, by decide⟩}

/-- Check: the trefoil exterior with its meridian as boundary section has `e = -1/6`. -/
theorem eulerNumber_trefoilExterior : trefoilExterior.eulerNumber = -1 / 6 := by
  simp [trefoilExterior, eulerNumber, SeifertPair.ratio]
  norm_num

/-- Check: `e(Σ(2, 3, 5)) = -1/30`. -/
theorem eulerNumber_poincare : poincare.eulerNumber = -1 / 30 := by
  simp [poincare, eulerNumber, regular, SeifertPair.ratio]
  norm_num

/-- The order of the first homology of a closed Seifert manifold with base `S²` (README §2.7):
`|H₁(M; ℤ)| = |e| · Π αᵢ` when `e ≠ 0`, and `H₁` is infinite when `e = 0`. -/
def homologyOrder (S : SeifertInvariant) : ℚ :=
  |S.eulerNumber| * (S.pairs.map fun p ↦ (p.α : ℚ)).prod

/-- Check: the Poincaré sphere is a homology sphere. -/
theorem homologyOrder_poincare : poincare.homologyOrder = 1 := by
  rw [homologyOrder, eulerNumber_poincare]
  simp [poincare, regular]
  norm_num

end SeifertInvariant

/-! ## Layer 4: graph-manifold decompositions -/

/-- An internal graph-manifold decomposition of a space `M` (README §4.1): finitely many compact
connected Seifert fibred `3`-manifolds with boundary, embedded as closed subsets covering `M`, any
two of which meet only in boundary points of both. Pieces glued to themselves are excluded by the
embedding condition; README §4.1 subdivides such a gluing by a product `T² × [0, 1]`. -/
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
  range_inter_range_subset : ∀ i j, i ≠ j →
    range (incl i) ∩ range (incl j) ⊆ incl i '' (𝓡∂ 3).boundary (piece i)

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

/-- A closed orientable irreducible `3`-manifold is a graph manifold exactly when every piece of
its JSJ decomposition is Seifert fibred (README §6.1). The pieces are the connected components of
the complement of the JSJ tori, as in `TauCeti.IsTorusDecomposition`. -/
theorem isGraphManifold_iff_of_isJSJDecomposition (M : Type u) [MetricSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin 3)) M] [IsManifold (𝓡 3) ∞ M] [CompactSpace M]
    [ConnectedSpace M] [Orientable (𝓡 3) M] (hM : IsSphereBoundsBall M) {n : ℕ}
    {T : Fin n → C(Circle × Circle, M)} (hT : IsJSJDecomposition T) :
    IsGraphManifold M ↔ ∀ x ∉ ⋃ i, range (T i), ∀ U : TopologicalSpace.Opens M,
      (U : Set M) = connectedComponentIn (⋃ i, range (T i))ᶜ x → IsSeifertFibered U := by
  sorry

/-! ## Layer 2: the relative Euler number

The definition is a target of README §2.4. Its type is recorded here: a Seifert fibration of a
compact oriented `3`-manifold with boundary, together with a boundary section on each boundary
torus, has a rational relative Euler number. The orientation and the boundary tori are part of the
README's construction; the signature below keeps only the shape. -/

/-- The relative Euler number of a Seifert fibration `r` of `M` with respect to boundary sections
`σ`, indexed by the boundary tori `T b` of `M` (README §2.4). -/
noncomputable def relEulerNumber {M : Type u} [TopologicalSpace M] (r : Setoid M)
    (_hr : IsSeifertFibration r) {β : Type} (T : β → BoundaryTorus)
    (_σ : ∀ b, Slope (T b).firstHomology) : ℚ :=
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
`TauCeti.PlumbingGraph.intersectionMatrix` (README §5.1, Checks). -/
theorem intersectionMatrix_ofPlumbingGraph {n : ℕ} (P : PlumbingGraph (Fin n)) :
    (ofPlumbingGraph P).intersectionMatrix = P.intersectionMatrix := by
  sorry

/-- Check (README §5.3): the `E₈` plumbing has intersection matrix of determinant `1`, so its
plumbed manifold, the Poincaré sphere, is a homology sphere. -/
theorem det_e8Plumbing_intersectionMatrix : e8Plumbing.intersectionMatrix.det = 1 := by
  sorry

end NeumannPlumbingGraph

end TauCetiRoadmap.GraphManifolds
