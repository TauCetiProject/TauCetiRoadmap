# Roadmap: skein lasagna modules

**Summary.** Khovanov–Rozansky gl(N) homology is an invariant of links in the three-sphere,
functorial under surfaces in `S³ × [0, 1]`. Morrison, Walker and Wedrich integrate such a theory over
a four-manifold, and their construction uses nothing about the theory beyond functoriality in
three-spheres and monoidality. This roadmap therefore takes as its parameter a *functorial link
homology in 3-spheres* `𝓗` over a commutative ring `R` (§1.2): `R`-modules `𝓗(S, L)` for framed
oriented links in abstract three-spheres, maps for framed surfaces in abstract `S³ × [0, 1]`
up to isotopy rel boundary, and monoidality under split union. A *lasagna filling* of a compact
oriented smooth four-manifold `W`, with a framed oriented link `L` in its boundary, is a finite set of
disjoint small four-balls `Bᵢ` in the interior of `W` (the *input balls*), a framed oriented surface
`Σ` properly embedded in `W ∖ ⋃ int Bᵢ` with `Σ ∩ ∂W = L` and `Σ ∩ ∂Bᵢ = Lᵢ`, and a label
`vᵢ ∈ 𝓗(∂Bᵢ, Lᵢ)` for each ball. The *skein lasagna module* `S₀^𝓗(W; L)` is the `R`-module spanned by
lasagna fillings, multilinear in the labels, modulo one relation: a filling may be replaced by one
in which a ball containing some of its input balls becomes a single input ball, labelled by the
value of the cobordism map on the enclosed labels, followed by an isotopy rel boundary. It is graded
by the relative homology class `H₂^L(W)` of the filling and, when `𝓗` is graded, by the degrees of
`𝓗`. It is the zeroth homology of the blob complex of lasagna fillings.

The instances are the framed gl(N) homologies `KhR_N` of Morrison–Walker–Wedrich for every `N ≥ 2`,
with modules `S₀^N(W; L) := S₀^{KhR_N}(W; L)`, their equivariant versions over the equivariant ring
`Λ_N` and every specialization of it, the deformed (filtered) versions, and at `N = 2` the
`T`-family and Lee's theory. The headline theorems, for every commutative ring `R`, are these.

- *Invariance.* `S₀^𝓗(W; L)` is functorial under orientation-preserving diffeomorphisms of pairs,
  isotopic diffeomorphisms rel boundary inducing the same map, and under gluing of four-manifolds
  along closed three-manifolds carrying surfaces.
- *The ball and the four-sphere.* For a framed link `L` in `S³ = ∂B⁴`, evaluation of fillings is an
  isomorphism `S₀^𝓗(B⁴; L) ≅ 𝓗(L)`. Hence `S₀^𝓗(S⁴) ≅ R`, spanned by the class of the empty
  filling; more generally `S₀^𝓗(X) ≅ S₀^𝓗(X ∖ int B⁴)` for every closed `X`. For `KhR₂` in bidegree
  `(h, q)` the ball module is ordinary Khovanov homology `Kh^{h, −q−w(L)}` of the mirror of `L`,
  `w(L)` the writhe, the linking number of `L` with its framing push-off.
- *Products.* If `𝓗` is over a field `k` and its monoidality maps are isomorphisms, `S₀^𝓗` turns
  disjoint unions, boundary connected sums and interior connected sums into tensor products:
  `S₀^𝓗(W₁ # W₂; L₁ ⊔ L₂) ≅ S₀^𝓗(W₁; L₁) ⊗ S₀^𝓗(W₂; L₂)`. This holds for every `KhR_N` over a field.
- *Handles.* Attaching a four-handle does not change the module and attaching a three-handle takes
  a coequalizer of two hemisphere maps (Manolescu–Walker–Wedrich). For a two-handlebody the module
  is the *cabled* homology of the attaching link: the direct sum of the homologies of its cables,
  modulo the braid group actions and the annular cobordism maps (Manolescu–Neithalath). If `𝓗` is
  over a field `k` and its monoidality maps are isomorphisms, one-handles are cut along their
  cocores and give coinvariants of tangle categories, and `S₀^𝓗(S¹ × S³) = k`.
- *Computations for gl(N).* `S₀^N(S² × D²)` is the Laurent polynomial ring
  `ℤ[A₁, …, A_{N−1}, A₀, A₀⁻¹]` in homological degree `0`, with `A_k` of quantum degree `−2k` and
  homology class `1` (Manolescu–Neithalath); at `N = 2` each homology class part is `ℤ` in each
  bidegree `(0, −2k)`, `k ≥ 0`, and zero elsewhere.
- *Lee theory and genus bounds.* Over `ℚ` the gl(2) Lee skein lasagna module of a closed `X` has a
  basis of canonical generators indexed by pairs of classes in `H₂(X; ℤ)`. Their quantum filtration
  degrees define the lasagna `s`-invariants `s(X; α)` of Ren and Willis, with the genus bound
  `2g(Σ) ≥ s(X; [Σ]) + [Σ]·[Σ]` for every closed embedded surface `Σ ⊂ X`, `s(X; 0) ≤ 0`, and
  `s(X'; i_*α) ≤ s(X; α)` for an inclusion `X ⊂ X'`.
- *Blob homology.* The blob complex `B_*(W; L)` built from lasagna fillings has `H₀ = S₀^𝓗(W; L)`;
  for the ball it is quasi-isomorphic, over a field, to `𝓗(L)` in degree zero.

The GlNLinkHomologyFunctoriality roadmap supplies the honest gl(N) link homology of `1`-labelled
oriented links in abstract three-spheres, at every rank and over the equivariant ring, functorial
under surfaces in abstract `S³ × [0, 1]` thanks to the sweep-around move; §1.3 here adds the framed
normalization of Morrison–Walker–Wedrich. The EquivariantGlNLinkHomology roadmap supplies the
specializations of `Λ_N` and the quantum filtration of the deformed theories. The
SurfacesInFourManifolds roadmap supplies embedded framed surfaces in four-manifolds, their isotopies,
push-offs and normal Euler numbers. [FourManifolds](../FourManifolds/README.md) supplies framed-link
two-handlebodies and [GeometricTopology](../GeometricTopology/README.md) collars, gluing, handle
attachment and connected sum. The EquivariantKhovanovHomology roadmap supplies Lee's theorem and
Rasmussen's invariant for the gl(2) Lee layer.

Layer 1 defines functorial link homologies in 3-spheres, the framed gl(N) theories `KhR_N` with their
equivariant, deformed and Lee versions, and duality. Layer 2 makes any `𝓗` a lasagna algebra: an
algebra over the operad of four-balls with holes and surfaces. Layer 3 defines lasagna fillings and
the module, with its gradings, functoriality and the neck-cutting lemma. Layer 4 computes the ball,
the four-sphere and the effect of three- and four-handles, and proves the tensor product formulas.
Layer 5 proves the handle formulas. Layers 2–5 and 8 hold for every `𝓗`. Layer 6 specializes to
gl(N): framing changes, unlinks and `S² × D²` at every rank, and the symmetric group actions on
cables at rank two. Layer 7 is the gl(2) Lee module and the lasagna `s`-invariants, and Layer 8 the
blob complex.

## Conventions

1. **Manifolds.** Smooth means `C^∞`. A four-manifold is a compact, Hausdorff, second countable
   smooth manifold `W` with Mathlib's carriers (`ChartedSpace`, `IsManifold`), modelled on `𝓡∂ 4`
   when it has boundary and on `𝓡 4` when closed, with an orientation
   `TauCeti.Manifold.Orientation I W (Fin 4)` as data. Boundaries carry Tau Ceti's boundary
   charts (`TauCeti.boundaryChartedSpace`) and the outward-normal-first boundary orientation of
   DifferentialGeometry Layer 5. Corners arising from gluing along parts of the boundary are
   handled by GeometricTopology §1.3; surfaces meeting such corners are §3.4's tangle gluing. `−W`
   is `W` with the opposite orientation.
2. **Abstract spheres and balls.** An *abstract 3-sphere* is a closed oriented three-manifold
   admitting an orientation-preserving diffeomorphism to the round `S³`, the diffeomorphism not
   chosen; an *abstract 3-ball* is an oriented three-manifold admitting an orientation-preserving
   diffeomorphism to `ℝ³`; an *abstract 4-ball* is an oriented four-manifold with boundary admitting
   an orientation-preserving diffeomorphism to `D⁴`; an *abstract `S³ × [0, 1]`* and an *abstract
   `ℝ³ × [0, 1]`* likewise (GlNLinkHomologyFunctoriality §§8.1, 8.3). The boundary of an abstract
   4-ball is an abstract 3-sphere, and `S ∖ {p}` is an abstract 3-ball for `p` in an abstract
   3-sphere `S`.
3. **Framed links.** A framed oriented link with `n` labelled components in an oriented
   three-manifold `Y` is a Tau Ceti `TauCeti.SmoothLinkEmbedding` together with, for each component
   `Kᵢ`, a smooth embedding `τᵢ : S¹ × ℝ² → Y` with `τᵢ(z, 0) = Kᵢ(z)`, the images pairwise disjoint.
   The framing push-off of `Kᵢ` is `z ↦ τᵢ(z, e₀)`. Two framings of the same link are identified
   when their push-offs are isotopic in the complement of the link.
   A link in the boundary of `W` is a framed link in `∂W`, its underlying link a
   `TauCeti.SmoothLinkEmbedding (𝓡 3) ((𝓡∂ 4).boundary W) n` as in SurfacesInFourManifolds §6.1.
   Links may be empty. A *framed tangle* in a compact oriented three-manifold `M` rel a finite set
   `E ⊂ ∂M` of signed points is an oriented tangle rel `E` (KnottedSurfaceMovies §1.1) with a
   framing: a nowhere-vanishing normal vector field along it, equal on the collar of `∂M` to the
   product of a tangent vector of `∂M` fixed at each point of `E`, two framings being identified
   when they are homotopic rel `E` through such fields. Framed tangles are compared by isotopy rel
   boundary carrying the framings along, and glue along common boundary points into framed tangles
   and framed links (KnottedSurfaceMovies §1.3).
4. **Linking and the writhe.** For a framed link `L` in an abstract 3-sphere `S`, `lk_S`
   is the linking number of GeometricTopology §§4.1, 4.3 transported along any orientation-preserving
   diffeomorphism `S ≅ S³` (it does not depend on the choice). The *writhe* is
   `w_S(L) := lk_S(L, L^f) = Σᵢ frᵢ + 2 Σ_{i<j} lk_S(Kᵢ, Kⱼ)` (Ren–Willis, §2.3, after (9)), the
   writhe of any diagram whose blackboard framing is the given one, where `L^f` is the push-off and
   `frᵢ = lk_S(Kᵢ, Kᵢ^f)` is the framing coefficient of `Kᵢ`. It satisfies `w_{−S}(L) = −w_S(L)`.
   For framings `f, f'` of the same link, `w(L', L) := w_S(L, f') − w_S(L, f) = Σᵢ (fr'ᵢ − frᵢ)`.
