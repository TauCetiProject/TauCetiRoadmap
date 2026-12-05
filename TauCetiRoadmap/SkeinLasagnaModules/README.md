# Roadmap: skein lasagna modules

**Summary.** Khovanov homology is an invariant of links in the three-sphere, functorial under
surfaces in `S³ × [0, 1]`. Morrison, Walker and Wedrich integrate it over a four-manifold. A
*lasagna filling* of a compact oriented smooth four-manifold `W`, with a framed oriented link `L`
in its boundary, is a finite set of disjoint small four-balls `Bᵢ` in the interior of `W` (the
*input balls*), a framed oriented surface `Σ` properly embedded in `W ∖ ⋃ int Bᵢ` with
`Σ ∩ ∂W = L` and `Σ ∩ ∂Bᵢ = Lᵢ`, and a label `vᵢ ∈ KhR₂(∂Bᵢ, Lᵢ)` for each ball. The *skein lasagna
module* `S₀²(W; L)` is the abelian group spanned by lasagna fillings, multilinear in the labels,
modulo one relation: a filling may be replaced by one in which a ball containing some of its
input balls becomes a single input ball, labelled by the value of the link cobordism map on the
enclosed labels, followed by an isotopy rel boundary. It is graded by `ℤ × ℤ × H₂^L(W)`: the
homological and quantum degrees of Khovanov homology and the relative homology class of the
filling. Its zeroth homology is the zeroth blob homology of `W` with coefficients in the
Khovanov–Rozansky disk-like four-category.

This roadmap builds the module and its basic theory, for every commutative coefficient ring `R`,
and proves the following headline theorems.

- *Invariance.* `S₀²(W; L)` is functorial under orientation-preserving diffeomorphisms of pairs,
  isotopic diffeomorphisms rel boundary inducing the same map, and under gluing of four-manifolds
  along closed three-manifolds carrying surfaces.
- *The ball and the four-sphere.* For a framed link `L` in `S³ = ∂B⁴`, evaluation of fillings is
  an isomorphism `S₀²(B⁴; L) ≅ KhR₂(L)`, the framed gl(2) Khovanov–Rozansky homology of `L`, which
  in bidegree `(h, q)` is ordinary Khovanov homology `Kh^{h, −q−w(L)}` of the mirror of `L`, `w(L)`
  the self-linking of the framing. Hence `S₀²(S⁴) ≅ R`, spanned by the class of the empty filling
  in bidegree `(0, 0)`; more generally `S₀²(X) ≅ S₀²(X ∖ int B⁴)` for every closed `X`.
- *Products.* Over a field `k`, `S₀²` turns disjoint unions, boundary connected sums and interior
  connected sums into tensor products: `S₀²(W₁ # W₂; L₁ ⊔ L₂; k) ≅ S₀²(W₁; L₁; k) ⊗ S₀²(W₂; L₂; k)`.
  In particular `S₀²(X # Y; k) ≅ S₀²(X; k) ⊗ S₀²(Y; k)` for closed `X`, `Y`.
- *Handles.* Attaching a four-handle does not change the module and attaching a three-handle
  takes a coequalizer of two hemisphere maps (Manolescu–Walker–Wedrich). For a two-handlebody,
  the module is the *cabled Khovanov homology* of the attaching link: the direct sum of the
  Khovanov homologies of its cables, modulo the braid group actions and the annular cobordism
  maps (Manolescu–Neithalath). One-handles are cut along their cocores and give coinvariants of
  tangle categories. For instance, over `ℤ`, each homology class part of `S₀²(S² × D²)` is `ℤ`
  in each bidegree `(0, −2k)`, `k ≥ 0`, and zero elsewhere, and
  `S₀²(S¹ × S³; k) = k`.
- *Lee theory and genus bounds.* Over `ℚ` the Lee skein lasagna module of a closed `X` has a basis
  of canonical generators indexed by pairs of classes in `H₂(X; ℤ)`. Their quantum filtration
  degrees define the lasagna `s`-invariants `s(X; α)` of Ren and Willis, with the genus bound
  `2g(Σ) ≥ s(X; [Σ]) + [Σ]·[Σ]` for every closed embedded surface `Σ ⊂ X`, `s(X; 0) ≤ 0`, and
  `s(X'; i_*α) ≤ s(X; α)` for an inclusion `X ⊂ X'`.
- *Blob homology.* The blob complex `B_*(W; L)` built from lasagna fillings has `H₀ = S₀²(W; L)`;
  for the ball it is quasi-isomorphic, over a field, to `KhR₂(L)` in degree zero.

The GlNLinkHomologyFunctoriality roadmap supplies the
honest gl(N) link homology (used here at `N = 2`) of oriented links in abstract three-spheres, functorial under surfaces
in abstract `S³ × [0, 1]` thanks to the sweep-around move; Layer 1 here adds the framed
normalization of Morrison–Walker–Wedrich. The SurfacesInFourManifolds roadmap supplies embedded
framed surfaces in four-manifolds, their isotopies, push-offs and normal Euler numbers.
[FourManifolds](../FourManifolds/README.md) supplies framed-link two-handlebodies and
[GeometricTopology](../GeometricTopology/README.md) collars, gluing, handle attachment and
connected sum. The EquivariantKhovanovHomology
roadmap supplies Lee's theorem and Rasmussen's invariant for the last layers.

Layer 1 defines the framed gl(2) theory `KhR₂` and its Lee and equivariant versions. Layer 2 makes
it a lasagna algebra: an algebra over the operad of four-balls with holes and surfaces. Layer 3
defines lasagna fillings and the module, with its gradings, functoriality and the neck-cutting
lemma. Layer 4 computes the ball, the four-sphere and the effect of three- and four-handles, and
proves the tensor product formulas. Layer 5 proves the handle formulas. Layer 6 specializes to
gl(2): framing and orientation changes, symmetric group actions on cables, and `S² × D²`. Layer 7
is the Lee module and the lasagna `s`-invariants, and Layer 8 the blob complex.

## Conventions

1. **Manifolds.** Smooth means `C^∞`. A four-manifold is a compact, Hausdorff, second countable
   smooth manifold `W` with Mathlib's carriers (`ChartedSpace`, `IsManifold`), modelled on `𝓡∂ 4`
   when it has boundary and on `𝓡 4` when closed, with an orientation
   `TauCeti.Manifold.Orientation I W (Fin 4)` as data. Boundaries carry Tau Ceti's boundary
   charts (`TauCeti.boundaryChartedSpace`) and the outward-normal-first boundary orientation of
   DifferentialGeometry Layer 5. Corners arising from gluing along parts of the boundary are
   handled by GeometricTopology §1.3; surfaces meeting such corners are §3.4's tangle gluing. `−W` is `W` with the opposite orientation.
2. **Abstract spheres and balls.** An *abstract 3-sphere* is a closed oriented three-manifold
   admitting an orientation-preserving diffeomorphism to the round `S³`, the diffeomorphism not
   chosen; an *abstract 4-ball* is an oriented four-manifold with boundary admitting an
   orientation-preserving diffeomorphism to `D⁴`; an *abstract `S³ × [0, 1]`* likewise
   (GlNLinkHomologyFunctoriality §§8.1, 8.3). The boundary of an abstract 4-ball is an abstract
   3-sphere.
3. **Framed links.** A framed oriented link with `n` labelled components in an oriented
   three-manifold `Y` is a Tau Ceti `TauCeti.SmoothLinkEmbedding` together with, for each component
   `Kᵢ`, a smooth embedding `τᵢ : S¹ × ℝ² → Y` with `τᵢ(z, 0) = Kᵢ(z)`, the images pairwise disjoint
   (`FramedLink` in `Suggested.lean`). The framing push-off of `Kᵢ` is `z ↦ τᵢ(z, e₀)`. Two framings
   of the same link are identified when their push-offs are isotopic in the complement of the link.
   A link in the boundary of `W` is a framed link in `∂W` (`BoundaryFramedLink`). Links may be
   empty.
4. **Linking and the framing number.** For a framed link `L` in an abstract 3-sphere `S`, `lk_S`
   is the linking number of GeometricTopology §§4.1, 4.3 transported along any orientation-preserving
   diffeomorphism `S ≅ S³` (it does not depend on the choice). The *framing number* is
   `w_S(L) := lk_S(L, L^f) = Σᵢ frᵢ + 2 Σ_{i<j} lk_S(Kᵢ, Kⱼ)`, where `L^f` is the push-off and
   `frᵢ = lk_S(Kᵢ, Kᵢ^f)` is the framing coefficient of `Kᵢ`. It satisfies `w_{−S}(L) = −w_S(L)`.
   For framings `f, f'` of the same link, `w(L', L) := w_S(L, f') − w_S(L, f) = Σᵢ (fr'ᵢ − frᵢ)`.
