# Roadmap: Turaev–Viro state sums and state spaces

**Summary.** Construct the Turaev–Viro–Barrett–Westbury state sum of a
spherical fusion category and its oriented three-dimensional topological
quantum field theory. Build the invariant from realized polyhedral
skeletons, extend it to manifolds with boundary, and obtain surface state
spaces as images of cylinder projectors. Prove gluing, independence of
skeletons, and the symmetric monoidal functor laws.

DiagrammaticCoherence supplies pivotal diagram evaluation;
PivotalSpherical supplies scalar traces, dual bases and split simple
families; GeometricTopology supplies realized PL manifolds, collars and
gluing. Layer 0 constructs multiplicity spaces and geometric skeletons;
Layer 1 constructs and proves invariance of the state sum; Layer 2
constructs boundary maps, projector images and the TQFT.

## Conventions

Work over a field k with a split spherical fusion category C. Fix a finite
set I of simple representatives X_i, with the unit represented once.
Use the actual spherical dimensions d_i and D_C=Σ_i d_i². Require D_C≠0
and retain the nonzero simple-dimension witnesses used in inverse
contractions and negative Euler-characteristic powers. Do not replace
d_i by Frobenius–Perron dimensions or assume positivity or unitarity.
The target is not restricted to characteristic zero; all trace and
nondegeneracy hypotheses are retained in positive characteristic.

The scalar identification End(𝟙_C)≅k, pivotal duals, associators and
unitors are part of the input. C need not be braided or strict.
Finite tensor products are tensor products of k-vector spaces, not
unordered tensor products of objects of C. Construct their reindexing
comparisons using the symmetric structure on vector spaces.

Use actual compact oriented PL 3-manifolds and closed oriented PL
surfaces, with collared boundary parametrizations for bordisms.
Transport to smooth models through the dimension-three comparison.
Every incidence model must have an identified geometric realization.
Orientations of individual skeleton regions are auxiliary data and
must disappear from the invariant.

## Layer 0: cyclic multiplicity spaces and geometric skeletons

### 0.1 Cyclic spaces, pairings and spherical graph tensors

For a finite nonempty cyclically ordered set E of signed objects,
construct the symmetrized multiplicity space H(E). A choice of starting
point identifies it with Hom_C(𝟙_C, X₁^ε₁⊗⋯⊗X_n^ε_n), with X^+=X
and X^−=X*. Give the rotation maps from pivotal evaluation/coevaluation,
their full-cycle identity and the coherent comparisons between starting
points. The opposite cyclic set reverses both cyclic order and signs.

Construct the pairing H(Eᵒᵖ)⊗H(E)→k by the iterated evaluation map.
Prove compatibility with rotation using sphericity, nondegeneracy from
split semisimplicity, and the induced contraction of the dual spaces.
Keep pairing and inverse pairing distinct; prove the resulting
contraction is independent of dual-basis choices.

For a C-colored oriented graph embedded in an oriented surface, use at a
vertex the cyclic order induced by the opposite surface orientation, with
positive sign for an incoming half-edge. Construct H(G)=⊗_v H(E_v).
For G⊂S², turn the pivotal planar evaluation into a functional
F_C(G)∈H(G)*. Prove independence of a point at infinity, local coupon
choices and isotopy, using sphericity. Construct the reversal comparisons
H(Gᵒᵖ;−Σ)≅H(G;Σ)*. The empty graph has H(∅)=k.

Source: Turaev–Virelizier §§2.1–2.4 and 3.1–3.3, especially Lemma 2.2.

*Needs:* DiagrammaticCoherence §§4.1, 5.1; PivotalSpherical §§2.1, 3.1–3.4;
Tau Ceti pivotal and spherical structures, rigid duality and split simple
families; Mathlib finite-dimensional vector spaces and tensor products.

**Checks.** A simple oriented loop evaluates to d_i. Cyclic rotation is
not implemented by a braiding of C. Reversing the cyclic order without
also reversing signs does not give the dual multiplicity space.

