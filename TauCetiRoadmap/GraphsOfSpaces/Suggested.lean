module

public import TauCeti.GroupTheory.GraphOfGroups.OneEdge
public import TauCeti.Combinatorics.Graph.Serre.SpanningTree
public import TauCeti.AlgebraicTopology.EilenbergMacLane.Basic
public import TauCeti.AlgebraicTopology.ClassifyingSpace.Functoriality
public import TauCeti.AlgebraicTopology.FundamentalGroup.Homeomorph
public import TauCeti.AlgebraicTopology.SemilocallySimplyConnected.Basic
public import TauCeti.Topology.MappingTorus.Basic
public import TauCeti.Geometry.Manifold.LocallyFlat.Bicollar
public import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.Topology.Homotopy.Equiv
public import Mathlib.Topology.UnitInterval

/-!
# Graphs of spaces: suggested signatures

These signatures are suggested forms, not an exhaustive checklist. `README.md` is the definitive
specification; discharging these statements finishes neither a layer nor the roadmap.

The carriers are Tau Ceti's Serre graphs `TauCeti.SerreGraph`, graphs of groups
`TauCeti.GraphOfGroups` with their presentation `TauCeti.GraphOfGroups.π₁Tree`, spanning trees
`TauCeti.SerreGraph.SpanningTree`, asphericity `TauCeti.IsAspherical`, Milnor's classifying space
`TauCeti.classifyingSpace` with its functoriality `MonoidHom.classifyingSpaceMap`, mapping tori
`TauCeti.MappingTorus` and bicollars `TauCeti.IsBicollar`, and Mathlib's fundamental groups.

Conventions (README, "Conventions"): the product of `FundamentalGroup X x` is Mathlib's,
`p * q` runs `q` first; the defining relation of `π₁Tree` is `e ω_e(c) e⁻¹ = α_e(c)`; the cylinder
of a dart `e` runs from the `α_e`-end at `0` to the `ω_e`-end at `1`; under the van Kampen
isomorphism the generator `e` is the class of the loop that runs along the tree to the terminal
vertex of `e`, crosses the cylinder of `e` backwards and returns along the tree.
-/

@[expose] public section

noncomputable section

open TauCeti Topology Set unitInterval

universe u v w x

namespace TauCetiRoadmap.GraphsOfSpaces

/-! ### Layer 1: graphs of groups with arbitrary edge homomorphisms -/

/-- A graph of groups whose boundary homomorphisms need not be injective (README §1.1). The
fields are those of `TauCeti.GraphOfGroups` without `ω_injective`. -/
structure PreGraphOfGroups (Γ : SerreGraph.{u, v}) where
  /-- The vertex group `A_v`. -/
  vertexGroup : Γ.V → Type w
  [instGroupVertexGroup : ∀ a, Group (vertexGroup a)]
  /-- The edge group of a geometric edge. -/
  edgeGroup : Γ.GeomEdge → Type x
  [instGroupEdgeGroup : ∀ y, Group (edgeGroup y)]
  /-- The boundary homomorphism `ω_e : A_e →* A_{tgt e}` of a dart. -/
  ω : ∀ e : Γ.E, edgeGroup (Γ.toGeomEdge e) →* vertexGroup (Γ.tgt e)

namespace PreGraphOfGroups

attribute [instance] instGroupVertexGroup instGroupEdgeGroup

variable {Γ : SerreGraph.{u, v}} (𝔸 : PreGraphOfGroups.{u, v, w, x} Γ)

/-- The boundary homomorphism `α_e := ω_{rev e}`, read through `A_{rev e} = A_e`. -/
def α (e : Γ.E) : 𝔸.edgeGroup (Γ.toGeomEdge e) →* 𝔸.vertexGroup (Γ.src e) :=
  ((MulEquiv.cast (M := 𝔸.vertexGroup) (Γ.tgt_rev e)).toMonoidHom.comp (𝔸.ω (Γ.rev e))).comp
    (MulEquiv.cast (M := 𝔸.edgeGroup) (Γ.toGeomEdge_rev e).symm).toMonoidHom

/-- The free product of the vertex groups with the free group on the darts. -/
abbrev π₁TreeCover : Type (max u v w) :=
  Monoid.Coprod (Monoid.CoprodI 𝔸.vertexGroup) (FreeGroup Γ.E)