5. **Surfaces.** Surfaces are compact oriented smooth surfaces, possibly disconnected, possibly
   with closed components, possibly empty, properly and neatly embedded, with a normal framing
   (a trivialization of the normal bundle) restricting on each boundary link to its framing. They
   are the framed surfaces of the SurfacesInFourManifolds roadmap. A surface in an abstract
   `S³ × [0, 1]` whose boundary is `−L₀ ⊔ L₁` (outward normal first) is a cobordism from `L₀` to
   `L₁`. In a filling, `Σ ⊂ W ∖ ⋃ int Bᵢ` is a cobordism from `⊔ Lᵢ ⊂ ⊔ ∂Bᵢ` to `L ⊂ ∂W`; each
   `∂Bᵢ` carries the boundary orientation of `Bᵢ`.
6. **Gradings.** Homological degree `h` and quantum degree `q`. The shift `{l}` raises quantum
   degrees by `l`: `(M{l})^{h,q} = M^{h,q−l}` (Manolescu–Neithalath, §2.1). `KhR₂` is in the
   normalization of Morrison–Walker–Wedrich: the `0`-framed unknot has `KhR₂(U) = R[X]/(X²){−1}`,
   with `1` in bidegree `(0, −1)` and `X` in `(0, 1)`, counit `ε(1) = 0`, `ε(X) = 1`; a framed
   cobordism `Σ` induces a map of bidegree `(0, −χ(Σ))`, and each dot adds `2`. Relative to the
   quantum degree `j` of KhovanovHomology and GlNLinkHomologyFunctoriality (in which `1` has
   degree `+1` and cobordism maps have degree `χ`), `q = −j − w` (§1.2). In `j`, `X` and `T` have
   degrees `−2` and `−4`, as in KhovanovHomology and EquivariantKhovanovHomology; `q` is
   the published lasagna normalization, kept because the handle formulas and `s`-invariants of
   Manolescu–Neithalath and Ren–Willis are stated in it.
7. **Bidegree of a filling.** `deg F := Σᵢ deg vᵢ + (0, −χ(Σ))` for homogeneous labels
   (Morrison–Walker–Wedrich, Definition 5.3 at `N = 2`).
8. **Coefficients.** `R` is a commutative ring and `KhR₂(−; R)` is the homology of the complex
   with coefficients in `R`, not `KhR₂(−; ℤ) ⊗ R`. Tensor product formulas are over a field `k`.
   The Lee theory is over `ℚ`.
9. **Homology classes.** `H₂^L(W) := ∂⁻¹[L] ⊆ H₂(W, L; ℤ)` for the boundary map
   `∂ : H₂(W, L; ℤ) → H₁(L; ℤ)` and the fundamental class `[L]` of the oriented link. It is empty
   when `[L] ≠ 0` in `H₁(W; ℤ)`, and otherwise a torsor under `H₂(W; ℤ)`, which injects into
   `H₂(W, L; ℤ)` because `H₂(L) = 0`. For `α, β ∈ H₂^L(W)`, the product `α · β ∈ ℤ` counts
   intersections of transverse representatives, one pushed off the other along the framing of `L`
   (Ren–Willis, §2.4, after Proposition 2.10); on `H₂(W)` it is the intersection form.
10. **Names.** Backticked names without a library prefix are declared in `Suggested.lean`, in the
    namespace `TauCetiRoadmap.SkeinLasagnaModules`; all other targets are described in prose.
    Suggested home: `TauCeti/LowDimTopology/Lasagna/`.

## Layer 1: the framed gl(2) theory

### 1.1 The framing number and framed cobordisms

Define `w_S(L)` (Conventions 4) for framed links in abstract 3-spheres and prove: invariance under
orientation-preserving diffeomorphisms of pairs and under framed isotopy; additivity under split
disjoint union; `w_{−S}(L) = −w_S(L)`; the framing-change formula; and the effect of reversing the
orientation of a component `Kᵢ`, which changes `w` by `−4 lk(Kᵢ, L ∖ Kᵢ)`.

For an (unframed) surface `Σ` in an abstract `S³ × [0, 1]` from `L₀` to `L₁`, define the relative
self-intersection `e(Σ) := Σ · Σ^f`, where `Σ^f` is a push-off of `Σ` transverse to it whose
boundary is the framing push-off of `L₀ ⊔ L₁` (SurfacesInFourManifolds: push-offs and normal Euler
numbers relative to boundary framings). Prove `e(Σ) = w(L₁) − w(L₀)`, additivity under composition,
and `e(Σ) = 0` when the boundary framings extend to a normal framing of `Σ`. In particular framed
cobordisms preserve `w`.

*Needs:* GeometricTopology §4.3 (linking numbers); SurfacesInFourManifolds (normal framings,
push-offs, relative normal Euler number); AlgebraicTopology §6.3 (fundamental classes, for the
intersection count); DeRhamCohomologyAndDuality Layer 5 (transversality).

**Checks.**
- The `n`-framed unknot has `w = n`; the positive Hopf link with both framings `0` has
  `w = 2`. Reversing one component of the Hopf link gives `w = −2`, in agreement with
  `2 − 4 · 1 = −2`.
- A disk in `B⁴` bounded by the `n`-framed unknot in `S³`, read as a cobordism from the empty link,
  has `e = n − 0 = n`; it is framed exactly when `n = 0`. Taking `e = w(L₀) − w(L₁)` instead would
  give `−n` and make the capped disk of the `+1`-framed two-handle square to `−1`, contradicting
  FourManifolds §1.4.

### 1.2 The framed normalization

Let `Kh_gl2(S, L; R)` be the gl(2) homology of an oriented link in an abstract 3-sphere and
`Kh_gl2(Y, Σ; R)` the map of a cobordism in an abstract `S³ × [0, 1]`, for every coefficient ring
with a map `Λ₂ → R` (GlNLinkHomologyFunctoriality §8.3), with its bigrading `(i, j)`. Define

  `KhR₂^{h,q}(S, L; R) := Kh_gl2^{h, −q − w_S(L)}(−S, L; R)`

for a framed oriented link `L` in an abstract 3-sphere `S`, and for a framed cobordism `Σ` in an
abstract `Y ≅ S³ × [0, 1]` from `L₀ ⊂ S₀` to `L₁ ⊂ S₁` define `KhR₂(Y, Σ) := Kh_gl2(−Y, Σ)`, a
map from `KhR₂(S₀, L₀)` to `KhR₂(S₁, L₁)` (`−Y` is a cobordism from `−S₀` to `−S₁`). Prove:

- `KhR₂` is a functor from framed links in abstract 3-spheres and framed cobordisms in abstract
  `S³ × [0, 1]`, up to isotopy rel boundary, to bigraded `R`-modules; the map of `Σ` depends only
  on the unframed surface, and has bidegree `(0, −χ(Σ))` (by §1.1, `w` is constant). For an
  unframed surface the same formula defines a map of bidegree `(0, −χ(Σ) − e(Σ))`.
- Naturality under orientation-preserving diffeomorphisms of pairs, and monoidality: for links in
  disjoint balls of a sphere, the monoidality maps of GlNLinkHomologyFunctoriality §§6.2, 8.3
  preserve the framed bidegree, and are isomorphisms over a field.
- *Framing change.* If `L'` is `L` with another framing, the identity of `Kh_gl2(−S, L)` is an
  isomorphism `KhR₂(S, L') ≅ KhR₂(S, L){−w(L', L)}`, natural in cobordisms.
- *Unknot.* `KhR₂(U, n) ≅ R[X]/(X²){−1−n}` for the `n`-framed unknot, with the Frobenius structure
  of Conventions 6: birth `1 ↦ 1`, death `ε`, merge the multiplication, split
  `Δ(1) = 1 ⊗ X + X ⊗ 1`, `Δ(X) = X ⊗ X` (GlNLinkHomologyFunctoriality §7.4 at `T = 0`). Closed
  surfaces in a ball act by the scalars of GlNLinkHomologyFunctoriality §§6.3, 7.5: a sphere `0`, a sphere
  with one dot `1`, the unknotted torus `2`.
