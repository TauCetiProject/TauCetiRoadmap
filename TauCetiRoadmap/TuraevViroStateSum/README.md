# Roadmap: Turaev–Viro state sums and state spaces

**Summary.** For a split spherical fusion category over a field, with
nonzero global and simple spherical dimensions, construct a state sum
TV_C(M) independent of the skeleton of a closed oriented 3-manifold M.
Extend it to a symmetric monoidal three-dimensional TQFT whose surface
state spaces are the images of cylinder projectors. Prove the gluing
law and compute TV_C(S³)=D_C⁻¹ and V_C(S²)≅k.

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
nondegeneracy hypotheses are retained in positive characteristic. The
field is a chosen restriction of Turaev–Virelizier’s commutative-ring
setting. Over a commutative ring, D_C and the simple dimensions must be
units, vector spaces are replaced by modules, and the state spaces are
finitely generated projective modules obtained as images of idempotents
on finite free modules; finite-dimensionality is the field specialization.

The scalar identification End(𝟙_C)≅k, pivotal duals, associators and
unitors are part of the input. C need not be braided or strict.
Finite tensor products are tensor products of k-vector spaces, not
unordered tensor products of objects of C. Construct their reindexing
comparisons using the symmetric structure on vector spaces.

Use actual compact oriented PL 3-manifolds and closed oriented PL
surfaces, with collared boundary parametrizations for bordisms.
Use the integral homological orientation of AlgebraicTopology §6.3,
transporting it to the smooth tangent orientation through its comparison
and GeometricTopology’s dimension-three smoothing. Boundary orientations
are outward-normal-first on the smooth model and transported back to the
PL realization. Every incidence model must have an identified geometric
realization. Orientations of regions not adjacent to the boundary are
auxiliary data and must disappear from the invariant. A region adjacent
to a boundary edge has the compatible orientation fixed by that edge.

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
P∩∂M=∂P=G. Each boundary edge a has valence one and a unique adjacent
closed disk region D_a, with D_a∩∂M=a and orientation compatible with a.
Each boundary vertex v is the endpoint of exactly one interior edge d_v;
d_v is not a loop and d_v∩∂M={v}. The complementary boundary part is
identified with (∂M∖G)×[0,1), extending the identity on ∂M∖G. Retain
this identification for each skeleton.

Define four primary moves and their inverses on these actual models:
insertion of a phantom edge in a region between distinct vertices,
whose interior avoids the existing edge graph; contraction of an edge
with distinct endpoints, at least one of which is incident to another
edge; percolation of one branch across a vertex x through a disk D in
another branch, with D∩P⁽¹⁾=∂D∩P⁽¹⁾={x} and both branches bordering
the same complementary ball; and insertion of a bubble disk whose
boundary lies in a region and bounds a disk D₋ there, with the union
sphere bounding a ball meeting P precisely in D₋. Mark a vertex on the
new bubble circle. Define each inverse by an admissible forward move.
In the relative case, require the local moves to be supported in Int(M)
and to leave the skeleton unchanged near G. Include ambient PL isotopies
of M fixing ∂M pointwise. Specify the attaching maps, induced region
orientations and admissibility conditions before claiming invariance.

Prove existence and connectivity by these moves and isotopies, both
closed and for a fixed boundary graph G. Construct the reduction to
special skeletons and the expansion of their local moves into primary moves.
For special skeletons, all regions are disks, all edges are trivalent,
and all interior vertices have the standard four-half-edge local model.
First prove the closed Matveev–Piergallini special-skeleton target as
formulated in Turaev–Virelizier §7.4: special skeletons of the same
connected closed 3-manifold, with the same number of complementary balls
and at least two vertices each, are connected by 2↔3 moves performed on
the embedded skeletons in the manifold, with the final skeleton carried
to the second by an ambient isotopy of the manifold. Thus the concluding
homeomorphism is orientation-preserving and isotopic to the identity, not
merely an abstract homeomorphism of the underlying special polyhedra.
Matveev, Theorem 1.2.5 item 1 (second edition, printed p.15), states the
underlying abstract result: if P and Q are special polyhedra with at least
two true vertices each and are special spines of the same 3-manifold, a
finite sequence of T±¹ moves transforms P into Q. Remark 1.2.4 on the
same page defines these moves on abstract simple polyhedra and only says
that each individual move on an embedded special subpolyhedron can be
realized inside the manifold. Neither statement supplies the ambient,
orientation-preserving endpoint above. Prove that stronger embedded
target here. Only item 1 of Theorem 1.2.5 is used. The reduction uses
bubble moves to equalize complementary-ball counts and ensure two
vertices before applying this theorem. For disconnected manifolds,
apply this target separately in each component, equalizing the number
of complementary balls componentwise.
For a fixed trivalent boundary graph, construct the comparison with
Turaev–Viro’s collar 2-skeletons of (M,G). These are simple spines of
(M,G) after removing finitely many interior open balls; removing the
strata whose closures meet ∂M leaves a simple spine of the punctured
manifold. Retain the collapse and boundary-cylinder identifications,
using the frame construction to relate them to the relative skeletons
above. Turaev–Viro's Corollary 6.4.C (printed p.887) gives connectivity
of collar 2-skeletons of (M,G) through collar 2-skeletons by Matveev,
lune and bubble moves and their inverses. The proof of Theorem 6.4.B
(p.886) describes isotopies between move times for a family constructed
in M, using a small isotopy of G in ∂M to reach general position. For
the roadmap, prove the additional endpoint condition: realize the moves
in M through collar 2-skeletons, with the final model carried onto the
second by an ambient PL isotopy of M fixing ∂M pointwise.
The source's simple graphs have trivalent singular vertices and may
have vertexless circle components (§4.1, p.877). Use frames for general
boundary graphs of valence at least two.