### 0.2 Realized skeletons and relative move completeness

Define a stratified 2-polyhedron by a compact polyhedral realization,
a finite embedded edge graph and region surfaces recovered by cutting
along that graph. Retain the attaching maps, branches, cyclic incidence
along an edge and the link graph of every vertex. Allow loop edges,
multiple edges and regions that are not disks.

A skeleton P⊂M of a closed oriented 3-manifold is an oriented stratified
2-polyhedron with no boundary and M∖P a finite disjoint union of open
3-balls. Construct one from a triangulation. For a boundary graph G⊂∂M
without isolated or univalent vertices, construct relative skeletons with
P∩∂M=∂P=G: boundary edges have valence one and disk regions, each boundary
vertex meets exactly one interior edge, and the complementary boundary
part is identified with (∂M∖G)×[0,1). Keep these identifications and
collars, not just the cardinality of complementary components.

Define four primary moves and their inverses on these actual models:
insertion of a phantom edge in a region between distinct vertices,
whose interior avoids the existing edge graph; contraction of an edge
with distinct endpoints, at least one of which is incident to another
edge; percolation of one branch across a vertex x through a disk D in
another branch, with D∩P⁽¹⁾=∂D∩P⁽¹⁾={x} and both branches bordering
the same complementary ball; and insertion of a bubble disk whose
boundary lies in a region and bounds a disk D₋ there, with the union
sphere bounding a ball meeting P precisely in D₋. Mark a vertex on the
new bubble circle. Define each inverse by an admissible forward move,
retaining the same boundary collar in the relative case.
Specify the attaching maps, induced region orientations and admissibility
conditions before claiming invariance. Include ambient isotopies.

Prove existence and connectivity by these moves, both closed and
relative to a fixed boundary collar. Construct the reduction to special
skeletons and the expansion of their local moves into primary moves.
Give the finite before/after incidence data, region Euler-characteristic
changes and changes in the number of complementary balls. Prove the
PL/smooth comparison preserves the represented manifolds and relative
boundary data.

Source: Turaev–Virelizier §§6.1–6.2, 7.1–7.4 and 8.1–8.3,
Lemmas 7.1–7.2 and 8.1. Relative move completeness is a theorem target,
not part of the definition of a formal skeleton quotient.

*Needs:* GeometricTopology §§1.1, 1.3, 1.6–1.7, 11.1–11.3;
Mathlib finite graphs and finite incidence data;
Tau Ceti geometric simplicial realizations and PL structures.

**Checks.** The sphere embedded in S³ with no edges is a valid skeleton
with two complementary balls. Triangulation skeletons and dual cellular
skeletons have different incidence data and must be compared geometrically.

## Layer 1: contractions and the invariant

### 1.1 Basis-independent skeleton state sums

For c:Reg(P)→I and an oriented edge e, form H_c(e) from the cyclic set of
branches along e, with region colors and orientation signs. Reversing e
gives the opposite cyclic set and the pairing of §0.1. At each vertex x,
use the colored graph Γ_x on the boundary of a small ball, oriented as
the boundary of the complement of that ball, to form F_C(Γ_x).

Construct the finite tensor of vertex functionals and contract every
pair of internal edge factors. A loop edge contributes two flags with
opposite orientations; it is not counted only once. Prove independence
of ordering, edge orientations, local ball identifications and choices
of bases. Write the resulting scalar contraction as Contr_P(c).

Define

    TV_C(P)=D_C^(−b(P)) Σ_c (∏_r d_(c(r))^χ(r)) Contr_P(c),

where b(P) is the number of complementary open 3-balls. Give the
finite-sum and integer-power constructions and prove disjoint-union
multiplicativity. On the oriented 2-skeleton of a triangulation this
has one d_i factor per face and D_C⁻¹ per tetrahedron. Construct the
comparison with the edge-colored 6j-symbol formulation on the dual
cellular skeleton, including associator/dual-basis and normalization
conventions.