- *Comparison with Khovanov homology.* For a framed link `L ⊂ S³`,
  `KhR₂^{h,q}(S³, L; R) ≅ Kh^{h, −q−w(L)}(mL; R)`, `mL` the mirror (the image of `L` under a
  reflection of `S³`), compatibly with cobordism maps up to sign: compose the reflection
  `−S³ ≅ S³` with GlNLinkHomologyFunctoriality §§7.2–7.3 (Beliakova–Hogancamp–Putyra–Wehrli,
  Theorem 4.6; Ren–Willis, (9)).

*Needs:* §1.1; GlNLinkHomologyFunctoriality §§6.2–6.3, 7.2–7.5, 8.3; KhovanovHomology §5.4
(mirror image).

**Checks.**
- For the `0`-framed unknot, `Kh_gl2` has `1` in `j = 1` and `X` in `j = −1`, so `q = −j` puts `1`
  in `q = −1` and `X` in `q = 1`; a birth `∅ → U` has bidegree `(0, −1) = (0, −χ(D²))`.
- For the `n`-framed unknot, `q = −j − n` gives `1` in `q = −1 − n`, matching `{−1−n}`
  (Ren–Willis, Proposition 2.8(2)).
- `KhR₂` of the right-handed trefoil with framing `0` is `Kh` of the left-handed trefoil with
  `q ↦ −q`; since the trefoil is chiral this differs from `Kh` of the right-handed trefoil with
  `q ↦ −q`: the homological degrees of the former are `0, −2, −3` and of the latter `0, 2, 3`.
  Defining `KhR₂(S, L)` through `Kh_gl2(S, L)` instead of `Kh_gl2(−S, L)` would exchange them.

### 1.3 The equivariant and Lee versions

Apply the same regrading to the `T`-family `Kh_gl2(−; R[T])` of GlNLinkHomologyFunctoriality §7.4,
with `T` of quantum degree `+4` in the `q` convention (degree `−4` in the quantum degree `j`, the
degree of `t` in EquivariantKhovanovHomology Conventions 4), giving `KhR₂(S, L; R[T])` with cobordism maps
of bidegree `(0, −χ(Σ))` over `R[T]`. Define the *Lee theory* `KhR_Lee(S, L) := Kh_gl2(−S, L; ℚ)`
at `T = 1`, with circle algebra `ℚ[X]/(X² − 1)`, and its quantum filtration: at chain level,
`F_p` is the image under `T ↦ 1` of the elements of `q`-degree `≤ p` of the graded `ℚ[T]`-complex
(a filtration by subcomplexes, increasing in `p`); on homology, `q(v) := min {p : v ∈ F_p}` with
`q(0) = −∞`. Prove that cobordism maps are filtered of degree `−χ(Σ)` and that the framing change
shifts the filtration by `−w(L', L)`. Prove the quantum `ℤ/4` grading of Ren–Willis, §2.3: the
`T`-family grading reduced modulo `4` survives at `T = 1`.

*Needs:* §1.2; GlNLinkHomologyFunctoriality §§6.2, 7.4, 8.3.

**Checks.**
- On the `0`-framed unknot, `1` and `X` have filtration degrees `−1` and `1`; the idempotents
  `a = (1 + X)/2`, `b = (1 − X)/2` both have degree `1`, and `a − b = X` while `a + b = 1` has degree
  `−1`: the filtration degree of a sum can drop.

### 1.4 Duality and the copairing

Over a field `k`, for a framed link `K` in an abstract 3-ball `D ⊂ S`, let `c_K ∈ KhR₂(K ⊔ K̄; k)` be
the image of `1 ∈ KhR₂(∅)` under the product cobordism `K × [0, 1]` viewed in the abstract 4-ball
`D × [0, 1]` as a cobordism from `∅` to `K × {0} ⊔ K × {1} ⊂ ∂(D × [0, 1])`, where `K̄ = K × {1}`
carries the boundary orientation (the mirror of `K`). Prove the zigzag identities with the
corresponding cap, so that `KhR₂(K̄; k)` is the dual of `KhR₂(K; k)` with bidegrees negated, and
write `c_K = Σᵢ uᵢ ⊗ wᵢ` for a homogeneous basis `{uᵢ}` and its dual basis `{wᵢ}`; the sum does not
depend on the basis (Manolescu–Neithalath, §7).

*Needs:* §1.2; GlNLinkHomologyFunctoriality §§6.2, 8.3 (monoidality).

## Layer 2: the lasagna algebra

### 2.1 Lasagna diagrams

A *lasagna diagram* `D` is an abstract 4-ball `B` with finitely many disjoint abstract 4-balls
`Bᵢ ⊂ int B` (ordered), and a framed surface `Σ` properly embedded in `B ∖ ⋃ int Bᵢ`, a cobordism
from `⊔ Lᵢ ⊂ ⊔ ∂Bᵢ` to `L ⊂ ∂B`. Define diffeomorphisms of lasagna diagrams, isotopy of the surface
rel boundary, and *operadic composition*: insert a diagram whose outer ball is identified with an
input ball of another, gluing the surfaces along the common link. Prove associativity,
equivariance under reordering of inputs, and that composition is compatible with isotopy and
diffeomorphism. These are the lasagna operad (Morrison–Walker–Wedrich, §5.1).

*Needs:* GeometricTopology §§1.1, 1.3 (collars and gluing); SurfacesInFourManifolds (framed surfaces,
gluing along boundary links, isotopy rel boundary).

### 2.2 Tree complements

For a lasagna diagram choose points `qᵢ ∈ ∂Bᵢ ∖ Lᵢ`, `q ∈ ∂B ∖ L` and a properly embedded tree
`T ⊂ B ∖ ⋃ int Bᵢ` disjoint from `Σ` with endpoints `{qᵢ} ∪ {q}`, and a closed tubular
neighbourhood `N(T)` disjoint from `Σ`. Prove that `(B ∖ ⋃ int Bᵢ) ∖ int N(T)` is an abstract
`ℝ³ × [0, 1]` after removing its corner strata, with incoming boundary the boundary connected sum
of the abstract 3-balls `∂Bᵢ ∖ {qᵢ}` along `T` and outgoing boundary `∂B ∖ {q}`; and that the
complements for two trees in the same diagram are related by isotopies of trees and the moves of
the next section. Prove that any two trees with the same endpoints are related by isotopy in the
complement of `Σ`, changes of the combinatorial type through trees far from `Σ`, and passing an
edge of the tree through `Σ`.

*Needs:* §2.1; GeometricTopology §§1.2, 1.3, 1.5, 3.3 (ball complements, gluing, tubular
neighbourhoods, isotopy extension); DeRhamCohomologyAndDuality Layer 5 (general position of arcs
and surfaces in a four-manifold).

### 2.3 Lasagna algebra structure

Define `KhR₂(D) : ⊗ᵢ KhR₂(∂Bᵢ, Lᵢ) → KhR₂(∂B, L)` as the composite of evaluation at the points `qᵢ`,
the monoidality map along `T`, the map of the cobordism of §2.2 in abstract 3-balls
(GlNLinkHomologyFunctoriality §8.1), and the inverse of evaluation at `q`. Prove (Morrison–Walker–
Wedrich, Theorem 5.2):

- independence of the points and of the tree: moving points and isotoping trees by the flatness of
  GlNLinkHomologyFunctoriality §8.3, passing an edge through `Σ` by the sweep-around move
  (GlNLinkHomologyFunctoriality §8.2);
- invariance under isotopy of `Σ` rel boundary and naturality under diffeomorphisms of diagrams;
- the radial diagram `L × [0, 1] ⊂ S × [0, 1]` induces the identity, and the mapping cylinder of a
  diffeomorphism induces its functoriality map;
- compatibility with operadic composition, by comparing the trees `T₁ ∪ T₂` and the composite
  cobordism.

The bidegree of `KhR₂(D)` is `(0, −χ(Σ))`. Every statement holds for the equivariant theory over
`R[T]` and, with filtrations, for the Lee theory.

*Needs:* §§1.2–1.3, 2.1–2.2; GlNLinkHomologyFunctoriality §§8.1–8.3.

**Checks.**
- A diagram with no input balls and `Σ` a sphere in `B` gives the map `R → KhR₂(∂B, ∅) = R` of
  degree `(0, −2)`, which is `0`; with one input ball meeting the sphere in an unknot, labelled `X`,
  the disk outside gives `ε(X) = 1`.