5. **Surfaces.** Surfaces are compact oriented smooth surfaces, possibly disconnected, possibly
   with closed components, possibly empty, properly and neatly embedded, with a normal framing
   (a trivialization of the normal bundle) restricting on each boundary link to its framing. They
   are the framed surfaces of the SurfacesInFourManifolds roadmap. A surface in an abstract
   `S³ × [0, 1]` whose boundary is `−L₀ ⊔ L₁` (outward normal first) is a cobordism from `L₀` to
   `L₁`. In a filling, `Σ ⊂ W ∖ ⋃ int Bᵢ` is a cobordism from `⊔ Lᵢ ⊂ ⊔ ∂Bᵢ` to `L ⊂ ∂W`; each
   `∂Bᵢ` carries the boundary orientation of `Bᵢ`.
6. **Gradings.** Every functorial link homology carries a homological degree `h ∈ ℤ`, preserved by
   cobordism maps. A *graded* one also carries a degree in an abelian group `Γ` (for gl(N),
   `Γ = ℤ`, the quantum degree `q`) with an element `γ_𝓗 ∈ Γ` such that the map of `Σ` is
   homogeneous of degree `χ(Σ) γ_𝓗`; a *filtered* one carries an increasing `ℤ`-filtration with
   the map of `Σ` filtered of degree `χ(Σ) γ_𝓗` (§1.2). The shift `{l}` raises quantum degrees by
   `l`: `(M{l})^{h,q} = M^{h,q−l}` (Manolescu–Neithalath, §2.1). `KhR_N` is in the normalization of
   Morrison–Walker–Wedrich: the `0`-framed unknot has `KhR_N(U) = R[X]/(X^N){1 − N}`, with `X^k` in
   bidegree `(0, 1 − N + 2k)`, counit `ε(X^{N−1}) = 1` and `ε(X^k) = 0` for `k < N − 1`; a framed
   cobordism `Σ` induces a map of bidegree `(0, (1 − N)χ(Σ))`, so `γ_{KhR_N} = 1 − N`, and each dot
   adds `2` (Manolescu–Neithalath, §2.1). Relative to the quantum degree `j` of KhovanovHomology and
   GlNLinkHomologyFunctoriality (in which the unknot class `1` has degree `N − 1` and cobordism maps
   have degree `(N − 1)χ`), `q = −j − (N − 1)w` (§1.3). In `j`, `X` and `T` have degrees `−2` and `−4`,
   as in KhovanovHomology and EquivariantKhovanovHomology; `q` is the published lasagna
   normalization, kept because the handle formulas and `s`-invariants of Manolescu–Neithalath and
   Ren–Willis are stated in it.
7. **Degree of a filling.** `deg F := Σᵢ deg vᵢ + χ(Σ) γ_𝓗` for homogeneous labels; for `KhR_N`,
   `deg F = Σᵢ deg vᵢ + (0, (1 − N)χ(Σ))` (Morrison–Walker–Wedrich, Definition 5.3).
8. **Coefficients.** `R` is a commutative ring. For gl(N), `KhR_N(−; R)` is the homology of the
   complex with coefficients in `R`, not `KhR_N(−; ℤ) ⊗ R`. Tensor product formulas are over a field
   `k`. The Lee theory is over `ℚ`.
9. **Homology classes.** `H₂^L(W) := ∂⁻¹[L] ⊆ H₂(W, L; ℤ)` for the boundary map
   `∂ : H₂(W, L; ℤ) → H₁(L; ℤ)` and the fundamental class `[L]` of the oriented link. It is empty
   when `[L] ≠ 0` in `H₁(W; ℤ)`, and otherwise a torsor under `H₂(W; ℤ)`, which injects into
   `H₂(W, L; ℤ)` because `H₂(L) = 0`. For `α, β ∈ H₂^L(W)`, the product `α · β ∈ ℤ` counts
   intersections of transverse representatives, one pushed off the other along the framing of `L`
   (Ren–Willis, §2.4, after Proposition 2.10); on `H₂(W)` it is the intersection form.
10. **Names.** `S₀^𝓗` is the module of a functorial link homology `𝓗`, `S₀^N := S₀^{KhR_N}`, so that
    `S₀²` is the gl(2) module. The headline targets are not statable against the pinned
    libraries, so `Suggested.lean` declares nothing and its docstring names the missing carriers;
    all targets are described in prose. Suggested home: `TauCeti/LowDimTopology/Lasagna/`.

## Layer 1: functorial link homologies and the framed gl(N) theories

### 1.1 The writhe and framed cobordisms

Define `w_S(L)` (Conventions 4) for framed links in abstract 3-spheres and prove: invariance under
orientation-preserving diffeomorphisms of pairs and under framed isotopy; additivity under split
disjoint union; `w_{−S}(L) = −w_S(L)`; the framing-change formula; and the effect of reversing the
orientation of a component `Kᵢ`, which changes `w` by `−4 lk(Kᵢ, L ∖ Kᵢ)`.

For an (unframed) surface `Σ` in an abstract `S³ × [0, 1]` from `L₀` to `L₁`, let
`e(Σ) := e(Σ; φ)` be the relative normal Euler number of SurfacesInFourManifolds §3.2, for the
boundary section `φ` given by the framings of `L₀` and `L₁` (for closed `Σ`, the normal Euler
number of its §3.1). By that section it is the intersection number of `Σ` with its push-off along
a transverse section extending `φ`, and the boundary framings extend to a normal framing of `Σ`
exactly when its value on each component of `Σ` is `0`; by SurfacesInFourManifolds §6.3 it
is additive under composition. Prove `e(Σ) = w(L₁) − w(L₀)` (SurfacesInFourManifolds §3.2 proves
the four-ball case `e = lk(L, L^φ)`). In particular framed cobordisms preserve `w`.

*Needs:* GeometricTopology §4.3 (linking numbers); SurfacesInFourManifolds §§2.4, 3.1–3.2, 4.1,
6.3 (normal framings, absolute and relative normal Euler numbers, push-offs, additivity under
gluing); AlgebraicTopology §6.3 (fundamental classes, for the intersection count);
DeRhamCohomologyAndDuality Layer 5 (transversality).

**Checks.**
- The `n`-framed unknot has `w = n`; the positive Hopf link with both framings `0` has
  `w = 2`. Reversing one component of the Hopf link gives `w = −2`, in agreement with
  `2 − 4 · 1 = −2`.
- A disk in `B⁴` bounded by the `n`-framed unknot in `S³`, read as a cobordism from the empty link,
  has `e = n − 0 = n`; it is framed exactly when `n = 0`. Taking `e = w(L₀) − w(L₁)` instead would
  give `−n` and make the capped disk of the `+1`-framed two-handle square to `−1`, contradicting
  FourManifolds §1.4.
- Two disjoint disks in `B⁴` bounded by the split unlink with framings `+1` and `−1` have
  `e = 1 − 1 = 0 = w`, yet neither framing extends over its disk: the vanishing of the total
  `e(Σ)` does not detect extension when `Σ` is disconnected.

### 1.2 Functorial link homologies in 3-spheres

A *functorial link homology in 3-spheres* `𝓗` over a commutative ring `R` consists of the following
data, in the form in which GlNLinkHomologyFunctoriality Layer 8 constructs them for gl(N)
(Morrison–Walker–Wedrich, §4: Definitions 4.4–4.5 for 3-balls, Definitions 4.8 and 4.12–4.13 for
3-spheres, and Proposition 4.15).

1. *Balls.* For every framed oriented link `L` in an abstract 3-ball `D`, a `ℤ`-graded `R`-module
   `𝓗(D, L)`, and for every framed cobordism `Σ` in an abstract `ℝ³ × [0, 1]` from `L₀ ⊂ D₀` to
   `L₁ ⊂ D₁`, depending only on `Σ` up to isotopy rel boundary, a degree-preserving `R`-linear map
   `𝓗(Σ) : 𝓗(D₀, L₀) → 𝓗(D₁, L₁)`; functorial under stacking, with product cobordisms inducing the
   identity and mapping cylinders of orientation-preserving diffeomorphisms of pairs inducing the
   naturality isomorphisms.
2. *Spheres.* The same for framed oriented links in abstract 3-spheres and framed cobordisms in
   abstract `S³ × [0, 1]` up to isotopy rel boundary.
3. *Evaluation.* For `p ∈ S ∖ L`, isomorphisms `ev_p : 𝓗(S ∖ {p}, L) ≅ 𝓗(S, L)`, natural under
   cobordisms in the complement of a path `(p_t, t)`, and compatible with moving `p` in `S ∖ L`.
4. *Monoidality.* For an abstract 3-ball `D'` that is an open subset of an abstract 3-ball `D` and
   a link `L ⊂ D'`, an isomorphism `ι : 𝓗(D', L) ≅ 𝓗(D, L)`, natural in cobordisms inside
   `D' × [0, 1]` and transitive along `D'' ⊂ D' ⊂ D`; a unit isomorphism `𝓗(D, ∅) ≅ R`; and for
   disjoint abstract 3-balls `D₁, D₂` that are open subsets of `D` and links `L₁ ⊂ D₁`, `L₂ ⊂ D₂`,
   maps `μ : 𝓗(D₁, L₁) ⊗_R 𝓗(D₂, L₂) → 𝓗(D, L₁ ⊔ L₂)`, natural in cobordisms of each factor inside
   `Dⱼ × [0, 1]`, compatible with `ι`, associative, unital and symmetric with the Koszul sign of the
   homological degree. Morrison–Walker–Wedrich, §4.3, write `D` as a boundary connected sum
   `D₁ #_∂ D₂`; here `D` is any abstract 3-ball containing `D₁` and `D₂` as disjoint open subsets.

For finitely many links `Lᵢ ⊂ Dᵢ` set `𝓗(⊔ᵢ Dᵢ, ⊔ᵢ Lᵢ) := ⊗ᵢ 𝓗(Dᵢ, Lᵢ)`, and likewise for spheres.
`𝓗` is *graded* if the modules are also `Γ`-graded and every `𝓗(Σ)` is homogeneous of degree
`χ(Σ) γ_𝓗` for a fixed `γ_𝓗 ∈ Γ` (Ren–Willis, the paragraph after Proposition 2.6), with `μ` of
degree `0`; *filtered* likewise with filtrations. `𝓗` is *strictly monoidal over a field `k`* if
`R = k` and every `μ` is an isomorphism (the hypothesis of Ren–Willis, Proposition 2.4).

