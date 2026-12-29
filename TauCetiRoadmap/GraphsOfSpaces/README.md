# Roadmap: graphs of spaces and the van Kampen theorem for splittings

**Summary.** A graph of spaces is a recipe for building a space from pieces. Over a graph Γ it
assigns a space X_v to each vertex, a space X_e to each edge, and for each end of an edge a map
from X_e into the space of the vertex at that end. The total space is obtained from the vertex
spaces by attaching, for each edge, the cylinder X_e × [0, 1] along its two ends. A manifold cut
open along a family of disjoint two-sided codimension-one submanifolds is the total space of a
graph of spaces up to homotopy: the vertex spaces are the complementary pieces and the edge spaces
are the cutting submanifolds. Amalgamated gluings, self-gluings and mapping tori are the one-edge
cases. This is the topological side of Bass–Serre theory (Scott–Wall; Hatcher, Section 1.B;
Geoghegan, Section 6.2).

The first main theorem is the van Kampen theorem for graphs of spaces (Geoghegan, Proposition
6.2.2 and the Appendix to Section 6.2, for CW pieces). Let Γ be connected, let every vertex space
and every edge space be path connected, and choose base points and connecting paths. The
fundamental groups of the pieces and the maps induced by the edge maps form a graph of groups,
and for every spanning tree T of Γ and every vertex v₀ the fundamental group of the total space
at the base point of the vertex space of v₀ is isomorphic to the fundamental group π₁(𝔸, T) of
that graph of groups. No injectivity is assumed: the edge maps may kill elements, as when two
solid tori are glued along their boundary tori, and the theorem then computes the fundamental
group as a presentation in which vertex groups need not embed.

The second is injectivity: when every edge map is injective on fundamental groups, every vertex
space and every edge space is π₁-injective in the total space. The third is asphericity (Hatcher,
Theorem 1B.11, proves the case of CW `K(G, 1)` pieces): if moreover every vertex space and every
edge space is aspherical, and the pieces are T₁, locally path connected and semilocally simply
connected, the total space is aspherical, so it is a K(π₁(𝔸, T), 1). Its universal cover is the
total space of a graph of simply connected spaces over a tree, and that tree is the Bass–Serre
tree of the graph of groups. The fourth is realization: every graph of groups, with arbitrary
edge homomorphisms, is the fundamental group of the total space of a graph of Milnor classifying
spaces, which is aspherical when the edge homomorphisms are injective.

The applications are stated for spaces with bicollared subspaces, so that they apply directly to
manifolds glued along codimension-one submanifolds. Let N be bicollared in M, with M and N
locally path connected and the image of N × [−1, 1] under the bicollar closed. Then M is homotopy
equivalent to the total space of its dual graph of spaces. When M is path connected, its
fundamental group is therefore the fundamental group of a graph of groups: an amalgamated product
when N is connected and separating, and an HNN extension when N is connected, nonseparating and
π₁-injective. For a self-homeomorphism φ of a path-connected space F, the fundamental group of
the mapping torus of φ is the semidirect product of π₁(F) by ℤ, the generator acting by φ.

The roadmap builds on Tau Ceti's graphs of groups and their presentation π₁(𝔸, T) and on the
Bass–Serre theory of [FreeGroupsAndLimitGroups](../FreeGroupsAndLimitGroups/README.md) (Layer 4),
which supplies the normal form theorem and the Bass–Serre tree. The groupoid van Kampen theorem of
[AlgebraicTopology](../AlgebraicTopology/README.md) (Layer 1), already proved in Tau Ceti as the
gluing of functors out of fundamental groupoids, drives the main theorem; its Mayer–Vietoris
sequence and Hurewicz theorem drive asphericity. [ClassifyingSpaces](../ClassifyingSpaces/README.md)
and Tau Ceti's Milnor model supply the realization. The manifold applications are stated for abstract
bicollared splittings and topological gluings along collars, so that they apply to the smooth
gluings and handlebodies of [GeometricTopology](../GeometricTopology/README.md); they are consumed
by the GraphManifolds, TanglesLongKnotsAndSatellites, SurfaceBundlesAndMappingClassGroupsOfSpheres
and FourDimensionalTorusSurgery roadmaps (*Downstream consumers* below).

Layer 1 extends Tau Ceti's presentation π₁(𝔸, T) to graphs of groups with arbitrary edge
homomorphisms. Layer 2 defines graphs of spaces and their total spaces with the point-set and
homotopy-invariance API. Layer 3 proves the van Kampen theorem. Layer 4 realizes graphs of groups
by graphs of classifying spaces. Layer 5 proves injectivity, describes coverings and the universal
cover as graphs of spaces over the Bass–Serre tree, and proves asphericity. Layer 6 treats
bicollared splittings, gluing along collared boundary pieces, mapping tori and presentations.

## Conventions

These choices are part of the specification.

- **Names.** A Lean name of this roadmap's own in code font is declared in
  [Suggested.lean](Suggested.lean); every other object this roadmap proposes is named in prose.
  Names attributed to another roadmap (FreeGroupsAndLimitGroups, AlgebraicTopology) are that
  roadmap's proposed names. Every other name in code font exists in Mathlib or Tau Ceti at the
  pinned commits.

- **Locators.** A target that carries no source locator is proved here from the definitions and
  the supplier results it names.
- **Graphs.** Graphs are Tau Ceti's Serre graphs `TauCeti.SerreGraph`: a vertex type `V`, a dart
  type `E`, a source map and a fixed-point-free involution `rev`, with `tgt e = src (rev e)`. Loops
  and parallel edges are allowed and no finiteness is assumed. Geometric edges are
  `TauCeti.SerreGraph.GeomEdge`, the quotient of the darts by reversal. Spanning trees are
  `TauCeti.SerreGraph.SpanningTree`, given by a reversal-closed set of darts `T.darts`, with the
  reduced tree path `T.path a b` (`TauCeti.SerreGraph.SpanningTree.path`). Connectedness is
  `TauCeti.SerreGraph.Connected` (nonempty and strongly connected).
- **Graphs of groups.** `TauCeti.GraphOfGroups` has injective boundary maps. This roadmap adds
  `PreGraphOfGroups` (§1.1), the same data without injectivity, indexed exactly as
  `TauCeti.GraphOfGroups`: edge groups are indexed by geometric edges, `ω e : A_e →* A_{tgt e}` is
  data for each dart and `α e := ω (rev e)` read through the casts `MulEquiv.cast`. The presentation
  `π₁(𝔸, T)` has generators the vertex groups and the darts and relations `rev e = e⁻¹`,
  `e ω_e(c) e⁻¹ = α_e(c)` and `e = 1` for `e ∈ T`, exactly as `TauCeti.GraphOfGroups.π₁Tree`.
  Statements about graphs of groups with injective boundary maps use `TauCeti.GraphOfGroups` and
  pass to `PreGraphOfGroups` along `ofGraphOfGroups`; no second injective structure is defined.
- **Fundamental groups.** `FundamentalGroup X x` is Mathlib's, whose product `p * q` is the class
  of `q` followed by `p` (`FundamentalGroup.mul_def`). Path concatenation is written left to right:
  `γ · δ` runs `γ` first. A word `a ≫ b ≫ c` of composable classes in the fundamental groupoid is
  the element `c * b * a` when it is a loop. Base point change along `p : Path x₀ x₁` is Mathlib's
  `FundamentalGroup.fundamentalGroupMulEquivOfPath p`, sending a loop `γ` at `x₀` to `p⁻¹ · γ · p`.
  Maps of based spaces induce `FundamentalGroup.map` and `FundamentalGroup.mapOfEq`.
- **Cylinders.** The cylinder of a dart `e` is `X_e × I`, `I = unitInterval`, with `t = 0` the
  `α_e`-end, glued into `X_{src e}`, and `t = 1` the `ω_e`-end, glued into `X_{tgt e}`. The
  cylinders of `e` and `rev e` are identified by `(p, t) ↦ (p, σ t)`, `σ = unitInterval.symm`,
  through the identification `X_{[e]} = X_{[rev e]}` of edge spaces.
- **Total spaces.** The total space is the quotient of the disjoint union of the vertex spaces and
  of one cylinder per dart by the gluing relations, with the quotient topology of Mathlib's `Sum`,
  `Sigma` and product topologies. No compactly generated or CW replacement is made, and no CW
  structure is put on total spaces. Continuity of homotopies on a total space uses that the product
  of a quotient map with the locally compact space `I` is a quotient map
  (`Topology.IsQuotientMap.continuous_lift_prod_right`).
- **Basings.** A basing (§3.1) chooses a point `x_v` of every vertex space, a point `y_e` of every
  edge space (one per geometric edge) and, for every dart `e`, a path `β_e` in `X_{tgt e}` from
  `x_{tgt e}` to `ω_e(y_e)`. For `rev e` this is a path in `X_{src e}` from `x_{src e}` to
  `α_e(y_e)`. The induced edge homomorphism is `ω_e#(c) = β_e · ω_e(c) · β_e⁻¹`.
- **Crossing paths and the van Kampen generators.** For a dart `e` the crossing path is
  `P_e = β_{rev e} · ẽ · β_e⁻¹` from `x_{src e}` to `x_{tgt e}`, where `ẽ(t)` is the point
  `(y_e, t)` of the cylinder of `e`. For a spanning tree `T` and base vertex `v₀` the tree path
  `τ_v` from `x_{v₀}` to `x_v` is the concatenation of the crossing paths of the darts of
  `T.path v₀ v`. The van Kampen homomorphism sends `g ∈ π₁(X_v, x_v)` to the class of
  `τ_v · g · τ_v⁻¹` and the dart `e` to the class of `τ_{tgt e} · P_e⁻¹ · τ_{src e}⁻¹`: the loop
  that runs along the tree to the terminal vertex of `e`, crosses the cylinder of `e` backwards and
  returns along the tree. This orientation is forced by Mathlib's product and Tau Ceti's relation:
  crossing the cylinder gives `P_e⁻¹ · α_e#(c) · P_e ≃ ω_e#(c)`, which in Mathlib's product reads
  `ω(c) = ℓ * α(c) * ℓ⁻¹` for the forward loop `ℓ`, while Tau Ceti's relation is
  `ω(c) = e⁻¹ α(c) e`.