### 2.4 Diffeomorphisms of balls rel boundary

Prove that every diffeomorphism of an abstract 4-ball which is the identity near the boundary is
isotopic rel boundary to one supported in a small ball disjoint from any given lasagna diagram's
surface and input balls (Morrison–Walker–Wedrich, §5.3, by the argument of their Lemma 4.7 as
supplied in GlNLinkHomologyFunctoriality §8.1). Deduce that such diffeomorphisms act trivially on
`KhR₂(D)`.

*Needs:* §2.3; GlNLinkHomologyFunctoriality §8.1; GeometricTopology §3.3.

## Layer 3: lasagna fillings and the skein lasagna module

### 3.1 Lasagna fillings

For `W` and `L ⊂ ∂W` (Conventions 1, 3), a *lasagna filling* is a finite family of disjoint
abstract 4-balls `Bᵢ ⊂ int W`, each the image of a smooth embedding of the closed unit ball
extending to an open neighbourhood, a framed surface `Σ ⊂ W ∖ ⋃ int Bᵢ` from `⊔ Lᵢ` to `L`
(Conventions 5), and homogeneous labels `vᵢ ∈ KhR₂(∂Bᵢ, Lᵢ; R)`. Its bidegree is Conventions 7. Its
*homology class* `⟦F⟧ ∈ H₂^L(W)` is the image of the relative fundamental class of `Σ` under
`H₂(W ∖ ⋃ int Bᵢ, L ∪ ⋃ ∂Bᵢ) → H₂(W, L ∪ ⋃ Bᵢ) ≅ H₂(W, L)` (Manolescu–Neithalath, §2.3). Define the
free module on fillings with given balls and surface as `⊗ᵢ KhR₂(∂Bᵢ, Lᵢ; R)`, so that fillings are
multilinear in labels.

*Needs:* §1.2; SurfacesInFourManifolds; AlgebraicTopology Layers 2–3 and §6.3 (relative homology,
excision, fundamental classes).

### 3.2 The module

Define `S₀²(W; L; R)` (`skeinLasagnaModule`) as the direct sum over pairs (input balls, surface)
of `⊗ᵢ KhR₂(∂Bᵢ, Lᵢ; R)`, modulo the submodule spanned by `F₁ − F₂` whenever `F₂` is obtained from
`F₁` by choosing an abstract 4-ball `B ⊂ int W` containing some input balls, meeting `Σ`
transversely in its boundary and disjoint from the other input balls, replacing the part inside `B`
by the single input ball `B` labelled with the evaluation `KhR₂(D)(⊗ vᵢ)` of the enclosed lasagna
diagram `D`, followed by an isotopy of `W` rel `∂W` (Morrison–Walker–Wedrich, Definition 5.4;
Manolescu–Neithalath, §2.2). Prove the equivalent presentations:

- (Manolescu–Walker–Wedrich, Lemma 2.1) for fixed balls `R₁, …, R_c`, one in each component of
  `W`, the relation is generated by multilinearity, isotopy rel `∂W` (moving input balls), and the
  replacement move with `B` one of the `Rⱼ`;
- (Ren–Willis, Definition 2.1) `S₀²(W; L)` is the colimit over the category of skeins in `W` rel
  `L`, whose objects are surfaces outside finitely many balls and whose morphisms are generated by
  isotopy and enclosing balls, of the functor sending a skein to `⊗ᵢ KhR₂(∂Bᵢ, Lᵢ)`.

The same construction applies to `KhR₂(−; R[T])` and to the Lee theory, giving `S₀^{T}(W; L)` and
`S₀^{Lee}(W; L)`.

*Needs:* §§2.3, 3.1; GeometricTopology §3.3.

### 3.3 Gradings

Prove that the relation is homogeneous, so that `S₀²(W; L; R)` is the internal direct sum of its
bidegree parts (`skeinLasagnaModuleBidegree`, `isInternal_skeinLasagnaModuleBidegree`), and that
equivalent fillings have equal homology class, so that

  `S₀²(W; L) = ⨁_{(h, q) ∈ ℤ²} ⨁_{α ∈ H₂^L(W)} S₀^{2}_{h,q}(W; L; α)`,

with `S₀²(W; L) = 0` when `[L] ≠ 0` in `H₁(W; ℤ)` (Morrison–Walker–Wedrich, Remark 5.5;
Manolescu–Walker–Wedrich, (1)–(2)). For the Lee module prove the filtered and `ℤ/4`-graded
analogues.

*Needs:* §§1.1–1.3, 3.2; AlgebraicTopology Layer 2.

### 3.4 Functoriality and gluing

Prove:

- *Diffeomorphisms.* An orientation-preserving diffeomorphism `f : W → W'` with `f(L) = L'` as
  framed links induces an isomorphism `f_* : S₀²(W; L) → S₀²(W'; L')`, acting on labels by the
  naturality of §1.2, functorial in `f`, preserving the bigrading and sending `α` to `f_* α`;
  diffeomorphisms isotopic rel boundary induce equal maps
  (`exists_iso_skeinLasagnaModule_of_diffeomorph_of_link`; `exists_iso_skeinLasagnaModule_of_diffeomorph`
  for `L = ∅`, with the empty filling).
- *Boundary isotopies.* An isotopy of `L` in `∂W` induces an isomorphism by gluing the trace in a
  collar (GeometricTopology §1.3, exterior collars); isotopic isotopies induce equal maps.
- *Gluing.* For `∂W = Y ⊔ Y₀`, `∂Z = −Y ⊔ Y₁` and links `L ⊂ Y`, `Lⱼ ⊂ Yⱼ`, the gluing map
  `Ψ : S₀²(W; L ∪ L₀) ⊗ S₀²(Z; L̄ ∪ L₁) → S₀²(W ∪_Y Z; L₀ ∪ L₁)` is well defined, associative and
  natural; for a fixed filling `G` of `Z` the cobordism maps `Ψ_{Z;G}` compose
  (Manolescu–Walker–Wedrich, (3)–(6)). For a surface `S ⊂ Z` with `n` dots, `Ψ_{Z;S(n•)}` is the
  map of the filling with `n` extra input balls meeting `S` in unknots labelled `X` (their (7)).
- *Tangle gluing.* Let `W = W₁ ∪_P W₂` be cut along a compact three-manifold `P ⊂ W` with
  `∂P ⊂ ∂W` transverse to `L`, so that `W₁`, `W₂` have corners along `∂P` and `L` meets `P` in a
  finite set of points. Build here what this needs, as SurfacesInFourManifolds excludes
  it: surfaces in `Wᵢ` whose boundary is a framed tangle in `∂Wᵢ`, meeting the corner `∂P`
  transversally in those points, with collars compatible with the corner; their isotopy rel
  boundary; and gluing along `P` with corners rounded by GeometricTopology §1.3, extending the
  framings along the collars. Prove Ren–Willis, Proposition 2.5: the sum of the gluing maps over
  all framed tangles in `P` with the given endpoints is surjective onto `S₀²(W; L)`, by isotoping
  a filling transverse to `P` with input balls off `P`. §5.4 uses this along belt spheres.
- *Inclusions.* An inclusion `W ⊂ int W'` with `L = ∅` induces `i_*` by gluing the empty filling
  of `W' ∖ int W`, sending `[∅]` to `[∅]`.
- *Disjoint union.* For every `R`,
  `S₀²(W₁ ⊔ W₂; L₁ ⊔ L₂) ≅ S₀²(W₁; L₁) ⊗_R S₀²(W₂; L₂)`, since every ball lies in one component.

*Needs:* §§3.2–3.3; GeometricTopology §§1.1, 1.3, 3.3; SurfacesInFourManifolds (§§1.3, 6.3 collars and gluing along links).

### 3.5 The space of skeins

Define `Ω(W; L)`, the set of skeins rel `L` modulo isotopy rel boundary and enclosing balls (the
connected components of the skein category of §3.2), and prove Ren–Willis, Theorem 2.13: taking
the homology class is a bijection `Ω(W; L) ≅ H₂^L(W)`. Surjectivity: represent a class by a
surface bounded by `L` (SurfacesInFourManifolds §6.1, representability), and remove small
balls to kill the framing obstruction in `H²(Σ, L)`.
Injectivity: framed cobordism of skeins (their Lemma 2.14, by the elementary moves (i)–(v)), and
an immersed three-manifold in `W° × [0, 1]` cobounding the two skeins, made embedded and framed by
removing neighbourhoods of one-complexes. Deduce that `S₀²(W; L; α)` is a quotient of
`⊗ᵢ KhR₂(∂Bᵢ, Lᵢ)` for any single skein in class `α`, summed over its own replacements.