The sweep-around cobordism of Morrison–Walker–Wedrich, (1.1), is isotopic rel boundary to a product
in `S³ × [0, 1]`, so every `𝓗` sends it to the identity. Conversely, a functor on links in `ℝ³` and
cobordisms in `ℝ³ × [0, 1]` that is lax monoidal under split union, satisfies the sweep-around move
and on which the trace of the `2π` rotation of `ℝ³` acts by the identity extends to such data
(Morrison–Walker–Wedrich, *Invariants of surfaces*, Theorem 2.1, following the construction of
Morrison–Walker–Wedrich, §4, which by their remark after Theorem 4.9 uses only the sweep-around
move). This roadmap uses only the data above.

*Needs:* Conventions 2–5.

**Checks.**
- The *trivial theory* `𝓗(S, L) = R` in degree `0`, with every cobordism map and every `ι` the
  identity and `μ` the multiplication, satisfies all four conditions; it is graded with
  `γ_𝓗 = 0`. Compare the gl(1) homologies `KhR₁` in the decomposition (60) of Ren–Willis,
  Appendix B.
- A theory in which the sweep-around cobordism acted by `−1` on some `𝓗(D, L)` could not satisfy
  condition 3: transporting `ev_p` once around a meridian of `L` would give `−1` on `𝓗(S, L)`.

### 1.3 The framed gl(N) theories

Fix `N ≥ 2`. Let `KhR_N(S, L; φ)` be the gl(N) homology of a `1`-labelled oriented link in an abstract
3-sphere and `KhR_N(Y, Σ; φ)` the map of a cobordism in an abstract `S³ × [0, 1]`, for every ring map
`φ : Λ_N → R` (GlNLinkHomologyFunctoriality §8.3, with the theory on abstract 3-balls of its §8.1),
bigraded `(i, j)` when `R` is graded and `φ` homogeneous; write `KhR_N(−; R)` for the
specialization `e₁, …, e_N ↦ 0`. Define

  `KhR_N^{h,q}(S, L; φ) := KhR_N^{h, −q − (N − 1) w_S(L)}(−S, L; φ)`

for a framed oriented link `L` in an abstract 3-sphere `S`, and for a framed cobordism `Σ` in an
abstract `Y ≅ S³ × [0, 1]` from `L₀ ⊂ S₀` to `L₁ ⊂ S₁` define `KhR_N(Y, Σ; φ) := KhR_N(−Y, Σ; φ)`, a
map from `KhR_N(S₀, L₀; φ)` to `KhR_N(S₁, L₁; φ)` (`−Y` is a cobordism from `−S₀` to `−S₁`), and
likewise on abstract 3-balls. Prove:

- `KhR_N(−; φ)` is a functorial link homology in 3-spheres in the sense of §1.2, with the
  evaluation isomorphisms of GlNLinkHomologyFunctoriality §8.3 and the monoidality of its §§6.2,
  8.3 (Morrison–Walker–Wedrich, Proposition 4.15) in the form of §1.2(4), computing `ι` and `μ`
  through diffeomorphisms of the balls onto `ℝ³` that agree on closed 3-balls containing the links
  (the disc theorem of GeometricTopology §3.3); it is graded with `Γ = ℤ` and
  `γ = 1 − N` when `φ` is homogeneous (by §1.1, `w` is constant along framed cobordisms), and
  strictly monoidal over every field, by the Künneth theorem for the complexes of free modules in
  the proof of Morrison–Walker–Wedrich, *Invariants of surfaces*, Theorem 2.2 (for the ordinary,
  equivariant and deformed theories; for `KhR_N` this is stated by Manolescu–Walker–Wedrich,
  opening paragraph of §4). The map of `Σ` depends only on the unframed surface; for an unframed
  surface the same formula defines a map of bidegree `(0, (1 − N)(χ(Σ) + e(Σ)))`.
- *Framing change.* If `L'` is `L` with another framing, the identity of `KhR_N(−S, L)` is an
  isomorphism `KhR_N(S, L') ≅ KhR_N(S, L){(1 − N) w(L', L)}`, natural in cobordisms
  (Morrison–Walker–Wedrich, *Invariants of surfaces*, Remark 2.3: a framing change of `±1` is a
  shift `q^{±1 ∓ N}`).
- *Unknot.* At `φ = 0`, `KhR_N(U, n) ≅ R[X]/(X^N){(1 − N)(1 + n)}` for the `n`-framed unknot, with
  the Frobenius structure of Manolescu–Neithalath, (2)–(4): birth `1 ↦ 1`, death `ε`, merge the
  multiplication, split `Δ(X^m) = Σ_{k=0}^{N−m−1} X^{k+m} ⊗ X^{N−1−k}` (the circle algebra
  `A_(1,N)` of GlNLinkHomologyFunctoriality §0.2 at `e = 0`). Closed surfaces in a ball act by the
  scalars of GlNLinkHomologyFunctoriality §§0.2, 6.3: a sphere `0`, a sphere with `N − 1` dots `1`,
  the unknotted torus `N`.
- *Comparison with Khovanov homology.* For a framed link `L ⊂ S³`,
  `KhR₂^{h,q}(S³, L; R) ≅ Kh^{h, −q−w(L)}(mL; R)`, `mL` the mirror (the image of `L` under a
  reflection of `S³`), compatibly with cobordism maps up to sign: compose the reflection
  `−S³ ≅ S³` with GlNLinkHomologyFunctoriality §§7.2–7.3 (Beliakova–Hogancamp–Putyra–Wehrli,
  Theorem 4.6; Ren–Willis, (9)).

*Needs:* §§1.1–1.2; GlNLinkHomologyFunctoriality §§0.2, 6.2–6.3, 7.2–7.3, 8.1, 8.3;
EquivariantGlNLinkHomology §1.1 (specializations); KhovanovHomology §5.4 (mirror image);
GeometricTopology §3.3 (the disc theorem).

**Checks.**
- For the `0`-framed unknot, `KhR_N` has `1` in `j = N − 1` and `X^{N−1}` in `j = 1 − N`, so `q = −j`
  puts `1` in `q = 1 − N` and `X^{N−1}` in `q = N − 1`; a birth `∅ → U` has bidegree
  `(0, 1 − N) = (0, (1 − N)χ(D²))`. At `N = 2`, `1` sits in `q = −1` and `X` in `q = 1`.
- For the `n`-framed unknot at `N = 2`, `q = −j − n` gives `1` in `q = −1 − n`, matching `{−1−n}`
  (Ren–Willis, Proposition 2.8(2)).
- `KhR₂` of the right-handed trefoil with framing `0` is `Kh` of the left-handed trefoil with
  `q ↦ −q`; since the trefoil is chiral this differs from `Kh` of the right-handed trefoil with
  `q ↦ −q`: the homological degrees of the former are `0, −2, −3` and of the latter `0, 2, 3`.
  Defining `KhR₂(S, L)` through `Kh_gl2(S, L)` instead of `Kh_gl2(−S, L)` would exchange them.

### 1.4 The equivariant, deformed and Lee versions

For a graded ring `R` and a homogeneous `φ : Λ_N → R`, `KhR_N(−; φ)` is graded (§1.3); in
particular `KhR_N(−; Λ_N)` is the equivariant theory over `Λ_N` with `e_i` of quantum degree `2i`
in the `q` convention. For `φ` with values in a ring concentrated in degree `0` (a deformation by
the roots of `φ(P_N)`), the quantum degrees of the graded theory over `R ⊗ Λ_N` define, after
`e_i ↦ φ(e_i)`, an increasing filtration (EquivariantGlNLinkHomology §6.1, in the `q` convention),
and `KhR_N(−; φ)` is filtered with `γ = 1 − N` (Morrison–Walker–Wedrich, *Invariants of surfaces*,
Theorem 2.2): its movie maps are base changes of the maps over `R ⊗ Λ_N`, homogeneous of degree
`(N − 1)χ` in the quantum degree `j`, hence filtered of that degree, the argument by which
GlNLinkHomologyFunctoriality §9.1 proves this over `ℂ`.

At `N = 2`, apply the regrading of §1.3 to the `T`-family `Kh_gl2(−; R[T])` of
GlNLinkHomologyFunctoriality §7.4, with `T` of quantum degree `+4` in the `q` convention (degree `−4`
in the quantum degree `j`, the degree of `t` in EquivariantKhovanovHomology Conventions 4), giving
`KhR₂(S, L; R[T])` with cobordism maps of bidegree `(0, −χ(Σ))` over `R[T]`. Define the *Lee theory*
`KhR_Lee(S, L) := Kh_gl2(−S, L; ℚ)` at `T = 1`, with circle algebra `ℚ[X]/(X² − 1)`, and its quantum
filtration: at chain level, `F_p` is the image under `T ↦ 1` of the elements of `q`-degree `≤ p` of
the graded `ℚ[T]`-complex (a filtration by subcomplexes, increasing in `p`); on homology,
`q(v) := min {p : v ∈ F_p}` with `q(0) = −∞`. Prove that cobordism maps are filtered of degree
`−χ(Σ)` and that the framing change shifts the filtration by `−w(L', L)`. Prove the quantum `ℤ/4`
grading of Ren–Willis, §2.3: the `T`-family grading reduced modulo `4` survives at `T = 1`.

*Needs:* §1.3; GlNLinkHomologyFunctoriality §§6.2, 7.4, 8.3, 9.1;
EquivariantGlNLinkHomology §6.1.

**Checks.**
- On the `0`-framed unknot, `1` and `X` have filtration degrees `−1` and `1`; the idempotents
  `a = (1 + X)/2`, `b = (1 − X)/2` both have degree `1`, and `a − b = X` while `a + b = 1` has degree
  `−1`: the filtration degree of a sum can drop.

### 1.5 Duality and the copairing

Let `𝓗` be strictly monoidal over a field `k`. For a framed link `K` in an abstract 3-ball `D ⊂ S`,
choose a smoothly embedded closed 3-ball `C ⊂ D` containing `K` in its interior, and let
`c_K ∈ 𝓗(K ⊔ K̄)` be the image of `1 ∈ 𝓗(∅)` under the product cobordism `K × [0, 1]` viewed in
the abstract 4-ball `C × [0, 1]`, its corners rounded, as a cobordism from `∅` to
`K × {0} ⊔ K × {1}` in the abstract 3-sphere `∂(C × [0, 1])`, where
`K̄ = K × {1}` carries the boundary orientation (the mirror of `K`). Prove the zigzag identities with
the corresponding cap, so that `𝓗(K)` is finite dimensional and `𝓗(K̄)` is its dual (with degrees
negated when `𝓗` is graded), and write `c_K = Σᵢ uᵢ ⊗ wᵢ` for a basis `{uᵢ}`, homogeneous when `𝓗` is
graded, and its dual basis `{wᵢ}`; the sum does not depend on the basis (Manolescu–Neithalath, §7,
where the proof uses only these properties of `KhR_N`).