Then prove the relative special-skeleton target using Turaev–Virelizier
§8.1: connectivity by MP and lune moves in the interior of M, ending at
a skeleton carried onto the second by an ambient PL isotopy of M fixing
∂M pointwise.
Their MP family includes the bubble variant T₄″ of §7.4; it must not
be replaced by the 2↔3 moves alone. Account for the original bubble
moves and nonspecial intermediate collar 2-skeletons before reducing
to the special models, and expand all these moves into primary moves.
Resolve the original theorem’s lack of region orientations by
the region-cylinder construction of Turaev–Virelizier §7.4, preserving
fixed boundary-disk orientations. An inverse lune move must merge
compatibly oriented regions into a disk. Use frames and Lemma 8.2 to
pass from trivalent to arbitrary boundary graphs of valence at least two.

Construct the realization comparisons for induced orientations: the
outward-first orientation on ∂M and the link sphere ∂B_x oriented as
the boundary of M∖Int(B_x). Prove independence of smoothing and local
ball choices, using the homological/tangent comparison and collar
orientation maps. The latter link orientation is opposite to the
boundary orientation of B_x itself. These are adapters to the cited
orientation suppliers, not a second general orientation theory.

Give the finite before/after incidence data, region Euler-characteristic
changes and changes in the number of complementary balls. Prove the
PL/smooth comparison preserves the represented manifolds and relative
boundary data.

Source: Turaev–Virelizier §§6.1–6.2, 7.1–7.4 and 8.1–8.3,
Lemmas 7.1–7.2 and 8.1–8.2; Matveev, second edition,
Definition 1.2.3, Remark 1.2.4 and Theorem 1.2.5 item 1 on printed p.15;
and Turaev–Viro 1992, Corollary 6.4.C, invoked in §8.1 with the
orientation correction described there. Matveev p.15 supplies abstract
T±¹ connectivity. The embedded endpoint comparisons for both the closed
and the relative cases are theorem targets.

*Needs:* AlgebraicTopology §6.3; DifferentialGeometry Layer 2 and
DifferentialGeometry §5.1;
GeometricTopology §§1.1, 1.3, 1.6–1.7, 11.1–11.3;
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
conventions. Use the total vertex order to orient the dual cells.
Identify each triangular multiplicity space with Barrett–Westbury’s
H(a,b,c)=Hom(b,a⊗c) by pivotal evaluation/coevaluation. At each
ordered tetrahedron compare the link-graph contraction with their
positive and negative tetrahedral functionals, using the nondegenerate
trace pairings in §3, pp.9–10. Reindex region colors to primal edge
colors and pair the contractions across each face. The dual skeleton
has one complementary ball per primal vertex and one disk region per
primal edge, giving their D_C⁻ᵛ∏_e d_(c(e)) normalization (§5, p.19).
Prove naturality under changes of representatives and vertex ordering
using their §3 comparisons. This is a local-tensor proof route for the
equivalence asserted in Turaev–Virelizier §6.3, not an appeal to that
assertion alone.

Source: Turaev–Virelizier §5.2, formula (8), and §6.3, formula (9);
Barrett–Westbury §§3 and 5, pp.9–10 and 19 of arXiv:hep-th/9311155v3.

*Needs:* §§0.1–0.2; AlgebraicTopology §6.3; DifferentialGeometry Layer 2 and
DifferentialGeometry §5.1;
Mathlib finite sums, finite tensor contractions and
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
Prove the orientation-reversal comparison with the opposite monoidal
category Cᵒᵖ: reverse arrows, retain the tensor product and unit, and
exchange evaluation with the corresponding coevaluation as in §4.3
of the source. Fix this arrow-opposite carrier and its transported
spherical structure. Prove the formula by mirroring each link sphere,
reversing its cyclic order and interchanging evaluation/coevaluation
in Cᵒᵖ. Identify the local graph functionals and edge pairings under
these comparisons; region Euler characteristics, dimensions and
complementary-ball counts are unchanged. Summing gives
TV_C(−M)=TV_(Cᵒᵖ)(M). This specifies the argument for the source’s
“one can show” remark after Theorem 5.1. Transport along
k-linear spherical monoidal equivalences; a bare linear equivalence
does not preserve the input.