*Needs:* §§3.2–3.3; SurfacesInFourManifolds (§6.1 representability of relative classes,
§3.3 relative classes of surfaces, §2.4 framings); DeRhamCohomologyAndDuality Layer 5.

### 3.6 Neck cutting

Over a field `k`, prove Manolescu–Neithalath, Lemma 7.2: if an abstract 4-ball `B ⊂ int W`, disjoint
from the input balls of `F`, meets `Σ` in a product `K × [0, 1] ⊂ B³ × [0, 1] ≅ B`, then
`[F] = Σᵢ [F̃(uᵢ)]`, where `F̃(uᵢ)` replaces the neck by two input balls labelled `uᵢ` and `wᵢ` with
`c_K = Σ uᵢ ⊗ wᵢ` (§1.4), independently of the basis. Prove also: adding an input ball meeting no
surface, labelled `1 ∈ KhR₂(∅)`, does not change the class.

*Needs:* §§1.4, 3.2.

**Checks.**
- Cut an unknotted torus in a ball of `W` along a neck `U × [0, 1]`, `U` the `0`-framed unknot.
  The dual bases of `KhR₂(U)` and `KhR₂(Ū)` are `{1, X}` and `{X, 1}`, so `c_U = 1 ⊗ X + X ⊗ 1`.
  The rest of the torus is an annulus joining the two new input balls, which evaluates as
  `u ⊗ w ↦ ε(uw)`; the right side is `(ε(X) + ε(X))[∅] = 2[∅]`, the torus value of §1.2.

## Layer 4: first computations

### 4.1 The ball

For an abstract 4-ball `B` and a framed link `L ⊂ ∂B`, prove that evaluation
`ev : S₀²(B; L) → KhR₂(∂B, L)` is a well-defined isomorphism of bigraded modules, inverse to the
radial filling `v ↦ F_v` (Morrison–Walker–Wedrich, Example 5.6), and that for a framed cobordism
`S ⊂ ∂B × [0, 1]` the gluing map of §3.4 corresponds to `KhR₂(S)` (Ren–Willis, Proposition 2.6).
Hence `S₀²(B⁴; L) ≅ Kh^{h, −q−w(L)}(mL)` by §1.2.

*Needs:* §§2.3, 3.2, 3.4.

### 4.2 Three- and four-handles

Prove Manolescu–Neithalath, Proposition 2.1, with boundary links away from the handles: for an
inclusion `W ⊂ W'` where `W'` is `W` with a `k`-handle attached (GeometricTopology §1.3) away from
`L`, the map `i_*` is surjective for `k = 3` and an isomorphism for `k = 4`, by isotoping surfaces off
the cocore (of dimension `4 − k`) and, for `k = 4`, isotopies too. Deduce `S₀²(X) ≅ S₀²(X ∖ int B⁴)`
for every closed `X`.

*Needs:* §3.4; GeometricTopology §1.3; DeRhamCohomologyAndDuality Layer 5 (parametric
transversality to the cocore).

### 4.3 The four-sphere and the empty filling

The *empty filling* `∅` of `W` with `L = ∅` has class `[∅]` (`emptyFillingClass`) in bidegree
`(0, 0)` and homology class `0`. Prove `S₀²(S⁴; R)` is free of rank one on `[∅]`
(`skeinLasagnaModule_sphere_basis`; Manolescu–Neithalath, Proposition 1.6;
Manolescu–Walker–Wedrich, Corollary 3.5), from §§4.1–4.2 and `KhR₂(∅) = R`. Prove: a closed surface in a ball inside `W` with no input balls is `ε`-evaluated
times `[∅]`; in particular an unknotted torus in a ball equals `2[∅]` and a sphere `0`.

*Needs:* §§1.2, 4.1–4.2.

**Checks.**
- In `S₀²(S⁴; ℤ)`, the class of a local unknotted torus is `2[∅]` and is not zero; over `𝔽₂` it is
  zero. The class of an unknotted sphere is `0` over every ring, consistent with its bidegree
  `(0, −2) ≠ (0, 0)`.

### 4.4 Boundary connected sum and connected sum

Define the boundary connected sum `W₁ ♮ W₂` along chosen 3-balls in `∂W₁ ∖ L₁`, `∂W₂ ∖ L₂` as
`W₁ ⊔ W₂` with a one-handle attached along the two balls (GeometricTopology §1.3). Over a field `k`
prove Manolescu–Neithalath, Theorem 1.4: gluing fillings is an isomorphism
`S₀²(W₁; L₁; k) ⊗ S₀²(W₂; L₂; k) ≅ S₀²(W₁ ♮ W₂; L₁ ∪ L₂; k)`, with inverse defined by cutting along
the cocore ball with §3.6, well defined by tracking one-parameter families (input balls crossing,
and the link cobordism traced on the cocore). Deduce Manolescu–Neithalath, Corollaries 1.5 and 7.3:
for `L` in a ball of `∂W`, `S₀²(W; L; k) ≅ S₀²(W; ∅; k) ⊗ KhR₂(L; k)`; and for the oriented connected
sum `TauCeti.ConnectedSum` of closed or bounded oriented `W₁`, `W₂` along balls inducing opposite
orientations, with its orientation `TauCeti.ConnectedSum.orientation`,
`S₀²(W₁ # W₂; L₁ ∪ L₂; k) ≅ S₀²(W₁; L₁; k) ⊗ S₀²(W₂; L₂; k)`
(`nonempty_iso_skeinLasagnaModule_connectedSum` for closed summands), by removing and refilling balls
(§4.2) and the cut-and-glue description of GeometricTopology §1.4. All isomorphisms preserve
bidegrees and add homology classes.

*Needs:* §§3.4, 3.6, 4.2; GeometricTopology §§1.3–1.4; Tau Ceti `TauCeti.ConnectedSum`,
`TauCeti.ConnectedSum.orientation`, `TauCeti.OrientedConnectedSum`.

**Checks.**
- `S₀²(X # S⁴; k) ≅ S₀²(X; k) ⊗ k`, consistent with `TauCeti.OrientedConnectedSum.nonempty_diffeomorph_sphere`.
- Over `ℤ` the formula fails in general because of `Tor` terms in the Künneth sequence of split
  links; it is stated over fields only.

### 4.5 One-handles away from links

Over a field prove Manolescu–Walker–Wedrich, Lemma 4.1 and Corollary 4.2: attaching one-handles
away from `L` induces an isomorphism, so `S₀²(S¹ × B³; ∅; k) ≅ k` and `S₀²(S¹ × S³; k) ≅ k`, each
spanned by `[∅]`. Prove their Remark 4.3: for a framed link `K` in a ball, the filling `S¹ × K` of
`S¹ × B³` is `χ_{q=1}(KhR₂(K)) · [∅]`, the graded trace of the identity, with Koszul signs; more
generally an endocobordism of `K` gives its graded trace.

*Needs:* §§3.6, 4.4.

**Checks.**
- For `K` the `0`-framed unknot, `S¹ × K` is a torus and the trace of the identity on
  `KhR₂(U) = k{−1} ⊕ k{1}` in homological degree `0` is `2`, matching §4.3.

## Layer 5: handle formulas

### 5.1 Cables and their maps

For a framed oriented link `K ⊂ ∂W` with components `K₁, …, K_n` and `k⁻, k⁺ ∈ ℕⁿ`, define the cable
`K(k⁻, k⁺)`: `k⁻ᵢ` negatively and `k⁺ᵢ` positively oriented parallel copies of `Kᵢ` in its framing
tube, each with the framing of `Kᵢ` (Manolescu–Neithalath, §3.1). Define the braid group action
`βᵢ` of `B_{k⁻ᵢ,k⁺ᵢ}` (braids preserving the first `k⁻ᵢ` punctures) by the cobordisms
`S¹ × (braid)` in the tube, on `S₀²(W; K(k⁻, k⁺) ∪ L)`; the annular cobordism `Zᵢ` creating two
oppositely oriented parallel strands from an unknot, with `χ(Zᵢ) = −1`, and the maps
`ψᵢ^[m](v) := Ψ(Zᵢ)(v ⊗ X^m)` of bidegree `(0, 2m)` (their (7), Remark 3.2). Prove that different
choices of the pair of strands change `ψᵢ` by a braid (their Remark 3.5).