*Needs:* §1.2.

**Checks.**
- For `KhR_N` and the `0`-framed unknot, `{X^k}` and `{X^{N−1−k}}` are dual bases, so
  `c_U = Σ_{k=0}^{N−1} X^k ⊗ X^{N−1−k}`, the coproduct `Δ(1)` of §1.3.

## Layer 2: the lasagna algebra

Throughout Layers 2–5 and 8, `𝓗` is a functorial link homology in 3-spheres (§1.2).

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
neighbourhood `N(T)` disjoint from `Σ`. Prove that `(B ∖ ⋃ int Bᵢ) ∖ int N(T)`, with the corners
of its incoming part rounded and the 2-sphere where its incoming and outgoing parts meet removed,
is an abstract `ℝ³ × [0, 1]`. Its outgoing boundary is the abstract 3-ball `∂B ∖ N(T)`, an open
subset of `∂B ∖ {q}`. Its incoming boundary is an abstract 3-ball `X_T`, made of the
`∂Bᵢ ∖ int N(T)` and the frontier of `N(T)` in `B ∖ ⋃ int Bᵢ` (Morrison–Walker–Wedrich's boundary
connected sum along `T`, proof of Theorem 5.2), which contains the abstract 3-balls `∂Bᵢ ∖ N(T)` as
disjoint open subsets, each an open subset of `∂Bᵢ ∖ {qᵢ}`. Prove that the complements for two
trees in the same diagram are related by isotopies of trees and the moves of the next section.
Prove that any two trees with the same endpoints are related by isotopy in the complement of `Σ`,
changes of the combinatorial type through trees far from `Σ`, and passing an edge of the tree
through `Σ`.

*Needs:* §2.1; GeometricTopology §§1.2, 1.3, 1.5, 3.3 (ball complements, gluing, tubular
neighbourhoods, isotopy extension); DeRhamCohomologyAndDuality Layer 5 (general position of arcs
and surfaces in a four-manifold).

### 2.3 Lasagna algebra structure

Define `𝓗(D) : ⊗ᵢ 𝓗(∂Bᵢ, Lᵢ) → 𝓗(∂B, L)` as the composite of the inverses of the evaluations at the
points `qᵢ` and of the isomorphisms `ι` of `∂Bᵢ ∖ N(T) ⊂ ∂Bᵢ ∖ {qᵢ}`, the iterated monoidality map
`μ` into `𝓗(X_T, ⊔ᵢ Lᵢ)` (the unit isomorphism when there are no input balls), the map of the
cobordism of §2.2 in abstract 3-balls (§1.2(1)), the isomorphism `ι` of `∂B ∖ N(T) ⊂ ∂B ∖ {q}`, and
the evaluation at `q`. Prove (Morrison–Walker–Wedrich, Theorem 5.2, whose proof by
their remark after Definition 5.1 applies to every functorial invariant of links in 3-spheres with
monoidality and the sweep-around move; Morrison–Walker–Wedrich, *Invariants of surfaces*,
Theorem 2.1):

- independence of the points and of the tree: moving points and isotoping trees by §1.2(3),
  passing an edge through `Σ` by the sweep-around move, which `𝓗` satisfies (§1.2);
- invariance under isotopy of `Σ` rel boundary and naturality under diffeomorphisms of diagrams;
- the radial diagram `L × [0, 1] ⊂ S × [0, 1]` induces the identity, and the mapping cylinder of a
  diffeomorphism induces its functoriality map;
- compatibility with operadic composition, by comparing the trees `T₁ ∪ T₂` and the composite
  cobordism.

When `𝓗` is graded, `𝓗(D)` is homogeneous of degree `χ(Σ) γ_𝓗`; when it is filtered, filtered of
that degree.

*Needs:* §§1.2, 2.1–2.2.

**Checks.**
- For `KhR_N`, a diagram with no input balls and `Σ` a sphere in `B` gives the map
  `R → KhR_N(∂B, ∅) = R` of degree `(0, 2(1 − N))`, which is `0`; with one input ball meeting the
  sphere in an unknot, labelled `X^{N−1}`, the disk outside gives `ε(X^{N−1}) = 1`.
- For the trivial theory of §1.2 every `𝓗(D)` is the multiplication `R^{⊗k} → R`.

### 2.4 Diffeomorphisms of balls rel boundary

Prove that every diffeomorphism of an abstract 4-ball which is the identity near the boundary is
isotopic rel boundary to one supported in a small ball disjoint from any given lasagna diagram's
surface and input balls (Morrison–Walker–Wedrich, §5.3, by the argument of their Lemma 4.7 as
supplied in GlNLinkHomologyFunctoriality §8.1, which does not use the link homology). Deduce that
such diffeomorphisms act trivially on `𝓗(D)`.

*Needs:* §2.3; GlNLinkHomologyFunctoriality §8.1 (Lemma 4.7 of Morrison–Walker–Wedrich);
GeometricTopology §3.3.

## Layer 3: lasagna fillings and the skein lasagna module

### 3.1 Lasagna fillings

For `W` and `L ⊂ ∂W` (Conventions 1, 3), a *lasagna filling* is a finite family of disjoint
abstract 4-balls `Bᵢ ⊂ int W`, each the image of a smooth embedding of the closed unit ball
extending to an open neighbourhood, a framed surface `Σ ⊂ W ∖ ⋃ int Bᵢ` from `⊔ Lᵢ` to `L`
(Conventions 5), and labels `vᵢ ∈ 𝓗(∂Bᵢ, Lᵢ)`, homogeneous when `𝓗` is graded. Its degree is
Conventions 7. Its *homology class* `⟦F⟧ ∈ H₂^L(W)` is the image of the relative fundamental class of
`Σ` under `H₂(W ∖ ⋃ int Bᵢ, L ∪ ⋃ ∂Bᵢ) → H₂(W, L ∪ ⋃ Bᵢ) ≅ H₂(W, L)` (Manolescu–Neithalath, §2.3).
Define the free module on fillings with given balls and surface as `⊗ᵢ 𝓗(∂Bᵢ, Lᵢ)`, so that
fillings are multilinear in labels.

*Needs:* §1.2; SurfacesInFourManifolds; AlgebraicTopology Layers 2–3 and §6.3 (relative homology,
excision, fundamental classes).

### 3.2 The module

Define `S₀^𝓗(W; L)` as the direct sum over pairs (input balls, surface) of `⊗ᵢ 𝓗(∂Bᵢ, Lᵢ)`, modulo
the submodule spanned by `F₁ − F₂` whenever `F₂` is obtained from `F₁` by choosing an abstract 4-ball
`B ⊂ int W` containing some input balls, meeting `Σ` transversely in its boundary and disjoint from
the other input balls, replacing the part inside `B` by the single input ball `B` labelled with the
evaluation `𝓗(D)(⊗ vᵢ)` of the enclosed lasagna diagram `D`, followed by an isotopy of `W` rel `∂W`
(Morrison–Walker–Wedrich, Definition 5.4; Manolescu–Neithalath, §2.2). For gl(N),
`S₀^N(W; L; R)` is this module for `KhR_N(−; R)`. Prove the equivalent
presentations:

- (Manolescu–Walker–Wedrich, Lemma 2.1) for fixed balls `R₁, …, R_c`, one in each component of
  `W`, the relation is generated by multilinearity, isotopy rel `∂W` (moving input balls), and the
  replacement move with `B` one of the `Rⱼ`;
- (Ren–Willis, Definition 2.1, stated there for a general link homology) `S₀^𝓗(W; L)` is the colimit
  over the category of skeins in `W` rel `L`, whose objects are surfaces outside finitely many balls
  and whose morphisms are generated by isotopy and enclosing balls, of the functor sending a skein to
  `⊗ᵢ 𝓗(∂Bᵢ, Lᵢ)`.

The equivariant, deformed, `T`-family and Lee theories of §1.4 give `S₀^{N}(W; L; φ)`,
`S₀^{T}(W; L)` and `S₀^{Lee}(W; L)`.

*Needs:* §§2.3, 3.1; GeometricTopology §3.3.

### 3.3 Gradings

Prove that equivalent fillings have equal homology class, so that

  `S₀^𝓗(W; L) = ⨁_{α ∈ H₂^L(W)} S₀^𝓗(W; L; α)`,

with `S₀^𝓗(W; L) = 0` when `[L] ≠ 0` in `H₁(W; ℤ)`; that the relation preserves the homological
degree; and, when `𝓗` is graded, that the relation is homogeneous, so that `S₀^𝓗(W; L)` is the
internal direct sum of its degree parts. For gl(N) this is the decomposition

  `S₀^N(W; L) = ⨁_{(h, q) ∈ ℤ²} ⨁_{α ∈ H₂^L(W)} S₀^{N}_{h,q}(W; L; α)`

(Morrison–Walker–Wedrich,
the paragraph after Definition 5.4 and Remark 5.5; Manolescu–Walker–Wedrich, (1)–(2)). For filtered `𝓗`, prove the filtered analogue, and
for the Lee module the `ℤ/4`-graded one (Ren–Willis, §2.3, and the paragraph after their
Proposition 2.6).

*Needs:* §§1.1–1.4, 3.2; AlgebraicTopology Layer 2.

### 3.4 Functoriality and gluing

Prove:

- *Diffeomorphisms.* An orientation-preserving diffeomorphism `f : W → W'` with `f(L) = L'` as
  framed links induces an isomorphism `f_* : S₀^𝓗(W; L) → S₀^𝓗(W'; L')`, acting on labels by the
  naturality of §1.2, functorial in `f`, preserving the degrees and sending `α` to `f_* α`;
  diffeomorphisms isotopic rel boundary induce equal maps; for `L = ∅` the isomorphism sends the
  empty filling to the empty filling.
- *Boundary isotopies.* An isotopy of `L` in `∂W` induces an isomorphism by gluing the trace in a
  collar (GeometricTopology §1.3, exterior collars); isotopic isotopies induce equal maps.
- *Gluing.* For `∂W = Y ⊔ Y₀`, `∂Z = −Y ⊔ Y₁` and links `L ⊂ Y`, `Lⱼ ⊂ Yⱼ`, the gluing map
  `Ψ : S₀^𝓗(W; L ∪ L₀) ⊗ S₀^𝓗(Z; L̄ ∪ L₁) → S₀^𝓗(W ∪_Y Z; L₀ ∪ L₁)` is well defined, associative and
  natural; for a fixed filling `G` of `Z` the cobordism maps `Ψ_{Z;G}` compose
  (Manolescu–Walker–Wedrich, (3)–(6)). For `KhR_N` and a surface `S ⊂ Z` with `n` dots, `Ψ_{Z;S(n•)}`
  is the map of the filling with `n` extra input balls meeting `S` in unknots labelled `X` (their
  (7)).