- **Asphericity.** "Aspherical" is `TauCeti.IsAspherical X x`: path connected with
  `π_{n+2}(X, x)` trivial for all `n`. Semilocal simple connectivity is Tau Ceti's
  `TauCeti.SemilocallySimplyConnectedSpace`.
- **Universes.** A graph of spaces over `Γ : SerreGraph.{u, v}` has vertex spaces in `Type w` and
  edge spaces in `Type x`, matching `TauCeti.GraphOfGroups.{u, v, w, x}`; the total space lies in
  `Type (max u v w x)`. Results that consume Tau Ceti's Hurewicz theorem, stated for spaces in
  `Type`, consume AlgebraicTopology §8.3's all-universe form for the general statement.

## Layer 1: graphs of groups with arbitrary edge homomorphisms

The van Kampen theorem computes fundamental groups for arbitrary edge maps, so its algebraic side
must allow non-injective edge homomorphisms. This layer builds that generality on top of Tau
Ceti's injective `TauCeti.GraphOfGroups` and its presentation, which stay the carriers whenever
injectivity holds.

### 1.1 Pre-graphs of groups

*Needs:* Tau Ceti `TauCeti.SerreGraph`, `TauCeti.GraphOfGroups`, `MulEquiv.cast`.

Define `PreGraphOfGroups Γ`: the fields `vertexGroup`, `edgeGroup` (indexed by
`Γ.GeomEdge`), their group instances and `ω e : edgeGroup (Γ.toGeomEdge e) →* vertexGroup (Γ.tgt e)`,
with no injectivity field. Define `α e` exactly as `TauCeti.GraphOfGroups.α`, and prove the
reversal identities of `TauCeti.GraphOfGroups.α_rev_apply` and `TauCeti.GraphOfGroups.ω_rev_apply`
for pre-graphs of groups. Define:

- `ofGraphOfGroups : GraphOfGroups Γ → PreGraphOfGroups Γ`, forgetting injectivity, and its
  inverse on the pre-graphs of groups all of whose `ω e` are injective, which builds a
  `TauCeti.GraphOfGroups` from a proof of injectivity; the two composites are the identity.
- Morphisms `𝔸 → 𝔹` of pre-graphs of groups over the identity of `Γ`: homomorphisms
  `φ_v : A_v →* B_v` and `φ_e : A_e →* B_e` with `φ_{tgt e} ∘ ω_e = ω'_e ∘ φ_e` for every dart
  (hence the same for `α`), with identity and composition; isomorphisms are the morphisms with
  componentwise `MulEquiv`s.
- Twisted morphisms `𝔸 → 𝔹` over the identity of `Γ`, the morphisms with twisting elements of
  FreeGroupsAndLimitGroups §4.1 (`GraphOfGroups.Hom`) over the identity graph map and without
  injectivity: homomorphisms `φ_v : A_v →* B_v`, `φ_[e] : A_[e] →* B_[e]` and, for every dart `e`,
  an element `γ_e ∈ B_{tgt e}` with `φ_{tgt e}(ω_e c) = γ_e * ω'_e(φ_[e] c) * γ_e⁻¹`; hence
  `φ_{src e}(α_e c) = γ_{rev e} * α'_e(φ_[e] c) * γ_{rev e}⁻¹`. The composite of `(φ, γ)` and
  `(ψ, γ')` has twisting elements `ψ_{tgt e}(γ_e) * γ'_e`; every morphism is a twisted morphism
  with all `γ_e = 1`; a twisted isomorphism has `MulEquiv` components, its inverse having twisting
  elements `φ_{tgt e}⁻¹(γ_e)⁻¹`.
- The segment `segment f g` for arbitrary `f : C →* A`, `g : C →* B`, and the loop `L(f, g)` for
  arbitrary `f g : C →* G`, indexed as Tau Ceti's `GraphOfGroups.segment` and `GraphOfGroups.loop`
  (vertex `false` carries `A`, the dart `false` of the segment and the dart `((), true)` of the loop
  have `α = f` and `ω = g`), with `ofGraphOfGroups (GraphOfGroups.segment f g hf hg) = segment f g`
  and likewise for the loop.

**Checks.**

- For the segment `segment f g`, `α false = f`, `ω false = g`, `α true = g`, `ω true = f`: a
  definition that indexed `ω` by the source rather than the target would swap `f` and `g` on the
  dart `false`.

### 1.2 The fundamental group of a pre-graph of groups

*Needs:* §1.1; Tau Ceti `TauCeti.GraphOfGroups.π₁Tree` and its API; Mathlib `Monoid.Coprod`,
`Monoid.CoprodI`, `FreeGroup`, `Subgroup.normalClosure`.

Define `PreGraphOfGroups.π₁Tree 𝔸 T` for every set `T` of darts as the quotient of
`Monoid.Coprod (Monoid.CoprodI 𝔸.vertexGroup) (FreeGroup Γ.E)` by the normal closure of the
relators of `TauCeti.GraphOfGroups.π₁TreeRels`, with `π₁Tree.of T v : A_v →* π₁Tree 𝔸 T` and
`π₁Tree.edge T e`. Prove the API that Tau Ceti proves for `TauCeti.GraphOfGroups.π₁Tree`, with the
same statements (Tau Ceti's `TauCeti.GraphOfGroups.π₁Tree.mk_surjective` through
`TauCeti.GraphOfGroups.π₁Tree.homEquiv`): the quotient map is surjective and kills the relators,
`edge e * of (tgt e) (ω_e c) * (edge e)⁻¹ = of (src e) (α_e c)`, `edge (rev e) = (edge e)⁻¹`,
`edge e = 1` for `e ∈ T`, homomorphisms out of `π₁Tree 𝔸 T` agreeing on every `of v` and every
`edge e` are equal, and homomorphisms `π₁Tree 𝔸 T →* H` correspond to the families `(φ_v, h_e)`
with `h_e = 1` on `T`, `h_{rev e} = h_e⁻¹` and `h_e φ(ω_e c) h_e⁻¹ = φ(α_e c)`, the homomorphism
of a family (its lift) sending `of v a` to `φ_v a` and `edge e` to `h_e`. Add functoriality: a
morphism `F = (φ_v, φ_e) : 𝔸 → 𝔹` induces `𝔸.π₁Tree T →* 𝔹.π₁Tree T`, sending `of v a` to
`of v (φ_v a)` and `edge e` to `edge e`, compatibly with identities and composition, so that an
isomorphism induces a `MulEquiv`.

For a twisted morphism `F = (φ, γ)`, a spanning tree `T` and a vertex `v₀`, define the twisted map
`𝔸.π₁Tree T.darts →* 𝔹.π₁Tree T.darts` of `F` at `T` and `v₀` as the lift sending `of v a` to
`k_v * of v (φ_v a) * k_v⁻¹` and `edge e` to
`k_{src e} * of (src e) γ_{rev e} * edge e * of (tgt e) γ_e⁻¹ * k_{tgt e}⁻¹`, where `k_{v₀} = 1` and
`k_{tgt e} = k_{src e} * of (src e) γ_{rev e} * of (tgt e) γ_e⁻¹` along the darts of
`T.path v₀ v`; these choices send the tree darts to `1`. Prove that the twisted map of an
untwisted morphism is its induced map, that twisted maps are compatible with composition, and
that the twisted map of a twisted isomorphism is a `MulEquiv`.

For `𝔸 : TauCeti.GraphOfGroups Γ`, prove that there is an isomorphism
`𝔸.π₁Tree T ≃* (ofGraphOfGroups 𝔸).π₁Tree T` sending `of v a` to `of v a` and `edge e` to
`edge e`. It is the identity on the common presentation, so every result about
`TauCeti.GraphOfGroups.π₁Tree` (FreeGroupsAndLimitGroups Layer 4, Tau Ceti's one-edge
comparisons) transfers along it.

**Checks.**

- For the segment with vertex groups `ℤ`, `ℤ`, edge group `ℤ²` and the two coordinate projections
  `(a, b) ↦ a` and `(a, b) ↦ b`, `π₁Tree` relative to `{false, true}` is trivial; with both maps
  equal to `(a, b) ↦ a` it is `ℤ`. Both edge maps are non-injective, so neither group is the
  fundamental group of a `TauCeti.GraphOfGroups`; these are the fundamental groups of `S³` and of
  `S¹ × S²` glued from two solid tori (§§2.6, 6.2).
- `π₁Tree` relative to the empty set of darts of the segment with trivial groups is `ℤ`, not the
  trivial group: tree darts must be killed.

### 1.3 Degenerate cases

*Needs:* §1.2; Tau Ceti `TauCeti.GraphOfGroups.π₁Tree.vertexEquivOfIsEmpty` and
`TauCeti.GraphOfGroups.π₁Tree.equivFreeGroup` (their proofs, which use no injectivity).

Prove, for every pre-graph of groups over a connected `Γ` and spanning tree `T`:

- over a graph with one vertex and no darts, `π₁Tree 𝔸 T ≃* A_v` by `of`;
- when every vertex group is trivial, for any orientation `O` (`TauCeti.SerreGraph.IsOrientation`),
  `π₁Tree 𝔸 T.darts ≃* FreeGroup (O \ T.darts)` sending `edge e` to the generator `e` for
  `e ∈ O \ T.darts`;
- when every edge group is trivial, `π₁Tree 𝔸 T.darts` is the free product
  `Monoid.Coprod (Monoid.CoprodI A) (FreeGroup (O \ T.darts))`, by `of` and `edge`;
- when `Γ` is a tree and `T` is the set of all darts, `π₁Tree 𝔸 T` is generated by the images of
  the vertex groups.

**Checks.**

- The rose on `n` petals with trivial groups and empty tree gives the free group on the `n` darts
  of an orientation; counting both darts of each petal would give rank `2n`.

### 1.4 One-edge graphs: amalgams, HNN extensions and semidirect products

*Needs:* §§1.1–1.2; Tau Ceti `TauCeti.GraphOfGroups.π₁Tree.equivPushoutI` and
`TauCeti.GraphOfGroups.π₁Tree.equivHNNExtension`; Mathlib `Monoid.PushoutI`, `HNNExtension`,
`SemidirectProduct`, `zpowersHom`.