*Needs:* §§1.2, 3.4; FourManifolds §1.4 (framed links); GeometricTopology §1.5 (framing tubes).

### 5.2 Two-handles

For `W'` obtained from `W` by attaching two-handles along a framed link `K ⊂ ∂W` disjoint from `L`
(FourManifolds §1.4, GeometricTopology §1.3), and `(α, η) ∈ H₂^L(W')`, define the *cabled skein
lasagna module*

  `S₀^{2,α}(W; K, L, η) := (⨁_{r ∈ ℕⁿ} S₀²(W; K(r − α⁻, r + α⁺) ∪ L, ηᵣ){−(2|r| + |α|)}) / ∼`

with `α⁺ = max(α, 0)`, `α⁻ = min(α, 0)` componentwise, and `∼` generated by `βᵢ(b)v ∼ v`,
`ψᵢ^[0](v) ∼ 0`, `ψᵢ^[1](v) ∼ v` (Manolescu–Walker–Wedrich, Definition 3.1, at `N = 2`). Prove their
Theorem 3.2: attaching core-parallel disks is an isomorphism onto `S₀²(W'; L, (α, η))`. The case
`W = B⁴`, `L = ∅` is Manolescu–Neithalath, Theorem 1.1, with `S₀²(B⁴; −) = KhR₂` by §4.1. Prove that
the isomorphism is natural for handle slides, comparing through the framed-link moves of
FourManifolds §1.4 (Manolescu–Neithalath, Remark 4.1).

*Needs:* §§4.1, 5.1; FourManifolds §1.4; GeometricTopology §1.3.

**Checks.**
- For the empty attaching link the formula is `S₀²(W; L)` itself.
- The relation `ψᵢ^[1](v) ∼ v` is homogeneous. The cobordism `Zᵢ` is `K(r) × [0, 1]` together
  with a pair of pants from the input unknot to two new parallel strands, so `−χ = 1`; the label
  `X` of the `0`-framed unknot has degree `(0, 1)`; hence `ψᵢ^[1]` has degree `(0, 2)` from the
  summand `r` to the summand `r + eᵢ`, whose shift is lower by `2`.

### 5.3 Three-handles

For `W'` obtained by attaching a three-handle along a sphere `S ⊂ ∂W` disjoint from `L`, with
equator `J` and hemisphere cobordisms `Δ±` from `L ∪ J` to `L`, prove Manolescu–Walker–Wedrich,
Theorem 3.7: `Ψ_{Z;A}` is surjective with kernel the image of `Ψ_{Δ+} − Ψ_{Δ−}`, summed over the
classes `α ≡ α' mod [S]`; so `S₀²(W'; L', α')` is the coequalizer. Prove their Example 3.8 for
`S² × D² ∪ (3-handle) = B⁴`.

*Needs:* §§3.4–3.5, 4.2.

### 5.4 One-handles with links

For `W₁ = ♮ᵐ (S¹ × B³)` and a null-homologous framed `L ⊂ ∂W₁` meeting the belt spheres in `2pᵢ`
points, define the categories `S₀²(B³; P_p)` (objects framed tangles in `(B³, P_p)`, morphisms
`KhR₂(T₂ ∪_{P_p} T̄₁){p}`), their actions on `⨁_L S₀²(W; L)` by gluing (their Lemma 4.6), and prove
Manolescu–Walker–Wedrich, Lemma 4.4 and Theorem 4.7: the gluing maps from
`KhR₂(R ∪ ⊔ᵢ (Tᵢ ⊔ T̄ᵢ); k){Σ pᵢ}` induce an isomorphism from the coinvariants of these actions onto
`S₀²(W₁; L; k)`, and its form as zeroth Hochschild homology for `S¹ × B³` (their Corollary 4.10 and
Definition 4.9). Prove their Theorem 3.10: for a handle decomposition
`W₁ ⊆ W₂ ⊆ W₃ ⊆ W₄`, `S₀²(W₄; L)` is the quotient of the cabled module of `W₁` by the three-handle
coequalizers.

*Needs:* §§3.4, 3.6, 4.4–4.5, 5.2–5.3.

## Layer 6: the gl(2) module

### 6.1 Framing and orientation changes

Prove Ren–Willis, Proposition 2.12: if `L'` is `L` with another framing,
`S₀²(W; L') ≅ S₀²(W; L){−w(L', L)}`, by adding input balls near `L` meeting the surface in disks
and pushing the framing change into them. Prove the orientation change formula: for `L` with the
orientation of a sublink reversed, `KhR₂(L, o) ≅ KhR₂(L)[·]{·}` with the shifts of Ren–Willis,
(10), by transporting the regrading of KhovanovHomology §5.5 (which owns the unframed statement)
through the comparison of §1.2 and the change of `w` of §1.1; and its lasagna form (Ren–Willis,
(16)) on two-handlebodies.

*Needs:* §§1.1–1.2, 3.4, 5.2; KhovanovHomology §5.5.

### 6.2 Symmetric group actions on cables

Prove Grigsby–Licata–Wehrli, Proposition 9, for `KhR₂` of cables of a framed knot in `S³`
(Manolescu–Neithalath, Proposition 3.6 and Remark 3.7): `β(σᵢ) = id + Ẑ(i) ∘ Ẑ^r(i) = β(σᵢ⁻¹)`, so
the braid group action factors through the symmetric group. Deduce Manolescu–Neithalath,
Proposition 3.8, with `KhR₂` in place of `Kh` (Ren–Willis, Proposition 2.10 and footnote 10): when
`2` is invertible in `R`, the relations of §5.2 reduce to `S_{2r+|α|}`-invariance and `ψ^[1] ∼ id`,
using that `Ẑ^r ∘ Ẑ` is `2 · id` (the torus value).

*Needs:* §§1.2, 5.1–5.2.

### 6.3 Disk bundles: `S² × D²`

Prove Manolescu–Neithalath, Theorem 1.2 at `N = 2`: `S₀²(S² × D²; ∅)` is supported in homological
degree `0`, is a commutative ring under the boundary sum `S² × D² ♮_{S² × I} S² × D² ≅ S² × D²`, and
for every class `α ∈ ℤ`, `S₀^{2}_{0,q}(S² × D²; ∅; α) ≅ ℤ` for `q = −2k`, `k ≥ 0`, and `0` otherwise.
The proof uses the cables of the `0`-framed unknot, which are unlinks, and their Lemma 5.1 (the
braid action on unlinks factors through the permutation of tensor factors).

*Needs:* §§5.2, 6.2.

**Checks.**
- In class `0`, degree `(0, 0)` contains `[∅]`. In class `1`, the sphere `S² × {0}` with one dot
  has degree `(0, 0)` and without dots `(0, −2)`, both allowed by the theorem; the sphere lies in no
  ball, so the vanishing of §4.3 does not apply to it.

## Layer 7: the Lee module and lasagna `s`-invariants

### 7.1 Canonical generators of framed links

For a framed oriented link `L` and an orientation `o` of its underlying unoriented link, define the
canonical Lee generator `x_o ∈ KhR_Lee(L)` from Lee's generator `[s_o]` of
EquivariantKhovanovHomology §5.3, transported through the identification of the Lee specialization
of GlNLinkHomologyFunctoriality §§7.1–7.2 and the mirror of §1.2, with the normalization of
Ren–Willis, Appendix B. Prove Ren–Willis, Proposition 2.8: `x_∅ = 1`; for the `n`-framed unknot
`x_o = a`, `x_ō = b` (with `a = (1 + X)/2`, `b = (1 − X)/2`) shifted by `{−n − 1}`; `x_o` has
homological degree `−2 lk(L₊(o), L₋(o))`; the `ℤ/4` degrees of `x_o ± x_ō`; and the exact cobordism
formula `KhR_Lee(S)(x_o) = 2^{n(S)} Σ_{O|_L = o} (−1)^{n(S₋(O))} x_{O|_{L'}}`, with
`n(Σ) = (−χ(Σ) + #∂₊Σ − #∂₋Σ)/2`. The exact scalars come from the honest functoriality and the
simple resolutions of GlNLinkHomologyFunctoriality §4.3, refining the unit multiples of
EquivariantKhovanovHomology §5.4. Define `s_gl2(L) := q(x_{o_L}) − 1` and prove
`s_gl2(L) = −s(mL) − w(L)` for Rasmussen's `s` of EquivariantKhovanovHomology Layer 7
(Ren–Willis, (13)).