- *Tangle gluing.* Let `W = W₁ ∪_P W₂` be cut along a compact three-manifold `P ⊂ W` with
  `∂P ⊂ ∂W` transverse to `L`, so that `W₁`, `W₂` have corners along `∂P` and `L` meets `P` in a
  finite set of points. Build here what this needs, as SurfacesInFourManifolds excludes
  it: surfaces in `Wᵢ` whose boundary is a framed tangle in `∂Wᵢ`, meeting the corner `∂P`
  transversally in those points, with collars compatible with the corner; their isotopy rel
  boundary; and gluing along `P` with corners rounded by GeometricTopology §1.3, extending the
  framings along the collars. Prove Ren–Willis, Proposition 2.5: the sum of the gluing maps over
  all framed tangles in `P` with the given endpoints is surjective onto `S₀^𝓗(W; L)`, by isotoping
  a filling transverse to `P` with input balls off `P`. §5.4 uses this along belt spheres.
- *Inclusions.* An inclusion `W ⊂ int W'` with `L = ∅` induces `i_*` by gluing the empty filling
  of `W' ∖ int W`, sending `[∅]` to `[∅]`.
- *Disjoint union.* For every `𝓗`,
  `S₀^𝓗(W₁ ⊔ W₂; L₁ ⊔ L₂) ≅ S₀^𝓗(W₁; L₁) ⊗_R S₀^𝓗(W₂; L₂)`, since every ball lies in one component.

*Needs:* §§3.2–3.3; GeometricTopology §§1.1, 1.3, 3.3; SurfacesInFourManifolds (§§1.3, 6.3 collars
and gluing along links); KnottedSurfaceMovies §§1.1, 1.3 (tangles rel boundary points).

### 3.5 The space of skeins

Define `Ω(W; L)`, the set of skeins rel `L` modulo isotopy rel boundary and enclosing balls (the
connected components of the skein category of §3.2), and prove Ren–Willis, Theorem 2.13: taking
the homology class is a bijection `Ω(W; L) ≅ H₂^L(W)`. Surjectivity: represent a class by a
surface bounded by `L` (SurfacesInFourManifolds §6.1, representability), and remove small
balls to kill the framing obstruction in `H²(Σ, L)`.
Injectivity: framed cobordism of skeins (their Lemma 2.14, by the elementary moves (i)–(v)), and
an immersed three-manifold in `W° × [0, 1]` cobounding the two skeins, made embedded and framed by
removing neighbourhoods of one-complexes. Deduce that `S₀^𝓗(W; L; α)` is a quotient of
`⊗ᵢ 𝓗(∂Bᵢ, Lᵢ)` for any single skein in class `α`, summed over its own replacements.

*Needs:* §§3.2–3.3; SurfacesInFourManifolds (§6.1 representability of relative classes,
§3.3 relative classes of surfaces, §2.4 framings); DeRhamCohomologyAndDuality Layer 5.

**Checks.**
- For the trivial theory of §1.2, every filling in class `α` equals the filling of any other skein
  in class `α`, so `S₀^𝓗(W; L)` is free over `R` on `H₂^L(W)`.

### 3.6 Neck cutting

For `𝓗` strictly monoidal over a field `k`, prove Manolescu–Neithalath, Lemma 7.2: if an abstract
4-ball `B ⊂ int W`, disjoint from the input balls of `F`, meets `Σ` in a product
`K × [0, 1] ⊂ B³ × [0, 1] ≅ B`, then `[F] = Σᵢ [F̃(uᵢ)]`, where `F̃(uᵢ)` replaces the neck by two
input balls labelled `uᵢ` and `wᵢ` with `c_K = Σ uᵢ ⊗ wᵢ` (§1.5), independently of the basis. Prove
also, for every `𝓗`: adding an input ball meeting no surface, labelled `1 ∈ 𝓗(∅)`, does not change
the class.

*Needs:* §§1.5, 3.2.

**Checks.**
- For `KhR_N`, cut an unknotted torus in a ball of `W` along a neck `U × [0, 1]`, `U` the `0`-framed
  unknot, with `c_U = Σ_k X^k ⊗ X^{N−1−k}` (§1.5). The rest of the torus is an annulus joining the two
  new input balls, which evaluates as `u ⊗ w ↦ ε(uw)`; the right side is
  `Σ_{k=0}^{N−1} ε(X^{N−1})[∅] = N[∅]`, the torus value of §1.3.

## Layer 4: first computations

### 4.1 The ball

For an abstract 4-ball `B` and a framed link `L ⊂ ∂B`, prove that evaluation
`ev : S₀^𝓗(B; L) → 𝓗(∂B, L)` is a well-defined isomorphism, of degree `0` when `𝓗` is graded,
inverse to the radial filling `v ↦ F_v` (Morrison–Walker–Wedrich, Example 5.6), and that for a framed
cobordism `S ⊂ ∂B × [0, 1]` the gluing map of §3.4 corresponds to `𝓗(S)` (Ren–Willis,
Proposition 2.6, stated there for a general link homology). Hence
`S₀²(B⁴; L) ≅ Kh^{h, −q−w(L)}(mL)` by §1.3.

*Needs:* §§2.3, 3.2, 3.4.

### 4.2 Three- and four-handles

Prove Manolescu–Neithalath, Proposition 2.1, with boundary links away from the handles: for an
inclusion `W ⊂ W'` where `W'` is `W` with a `k`-handle attached (GeometricTopology §1.3) away from
`L`, the map `i_*` is surjective for `k = 3` and an isomorphism for `k = 4`, by isotoping surfaces off
the cocore (of dimension `4 − k`) and, for `k = 4`, isotopies too (Ren–Willis, Proposition 2.3, for a
general link homology). Deduce `S₀^𝓗(X) ≅ S₀^𝓗(X ∖ int B⁴)` for every closed `X`.

*Needs:* §3.4; GeometricTopology §1.3; DeRhamCohomologyAndDuality Layer 5 (parametric
transversality to the cocore).

### 4.3 The four-sphere and the empty filling

The *empty filling* `∅` of `W` with `L = ∅` has class `[∅]`, of degree `0` and
homology class `0`. Prove `S₀^𝓗(S⁴)` is free of rank one on `[∅]`, for either orientation
(Manolescu–Neithalath, Proposition 1.6; Manolescu–Walker–Wedrich, Corollary 3.5), from
§§4.1–4.2 and `𝓗(∅) ≅ R`. Prove: a closed surface in a ball inside `W` with no input balls is its
value under `𝓗` times `[∅]`; for `KhR_N` an unknotted torus in a ball equals `N[∅]` and a sphere `0`.

*Needs:* §§1.3, 4.1–4.2.

**Checks.**
- In `S₀^N(S⁴; ℤ)`, the class of a local unknotted torus is `N[∅]` and is not zero; over `𝔽_p` it
  is zero exactly when `p` divides `N`. The class of an unknotted sphere is `0` over every ring,
  consistent with its bidegree `(0, 2(1 − N)) ≠ (0, 0)`.

### 4.4 Boundary connected sum and connected sum

Define the boundary connected sum `W₁ ♮ W₂` along chosen 3-balls in `∂W₁ ∖ L₁`, `∂W₂ ∖ L₂` as
`W₁ ⊔ W₂` with a one-handle attached along the two balls (GeometricTopology §1.3). For `𝓗` strictly
monoidal over a field `k`, prove Manolescu–Neithalath, Theorem 1.4 (Ren–Willis, Proposition 2.4, for
a general strictly monoidal link homology): gluing fillings is an isomorphism
`S₀^𝓗(W₁; L₁) ⊗ S₀^𝓗(W₂; L₂) ≅ S₀^𝓗(W₁ ♮ W₂; L₁ ∪ L₂)`, with inverse defined by cutting along the
cocore ball with §3.6, well defined by tracking one-parameter families (input balls crossing, and
the link cobordism traced on the cocore). Deduce Manolescu–Neithalath, Corollaries 1.5 and 7.3: for
`L` in a ball of `∂W`, `S₀^𝓗(W; L) ≅ S₀^𝓗(W; ∅) ⊗ 𝓗(L)`; and for the oriented connected sum
`TauCeti.ConnectedSum` of closed or bounded oriented `W₁`, `W₂` along balls inducing opposite
orientations, with its orientation `TauCeti.ConnectedSum.orientation`,
`S₀^𝓗(W₁ # W₂; L₁ ∪ L₂) ≅ S₀^𝓗(W₁; L₁) ⊗ S₀^𝓗(W₂; L₂)` over a field, by removing and
refilling balls (§4.2) and the cut-and-glue description of GeometricTopology §1.4. All isomorphisms
preserve degrees and add homology classes.

*Needs:* §§3.4, 3.6, 4.2; GeometricTopology §§1.3–1.4; Tau Ceti `TauCeti.ConnectedSum`,
`TauCeti.ConnectedSum.orientation`, `TauCeti.OrientedConnectedSum`.

**Checks.**
- `S₀^𝓗(X # S⁴) ≅ S₀^𝓗(X) ⊗ k`, consistent with
  `TauCeti.OrientedConnectedSum.nonempty_diffeomorph_sphere`.
- For `KhR_N` over `ℤ` the formula fails in general because of `Tor` terms in the Künneth sequence
  of split links; it is stated over fields only.

### 4.5 One-handles away from links

For `𝓗` strictly monoidal over a field `k`, prove Manolescu–Walker–Wedrich, Lemma 4.1 and
Corollary 4.2, whose proofs use only neck cutting: attaching one-handles away from `L` induces an
isomorphism, so `S₀^𝓗(S¹ × B³; ∅) ≅ k` and `S₀^𝓗(S¹ × S³) ≅ k`, each spanned by `[∅]`. Prove their
Remark 4.3: for a framed link `K` in a ball, the filling `S¹ × K` of `S¹ × B³` is the graded trace
of the identity of `𝓗(K)` times `[∅]`, with Koszul signs; more generally an endocobordism of `K`
gives its graded trace. For `KhR_N` the trace of the identity is `χ_{q=1}(KhR_N(K))`.

*Needs:* §§3.6, 4.4.

**Checks.**
- For `K` the `0`-framed unknot and `KhR_N`, `S¹ × K` is a torus and the trace of the identity on
  `KhR_N(U) = k[X]/(X^N){1 − N}`, in homological degree `0`, is `N`, matching §4.3.

## Layer 5: handle formulas

### 5.1 Cables and their maps