1. **Amalgams without injectivity.** For arbitrary `f : C →* A`, `g : C →* B` and nonempty `T`,
   there is an isomorphism `(segment f g).π₁Tree T ≃* Monoid.PushoutI (segmentMaps f g)`, the
   identity on `A` and `B` and killing both darts (`exists_segmentEquivPushoutI`).
   `Monoid.PushoutI` needs no injectivity, so
   this extends `TauCeti.GraphOfGroups.π₁Tree.equivPushoutI`, with which it agrees through §1.2.
   The injective case is FreeGroupsAndLimitGroups §4.5 (1), and is not restated here.
2. **HNN extensions.** For injective `f g : C →* G`, `L(f, g).π₁Tree ∅` is isomorphic to
   `HNNExtension G f.range g.range (MonoidHom.rangeEquivRange f g (MonoidHom.ker_eq_ker_of_injective hf hg))` by the composite of
   §1.2 and `TauCeti.GraphOfGroups.π₁Tree.equivHNNExtension`; the dart `((), true)` goes to `t⁻¹`.
   This is FreeGroupsAndLimitGroups §4.5 (2) transported along §1.2; only the transport is a
   target here.
   For non-injective `f` or `g` the group `L(f, g).π₁Tree ∅` is the generalized HNN group
   `⟨G, e | e g(c) e⁻¹ = f(c)⟩` and stays in this form.
3. **Semidirect products** (Hatcher, Example 1B.13). For an automorphism `ψ` of `G`, the loop with `C = G`, `α = id`,
   `ω = ψ` has `π₁Tree ∅ ≃* G ⋊[zpowersHom (MulAut G) ψ] Multiplicative ℤ`, sending `of () g` to
   `inl g` and the dart `((), true)` to `inr (ofAdd (-1))`: its relation `e ψ(c) e⁻¹ = c` says
   `e⁻¹ c e = ψ(c)`, and in the semidirect product `inr h * inl c * inr h⁻¹ = inl (ψ_h c)`.

**Checks.**

- With `G = ℤ = ⟨a⟩` and `ψ = −id`, the semidirect product is the Klein bottle group
  `⟨a, t | t a t⁻¹ = a⁻¹⟩`; with `ψ = id` it is `ℤ²`.
- The loop with `C = G = ℤ`, `f = id`, `g = ×2` gives `⟨a, e | e a² e⁻¹ = a⟩ ≅ BS(1, 2)`. In this
  group `e⁻¹ a² e = a⁴`, so also imposing `e⁻¹ a² e = a` would force `a³ = 1`; as `a` has infinite
  order in `BS(1, 2)`, the two orientations are distinguishable.

### 1.5 Presentations

*Needs:* §1.2; Mathlib `PresentedGroup`, `FreeGroup.lift`.

Let `𝔸` be a pre-graph of groups with presentations `A_v ≅ PresentedGroup R_v` on generators
`S_v`, a generating set `C_e ⊆ A_{[e]}` of every edge group, and for every dart `e` and `c ∈ C_e`
words `w_e(c)` and `w'_e(c)` in `S_{tgt e}` and `S_{src e}` representing `ω_e(c)` and `α_e(c)`.
Prove that `π₁Tree 𝔸 T` is isomorphic to the presented group on generators
`(Σ v, S_v) ⊕ Γ.E` with relators the relators of every `R_v`, `rev e · e` for every dart,
`e w_e(c) e⁻¹ w'_e(c)⁻¹` for every dart `e` and every `c ∈ C_e`, and `e` for `e ∈ T`; the
isomorphism sends a generator `s ∈ S_v` to `of v s` and `e` to `edge e`. Only generators of the
edge groups are needed, because the relation `e ω(c) e⁻¹ = α(c)` is multiplicative in `c`.

**Checks.**

- The segment `ℤ ← ℤ → ℤ` by `2` and `3`, with one generator for each group, gives the presentation
  `⟨x, y, e, ē | e x² e⁻¹ = y³, ē e, e, ē⟩ ≅ ⟨x, y | x² = y³⟩` after eliminating the tree darts.

## Layer 2: graphs of spaces and total spaces

### 2.1 Graphs of spaces

*Needs:* Tau Ceti `TauCeti.SerreGraph` with `GeomEdge`, `restrict`, `Hom`, `rose`, `segment`.

Define `GraphOfSpaces Γ`: `vertexSpace : Γ.V → Type w`, `edgeSpace : Γ.GeomEdge → Type x`, their
topologies, and `ω e : C(edgeSpace (Γ.toGeomEdge e), vertexSpace (Γ.tgt e))` for every dart.
Define `α e := ω (rev e)` read through the equalities `Γ.toGeomEdge_rev` and `Γ.tgt_rev`, the edge
identification `edgeCast e`, and prove the reversal identities: `α (rev e)` is `ω e` and
`ω (rev e)` is `α e`, read through these casts. Define:

- morphisms `𝕏 → 𝕐` of graphs of spaces over the identity of `Γ`: continuous maps `f_v`, `f_e`
  with `f_{tgt e} ∘ ω_e = ω'_e ∘ f_e` for every dart, with identity and composition;
- the restriction of `𝕏` to the subgraph `Γ.restrict S hS` on a reversal-closed set of darts;
- the graph of points over `Γ`, all spaces `PUnit`, whose total space is the geometric
  realization `|Γ|` of `Γ`, and the collapse morphism from `𝕏` to it;
- the one-edge examples: the segment of `f : C → A` and `g : C → B` (whose total space is the
  double mapping cylinder of `A ← C → B`) and the loop of `f, g : C → G` (the self-gluing of `G`
  along `f` and `g`).

### 2.2 The total space

*Needs:* §2.1; Mathlib `Quot`, `Sum`, `Sigma`, `unitInterval`; Tau Ceti `TauCeti.MappingCylinder`
for comparison.

Define `TotalSpace 𝕏` as the quotient of `(Σ v, X_v) ⊕ (Σ e : Γ.E, X_{[e]} × I)` by the relation
generated by `(p, 0)_e ∼ α_e(p)`, `(p, 1)_e ∼ ω_e(p)` and `(p, t)_e ∼ (edgeCast e p, σ t)_{rev e}`,
with the quotient topology (Leary–Stancu, §6.1, glue one cylinder for each edge of an oriented
graph; the two cylinders of a geometric edge here are identified by the third relation). Define
the continuous maps `vertexIncl v : C(X_v, TotalSpace 𝕏)` and
`cylinder e : C(X_{[e]} × I, TotalSpace 𝕏)` and prove the gluing identities
`cylinder e (p, 0) = vertexIncl (src e) (α e p)`, `cylinder e (p, 1) = vertexIncl (tgt e) (ω e p)`
and `cylinder (rev e) (edgeCast e p, σ t) = cylinder e (p, t)`. Prove:

- the map from the disjoint union is a quotient map, and two points of the disjoint union are
  identified exactly in the listed ways together with the equivalences they generate (by a normal
  form as in `TauCeti.MappingCylinder`);
- the universal property: maps `g_v : C(X_v, Z)` and `h_e : C(X_{[e]} × I, Z)` with
  `h_e(p, 0) = g_{src e}(α_e p)`, `h_e(p, 1) = g_{tgt e}(ω_e p)` and
  `h_{rev e}(edgeCast e p, σ t) = h_e(p, t)` are the restrictions along `vertexIncl` and
  `cylinder` of a unique continuous map out of the total space;
- a map `TotalSpace 𝕏 × I → Z` is continuous when its composites with `vertexIncl v × id` and
  `cylinder e × id` are, by `Topology.IsQuotientMap.continuous_lift_prod_right`;
- a morphism of graphs of spaces induces a continuous map of total spaces, compatibly with
  identities and composition;
- for the segment, the total space is the double mapping cylinder of `A ← C → B`, homeomorphic to
  the quotient of `TauCeti.MappingCylinder g` obtained by gluing the free end of the cylinder of
  `f` along its base.

**Checks.**

- The total space of the graph of points over the rose with `n` petals is the wedge of `n`
  circles, and that over `SerreGraph.segment` is homeomorphic to `I`.
- For the loop with `G = C = S¹`, `f = g = id`, the total space is the torus; with `g` complex
  conjugation it is the Klein bottle.

### 2.3 Point-set topology of the total space

*Needs:* §2.2.

Prove:

- every vertex inclusion `vertexIncl v` is a closed embedding;
- the cylinder of `e` restricted to `X_{[e]} × (0, 1)` is an open embedding, with image disjoint
  from every vertex space and from the open cylinders of darts other than `e` and `rev e`;
- the total space of `T₁` pieces is `T₁`, and the total space of Hausdorff pieces is Hausdorff.
  For `T₂`, separate two vertex points by open sets `A`, `B` of the vertex spaces and thicken them
  into the cylinders by `α_e⁻¹(A) × [0, 1/3)`; points of open cylinders are separated using the
  interval coordinate;
- the total space over a subgraph is a closed subspace of the total space;
- if all pieces are `T₁`, every compact subset of the total space lies in the image of the total
  space over a finite subgraph. Choosing one point in each of infinitely many open cylinders or
  vertex spaces met by a compact set gives an infinite closed discrete subset, because points of
  `T₁` pieces are closed and the edge maps are continuous;
- over a finite graph, compact pieces give a compact total space.

**Checks.**

- In the total space of the graph of points over `SerreGraph.rose ℕ` the midpoints of the petals
  form an infinite closed discrete set, so this wedge of countably many circles is not compact.
  The Hawaiian earring, a compact space with the same underlying set, has a different topology and
  is not a total space of this kind.

### 2.4 Connectivity and local properties

*Needs:* §§2.2–2.3; Mathlib `PathConnectedSpace`, `LocallyPathConnectedSpace`; Tau Ceti
`TauCeti.SemilocallySimplyConnectedSpace`.

Prove:

- if `Γ` is connected, every vertex space is path connected and every edge space is nonempty, the
  total space is path connected;
- locally path-connected pieces give a locally path-connected total space (the thickenings of
  path-connected open sets are path connected);
- locally path-connected and semilocally simply connected pieces give a semilocally simply
  connected total space (a loop in a thickening of an open set `A` of `X_v` deforms into `A`);
- the collapse map to `|Γ|` (§2.1) is surjective exactly when every vertex space and every edge
  space is nonempty, and its fibre over a vertex `v` is the image of `X_v`, path connected when
  `X_v` is.

**Checks.**