/-- The relators of `π₁(𝔸, T)`, exactly as for `TauCeti.GraphOfGroups.π₁TreeRels`. -/
def π₁TreeRels (T : Set Γ.E) : Set 𝔸.π₁TreeCover :=
  Set.range (fun e : Γ.E =>
      Monoid.Coprod.inr (FreeGroup.of (Γ.rev e)) * Monoid.Coprod.inr (FreeGroup.of e)) ∪
    Set.range (fun p : Σ e : Γ.E, 𝔸.edgeGroup (Γ.toGeomEdge e) =>
      Monoid.Coprod.inr (FreeGroup.of p.1) *
          Monoid.Coprod.inl (Monoid.CoprodI.of (𝔸.ω p.1 p.2)) *
          (Monoid.Coprod.inr (FreeGroup.of p.1))⁻¹ *
        (Monoid.Coprod.inl (Monoid.CoprodI.of (𝔸.α p.1 p.2)))⁻¹) ∪
    (fun e => Monoid.Coprod.inr (FreeGroup.of e)) '' T

/-- The fundamental group `π₁(𝔸, T)` relative to a set `T` of darts (README §1.2). -/
def π₁Tree (T : Set Γ.E) : Type (max u v w) :=
  𝔸.π₁TreeCover ⧸ Subgroup.normalClosure (𝔸.π₁TreeRels T)

instance (T : Set Γ.E) : Group (𝔸.π₁Tree T) :=
  inferInstanceAs (Group (𝔸.π₁TreeCover ⧸ Subgroup.normalClosure (𝔸.π₁TreeRels T)))