*Needs:* §§1.2–1.3; GlNLinkHomologyFunctoriality §§4.3, 7.1–7.2; EquivariantKhovanovHomology §§5.3–5.4,
Layer 7.

### 7.2 The Lee skein lasagna module

Define double classes `H₂^{L,×2}(X)` (pairs `(α₊, α₋)` with `∂α± = Σ ε_{i,±}[Lᵢ]`,
`ε_{i,+} + ε_{i,−} = 1`), double skeins and canonical Lee lasagna fillings (Ren–Willis,
Definitions 4.2, 4.7; `leeSkeinLasagnaModule`, `leeCanonicalGenerator` for `L = ∅`). Prove their
Theorem 4.1 (`exists_basis_leeSkeinLasagnaModule` for `L = ∅`): `S₀^{Lee}(X; L)` has basis the canonical generators
`x_{α₊,α₋}`, one for each double class, with homological degree `−2α₊ · α₋`, homology class
`α₊ + α₋`, the `ℤ/4` degrees of `x_{α₊,α₋} ± x_{α₋,α₊}` and the relation between their filtration
degrees. Prove their Theorem 4.9 on cobordism maps of canonical generators.

*Needs:* §§3.4–3.5, 7.1.

### 7.3 Lasagna `s`-invariants

Define `s(X; L; α) := q(x_{α,0}) ∈ ℤ ∪ {−∞}` for `α ∈ H₂^L(X)` (`lasagnaSInvariant` for `L = ∅`;
Ren–Willis, Definition 4.10). Prove their Theorem 4.11, items (0) to (6): (0) the value on the
empty manifold; (1) `s(B⁴; L) = s_gl2(L) + 1 = −s(mL) − w(L) + 1`; (2) the symmetries under
exchanging the two classes of a double class and under orientation reversal of `L`; (3) the
parity of `s`; (4) additivity under disjoint union, boundary connected sum and connected sum;
(5) the formula for the reduced boundary sum along framed intervals of components; and (6) the
genus bound for an unframed surface across a gluing, with the quantum degree
`−χ(S) + χ(T₀) − [S]²` of an unframed gluing (their (17)).

*Needs:* §§4.4, 7.2.

### 7.4 Genus bounds and embeddings

Prove Ren–Willis, Corollaries 4.15–4.19: for a properly embedded `S ⊂ X` with `∂S = L`,
`2g(S) ≥ s(X; L; [S]) + [S]² − #L`; for closed embedded `S`, `2g(S) ≥ s(X; [S]) + [S]²`, hence the
genus function satisfies `g(X; α) ≥ (s(X; α) + α²)/2`; for an inclusion `i : X → X'`,
`s(X'; i_*α) ≤ s(X; α)` (`lasagnaSInvariant_map_le`); and `s(X; 0) ≤ 0` (`lasagnaSInvariant_zero_le`). Recover Rasmussen's slice
genus bound for `X = B⁴` (Rasmussen, Theorem 1).

*Needs:* §7.3; SurfacesInFourManifolds (genus and homology class of embedded surfaces).

**Checks.**
- `s(S⁴; 0) = 0`: the empty filling `x_{0,0} = [∅]` has filtration degree `0` and spans
  `S₀^{Lee}(S⁴)`.
- For the `0`-framed unknot `U`, `x_o = a` has filtration degree `1` (§1.3), so `s_gl2(U) = 0` and
  `s(B⁴; U) = 1 = −s(U) − 0 + 1`.

## Layer 8: blob homology

### 8.1 Fields and local relations

For `W` and `L`, the *fields* `F(W; L)` are the `R`-module of §3.1 before the relation, the direct
sum over (input balls, surface) of the tensor products of labels. For an abstract 4-ball `B` and a
link `c ⊂ ∂B`, the *local relations* `U(B; c) := ker(ev : F(B; c) → KhR₂(∂B, c))`. Prove that local
relations form an ideal under gluing (a field glued to a local relation, along part of the
boundary, is a local relation of the bigger ball), by §2.3.

*Needs:* §§2.3, 3.1, 4.1.

### 8.2 The blob complex

A *blob* in `W` is an abstract 4-ball embedded in `W` as the image of a smooth embedding of the
closed unit ball, either in `int W` or equal to `W` when `W` is itself an abstract 4-ball. A
*configuration of `k` blobs* is an ordered family of blobs, any two disjoint or nested. A field is
*split* along a configuration when its surface is transverse to every blob boundary and its input
balls are disjoint from blob boundaries. Define `B_k(W; L)` as the sum over configurations of the
tensor product of the local relations on twig blobs (blobs containing no other blob) and the
fields of the complementary regions, modulo reordering by the sign of the permutation, with
differential `∂ = Σᵢ (−1)^{i+1}` (forget the `i`-th blob) (`blobComplex`; Morrison–Walker, Definitions 3.1.4–3.1.6,
with smooth balls in place of their gluing decompositions). Prove `∂² = 0`, functoriality under
diffeomorphisms of pairs, the disjoint union isomorphism `B_*(W₁ ⊔ W₂) ≅ B_*(W₁) ⊗ B_*(W₂)` with the
Koszul convention, and the gluing chain map `B_*(W) → B_*(W_gl)` (their Properties 1.3.1–1.3.3,
Proposition 3.2.4). Write `S_i²(W; L) := H_i(B_*(W; L))`.

*Needs:* §8.1; Mathlib `ChainComplex`, `HomologicalComplex.homology`.

### 8.3 Zeroth homology and the ball

Prove `H₀(B_*(W; L)) ≅ S₀²(W; L)` (`blobComplexHomologyZeroIso`; Morrison–Walker, Proposition 3.1.1), comparing the image of
`B₁` with the relation of §3.2 by fragmenting every isotopy of `W` rel `∂W` into isotopies supported
in balls (GeometricTopology §3.3). Over a field, prove the contractibility of the ball
(Morrison–Walker, Proposition 3.2.1): for an abstract 4-ball `B`, the projection
`B_*(B; L) → KhR₂(∂B, L)` is a chain homotopy equivalence, with homotopy adding `B` as an outermost
blob; so `S_i²(B; L) = 0` for `i > 0` and `S₀²(B; L) = KhR₂(∂B, L)`. Prove that disjoint unions of
balls have contractible blob complexes over a field (their Corollary 3.2.2).

*Needs:* §§4.1, 8.2; GeometricTopology §3.3.

**Checks.**
- For `W = B⁴` and `L = ∅`, `B_*(B⁴)` is quasi-isomorphic to `k` in degree `0`. A blob around a
  local sphere filling is a one-blob diagram (the sphere evaluates to `0`, so it is a local
  relation) whose boundary is the sphere filling; so `[sphere] = 0` in `H₀`, as in §4.3.

### 8.4 Beyond this roadmap

The action of singular chains on the diffeomorphism group on the blob complex
(Morrison–Walker, Theorem 5.2.1), the `A∞` gluing formula (their Theorem 7.2.1), the product
formula, the comparison with Morrison–Walker's general definition through gluing decompositions,
the skein exact triangle on blob homology, and homotopy-coherent lasagna theories are the subject of
a future roadmap. Contributors should not attempt them from this roadmap.

## Scope and ownership

**This roadmap owns** the framed normalization `KhR₂` of gl(2) link homology and its framing
number, relative self-intersection, duality and copairing (Layer 1); the lasagna operad and the
lasagna algebra structure on `KhR₂` (Layer 2); lasagna fillings, the skein lasagna module, its
presentations, gradings, functoriality, gluing (including surfaces with tangle boundary at the corners of a cut), the space of skeins and neck cutting (Layer 3); the
ball, three- and four-handle, four-sphere, empty-filling, connected-sum and one-handle results
(Layer 4); the cabled modules and the two-, three- and one-handle formulas (Layer 5); the gl(2)
framing and orientation changes, the symmetric group action on cables and `S² × D²` (Layer 6); the
normalized Lee generators of framed links, the Lee skein lasagna module and the lasagna
`s`-invariants with their genus bounds (Layer 7); and the blob complex of lasagna fields with its
zeroth homology and the ball computation (Layer 8).

**Owned elsewhere and consumed.**