For a framed oriented link `K ⊂ ∂W` with components `K₁, …, K_n` and `k⁻, k⁺ ∈ ℕⁿ`, define the cable
`K(k⁻, k⁺)`: `k⁻ᵢ` negatively and `k⁺ᵢ` positively oriented parallel copies of `Kᵢ` in its framing
tube, each with the framing of `Kᵢ` (Manolescu–Neithalath, §3.1). Define the braid group action
`βᵢ` of `B_{k⁻ᵢ,k⁺ᵢ}` (braids preserving the first `k⁻ᵢ` punctures) by the cobordisms
`S¹ × (braid)` in the tube, on `S₀^𝓗(W; K(k⁻, k⁺) ∪ L)`. Let `U` be a `0`-framed unknot in a small
ball of `∂W` near `Kᵢ`, and define two framed cobordisms in the collar `∂W × [0, 1]` from
`K(k⁻, k⁺) ∪ L ⊔ U`: the annular cobordism `Zᵢ` to `K(k⁻ + eᵢ, k⁺ + eᵢ) ∪ L`, the band between two
new oppositely oriented parallel strands with a disk removed, attached to `U`, with `χ(Zᵢ) = −1` on
its non-product part; and `Dᵢ` to `K(k⁻, k⁺) ∪ L`, capping `U` by a disk. Prove that different
choices of the pair of strands change `Ψ_{Zᵢ}` by a braid (Manolescu–Neithalath, Remark 3.5).

For `KhR_N` define `ψᵢ^[m](v) := Ψ_{Zᵢ}(v ⊗ X^m)` for `0 ≤ m ≤ N − 1`, gluing an input ball meeting
`U` labelled `X^m`, of bidegree `(0, 2m)` (Manolescu–Neithalath, (7) and Remark 3.2), and prove that `KhR_N(Dᵢ)` sends `v ⊗ X^m` to `0` for `m < N − 1` and to
`v` for `m = N − 1`.

*Needs:* §§1.3, 3.4; FourManifolds §1.4 (framed links); GeometricTopology §1.5 (framing tubes).

### 5.2 Two-handles

For `W'` obtained from `W` by attaching two-handles along a framed link `K ⊂ ∂W` disjoint from `L`
(FourManifolds §1.4, GeometricTopology §1.3), and `(α, η) ∈ H₂^L(W')`, define the *cabled skein
lasagna module*

  `S₀^{𝓗,α}(W; K, L, η) := (⨁_{r ∈ ℕⁿ} S₀^𝓗(W; K(r − α⁻, r + α⁺) ∪ L, ηᵣ){(2|r| + |α|) γ_𝓗}) / ∼`

where `(α, η) ∈ ℤⁿ ⊕ H₂(W, K ∪ L; ℤ)` is the image of the class under the first map of the exact
sequence (8) of Manolescu–Walker–Wedrich, §3.1, and `ηᵣ ∈ H₂^{L ∪ K(r − α⁻, r + α⁺)}(W)` is the
unique class mapping to `η` (the paragraph after (8)), with `α⁺ = max(α, 0)`, `α⁻ = min(α, 0)` componentwise, the shift present when `𝓗` is graded, and `∼`
generated by `βᵢ(b)v ∼ v` and `Ψ_{Zᵢ}(w) ∼ Ψ_{Dᵢ}(w)` for every `w ∈ S₀^𝓗(W; K(r − α⁻, r + α⁺) ∪ L ⊔ U)`.
Prove Manolescu–Walker–Wedrich, Theorem 3.2, for every `𝓗`: attaching core-parallel disks is an
isomorphism onto `S₀^𝓗(W'; L, (α, η))`; their proof, like that of Manolescu–Neithalath,
Theorem 1.1, compares the fillings `E_w` and `E'_w` and uses only the relations above. For `KhR_N`,
prove that the second relation is equivalent to `ψᵢ^[m](v) ∼ 0` for `m < N − 1` and
`ψᵢ^[N−1](v) ∼ v`, by neck cutting along `U` (§3.6, valid over every `R` here because `KhR_N(U)` is
free with a perfect pairing), so that `S₀^{N,α}` is Manolescu–Walker–Wedrich, Definition 3.1, with
shift `{(1 − N)(2|r| + |α|)}`. The case `W = B⁴`, `L = ∅` is Manolescu–Neithalath, Theorem 1.1, the
cabled Khovanov–Rozansky homology `cKhR_{N,α}(K)` of their Definition 3.4, with `S₀^N(B⁴; −) = KhR_N`
by §4.1. Prove that the isomorphism is natural for handle slides, comparing through the framed-link
moves of FourManifolds §1.4 (Manolescu–Neithalath, Remark 4.1).

*Needs:* §§3.6, 4.1, 5.1; FourManifolds §1.4; GeometricTopology §1.3.

**Checks.**
- For the empty attaching link the formula is `S₀^𝓗(W; L)` itself.
- For `KhR_N` the relation `ψᵢ^[N−1](v) ∼ v` is homogeneous. The cobordism `Zᵢ` contributes
  `(1 − N)χ = N − 1`; the label `X^{N−1}` of the `0`-framed unknot has degree `(0, N − 1)`; hence
  `ψᵢ^[N−1]` has degree `(0, 2(N − 1))` from the summand `r` to the summand `r + eᵢ`, whose shift is
  lower by `2(N − 1)`.
- For the trivial theory `Ψ_{Zᵢ}` and `Ψ_{Dᵢ}` are both the identity of `R` on labels, and the
  module is free on `H₂^L(W')`, as §3.5 predicts.

### 5.3 Three-handles

For `W'` obtained by attaching a three-handle along a sphere `S ⊂ ∂W` disjoint from `L`, with
equator `J` and hemisphere cobordisms `Δ±` from `L ∪ J` to `L`, prove Manolescu–Walker–Wedrich,
Theorem 3.7, whose proof uses only isotopy and gluing: `Ψ_{Z;A}` is surjective with kernel the
image of `Ψ_{Δ+} − Ψ_{Δ−}`, summed over the classes `α ≡ α' mod [S]`; so `S₀^𝓗(W'; L', α')` is the
coequalizer. Prove their Theorem 3.10, for every `𝓗`, from §§4.2, 5.2 and the above. Let
`W₁ ⊆ W₂ ⊆ W₃ ⊆ W₄` be a handle decomposition: `W₁ = ♮ᵐ (S¹ × B³)`, `W₂` is `W₁` with two-handles
attached along a framed link `K ⊂ ∂W₁`, `W₃` is `W₂` with three-handles attached along spheres
`S₁, …, S_p ⊂ ∂W₂`, and `W₄` is `W₃` with four-handles attached; let `L ⊂ ∂W₄` be a framed link,
drawn in `∂W₁` disjoint from `K` and the `S_j`. For `α' ∈ H₂^L(W₄) ≅ H₂^L(W₂)/([S₁], …, [S_p])`,
`S₀^𝓗(W₄; L, α')` is the quotient of `⨁_α S₀^{𝓗,α}(W₁; K, L)`, the sum of the cabled modules of
§5.2 over the classes `α ∈ H₂^L(W₂)` reducing to `α'` (the component `η` of §5.2 is determined by
`α` because `H₂(W₁) = 0`), by the coequalizer relations of the three-handles along the `S_j`,
transported through the isomorphisms of §5.2.

*Needs:* §§3.4–3.5, 4.2, 5.2.

### 5.4 One-handles with links

Let `𝓗` be strictly monoidal over a field `k`. For `W₁ = ♮ᵐ (S¹ × B³)` and a null-homologous framed
`L ⊂ ∂W₁` meeting the belt spheres in `2pᵢ` points, define the categories `S₀^𝓗(B³; P_p)` (objects
framed tangles in `(B³, P_p)`, morphisms `𝓗(T₂ ∪_{P_p} T̄₁){−p γ_𝓗}`), their actions on
`⨁_L S₀^𝓗(W; L)` by gluing (Manolescu–Walker–Wedrich, Lemma 4.6), and prove their Lemma 4.4 and
Theorem 4.7: the gluing maps from `𝓗(R ∪ ⊔ᵢ (Tᵢ ⊔ T̄ᵢ)){−γ_𝓗 Σ pᵢ}` induce an isomorphism from the
coinvariants of these actions onto `S₀^𝓗(W₁; L)`, and its form as zeroth Hochschild homology for
`S¹ × B³` (their Corollary 4.10 and Definition 4.9). For `KhR_N` the shift is `{(N − 1) Σ pᵢ}`
(their Theorem 1.3).

*Needs:* §§3.4, 3.6, 4.4–4.5; KnottedSurfaceMovies §§1.1, 1.3 (tangles in `B³` and their gluing).

## Layer 6: the gl(N) modules

### 6.1 Framing and orientation changes

Prove, for every `N ≥ 2` and every `φ`: if `L'` is `L` with another framing,
`S₀^N(W; L') ≅ S₀^N(W; L){(1 − N) w(L', L)}`, by adding input balls near `L` meeting the surface in
disks and pushing the framing change into them (Ren–Willis, Proposition 2.12, at `N = 2`; the same
argument with the framing-changing input balls of Morrison–Walker–Wedrich, *Invariants of
surfaces*, Definition 2.5, at every `N`), using the framing change of §1.3. At `N = 2` prove the
orientation change formula: for `L` with the orientation of a sublink reversed,
`KhR₂(L, o) ≅ KhR₂(L)[·]{·}` with the shifts of Ren–Willis, (10), by transporting the regrading of
KhovanovHomology §5.5 (which owns the unframed statement) through the comparison of §1.3 and the
change of `w` of §1.1; and its lasagna form (Ren–Willis, (16)) on two-handlebodies.

*Needs:* §§1.1, 1.3, 3.4, 5.2; KhovanovHomology §5.5.

### 6.2 Unlinks and `S² × D²`

Prove Manolescu–Neithalath, Lemma 5.1, for every `N`: the braid group action on `KhR_N` of an unlink
factors through the symmetric group (the square of each generator acts by `A^{⊗n}`-module
automorphisms of a rank-one module, hence by `±1`, and the sign is fixed by a cup). Prove their Theorem 1.2: `S₀^N(S² × D²; ∅)` is
supported in homological degree `0`, is a commutative ring under the boundary sum
`S² × D² ♮_{S² × I} S² × D² ≅ S² × D²`, and is isomorphic as a ring to
`ℤ[A₁, …, A_{N−1}, A₀, A₀⁻¹]`, where `A_k` is the sphere `S² × {0}` with `N − 1 − k` dots, of quantum
degree `−2k`, and the part of homology class `α ∈ ℤ` is spanned by the homogeneous polynomials of
degree `α`. Deduce at `N = 2`: for every `α`, `S₀^{2}_{0,q}(S² × D²; ∅; α) ≅ ℤ` for `q = −2k`,
`k ≥ 0`, and `0` otherwise. The proof uses §5.2 for the `0`-framed unknot, whose cables are unlinks.
Prove Manolescu–Walker–Wedrich, Example 3.8: attaching a three-handle along `S² × {p}`,
`p ∈ ∂D²`, gives `B⁴`, and §5.3 sets `A₀ = 1`, `A₁ = ⋯ = A_{N−1} = 0`; and their Remark 3.9: for a
three-handle attached to any `W` along `S`, `S₀^N(W'; L') ≅ S₀^N(W; L)/(A₀ − 1, A₁, …, A_{N−1})` for the
module structure over `S₀^N(S² × D²)` near `S`.