/-- The homomorphism `A_v →* π₁(𝔸, T)`. -/
def π₁Tree.of (T : Set Γ.E) (a : Γ.V) : 𝔸.vertexGroup a →* 𝔸.π₁Tree T :=
  (QuotientGroup.mk' (Subgroup.normalClosure (𝔸.π₁TreeRels T))).comp
    (Monoid.Coprod.inl.comp Monoid.CoprodI.of)

/-- The element of `π₁(𝔸, T)` given by a dart. -/
def π₁Tree.edge (T : Set Γ.E) (e : Γ.E) : 𝔸.π₁Tree T :=
  QuotientGroup.mk' (Subgroup.normalClosure (𝔸.π₁TreeRels T))
    (Monoid.Coprod.inr (FreeGroup.of e))

end PreGraphOfGroups

/-- A graph of groups regarded as a graph of groups with arbitrary edge homomorphisms. -/
def ofGraphOfGroups {Γ : SerreGraph.{u, v}} (𝔸 : GraphOfGroups.{u, v, w, x} Γ) :
    PreGraphOfGroups.{u, v, w, x} Γ where
  vertexGroup := 𝔸.vertexGroup
  edgeGroup := 𝔸.edgeGroup
  ω := 𝔸.ω

/-- README §1.2: the two presentations of a graph of groups agree, by the isomorphism that is the
identity on vertex groups and on darts. -/
def π₁TreeEquivOfGraphOfGroups {Γ : SerreGraph.{u, v}} (𝔸 : GraphOfGroups.{u, v, w, x} Γ)
    (T : Set Γ.E) : 𝔸.π₁Tree T ≃* (ofGraphOfGroups 𝔸).π₁Tree T :=
  sorry

/-- The segment with arbitrary edge homomorphisms `f : C →* A` and `g : C →* B`: vertex group
`A` at `false`, `B` at `true`, and the dart `false` has `α = f`, `ω = g` (README §1.4). -/
def segment {A B : Type w} {C : Type x} [instA : Group A] [instB : Group B] [Group C]
    (f : C →* A) (g : C →* B) : PreGraphOfGroups.{0, 0, w, x} SerreGraph.segment where
  vertexGroup b := cond b B A
  instGroupVertexGroup b := Bool.rec (motive := fun b => Group (cond b B A)) instA instB b
  edgeGroup _ := C
  ω
    | false => g
    | true => f

/-- The two edge homomorphisms of the segment as the vertex-indexed family amalgamated by
`Monoid.PushoutI`. -/
def segmentMaps {A B : Type w} {C : Type x} [Group A] [Group B] [Group C]
    (f : C →* A) (g : C →* B) : ∀ b : SerreGraph.segment.V, C →* (segment f g).vertexGroup b
  | false => f
  | true => g

/-- README §1.4: the amalgamated product of arbitrary homomorphisms is the fundamental group of
the segment, with no injectivity hypothesis. -/
def segmentEquivPushoutI {A B : Type w} {C : Type x} [Group A] [Group B] [Group C]
    (f : C →* A) (g : C →* B) (T : Set SerreGraph.segment.E) (hT : T.Nonempty) :
    (segment f g).π₁Tree T ≃* Monoid.PushoutI (segmentMaps f g) :=
  sorry

/-! ### Layer 2: graphs of spaces and their total spaces -/

/-- A graph of spaces over a Serre graph (README §2.1): a space for every vertex, a space for
every geometric edge, and for every dart `e` a map `ω_e` from its edge space to the space of its
terminal vertex. -/
structure GraphOfSpaces (Γ : SerreGraph.{u, v}) where
  /-- The vertex space `X_v`. -/
  vertexSpace : Γ.V → Type w
  [instTopVertexSpace : ∀ a, TopologicalSpace (vertexSpace a)]
  /-- The edge space of a geometric edge. -/
  edgeSpace : Γ.GeomEdge → Type x
  [instTopEdgeSpace : ∀ y, TopologicalSpace (edgeSpace y)]
  /-- The edge map `ω_e : X_e → X_{tgt e}` of a dart. -/
  ω : ∀ e : Γ.E, C(edgeSpace (Γ.toGeomEdge e), vertexSpace (Γ.tgt e))

namespace GraphOfSpaces

attribute [instance] instTopVertexSpace instTopEdgeSpace

variable {Γ : SerreGraph.{u, v}} (𝕏 : GraphOfSpaces.{u, v, w, x} Γ)

/-- The edge map `α_e := ω_{rev e} : X_e → X_{src e}`, read through `X_{[rev e]} = X_{[e]}` and
`tgt (rev e) = src e`. -/
def α (e : Γ.E) : C(𝕏.edgeSpace (Γ.toGeomEdge e), 𝕏.vertexSpace (Γ.src e)) :=
  sorry

/-- The identification `X_{[e]} = X_{[rev e]}` of edge spaces. -/
def edgeCast (e : Γ.E) : 𝕏.edgeSpace (Γ.toGeomEdge e) → 𝕏.edgeSpace (Γ.toGeomEdge (Γ.rev e)) :=
  _root_.cast (congrArg 𝕏.edgeSpace (Γ.toGeomEdge_rev e).symm)

/-- The disjoint union of the vertex spaces and of one cylinder `X_e × I` for every dart. -/
abbrev TotalPre : Type (max u v w x) :=
  (Σ a : Γ.V, 𝕏.vertexSpace a) ⊕ (Σ e : Γ.E, 𝕏.edgeSpace (Γ.toGeomEdge e) × I)

/-- The gluing relations of the total space (README §2.2). -/
inductive TotalRel : 𝕏.TotalPre → 𝕏.TotalPre → Prop
  | src (e : Γ.E) (p : 𝕏.edgeSpace (Γ.toGeomEdge e)) :
      TotalRel (.inr ⟨e, p, 0⟩) (.inl ⟨Γ.src e, 𝕏.α e p⟩)
  | tgt (e : Γ.E) (p : 𝕏.edgeSpace (Γ.toGeomEdge e)) :
      TotalRel (.inr ⟨e, p, 1⟩) (.inl ⟨Γ.tgt e, 𝕏.ω e p⟩)
  | rev (e : Γ.E) (p : 𝕏.edgeSpace (Γ.toGeomEdge e)) (t : I) :
      TotalRel (.inr ⟨e, p, t⟩) (.inr ⟨Γ.rev e, 𝕏.edgeCast e p, σ t⟩)

/-- The total space of a graph of spaces, with the quotient topology (README §2.2). -/
def TotalSpace : Type (max u v w x) := Quot 𝕏.TotalRel

instance : TopologicalSpace 𝕏.TotalSpace :=
  inferInstanceAs (TopologicalSpace (Quot 𝕏.TotalRel))

/-- The inclusion of a vertex space. -/
def vertexIncl (a : Γ.V) : C(𝕏.vertexSpace a, 𝕏.TotalSpace) :=
  ⟨fun p => Quot.mk _ (.inl ⟨a, p⟩),
    continuous_quot_mk.comp (continuous_inl.comp continuous_sigmaMk)⟩

/-- The cylinder of a dart. -/
def cylinder (e : Γ.E) : C(𝕏.edgeSpace (Γ.toGeomEdge e) × I, 𝕏.TotalSpace) :=
  ⟨fun p => Quot.mk _ (.inr ⟨e, p⟩),
    continuous_quot_mk.comp (continuous_inr.comp continuous_sigmaMk)⟩

/-- README §2.3: a vertex space is a closed subspace of the total space. -/
theorem isClosedEmbedding_vertexIncl (a : Γ.V) : IsClosedEmbedding (𝕏.vertexIncl a) :=
  sorry

/-- README §2.3: the total space of Hausdorff pieces is Hausdorff. -/
theorem t2Space_totalSpace [∀ a, T2Space (𝕏.vertexSpace a)] [∀ y, T2Space (𝕏.edgeSpace y)] :
    T2Space 𝕏.TotalSpace :=
  sorry

/-- README §2.4: the total space of path-connected vertex spaces and nonempty edge spaces over a
connected graph is path connected. -/
theorem pathConnectedSpace_totalSpace (hΓ : Γ.Connected)
    [∀ a, PathConnectedSpace (𝕏.vertexSpace a)] [∀ y, Nonempty (𝕏.edgeSpace y)] :
    PathConnectedSpace 𝕏.TotalSpace :=
  sorry

/-! ### Layer 3: based graphs of spaces and the van Kampen theorem -/

/-- Base points for a graph of spaces (README §3.1): a point of every vertex and edge space, and
for every dart `e` a path in `X_{tgt e}` from the base point to the image of the edge base point. -/
structure Basing where
  /-- The base point `x_v` of a vertex space. -/
  vertexPoint : ∀ a, 𝕏.vertexSpace a
  /-- The base point `y_e` of an edge space. -/
  edgePoint : ∀ y, 𝕏.edgeSpace y
  /-- The connecting path `β_e` from `x_{tgt e}` to `ω_e(y_e)`. -/
  connecting : ∀ e : Γ.E, Path (vertexPoint (Γ.tgt e)) (𝕏.ω e (edgePoint (Γ.toGeomEdge e)))

variable {𝕏}

/-- The graph of groups of a based graph of spaces (README §3.1): `ω_e` induces
`c ↦ β_e · ω_e(c) · β_e⁻¹` on fundamental groups. -/
def Basing.π₁Graph (b : 𝕏.Basing) : PreGraphOfGroups.{u, v, w, x} Γ where
  vertexGroup a := FundamentalGroup (𝕏.vertexSpace a) (b.vertexPoint a)
  edgeGroup y := FundamentalGroup (𝕏.edgeSpace y) (b.edgePoint y)
  ω e := (FundamentalGroup.fundamentalGroupMulEquivOfPath (b.connecting e).symm).toMonoidHom.comp
    (FundamentalGroup.mapOfEq (𝕏.ω e) rfl)

/-- **The van Kampen theorem for graphs of spaces** (README §3.3). No injectivity hypothesis on
the edge maps is made. -/
def vanKampenEquiv (b : 𝕏.Basing) (hΓ : Γ.Connected)
    [∀ a, PathConnectedSpace (𝕏.vertexSpace a)] [∀ y, PathConnectedSpace (𝕏.edgeSpace y)]
    (T : Γ.SpanningTree) (a₀ : Γ.V) :
    b.π₁Graph.π₁Tree T.darts ≃* FundamentalGroup 𝕏.TotalSpace (𝕏.vertexIncl a₀ (b.vertexPoint a₀)) :=
  sorry

/-- README §3.3: on the vertex group of the base vertex, the van Kampen isomorphism is the map
induced by the vertex inclusion. -/
theorem vanKampenEquiv_of (b : 𝕏.Basing) (hΓ : Γ.Connected)
    [∀ a, PathConnectedSpace (𝕏.vertexSpace a)] [∀ y, PathConnectedSpace (𝕏.edgeSpace y)]
    (T : Γ.SpanningTree) (a₀ : Γ.V)
    (g : FundamentalGroup (𝕏.vertexSpace a₀) (b.vertexPoint a₀)) :
    vanKampenEquiv b hΓ T a₀ (PreGraphOfGroups.π₁Tree.of b.π₁Graph T.darts a₀ g) =
      FundamentalGroup.map (𝕏.vertexIncl a₀) (b.vertexPoint a₀) g :=
  sorry

/-! ### Layer 4: realization by classifying spaces -/

end GraphOfSpaces

namespace PreGraphOfGroups

variable {Γ : SerreGraph.{u, v}}

/-- The graph of Milnor classifying spaces realizing a graph of groups (README §4.1). -/
def classifyingGraph (𝔸 : PreGraphOfGroups.{u, v, w, x} Γ) : GraphOfSpaces.{u, v, w, x} Γ where
  vertexSpace a := classifyingSpace (𝔸.vertexGroup a)
  edgeSpace y := classifyingSpace (𝔸.edgeGroup y)
  ω e := (𝔸.ω e).classifyingSpaceMap

/-- The canonical basing of the classifying realization: Milnor base points and constant
connecting paths. -/
def classifyingBasing (𝔸 : PreGraphOfGroups.{u, v, w, x} Γ) : 𝔸.classifyingGraph.Basing where
  vertexPoint a := classifyingSpaceBasepoint (𝔸.vertexGroup a)
  edgePoint y := classifyingSpaceBasepoint (𝔸.edgeGroup y)
  connecting e := (Path.refl _).cast rfl ((𝔸.ω e).classifyingSpaceMap_basepoint)

/-- README §4.2: every graph of groups, injective or not, is the fundamental group of the total
space of its classifying realization. -/
def classifyingRealizationEquiv (𝔸 : PreGraphOfGroups.{u, v, w, x} Γ) (hΓ : Γ.Connected)
    (T : Γ.SpanningTree) (a₀ : Γ.V) :
    𝔸.π₁Tree T.darts ≃* FundamentalGroup 𝔸.classifyingGraph.TotalSpace
      (𝔸.classifyingGraph.vertexIncl a₀ (classifyingSpaceBasepoint (𝔸.vertexGroup a₀))) :=
  sorry

end PreGraphOfGroups

/-! ### Layer 5: injectivity, the universal cover and asphericity -/

namespace GraphOfSpaces

variable {Γ : SerreGraph.{u, v}} {𝕏 : GraphOfSpaces.{u, v, w, x} Γ}

/-- README §5.1: when every edge map is injective on fundamental groups, so is every vertex
inclusion. -/
theorem injective_map_vertexIncl (b : 𝕏.Basing) (hΓ : Γ.Connected)
    [∀ a, PathConnectedSpace (𝕏.vertexSpace a)] [∀ y, PathConnectedSpace (𝕏.edgeSpace y)]
    (hω : ∀ e : Γ.E, Function.Injective
      (FundamentalGroup.map (𝕏.ω e) (b.edgePoint (Γ.toGeomEdge e))))
    (a : Γ.V) :
    Function.Injective (FundamentalGroup.map (𝕏.vertexIncl a) (b.vertexPoint a)) :=
  sorry

/-- **Asphericity of graphs of aspherical spaces** (README §5.4; Hatcher, Theorem 1B.11). -/
theorem isAspherical_totalSpace (b : 𝕏.Basing) (hΓ : Γ.Connected)
    [∀ a, T1Space (𝕏.vertexSpace a)] [∀ y, T1Space (𝕏.edgeSpace y)]
    [∀ a, LocallyPathConnectedSpace (𝕏.vertexSpace a)]
    [∀ y, LocallyPathConnectedSpace (𝕏.edgeSpace y)]
    [∀ a, SemilocallySimplyConnectedSpace (𝕏.vertexSpace a)]
    [∀ y, SemilocallySimplyConnectedSpace (𝕏.edgeSpace y)]
    (hX : ∀ a, IsAspherical (𝕏.vertexSpace a) (b.vertexPoint a))
    (hY : ∀ y, IsAspherical (𝕏.edgeSpace y) (b.edgePoint y))
    (hω : ∀ e : Γ.E, Function.Injective
      (FundamentalGroup.map (𝕏.ω e) (b.edgePoint (Γ.toGeomEdge e))))
    (a₀ : Γ.V) :
    IsAspherical 𝕏.TotalSpace (𝕏.vertexIncl a₀ (b.vertexPoint a₀)) :=
  sorry

/-- README §5.4: the classifying realization of a graph of groups (injective edge
homomorphisms) is aspherical, hence a `K(π₁(𝔸, T), 1)` by §4.2. -/
theorem isAspherical_classifyingGraph (𝔸 : GraphOfGroups.{u, v, w, x} Γ) (hΓ : Γ.Connected)
    (a₀ : Γ.V) :
    IsAspherical (ofGraphOfGroups 𝔸).classifyingGraph.TotalSpace
      ((ofGraphOfGroups 𝔸).classifyingGraph.vertexIncl a₀
        (classifyingSpaceBasepoint (𝔸.vertexGroup a₀))) :=
  sorry

end GraphOfSpaces

/-! ### Layer 6: applications -/

section MappingTorus

variable {F : Type u} [TopologicalSpace F]

/-- The monodromy automorphism of `π₁(F, x₀)` of a mapping torus, for a path `η` from `φ x₀` to
`x₀`: apply `φ`, then move the base point back along `η` (README §6.3). -/
def monodromyAut (φ : F ≃ₜ F) (x₀ : F) (η : Path (φ x₀) x₀) :
    MulAut (FundamentalGroup F x₀) :=
  (FundamentalGroup.homeomorphMulEquiv φ x₀).trans
    (FundamentalGroup.fundamentalGroupMulEquivOfPath η)

/-- **The fundamental group of a mapping torus** (README §6.3): `π₁(T_φ) ≅ π₁(F) ⋊ ℤ`, the
generator of `ℤ` acting by the monodromy automorphism; it is the class of the loop that flows
backwards once around the circle direction from `x₀` to `φ x₀` and returns along `η`. -/
def mappingTorusFundamentalGroupEquiv [PathConnectedSpace F] (φ : F ≃ₜ F) (x₀ : F)
    (η : Path (φ x₀) x₀) :
    FundamentalGroup (MappingTorus φ) (MappingTorus.incl φ x₀) ≃*
      FundamentalGroup F x₀ ⋊[zpowersHom (MulAut (FundamentalGroup F x₀)) (monodromyAut φ x₀ η)]
        Multiplicative ℤ :=
  sorry

end MappingTorus

section Bicollar

variable {M : Type u} {N : Type v} [TopologicalSpace M] [TopologicalSpace N]
  {f : N → M} {b : N × ℝ → M}

/-- The dual graph of a bicollared map (README §6.1): vertices are the path components of
`M \ range f`, darts are pairs of a path component `c` of `N` and a sign, and the dart `(c, true)`
runs from the component containing `b (x, -1)` to the component containing `b (x, 1)`, `x ∈ c`. -/
def bicollarDualGraph (hb : IsBicollar f b) : SerreGraph.{u, v} :=
  sorry

/-- The graph of spaces of a bicollared map (README §6.1): vertex spaces are the path
components of `M \ range f`, edge spaces the path components of `N`, and the edge maps are the
push-offs `x ↦ b (x, ±1)`. -/
def bicollarGraphOfSpaces (hb : IsBicollar f b) :
    GraphOfSpaces.{u, v, u, v} (bicollarDualGraph hb) :=
  sorry

/-- **Splitting along a bicollared subspace** (README §6.1): `M` is homotopy equivalent to the
total space of the graph of spaces of the bicollar. -/
def bicollarHomotopyEquiv [LocallyPathConnectedSpace M] [LocallyPathConnectedSpace N]
    (hb : IsBicollar f b) (hcl : IsClosed (b '' (univ ×ˢ Icc (-1 : ℝ) 1))) :
    ContinuousMap.HomotopyEquiv M (bicollarGraphOfSpaces hb).TotalSpace :=
  sorry

end Bicollar

end TauCetiRoadmap.GraphsOfSpaces