Source: Turaev–Virelizier §5.2, formula (8), and §6.3, formula (9).

*Needs:* §§0.1–0.2; Mathlib finite sums, finite tensor contractions and
integer powers in a field; Tau Ceti split simple decompositions.

**Checks.** The edge-free sphere skeleton gives
D_C⁻²Σ_i d_i²=D_C⁻¹. Normalizing by the number of vertices instead of
complementary balls is incorrect for this skeleton formula.

### 1.2 Local identities, move invariance and closed-manifold descent

Construct the graph contraction identities required for each primary
move from completeness of dual bases, simple-object orthogonality,
spherical traces and fusion decompositions. For phantom-edge insertion,
show unequal adjacent simple colors contribute zero and compute the
inverse dimension factor for equal colors. For contraction and
percolation, give the explicit contraction/completeness equations. For
a bubble, compute the simple-color sum and its D_C factor.

Combine those identities with the Euler-characteristic and
complementary-ball changes of §0.2 to prove invariance under all moves
and their inverses. Prove independence of region orientations, simple
representatives and subdivisions. Descend to an invariant TV_C(M) of
actual closed oriented manifolds under orientation-preserving
homeomorphism, and through the smooth comparison under diffeomorphism.

Prove TV_C(M⊔N)=TV_C(M)TV_C(N),
TV_C(S³)=D_C⁻¹ and TV_C(S¹×S²)=1.
Prove the orientation-reversal comparison with the reversed monoidal
category, transporting its spherical structure. Transport along
k-linear spherical monoidal equivalences; a bare linear equivalence
does not preserve the input.

Source: Turaev–Virelizier Theorems 5.1 and 6.1, §7.5 and §6.3.

*Needs:* §§0.1–0.2, 1.1; PivotalSpherical Layer 3;
Tau Ceti simple decomposition, pivotal traces and spherical identities.

**Checks.** For Vec_k the invariant is 1 on every closed manifold.
A bubble changes both the summation data and the normalization;
proving only the vertex-tensor identity does not prove invariance.

## Layer 2: relative maps, projectors and the TQFT

### 2.1 Boundary tensors and geometric bordism gluing

For a C-colored graph G on ∂M, extend the state sum to a relative
skeleton by contracting only internal edges and fixing the boundary
colors. Construct the boundary value in H(Gᵒᵖ;−∂M)*. Prove the boundary
factor identification using the unique interior edge at each boundary
vertex, and independence under relative primary moves.

Use the same region weights but normalize by D_C^(−c(P)), where
c(P)=#π₀(M∖P) counts all complementary components, including the
boundary-collar components. For closed manifolds c(P)=b(P).

Construct the category of oriented PL 3-bordisms: objects are actual
closed oriented surfaces; a morphism Σ₀→Σ₁ is a compact oriented
3-manifold with a parametrization −Σ₀⊔Σ₁≅∂M, modulo
orientation-preserving homeomorphisms respecting the boundary
parametrization. Collars are gluing choices, not additional retained
invariants of the bordism.
Composition uses geometric boundary gluing; prove independence of
collars, associativity and the cylinder unit, with coherent boundary
identifications. Construct disjoint union and its symmetric monoidal
comparisons. Reuse existing native carriers where they express these
data; a homology-cobordism predicate alone is not this category.

Define a surface skeleton G⊂Σ as an oriented finite embedded graph
with vertex valences at least two and Σ∖G a disjoint union of open
disks. The empty surface has its unique empty skeleton. For a colored
G write c(G)=#π₀(Σ∖G) and d(G)=∏edges d_(edge color).

For chosen surface skeletons and boundary colorings, use the incoming
dual and outgoing inverse pairing to identify the relative tensor
with a linear map Υ(TV_C(M,G₀ᵒᵖ∪G₁)). Define the bordism map by

    A_C(M;G₀,G₁)=D_C^c(G₁) d(G₁)⁻¹ Υ(TV_C(M,G₀ᵒᵖ∪G₁)).