*Needs:* §§1.3, 4.4, 5.2–5.3.

**Checks.**
- In class `0`, degree `(0, 0)` contains `[∅]`. In class `1`, the sphere `S² × {0}` with `d` dots
  has quantum degree `2(1 − N) + 2d`, which is `−2k` for `d = N − 1 − k`; at `N = 2` the sphere with
  one dot has degree `(0, 0)` and without dots `(0, −2)`. The sphere lies in no ball, so the
  vanishing of §4.3 does not apply to it.
- The Laurent ring has `A₀` invertible in class `1` and degree `0`, so every class `α ∈ ℤ` has a
  nonzero part in degree `(0, 0)`, namely `ℤ A₀^α`.

### 6.3 Symmetric group actions on gl(2) cables

Prove Grigsby–Licata–Wehrli, Proposition 9, for `KhR₂` of cables of a framed knot in `S³`
(Manolescu–Neithalath, Proposition 3.6 and Remark 3.7): `β(σᵢ) = id + Ẑ(i) ∘ Ẑ^r(i) = β(σᵢ⁻¹)`, so
the braid group action factors through the symmetric group. Deduce Manolescu–Neithalath,
Proposition 3.8, with `KhR₂` in place of `Kh` (Ren–Willis, Proposition 2.10 and footnote 10): when
`2` is invertible in `R`, the relations of §5.2 reduce to `S_{2r+|α|}`-invariance and `ψ^[1] ∼ id`,
using that `Ẑ^r ∘ Ẑ` is `2 · id` (the torus value).

*Needs:* §§1.3, 5.1–5.2.

## Layer 7: the Lee module and lasagna `s`-invariants

Throughout this layer `N = 2`.

### 7.1 Canonical generators of framed links

For a framed oriented link `L` and an orientation `o` of its underlying unoriented link, define the
canonical Lee generator `x_o ∈ KhR_Lee(L)` from Lee's generator `[s_o]` of
EquivariantKhovanovHomology §5.3, transported through the identification of the Lee specialization
of GlNLinkHomologyFunctoriality §§7.1–7.2 and the mirror of §1.3, with the normalization of
Ren–Willis, Appendix B. Prove Ren–Willis, Proposition 2.8: `x_∅ = 1`; for the `n`-framed unknot
`x_o = a`, `x_ō = b` (with `a = (1 + X)/2`, `b = (1 − X)/2`) shifted by `{−n − 1}`; `x_o` has
homological degree `−2 lk(L₊(o), L₋(o))`; the `ℤ/4` degrees of `x_o ± x_ō`; and the exact cobordism
formula `KhR_Lee(S)(x_o) = 2^{n(S)} Σ_{O|_L = o} (−1)^{n(S₋(O))} x_{O|_{L'}}`, with
`n(Σ) = (−χ(Σ) + #∂₊Σ − #∂₋Σ)/2`. The exact scalars come from the honest functoriality and the
simple resolutions of GlNLinkHomologyFunctoriality §4.3, refining the unit multiples of
EquivariantKhovanovHomology §5.4. Define `s_gl2(L) := q(x_{o_L}) − 1` and prove
`s_gl2(L) = −s(mL) − w(L)` for Rasmussen's `s` of EquivariantKhovanovHomology Layer 7
(Ren–Willis, (13)).

*Needs:* §§1.3–1.4; GlNLinkHomologyFunctoriality §§4.3, 7.1–7.2; EquivariantKhovanovHomology §§5.3–5.4; EquivariantKhovanovHomology Layer 7.

### 7.2 The Lee skein lasagna module

Define double classes `H₂^{L,×2}(X)` (pairs `(α₊, α₋)` with `∂α± = Σ ε_{i,±}[Lᵢ]`,
`ε_{i,±} ∈ {0, 1}`, `ε_{i,+} + ε_{i,−} = 1`; Ren–Willis, §4.1), double skeins and canonical Lee
lasagna fillings (Ren–Willis, Definitions 4.2, 4.7). Prove their Theorem 4.1: `S₀^{Lee}(X; L)` has basis the canonical generators
`x_{α₊,α₋}`, one for each double class, with homological degree `−2α₊ · α₋`, homology class
`α₊ + α₋`, the `ℤ/4` degrees of `x_{α₊,α₋} ± x_{α₋,α₊}` and the relation between their filtration
degrees. Prove their Theorem 4.9 on cobordism maps of canonical generators.

*Needs:* §§3.4–3.5, 7.1.

**Checks.**
- For the unknot `U ⊂ ∂B⁴`, `∂ : H₂(B⁴, U) → H₁(U)` is an isomorphism, so the double classes are
  `(∗, 0)` and `(0, ∗)`, `∗ = ∂⁻¹[U]`, matching `dim KhR_Lee(U) = 2` through §4.1. Allowing
  integers `ε_{i,±}` with `ε_{i,+} + ε_{i,−} = 1` would give the infinitely many pairs
  `(k∗, (1 − k)∗)`.

### 7.3 Lasagna `s`-invariants

Define `s(X; L; α₊, α₋) := q(x_{α₊,α₋}) − 2α₊ · α₋ ∈ ℤ ∪ {−∞}` for a double class
`(α₊, α₋) ∈ H₂^{L,×2}(X)`, and `s(X; L; α) := s(X; L; α, 0) = q(x_{α,0})` for `α ∈ H₂^L(X)`
(Ren–Willis, Definition 4.10). Prove their Theorem 4.11, items (0) to (6): (0) the value on the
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
`s(X'; i_*α) ≤ s(X; α)`; and `s(X; 0) ≤ 0` for every compact oriented `X`. Deduce the last from
the monotonicity, applied to the inclusion of the empty manifold, and Theorem 4.11 (0),
`s(∅; ∅; 0) = 0`, as Ren–Willis do; this deduction holds for any invariant of compact oriented
four-manifolds with these two properties. Recover Rasmussen's slice
genus bound for `X = B⁴` (Rasmussen, Theorem 1).

*Needs:* §7.3; GeometricTopology §1.7 (genus of compact surfaces); SurfacesInFourManifolds §§3.3,
6.1 (homology classes of embedded surfaces, relative classes of surfaces bounded by a link).

**Checks.**
- `s(S⁴; 0) = 0`: the empty filling `x_{0,0} = [∅]` has filtration degree `0` and spans
  `S₀^{Lee}(S⁴)`.
- For the `0`-framed unknot `U`, `x_o = a` has filtration degree `1` (§1.4), so `s_gl2(U) = 0` and
  `s(B⁴; U) = 1 = −s(U) − 0 + 1`.

## Layer 8: blob homology

### 8.1 Fields and local relations

For `W` and `L`, the *fields* `F(W; L)` are the `R`-module of §3.1 before the relation, the direct
sum over (input balls, surface) of the tensor products of labels. For an abstract 4-ball `B` and a
link `c ⊂ ∂B`, the *local relations* `U(B; c) := ker(ev : F(B; c) → 𝓗(∂B, c))`. Prove that local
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
differential `∂ = Σᵢ (−1)^{i+1}` (forget the `i`-th blob) (Morrison–Walker, Definitions 3.1.4–3.1.6, with smooth balls in place of their gluing
decompositions). Prove `∂² = 0`, functoriality under diffeomorphisms of pairs, the disjoint union
isomorphism `B_*(W₁ ⊔ W₂) ≅ B_*(W₁) ⊗ B_*(W₂)` with the Koszul convention, and the gluing chain map
`B_*(W) → B_*(W_gl)` (their Properties 1.3.1–1.3.3, Proposition 3.2.3). Write
`S_i^𝓗(W; L) := H_i(B_*(W; L))`.

*Needs:* §8.1; Mathlib `ChainComplex`, `HomologicalComplex.homology`.

### 8.3 Zeroth homology and the ball

Prove `H₀(B_*(W; L)) ≅ S₀^𝓗(W; L)` (Morrison–Walker,
Proposition 3.1.1), comparing the image of `B₁` with the relation of §3.2 by fragmenting every
isotopy of `W` rel `∂W` into isotopies supported in balls (GeometricTopology §3.3). Over a field,
prove the contractibility of the ball (Morrison–Walker, Proposition 3.2.1): for an abstract 4-ball
`B`, the projection `B_*(B; L) → 𝓗(∂B, L)` is a chain homotopy equivalence, with homotopy adding `B`
as an outermost blob; so `S_i^𝓗(B; L) = 0` for `i > 0` and `S₀^𝓗(B; L) = 𝓗(∂B, L)`. Prove that
disjoint unions of balls have contractible blob complexes over a field (their Corollary 3.2.2).

*Needs:* §§4.1, 8.2; GeometricTopology §3.3.

**Checks.**
- For `KhR_N`, `W = B⁴` and `L = ∅`, `B_*(B⁴)` is quasi-isomorphic to `k` in degree `0`. A blob
  around a local sphere filling is a one-blob diagram (the sphere evaluates to `0`, so it is a local
  relation) whose boundary is the sphere filling; so `[sphere] = 0` in `H₀`, as in §4.3.

## Scope and ownership

**This roadmap owns** the skein lasagna theory of an arbitrary functorial link homology in
3-spheres: the definition of that input (§1.2), duality and the copairing (§1.5), the lasagna operad
and the lasagna algebra structure (Layer 2); lasagna fillings, the skein lasagna module, its
presentations, gradings, functoriality, gluing (including surfaces with tangle boundary at the
corners of a cut), the space of skeins and neck cutting (Layer 3); the ball, three- and four-handle,
four-sphere, empty-filling, connected-sum and one-handle results (Layer 4); the cabled modules and
the two-, three- and one-handle formulas (Layer 5); and the blob complex of lasagna fields with its
zeroth homology and the ball computation (Layer 8). For gl(N) it owns the writhe of framed links in
abstract 3-spheres, the formula
`e(Σ) = w(L₁) − w(L₀)` in `S³ × [0, 1]` and the framed normalization `KhR_N` at every rank with its equivariant, deformed,
`T`-family and Lee versions (§§1.1, 1.3–1.4); the framing change, the symmetric group actions on
unlinks, `S² × D²` and the three-handle cancellation at every rank (§§6.1–6.2); and at rank two the
orientation change, the symmetric group action on cables (§§6.1, 6.3), the normalized Lee generators
of framed links, the Lee skein lasagna module and the lasagna `s`-invariants with their genus bounds
(Layer 7).