- The segment with one-point vertex spaces and empty edge space has a two-point total space, and
  the collapse map to `|Γ|`, homeomorphic to `I` by §2.2's Check, hits only the two end points:
  path-connected vertex spaces alone do not make the collapse map surjective.

### 2.5 Standard neighbourhoods

*Needs:* §§2.2–2.4.

For a vertex `v` define the open set `N_v` consisting of `X_v` and the collars
`cylinder e (X_{[e]} × [0, 1/3))` for the darts `e` with `src e = v`; for a geometric edge define
the open set `C_[e]`, the image of the open cylinder. Prove:

- `N_v` and `C_[e]` are open, the `N_v` are pairwise disjoint, the `C_[e]` are pairwise disjoint,
  and the family covers the total space;
- `N_v ∩ C_[e]` is the disjoint union of the open collars `cylinder e' (X_{[e]} × (0, 1/3))` of
  the darts `e'` of `[e]` starting at `v`, two of them when `e` is a loop at `v`;
- `N_v` strong deformation retracts onto `X_v` and `C_[e]` onto
  the middle section `cylinder e (X_{[e]} × {1/2})`, each collar onto its end;
- every triple intersection of distinct members of the family is empty.

These are the cover of §3.3 and the Mayer–Vietoris covers of §5.4.

**Checks.**

- For the loop at one vertex, a neighbourhood made of `X_v` and the collars `[0, 2/3)` of both darts
  would contain the whole cylinder and fail to retract onto `X_v` (it contains the loop crossing
  the edge); the `1/3` collars avoid this.

### 2.6 Homotopy invariance

*Needs:* §§2.2–2.3; AlgebraicTopology §4.5 (gluing comparison for pushouts along closed
cofibrations and for homotopic attaching maps); Tau Ceti
`TauCeti.HasHomotopyExtensionProperty.zero_one_prod_univ_union_univ_prod`.

Let `O` be an orientation of `Γ` (`TauCeti.SerreGraph.IsOrientation`: it contains exactly one of
`e` and `rev e` for every dart; one exists by choice). By the universal property of §2.2, the total
space is homeomorphic to the pushout of
`Σ_v X_v ← Σ_{e ∈ O} X_{[e]} × {0, 1} → Σ_{e ∈ O} X_{[e]} × I`, where the left map sends `(p, 0)`
to `α_e(p)` and `(p, 1)` to `ω_e(p)`. The right map is a closed cofibration: it is the disjoint
union of the inclusions `X_{[e]} × {0, 1} ⊆ X_{[e]} × I`, whose homotopy extension property is the
case `A = ∅` of `TauCeti.HasHomotopyExtensionProperty.zero_one_prod_univ_union_univ_prod`, and
product with `I` commutes with disjoint unions. Prove, for every graph `Γ` (no finiteness), by one
application of the gluing comparison to this pushout:

- a morphism of graphs of spaces whose components are all homotopy equivalences induces a
  homotopy equivalence of total spaces;
- replacing the edge maps `ω_e` by homotopic maps, compatibly with
  reversal, gives a homotopy equivalent total space, by an equivalence that is the identity on
  the vertex spaces.

**Checks.**

- Two solid tori glued along the boundary by isotopic homeomorphisms of the torus give homotopy
  equivalent spaces, while the identity and the coordinate swap (not homotopic) give `S¹ × S²` and
  `S³`.

## Layer 3: based graphs of spaces and the van Kampen theorem

### 3.1 Basings and the induced graph of groups

*Needs:* §2.1; Mathlib `FundamentalGroup.mapOfEq`, `FundamentalGroup.fundamentalGroupMulEquivOfPath`.

Define `GraphOfSpaces.Basing 𝕏` with fields `vertexPoint`, `edgePoint` (indexed by geometric
edges) and `connecting e : Path (vertexPoint (tgt e)) (ω e (edgePoint [e]))`. Define
`Basing.π₁Graph b : PreGraphOfGroups Γ` with vertex groups `π₁(X_v, x_v)`, edge groups
`π₁(X_[e], y_[e])` and
`ω e = (fundamentalGroupMulEquivOfPath (b.connecting e).symm).toMonoidHom.comp (mapOfEq (ω e) rfl)`.
Prove:

- a basing exists when every piece is nonempty and every vertex space is path connected;
- the boundary map `α e` of `b.π₁Graph` is `c ↦ β_{rev e} · α_e(c) · β_{rev e}⁻¹`;
- when every vertex space and every edge space is path connected, two basings `b`, `b'` with paths
  `δ_v` in `X_v` from `x_v` to `x'_v` and `λ_[e]` in `X_[e]` from `y_[e]` to `y'_[e]` give a
  twisted isomorphism from `b.π₁Graph` to `b'.π₁Graph` (§1.1): `φ_v` and `φ_[e]` are
  `fundamentalGroupMulEquivOfPath δ_v` and `fundamentalGroupMulEquivOfPath λ_[e]`, and the
  twisting element of a dart `e` is the class of the loop
  `β'_e · ω_e(λ_[e])⁻¹ · β_e⁻¹ · δ_{tgt e}` at `x'_{tgt e}`. When these loops are null-homotopic,
  for instance when `β'_e = δ_{tgt e}⁻¹ · β_e · ω_e(λ_[e])` for every dart, the twisting elements
  are trivial and the twisted isomorphism is an isomorphism of pre-graphs of groups (§1.1). In
  general no isomorphism of pre-graphs of groups exists (Checks);
- under the hypotheses of §3.3, for every spanning tree `T` and vertex `v₀`, the twisted map of
  this twisted isomorphism at `T` and `v₀` (§1.2) followed by the van Kampen isomorphism of `b'`
  (§3.3) equals the van Kampen isomorphism of `b` followed by the base-point change along
  `vertexIncl v₀ ∘ δ_{v₀}`;
- a morphism of graphs of spaces carrying one basing to another (points to points,
  connecting paths to connecting paths) induces a morphism of the pre-graphs of groups.

**Checks.**

- Take the loop graph with `X_v = S¹ ∨ S¹` (`π₁ = F(x, y)`), `X_e = S¹` (`π₁ = ⟨c⟩`) and both
  edge maps the inclusion of the `x`-circle, and two basings with the same points: in `b` all
  connecting paths are constant, in `b'` the path `β'_e` is the loop `y`. Then `b.π₁Graph` has
  `α = ω = (c ↦ x)`, and `b'.π₁Graph` has `α = (c ↦ x)` and `ω = (c ↦ y^{∓1} x y^{±1})`. An
  isomorphism `(φ_v, φ_e)` with `φ_e(c) = c^ε` would need `φ_v(x) = x^ε` (from the dart `rev e`)
  and `φ_v(x) = y^{∓1} x^ε y^{±1}` (from `e`), so `y` would commute with `x^ε` in `F₂`, which is
  false. The twisted isomorphism has the identity components and twisting element `y^{±1}` at `e`.

### 3.2 Crossing paths and the van Kampen homomorphism

*Needs:* §§3.1, 2.2; Tau Ceti `TauCeti.SerreGraph.SpanningTree.path`; the lift of §1.2.

Define the edge path `ẽ`, the crossing path `P_e` and the tree paths `τ_v` of the Conventions.
Prove that `P_{rev e}` is homotopic to `P_e.symm` and that `τ_{tgt e}` is homotopic to
`τ_{src e} · P_e` for `e ∈ T.darts`. Prove the cylinder relation: for `c ∈ π₁(X_[e], y_[e])`,
`P_e⁻¹ · α#(c) · P_e` is homotopic to `ω#(c)` in the total space, by the homotopy `c × I` in the
cylinder. Define the van Kampen homomorphism
`b.π₁Graph.π₁Tree T.darts →* π₁(TotalSpace 𝕏, x_{v₀})` as the lift (§1.2) with
`φ_v(g) = [τ_v · g · τ_v⁻¹]` and `h_e = [τ_{tgt e} · P_e⁻¹ · τ_{src e}⁻¹]`, and verify the three
families of relations from these homotopies.

### 3.3 The van Kampen theorem

*Needs:* §§3.2, 2.5; Tau Ceti `TauCeti.FundamentalGroupoid.glue`,
`TauCeti.FundamentalGroupoid.map_subtypeVal_comp_glue`, `TauCeti.FundamentalGroupoid.eq_glue`,
`CategoryTheory.SingleObj`.

**Theorem** (`exists_vanKampenEquiv`; Geoghegan, Proposition 6.2.2, for graphs of pointed CW complexes
with π₁-injective edge maps, and the Appendix to Section 6.2, which states its analogue for
arbitrary edge maps; Hatcher, Examples 1B.12 and 1B.13, for one edge). Let `Γ` be connected, let every vertex space and every edge space
be path connected, let `b` be a basing, `T` a spanning tree and `v₀` a vertex. Then the van Kampen
homomorphism is bijective, giving the van Kampen isomorphism
`b.π₁Graph.π₁Tree T.darts ≃* π₁(TotalSpace 𝕏, vertexIncl v₀ x_{v₀})`. On `of v₀ g` it is
`FundamentalGroup.map (vertexIncl v₀) x_{v₀} g`, on `of v g` for another vertex `v` it is the
class of `τ_v · g · τ_v⁻¹`, and on `edge e` it is the class of `τ_{tgt e} · P_e⁻¹ · τ_{src e}⁻¹`
(Conventions); `exists_vanKampenEquiv` states the isomorphism with its value on the base vertex
group. No injectivity, finiteness or separation hypothesis is made. Path-connectedness of the edge
spaces is needed: an edge space with two path components contributes two generators (§3.5).

Route: construct the inverse as a functor from the fundamental groupoid of the total space to
`SingleObj (π₁Tree)` with `TauCeti.FundamentalGroupoid.glue` on the cover of §2.5, which needs no
connectedness of members or intersections. On `N_v`, compose the deformation retraction with the
functor that sends a path class `p` in `X_v` from `a` to `b` to `of v (κ_a · p · κ_b⁻¹)`, for
chosen paths `κ` in `X_v` from `x_v`, choosing `κ_{ω_e(q)} = β_e · ω_e(λ_q)` for collar points,
where `λ_q` is a chosen path in `X_[e]` from `y_[e]` to `q`. On `C_[e]`, use
`g_a · of (tgt e) (ω#(λ_a · p · λ_b⁻¹)) · g_b⁻¹` with `g_a = 1` on the half `t > 1/2` and
`g_a = edge e` on the half `t ≤ 1/2`; conjugating a functor into a one-object groupoid by an
arbitrary function to the group is again a functor, and the relation `e ω(c) e⁻¹ = α(c)` makes it
agree with the functor of `N_{src e}` on the `α`-collar. The two composites are the identity: on
generators of `π₁Tree` by computation, and on the fundamental groupoid by
`TauCeti.FundamentalGroupoid.eq_glue`.