The outgoing-boundary factor is part of the definition. Give its
dual-basis expansion and independence of that expansion.
Prove the gluing identity: the map
of a composite is the finite sum, over colors on the intermediate
surface skeleton, of the composites of the corresponding relative
maps. Track boundary dualities and normalization in this formula.

Source: Turaev–Virelizier §§9.1–9.3, Theorem 9.1 and Lemma 9.2.

*Needs:* §§0.1–0.2, 1.1–1.2; GeometricTopology §§1.1, 1.3;
Mathlib linear maps, dual spaces and finite direct sums.

**Check.** Boundary tensor dualization follows the incoming/outgoing
orientation convention. Omitting intermediate color summation does
not give the stated gluing law. Omitting the outgoing-boundary factor
does not give the stated cylinder projector.

### 2.2 Cylinder projectors and skeleton-independent state spaces

For a skeleton G of Σ, define the pre-state space
V°(G)=⊕_(c:Edges(G)→I) H(G,c;Σ).
The cylinder with skeletons G₀ and G₁ defines
p(G₀,G₁):V°(G₀)→V°(G₁). Prove

    p(G₀,G₂)=p(G₁,G₂) ∘ p(G₀,G₁).

In particular p(G,G) is idempotent. Define V(G)=im p(G,G), construct
its finite-dimensional vector-space structure, and show p(G₀,G₁)
restricts to an isomorphism V(G₀)≅V(G₁), with the coherent three-choice
comparison. Construct a state space V_C(Σ) independent of a skeleton,
with cone isomorphisms from every V(G). Handle universes and choices
explicitly through a fixed small family of finite realized models or
universe-shrink comparisons.

Show every bordism map carries projector images to projector images
and descends compatibly with all cone maps. An orientation-preserving
homeomorphism of surfaces gives a canonical linear isomorphism,
independent of the skeleton. Give functoriality and the mapping-cylinder
comparison.

Source: Turaev–Virelizier §9.4, formulas (13)–(14).

*Needs:* §§0.1–0.2, 2.1; Mathlib ranges of linear maps, idempotents,
finite-dimensional vector spaces and coherent isomorphism transport.

**Checks.** The identity cylinder acts as identity on V(G), while it
need not act as identity on V°(G). For Vec_k the pre-state and state
spaces are one-dimensional. A general state space is not the direct
sum over unprojected boundary colorings.

### 2.3 Symmetric monoidal TQFT and sphere calibration

Construct the symmetric monoidal functor from §2.1's actual bordism
category to finite-dimensional k-vector spaces, with object assignment
V_C(Σ) and maps from §2.2. Prove identity and composition, disjoint-union
tensor comparisons, unit V_C(∅)=k, associativity, symmetry and naturality.
Prove independence of simple representatives and transport along
spherical monoidal equivalences.

Construct the pairing V_C(−Σ)⊗V_C(Σ)→k from evaluation bordisms and its
inverse from coevaluation bordisms. Prove the two zigzag identities and
nondegeneracy. Obtain the surface mapping-class action from mapping
cylinders and prove isotopic homeomorphisms act alike.