- GlNLinkHomologyFunctoriality owns the gl(N) theory of oriented links (used here at `N = 2`), its honest functoriality,
  the `T`-family and its Lee specialization, the comparison with Khovanov homology, the
  sweep-around move, the functor on abstract 3-balls and 3-spheres (including Morrison–Walker–Wedrich,
  Lemma 4.7, and Theorem 4.9) and monoidality. It uses no framings; their normalization is §1.2
  here.
- EquivariantKhovanovHomology owns Lee's theorem, the Lee generators up to units and Rasmussen's
  invariant.
- SurfacesInFourManifolds owns framed embedded surfaces in four-manifolds, their isotopy,
  push-offs, normal Euler numbers and gluing.
- FourManifolds owns framed-link two-handlebodies, their homology bases and Kirby moves (§1.4).
  The skein lasagna module is defined without a handle decomposition, so the handle formulas of
  Layer 5 hold for every decomposition and need no Cerf theory; the CerfTheory roadmap is not a
  supplier.
- Links in `S¹ × S²` and their homology are the AnnularKhovanovHomology roadmap's (§§7.3–7.4);
  one-handles are treated here through the coinvariants of §5.4, which do not use it.
- GeometricTopology owns collars, gluing, handle attachment, connected sum, tubular neighbourhoods
  and isotopy extension (Layers 1 and 3), and linking numbers (§4.3).

**Out of scope, with no owner.** gl(N) skein lasagna modules for `N ≥ 3` (they need gl(N)
functoriality and the gl(N) sweep-around move, which no roadmap builds; the constructions of Layers
2–5 and 8 apply verbatim once they exist). Computations needing Rozansky's categorified projectors
or Khovanov's center theorem: Manolescu–Neithalath, Theorem 1.3 (disk bundles `D(p)`, `p ≠ 0`, and
`ℂP²`), the knot-trace computations of Ren–Willis, and
Manolescu–Walker–Wedrich, Theorem 1.5(b)–(c) and Theorem 4.23 (infinite dimensionality for
`S¹ × B³`). The material of §8.4.

## Exact supplier contracts

### From Mathlib

- `ModuleCat`, `TensorProduct`, `DirectSum.IsInternal`, `Submodule`, `Module.Basis`, `WithBot`.
- `ChainComplex`, `HomologicalComplex.homology`, `Homotopy`, `HomotopyEquiv`.
- `AlgebraicTopology.singularHomologyFunctor`, `TopCat.of`.
- `Diffeomorph`, `IsManifold`, `ChartedSpace`, `ModelWithCorners.boundary`, `Metric.sphere`,
  `EuclideanSpace`, `Circle`, `Topology.IsOpenEmbedding`, `IsLocalDiffeomorph`.

### From Tau Ceti

- `TauCeti.SmoothLinkEmbedding`, `TauCeti.SmoothEmbedding`: links and framing tubes.
- `TauCeti.Manifold.Orientation`, `TauCeti.Manifold.Orientation.IsOrientationPreservingAt`:
  orientations and orientation-preserving maps.
- `TauCeti.boundaryChartedSpace`, `TauCeti.isManifold_boundary`: the boundary as a manifold.
- `TauCeti.ConnectedSum`, `TauCeti.ConnectedSum.orientation`, `TauCeti.OrientedConnectedSum`,
  `TauCeti.OrientedConnectedSum.nonempty_diffeomorph_sphere`: connected sums and their
  orientations (§4.4).

### From GlNLinkHomologyFunctoriality

All at rank `N = 2`.

- §4.3: simple resolutions at the Lee specialization (for the exact scalars of §7.1).
- §§6.2–6.3: the functor on links in `ℝ³` over every coefficient ring, monoidality for split links,
  closed-surface values.
- §§7.4–7.5: the circle algebra, `ε(1) = 0`, `ε(X) = 1`, `Δ`, at `T = 0` and in the `T`-family, the
  `T`-family functor, and the rank-two closed-surface values (sphere `0`, dotted sphere `1`, torus
  `2`).
- §§7.1–7.3: the comparison with Khovanov homology and the Bar-Natan complexes over `Λ₂`.
- §§8.1–8.3: links in abstract 3-balls and 3-spheres, cobordisms in abstract `ℝ³ × [0, 1]` and
  `S³ × [0, 1]`, the sweep-around move, and the monoidality of their Proposition 4.15, for every
  coefficient ring with a map from `Λ₂` (in particular `ℤ`, `R`, `R[T]` and the Lee specialization
  over `ℚ`).

### From EquivariantKhovanovHomology

- §5.3 (Lee's theorem and the generators `[s_o]`), §5.4 (their behaviour under cobordisms up to
  units), Layer 7 (Rasmussen's invariant and the slice genus bound).

### From SurfacesInFourManifolds

- §§1.2–1.3 (neat embeddings of compact oriented surfaces in compact oriented four-manifolds,
  compatible collars), §2.4 (normal framings as data), §3.2 (the normal Euler number relative to
  boundary framings), §3.3 (relative homology classes of surfaces), §3.4 (Euler characteristic
  bookkeeping), §§4.1–4.2 (push-offs along framings and parallel copies), §§5.1–5.2 (isotopy rel
  boundary and ambient isotopy extension), §§6.1–6.3 (surfaces bounded by links, link cobordisms
  in `S³ × [0, 1]` and surfaces in `B⁴`, gluing along boundary links), §7.2 (surfaces in the
  four-ball as capped link cobordisms).
- §6.1 also supplies the representability of classes of `H₂(W, L)` with boundary `[L]` by
  surfaces bounded by `L`, used in §3.5.
- Surfaces with tangle boundary meeting the corners of a cut are excluded there; the *tangle
  gluing* target of §3.4 builds them here.

### From FourManifolds

- §1.4: framed-link two-handlebodies, the basis of `H₂` by capped cores, the framed linking matrix
  and handle slides.

### From GeometricTopology

- §1.1 (collars), §1.2 (ball complements), §1.3 (gluing, face gluing, handle attachment, exterior
  collars), §1.4 (connected sum and its cut-and-glue description), §1.5 (tubular neighbourhoods),
  §3.3 (isotopy extension and its relative and parametric forms), §4.3 (linking numbers).

### From other roadmaps

- AlgebraicTopology Layer 2 (relative singular homology), Layer 3 (excision), §6.3 (fundamental classes of
  compact manifolds with boundary), §6.4 (Poincaré–Lefschetz duality).
- DeRhamCohomologyAndDuality Layer 5 (finite-parameter relative transversality).
- DifferentialGeometry Layer 5 (boundary orientation).
- KhovanovHomology §5.4 (the mirror image), §5.5 (the regrading under reversal of a component).

## References

- [Morrison–Walker–Wedrich, *Invariants of 4-manifolds from Khovanov–Rozansky link homology*, Geom. Topol. 26 (2022), arXiv:1907.12194][mww].
- [Manolescu–Neithalath, *Skein lasagna modules for 2-handlebodies*, J. Reine Angew. Math. 788 (2022), arXiv:2009.08520][mn].
- [Manolescu–Walker–Wedrich, *Skein lasagna modules and handle decompositions*, Adv. Math. 425 (2023), arXiv:2206.04616][mww2].
- [Ren–Willis, *Khovanov homology and exotic 4-manifolds*, arXiv:2402.10452][rw].
- [Morrison–Walker, *Blob homology*, Geom. Topol. 16 (2012), arXiv:1009.5025][mw].
- [Grigsby–Licata–Wehrli, *Annular Khovanov homology and knotted Schur–Weyl representations*, Compos. Math. 154 (2018), arXiv:1505.04386][glw].
- [Beliakova–Hogancamp–Putyra–Wehrli, *On the functoriality of sl(2) tangle homology*, Algebr. Geom. Topol. 23 (2023), arXiv:1903.12194][bhpw].
- [Rasmussen, *Khovanov homology and the slice genus*, Invent. Math. 182 (2010), arXiv:math/0402131][ras].

[mww]: https://arxiv.org/abs/1907.12194
[mn]: https://arxiv.org/abs/2009.08520
[mww2]: https://arxiv.org/abs/2206.04616
[rw]: https://arxiv.org/abs/2402.10452
[mw]: https://arxiv.org/abs/1009.5025
[glw]: https://arxiv.org/abs/1505.04386
[bhpw]: https://arxiv.org/abs/1903.12194
[ras]: https://arxiv.org/abs/math/0402131