**Checks.**

- The circle as the graph of points over the rose with one petal has `π₁ = π₁Tree ∅ = ℤ` (§1.3),
  the generator `((), true)` going to the loop crossing the petal backwards.
- `BS(1, 2)`: the loop with `X_v = X_e = S¹`, `α = id`, `ω = z ↦ z²` and constant connecting
  paths has `π₁` of the total space `≅ ⟨a, e | e a² e⁻¹ = a⟩`, under which `e` is the class of
  the backwards crossing loop. Sending `e` to the forward crossing loop does not define a
  homomorphism from `π₁Tree`, by §1.4's check.
- The torus and Klein bottle of §2.2 have fundamental groups `ℤ²` and
  `⟨a, t | t a t⁻¹ = a⁻¹⟩`, by §1.4.
- `S¹ ∨ S¹` as the graph of points over the rose with two petals gives `F₂`; as the segment with
  vertex spaces `S¹`, `S¹` and a point edge it gives `ℤ ∗ ℤ`, by §1.4 (1) (Hatcher, Example 1B.10,
  obtains the same free product from a star whose central vertex group is trivial).

### 3.4 Naturality and independence of choices

*Needs:* §3.3.

Prove:

- for a morphism of based graphs of spaces (§3.1), the square formed by the van Kampen
  isomorphisms, the induced map on `π₁Tree` (§1.2) and `FundamentalGroup.map` of the induced map of
  total spaces (§2.2) commutes;
- for spanning trees `T`, `T'` the composite of one van Kampen isomorphism with the inverse of the
  other is an isomorphism `π₁Tree T.darts ≃* π₁Tree T'.darts` carrying the image of each vertex
  group onto a conjugate of the image of the same vertex group; hence the groups `π₁Tree` of a
  pre-graph of groups for different spanning trees are isomorphic whenever the pre-graph is
  realized, which §4.2 makes always. For injective edge
  maps this independence is FreeGroupsAndLimitGroups §4.4, which this item does not restate; the
  target is the compatibility with the van Kampen isomorphisms and the non-injective case;
- change of base vertex is conjugation by the tree path.

### 3.5 Splitting disconnected pieces

*Needs:* §§2.2, 3.3; Mathlib `ZerothHomotopy`.

Prove:

- splitting the edges: when every edge space is locally path connected, the graph of spaces over
  the graph whose geometric edges are the pairs of a geometric edge and a path component of its
  edge space, with those components as edge spaces, has homeomorphic total space (path components
  of a locally path-connected space are clopen, so the edge space is their topological disjoint
  union);
- splitting the vertices: when every vertex space is locally path connected and every edge space
  is path connected (for instance after splitting the edges), the graph of spaces whose vertices
  are the pairs of a vertex and a path component of its space has homeomorphic total space; path
  connectedness of the edge spaces gives every dart a single terminal component.

With these, §3.3 computes the fundamental group of every total space of locally path-connected
pieces over any graph, one component at a time.

**Checks.**

- The segment with point vertex spaces and the two-point edge space `S⁰` has total space `S¹`; after
  splitting the edges it is the graph with two vertices and two parallel geometric edges, with
  `π₁ = ℤ`. The unsplit segment has trivial `π₁Tree`, so path-connectedness of the edge spaces
  cannot be dropped from §3.3.

## Layer 4: realization by graphs of classifying spaces

### 4.1 The classifying realization

*Needs:* §§1.1, 3.1; Tau Ceti `TauCeti.classifyingSpace`, `TauCeti.classifyingSpaceBasepoint`,
`MonoidHom.classifyingSpaceMap`, `MonoidHom.classifyingSpaceMap_basepoint`,
`MonoidHom.classifyingSpaceMap_comp`.

For a pre-graph of groups `𝔸` define `PreGraphOfGroups.classifyingGraph 𝔸`, with vertex spaces
`classifyingSpace A_v`, edge spaces `classifyingSpace A_[e]` and edge maps
`(ω e).classifyingSpaceMap`, and `classifyingBasing 𝔸`, with the Milnor base points and the
constant connecting paths given by `classifyingSpaceMap_basepoint`. A morphism of pre-graphs of
groups induces a morphism of classifying graphs, functorially, by `classifyingSpaceMap_comp`.

### 4.2 Every graph of groups is a fundamental group

*Needs:* §§4.1, 3.3; Tau Ceti `TauCeti.classifyingSpaceFundamentalGroupMulEquiv`,
`MonoidHom.classifyingSpaceFundamentalGroupMulEquiv_mapOfEq`,
`TauCeti.isEilenbergMacLaneSpaceOne_classifyingSpace`.

Leary–Stancu, §6.1, define the fundamental group of a graph of groups with injective edge maps as
that of the total space of a graph of classifying spaces; this section identifies it with the
presentation `π₁Tree` for arbitrary edge homomorphisms. Prove that `(classifyingBasing 𝔸).π₁Graph`
is isomorphic to `𝔸` as a pre-graph of groups (§1.1), by `classifyingSpaceFundamentalGroupMulEquiv`
on every vertex and edge group; compatibility with
the edge maps is `classifyingSpaceFundamentalGroupMulEquiv_mapOfEq`, the connecting paths being
constant. With §3.3 this gives an isomorphism
`𝔸.π₁Tree T.darts ≃* π₁(TotalSpace (classifyingGraph 𝔸), ·)` for every connected `Γ`, with no
injectivity hypothesis (`exists_classifyingRealizationEquiv`, with its value on the base vertex
group). Corollary: for every pre-graph of groups over a connected graph, `π₁Tree` does not depend
on the spanning tree up to isomorphism (§3.4).

**Checks.**

- For the segment `ℤ ← 1 → ℤ` the classifying realization is homotopy equivalent to `S¹ ∨ S¹` and
  `π₁ = F₂`.
- For the loop of §1.4's `BS(1, 2)` check, the realization has `π₁ = BS(1, 2)`.

## Layer 5: injectivity, coverings and asphericity

### 5.1 Injectivity of vertex and edge groups

*Needs:* §§3.3, 1.2; FreeGroupsAndLimitGroups §§4.2–4.3; Tau Ceti
`TauCeti.GraphOfGroups.π₁Tree.of_injective_segment`, `TauCeti.GraphOfGroups.π₁Tree.of_injective_loop`,
`TauCeti.IsIncompressible`.

Let the hypotheses of §3.3 hold and let every edge map be injective on fundamental groups
(Hatcher, Theorem 1B.11, second assertion, proves the case of CW `K(G, 1)` pieces; Leary–Stancu,
Corollary 24, the case of classifying-space pieces). Then `b.π₁Graph` is the image of a
`TauCeti.GraphOfGroups` (§1.1; the base-point changes are isomorphisms). Prove:

- for a `TauCeti.GraphOfGroups` over a connected graph and a spanning tree `T`, every
  `TauCeti.GraphOfGroups.π₁Tree.of T.darts v` is injective, by FreeGroupsAndLimitGroups §4.3
  transported along its §4.2 comparison (its proposed `GraphOfGroups.π₁Equiv`); for one-edge
  graphs this is Tau Ceti's `of_injective_segment` and `of_injective_loop`;
- `injective_map_vertexIncl`: every `FundamentalGroup.map (vertexIncl v) x_v` is injective;
- `injective_map_cylinder`: the inclusion of every edge space as any section `X_[e] × {t}` of its
  cylinder is injective on fundamental groups;
- every vertex inclusion is `TauCeti.IsIncompressible` (it is a closed embedding by §2.3, and
  injectivity at every base point follows by base-point change).

**Checks.**

- Two solid tori glued along the boundary: the edge maps `ℤ² → ℤ` are not injective and the vertex
  group `ℤ` does not embed in `π₁(S³) = 1`; injectivity of the edge maps is needed.

### 5.2 Coverings of total spaces are total spaces

*Needs:* §§2.2–2.5; Mathlib `IsCoveringMap`; Tau Ceti covering-space theory
(`TauCeti/AlgebraicTopology/UniversalCover`, `TauCeti/Topology/Covering`).

Let all pieces be locally path connected and `p : E → TotalSpace 𝕏` a covering map. Define the
pulled-back graph `Γ_p`, whose vertices are the pairs of a vertex `v` and a path component of
`p⁻¹(vertexIncl v (X_v))` and whose darts are the pairs of a dart `e` and a path component of the
preimage of the middle section of the cylinder of `e`, with source given by sliding to the `α`-end;
and the graph of spaces `𝕏_p` over `Γ_p`, whose pieces are those components, each a covering of the
corresponding piece of `𝕏`, with edge maps the lifts of the cylinder flow. Prove that `E` is
homeomorphic to `TotalSpace 𝕏_p` over `TotalSpace 𝕏` (Leary–Stancu, the proof of Proposition 21, for
connected coverings of a graph of classifying spaces with injective edge maps). Route: the preimage
of an open cylinder is a covering of `X_[e] × (0, 1)`, hence the product of a covering of `X_[e]`
with `(0, 1)`, by homotopy lifting along the interval coordinate.

### 5.3 The universal cover as a tree of spaces

*Needs:* §§5.1–5.2, 2.4, 3.3; Tau Ceti `TauCeti.UniversalCover`, `TauCeti.UniversalCover.isCoveringMap`
and its deck action; FreeGroupsAndLimitGroups §§4.6–4.7.

Let the hypotheses of §3.3 hold and all pieces be locally path connected and semilocally simply
connected; by §2.4 the total space then has a universal cover `X̃`. Prove:

- the pulled-back graph `Γ̃` of `X̃` (§5.2) is a tree: it is connected because `X̃` is path
  connected, and acyclic because the collapse to `|Γ̃|` is surjective on fundamental groups
  (§§1.3, 3.3) and `X̃` is simply connected;