Compute V_C(S²)≅k by the sphere cylinder projector. Prove that the
scalar of a closed bordism ∅→∅ agrees with §1.2's TV_C(M), and prove
TV_C(M#N)=D_C TV_C(M)TV_C(N) for closed connected oriented manifolds.
State the trace identity TV_C(Σ×S¹)=dim_k V_C(Σ), interpreted as a
scalar in k in positive characteristic. The resulting theory has no
framing anomaly; do not add a Maslov correction merely by analogy with
a general RT modular functor.

Source: Turaev–Virelizier §§9.4–9.5; connected-sum and trace identities
are consequences to construct from the stated bordism/gluing axioms.

*Needs:* §§2.1–2.2; GeometricTopology §1.4;
Mathlib symmetric monoidal categories, finite-dimensional vector spaces
and traces of linear maps.

**Checks.** The sphere projector has rank one. Its trace and
TV_C(S²×S¹) are 1. The connected-sum factor D_C makes the S³ unit
consistent with TV_C(S³)=D_C⁻¹.

For the counterclockwise one-loop sphere skeleton, use the basis a_i
of the i-colored summand given by right coevaluation. Compute every
block of its cylinder projector: p_i^j(a_i)=d_i² D_C⁻¹ a_j. The
identity Σ_i d_i²=D_C proves idempotence and trace one with these
conventions; this is a calibration of the boundary normalization.

## Scope and ownership

This roadmap owns cyclic multiplicity-space adapters, spherical graph
tensors, realized skeletons and relative primary moves, the state sums,
boundary-color gluing, cylinder projectors and the oriented
nonextended three-dimensional TQFT. It retains the split spherical and
dimension-invertibility hypotheses. Pivotal/spherical category
definitions, generic PL realization, smooth/PL comparison and geometric
collar gluing remain with their native suppliers.

ReshetikhinTuraevSurgeryInvariants supplies a separate ribbon-category
surgery theory with a different normalization. Comparison with RT of
the Drinfeld center requires a center state-space/surgery comparison
and is not asserted by this roadmap or inferred from equality of S/T
data. General modular functors, extended TQFTs with corners, homotopy
TQFTs and nonsemisimple state sums lie outside this scope.

## Exact supplier contracts

### From DiagrammaticCoherence

Use §§4.1 and 5.1 for planar rigid/pivotal diagram interpretation and
rotation comparisons. Section 0.1 constructs the spherical extension
to graph tensors on S². No braiding or ribbon structure on C is required.

### From PivotalSpherical and the native tensor-category library

Use §§2.1, 3.1–3.4 for scalar traces, nondegenerate composition
pairings, dual bases and split simple families. Reuse native pivotal
and spherical structures, rigid duals and finite simple decompositions.
Section 0.1 constructs their cyclic and graph adapters; §1.2 proves
the state-sum local identities, not these native facts again.

### From GeometricTopology

Use §§1.1, 1.3, 1.6–1.7 and 11.1–11.3 for collars, boundary gluing,
PL charts, surface Euler characteristics, finite geometric realization and dimension-three
PL/smooth comparison. Section 0.2 owns stratified skeletons and their
relative move-completeness theorem; §2.1 owns the bordism-category
assembly. Use §1.4 for connected sums in §2.3.

### From Mathlib and native linear algebra

Reuse finite-dimensional vector spaces, tensor products, finite sums,
dual pairings, linear-map ranges and categorical symmetric monoidal
structures. Section 2.2 constructs projector-image state spaces and
their coherent skeleton comparisons. Section 2.3 constructs the
bordism functor; a generic linear-algebra idempotent theorem is only
one ingredient.

## References

- Turaev and Virelizier, [On two approaches to 3-dimensional TQFTs](https://arxiv.org/html/1006.3501v5),
  §§2–9, Lemma 2.2, Theorems 5.1, 6.1 and 9.1, Lemmas 7.1, 8.1 and 9.2.
  Sections 10–11 describe the separate Drinfeld-center comparison.
- Barrett and Westbury, [Invariants of piecewise-linear 3-manifolds](https://arxiv.org/abs/hep-th/9311155),
  Transactions of the American Mathematical Society 348 (1996), 3997–4022.
  The target comparison uses Turaev–Virelizier's explicit skeleton/dual
  triangulation formulation.
- Etingof, Gelaki, Nikshych and Ostrik, Tensor Categories, AMS, 2015,
  §8.27.9 motivates the topological application; it is a survey locator.

Contribution author: Jin-Cheng Guu, jcguu95@gmail.com; aided by Muse Spark and Codex.