Source: Turaev–Virelizier §4.3, Theorems 5.1 and 6.1, §7.5 and §6.3.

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
vertex and its compatible boundary disk orientations, and independence
under relative primary moves and ambient isotopies fixing ∂M pointwise
as in §0.2. The endpoint map preserves the orientation of M and acts as
the identity on the colored boundary graph, so the two tensors have the
same boundary factors. Keep d_v∩∂M={v} and the nonloop condition
when identifying its cyclic branches with those of Gᵒᵖ on −∂M.

Use the same region weights but normalize by D_C^(−c(P)), where
c(P)=#π₀(M∖P) counts all complementary components, including the
boundary-collar components. For closed manifolds c(P)=b(P).

Construct the category of oriented PL 3-bordisms: objects are actual
closed oriented surfaces; a morphism Σ₀→Σ₁ is a compact oriented
PL 3-manifold with a PL boundary parametrization −Σ₀⊔Σ₁≅∂M, modulo
orientation-preserving PL homeomorphisms respecting the boundary
parametrization. Collars are gluing choices, not additional retained
invariants of the bordism.
Composition is formed in the PL category using PL collars and gluing
along PL boundary homeomorphisms (GeometricTopology §1.6); the
dimension-three comparison transports it to smooth models. Prove that
this transport preserves the boundary orientation and parametrization.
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

*Needs:* §§0.1–0.2, 1.1–1.2; AlgebraicTopology §6.3;
DifferentialGeometry Layer 2 and DifferentialGeometry §5.1;
GeometricTopology §§1.1, 1.3, 1.6, 11.2–11.3;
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

The linear-algebra sanity check for a family of maps satisfying the
composition law is recorded in `Suggested.lean` as `CylinderSystem`,
`stateSpace`, `cylinder_idempotent`, `cylinder_eq_self`, `imageMap`,
`imageEquiv`, `imageEquiv_apply` and `imageEquiv_trans`. These declarations
model the image, its idempotence, the comparison maps between images and
their coherence; they do not supply the geometric cylinder construction.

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

*Needs:* §§1.2, 2.1–2.2; GeometricTopology §1.4;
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

The separate ribbon-category surgery theory, with its different
normalization, belongs to ReshetikhinTuraevSurgeryInvariants and is not
used here. Comparison with RT of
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

### From AlgebraicTopology and DifferentialGeometry

Use AlgebraicTopology §6.3 for integral homological orientations and their
comparison with tangent orientations, including boundary restrictions.
Use DifferentialGeometry Layer 2 and DifferentialGeometry §5.1 for
tangent orientations and outward-normal-first boundary orientations on
the smooth models. The PL/smooth comparisons of GeometricTopology
§§11.2–11.3 transport these data to the actual PL manifolds. Section 0.2
constructs the particular
boundary and link-sphere realization comparisons used by §§1.1 and 2.1;
it does not redevelop the general orientation or fundamental-class APIs.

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
- Matveev, *Algorithmic Topology and Classification of 3-Manifolds*,
  Second edition, Algorithms and Computation in Mathematics 9,
  Springer, 2007, Definition 1.2.3, Remark 1.2.4 and Theorem 1.2.5
  item 1, printed p.15. Item 1 supplies abstract T±¹ connectivity for
  special spines of the same 3-manifold. The ambient endpoint in §0.2
  is a separate theorem target.
- Turaev and Viro, *State sum invariants of 3-manifolds and quantum
  6j-symbols*, Topology 31 (1992), 865–902, §6.4, pp.886–887, Corollary 6.4.C
  (collar 2-skeleton moves M, L, B and inverses); §4.1, p.877,
  specifies simple graphs. Used with the orientation caveat
  and frames in Turaev–Virelizier §§8.1–8.3.
- Barrett and Westbury, [Invariants of piecewise-linear 3-manifolds](https://arxiv.org/abs/hep-th/9311155),
  Transactions of the American Mathematical Society 348 (1996), 3997–4022.
  The local comparison uses §§3 and 5, pp.9–10 and 19 of
  arXiv:hep-th/9311155v3, together with Turaev–Virelizier §6.3.
- Etingof, Gelaki, Nikshych and Ostrik, Tensor Categories, AMS, 2015,
  §8.27.9 motivates the topological application; it is a survey locator.

Contribution author: Jin-Cheng Guu, jcguu95@gmail.com; aided by Muse Spark and Codex.