- the vertex pieces of `X̃` over `v` are the coverings of `X_v` belonging to the kernel of
  `π₁(X_v) → π₁(TotalSpace 𝕏)`, and likewise for edge pieces; when the edge maps are π₁-injective
  they are universal covers (§5.1);
- when the edge maps are π₁-injective, `Γ̃` is isomorphic, equivariantly for the deck action and
  the action of `π₁` on its Bass–Serre tree, to
  FreeGroupsAndLimitGroups's proposed `GraphOfGroups.bassSerreTree` of `b.π₁Graph` (its §4.7;
  Serre, Chapter I, §5.3, Theorem 12, restated as Kwon, Theorem 2.4; for CW pieces, Hatcher,
  Section 1.B, the paragraph after the proof of Theorem 1B.11, p. 95, and Geoghegan, Section 6.2,
  the discussion before Example 6.2.10, p. 156), through the van Kampen isomorphism of §3.3; the
  vertex over `p A_v` is the component containing the lift of `τ_v` along `p`. Tau Ceti's deck
  group is the opposite of the fundamental group
  (`TauCeti.UniversalCover.smul_mk`: `g` acts by prepending `g⁻¹`), and the isomorphism is stated
  with that action.

**Checks.**

- For the torus as the loop graph of spaces `(S¹, id, id)`, `Γ̃` is the line, with vertex pieces
  the lines over the vertex circle; for `S¹ ∨ S¹` as the segment with point edge, `Γ̃` is the
  bipartite tree of FreeGroupsAndLimitGroups §4.7's free-product check, every vertex of infinite
  degree.

### 5.4 Asphericity

*Needs:* §§5.1–5.3, 2.3; Tau Ceti `IsCoveringMap.subsingleton_homotopyGroup_of_isAspherical`,
`IsCoveringMap.isAspherical_of_subsingleton_homotopyGroup`,
`ContinuousMap.IsWeakHomotopyEquivalence.isIso_singularHomologyMap`, `TopCat.mayerVietorisδ`,
`TopCat.mayerVietoris_exact₁`–`₃`, `TauCeti.isColimitMapCoconeSingularHomology`,
`HomotopyGroup.bijective_hurewicz`; AlgebraicTopology §8.3 for all universes.

**Theorem** (`isAspherical_totalSpace`; Hatcher, Theorem 1B.11, first assertion, p. 92, proves
the case of CW `K(G, 1)` pieces; Leary–Stancu, Theorem 22, the case of classifying-space pieces).
Let `Γ` be connected, all pieces `T₁`, locally path connected and semilocally simply connected,
every vertex space and every edge space aspherical, and every edge map injective on fundamental
groups. Then the total space is aspherical at every point; with §3.3 it is a
`K(π₁(b.π₁Graph, T), 1)`.