**Owned elsewhere and consumed.**

- GlNLinkHomologyFunctoriality owns the gl(N) theory of `1`-labelled oriented links at every rank and
  over every specialization of `Λ_N`, its honest functoriality, the `T`-family and its Lee
  specialization, the comparison with Khovanov homology, the sweep-around move, the functor on
  abstract 3-balls and 3-spheres (including Morrison–Walker–Wedrich, Lemma 4.7, and Theorem 4.9)
  and monoidality. It uses no framings; their normalization is §1.3 here.
- EquivariantGlNLinkHomology owns the specializations of `Λ_N` and the quantum filtration of the
  deformed theories.
- EquivariantKhovanovHomology owns Lee's theorem, the Lee generators up to units and Rasmussen's
  invariant.
- SurfacesInFourManifolds owns framed embedded surfaces in four-manifolds, their isotopy,
  push-offs, normal Euler numbers (absolute and relative) and gluing.
- KnottedSurfaceMovies owns tangles in compact oriented three-manifolds rel boundary points and
  their gluing (§§1.1, 1.3); their framings are Conventions 3 here.
- FourManifolds owns framed-link two-handlebodies, their homology bases and Kirby moves (§1.4).
  The skein lasagna module is defined without a handle decomposition, so the handle formulas of
  Layer 5 hold for every decomposition and need no Cerf theory; the CerfTheory roadmap is not a
  supplier.
- Links in `S¹ × S²` and their homology are the AnnularKhovanovHomology roadmap's (§§7.3–7.4);
  one-handles are treated here through the coinvariants of §5.4, which do not use it.
- GeometricTopology owns collars, gluing, handle attachment, connected sum, tubular neighbourhoods
  and isotopy extension (Layers 1 and 3), and linking numbers (§4.3).

**Out of scope, with no owner.** Skein lasagna modules of colored gl(N) homology: functoriality of
colored links in `S³` needs a colored sweep-around move, which is not proved in the literature
(GlNLinkHomologyFunctoriality, Scope and ownership); once a colored theory satisfies §1.2, Layers
2–5 and 8 apply to it verbatim. The deformed gl(N) skein lasagna modules beyond their definition:
the decomposition of Morrison–Walker–Wedrich, *Invariants of surfaces*, Theorem 3.3, their
non-vanishing Theorem A and the genus bounds of their Corollary B, which at `N = 2` are related to
Layer 7. The extension of a functor on links in `ℝ³` to the data of §1.2 for an arbitrary theory
(Morrison–Walker–Wedrich, *Invariants of surfaces*, Theorem 2.1, first item); for gl(N) it is
GlNLinkHomologyFunctoriality Layer 8. Computations needing Rozansky's categorified projectors or
Khovanov's center theorem: Manolescu–Neithalath, Theorem 1.3 (disk bundles `D(p)`, `p ≠ 0`, and
`ℂP²`, at `N = 2`), the knot-trace computations of Ren–Willis, and Manolescu–Walker–Wedrich,
Theorem 1.5(b)–(c) and Theorem 4.23 (the module of `S¹ × B³` with `2p` parallel circles at `N = 2`:
four-dimensional for `p = 1`, infinite dimensional for `p ≥ 2`). Beyond
Layer 8: the action of singular chains on the diffeomorphism group on the blob complex
(Morrison–Walker, Theorem 5.2.1), the `A∞` gluing formula (their Theorem 7.2.1), the product
formula, the comparison with Morrison–Walker's general definition through gluing decompositions,
the skein exact triangle on blob homology, and homotopy-coherent lasagna theories.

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

At every rank `N ≥ 2`, for `1`-labelled links:

- §0.2: the circle algebra `A_(1,N)` and the closed-surface values (torus `N`).
- §§6.2–6.3: the functor on links in `ℝ³` over every specialization of `Λ_N`, monoidality for split
  links, closed-surface values.
- §§8.1–8.3: links in abstract 3-balls and 3-spheres, cobordisms in abstract `ℝ³ × [0, 1]` and
  `S³ × [0, 1]`, the evaluation isomorphisms, the sweep-around move, Morrison–Walker–Wedrich,
  Lemma 4.7, and the monoidality of their Proposition 4.15, for every ring map `Λ_N → R` (in
  particular `ℤ`, `R`, `Λ_N`, `R[T]` at `N = 2` and the Lee specialization over `ℚ`).
- §9.1: for a constant coefficient system, movie maps filtered of degree `(N − 1)χ` for the
  quantum filtration of EquivariantGlNLinkHomology §6.1, as base changes of homogeneous maps
  (stated there over `ℂ`; §1.4 uses the same argument over every ring concentrated in degree `0`).

At rank `N = 2`:

- §4.3: simple resolutions at the Lee specialization (for the exact scalars of §7.1).
- §§7.1–7.3: the comparison with Khovanov homology and the Bar-Natan complexes over `Λ₂`.
- §§7.4–7.5: the circle algebra, `ε(1) = 0`, `ε(X) = 1`, `Δ`, at `T = 0` and in the `T`-family, the
  `T`-family functor, and the rank-two closed-surface values (sphere `0`, dotted sphere `1`, torus
  `2`).

### From EquivariantGlNLinkHomology

- §1.1: the universal ring `Λ_N` and its specializations as monic polynomials.
- §6.1: the quantum filtration of the deformed theories by subcomplexes, with filtered
  Reidemeister equivalences.

### From EquivariantKhovanovHomology

- §5.3 (Lee's theorem and the generators `[s_o]`), §5.4 (their behaviour under cobordisms up to
  units), Layer 7 (Rasmussen's invariant and the slice genus bound).

### From SurfacesInFourManifolds

- §§1.2–1.3 (neat embeddings of compact oriented surfaces in compact oriented four-manifolds,
  compatible collars), §2.4 (normal framings as data), §§3.1–3.2 (the normal Euler number of a
  closed surface and relative to boundary framings), §3.3 (relative homology classes of
  surfaces), §3.4 (Euler characteristic bookkeeping), §§4.1–4.2 (push-offs along framings and parallel copies), §§5.1–5.2 (isotopy rel
  boundary and ambient isotopy extension), §§6.1–6.3 (surfaces bounded by links, link cobordisms
  in `S³ × [0, 1]` and surfaces in `B⁴`, gluing along boundary links and the additivity of relative
  normal Euler numbers under gluing), §7.2 (surfaces in the
  four-ball as capped link cobordisms).
- §6.1 also supplies the representability of classes of `H₂(W, L)` with boundary `[L]` by
  surfaces bounded by `L`, used in §3.5.
- Surfaces with tangle boundary meeting the corners of a cut are excluded there; the *tangle
  gluing* target of §3.4 builds them here.

### From KnottedSurfaceMovies

- §1.1 (oriented tangles in compact oriented three-manifolds rel signed boundary points, isotopy
  rel boundary), §1.3 (gluing of tangles along boundary surfaces). Framings are added in
  Conventions 3.

### From FourManifolds

- §1.4: framed-link two-handlebodies, the basis of `H₂` by capped cores, the framed linking matrix
  and handle slides.

### From GeometricTopology

- §1.1 (collars), §1.2 (ball complements), §1.3 (gluing, face gluing, handle attachment with its
  rounded corners, exterior collars), §1.4 (connected sum and its cut-and-glue description), §1.5
  (tubular neighbourhoods), §1.7 (compact smooth surfaces and their genus), §3.3 (isotopy extension
  and its relative and parametric forms, the disc theorem), §4.3 (linking numbers).

### From other roadmaps

- AlgebraicTopology Layer 2 (relative singular homology), Layer 3 (excision), §6.3 (fundamental classes of
  compact manifolds with boundary), §6.4 (Poincaré–Lefschetz duality).
- DeRhamCohomologyAndDuality Layer 5 (finite-parameter relative transversality).
- DifferentialGeometry Layer 5 (boundary orientation).
- KhovanovHomology §5.4 (the mirror image), §5.5 (the regrading under reversal of a component).

## References

- [Morrison–Walker–Wedrich, *Invariants of 4-manifolds from Khovanov–Rozansky link homology*, Geom. Topol. 26 (2022), arXiv:1907.12194v3][mww]; cited in the numbering of v3 (Sections 1, 4 and 5, the only parts cited here, are numbered identically in v5; Sections 2 and 3 are not).
- [Morrison–Walker–Wedrich, *Invariants of surfaces in smooth 4-manifolds from link homology*, arXiv:2401.06600v3][mww3], cited as *Invariants of surfaces*.
- [Manolescu–Neithalath, *Skein lasagna modules for 2-handlebodies*, J. Reine Angew. Math. 788 (2022), arXiv:2009.08520v2][mn]; cited in the numbering of v2 (v1 lacks Propositions 3.6–3.8 and Lemma 5.1).
- [Manolescu–Walker–Wedrich, *Skein lasagna modules and handle decompositions*, Adv. Math. 425 (2023), arXiv:2206.04616v2][mww2]; cited in the numbering of v2 (in v1 the introduction has no Remark 1.4, and Theorem 1.5 is Theorem 1.4).
- [Ren–Willis, *Khovanov homology and exotic 4-manifolds*, arXiv:2402.10452v3][rw]; cited in the numbering of v3.
- [Morrison–Walker, *Blob homology*, Geom. Topol. 16 (2012), arXiv:1009.5025v3][mw]; cited in the numbering of v3.
- [Grigsby–Licata–Wehrli, *Annular Khovanov homology and knotted Schur–Weyl representations*, Compos. Math. 154 (2018), arXiv:1505.04386][glw].
- [Beliakova–Hogancamp–Putyra–Wehrli, *On the functoriality of sl(2) tangle homology*, Algebr. Geom. Topol. 23 (2023), arXiv:1903.12194v2][bhpw]; cited in the numbering of v2.
- [Rasmussen, *Khovanov homology and the slice genus*, Invent. Math. 182 (2010), arXiv:math/0402131][ras].

[mww]: https://arxiv.org/abs/1907.12194v3
[mww3]: https://arxiv.org/abs/2401.06600v3
[mn]: https://arxiv.org/abs/2009.08520v2
[mww2]: https://arxiv.org/abs/2206.04616v2
[rw]: https://arxiv.org/abs/2402.10452v3
[mw]: https://arxiv.org/abs/1009.5025v3
[glw]: https://arxiv.org/abs/1505.04386
[bhpw]: https://arxiv.org/abs/1903.12194v2
[ras]: https://arxiv.org/abs/math/0402131