Route (Hatcher's proof of Theorem 1B.11 and Leary–Stancu's proof of their Theorem 22 run
through the same tree of spaces; the Mayer–Vietoris argument below, which needs no CW structure,
is this roadmap's route to the statement in this generality): by §5.3 the
universal cover `X̃` is the total space of a graph of spaces over a tree whose
pieces are simply connected coverings of aspherical spaces, hence have all homotopy groups trivial
(`subsingleton_homotopyGroup_of_isAspherical`) and the integral homology of a point (weak
equivalence to a point). For a finite subtree, the total space is acyclic by induction on edges,
using Mayer–Vietoris for the open thickenings of §2.5, whose intersection deformation retracts
onto an edge piece. Every compact set lies over a finite subtree (§2.3), so the singular homology
of `X̃` is the colimit over finite subtrees (`isColimitMapCoconeSingularHomology`) and vanishes in
positive degrees. A simply connected space with the integral homology of a point has trivial
homotopy groups by the Hurewicz theorem, and asphericity descends along the covering
(`isAspherical_of_subsingleton_homotopyGroup`).

Corollaries: `isAspherical_classifyingGraph` (the classifying realization of a
`TauCeti.GraphOfGroups` is aspherical, Tau Ceti's Milnor model being Hausdorff, locally path
connected and semilocally simply connected by its instances); aspherical models of amalgams
`A ∗_C B` and HNN extensions over injective maps from aspherical models of `A`, `B`, `C`.

**Checks.**

- The torus and Klein bottle of §2.2 are aspherical.
- Two solid tori glued to `S³`: pieces aspherical, edge maps not injective, total space not
  aspherical (`π₃(S³) = ℤ`); injectivity is needed.
- `S² ∨ S¹` as the segment with vertex spaces `S²` and `S¹` and a point edge: injective edge maps,
  but `S²` is not aspherical, and `π₂ ≠ 0`.

## Layer 6: applications

### 6.1 Splitting along a bicollared subspace

*Needs:* §§2.2, 3.3, 3.5, 5.1; Tau Ceti `TauCeti.IsBicollar`,
`TauCeti.IsBicollar.range_diff_range_eq_union`, `TauCeti.IsBicollar.disjoint_image_Ioi_Iio`;
Mathlib `ZerothHomotopy`, `ContinuousMap.HomotopyEquiv`.

Let `f : N → M` have a bicollar `b : N × ℝ → M` (`TauCeti.IsBicollar f b`), with `M` and `N`
locally path connected and `b '' (univ ×ˢ Icc (-1) 1)` closed in `M` (automatic when `N` is compact
and `M` Hausdorff; prove this as well). Define:

- the dual graph of `b`: vertices the path components of `M \ range f`; darts the pairs `(c, s)`
  of a path component `c` of `N` and `s : Bool`, `rev` flipping `s`; the dart `(c, true)` runs from
  the component containing `b (x, -1)` to the component containing `b (x, 1)` for any `x ∈ c`
  (well defined because `c` is path connected and `b` misses `range f` off the zero slice);
- the dual graph of spaces of `b`, over the dual graph: vertex spaces those components, edge
  spaces the components of `N`, edge maps the push-offs `x ↦ b (x, 1)` for `(c, true)` and
  `x ↦ b (x, -1)` for `(c, false)`;
- a homotopy equivalence (`ContinuousMap.HomotopyEquiv`) between `M` and the total space of the
  dual graph of spaces. The map from the total space is the inclusion on vertex spaces and
  `(x, t) ↦ b (x, 2t − 1)` on the cylinder of `(c, true)`; the inverse sends `b (x, s)`,
  `|s| ≤ 1`, to `(x, (s + 1)/2)` and is the identity elsewhere, continuous by the closedness
  hypothesis and local path connectedness. One composite is the identity of `M`; the other is
  homotopic to the identity by sliding along the collar coordinate.

Corollaries, for path-connected `M` (so that the dual graph is connected) and with any basing:
`π₁(M)` is isomorphic to `π₁Tree` of the based dual graph of groups (§3.3); when every component
of `N` is π₁-injective in its adjacent complementary components, every complementary component
and every component of `N` is π₁-injective in `M` (§5.1); when `N` is path connected:

- *separating* (two vertices): `π₁(M) ≃* Monoid.PushoutI` of `π₁(N) → π₁(M₋)` and
  `π₁(N) → π₁(M₊)` (§1.4 (1)), with no injectivity hypothesis;
- *nonseparating* (one vertex): `π₁(M) ≃*` the generalized HNN group of §1.4 (2), and
  `HNNExtension` when both push-offs are π₁-injective.

**Checks.**

- The unit circle in `ℝ²` with its radial bicollar separates the open disc from the exterior,
  whose fundamental group is `ℤ`, the circle mapping isomorphically onto it. The amalgam is
  `1 ∗_ℤ ℤ = 1`, as it must be; the edge map into the disc side is not injective.
- A meridian circle of the torus is nonseparating, with both push-offs into the annulus inducing
  the identity of `ℤ`: `π₁ = ℤ ⋊ ℤ = ℤ²`.
- A non-two-sided curve such as the core of the Möbius band has no bicollar, and the theorem does
  not apply to it.
- For `M` the disjoint union of a torus and a point, and `N` a meridian circle of the torus, the
  dual graph has two vertices (the annulus and the point) and one loop at the annulus, so it is
  not connected although `N` is connected; `π₁` at a point of the torus is the HNN group `ℤ²`, not
  the amalgam `ℤ ∗_ℤ ℤ = ℤ` of the separating case. Path-connectedness of `M` cannot be dropped
  from the corollaries.

### 6.2 Gluing along collared boundary pieces

*Needs:* §6.1 (its closedness hypothesis); §§2.2, 3.3 and 1.4 (2) for the self-gluing; Tau Ceti
`TauCeti.IsCollar`; AlgebraicTopology §1.4 (Tau Ceti's `TauCeti.vanKampenQuotientEquiv`).

For spaces `M`, `P`, a space `B` with maps `i : B → M` and `j : B → P` collared by `c_M`, `c_P`
(`TauCeti.IsCollar`: open embeddings of `B × [0, 1)` with zero slices `i` and `j`), define the
glued space `glueAlong i j` as the quotient of `M ⊕ P` by `i x ∼ j x`, and prove that the seam
`B → glueAlong i j` is bicollared when the images `c_M '' (univ ×ˢ [0, 1/2])` and
`c_P '' (univ ×ˢ [0, 1/2])` are closed, with the closedness hypothesis of §6.1. For a space `W`
with collared maps `i₀ : B → W`, `i₁ : B → W` whose collars `c₀`, `c₁` have disjoint images,
define the self-gluing `selfGlue i₀ i₁` as the quotient by `i₀ x ∼ i₁ x`, with the same conclusion
when `c₀ '' (univ ×ˢ [0, 1/2])` and `c₁ '' (univ ×ˢ [0, 1/2])` are closed. Prove, for
path-connected `B` and pieces:

- `π₁(glueAlong i j) ≃* Monoid.PushoutI` of the maps induced by `i` and `j`, with no injectivity
  and no closedness hypothesis (Hatcher, Example 1B.12, for injective maps). Route: the sets
  `M ∪ c_P(B × [0, 1))` and `P ∪ c_M(B × [0, 1))` are open in `glueAlong i j`, deformation retract
  onto `M` and `P` by `c(x, s) ↦ c(x, (1 − t)s)` (continuous on the quotient because `I` is
  locally compact), and meet in a copy of `B × (−1, 1)`; the two-open van Kampen theorem of
  AlgebraicTopology §1.4 (`TauCeti.vanKampenQuotientEquiv`) then gives the pushout;
- `π₁(selfGlue i₀ i₁)` is the generalized HNN group of `i₀`, `i₁`, and `HNNExtension` when both
  are π₁-injective, with the stable letter oriented by §1.4 (2) (Hatcher, Example 1B.13), when
  `c₀ '' (univ ×ˢ [0, 1/2])` and `c₁ '' (univ ×ˢ [0, 1/2])` are closed. Route: stretching the
  collars gives a homotopy equivalence between `selfGlue i₀ i₁` and the total space of the loop
  graph of spaces with vertex space `W`, edge space `B`, `α = i₀` and `ω = i₁` (§2.1); its inverse
  is the identity off the half-collars and is continuous because their complement is open, which
  is where the closedness is used. §3.3 and §1.4 (2) then compute the fundamental group;
- for any space `X` with a homeomorphism `glueAlong i j ≃ₜ X` (a manifold glued along boundary
  components, whose underlying space is this quotient), the same amalgam formula transported along
  `FundamentalGroup.homeomorphMulEquiv`.

**Checks.**

- Two solid tori `D² × S¹`, collared along their boundary tori, glued by the identity of
  `S¹ × S¹` (giving `S² × S¹`) and by the coordinate swap (giving `S³`) have `π₁ = ℤ` and `1`, by
  §1.2's check.
- Two once-punctured tori glued along their boundary circles give the closed surface of genus two
  with `π₁ = F(a, b) ∗_ℤ F(c, d) = ⟨a, b, c, d | [a, b][c, d]⟩`, the boundary circle mapping to the
  commutators (Hatcher, Example 1B.14).
- The self-gluing of `S¹ × [0, 1]` along its two ends by the identity gives the torus and
  `π₁ = ℤ²`.

### 6.3 Mapping tori

*Needs:* §§2.2, 3.3, 1.4; Tau Ceti `TauCeti.MappingTorus`, `TauCeti.MappingTorus.mk`,
`TauCeti.MappingTorus.mk_apply_add_one`, `TauCeti.MappingTorus.incl`,
`FundamentalGroup.homeomorphMulEquiv`.

For `φ : F ≃ₜ F` prove that `MappingTorus φ` is homeomorphic to the total space of the loop graph
of spaces with vertex space `F`, edge space `F`, `α = id`, `ω = φ`, by a homeomorphism sending
`incl φ x` to `vertexIncl () x` and the cylinder point `(x, t)` to `mk φ x (−t)` (so that
`(x, 1) ↦ mk φ x (−1) = incl φ (φ x)` by `mk_apply_add_one`). For path-connected `F`, a point `x₀`
and a path `η` from `φ x₀` to `x₀`, define `monodromyAut φ x₀ η`, the composite of
`FundamentalGroup.homeomorphMulEquiv φ x₀` with `fundamentalGroupMulEquivOfPath η`, and prove that
there is an isomorphism

`π₁(MappingTorus φ, incl φ x₀) ≃* π₁(F, x₀) ⋊[zpowersHom _ (monodromyAut φ x₀ η)] Multiplicative ℤ`

sending `FundamentalGroup.map (incl φ) x₀ g` to `inl g`, and `inr (ofAdd 1)` to the class of the
loop `ℓ_η` that runs `t ↦ mk φ x₀ (−t)` from `incl φ x₀` to `incl φ (φ x₀)` and returns along
`incl φ ∘ η` (`exists_mappingTorusFundamentalGroupEquiv`, with the first property). Route: §3.3
for the loop with the basing `x₀`, `y = x₀`, connecting path `η.symm` at the `ω`-end and the
constant path at the `α`-end, then §1.4 (3) (Hatcher, Example 1B.13, the case `ϕ = 1`; Section
1.2, Exercise 11, for presentations of `π₁` of mapping tori). Prove naturality for maps of mapping
tori `TauCeti.MappingTorus.map` along semiconjugacies.

**Checks.**

- `F = S¹`, `φ = id`: the torus, `π₁ = ℤ ⋊ ℤ = ℤ²`; `φ` complex conjugation: the Klein bottle,
  the generator acting by inversion.
- `F = T²`, `φ` the linear homeomorphism of a matrix `A ∈ GL₂(ℤ)`, `x₀ = 0`, `η` constant:
  `π₁ = ℤ² ⋊_A ℤ`, whose abelianization is `ℤ ⊕ coker(A − 1)`; for `A = [[2, 1], [1, 1]]`,
  `det(A − 1) = −1` and the abelianization is `ℤ`, for `A = −1` it is `ℤ ⊕ (ℤ/2)²`.

### 6.4 Presentations from a graph of spaces

*Needs:* §§1.5, 3.3.

Prove that, under the hypotheses of §3.3, given presentations of the vertex
groups `π₁(X_v, x_v)`, generating sets of the edge groups and words for their images, `π₁` of the
total space is isomorphic to the presented group of §1.5, the generator `e` going to the backward
crossing loop of the Conventions (Leary–Stancu, §6.2, read such presentations off a CW model for
rose- and star-shaped graphs of classifying spaces with injective edge maps).

**Checks.**

- The genus-two surface of §6.2 and the trefoil-type group `⟨x, y | x² = y³⟩` (two solid tori glued
  along an annulus winding twice and three times around their cores) come out with the expected
  presentations.

## Downstream consumers

- The GraphManifolds roadmap computes the fundamental group of a graph manifold
  as the fundamental group of a graph of groups (its §4.5) by §3.3, with the injectivity of the
  pieces' groups from §5.1.
- The TanglesLongKnotsAndSatellites roadmap computes tangle-exterior, torus-knot,
  cable-space and satellite groups as amalgams and generalized HNN groups by §6.2, splits iterated
  satellites by §6.1, and takes injectivity of the factors from §5.1.
- The SurfaceBundlesAndMappingClassGroupsOfSpheres roadmap builds bundles over a
  finite Serre graph (its §6.1) over the realization `|Γ|`, the total space of the graph of points
  over `Γ` (§§2.1–2.2), using its fundamental group (§3.3) and its asphericity (§5.4); it builds
  bundles over graphs as total
  spaces of graphs of spaces (§2.1) and takes the fundamental groups of mapping tori and torus
  bundles from §6.3.
- The FourDimensionalTorusSurgery roadmap computes the effect of torus surgery on
  `π₁` by §§6.1–6.2.
- For the FourManifolds roadmap, whose classification concerns closed simply connected
  four-manifolds, §6.2 shows that two simply connected pieces glued along a path-connected
  collared piece give a simply connected space.
- For the GeometricTopology roadmap, §6.2 computes the fundamental group of its smooth gluing of
  two connected manifolds along a connected boundary (its §1.3), whose underlying space is the
  quotient `glueAlong`, and §6.1 that of a handlebody (its Layer 9.1) cut along a disc system.
- GeometricTopology's Haken and JSJ sections can cite §§6.1 and 5.1 for splittings along
  incompressible surfaces.

## Scope and ownership

This roadmap owns: pre-graphs of groups, their twisted morphisms over the identity graph map and
their presentation `π₁Tree` with arbitrary edge homomorphisms, the comparison with Tau Ceti's `GraphOfGroups.π₁Tree`, the non-injective one-edge
comparisons and the semidirect-product case (Layer 1); graphs of spaces, total spaces and their
point-set, connectivity, local and homotopy-invariance properties (Layer 2); the based van Kampen
theorem for graphs of spaces with its naturality and component splitting (Layer 3); the
classifying realization (Layer 4); π₁-injectivity of pieces, coverings of total spaces, the
universal cover as a tree of spaces over the Bass–Serre tree, and asphericity (Layer 5); bicollared
splittings, topological gluing along collared pieces, fundamental groups of mapping tori and
presentations (Layer 6).

It does not own: graphs of groups with injective edge maps, their path model, normal forms,
change of tree for `TauCeti.GraphOfGroups` (FreeGroupsAndLimitGroups §4.4), the identification of
injective one-edge graphs of groups with `Monoid.PushoutI` and `HNNExtension`
(FreeGroupsAndLimitGroups §4.5), Bass–Serre trees and the structure theorem
(FreeGroupsAndLimitGroups Layer 4); the two-open van Kampen pushout (AlgebraicTopology §1.4); the groupoid van Kampen theorem for open covers, Mayer–Vietoris,
the Hurewicz theorem and the gluing comparison for pushouts along cofibrations (AlgebraicTopology
Layers 1, 3, 4, 8, and their Tau Ceti implementations); classifying spaces and maps into aspherical
spaces (ClassifyingSpaces and Tau Ceti's Milnor model); smooth structures on glued manifolds,
collars and handle attachment (GeometricTopology Layer 1); covering-space theory (Tau Ceti's
universal cover). CW structures on total spaces, complexes of groups over higher-dimensional
complexes (Haefliger), and homotopy colimits over general diagrams are outside this roadmap.

Suggested home: `TauCeti/AlgebraicTopology/GraphOfSpaces/` for Layers 2–6 and
`TauCeti/GroupTheory/GraphOfGroups/Pre.lean` for Layer 1. [Suggested.lean](Suggested.lean) states
the headline theorems and the definitions they need. It states each isomorphism of this roadmap
as an existence theorem carrying the isomorphism's characterizing values (the gluing isomorphisms
of §6.2 as `exists_fundamentalGroupGlueAlongEquiv` and `exists_fundamentalGroupSelfGlueEquiv`), and
it omits §6.1, whose carrier, the dual graph of a bicollared map, has no construction short enough
to state there.

## Exact supplier contracts

### From Mathlib

- `FundamentalGroup`, `FundamentalGroup.mul_def` (`p * q` runs `q` first),
  `FundamentalGroup.map`, `FundamentalGroup.mapOfEq`,
  `FundamentalGroup.fundamentalGroupMulEquivOfPath` (`γ ↦ p⁻¹ · γ · p`): the based fundamental group
  and its functoriality, used throughout Layers 3–6.
- `Path`, `Path.cast`, `Path.symm`, `Path.trans`: paths, used for basings and crossing paths.
- `Monoid.Coprod`, `Monoid.CoprodI`, `FreeGroup`, `Subgroup.normalClosure`, `QuotientGroup.mk'`:
  the presentation of §1.2. `PresentedGroup`: §1.5.
- `Monoid.PushoutI`: amalgamated products of arbitrary homomorphisms, §1.4 (1), §§6.1–6.2.
- `HNNExtension`: §1.4 (2), §§6.1–6.2.
- `SemidirectProduct`, `zpowersHom`, `Multiplicative`: §1.4 (3), §6.3.
- `unitInterval`, `unitInterval.symm`, `Quot`, `Sum`, `Sigma` topologies,
  `Topology.IsQuotientMap.continuous_lift_prod_right`: total spaces and homotopies on them, Layer 2.
- `PathConnectedSpace`, `LocallyPathConnectedSpace`, `ZerothHomotopy`, `T1Space`, `T2Space`,
  `IsCompact`: §§2.3–2.4, 3.5, 6.1.
- `IsCoveringMap`: §§5.2–5.4. `ContinuousMap.HomotopyEquiv`: §§2.6, 6.1.
- `CategoryTheory.SingleObj`: the target groupoid of the gluing in §3.3.

### From Tau Ceti

At the commit pinned by this repository's manifest.

- `TauCeti.SerreGraph` with `GeomEdge`, `toGeomEdge`, `toGeomEdge_rev`, `tgt_rev`, `rev_rev`,
  `restrict`, `Hom`, `rose`, `segment`, `IsOrientation`, `Connected`; `TauCeti.SerreGraph.SpanningTree`
  with `darts`, `path`, `exists_spanningTree`: graphs, used everywhere.
- `TauCeti.GraphOfGroups` with `α`, `segment`, `loop`, and `TauCeti.GraphOfGroups.π₁Tree` with
  `of`, `edge`, `lift`, `homEquiv`, `hom_ext`, `vertexEquivOfIsEmpty`, `equivFreeGroup`: the
  injective graphs of groups and their presentation, §§1.1–1.3.
- `TauCeti.GraphOfGroups.segmentMaps`, `TauCeti.GraphOfGroups.π₁Tree.equivPushoutI`,
  `MonoidHom.rangeEquivRange`, `TauCeti.GraphOfGroups.π₁Tree.equivHNNExtension` (the loop dart
  `((), true)` goes to `t⁻¹`), `TauCeti.GraphOfGroups.π₁Tree.of_injective_segment`,
  `TauCeti.GraphOfGroups.π₁Tree.of_injective_loop`: one-edge comparisons and injectivity, §§1.4, 5.1.
- `TauCeti.FundamentalGroupoid.glue`, `TauCeti.FundamentalGroupoid.map_subtypeVal_comp_glue`,
  `TauCeti.FundamentalGroupoid.eq_glue`: functors out of the fundamental groupoid of a space are
  glued from compatible functors on the members of a family whose interiors cover, with no
  connectedness hypothesis; the engine of §3.3.
- `TauCeti.MappingCylinder`: the mapping cylinder and its normal-form presentation, the model for
  §2.2.
- `TauCeti.HasHomotopyExtensionProperty.zero_one_prod_univ_union_univ_prod`: the cylinder ends form
  a closed cofibration, §2.6.
- `TauCeti.SemilocallySimplyConnectedSpace`, `TauCeti.UniversalCover`,
  `TauCeti.UniversalCover.isCoveringMap`, `TauCeti.UniversalCover.smul_mk`: universal covers and
  the deck action, §5.3.
- `TauCeti.IsAspherical`, `IsCoveringMap.subsingleton_homotopyGroup_of_isAspherical`,
  `IsCoveringMap.isAspherical_of_subsingleton_homotopyGroup`: asphericity and its transfer along
  coverings, §5.4.
- `ContinuousMap.IsWeakHomotopyEquivalence.isIso_singularHomologyMap`, `TopCat.mayerVietorisδ`,
  `TopCat.mayerVietoris_exact₁`, `TopCat.mayerVietoris_exact₂`, `TopCat.mayerVietoris_exact₃`,
  `TauCeti.isColimitMapCoconeSingularHomology`, `HomotopyGroup.bijective_hurewicz` (spaces in
  `Type`): the homological tools of §5.4.
- `TauCeti.classifyingSpace`, `TauCeti.classifyingSpaceBasepoint`, `MonoidHom.classifyingSpaceMap`,
  `MonoidHom.classifyingSpaceMap_basepoint`, `MonoidHom.classifyingSpaceMap_comp`,
  `TauCeti.classifyingSpaceFundamentalGroupMulEquiv`,
  `MonoidHom.classifyingSpaceFundamentalGroupMulEquiv_mapOfEq`,
  `TauCeti.isEilenbergMacLaneSpaceOne_classifyingSpace`, and the instances
  `TauCeti.instT2SpaceClassifyingSpace`, `TauCeti.instLocallyPathConnectedSpaceClassifyingSpace`,
  `TauCeti.instSemilocallySimplyConnectedSpaceClassifyingSpace`: Layer 4 and §5.4.
- `TauCeti.IsBicollar`, `TauCeti.IsBicollar.range_diff_range_eq_union`,
  `TauCeti.IsBicollar.disjoint_image_Ioi_Iio`, `TauCeti.IsCollar`, `TauCeti.IsIncompressible`:
  §§5.1, 6.1–6.2.
- `TauCeti.MappingTorus`, `TauCeti.MappingTorus.mk`, `TauCeti.MappingTorus.mk_apply_add_one`,
  `TauCeti.MappingTorus.incl`, `TauCeti.MappingTorus.map`, `FundamentalGroup.homeomorphMulEquiv`:
  §6.3.

### From FreeGroupsAndLimitGroups

Names in this subsection are FreeGroupsAndLimitGroups's proposed names.

- §4.2 (*The fundamental group of a graph of groups, via paths and via a maximal tree*):
  `GraphOfGroups.π₁`, `GraphOfGroups.π₁Equiv` and `GraphOfGroups.vertexHom`, the path model and its
  isomorphism with `π₁(𝔸, T)`; used in §5.1 to transport injectivity.
- §4.3 (*Normal form theorem and injectivity of vertex groups*): every `vertexHom` is injective;
  used in §5.1.
- §4.4 (*Independence of the maximal tree and the base vertex*): cited in §3.4 for the injective
  case.
- §4.5 (*One-edge graphs of groups are Mathlib's amalgams and HNN extensions*): the injective
  cases of §1.4 (1) and (2).
- §4.6–§4.7 (*Group actions on trees*; *The Bass–Serre tree of a graph of groups*): `GTree` and
  `GraphOfGroups.bassSerreTree` with its stabilizers; used in §5.3.

### From AlgebraicTopology

- Layer 1 (*van Kampen through the fundamental groupoid*), as implemented by Tau Ceti's gluing
  theorem above: the groupoid form with no connectedness hypotheses, §3.3; §1.4 (*Two-open
  pushouts*), Tau Ceti's `TauCeti.vanKampenQuotientEquiv`: the route of §6.2's amalgam formula.
- §3.4 (*Local Mayer–Vietoris*), as implemented by Tau Ceti's `TopCat.mayerVietoris_exact₁`–`₃`,
  §5.4.
- §4.5 (*Cofibrations and CW transport*): the homotopy-pushout gluing comparison for pushouts along
  closed cofibrations and for homotopic attaching maps, §2.6.
- §8.3 (*Absolute Hurewicz*): its proposed `hurewicz_bijective` in every universe, §5.4.

### From ClassifyingSpaces

- Conventions (the direction of `π₁(BG) ≃* G` and of the deck action on universal covers) and
  Tau Ceti's Milnor model as summarized there; used in §§4.2 and 5.3.

## References

- G. P. Scott and C. T. C. Wall, *Topological methods in group theory*, in Homological Group
  Theory (Durham, 1977), London Math. Soc. Lecture Note Ser. 36, Cambridge University Press, 1979,
  137–203: graphs of spaces and their fundamental groups (Summary).
- A. Hatcher, *Algebraic Topology*, Cambridge University Press, 2002: Section 1.B, "K(G,1) Spaces
  and Graphs of Groups", pp. 91–95, whose graphs of groups carry one homomorphism per edge and no
  edge groups, with Example 1B.10 (§3.3 Checks), Theorem 1B.11 and its proof for CW `K(G, 1)`
  pieces (§§5.1, 5.4), the paragraph after that proof on the tree of the universal cover (§5.3),
  Example 1B.12 (§§3.3, 6.2), Example 1B.13 (§§1.4, 3.3, 6.2, 6.3) and Example 1B.14 (§6.2
  Checks); Section 1.2, Exercise 11 (§6.3).
- R. Geoghegan, *Topological Methods in Group Theory*, Graduate Texts in Mathematics 243,
  Springer, 2008: Section 6.2, Proposition 6.2.2 (pp. 150–151: for a graph of pointed CW complexes
  with π₁-injective edge maps, `π₁` of the total complex is the fundamental group of the graph of
  groups, compatibly with the vertex inclusions) and the Appendix to Section 6.2 (pp. 157–158: the
  analogue for generalized graphs of groups, whose edge homomorphisms need not be injective, and
  Theorem 6.2.11, the generalized van Kampen theorem) (§3.3); the discussion before Example 6.2.10
  (p. 156: the universal cover of the total complex and the Bass–Serre tree) (§5.3).
- I. J. Leary and R. Stancu, *Realising fusion systems*, Algebra Number Theory 1 (2007), no. 1;
  cited by the numbering of arXiv:math/0701892v1, Section 6: §6.1, the total space of a graph of
  spaces (§2.2) and the fundamental group of a graph of groups defined through a graph of
  classifying spaces (§4.2); §6.2, presentations for rose- and star-shaped graphs of groups (§6.4);
  the proof of Proposition 21, which writes a connected covering of such a total space as a total
  space (§5.2); Theorem 22 (the universal cover of the total space of a graph of classifying
  spaces over injective edge maps is contractible) with Remark 23 (the proof needs the
  injectivity), and Corollary 24 (the vertex groups embed) (§§5.1, 5.4).
- J.-P. Serre, *Trees*, Springer, 1980, Chapter I, §5.3, Theorem 12: the universal covering tree
  of a graph of groups (§5.3); historical attribution, numbering as cited in Kwon below.
- S. Kwon, *On the set of critical exponents of discrete groups acting on regular trees*,
  arXiv:1807.01572: §2, Theorem 2.4 (the universal covering of a graph of groups is a tree,
  citing Serre, *Trees*, §5.3 and Theorem 12) (§5.3).
