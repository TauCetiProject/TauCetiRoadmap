# Roadmap: higher Teichmüller theory, a dictionary

**Summary.** This roadmap gives research papers in higher Teichmüller theory the general definitions
on which they build the statements of their main theorems, each with the basic facts and checks
that show it is the intended notion. It proves no classification and no research theorem: a later
roadmap that needs one states it and cites the definitions here. The representations that many of
those theorems are about, Hitchin, maximal and Θ-positive representations, are not defined here.

It has two strands that share no layer. The geometric strand, over a real vector space `V` of
finite positive dimension, a real reductive group `G` with a Cartan involution and a finitely
generated or hyperbolic group `Γ`, defines properly convex sets in projective space with their
faces and automorphisms, transverse flags, the Cartan projection and singular-value gaps, flow
spaces, Anosov representations, and limit sets and convex cocompactness on proper CAT(0) Gromov
hyperbolic spaces and in projective space. The algebraic strand, over a field `k` with a smooth
projective curve `X`, a line bundle `L` and a representation `V` of a smooth affine group `H` with
reductive identity component, defines isotropy data of real reductive groups, cocharacter
filtrations, `L`-twisted `(H, V)`-pairs (real-group Higgs bundles among them), degrees of
reductions, α-(semi, poly)stability, S-equivalence and a predicate for moduli spaces of pairs.

Its headline theorems are these.

- A subset of `ℙ(V)` is properly convex exactly when it is the projectivisation of a convex cone
  whose closure is salient.
- Let `K ⊆ ℙ(V)` be properly convex with nonempty interior, and `ξ` a boundary point. Read in an
  affine chart containing the closure of `K`, the face of `ξ` is the smallest exposed face of that
  closure containing `ξ`. So `ξ` is extremal exactly when it is an exposed point, and `K` is
  strictly convex exactly when its boundary contains no segment of positive length.
- Let `Γ` be finitely generated, `1 ≤ k ≤ d − 1`, and `𝕜` be `ℝ`, `ℂ` or the fraction field of a
  discrete valuation ring. Whether a homomorphism `Γ → GL_d(𝕜)` is `k`-Anosov (its `k`-th
  singular-value gap grows at least linearly in the word length) does not depend on the finite
  generating set, and does not change under conjugation. For `GL_d(ℝ)` it is the Cartan-projection
  condition for the simple root `α_k`.
- Over an algebraically closed field, α-semistability, α-stability and α-polystability of twisted
  pairs tested on integral cocharacters agree with the tests on real cocharacters used in the
  literature. For `GL_n` acting on its Lie algebra, α-semistability is slope semistability of
  twisted Higgs bundles.

Five neighbours place it. RealSemisimpleLieGroups supplies the parabolic subgroups, flag
manifolds and vector-valued distance behind flags and the Cartan projection;
CoarseGeometryOfGroupsDictionary word metrics, Gromov hyperbolic spaces, hyperbolic groups and their
boundaries; SurfaceGroupCharacterVarieties real reductive data and representation spaces;
SchemeAndStackFoundations torsors, contracted products, stacks, degrees on curves and moduli-space
predicates; and AutomorphicBundles the vector bundle associated with a torsor and a representation,
in which the field of a pair lives, with its change of structure group.

Layers 1 and 2 below treat properly convex sets and their boundaries, Layer 3 flags, Cartan
projections and flow spaces, Layer 4 Anosov representations, Layer 5 limit sets and convex
cocompactness, Layer 6 isotropy data and cocharacter filtrations, Layer 7 twisted pairs and
degrees, Layer 8 stability, and Layer 9 S-equivalence and moduli.

## Conventions

- **Projective space and rays.** `V` is a finite-dimensional real vector space. `ℙ(V)` is Mathlib's
  `Projectivization ℝ V`, with the quotient topology `Projectivization.instTopologicalSpace`. The
  sphere of rays `S(V)` is Mathlib's `Module.Ray ℝ V`, with the quotient topology from `V ∖ {0}`
  defined in 1.1. The point of `ℙ(V)` given by a nonzero `v` is written `[v]`, and its ray is
  written `[v]₊`. `π : S(V) → ℙ(V)` is the projection. Groups act on the left. `GL(V)` is Mathlib's
  `LinearMap.GeneralLinearGroup ℝ V`, with the subspace topology of the finite-dimensional real
  vector space `End(V)`, in which it is open. It acts on both spaces. `PGL(V) = GL(V)/ℝ^×` is its
  quotient by the central subgroup of nonzero scalars, with the quotient topology (1.1), and acts on
  `ℙ(V)`. For `V = ℝ^d` the matrix in the standard basis identifies it, as a topological group, with
  Mathlib's `Matrix.ProjGenLinGroup` carrying Tau Ceti's quotient topology
  `Matrix.ProjGenLinGroup.instTopologicalSpacePGL`. Witness: for `V = ℝ²` the four rays `[±e₁]₊`,
  `[±e₂]₊` map to the two points `[e₁]`, `[e₂]`. Where a statement needs a topology on `V`, `V`
  carries a norm; in finite dimension all norms give the same topology, so nothing depends on it.
- **Cones.** A subset of `ℙ(V)` or `S(V)` is described by the cone of its lifts:
  `ℙ(C) = {[v] : v ∈ C ∖ {0}}` and `S(C) = {[v]₊ : v ∈ C ∖ {0}}` for a cone `C ⊆ V`. Convex cones
  are Mathlib's `ConvexCone ℝ V`, and salient means `ConvexCone.Salient` (no nonzero `v` with `v` and
  `−v` both in the cone). Mathlib's `ProperCone` is a closed pointed cone and need not be salient:
  the closed half-plane `{x₁ ≥ 0}` of `ℝ²`, in the coordinates `x₁, x₂` of the basis `e₁, e₂`, is a
  `ProperCone` and contains `±e₂`.
- **Affine charts.** For a nonzero linear form `f`, the affine chart is `A_f = {[v] : f(v) ≠ 0}`,
  identified with the affine hyperplane `{f = 1}` by `[v] ↦ v/f(v)`. The open hemisphere is
  `S_f = {[v]₊ : f(v) > 0}`.
- **Real reductive groups.** In Layers 3 and 4, `G` is a Lie group with a LieGroups Layer 9
  `CartanInvolution` datum and an `IwasawaData`, such that the group `M` meets every connected
  component of `G` (`G = M·G⁰`). This is the hypothesis of RealSemisimpleLieGroups §3.3. The global
  Cartan involution is written `ϑ`, because `Θ` is reserved for sets of simple roots.
  RealSemisimpleLieGroups writes it `Θ`. Its fixed group is `K = G^ϑ`. `𝔞`, the restricted roots
  `Σ`, the simple roots `Π` and the closed chamber `𝔞̄⁺` are as in RealSemisimpleLieGroups'
  Conventions. Connected semisimple groups with finite centre, `GL_d(ℝ)` and `SL_d(ℝ)` are covered.
  For `GL_d(ℝ)` the datum is `ϑ(g) = (gᵀ)⁻¹`, with `𝔞` the diagonal matrices and the upper
  triangular positive system.
- **Parabolic indexing.** For `Θ ⊆ Π`, `P_Θ` is the standard parabolic subgroup whose Levi subgroup
  contains the root spaces of the simple roots outside `Θ`. In RealSemisimpleLieGroups' indexing
  `P_Θ = Q_{Π ∖ Θ}`, so `P_∅ = G` and `P_Π` is the minimal parabolic subgroup. This is GGKW17's
  indexing (GGKW17, §2.2.2, (2.3)–(2.5), pp. 15–16). GGKW17, Remark 2.29, p. 21, records that GW12
  indexes by the complement. Witness: in `SL₃(ℝ)`, `P_{α₁} = Q_{α₂}` is the stabiliser of the line
  `ℝe₁`, while `Q_{α₁}` is the stabiliser of the plane `span(e₁, e₂)`.
- **Opposition involution.** `w₀` is the longest element of the restricted Weyl group, and
  `ι = −w₀` acts on `𝔞` and on `Π`. Witness: for `SL_d(ℝ)`, `ι(α_k) = α_{d−k}` (GGKW17, Example
  2.17, p. 17).
- **Singular values.** For a matrix `g` over `𝕜 = ℝ` or `ℂ`, acting on `𝕜^d` with the standard inner
  product, `σ_1(g) ≥ ⋯ ≥ σ_d(g)` are its singular values. Mathlib's `LinearMap.singularValues` is
  indexed from `0`, so `σ_k` is its value at `k − 1`. Witness: for `g = diag(3, 1/3)` the value at
  `0` is `3 = σ_1`, and the first gap `log(σ_1/σ_2)` is `log 9`.
- **Cartan exponents.** Let `F` be the fraction field of a discrete valuation ring `R` with
  uniformiser `ϖ`. For `g ∈ GL_d(F)`, the Cartan exponents `a_0 ≤ ⋯ ≤ a_{d−1}` are the unique
  monotone exponents with `g ∈ GL_d(R)·diag(ϖ^{a_0}, …, ϖ^{a_{d−1}})·GL_d(R)` (Tau Ceti
  `TauCeti.existsUnique_monotone_mem_doubleCoset_diagGL_zpow`). When the residue field has `q`
  elements, the non-archimedean singular values are `σ_i = q^{−a_{i−1}}`, in decreasing order.
  Witness: `diag(ϖ, ϖ⁻¹)` has Cartan exponents `(−1, 1)`.
- **Word length.** For a finitely generated group `Γ` with a finite generating family `S`, `|γ|_S`
  is Mathlib's `Group.Generators.wordLength`. Mathlib's `Group.Generators.normedGroup` is a
  definition, not an instance. Statements take the word length as a function, as in
  CoarseGeometryOfGroupsDictionary's Conventions.
- **Hyperbolic groups and boundaries.** A hyperbolic group is one of CoarseGeometryOfGroupsDictionary
  §4.1. It comes with a finite generating set `S` for which the word metric is Gromov hyperbolic. Its
  boundary `∂Γ` is the boundary `∂_S Γ` of CoarseGeometryOfGroupsDictionary §4.3, with the subspace
  topology of the bordification `Γ̄ = Γ ⊔ ∂Γ` of §3.2 there. `∂Γ⁽²⁾` is the set of pairs of distinct
  points, with the subspace topology of `∂Γ × ∂Γ`.
- **Contraction sign of the flow form.** The backward flow contracts the tangent spaces of the first
  flag manifold, and the forward flow contracts those of the opposite one (GW12, Definition 2.10,
  p. 13). Witness: for `Γ = ℤ`, `ρ(1) = diag(2, 1/2)` and the flow space of 3.3, the equivariant
  norm on the first family is `4^s` times a fixed norm at the point `s` of the forward sheet. It
  decreases by the factor `4^{−t}` along the backward flow (4.3).
- **Associated bundles.** Torsors carry a right action: for a torsor of SchemeAndStackFoundations
  §1.15 under `P`, whose action is on the left, `e·p` is `p⁻¹` acting on `e`. For a `P`-torsor `E`
  and a `P`-space `M`, `E ×^P M` is the contracted product of SchemeAndStackFoundations §1.16, the
  quotient of `E × M` by `(e·p, m) ∼ (e, p·m)`. When `P` is affine, `E` is a scheme affine over its
  base (SchemeAndStackFoundations §1.1a). For `M` a scheme affine over the base, Tau Ceti's
  `CategoryTheory.Sheaf.Torsor.contractedProductScheme` is this contracted product as a scheme
  affine over the base, and `TauCeti.GroupScheme.pushforwardTorsor` is the extension of structure
  group along a homomorphism to an affine group scheme. For a representation `V` of an affine `P`
  on a finite-dimensional vector space, `E ×^P V` is the vector bundle of AutomorphicBundles §0.4
  (`associatedCoefficient`): the finite locally free sheaf of rank `dim V` obtained by descending
  `O_E ⊗ V` along `E` to the base, whose total space is the contracted product of `E` with the total
  space of `V`. Witness: for the frame bundle `E` of a vector bundle `W` of rank `n`, reduced to the
  stabiliser `P` of `span(e₁, …, e_r)` along a subbundle `F` of rank `r`, the character
  `p ↦ det(p|_{span(e₁, …, e_r)})` gives `E_σ ×^P k = det F`, by `[η, c] ↦ c·η(e₁) ∧ ⋯ ∧ η(e_r)`.
- **Cocharacter sign.** For a cocharacter `λ : 𝔾_m → H`, `P(λ)` is the set of points `h` for which
  `lim_{z→0} λ(z) h λ(z)⁻¹` exists. This is Tau Ceti's dynamic parabolic subgroup. Likewise `V(λ)` is
  the set of vectors with `lim_{z→0} λ(z)·v` existing. The Higgs-bundle literature uses
  `P_s = {g : e^{ts} g e^{−ts} bounded as t → +∞}` for `s ∈ i𝔨`. Then `P_s = P(λ)` when `−dλ(1)` is
  a positive multiple of `s`, which is RealSemisimpleLieGroups §4.4's `P_s = dynamicalParabolic (−s)`.
  Witness: in `SL₂`, `λ(z) = diag(z, z⁻¹)` gives the upper triangular `P(λ)`, while
  `s = diag(1, −1)` gives the lower triangular `P_s = P(−λ)`.
- **Invariant forms and the parameter α.** For a reductive group `H` over an algebraically closed
  field with a maximal torus `T ⊆ H⁰`, `B` is a positive definite symmetric `ℚ`-bilinear form on
  `X_*(T) ⊗ ℚ` that is invariant under `N_H(T)`. Its extension to `X_*(T) ⊗ ℝ` has the same name.
  `Z` is the identity component of the centre of `H⁰`. The stability parameter `α` is a real central
  cocharacter: an element of `X_*(Z) ⊗ ℝ` fixed by the conjugation action of `H`. It pairs with
  cocharacters by `⟨α, λ⟩ = B(α, λ)`. This is GGM09's `α ∈ i𝔷` under `α ↦ dα(1)` (GGM09,
  Definition 2.9, p. 10). Witness: for `GL_n` with the trace form and `α = μ·1`, the cocharacter
  `λ = diag(z·1_r, 1_{n−r})` has `⟨α, λ⟩ = μr`.
- **Curves.** A curve is as in SchemeAndStackFoundations Layer 3: an integral separated `k`-scheme of
  finite type of dimension one. Line bundles are Tau Ceti's
  `TauCeti.AlgebraicGeometry.InvertibleSheaf`. Degrees are
  `TauCeti.AlgebraicGeometry.InvertibleSheaf.eulerDegree` and
  `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree`
  (SchemeAndStackFoundations §3.3).

## Layer 1: convex sets in projective space and in the sphere of rays

### 1.1 Rays, affine charts and projective spans

Let `V` be a real vector space of finite dimension `n ≥ 1`. Define the topology of the sphere of
rays `S(V) = Module.Ray ℝ V` as the quotient topology along `v ↦ [v]₊` (Mathlib `rayOfNeZero`) from
`V ∖ {0}`. Define the projection `π : S(V) → ℙ(V)`, `[v]₊ ↦ [v]`, and the antipodal map
`[v]₊ ↦ [−v]₊` (Mathlib's negation on `Module.Ray`). Define the affine chart `A_f` and the open
hemisphere `S_f` of a nonzero linear form `f`, and the group `PGL(V)` with its quotient topology, as
in Conventions. Define the projective span of `A ⊆ ℙ(V)` as `ℙ(W)`, where `W` is the linear span of
the lifts of the points of `A`. The span of a subset of `S(V)` is `S(W)`, defined the same way. The
dimension of `A` is `dim W − 1` (BV25, §3.1, p. 21, opening paragraph and Definition 3.3).

The construction has the following API.

- `S(V)` is compact and Hausdorff. For any norm on `V`, `v ↦ [v]₊` restricted to the unit sphere is
  a homeomorphism onto `S(V)`. `ℙ(V)` is compact and Hausdorff by Tau Ceti
  `Projectivization.instCompactSpace` and `Projectivization.instT2Space`.
- `π` is continuous, surjective and two-to-one, with fibres `{x, −x}`. On unit vectors this is Tau
  Ceti `Projectivization.mk_eq_mk_iff_of_norm_eq_one`: two unit vectors give the same point of
  `ℙ(V)` exactly when they are equal or antipodal. `π` is a covering map, and the antipodal map is a
  fixed-point-free involutive homeomorphism.
- `A_f` is Tau Ceti's `Projectivization.linearProjectionDomain f`, which is open
  (`Projectivization.isOpen_linearProjectionDomain`), and `[v] ↦ v/f(v)` is Tau Ceti's
  `Projectivization.normalizedRep f`, continuous on `A_f`
  (`Projectivization.continuousOn_normalizedRep`). It is a homeomorphism from `A_f` onto `{f = 1}`,
  with inverse `v ↦ [v]`. The projection `π` restricts to homeomorphisms from `S_f` and from
  `S_{−f}` onto `A_f`.
- `GL(V)` acts on `S(V)` and on `ℙ(V)` by homeomorphisms (Mathlib's `MulAction` instances), and
  `π` is equivariant. The element `g` carries `A_f` to `A_{f∘g⁻¹}`, `S_f` to `S_{f∘g⁻¹}`, and spans
  to spans.
- `PGL(V)` is a Hausdorff topological group, and the action map `PGL(V) × ℙ(V) → ℙ(V)` is
  continuous. For `V = ℝ^d` the library has most of this. Mathlib's `MulAction` instance of
  `Matrix.ProjGenLinGroup` on the projective space of `ι → K`, in the file
  `Mathlib/LinearAlgebra/Projectivization/Action.lean`, is the action of `GL_d` descended through
  the scalars by `Matrix.ProjGenLinGroup.mulActionOfGL` (`Projectivization.PGL.mk_smul_mk`).
  `Matrix.ProjGenLinGroup` with Tau Ceti's quotient topology is a topological group, and a
  `T3Space` over a Hausdorff ring: the `IsTopologicalGroup` and `T3Space` instances of the Tau Ceti
  file `TauCeti/Topology/Algebra/Matrix/GeneralLinearGroup/ProjGenLinGroup.lean`. The quotient map
  from `GL_d(ℝ)` is open (`Matrix.ProjGenLinGroup.isOpenQuotientMap_mk`). A group acting linearly
  and jointly continuously on `V` acts jointly continuously on `ℙ(V)`
  (`Projectivization.instContinuousSMul`), and `PSL_d` does
  (`Projectivization.instContinuousSMulPSL`). The target of this item is the joint continuity of
  the action of `PGL_d(ℝ)`, and the transport from `ℝ^d` to `V` along a basis. Route: the action of
  `GL(V)` on `ℙ(V)` is trivial on the scalars, so it descends to `PGL(V)`; for `ℝ^d` this is
  Mathlib's instance. The product of the open quotient map `GL(V) → PGL(V)` with the identity of
  `ℙ(V)` is a quotient map, and the action map of `GL(V)` is continuous.

**Checks.**

- For `V = ℝ²`, `S(V)` is a circle and `π` identifies antipodal rays. The rays `[e₁]₊` and `[−e₁]₊`
  are distinct but have the same image. A topology that made `π` injective would make `S(V)` the
  projective line.
- For `V = ℝ²` and `f = e₁*`, `A_f = ℙ¹ ∖ {[e₂]}` is identified with `ℝ` by `[x : y] ↦ y/x`, and both
  `S_f` and `S_{−f}` map homeomorphically onto it.

*Needs:* Mathlib `Module.Ray`, `rayOfNeZero`, `Projectivization`,
`Projectivization.instTopologicalSpace`, `LinearMap.GeneralLinearGroup`, `Matrix.ProjGenLinGroup`,
`Matrix.ProjGenLinGroup.mulActionOfGL`, `Projectivization.PGL.mk_smul_mk` and the `MulAction`
instance of `Matrix.ProjGenLinGroup` on projective space;
Tau Ceti `Projectivization.instT2Space`, `Projectivization.instCompactSpace`,
`Projectivization.mk_eq_mk_iff_of_norm_eq_one`, `Projectivization.linearProjectionDomain`,
`Projectivization.isOpen_linearProjectionDomain`, `Projectivization.normalizedRep`,
`Projectivization.continuousOn_normalizedRep`, `Matrix.ProjGenLinGroup.instTopologicalSpacePGL`,
the `IsTopologicalGroup` and `T3Space` instances on `Matrix.ProjGenLinGroup`,
`Matrix.ProjGenLinGroup.isOpenQuotientMap_mk`, `Projectivization.instContinuousSMul`,
`Projectivization.instContinuousSMulPSL`.

### 1.2 Convex and properly convex sets

A subset `Ω ⊆ ℙ(V)` is convex (`IsProjConvex`) when it lies in some affine chart `A_f`, `f ≠ 0`, and
its image in `{f = 1}` under Tau Ceti's `Projectivization.normalizedRep f` is convex (Mathlib
`Convex ℝ`). It is properly convex (`IsProperlyConvex`) when it is convex and its closure `Ω̄` in
`ℙ(V)` is convex. A properly convex domain is a nonempty open properly convex set (DGK24, §1.1,
p. 3, and §2.1, p. 16, where the convexity of `Ω` itself is left implicit). For a set `C ⊆ V`, the
set `ℙ(C)` of Conventions is `coneProjectivization C`.
A subset `K ⊆ S(V)` is convex when `K = S(C)` for a convex cone `C`. It is properly convex when
moreover `K̄` contains no pair of antipodal points (BV25, Definition 3.1, p. 21).

The definitions have the following API.

- *Chart independence.* If `Ω ⊆ A_f ∩ A_g` is convex in `A_f`, it is convex in `A_g`. Proof: let
  `x, y ∈ Ω`. The projective line through them meets `ℙ(ker g)` in one point, which lies on exactly
  one of the two arcs between `x` and `y`. The segment of `A_f` lies in `Ω ⊆ A_g`, so it is the
  other arc, which is the segment of `A_g`.
- *Cone description* (`isProperlyConvex_iff_exists_convexCone`). For `V` of positive dimension,
  `Ω ⊆ ℙ(V)` is properly convex if and only if `Ω = ℙ(C)` for a convex cone `C` (Mathlib
  `ConvexCone ℝ V`) whose closure (`ConvexCone.closure`) is salient. Then `Ω̄ = ℙ(C̄)`, and `Ω̄`
  lies in `A_f` for every `f` positive on `C̄ ∖ {0}`. Such an `f` exists because the dual cone of a
  closed salient cone has nonempty interior. Route: for the forward direction, take a chart `A_g`
  in which `Ω̄` is convex. By chart independence `Ω` is convex there too, and `C` is the cone over
  its image in `{g = 1}`. That image has compact closure, the image of the compact set `Ω̄`, which
  avoids `0`, so the closure of `C` is the cone over it together with `0`, on which `g` is positive
  away from `0`. For the converse, `ℙ(C)` lies in `A_f`, with image `C ∩ {f = 1}`, and its closure
  `ℙ(C̄)` has the convex image `C̄ ∩ {f = 1}`.
- *Bounded charts.* A properly convex set is bounded in an affine chart containing its closure.
- *Two lifts.* For a nonempty properly convex `Ω ⊆ ℙ(V)`, `π⁻¹(Ω)` is the disjoint union of two
  properly convex subsets of `S(V)`, exchanged by the antipodal map. Each of them is mapped
  homeomorphically onto `Ω` by `π`.
- *Hemispheres.* `K ⊆ S(V)` is properly convex if and only if it is convex and `K̄` lies in an open
  hemisphere `S_f`.
- Intersections of convex, or of properly convex, subsets of `S(V)` are again of the same kind
  (BV25, p. 21, after Definition 3.1). Elements of `GL(V)` and of `PGL(V)` preserve all the notions
  of this section.

**Checks.**

- The open simplex `Δ = ℙ({x : x_i > 0 for all i})` and the ball
  `B = ℙ({x : x₀ > 0, x₀² > x₁² + ⋯ + x_d²})`, the projective model of `ℍᵈ`, are properly convex
  domains: the closures of both cones are salient. For the ball the cone is the open future light
  cone. The set `{x₀² > x₁² + ⋯ + x_d²}` has the same image in `ℙ(V)`, but it is the union of two
  opposite cones: it contains `e₀` and `−e₀` but not their midpoint `0`, so it is not convex, and
  its closure contains the opposite vectors `±e₀`.
- For `dim V ≥ 2`, an affine chart `A_f` is convex but not properly convex, because its closure is
  `ℙ(V)`. In `ℙ(ℝ³)`, `ℙ({x₀ > 0, x₁ > 0})` is an open half-plane of the chart `x₀ = 1`. The closure
  of its cone contains `e₂` and `−e₂`, so it is convex but not properly convex.
- A projective line `ℙ(W)` with `dim W = 2` is not convex, because every hyperplane meets it. A
  point, and a closed segment (one of the two closed arcs between two distinct points of a
  projective line), are properly convex.
- For `dim V ≥ 2`, the closed hemisphere `{[v]₊ : f(v) ≥ 0}` is convex in `S(V)` but not properly
  convex, because it contains `[v]₊` and `[−v]₊` for `v ∈ ker f ∖ {0}`. For `dim V = 1`, `ker f = 0`
  and it is the single ray on which `f > 0`, which is properly convex. In every dimension its image
  under `π` is all of `ℙ(V)`.
- In the chart `x₀ = 1` of `ℙ(ℝ³)`, the open unit disc minus its centre has the closed disc as
  closure, which lies in the chart and is convex. The set itself is not convex: the segment from
  `(−½, 0)` to `(½, 0)` passes through the centre. So it is not properly convex. Asking only for a
  convex closure would admit it, and the cone description would fail: a set `ℙ(C)` with `C̄`
  salient is convex in every affine chart containing its closure, by chart independence.
- The cone description needs `dim V ≥ 1`. For `V = 0`, `ℙ(V)` is empty and its empty subset is
  `ℙ(C)` for the empty cone, whose closure is salient. But there is no nonzero linear form, so the
  empty set lies in no affine chart and is not convex. For `dim V = 1`, `ℙ(V)` is one point, which
  is properly convex and is `ℙ` of the open half-line.

*Needs:* 1.1; Mathlib `Convex`, `ConvexCone`, `ConvexCone.Salient`, `ConvexCone.closure`.

### Examples

The running examples of the geometric strand are the simplex `Δ ⊂ ℙ(ℝ³)`, the ball `B`, and the
stadium of Layer 2. The stadium is the convex hull of the two closed unit discs centred at `(±1, 0)`
in the affine chart `x₀ = 1` of `ℙ(ℝ³)`.

### Dependencies

Mathlib `Module.Ray`, `Projectivization`, `LinearMap.GeneralLinearGroup`, `Matrix.ProjGenLinGroup`
and its action on projective space, `Convex`, `ConvexCone`; Tau Ceti `Projectivization.instT2Space`,
`Projectivization.instCompactSpace`, the affine-chart, unit-vector and action declarations of 1.1,
and the topology of `Matrix.ProjGenLinGroup` with the declarations of 1.1 about it.

## Layer 2: boundary structure of properly convex sets

### 2.1 Convex hulls, spans, relative interior and relative boundary

Let `K ⊆ ℙ(V)` be properly convex and `A ⊆ K̄`. Define the convex hull `conv(A)` as the image in
`ℙ(V)` of Mathlib's `convexHull ℝ` of the image of `A` in an affine chart containing `K̄`. For a
properly convex open `Ω` and `A ⊆ Ω̄`, the hull of `A` in `Ω` is `Ω ∩ conv(A)` (DGK24, Definition
1.1 and the paragraph after it, p. 4). The closed hull of BV25 is the intersection of all closed
convex subsets of `K̄` containing `A` (BV25, Definition 3.2, p. 21). For distinct `x, y ∈ K̄` the
segment `[x, y]` is `conv({x, y})`. The relative interior and the relative boundary of a convex set
are its interior and its frontier in its projective span (BV25, Definitions 3.3–3.4, p. 21).
BV25 states its Definitions 3.2–3.9, used here and in 2.2 and 2.3, for subsets of the sphere of
rays `S(V)`. For a nonempty properly convex `K ⊆ ℙ(V)` they are read through either of the two
lifts of `K` (1.2), whose closure is the lift of `K̄` on the same side: a hyperplane of `S(V)` is
the preimage of one of `ℙ(V)`, `π` maps the closed lift homeomorphically onto `K̄`, and the
antipodal map exchanges the two lifts, so nothing depends on the choice.

The definitions have the following API.

- `conv(A)` does not depend on the chart. In the cone description it is `ℙ` of the convex cone
  generated by the lifts of `A` that lie in the closed salient cone `C̄` over `K̄` (1.2).
- `conv` is monotone and idempotent, and `conv(gA) = g·conv(A)` for `g ∈ PGL(V)`.
- The closed hull of `A` is the closure of `conv(A)`, and the two agree when `A` is compact.
- In a chart containing `K̄`, the relative interior and the relative boundary of `K` are Mathlib's
  `intrinsicInterior ℝ` and `intrinsicFrontier ℝ` of the chart image. The projective span meets
  the chart in the affine span.
- A nonempty convex set has nonempty relative interior. For a properly convex domain `Ω`, the
  relative interior is `Ω` and the relative boundary is the topological boundary `∂Ω = Ω̄ ∖ Ω`.

**Checks.**

- A point has dimension `0`, relative interior itself and empty relative boundary.
- A closed segment `[x, y]` has dimension `1`, relative interior the open segment and relative
  boundary `{x, y}`. Its interior in `ℙ(V)` is empty when `dim V ≥ 3`, which is why the relative
  notions are needed.
- In `Δ ⊂ ℙ(ℝ³)`, the hull in `Δ` of the three vertices is `Δ`. The hull in `Δ` of two vertices is
  empty, because the edge between them lies in `∂Δ`. So the hull in `Ω` differs from `conv(A)`.

*Needs:* 1.2; Mathlib `convexHull`, `intrinsicInterior`, `intrinsicFrontier`.

### 2.2 Supporting hyperplanes and C¹ points

Let `K ⊆ ℙ(V)` be properly convex with nonempty interior, and `ξ ∈ ∂K`. A supporting hyperplane of
`K` at `ξ` is a projective hyperplane `H = ℙ(ker φ)`, `φ ∈ V* ∖ {0}`, with `ξ ∈ H` and
`H ∩ K̄ ⊆ ∂K` (BV25, Definition 3.5, p. 21). The predicate on `φ` is `IsSupportingHyperplane`;
`∂K` is the frontier of `K` in `ℙ(V)`. The point `ξ` is a C¹ point when it has exactly one
supporting hyperplane, and `K` has C¹ boundary when every boundary point is C¹ (BV25, Definition
3.6, p. 21; DGK24, §1.1, p. 4).

The definitions have the following API.

- *Dual-cone description.* Let `C̄` be the closed salient cone over `K̄` and `ξ = [v]` with
  `v ∈ C̄`. Then `ℙ(ker φ)` supports `K` at `ξ` if and only if `φ(v) = 0` and `φ` has constant sign
  on `C̄`. So the supporting hyperplanes at `ξ` are the projectivisation of a face of the dual cone,
  and `ξ` is a C¹ point exactly when that face is one ray.
- In an affine chart containing `K̄`, the supporting hyperplanes at `ξ` are the affine supporting
  hyperplanes of the chart image at `ξ`. Every boundary point has at least one. This is
  ConvexAnalysisAndDuality §1.1 (`exists_support_of_mem_frontier`) in the chart, with an inner
  product on the direction of `{f = 1}`.
- For `g ∈ PGL(V)`, `g` carries the supporting hyperplanes of `K` at `ξ` to those of `gK` at `gξ`.

**Checks.**

- For the ball `B`, the supporting hyperplane at `ξ = [v]` with `x₀² = x₁² + ⋯ + x_d²` is the polar
  hyperplane of `v` for the Lorentzian form, and it is the only one. So `B` has C¹ boundary.
- For `Δ ⊂ ℙ(ℝ³)` at the vertex `[e₀]`, the hyperplanes `ℙ(ker(a x₁ + b x₂))` with `a, b ≥ 0`, not
  both zero, form a one-parameter family of supporting lines. At a point of an open edge
  `{x₂ = 0}` the only supporting line is `ℙ(ker x₂)`. So vertices are not C¹ points and edge points
  are.
- In the stadium (Layer 1, Examples), the junction point `(1, 1)` of the top side and the right
  half-circle has the single supporting line `y = 1`, so it is a C¹ point.

*Needs:* 2.1; ConvexAnalysisAndDuality §1.1.

### 2.3 Faces, extremal points and strict convexity

Let `K ⊆ ℙ(V)` be properly convex with nonempty interior and `ξ ∈ ∂K`. The closed face of `ξ`
(`face K ξ`) is `F_K(ξ) = K̄ ∩ ⋂ H`, the intersection over the supporting hyperplanes `H` at `ξ`. Its
relative interior is the open face (BV25, Definition 3.8, p. 22). BV25 writes `K` for `K̄` here. For
open `K` the intersection with `K` itself would be empty, while the face is required to lie in
`∂K`. The point `ξ` is extremal (`IsExtremalPoint`) when `F_K(ξ) = {ξ}`, and `K` is strictly convex
(`IsStrictlyConvex`) when every boundary point is extremal (BV25, Definition 3.9, p. 22; DGK24,
§1.1, p. 3).

The definitions have the following API. Fix an affine chart `A_f` containing `K̄`, and write `x̃`
for the image of a point `x` of `A_f` in `{f = 1}`.

- *Faces are exposed faces* (`isLeast_normalizedRep_image_face`). `F_K(ξ)` is a closed convex
  subset of `∂K` containing `ξ`, and its chart image is the smallest exposed face (Mathlib
  `IsExposed ℝ`) of the chart image of `K̄` that contains `ξ̃`. It is exposed by any linear form in
  the relative interior of the cone of supporting forms at `ξ` (2.2). Route: a supporting form
  `φ` has constant sign on the chart image of `K̄`, since otherwise it would vanish at an interior
  point; so `ℙ(ker φ) ∩ K̄` is an exposed face. Conversely, an exposed face containing `ξ̃` is all
  of the image, or it is cut out by a linear functional `l` that is not constant on the image, and
  then `l − l(ξ̃)·f` is a supporting form at `ξ`.
- *Extremal means exposed* (`isExtremalPoint_iff_mem_exposedPoints`). `ξ` is extremal if and only
  if `ξ̃` is an exposed point (Mathlib `Set.exposedPoints ℝ`) of the chart image of `K̄`. Extremal
  points are extreme points (Mathlib `Set.extremePoints ℝ`), and the converse fails.
- *No boundary segments* (`isStrictlyConvex_iff_eq_of_segment_subset`). `K` is strictly convex if
  and only if `∂K` contains no segment `[x, y]` with `x ≠ y`: whenever the chart image of `∂K`
  contains Mathlib's `segment ℝ a b`, `a = b`. This holds if and only if every point of `∂K` is an
  extreme point of `K̄`. Proof: a supporting form at the midpoint of a boundary segment vanishes on
  the whole segment, and a face with more than one point contains a segment.
- `F_{gK}(gξ) = g·F_K(ξ)` for `g ∈ PGL(V)`.

**Checks.**

- The ball `B` is strictly convex: every face is a point.
- In `Δ`, the face of a point of an open edge is the closed edge, of dimension `1`. Vertices are
  extremal, and `Δ` is not strictly convex.
- In the stadium, the face of the junction point `ξ = (1, 1)` is the top side
  `[(−1, 1), (1, 1)]`, so `ξ` is not extremal. Yet `ξ` is an extreme point of the stadium: it is
  an endpoint of the only boundary segment through it. Reading "extremal" as "extreme point"
  (Mathlib `IsExtreme`) would call `ξ` extremal. Here `ξ` is also an endpoint of its own face, so
  the open face of `ξ` does not contain `ξ`.
- The junction point of the stadium is C¹ and not extremal, and a vertex of `Δ` is extremal and not
  C¹. The two notions are independent.
- Mathlib's `StrictConvex ℝ` asks the open segment between two distinct points to lie in the
  interior taken in the ambient space. The chart image of `K̄` lies in the affine hyperplane
  `{f = 1}`, whose interior in `V` is empty, so as a subset of `V` it is never `StrictConvex ℝ` once
  it has two points, even for the ball. Strict convexity here is `StrictConvex ℝ` of the chart image
  of `K̄` inside the hyperplane `{f = 1}`, with its own topology: for `B ⊂ ℙ(ℝ³)` in the chart
  `x₀ = 1` this is the closed unit disc of `ℝ²`, which is strictly convex, while the image of `Δ̄` in
  the chart `x₀ + x₁ + x₂ = 1` is a closed triangle, which is not.

*Needs:* 2.2; Mathlib `IsExposed`, `IsExtreme`, `Set.exposedPoints`, `Set.extremePoints`,
`segment`; Tau Ceti `Projectivization.normalizedRep`.

### 2.4 Projective automorphisms and divisible convex sets

For a properly convex domain `Ω ⊆ ℙ(V)`, `Aut(Ω) = {g ∈ PGL(V) : gΩ = Ω}` (DGK24, §2.1, p. 16).
For an open properly convex `K ⊆ S(V)`, `Aut(K) = {A ∈ SL(V) : AK = K}` (BV25, Definition 3.10,
p. 22). A subgroup `Γ ⊆ Aut(Ω)` divides `Ω` when its action on `Ω` is properly discontinuous
(Mathlib `ProperlyDiscontinuousSMul`) and cocompact: `Γ·C = Ω` for a compact `C ⊆ Ω`
(CoarseGeometryOfGroupsDictionary §2.1). `Ω` is divisible when some subgroup divides it (DGK24,
Example 1.13, p. 8, where "divides" means "acts cocompactly on"). BV25 also requires the action to
be free (BV25, Definition 3.12, p. 22). Freeness is not part of the definition here, so a set that
BV25 calls divisible is divisible here.

The definitions have the following API.

- `Aut(Ω)` is a closed subgroup of `PGL(V)`.
- Each `g ∈ Aut(π(K))` has a lift to `GL(V)` preserving `K`, unique up to a positive scalar. This
  identifies `Aut(K)` with the subgroup of `Aut(π(K))` of index at most two whose `K`-preserving
  lifts have positive determinant.
- A subgroup of `Aut(Ω)` that acts properly discontinuously on `Ω` is discrete in `PGL(V)`.
- *Discrete groups act properly discontinuously.* Every discrete subgroup `Γ` of `Aut(Ω)` acts
  properly discontinuously on `Ω` (DGK24, §2.1, p. 16, derives this from the Hilbert metric; the
  route here needs no metric). Route: let `C` be the open convex cone over `Ω`, with `C̄` salient
  (1.2), and suppose that infinitely many distinct `γ_n ∈ Γ` move points `x_n` of a compact
  `Q ⊂ Ω` to points `y_n ∈ Q`.
  - Lift `γ_n` to `g_n ∈ GL(V)` preserving `C`, of operator norm `1`, and set
    `h_n = g_n⁻¹/‖g_n⁻¹‖`. After passing to a subsequence, `g_n → g` and `h_n → h`, both of norm
    `1` and mapping `C̄` into `C̄`, with `gh = hg = c·1` for `c = lim 1/‖g_n⁻¹‖ ∈ [0, 1]`.
  - If `c > 0`, `g` is invertible and `γ_n → [g]` in `PGL(V)`, which a discrete subgroup does not
    allow for distinct `γ_n`.
  - If `c = 0`, choose lifts `x̃_n → x̃` and `ỹ_n → ỹ` in `C`, the image of `Q` in a chart being
    compact. Then `g x̃ = t ỹ` for some `t ≥ 0`.
  - A linear map that maps `C̄` into `C̄` and kills a point `p` of `C` is zero: for every `w` and
    small `ε > 0`, `±ε·g(w) = g(p ± εw)` lies in `C̄`, which is salient. So `t = 0` gives `g = 0`,
    and `t > 0` gives `h ỹ = h g x̃ / t = 0`, hence `h = 0`. Both contradict norm `1`.
- By the previous two items, a subgroup of `Aut(Ω)` divides `Ω` exactly when it is discrete in
  `PGL(V)` and acts cocompactly on `Ω`.

**Checks.**

- Fix `λ > 1` and let `Γ_λ = {[diag(λ^{n₀}, λ^{n₁}, λ^{n₂})] : n₀ + n₁ + n₂ = 0}`. The map
  `[x] ↦ (log(x₁/x₀), log(x₂/x₀))` is a homeomorphism from `Δ` onto `ℝ²`. It carries the action of
  `Γ_λ` to translation by `log λ · (2n₁ + n₂, n₁ + 2n₂)`. These vectors form a lattice of index `3`
  in `(log λ)·ℤ²`, so `Γ_λ ≅ ℤ²` divides `Δ` and acts freely.
- The cyclic group generated by `[diag(λ, 1, 1)]` preserves `Δ` but does not divide it. The
  function `log(x₂/x₁)` is invariant under it and unbounded on `Δ`, so no compact set has all of
  `Δ` as its translates.

*Needs:* 1.1, 1.2; CoarseGeometryOfGroupsDictionary §2.1; Mathlib `ProperlyDiscontinuousSMul`.

### Examples

`Δ` with the lattices `Γ_λ` is divisible but not strictly convex. The ball `B` is strictly convex
with C¹ boundary. The stadium separates extremal points from extreme points.

### Dependencies

Layer 1; ConvexAnalysisAndDuality §1.1; CoarseGeometryOfGroupsDictionary §2.1; Mathlib
`convexHull`, `segment`, `intrinsicInterior`, `intrinsicFrontier`, `IsExposed`, `IsExtreme`,
`Set.exposedPoints`, `Set.extremePoints`, `ProperlyDiscontinuousSMul`; Tau Ceti
`Projectivization.normalizedRep`.

## Layer 3: flags, Cartan projections and flow spaces

### 3.1 Opposite parabolic subgroups and transverse flags

Let `G` be as in Conventions and `Θ ⊆ Π`. Define `P_Θ = Q_{Π ∖ Θ}` (RealSemisimpleLieGroups §4.2),
the opposite parabolic subgroup `P_Θ⁻ = ϑ(P_Θ)`, and the flag manifolds `F_Θ = G/P_Θ` and
`F_Θ⁻ = G/P_Θ⁻`. A pair `(x, y) ∈ F_Θ × F_Θ⁻` is transverse when it lies in the `G`-orbit of the
base pair `(P_Θ, P_Θ⁻)` (GW12, §2.1, p. 11, with footnote 1, and Definition 2.6, p. 12; GGKW17,
§2.2.1, Definition 2.10, p. 14). A pair `(gP_Θ, hP_Θ⁻)` is compatible, or in singular position, when
`gP_Θg⁻¹ ∩ hP_Θ⁻h⁻¹` is a parabolic subgroup of `G`, that is, a conjugate of some `Q_{Π′}` (GGKW17,
Definition 2.10, p. 14).

The definitions have the following API.

- `P_Θ ∩ P_Θ⁻ = L_{Π ∖ Θ}` is the Levi subgroup of RealSemisimpleLieGroups §4.3, `L = Q ∩ Θ(Q)` in
  its notation. So the transverse pairs are identified with `G/L_{Π ∖ Θ}` by the orbit map.
- The transverse pairs form an open dense subset of `F_Θ × F_Θ⁻`. Route: the orbit of the base
  pair is the image of the big Bruhat cell, which is open and dense (RealSemisimpleLieGroups §3.3).
- Cited, not proved here: `(gP_Θ, hP_Θ⁻)` is transverse if and only if `gP_Θg⁻¹ ∩ hP_Θ⁻h⁻¹` is
  reductive, which is GGKW17's definition of transverse parabolic subgroups (GGKW17, §2.2.1,
  Definition 2.10, p. 14, and §2.2.3, (2.6), p. 16).
- `F_Θ` and `F_Θ⁻` are compact smooth manifolds on which `G` acts smoothly
  (SmoothBundlesConnections B1.4; RealSemisimpleLieGroups §4.4 for compactness).
- `P_Θ⁻` is conjugate to `P_{ι(Θ)}` by a representative of `w₀` in `N_K(𝔞)`. So `F_Θ⁻` is
  `G`-equivariantly diffeomorphic to `F_{ι(Θ)}` (GGKW17, §2.5.2, p. 23, the paragraph before Fact
  2.34, with the opposition involution of (2.9), p. 17).

**Checks.**

- `SL₃(ℝ)`, `Θ = {α₁}`: `P_Θ` is the stabiliser of the line `ℝe₁`, and `P_Θ⁻ = ϑ(P_Θ)`, with
  `ϑ(g) = (gᵀ)⁻¹`, is the stabiliser of the plane `span(e₂, e₃)`. So `F_Θ` is the space of lines,
  `F_Θ⁻` the space of planes, and a line and a plane are transverse exactly when the line is not in
  the plane. They are compatible exactly when it is: the two stabilisers then meet in the stabiliser
  of a full flag, a minimal parabolic subgroup, and otherwise in a copy of `S(GL₁ × GL₂)`, which is
  reductive and not parabolic. `P_Θ⁻` is conjugate to `P_{α₂}`, as `ι(α₁) = α₂`. Indexing by the
  roots in the Levi would give the stabiliser of a plane for `Θ = {α₁}`.
- `SL_d(ℝ)`, `Θ = {α_k}`: `F_Θ` is the Grassmannian of `k`-planes and `F_Θ⁻` that of
  `(d − k)`-planes, and a pair is transverse exactly when the two subspaces are complementary
  (GGKW17, Example 2.13, p. 15).
- In real rank one, `Π = {α}` and `P_Π` is the minimal parabolic subgroup. Identifying `F_Π⁻` with
  `F_Π` through `w₀`, two points are transverse exactly when they are distinct, and compatible
  exactly when they are equal (GGKW17, p. 14). For `SO₀(n, 1)`, `F_Π` is the sphere `S^{n−1}`.
- `Θ = ∅` gives `P_∅ = G`, a one-point flag manifold, and every pair is transverse.

*Needs:* RealSemisimpleLieGroups §§3.3, 4.2–4.4; LieGroups Layer 9 (`CartanInvolution`,
`IwasawaData`); SmoothBundlesConnections B1.4.

### 3.2 The Cartan projection and singular-value gaps

Let `G` be as in Conventions. The Cartan projection is `μ : G → 𝔞̄⁺`, `μ(g) = d_𝔞(o, g·o)`, the
vector-valued distance of RealSemisimpleLieGroups §5.5 from the base point `o = 1·K`. Equivalently,
it is the `𝔞̄⁺`-component of `g` in LieGroups' `kakDecomposition` (GGKW17, §2.3.1, pp. 16–17).

For matrices over `𝕜 = ℝ` or `ℂ` and `g ∈ GL_d(𝕜)`, the `k`-th gap (`singularValueGap k g`) is
`gap_k(g) = log(σ_k(g)/σ_{k+1}(g))` for `1 ≤ k ≤ d − 1`, with the singular values of Conventions,
those of Mathlib's `Matrix.toEuclideanLin g` (Mathlib `LinearMap.singularValues`; Tso26, §2.1,
pp. 3–4; BPS19, §3.1, p. 7). For other `k` the formula gives `0`: for `k ≥ d` because
`σ_{d+1} = 0` and Mathlib divides by zero and takes `Real.log 0` as `0`, and for `k = 0` because
natural subtraction makes it `log(σ_1/σ_1)`.

Over the fraction field `F` of a discrete valuation ring `R`, let `ϖ ∈ F^×` be the image of a
uniformiser. For `g ∈ GL_d(F)`, `IsCartanExponents R ϖ g a` says that `a` is the vector of Cartan
exponents `a_0 ≤ ⋯ ≤ a_{d−1}` of `g` (Conventions). Every `g` has exactly one such vector (Tau Ceti
`TauCeti.existsUnique_monotone_mem_doubleCoset_diagGL_zpow`), and it does not depend on the
uniformiser, since two uniformisers differ by a unit of `R`. The integral `k`-th gap of `g` is
`ν_k(g) = a_k − a_{k−1}` for `1 ≤ k ≤ d − 1`: the value at its Cartan exponents `a` of
`exponentGap a k`, which is `0` for other `k`. When the residue field has `q` elements,
`gap_k(g) = ν_k(g)·log q` (GGKW17, Remarks 1.6(a), p. 4, for the non-archimedean Cartan
projection).

The definitions have the following API.

- `μ` is `K`-bi-invariant, `μ(g⁻¹) = ι(μ(g))`, and the norm of `μ(g)` for the inner product of
  RealSemisimpleLieGroups' Conventions is `d(o, g·o)` (RealSemisimpleLieGroups §5.5).
- Cited, not proved here: `‖μ(g₁g₂) − μ(g₁)‖ ≤ ‖μ(g₂)‖` for `G` in the class of GGKW17, a finite
  union of connected components of the real points of an algebraic group whose adjoint action is
  by inner automorphisms (GGKW17, §2.2, p. 14, and Fact 2.18, p. 17).
- For `GL_d(ℝ)` and `SL_d(ℝ)` with the standard data of Conventions,
  `μ(g) = diag(log σ_1(g), …, log σ_d(g))`, and `α_k(μ(g)) = gap_k(g)`. This is LieGroups §9.5's
  identification of KAK with the singular value decomposition, with Tau Ceti
  `Matrix.GeneralLinearGroup.existsUnique_pos_antitone_and_eq_unitary_mul_diagonal_mul_unitary`.
- Gaps are nonnegative (Mathlib `LinearMap.singularValues_antitone`, and monotonicity of the Cartan
  exponents). They are invariant under left and right multiplication by the unitary or orthogonal
  group (Tau Ceti `Matrix.GeneralLinearGroup.mem_doubleCoset_unitarySubgroup_iff_singularValues_eq`)
  and by `GL_d(R)`. They are unchanged by nonzero scalars, so they are defined on `PGL_d`.
- Under realification `GL_d(ℂ) → GL_{2d}(ℝ)` each singular value is repeated twice. So the complex
  `gap_k` is the real `gap_{2k}`, and the odd real gaps vanish.

**Checks.**

- `gap_1(diag(2, 1/2)ⁿ) = 2|n| log 2`.
- Over `F`, `diag(ϖ, ϖ⁻¹)` has Cartan exponents `(−1, 1)` and `ν_1 = 2`. Its exponent vector in the
  given order, `(1, −1)`, is not monotone, and reading the gap off it would give `−2`.
- For the unipotent `u_n = [[1, n], [0, 1]]` over `ℝ`, `n ∈ ℤ`, `σ_1σ_2 = 1` and
  `σ_1² + σ_2² = 2 + n²`, so `σ_1 − σ_2 = |n|`. So `σ_1 = (|n| + √(n² + 4))/2` and
  `gap_1(u_n) = 2 log σ_1(u_n) = 2 log |n| + o(1)` as `|n| → ∞`, which grows sublinearly.
- For `SL₃(ℝ)` and `g = diag(e², 1, e⁻²)`, `μ(g) = diag(2, 0, −2)`, `α₁(μ(g)) = α₂(μ(g)) = 2`, and
  `μ(g⁻¹) = ι(μ(g))`.

*Needs:* RealSemisimpleLieGroups §5.5; LieGroups §9.5 (`kakDecomposition`); Mathlib
`LinearMap.singularValues`, `LinearMap.singularValues_antitone`, `Matrix.toEuclideanLin`; Tau Ceti
`Matrix.GeneralLinearGroup.existsUnique_pos_antitone_and_eq_unitary_mul_diagonal_mul_unitary`,
`Matrix.GeneralLinearGroup.mem_doubleCoset_unitarySubgroup_iff_singularValues_eq`,
`TauCeti.existsUnique_monotone_mem_doubleCoset_diagGL_zpow`.

### 3.3 Flow spaces of hyperbolic groups

Let `Γ` be a hyperbolic group with boundary `∂Γ` and bordification `Γ̄` (Conventions). A flow space
for `Γ` is a proper Gromov hyperbolic metric space `Γ̂` (CoarseGeometryOfGroupsDictionary §3.1) with
the following data and properties (GGKW17, §2.1.3, pp. 12–13; GW12, §2.3, Theorem 2.9, p. 13).

- A continuous action `(φ_t)_{t ∈ ℝ}` of `ℝ`, the flow, whose orbits `t ↦ φ_t(m)` are
  `(c, C)`-quasi-isometric embeddings with constants independent of `m`.
- An isometric, properly discontinuous and cocompact action of `Γ` that commutes with the flow
  (CoarseGeometryOfGroupsDictionary §§2.1–2.2).
- An isometric involution `ι̂` commuting with `Γ`, with `ι̂ ∘ φ_t = φ_{−t} ∘ ι̂`.
- A continuous `Γ`-equivariant endpoint map `τ = (τ⁺, τ⁻) : Γ̂ → ∂Γ⁽²⁾`, invariant under the flow,
  with `τ ∘ ι̂ = (τ⁻, τ⁺)`. It induces a homeomorphism from the orbit space of the flow, with the
  quotient topology, onto `∂Γ⁽²⁾`.
- *Orientation.* Let `m ∈ Γ̂`. For every sequence `t_n → +∞` and every sequence `γ_n` in `Γ` with
  `d(γ_n·m, φ_{t_n}(m))` bounded, `γ_n` converges to `τ⁺(m)` in `Γ̄`. For `t_n → −∞`, `γ_n`
  converges to `τ⁻(m)`.

GGKW17 defines `τ^±` as the limits of `φ_t(m)` as `t → ±∞` in the boundary of `Γ̂`, identified with
`∂Γ` by an orbit map. The orientation clause states the same requirement through sequences in `Γ`,
which CoarseGeometryOfGroupsDictionary §3.2 provides.

The definition has the following API.

- Sequences as in the orientation clause exist for every `m` and every `t_n`, by cocompactness. Any
  two such sequences stay at bounded word distance, by proper discontinuity, so the clause does not
  depend on the choice.
- The endpoint map is determined by the flow and the `Γ`-action: `τ⁺(m)` is the limit in `Γ̄` of
  any sequence `γ_n` with `d(γ_n·m, φ_n(m))` bounded, and `τ⁻(m)` likewise with `φ_{−n}(m)`.
- Cited, not proved here:
  - every hyperbolic group has a flow space (GW12, §2.3, Theorem 2.9, p. 13, after Gromov,
    Champetier and Mineyev; GGKW17, §2.1.3, pp. 12–13);
  - it is unique up to a `Γ × ℤ/2`-equivariant quasi-isometry carrying flow lines to flow lines
    (GW12, p. 13);
  - for a homomorphism with finite kernel and image of finite index, the flow space of the
    target is one for the source (GGKW17, §2.1.3, p. 13);
  - for a convex cocompact action with finite kernel on a simply connected Riemannian manifold
    `X` of curvature at most `−a² < 0`, the unit vectors whose geodesics have both ends in the
    limit set, with the geodesic flow and the flip `v ↦ −v`, form a flow space (GGKW17, §2.1.4,
    Fact 2.4, p. 13; GW12, §2.1, p. 11, for closed negatively curved manifolds).

**Checks.**

- `Γ = ℤ` with `S = {1}`: `∂ℤ = {±∞}` (CoarseGeometryOfGroupsDictionary §4.3, Checks). The space
  `Γ̂ = ℝ × {±}` carries the metric `d((s, ε), (s′, ε′)) = |s − s′| + (0 if ε = ε′, else 1)`, the
  flow `φ_t(s, ε) = (s + εt, ε)`, the action `n·(s, ε) = (s + n, ε)` and `ι̂(s, ε) = (s, −ε)`. Then
  `ι̂φ_t(s, +) = (s + t, −) = φ_{−t}ι̂(s, +)`, and `τ(s, +) = (+∞, −∞)`, `τ(s, −) = (−∞, +∞)`. This
  is a flow space. With `τ(s, +) = (−∞, +∞)` instead, the orientation clause fails: for
  `γ_n = n` and `t_n = n`, `γ_n·(s, +) = φ_{t_n}(s, +)` and `γ_n → +∞`.
- For a finite group, `∂Γ = ∅`, and the empty space with the trivial actions is a flow space. Every
  clause holds vacuously, and cocompactness holds with `C = ∅`.

*Needs:* CoarseGeometryOfGroupsDictionary §§1.2, 2.1, 2.2, 3.1, 3.2, 4.1, 4.3; Mathlib
`ProperlyDiscontinuousSMul`, `IsIsometricSMul`, `ProperSpace`.

### Examples

The flags of `SL₃(ℝ)` and the Grassmannians of `SL_d(ℝ)`. The Cartan projection of
`diag(e², 1, e⁻²)`. The flow space `ℝ × {±}` of `ℤ`.

### Dependencies

RealSemisimpleLieGroups §§3.3, 4.2–4.4, 5.5; LieGroups Layer 9; SmoothBundlesConnections B1.4;
CoarseGeometryOfGroupsDictionary §§1.2, 2.1, 2.2, 3.1, 3.2, 4.1, 4.3; Mathlib
`LinearMap.singularValues`, `Matrix.toEuclideanLin`; Tau Ceti KAK and non-archimedean Cartan
decompositions of `GL_n`.

## Layer 4: Anosov representations

### 4.1 Anosov representations in Cartan-projection form

Let `Γ` be a finitely generated group with a finite generating family `S` and word length `|·|_S`.
Let `G` be as in Conventions and `Θ ⊆ Π` nonempty. A homomorphism `ρ : Γ → G` is `P_Θ`-Anosov in
Cartan-projection form when there are `c > 0` and `C ≥ 0` with `α(μ(ρ(γ))) ≥ c|γ|_S − C` for all
`α ∈ Θ` and `γ ∈ Γ` (the inequality of GGKW17, Theorem 1.3(3), p. 4, without its boundary maps;
BPS19, §8.5, p. 46, calls it θ-domination). For `1 ≤ k ≤ d − 1`, a homomorphism `ρ : Γ → GL_d(𝕜)` is
`k`-Anosov when, for some `c > 0` and `C ≥ 0` and all `γ ∈ Γ`:

- `gap_k(ρ(γ)) ≥ c|γ|_S − C`, for `𝕜 = ℝ` or `ℂ` (`IsKAnosov S k ρ`; Tso26, Definition 2.3, p. 4;
  BPS19, (3.2), p. 7);
- `ν_k(ρ(γ)) ≥ c|γ|_S − C`, for `𝕜` the fraction field of a discrete valuation ring `R`
  (`IsIntegralKAnosov R ϖ S k ρ`, with `ϖ` the image of a uniformiser), in the formulation of this
  roadmap. GGKW17, Remarks 1.6(a), p. 4, observes only that the Cartan projection, and with it a
  notion of Anosov representation of hyperbolic groups, makes sense over a non-archimedean local
  field.

The two inequalities make sense for any generating family `S`. Anosov representations use a finite
one; the conjugation invariance below holds for every `S`. They also make sense for every `k`: for
`k` outside `1 ≤ k ≤ d − 1` the gap is the junk value `0` (3.2), and the condition says only that
`|·|_S` is bounded on `Γ`. For a finite `S` this means that `Γ` is finite; for the family of all
elements of `Γ` it always holds.

The definitions have the following API.

- *Generating sets* (`isKAnosov_iff_of_generators`, `isIntegralKAnosov_iff_of_generators`). Neither
  notion depends on the finite generating family: for another finite generating family `S′`,
  `|γ|_{S′} ≤ m·|γ|_S` with `m = max_{s ∈ S} |s|_{S′}` (CoarseGeometryOfGroupsDictionary §1.4), so
  an inequality `c|γ|_S − C` gives `(c/max(m, 1))|γ|_{S′} − C`. The argument uses nothing about
  the gaps, so the integral statement holds, and is stated, for any commutative ring `R`, field
  `K` over `R` and unit `ϖ`; only the conjugation item needs the hypotheses of the setting.
- *Conjugation* (`isKAnosov_conj_iff`, `isIntegralKAnosov_conj_iff`). For every `h ∈ GL_d(𝕜)`, `ρ`
  is `k`-Anosov exactly when `hρh⁻¹` is. Over `ℝ` and `ℂ`, `σ_i(hgh⁻¹)` lies between `σ_i(g)/κ`
  and `κ·σ_i(g)` for `κ = ‖h‖·‖h⁻¹‖`, so each gap moves by at most `2 log κ`. Over `F`, the sum
  `a_0 + ⋯ + a_i` of the `i + 1` smallest Cartan exponents is the least valuation of an
  `(i + 1)`-minor; by the Cauchy–Binet formula it is superadditive under products, so it moves by
  a bound depending on `h` only, and so does each `ν_k`. For `P_Θ`-Anosov representations in
  Cartan-projection form and `G` in the class of GGKW17 (3.2), conjugation by `G` preserves the
  notion by GGKW17, Fact 2.18, p. 17.
- *Automorphisms.* All three notions are invariant under precomposing `ρ` with an automorphism `φ`
  of `Γ`, since `|φ^{±1}(γ)|_S ≤ m·|γ|_S` with `m = max_{s ∈ S} max(|φ(s)|_S, |φ⁻¹(s)|_S)`.
- *Opposition.* `ρ` is `P_Θ`-Anosov in Cartan-projection form exactly when it is `P_{ι(Θ)}`-Anosov
  in that form, with the same constants: `ι(α)(μ(ρ(γ))) = α(μ(ρ(γ⁻¹)))` by `μ(g⁻¹) = ι(μ(g))`
  (3.2), and `|γ⁻¹|_S = |γ|_S` (Mathlib `Group.Generators.wordLength_inv`). For `GL_d(ℝ)` and
  `SL_d(ℝ)`, where `ι(α_k) = α_{d−k}`, the comparison item below turns this into: `ρ` is `k`-Anosov
  exactly when it is `(d − k)`-Anosov.
- *Comparison.* For `GL_d(ℝ)` and `SL_d(ℝ)` with the standard data, `P_{α_k}`-Anosov and `k`-Anosov
  agree (3.2). For `𝕜 = ℂ`, `ρ` is `k`-Anosov if and only if its realification into `GL_{2d}(ℝ)` is
  `2k`-Anosov (3.2).
- Passing to a finite-index subgroup, and to `PGL_d`, preserves the notions.
- Cited, not proved here: `Γ` is word hyperbolic if it has a `k`-Anosov representation into
  `GL_d(ℝ)` (BPS19, Theorem 3.2, pp. 7–8, and Remark 3.4, p. 8, for `PGL_d(ℝ)`), or a `P_Θ`-Anosov
  representation in Cartan-projection form into a semisimple `G` as in Conventions that is
  real-algebraic without compact factors (BPS19, Remark 3.5, p. 8, and §8.5, Theorem 8.4, p. 46) or
  connected with finite centre (KLP17, Theorem 1.1 and Remark 1.2(i), pp. 8–9). KLP17 states its
  results for subgroups `Γ < G`. They apply to `ρ` because the inequality makes the kernel of `ρ`
  finite and makes `ρ(Γ)` a discrete subgroup that is uniformly regular and undistorted for the face
  of the model chamber given by `Θ` (URU in KLP17), and hyperbolicity passes from `ρ(Γ)` to `Γ`,
  which is quasi-isometric to it. No such statement is made here for other reductive targets or
  over non-archimedean fields.

**Checks.**

- `Γ = ℤ`, `S = {1}`, `ρ(1) = diag(2, 1/2)`: `gap_1(ρ(n)) = 2|n| log 2`, so `ρ` is `1`-Anosov with
  `c = 2 log 2` and `C = 0`.
- Indexing: `gap_1(diag(2ⁿ, 2⁻ⁿ))` uses Mathlib's singular values at `0` and `1`, which are
  `2^{|n|}` and `2^{−|n|}`. Reading `σ_k` as the value at `k` would use the values at `1` and `2`,
  the second of which is `0`, and the gap would be the junk value `0`: the representation of the
  previous Check would not be `1`-Anosov.
- For infinite `Γ` the trivial representation is not `k`-Anosov for any `k`. Its gaps vanish, while
  `|γ|_S` is unbounded on `Γ`, since only finitely many elements have bounded length.
- For finite `Γ`, every representation is Anosov: take `C ≥ c·max_γ |γ|_S`.
- The unipotent representation `n ↦ u_n` of `ℤ` is not `1`-Anosov: `gap_1(u_n) = 2 log |n| + o(1)`
  (3.2).
- Opposition: for `g = diag(8, 2, 1)`, `g⁻¹` has singular values `1, 1/2, 1/8`, so
  `gap_1(g⁻¹) = log 2 = gap_2(g)` and `gap_2(g⁻¹) = log 4 = gap_1(g)`. Reading `ι` as the identity
  would give `gap_1(g⁻¹) = gap_1(g) = log 4`.
- Over a discrete valuation ring with uniformiser `ϖ`, `n ↦ diag(ϖ, ϖ⁻¹)ⁿ` is `1`-Anosov with
  `ν_1 = 2|n|`. Every homomorphism `ℤ → GL_2(R)` has `ν_1 = 0` and is not.
- Conjugation moves the integral gap by a bounded amount, not by zero. For `g = diag(ϖ, ϖ⁻¹)` and
  `h = [[1, ϖ⁻¹], [0, 1]]`, `hgh⁻¹ = [[ϖ, ϖ⁻² − 1], [0, ϖ⁻¹]]` has least entry valuation `−2` and
  determinant `1`, so Cartan exponents `(−2, 2)` and `ν_1 = 4`, against `ν_1(g) = 2`. Here `h` and
  `h⁻¹` have Cartan exponents `(−1, 1)`, so superadditivity of the least entry valuation moves
  `a_0` by at most `2`, and `ν_1`, which is the valuation of the determinant minus `2a_0`, by at
  most `4`.

*Needs:* 3.1, 3.2; Mathlib `Group.Generators`, `Group.Generators.wordLength`,
`Group.Generators.wordLength_inv`; CoarseGeometryOfGroupsDictionary §1.4.

### 4.2 Transverse dynamics-preserving boundary maps

Let `Γ` be a hyperbolic group (Conventions), `ρ : Γ → G` a homomorphism and `Θ ⊆ Π` nonempty.
Boundary maps for `ρ` are continuous `ρ`-equivariant maps `ξ⁺ : ∂Γ → F_Θ` and `ξ⁻ : ∂Γ → F_Θ⁻`. They
are transverse when `(ξ⁺(η), ξ⁻(η′))` is transverse (3.1) for all `(η, η′) ∈ ∂Γ⁽²⁾`. They are
dynamics-preserving when, for every `γ ∈ Γ` such that `(γⁿ)_{n ≥ 1}` converges in `Γ̄` to some
`η_γ⁺ ∈ ∂Γ`, the points `ξ⁺(η_γ⁺)` and `ξ⁻(η_γ⁺)` are attracting fixed points of `ρ(γ)` (GGKW17,
Definition 2.31, p. 22). A fixed point `x ∈ F_Θ` of `g ∈ G` is attracting when the derivative of `g`
at `x`, a linear endomorphism of `T_x F_Θ`, has spectral radius `< 1`, and likewise in `F_Θ⁻`
(GGKW17, Definition 2.25(1), p. 20). A fixed point to which every point of a neighbourhood converges
under iteration need not be attracting (Checks).

The definitions have the following API.

- Cited, not proved here (GGKW17, Remarks 2.32(b)–(c), p. 22):
  - continuous dynamics-preserving maps are unique when they exist, and equivariant;
  - `ξ⁺(η)` and `ξ⁻(η)` are compatible (3.1);
  - transverse dynamics-preserving maps are injective.

  The first point rests on the density of attracting fixed points in `∂Γ`.

**Checks.**

- `Γ = ℤ`, `G = SL₂(ℝ)`, `Θ = Π`, `ρ(1) = diag(2, 1/2)`. Here `F_Π` and `F_Π⁻` are the projective
  line, with base points `ℝe₁` and `ℝe₂`. In the chart `[1 : y]`, `ρ(1)` acts by `y ↦ y/4`, so
  `ℝe₁` attracts and `η_1⁺ = +∞`. The dynamics-preserving maps are `ξ^±(+∞) = ℝe₁` and
  `ξ^±(−∞) = ℝe₂`, and they are transverse.
- In real rank one, with `F_Π⁻` identified with `F_Π` through `w₀`, a pair of boundary maps with
  `ξ⁻ = ξ⁺` is transverse exactly when `ξ⁺` is injective.
- The unipotent `u = [[1, 1], [0, 1]] ∈ SL₂(ℝ)` has `uⁿ·[x : y] = [x + ny : y] → ℝe₁` for every
  point of `ℙ¹`, and so does `u⁻¹`. In the chart `[1 : t]`, `u` acts by `t ↦ t/(1 + t)`, whose
  derivative at `t = 0` is `1`, so `ℝe₁` is not an attracting fixed point. For `Γ = ℤ` and
  `ρ(n) = uⁿ`, the constant maps `ξ^± ≡ ℝe₁` are continuous and equivariant but neither
  dynamics-preserving nor transverse. Asking only that the points of a neighbourhood converge would
  make them dynamics-preserving.

*Needs:* 3.1; CoarseGeometryOfGroupsDictionary §§3.2, 4.3; SmoothBundlesConnections B1.4.

### 4.3 Anosov representations of hyperbolic groups, flow form

Let `Γ` be a hyperbolic group with a flow space `Γ̂` (3.3), `ρ : Γ → G` and `Θ ⊆ Π` nonempty. Let
`ξ^±` be transverse boundary maps (4.2). The pulled-back bundles over `Γ̂` have fibres
`E⁺_m = T_{ξ⁺(τ⁺ m)} F_Θ` and `E⁻_m = T_{ξ⁻(τ⁻ m)} F_Θ⁻`. The flow does not move the fibres, since
`τ` is flow-invariant. `γ ∈ Γ` acts by the derivative of `ρ(γ)`.

An equivariant norm family on `E⁺` is a continuous function on the total space
`{(m, e) : e ∈ E⁺_m} ⊆ Γ̂ × T F_Θ` that restricts to a norm on each fibre and is invariant under
`Γ`. Equivariant norm families on `E⁻` are defined the same way.

`ρ` is `P_Θ`-Anosov when, for some flow space `Γ̂` of `Γ`, it has transverse boundary maps `ξ^±`,
equivariant norm families `‖·‖` on `E⁺` and `E⁻` over that `Γ̂`, and constants `A, a > 0` such that,
for all `t ≥ 0` and `m ∈ Γ̂`:

- `‖e‖_{φ_{−t} m} ≤ A e^{−at} ‖e‖_m` for `e ∈ E⁺_m`;
- `‖e‖_{φ_t m} ≤ A e^{−at} ‖e‖_m` for `e ∈ E⁻_m`.

The boundary maps are then called the Anosov maps of `ρ` (GW12, §2.3, Definition 2.10, p. 13).

The definition has the following API.

- *One norm family, hence any.* Any two equivariant norm families on `E⁺` are within a constant
  factor of each other. Proof: their ratio is a positive `Γ`-invariant continuous function on the
  unit sphere bundle, and over a compact `C` with `Γ·C = Γ̂` that bundle is compact. So the
  condition does not depend on the families.
- For semisimple `G` (GW12, §2.1, p. 11), the Anosov maps are dynamics-preserving and unique (GW12,
  Lemmas 3.1 and 3.3, p. 14, cited), and `ρ(γ)` contracts `T_{ξ⁺(η_γ⁺)} F_Θ` for every `γ` of
  infinite order.
- The notion is invariant under conjugation by `G`: for `g ∈ G`, `gρg⁻¹` has the boundary maps
  `g·ξ^±` and the norm families transported by the derivative of `g`, with the same `A` and `a`.
  For semisimple `G` it passes to and from subgroups of finite index (GW12, Corollary 3.4, p. 14,
  cited).
- Cited, not proved here:
  - for `G` in the class of GGKW17 (3.2), whether `ρ` is `P_Θ`-Anosov does not depend on the flow
    space: GGKW17 works with any space having the properties of its §2.1.3, pp. 12–13, which the
    flow spaces of 3.3 have, without using their uniqueness (p. 13), and its Theorem 1.3, (1) if
    and only if (3), p. 4, makes the property equivalent to a condition that mentions no flow
    space;
  - for hyperbolic `Γ`, every `P_Θ`-Anosov `ρ` is `P_Θ`-Anosov in Cartan-projection form for `G` in
    the class of GGKW17 (GGKW17, Theorem 1.3, (1) implies (3), p. 4, where (3) also asks for the
    boundary maps), for `GL_d(ℝ)` and `Θ = {α_k}` (BPS19, Proposition 4.5, p. 20), and for connected
    semisimple `G` with finite centre (KLP17, Theorem 1.1 with Remark 1.2(ii), pp. 8–9, where
    Anosov implies URU). KLP17 is applied to the subgroup `ρ(Γ)`, as in 4.1: an Anosov `ρ` is a
    quasi-isometric embedding (GW12, Theorem 5.3, p. 26), so its kernel is finite and its image
    discrete;
  - conversely, for hyperbolic `Γ`, `P_Θ`-Anosov in Cartan-projection form implies `P_Θ`-Anosov when
    `G` is `GL_d(ℝ)` and `Θ = {α_k}` (BPS19, Proposition 4.9, pp. 21–22), when `G` is real-algebraic
    semisimple without compact factors (BPS19, §8.5, Theorem 8.4, p. 46), and when `G` is connected
    semisimple with finite centre (KLP17, Remark 1.2(i)–(ii), pp. 8–9, where URU implies Morse,
    proved in another paper of the same authors, applied to `ρ(Γ)` as in 4.1). For other reductive
    `G` no converse is stated here;
  - the flat-bundle section form (GW12, Definition 2.2, p. 11, and Remark 2.11, p. 13; GGKW17,
    Definition 2.30, p. 22) and the coset-distance form (GGKW17, Definition 2.33, p. 23) are
    equivalent presentations;
  - Labourie's original convention exchanges contraction and dilation (GW12, Remark 2.4, p. 12;
    Lab06, §2.0.7, pp. 9–10).

**Checks.**

- `Γ = ℤ`, `ρ(1) = diag(2, 1/2)`, the flow space of 3.3 and the maps of 4.2. On the sheet `ε = +`,
  `E⁺_{(s,+)} = T_{ℝe₁}ℙ¹`, where `ρ(1)` has derivative `1/4`. So `‖e‖_{(s,+)} = 4^s|e|` is
  equivariant, and `‖e‖_{φ_{−t}(s,+)} = 4^{−t}‖e‖_{(s,+)}`. On the sheet `ε = −`,
  `E⁺_{(s,−)} = T_{ℝe₂}ℙ¹`, the derivative is `4`, and `‖e‖_{(s,−)} = 4^{−s}|e|` contracts
  likewise. The bundle `E⁻` behaves symmetrically, so `ρ` is `P_Π`-Anosov with `A = 1` and
  `a = 2 log 2`. With the opposite sign convention, the forward flow would have to contract `E⁺`,
  and it multiplies the norm by `4^t`.
- Transversality alone does not suffice. For `Γ = ℤ` and the trivial representation, the constant
  maps `ξ⁺ ≡ P_Θ` and `ξ⁻ ≡ P_Θ⁻` are transverse, continuous and equivariant. A constant norm
  family is equivariant and the flow leaves it unchanged, so no `A, a > 0` work. By the first API
  item, no other family works either.
- For finite `Γ`, the flow space is empty and every representation is `P_Θ`-Anosov, in agreement
  with 4.1.

*Needs:* 3.1, 3.3, 4.2; SmoothBundlesConnections B1.4 (tangent bundles of `G/P`).

### 4.4 Anosov loci in Hom(Γ, G)

Let `Γ` be finitely generated, `G` as in Conventions and `Θ ⊆ Π` nonempty. `Hom(Γ, G)` carries the
topology of pointwise convergence, SurfaceGroupCharacterVarieties §4.2's `pointwiseTopology`. Define
`Anosov_Θ(Γ, G) ⊆ Hom(Γ, G)` as the set of `P_Θ`-Anosov representations in Cartan-projection form
(4.1). For `GL_d(𝕜)`, `Anosov_k(Γ, GL_d(𝕜))` is the set of `k`-Anosov representations (Tso26, §1,
p. 2, and Definition 2.3, p. 4, for `𝕜 = ℝ` or `ℂ`).

The definition has the following API.

- `Anosov_Θ(Γ, G)` is invariant under precomposition with automorphisms of `Γ`, and, for `G` in the
  class of GGKW17 (3.2), under conjugation by `G` (4.1).
- For finite `Γ` it is all of `Hom(Γ, G)`. For infinite `Γ` it does not contain the trivial
  representation.
- Cited, not proved here: for hyperbolic `Γ`, and `G` in the class of GGKW17 (3.2) or semisimple,
  the set of `P_Θ`-Anosov representations in the flow form (4.3) is open in `Hom(Γ, G)` (GGKW17,
  §2.5.3, property (1), p. 23; GW12, §5.3, Theorem 5.13, p. 28, for semisimple `G`). For `GL_d(ℝ)`
  it is the preimage of the corresponding open set for the semisimple group `PGL_d(ℝ)`: both groups
  act on the same flag manifolds through `PGL_d(ℝ)`, so the flow forms agree. For the targets for
  which 4.3 gives both directions of the comparison of the two forms, this set is
  `Anosov_Θ(Γ, G)`, which is therefore open.

**Checks.**

- `Γ = ℤ`, `G = SL₂(ℝ)`: `ρ ↦ ρ(1)` identifies `Hom(ℤ, G)` with `SL₂(ℝ)`, and `ρ` lies in the locus
  exactly when `|tr ρ(1)| > 2`. For an eigenvalue `λ` with `|λ| > 1`, `gap_1(ρ(1)ⁿ) ≥ 2|n| log|λ|`.
  For `|tr ρ(1)| ≤ 2`, the powers are bounded or grow linearly, so the gap is `O(log |n|)`.
- `diag(e^{1/m}, e^{−1/m})` lies in the locus for every `m ≥ 1` and converges to the identity, which
  does not. So the locus is not closed.

*Needs:* 4.1; SurfaceGroupCharacterVarieties §4.2.

### Examples

The representation `n ↦ diag(2, 1/2)ⁿ` of `ℤ`, in both forms. The non-examples are the trivial and
unipotent representations.

### Dependencies

Layer 3; SurfaceGroupCharacterVarieties §4.2; SmoothBundlesConnections B1.4;
CoarseGeometryOfGroupsDictionary §§1.4, 3.2, 4.3; Mathlib `Group.Generators.wordLength`,
`Group.Generators.wordLength_inv`.

## Layer 5: limit sets and convex cocompactness

### 5.1 Limit sets of isometric actions on hyperbolic spaces

Let `X` be a proper geodesic metric space (Tau Ceti `TauCeti.IsGeodesicSpace`) that is Gromov
hyperbolic, with bordification `X̄ = X ⊔ ∂X` (CoarseGeometryOfGroupsDictionary §§3.1–3.2). Let a
group `Γ` act on `X` by isometries (Mathlib `IsIsometricSMul`). The limit set `Λ(Γ) ⊆ ∂X` is the
intersection with `∂X` of the closure in `X̄` of an orbit `Γ·x` (Kha26, §2.1, p. 7).

The definition has the following API.

- *Bounded perturbation.* If `x_n → ξ ∈ ∂X` in `X̄` and `d(x_n, y_n)` is bounded, then
  `y_n → ξ`. Proof: `(x_n|y_n)_p ≥ d(p, x_n) − d(x_n, y_n)` tends to `∞`, and the extended Gromov
  product of CoarseGeometryOfGroupsDictionary §3.2 satisfies the `δ`-inequality.
- `Λ(Γ)` does not depend on `x`, by bounded perturbation with `d(γx, γy) = d(x, y)`.
- `Λ(Γ)` is closed and `Γ`-invariant, because `Γ` acts on `X̄` by homeomorphisms
  (CoarseGeometryOfGroupsDictionary §3.2). A point `ξ ∈ ∂X` lies in `Λ(Γ)` if and only if
  `γ_n·x → ξ` for some sequence `γ_n` in `Γ`.
- `Λ(Γ′) ⊆ Λ(Γ)` for a subgroup `Γ′ ⊆ Γ`. For a group `Γ` of isometries of `X` and an isometry
  `g`, `Λ(gΓg⁻¹) = g·Λ(Γ)`.
- If `Γ` has a bounded orbit, then `Λ(Γ) = ∅`. If the action is cobounded
  (CoarseGeometryOfGroupsDictionary §2.1), then `Λ(Γ) = ∂X`. Proof: every `ξ ∈ ∂X` is the limit
  of a sequence `x_n` of `X`; choose `γ_n` with `d(γ_n·x, x_n)` bounded and apply bounded
  perturbation.

**Checks.**

- In the upper half-plane (Mathlib `UpperHalfPlane`, with `d(i, yi) = |log y|`), let `Γ` be generated
  by `z ↦ 2z`. Then `(2ⁿi | 2ᵐi)_i = min(n, m)·log 2` for `n, m ≥ 0`, and `(2ⁿi | 2^{−m}i)_i = 0`.
  So the forward and backward orbits converge to two distinct boundary points, and `Λ(Γ)` consists
  of exactly these two points.
- For `Γ` generated by `z ↦ z + 1`, `cosh d(i, i + n) = 1 + n²/2`, and `(i + n | i + m)_i → ∞` as
  `|n|, |m| → ∞` with either signs. So `Λ(Γ)` is a single point.
- A finite group has empty limit set.

*Needs:* CoarseGeometryOfGroupsDictionary §§2.1, 3.1, 3.2; Tau Ceti `TauCeti.IsGeodesicSpace`;
Mathlib `IsIsometricSMul`, `ProperSpace`.

### 5.2 Convex cocompact actions on hyperbolic CAT(0) spaces

Let `X` be as in 5.1 and CAT(0) (Tau Ceti `TauCeti.IsCATZeroSpace`), and let `Γ` act by isometries,
metrically properly (CoarseGeometryOfGroupsDictionary §2.2). A geodesic line is an isometric
embedding `c : ℝ → X`. Its ends `c(±∞) ∈ ∂X` are the classes of the sequences `(c(±n))`
(CoarseGeometryOfGroupsDictionary §3.2). For `A ⊆ ∂X`, `Hull(A)` is the smallest geodesically convex
subset of `X` (CATZeroSpaces §3.1, `IsGeodesicallyConvexSet`: it contains every geodesic segment,
Tau Ceti's `TauCeti.IsGeodesicSegment`, between two of its points) containing the image of every
geodesic line with both ends in `A`.

`Γ` is convex cocompact when `Hull(Λ(Γ))` is nonempty and is contained in `Γ·C` for a compact
`C ⊆ X` (Kha26, §2.1, p. 7). We call `Γ` naively convex cocompact when some nonempty `Γ`-invariant
geodesically convex `Y ⊆ X` is contained in `Γ·C` for a compact `C`. The name is taken from the
projective notion of DGK24, Definition 1.9, p. 7 (5.4); Kha26 does not use it.

The definitions have the following API.

- `Hull(A)` exists, because intersections of geodesically convex sets are geodesically convex. It is
  monotone in `A`, and `Γ`-invariant when `A` is.
- The two ends of a geodesic line are distinct: `(c(n) | c(−m))_{c(0)} = 0`.
- Convex cocompact implies naively convex cocompact.
- `Hull(Λ(Γ)) ⊆ Γ·C` for a compact `C` if and only if `Γ` acts cocompactly on the closure of
  `Hull(Λ(Γ))`. Route: `Γ·C` is closed, since `X` is proper and the action metrically proper.
- *The hyperbolic plane.* Mathlib's `UpperHalfPlane` is a proper CAT(0) Gromov hyperbolic space.
  Route:
  - the map `z ↦ (1/Im z)·[[|z|², Re z], [Re z, 1]]` sends `g·i` to `g gᵀ`, so it is an
    `SL₂(ℝ)`-equivariant bijection onto the real positive definite `2 × 2` matrices of
    determinant one, where `g` acts by `A ↦ gAgᵀ`;
  - it multiplies distances by `√2`: both distances are invariant, the affine-invariant one of
    CATZeroSpaces §6.3 under congruence, and `SL₂(ℝ)` moves any pair at distance `s` to
    `(i, eˢi)`, whose images `1` and `diag(eˢ, e^{−s})` are at distance `‖diag(s, −s)‖_F = √2·s`;
  - the image is geodesically convex in the CAT(0) cone of CATZeroSpaces §6.3: its weighted
    geometric means of real matrices are real, with determinant `det(A)^{1−t} det(B)^t = 1`, and
    geodesics there are unique;
  - convex subsets of CAT(0) spaces are CAT(0) (CATZeroSpaces §6.1), and the CN inequality is
    unchanged by scaling the metric.

  Properness is Mathlib's instance. Cited, not proved here: every geodesic triangle of the
  hyperbolic plane is `log(1 + √2)`-slim (CoarseGeometryOfGroupsDictionary §3.1, Checks, which
  computes the constant on an ideal triangle and cites slimness of all triangles). The plane is a
  geodesic space, by the route above, so it is Gromov hyperbolic by CoarseGeometryOfGroupsDictionary
  §3.3.

**Checks.**

- In `ℍ²`, `Γ = ⟨z ↦ 2z⟩` acts metrically properly, since `d(i, 2ⁿi) = |n| log 2`. Its hull
  `Hull(Λ(Γ))` is the imaginary axis: the range of a geodesic line is geodesically convex
  (CATZeroSpaces §3.1, Checks), and it is the only geodesic line with both ends in `Λ(Γ)`. The axis
  lies in `Γ·{iy : 1 ≤ y ≤ 2}`, so `Γ` is convex cocompact.
- On `ℝ` (CAT(0) by Tau Ceti `TauCeti.instIsCATZeroSpace`, `0`-hyperbolic with `∂ℝ = {±∞}` by
  CoarseGeometryOfGroupsDictionary §§3.1–3.2), `ℤ` acting by translations has `Λ = {±∞}`, hull
  `ℝ`, and `ℝ = ℤ·[0, 1]`. So it is convex cocompact.
- `Γ = ⟨z ↦ z + 1⟩` has one limit point. No geodesic line has both ends at one point, so
  `Hull(Λ(Γ)) = ∅` and `Γ` is not convex cocompact. Kha26's condition, that the closed
  `1`-neighbourhood of the hull have compact quotient, holds vacuously for this group, which is why
  nonemptiness is part of the definition.
- A cobounded metrically proper action has `Λ(Γ) = ∂X` (5.1), and its hull lies in `X = Γ·C`. So it
  is convex cocompact as soon as `X` contains a geodesic line, for example `ℍ²`.

*Needs:* 5.1; CoarseGeometryOfGroupsDictionary §§2.1, 2.2, 3.1, 3.2, 3.3; CATZeroSpaces §§3.1, 6.1,
6.3; Tau Ceti `TauCeti.IsCATZeroSpace`, `TauCeti.IsGeodesicSegment`, `TauCeti.instIsCATZeroSpace`;
Mathlib `UpperHalfPlane`, `UpperHalfPlane.cosh_dist`.

### 5.3 Full orbital limit sets and convex cores in projective space

Let `Γ ⊆ PGL(V)` be an infinite discrete subgroup preserving a properly convex domain `Ω`. The full
orbital limit set `Λ^orb_Ω(Γ) ⊆ ∂Ω` is the union over `x ∈ Ω` of the accumulation points in `ℙ(V)`
of `Γ·x` (DGK24, Definition 1.10, p. 7). The convex core `C^cor_Ω(Γ)` is the hull of `Λ^orb_Ω(Γ)` in
`Ω` (2.1; DGK24, Definition 1.11, p. 7).

The definitions have the following API.

- `Λ^orb_Ω(Γ)` lies in `∂Ω`, and both sets are `Γ`-invariant. `C^cor_Ω(Γ)` is convex. The first
  claim holds because `Γ`, being discrete, acts properly discontinuously on `Ω` (2.4), so an orbit
  has no accumulation point in `Ω`.
- *One orbit suffices.* If `Ω` is strictly convex, `Λ^orb_Ω(Γ)` is the set of accumulation points of
  any single orbit (DGK24, Lemma 3.1, p. 19). Route: if `γ_n x → ξ`, pass to a subsequence with
  `γ_n y → η`. By proper discontinuity (2.4) the segments `γ_n·[x, y]` accumulate only on `∂Ω`, so
  their limit `[ξ, η]` lies in `∂Ω`, and strict convexity (2.3) forces `ξ = η`.
- Cited, not proved here: in general `Λ^orb_Ω(Γ)` need not be closed (DGK24, p. 7).

**Checks.**

- In the ball `B ⊂ ℙ(ℝ³)`, let `g` be the Lorentz boost with eigenvectors `e₀ + e₁`, `e₀ − e₁` and
  `e₂`, and eigenvalues `eᵗ`, `e^{−t}` and `1`, with `t > 0`. A point of `B` has a nonzero
  component along each isotropic eigenvector, so `Λ^orb_B(⟨g⟩) = {[e₀ + e₁], [e₀ − e₁]}`, and
  `C^cor` is the open segment between them, the axis.
- In `Δ` with `Γ_2` (2.4), `Λ^orb_Δ(Γ_2) = ∂Δ`. For instance
  `diag(2ⁿ, 2ⁿ, 2^{−2n})·[p : q : 1] → [p : q : 0]`. So `C^cor = Δ`. The single orbit of
  `[1 : 1 : 1]` does not accumulate at `[1 : 3 : 0]`, since `3` is not an integer power of `2`. So
  the union over all orbits is needed when `Ω` is not strictly convex (DGK24, Example 4.1,
  pp. 24–25).

*Needs:* 2.1, 2.3, 2.4.

### 5.4 Convex cocompact actions in projective space

Keep the setting of 5.3. The action of `Γ` on `Ω` is convex cocompact when `C^cor_Ω(Γ)` is nonempty
and the action of `Γ` on it is quotient-cocompact (CoarseGeometryOfGroupsDictionary §2.1). `Γ` is
convex cocompact in `ℙ(V)` when it has a convex cocompact action on some `Ω` (DGK24, Definition
1.11, p. 7). `Γ` is naively convex cocompact when it preserves some `Ω` and acts quotient-cocompactly
on a nonempty `Γ`-invariant convex subset of `Ω` that is closed in `Ω` (DGK24, Definition 1.9,
p. 7). The action on `Ω` is strongly convex cocompact when `Ω` is strictly convex with C¹ boundary
and, for some `x ∈ Ω`, the hull in `Ω` of the accumulation points of `Γ·x` is nonempty with compact
quotient. `Γ` is strongly convex cocompact when it has such an action (DGK24, Definition 1.1, p. 4).

The definitions have the following API.

- A strongly convex cocompact action is convex cocompact on the same `Ω`. Route: on a strictly
  convex `Ω` the full orbital limit set is that of one orbit (5.3; DGK24, Example 1.12, p. 8).
- Cited, not proved here (DGK24, Corollary 4.10(3), pp. 27–28):
  - if the action is convex cocompact, `Λ^orb_Ω(Γ)` is closed in `ℙ(V)` and `C^cor_Ω(Γ)` is closed
    in `Ω`, so `Γ` is naively convex cocompact;
  - if `Γ` acts cocompactly on a nonempty closed convex subset of `Ω` containing `C^cor_Ω(Γ)`, the
    action is convex cocompact. The source leaves nonemptiness implicit (its proof starts from a
    point of the subset); without it the empty set would qualify (Checks);
  - if `Γ` divides `Ω` (2.4), then `Λ^orb_Ω(Γ) = ∂Ω` and `C^cor_Ω(Γ) = Ω` (DGK24, Example 1.13,
    p. 8).
- Cited, not proved here: the action on `Ω` is strongly convex cocompact if and only if `Ω` is
  strictly convex with C¹ boundary and some nonempty closed convex subset of `Ω` has compact
  quotient (DGK24, Remark 1.2, p. 4). For `p ≥ 2`, a discrete subgroup of `PO(p, 1)` that is convex
  cocompact on `ℍᵖ` in the usual sense of hyperbolic geometry is strongly convex cocompact on `B`
  (DGK24, Example 1.3, p. 4). For an infinite group the usual sense is that of 5.2 once `ℍᵖ` is
  known to be a proper CAT(0) Gromov hyperbolic space, which 5.2 establishes for `p = 2`.

**Checks.**

- `Γ_λ` acts convex cocompactly on `Δ`: `C^cor = Δ` (5.3), and `Γ_λ \ Δ` is a torus. The action is
  not strongly convex cocompact on `Δ`, because the edges of `Δ` are segments in `∂Δ` (2.3).
- The boost group of 5.3 acts strongly convex cocompactly on `B`: `B` is strictly convex with C¹
  boundary (2.2, 2.3), and the hull of the two endpoints is the axis, whose quotient is a circle.
- A parabolic cyclic subgroup of `PO(2, 1)` has one point `p ∈ ∂B` as full orbital limit set. Its
  convex core is `B ∩ {p} = ∅`, so the action is not convex cocompact, although the empty set has
  compact quotient. The empty set is closed, convex and contains the core, so the second item cited
  from DGK24, Corollary 4.10(3), needs its subset nonempty.

*Needs:* 2.2, 2.3, 2.4, 5.3; CoarseGeometryOfGroupsDictionary §2.1.

### Examples

Cyclic groups in `ℍ²` and in the ball `B`, and the diagonal lattices on `Δ`.

### Dependencies

Layers 1–2; CoarseGeometryOfGroupsDictionary §§2.1, 2.2, 3.1, 3.2, 3.3; CATZeroSpaces §§3.1, 6.1,
6.3; Tau Ceti `TauCeti.IsGeodesicSpace`, `TauCeti.IsCATZeroSpace`; Mathlib `IsIsometricSMul`,
`UpperHalfPlane`.

## Layer 6: isotropy data and cocharacter filtrations

### 6.1 The isotropy datum of a real reductive group

Let `(𝐆, G^ℝ)` be a real reductive datum (SurfaceGroupCharacterVarieties §5.1), with the
Cartan-compatible realization `𝐆 ⊆ GL_N` of SurfaceGroupCharacterVarieties §5.3, so that
`K = G^ℝ ∩ O(N)` and `𝔭 = 𝔤^ℝ ∩ Sym_N(ℝ)`. The isotropy datum of `G^ℝ` is the pair `(H, 𝔭^ℂ)`:

- `H` is the Zariski closure of `K` in `𝐆_ℂ`;
- `𝔭^ℂ = 𝔭 ⊗ ℂ ⊆ 𝔤^ℂ` carries the restriction of the adjoint representation of `𝐆_ℂ` to `H`.

It is the isotropy representation `ι : H^ℂ → GL(𝔪^ℂ)` of GGM09, §3.1, (3.23), p. 24, and the
`H`-module of BCGGO24, Definition 5.2, p. 33.

The construction has the following API.

- `𝔭^ℂ` is `H`-stable. Proof: it is `K`-stable, and the stabiliser of a subspace is Zariski closed.
- `H⁰` is reductive, and `H(ℂ) = K·exp(i𝔨)` with `π₀(H) = π₀(K)`. Route:
  - the inclusion of `K⁰` in `U(N)` is a faithful unitary representation, so the Zariski closure
    of `K⁰` realizes the complexification of `K⁰` (LieGroups §§7.6–7.7);
  - `H` is the union of the translates of that closure by representatives of `π₀(K)`;
  - an element of `K` in `K⁰·exp(i𝔨)` lies in `K⁰`, by uniqueness of the polar decomposition.
- The datum does not depend on the realization up to conjugation by `G^ℝ`. Route: the maximal
  compact subgroups of `G^ℝ` are conjugate (RealSemisimpleLieGroups §5.4), and in a realization `K`
  determines `𝔭`. On the derived algebra, `𝔭` is the orthogonal complement of `𝔨` for the Killing
  form. On the centre, `𝔭` is the Lie algebra of the maximal `ℝ`-split central torus: a central
  element is the sum of commuting central symmetric and skew-symmetric parts, and a skew-symmetric
  matrix with real eigenvalues is zero. For a reductive, non-semisimple Lie group, `K` alone does
  not determine `𝔭`: RealSemisimpleLieGroups §5.4, Checks, gives two Cartan involutions of `ℂˣ` with
  fixed group `U(1)`, and only the first comes from an algebraic realization.
- A morphism `f` of real reductive data (SurfaceGroupCharacterVarieties §5.1) that commutes with the
  Cartan involutions `g ↦ (gᵀ)⁻¹` of the chosen realizations, equivalently that carries `K` into
  `K′` and `𝔭` into `𝔭′`, induces a morphism of isotropy data: `f_ℂ` maps `H` into `H′`, and its
  differential maps `𝔭^ℂ` into `𝔭′^ℂ`, `H`-equivariantly. The equivalence holds because
  `G^ℝ = K·exp(𝔭)` (SurfaceGroupCharacterVarieties §5.3).

**Checks.**

- Compact `G^ℝ`: `𝔭 = 0`, so `𝔭^ℂ = 0`. `H` is the Zariski closure of `G^ℝ = K`, which is `𝐆_ℂ`,
  because the identity component of `𝐆(ℝ)` is Zariski dense in the connected group `𝐆`. So a
  `G^ℝ`-Higgs bundle is a `𝐆_ℂ`-torsor (GGM09, Remark 3.2, p. 25).
- `G^ℝ = ℝ_{>0}`, realized as the identity component of `GL₁(ℝ)`: `K = 1`, `𝔭 = ℝ`, so
  `(H, 𝔭^ℂ) = (1, ℂ)`. An `ℝ_{>0}`-Higgs bundle is a section of `L` (BCGGO24, Example 5.3, p. 33).
- `G^ℝ = GL₁(ℝ)`: `K = {±1}`, so `H = μ₂` is disconnected and acts on `𝔭^ℂ = ℂ` trivially.
- `G^ℝ = SL₂(ℝ)`: `K = SO(2)`, `H = SO₂(ℂ) ≅ 𝔾_m`, and `𝔭^ℂ` has weights `±2`, since rotation by
  `θ` acts on the traceless symmetric matrices by rotation by `2θ`. For `PSL₂(ℝ)` the weights are
  `±1` (BCGGO24, Example 5.3, p. 33).
- `G^ℝ = H₀(ℂ)` for a complex reductive `H₀`, the datum `Res_{ℂ/ℝ} H₀` (SurfaceGroupCharacterVarieties
  §5.1): `H ≅ H₀` and `𝔭^ℂ ≅ 𝔥₀` with the adjoint representation. So `G^ℝ`-Higgs bundles are
  `H₀`-Higgs bundles (BCGGO24, Example 5.3, p. 33).
- `G^ℝ = U(p, q)`: `K = U(p) × U(q)`, `H = GL_p × GL_q`, and `𝔭^ℂ = Hom(ℂ^q, ℂ^p) ⊕ Hom(ℂ^p, ℂ^q)`.
- The morphism `f(t) = g·diag(t, t⁻¹)·g⁻¹`, with `g = [[1, 1], [0, 1]]`, from the datum
  `(𝔾_m, ℝ_{>0})` to `(SL₂, SL₂(ℝ))` carries `K = 1` into `SO(2)`, but its differential sends
  `1 ∈ 𝔭` to `[[1, −2], [0, −1]]`, which is not symmetric. So carrying `K` into `K′` does not give a
  morphism of isotropy data. The morphism `t ↦ diag(t, t⁻¹)` commutes with the Cartan involutions
  and induces `(1, ℂ) → (SO₂(ℂ), 𝔭′^ℂ)`, sending `1` to `diag(1, −1)`.

*Needs:* SurfaceGroupCharacterVarieties §§5.1, 5.3; LieGroups §§7.6–7.7; RealSemisimpleLieGroups
§5.4.

### 6.2 Cocharacter filtrations of a representation

Let `H` be a smooth affine group over a field `k` with `H⁰` reductive, `V` a finite-dimensional
representation and `λ : 𝔾_m → H` a cocharacter. The groups `P(λ)` and `L(λ)` are Tau Ceti's
`TauCeti.Cocharacter.parabolic` and `TauCeti.Cocharacter.levi` (Conventions, cocharacter sign), the
closed subgroups cut out by the Hopf ideals `TauCeti.Cocharacter.parabolicDefiningHopfIdeal` and
`TauCeti.Cocharacter.leviDefiningHopfIdeal`. Write
`V = ⊕_n V_n` for the weight decomposition under `λ`. Define `V(λ) = ⊕_{n ≥ 0} V_n`, the vectors `v`
for which `lim_{z→0} λ(z)·v` exists, and `V(λ)⁰ = V_0` (GGM09, §2.5, p. 8, `B⁻_χ` and `B⁰_χ`;
BCGGO24, §6.1, (6.1), p. 38, `V_s` and `V⁰_s`).

The definitions have the following API.

- `V(λ)` is `P(λ)`-stable and `V(λ)⁰` is `L(λ)`-stable. Proof: for `p ∈ P(λ)`,
  `λ(z)·(p·v) = (λ(z)pλ(z)⁻¹)·(λ(z)·v)`, and both factors have limits.
- `P(λ) ∩ P(−λ) = L(λ)` and `L(−λ) = L(λ)` (Tau Ceti
  `TauCeti.Cocharacter.parabolic_inf_oppositeCocharacter`,
  `TauCeti.Cocharacter.levi_oppositeCocharacter`), and `V(λ) ∩ V(−λ) = V(λ)⁰`.
- `P(nλ) = P(λ)`, `L(nλ) = L(λ)`, `V(nλ) = V(λ)` and `V(nλ)⁰ = V(λ)⁰` for `n > 0`. For the groups
  this holds on points (Tau Ceti `BialgHom.parabolic_powCocharacter`, `BialgHom.levi_powCocharacter`)
  and for the defining Hopf ideals (`BialgHom.parabolicDefiningHopfIdeal_powCocharacter`,
  `BialgHom.leviDefiningHopfIdeal_powCocharacter`). So the four objects are defined for rational
  cocharacters.
- For `h ∈ H(k)`, `P(hλh⁻¹) = hP(λ)h⁻¹` and `V(hλh⁻¹) = h·V(λ)`.
- *Dictionary.* Over `ℂ`, for `s ∈ i𝔨` with `−dλ(1) = c·s` and `c > 0`, `P_s = P(λ)`,
  `L_s = L(λ)`, `V_s = V(λ)` and `V⁰_s = V(λ)⁰`. Proof: `e^{ts} = λ(e^{−t/c})`, and `t → +∞` is
  `z → 0`. This is the translation of GGM09, Lemma 2.5, p. 7, and of BCGGO24, §6.1, p. 38.

**Checks.**

- `λ = 0`: `P(λ) = L(λ) = H` and `V(λ) = V(λ)⁰ = V`.
- `H = SL₂` on `k²`, `λ(z) = diag(z, z⁻¹)`: `e₁` has weight `1` and `e₂` weight `−1`, so
  `V(λ) = ke₁` and `V(λ)⁰ = 0`. For `−λ`, `V(−λ) = ke₂`.
- The adjoint representation of `SL₂` with the same `λ`: `E`, `H`, `F` have weights `2`, `0`, `−2`.
  So `V(λ)` is the upper triangular Borel subalgebra, the Lie algebra of `P(λ)`, and `V(λ)⁰` is the
  diagonal.
- `H = 𝔾_m` acting on `k` with weight `w`, `λ = id`: `V(λ) = k` if `w ≥ 0` and `0` otherwise, and
  `V(λ)⁰ = k` exactly when `w = 0`.

*Needs:* Tau Ceti `TauCeti.Cocharacter.parabolic`, `TauCeti.Cocharacter.levi`,
`TauCeti.Cocharacter.parabolicDefiningHopfIdeal`, `TauCeti.Cocharacter.leviDefiningHopfIdeal`,
`TauCeti.Cocharacter.parabolic_inf_oppositeCocharacter`,
`TauCeti.Cocharacter.levi_oppositeCocharacter`, `BialgHom.parabolic_powCocharacter`,
`BialgHom.levi_powCocharacter`, `BialgHom.parabolicDefiningHopfIdeal_powCocharacter`,
`BialgHom.leviDefiningHopfIdeal_powCocharacter`; ReductiveGroups §§6.1, 7.3.

### Examples

The isotropy data of `SL₂(ℝ)`, `PSL₂(ℝ)`, `U(p, q)`, `GL₁(ℝ)` and the compact groups. The weight
filtrations of `k²` and of `𝔰𝔩₂`.

### Dependencies

SurfaceGroupCharacterVarieties §§5.1, 5.3; LieGroups §§7.6–7.7; RealSemisimpleLieGroups §5.4;
ReductiveGroups §§6.1, 7.3; Tau Ceti dynamic subgroups of cocharacters.

## Layer 7: twisted pairs and degrees of reductions

### 7.1 Twisted (H, V)-pairs

Let `k` be a field, `X` a smooth projective geometrically connected curve over `k` (Conventions), `L`
a line bundle on `X`, `H` a smooth affine `k`-group with `H⁰` reductive, and `V` a finite-dimensional
representation of `H`. For a `k`-scheme `T`, an `L`-twisted `(H, V)`-pair over `T` is a pair
`(E, φ)`:

- `E` is an `H`-torsor over `X_T = X ×_k T`, in the sense of SchemeAndStackFoundations §1.15
  (`IsTorsor`);
- `φ` is a global section of `(E ×^H V) ⊗ L_T`, where `E ×^H V` is the vector bundle of rank `dim V`
  associated with `E` and `V` (Conventions; AutomorphicBundles §0.4, `associatedCoefficient`, which
  applies because `E` is affine over `X_T`), whose total space is the contracted product of
  SchemeAndStackFoundations §1.16.

An isomorphism of pairs is an isomorphism of torsors carrying one section to the other. With
pullback along `T′ → T`, this defines a category `Pairs_L(H, V)` fibred in groupoids over
`k`-schemes (GGM09, Definition 2.8, p. 9, and Definition 3.1, p. 24; BCGGO24, Definition 5.1,
p. 33). For a real reductive datum with isotropy datum `(H, 𝔭^ℂ)` (6.1), an `L`-twisted
`G^ℝ`-Higgs bundle is an `L`-twisted `(H, 𝔭^ℂ)`-pair over `ℂ`. For `L = ω_X` it is a
`G^ℝ`-Higgs bundle (BCGGO24, Definition 5.2, p. 33; SS26, §2.4.3, Definition 2.26, p. 17).

The definitions have the following API.

- `Pairs_L(H, V)` is a stack for the fppf topology (SchemeAndStackFoundations §1.18). Route:
  `H`-torsors form a stack; the formation of `E ×^H V` commutes with pullback along `T′ → T`
  (AutomorphicBundles §0.4, `associatedCoefficient_baseChange`); and sections of quasi-coherent
  modules satisfy fppf descent (SchemeAndStackFoundations §1.1, `qcoh_fpqc_descent`).
- `c ∈ 𝔾_m(T)` acts by `(E, φ) ↦ (E, cφ)`. This is an action of `𝔾_m` on the stack.
- *Functoriality.* A homomorphism `f : H → H′` of affine `k`-groups of finite type with an
  `H`-linear map `u : V → V′` sends an `H`-torsor `E` with a section `φ` of `(E ×^H V) ⊗ L_T` to
  `(E ×^H H′, φ′)` (SchemeAndStackFoundations §1.16, `pushforwardTorsor`; Tau Ceti
  `TauCeti.GroupScheme.pushforwardTorsor`), where `φ′` is the image of `φ` under the map `E ×^H u`
  of AutomorphicBundles §0.4 (`associatedCoefficient_map`) followed by
  the isomorphism `E ×^H V′ ≅ (E ×^H H′) ×^{H′} V′` of AutomorphicBundles §0.11. When `H` and `H′`
  are smooth with reductive identity components, it sends pairs to pairs; 9.1 applies it to a
  reduction to `P(λ)`.
- *Base change.* Pairs pull back along field extensions `k ⊆ k′`, and along `T′ → T`
  (AutomorphicBundles §0.4, `associatedCoefficient_baseChange`).
- Cited, not proved here: over `ℂ`, GAGA identifies these pairs with the holomorphic pairs of
  GGM09 and BCGGO24.

**Checks.**

- `H = 𝔾_m` acting on `V = k` with weight `1`: `E ×^H V` is the line bundle `M` of `E`, of class
  `picEquiv [E]` (SchemeAndStackFoundations §1.15): `E` is the frame torsor of `M`, and the frame
  torsor with the weight-one character gives back `M` (AutomorphicBundles §0.4, Checks). So a pair
  is `(M, φ)` with `φ ∈ H⁰(M ⊗ L)`.
- `V = 0`: a pair is an `H`-torsor. This is the case of compact `G^ℝ` (GGM09, Remark 3.2, p. 25).
- `H = GL_n` with the adjoint representation: a pair is a rank `n` vector bundle `W` with
  `φ ∈ H⁰(End(W) ⊗ L)`, an `L`-twisted Higgs bundle. Here `W = E ×^H kⁿ` for the standard
  representation, and `E ×^H 𝔤𝔩_n ≅ W ⊗ W^∨ = End(W)` because `𝔤𝔩_n ≅ kⁿ ⊗ (kⁿ)^∨` and the
  associated bundle preserves tensor products and duals (AutomorphicBundles §0.4).
- `SL₂(ℝ)`, with the isotropy datum of 6.1: `E` is a line bundle `M`, and `φ = (β, γ)` with
  `β ∈ H⁰(M² ⊗ L)` and `γ ∈ H⁰(M⁻² ⊗ L)`. Pushed forward along `SO₂ → SL₂`, it becomes the Higgs
  bundle `M ⊕ M⁻¹` with Higgs field `[[0, β], [γ, 0]]`.

*Needs:* SchemeAndStackFoundations §§1.1, 1.1a, 1.15, 1.16, 1.18 and Layer 3; AutomorphicBundles
§§0.4, 0.11; 6.1.

### 7.2 Degrees of parabolic reductions

Keep the setting of 7.1 with `k` algebraically closed, a maximal torus `T ⊆ H⁰` and a form `B` as in
Conventions. Let `P ⊆ H` be a closed subgroup. A reduction `σ` of a pair's torsor `E` to `P` is a
`P`-torsor `E_σ` with an isomorphism `E_σ ×^P H ≅ E`. For a character `χ` of `P`, `E_σ ×^P k_χ` is
a line bundle on `X` (AutomorphicBundles §0.4, rank one). Its isomorphism class is `picEquiv` of the
`𝔾_m`-torsor `pushforwardTorsor χ E_σ` (SchemeAndStackFoundations §§1.15–1.16): by
AutomorphicBundles §0.11, applied to `χ : P → 𝔾_m` and the weight-one character of `𝔾_m`, it is the
line bundle of that torsor and that character, which is the line bundle of class `picEquiv` of the
torsor, as in the first Check of 7.1. Define `deg_σ(χ) = deg(E_σ ×^P k_χ)`, the degree of this class
(Tau Ceti `TauCeti.AlgebraicGeometry.LineBundleClass.eulerDegree`; Conventions), and extend it
`ℚ`-linearly to `X^*(P) ⊗ ℚ` (GGM09, Definition 2.7, p. 9, intrinsic form). So `deg_σ` depends only
on the isomorphism class of the reduction.

For a cocharacter `λ` of `T`, let `χ_λ ∈ X^*(P(λ)) ⊗ ℚ` be the unique element whose restriction to
`T` is the form `μ ↦ B(λ, μ)`. For a reduction `σ` of `E` to `P(λ)`, define
`deg(σ, λ) = deg_σ(χ_λ)`. For a cocharacter `λ` of `H⁰` not in `T`, conjugate it into `T` and
transport `σ` (by the conjugation item below).

The definitions have the following API.

- *Existence and uniqueness of `χ_λ`.* `B(λ, ·)` vanishes on the coroots of `L(λ)`, since
  `2B(λ, β^∨) = ⟨β, λ⟩·B(β^∨, β^∨)` by invariance of `B` under the reflection of `β`. It is also
  fixed by the elements of `L(λ)` normalising `T`. So it is a rational character of
  `L(λ)⁰/[L(λ)⁰, L(λ)⁰]`, and hence of `P(λ)⁰`. Some multiple extends to `P(λ)`, via the
  determinant of the induced representation. Uniqueness holds because `X^*(P(λ)) ⊗ ℚ` restricts
  injectively to `T`.
- `deg_σ` is additive in `χ`. `deg(σ, nλ) = n·deg(σ, λ)` for `n > 0`, since `P(nλ) = P(λ)` and
  `χ_{nλ} = n·χ_λ`.
- For `h ∈ H(k)`, transporting `σ` by `h` gives a reduction to `P(hλh⁻¹)` of the same degree.
- For `λ ∈ X_*(Z)`, `P(λ) = L(λ)` is the centraliser of `λ` in `H`. Proof: for `h ∈ H`,
  `λ(z) h λ(z)⁻¹ = (λ·(hλh⁻¹)⁻¹)(z)·h`, where `hλh⁻¹` is again a cocharacter of the torus `Z`, and a
  cocharacter of a torus has a limit at `0` only when it is trivial. So `P(λ) = H` exactly when `λ`
  is fixed by the conjugation action of `H`. Then the only reduction is `E` itself, and `deg(E, λ)`
  is the degree of `E ×^H k_{χ_λ}`.
- *Dictionary.* Over `ℂ`, with `B` matched to the invariant form of GGM09 and `−dλ(1) = c·s`
  (6.2), `deg(σ, λ) = −c·deg(E)(σ, χ_s)` for GGM09's degree of Definition 2.7, p. 9. The
  Chern–Weil degree of BCGGO24, §6.1, p. 39, agrees with GGM09's (GGM09, §2.6, p. 9, cited). For
  `H` not connected, which GGM09 excludes, `deg(σ, λ)` is `−c` times BCGGO24's Chern–Weil degree by
  the same computation, made on the line bundle `E_σ ×^{P(λ)} ℂ_{Nχ_λ}` for a multiple `Nχ_λ` that
  is a character of `P(λ)`.

**Checks.**

- `λ = 0` gives `χ_λ = 0` and degree `0`.
- `H = 𝔾_m` with `B(1, 1) = 1` and `λ = id`: `χ_λ = id`, and `deg(E, λ) = deg M` for the line bundle
  `M` of `E`.
- `H = GL_n` with the trace form, `λ = diag(z·1_r, 1_{n−r})`: `P(λ)` is the stabiliser of
  `span(e₁, …, e_r)`, so a reduction is a subbundle `F ⊆ W` of rank `r`. Then
  `χ_λ = det(p|_{span(e₁, …, e_r)})`, and `deg(σ, λ) = deg F` (Conventions witness).
- `H = GL_n`, `λ = diag(1_r, z⁻¹·1_{n−r})`: `P(λ)` is the same stabiliser, but
  `χ_λ = det(p|_{k^n/span(e₁, …, e_r)})⁻¹`. So `deg(σ, λ) = −deg(W/F)`.
- `H = O(2)` over `k` with `char k ≠ 2`, `T = SO(2) ≅ 𝔾_m` and `B(1, 1) = 1`: `N_H(T) = O(2)`
  acts on `X_*(T) = ℤ` by `±1`. For `λ = id`, a reflection `r` has `λ(z)rλ(z)⁻¹ = λ(z²)r`, which
  has no limit, so `P(λ) = SO(2)`. Here `λ ∈ X_*(Z)` with `Z = SO(2)`, but the reflection does not
  fix `λ`, so `P(λ) = L(λ) ≠ H`, as the item on central cocharacters says. A reduction to `P(λ)` is
  an orientation, giving a line bundle `M` with `E ≅ M ⊕ M⁻¹`, and `deg(σ, λ) = deg M`. The
  opposite orientation gives `M⁻¹`.

*Needs:* 6.2, 7.1; SchemeAndStackFoundations §§1.15, 1.16, 3.3; AutomorphicBundles §§0.4, 0.11;
Tau Ceti `TauCeti.AlgebraicGeometry.InvertibleSheaf.eulerDegree`,
`TauCeti.AlgebraicGeometry.LineBundleClass.eulerDegree`;
ReductiveGroups §§6.1, 7.3.

### Examples

Line bundles with a section, `GL_n` Higgs bundles, `SL₂(ℝ)`-Higgs bundles and orthogonal bundles of
rank two, with their degrees.

### Dependencies

Layer 6; SchemeAndStackFoundations §§1.1, 1.1a, 1.15, 1.16, 1.18, 3.3 and Layer 3; AutomorphicBundles
§§0.4, 0.11; ReductiveGroups §§6.1, 7.3; Tau Ceti degrees of line bundles.

## Layer 8: stability of twisted pairs

### 8.1 α-semistability, α-stability and α-polystability

Keep the setting of 7.2. Let `α` be a real central cocharacter (Conventions), and let
`Z_V = {λ ∈ X_*(Z) : λ acts trivially on V}`. Let `(E, φ)` be an `L`-twisted `(H, V)`-pair over
`X`. A test pair is a cocharacter `λ` of `H⁰` with a reduction `σ` of `E` to `P(λ)` such that `φ`
lies in the subspace of sections of `(E_σ ×^{P(λ)} V(λ)) ⊗ L`. Here `(E_σ ×^{P(λ)} V(λ)) ⊗ L` is a
subbundle of `(E ×^H V) ⊗ L` through the inclusion `V(λ) ⊆ V` and the isomorphism
`E_σ ×^{P(λ)} V ≅ (E_σ ×^{P(λ)} H) ×^H V ≅ E ×^H V` given by `σ` (AutomorphicBundles §0.11, whose
exactness statement makes the image of a subrepresentation a subbundle), so its sections form a
subspace of `H⁰((E ×^H V) ⊗ L)`. The pair `(E, φ)` is:

- *α-semistable* when `deg(σ, λ) ≤ ⟨α, λ⟩` for every test pair;
- *α-stable* when it is α-semistable and `deg(σ, λ) < ⟨α, λ⟩` for every test pair with `λ ∉ Z_V`;
- *α-polystable* when it is α-semistable and, for every test pair with `deg(σ, λ) = ⟨α, λ⟩`,
  `E_σ` has a reduction `σ_L` to `L(λ)` with `φ` in the sections of
  `(E_{σ_L} ×^{L(λ)} V(λ)⁰) ⊗ L`, a subbundle of `(E_σ ×^{P(λ)} V(λ)) ⊗ L` in the same way, through
  `V(λ)⁰ ⊆ V(λ)` and `σ_L`.

Over an arbitrary field `k`, a pair is geometrically α-(semi, poly)stable when its base change to an
algebraic closure is (GGM09, Definition 2.9, p. 10; BCGGO24, Definition 6.1, p. 39).

The definitions have the following API.

- *Scale.* Replacing `B` by `cB` with `c > 0` multiplies both `deg(σ, λ)` and `⟨α, λ⟩` by `c`, so
  none of the three notions changes.
- *Real cocharacters.* For `λ ∈ X_*(T) ⊗ ℝ`, let `P(λ)` be the subgroup generated by `T`, the root
  subgroups of the roots `β` of `H⁰` with `⟨β, λ⟩ ≥ 0`, and the elements of `N_H(T)` that fix `λ`.
  Let `L(λ)` be defined the same way with `⟨β, λ⟩ = 0`, and let `V(λ)` and `V(λ)⁰` be the sums of
  the weight spaces of `V` whose weights `β` have `⟨β, λ⟩ ≥ 0` and `⟨β, λ⟩ = 0`. For integral `λ`
  these are the objects of 6.2: an element of `N_H(T)` lies in `P(λ)` only if it fixes `λ` (the
  computation of 7.2), and by conjugacy of maximal tori in the centraliser of `λ` in `H⁰`, which is
  connected, an element of that centraliser moves any element of the centraliser of `λ` in `H` into
  `N_H(T)`. So `P(λ)` depends on the stabiliser of `λ` in `N_H(T)`, not only on the signs. Let
  `χ_λ ∈ X^*(P(λ)) ⊗ ℝ` be the unique element restricting to `B(λ, ·)` on `T`: the forms vanishing
  on the coroots of `L(λ)` and fixed by `L(λ) ∩ N_H(T)` make up a rational subspace, whose rational
  points come from `X^*(P(λ)) ⊗ ℚ` by 7.2. Set `deg(σ, λ) = deg_σ(χ_λ)`. Testing all real
  cocharacters, with `Z_V ⊗ ℝ` in place of `Z_V`, gives the same three notions as testing integral
  ones. Proof:
  - the real `λ` with given `P(λ)`, `V(λ)` and `V(λ)⁰` form a set `U` that is open in a rational
    subspace `S` of `X_*(T) ⊗ ℝ`. Here `S` is the subspace of the fixed space of the stabiliser of
    a point of `U` on which the roots and weights vanishing at that point vanish, and `U` is the
    part of `S` where the other signs agree and the stabiliser is no larger, the complement of
    finitely many proper rational subspaces in an open subset. So the rational points of `U` are
    dense in `U`, and `deg(σ, λ) − ⟨α, λ⟩` is the restriction to `U` of a linear function on `S`.
    When `H` is connected, `U` is a relatively open rational polyhedral cone;
  - a linear function that is `≤ 0` at the rational points of `U` is `≤ 0` on `U`;
  - one that vanishes at a point of `U` and is `≤ 0` on `U` vanishes on `S`. So strict inequality
    at the rational points gives strict inequality everywhere, a real `λ ∉ Z_V ⊗ ℝ` with equality
    gives rational points with equality outside `Z_V ⊗ ℚ`, and equality at a real `λ` gives
    equality at the rational points of `U`, which have the same `L(λ)` and `V(λ)⁰`;
  - integral and rational cocharacters give the same tests, by homogeneity (7.2).
- *Dictionary.* Over `ℂ`, with the matchings of 6.2 and 7.2:
  - for every `H`, connected or not, α-semistability and α-polystability are those of BCGGO24,
    Definition 6.1, p. 39, for its parameters `α ∈ i𝔷^ℝ` fixed by `H` (Conventions), `α = 0` among
    them. BCGGO24 allows disconnected groups, such as those of the real forms `SO(p, q)` (BCGGO24,
    §2.3, p. 10);
  - for connected `H` (GGM09, §2.7, p. 9, assumes `H^ℂ` connected), they are also those of GGM09,
    Definition 2.9, p. 10, and α-stability is that of GGM09, which excludes `s ∈ ker(ρ|_{𝔷_ℝ})`,
    the counterpart of `Z_V`.

  Route: real cocharacters, the dictionary items of 6.2 and 7.2, and the identification, for `s`
  conjugated into `i𝔱` by `K⁰` and the real `λ` with `−dλ(1) = c·s`, of `P_s` and `L_s` with the
  `P(λ)` and `L(λ)` of the real-cocharacter item. For connected `H` this is GGM09, Lemma 2.5, p. 7.
  In general, `g ∈ P_s` has a limit `g₀ = lim_{t→∞} e^{ts}ge^{−ts}`, which centralises `s`. The
  element `g₀⁻¹g` has limit `1`, so it lies in `H⁰` and is a product of root subgroup elements with
  `⟨β, λ⟩ > 0`, by GGM09, Lemma 2.5, for `H⁰`. The centraliser of `s` in `H⁰` moves `g₀` into
  `N_H(T)`, as in the real-cocharacter item.
- Stable implies polystable, and polystable implies semistable. For the first, equality forces
  `λ ∈ Z_V`. Then `P(λ) = L(λ)` (7.2), and `V(λ)⁰ = V(λ) = V` because `λ` acts trivially on `V`, so
  `σ` itself is the required reduction to `L(λ)`.
- The three notions are invariant under the `𝔾_m`-action of 7.1 and under isomorphism.

**Checks.**

- `λ = 0` is a test pair for every `(E, φ)`, with `0 ≤ 0`. Since `0 ∈ Z_V`, stability makes no
  demand there. BCGGO24's stable clause, read literally, quantifies over all `s ∈ i𝔨^ℝ_ρ`, `s = 0`
  included, where `deg > ⟨α, 0⟩` reads `0 > 0`. So no pair would be stable.
- `H = 𝔾_m`, `V = 0`, `B(1, 1) = 1`: every `λ = n` is a test pair with `deg = n·deg M`. So `(E, 0)`
  is α-semistable exactly when `deg M = α`, and is then α-stable and α-polystable, since
  `Z_V = X_*(Z)`.
- *Vortices.* `H = 𝔾_m`, `V = k` with weight `1`, `Z_V = {0}`. Let `φ ≠ 0`. For `n > 0` the
  condition is `n·deg M ≤ nα`, and `n < 0` gives no test pair. So `(M, φ)` is α-semistable exactly
  when `deg M ≤ α`, and α-stable exactly when `deg M < α`. With `deg M = α` it is not polystable,
  since `V(λ)⁰ = 0` cannot contain `φ`. For `φ = 0`, both signs test, so the pair is α-semistable
  exactly when `deg M = α`. It is then polystable and not stable.
- `H = GL_n` with the adjoint representation, the trace form and `α = μ·1`:
  - the central cocharacters `z^{±1}·1` force `deg W = μn`;
  - for `λ = diag(z^{a_1}, …, z^{a_n})` with `a_1 ≥ ⋯ ≥ a_n`, a test pair is a filtration by
    subbundles `F_j` of rank `j`, at the jumps of `a`, preserved by `φ`. Abel summation gives
    `deg(σ, λ) − ⟨α, λ⟩ = Σ_{j<n} (a_j − a_{j+1})(deg F_j − μj) + a_n(deg W − μn)`, with
    nonnegative coefficients `a_j − a_{j+1}`.

  So `(W, φ)` is α-semistable exactly when `deg W = μn` and every `φ`-invariant subbundle `F` has
  `deg F ≤ μ·rk F`: slope semistability of twisted Higgs bundles. The rescaled form
  `a·tr|_{𝔰𝔩_n} + b·tr|_{centre}` (`a, b > 0`) with `α = μ·1` gives the same condition for every
  `a, b`.
- `GL₂` with `φ = 0` and `μ = 0`: `O ⊕ O` is polystable and not stable, because the subbundle
  `O ⊕ 0` has degree `0` and splits off. On `ℙ¹`, `O(1) ⊕ O(−1)` is not semistable, because
  `deg O(1) = 1 > 0`.
- `H = O(2)`, `V = 0`: `X_*(Z)^H = 0`, so `α = 0`. A torsor with an orientation `M` is semistable
  exactly when `n·deg M ≤ 0` for both orientations and all `n > 0`, that is when `deg M = 0`. Since
  `Z_V = X_*(Z)`, which is not required to be fixed by `H`, it is then also α-stable, `M ⊕ M⁻¹` with
  `deg M = 0` included. At `λ = id`, `P(λ) = L(λ) = SO(2)` (7.2), and the orientation is its own
  reduction to `L(λ)`.
- Real cocharacters of `H = O(2)` with `V = 0`: there are no roots and no weights, so the signs
  alone would give one group for every real `λ`. The stabilisers in `N_H(T) = O(2)` give
  `P(0) = O(2)` and `P(λ) = SO(2)` for `λ ≠ 0`. The sets `U` of the real-cocharacter item are `{0}`
  and `ℝ ∖ {0}`, the second open in `S = ℝ` but not convex, and with `B(1, 1) = 1`,
  `deg(σ, λ) = λ·deg M` is linear on `ℝ`. Taking `P(λ) = O(2)` for all `λ` would leave `χ_λ`
  undefined for `λ ≠ 0`, since `X^*(O(2)) ⊗ ℚ = 0` while `B(λ, ·) ≠ 0` on `T`.

*Needs:* 6.2, 7.1, 7.2; AutomorphicBundles §0.11.

### Examples

Vortices, line bundles, `GL_n` Higgs bundles and orthogonal bundles of rank two, tested
against the general definition.

### Dependencies

Layers 6–7; AutomorphicBundles §0.11.

## Layer 9: S-equivalence and moduli of pairs

### 9.1 Isotrivial degenerations and S-equivalence

Keep the setting of 8.1 with `k` algebraically closed. An isotrivial degeneration is a
`𝔾_m`-equivariant family of pairs over `X × 𝔸¹`, that is, a morphism from `[𝔸¹/𝔾_m]` to
`Pairs_L(H, V)`, whose fibres over `1` and `0` are α-semistable. It degenerates its fibre over `1`
to its fibre over `0`. S-equivalence, in the formulation of this roadmap, is the equivalence
relation on α-semistable pairs generated by isomorphism and isotrivial degeneration. Define
`M^α_L(H, V)` as the set of isomorphism classes of α-polystable pairs. Over `ℂ`, for `L`-twisted
`G^ℝ`-Higgs bundles and `α = 0`, this is the moduli set of BCGGO24, §6.1, p. 40, gauge orbits of
polystable objects, by the dictionary of 8.1, which holds for disconnected `H`. When `G^ℝ` is
connected, so that `K` and `H` are connected (`G^ℝ = K·exp(𝔭)`, and `π₀(H) = π₀(K)` by 6.1), and
`L = ω_X`, it is the disjoint union, over the topological classes `d` of the torsors, of the sets
`M_d(G^ℝ)` of GGM09, §3.2, p. 25, isomorphism classes of polystable objects of class `d`, which
GGM09 defines for connected `G^ℝ`.

`M^α_L(H, V)` is a set, and no topology on it is defined here. BCGGO24 topologises its moduli set
through Sobolev completions of the gauge-theoretic description (BCGGO24, §6.1, p. 40), and its
Theorem B, p. 4, that the Cayley map is injective, open and closed, refers to that topology. GGM09
makes each `M_d(G^ℝ)` a complex analytic variety (9.2).

The definitions have the following API.

- *Rees degeneration.* For a test pair `(λ, σ)`, the family over `𝔸¹` whose fibre over `t ≠ 0` is
  `(E, φ)` and whose fibre over `0` is the associated graded pair is `𝔾_m`-equivariant. The graded
  pair is obtained by pushing `E_σ` along the limit map `P(λ) → L(λ)` and `φ` along the projection
  `V(λ) → V(λ)⁰`, `v ↦ lim_{z→0} λ(z)·v`, which is equivariant along the limit map (7.1,
  functoriality). Route: twist the constant family by `λ(t)`. It is an isotrivial degeneration when
  both of its ends are α-semistable.
- When `(E, φ)` is α-semistable and `deg(σ, λ) = ⟨α, λ⟩`, the associated graded pair has
  `deg = ⟨α, λ⟩` for `λ` itself, which is central in `L(λ)`. For `H = GL_n` with the adjoint
  representation, the trace form and `α = μ·1`, the associated graded pair is α-semistable, so the
  Rees degeneration along every such test pair is an isotrivial degeneration. Proof: by the Abel
  summation of 8.1, Checks, every subbundle `F_j` of the filtration at a jump of `λ` has
  `deg F_j = μj`. The preimage in `W` of a `φ`-invariant subbundle of a graded piece `F_j/F_i` is a
  `φ`-invariant subbundle, so each graded piece, with the Higgs field that `φ` induces on it, is
  slope semistable of slope `μ`. A direct sum of slope semistable twisted Higgs bundles of slope `μ`
  is slope semistable: a `φ`-invariant subbundle meets the partial sums of the summands in a
  filtration whose quotients are `φ`-invariant subsheaves of the summands, and their saturations
  have the same ranks and at least the same degrees.
- Cited, not proved here, for `H = GL_n` with the adjoint representation: every α-semistable pair
  `(W, φ)` has a Jordan–Hölder filtration by `φ`-invariant subbundles whose associated graded pair
  is a direct sum of stable twisted Higgs bundles of slope `μ` (Lan14, §1, p. 4, for Gieseker
  semistable modules over `Λ = Sym(L^∨)`; on a curve Gieseker semistability is slope semistability).
  Such a sum is α-polystable: at a test pair with equality every subbundle of the filtration has
  slope `μ` (8.1, Checks), and a `φ`-invariant subbundle of slope `μ` of such a sum has a
  `φ`-invariant complement, because a nonzero map between stable twisted Higgs bundles of the same
  slope is an isomorphism. The Rees degeneration along the Jordan–Hölder filtration has α-semistable
  ends, so every S-equivalence class contains an α-polystable pair.
- That each class contains exactly one isomorphism class of α-polystable pairs is not stated in the
  sources cited and is not a target here. BCGGO24, Remark 6.6, p. 40, says that over `ℂ` the GIT
  construction it refers to parametrises the S-equivalence classes of semistable `L`-twisted
  `G^ℝ`-Higgs bundles, for the S-equivalence of that construction. Its agreement with the relation
  defined here is not proved here.

**Checks.**

- On a curve of genus at least one, let `W` be a non-split extension of `O` by `O`, with `φ = 0`,
  `H = GL₂`, `μ = 0`. `W` is semistable, since a line subbundle maps either to the quotient `O` or
  into the sub `O`, so it has degree `≤ 0`. It is not polystable: the test pair given by `O ⊆ W` has
  equality, and a Levi reduction would split the extension. The extensions with class `t·e`,
  `t ∈ 𝔸¹`, form the Rees family, isomorphic to `W` for `t ≠ 0` and to `O ⊕ O` at `t = 0`. So `W` is
  S-equivalent to the polystable `O ⊕ O`.
- `G^ℝ = SL₂(ℝ)`, `L = ω_X`, `α = 0`, `B(1, 1) = 1`, on a curve of genus `g ≥ 2`, with the pairs
  `(M, (β, γ))` of 7.1, Checks, where `β` has weight `2` and `γ` weight `−2`. A cocharacter
  `n ≠ 0` gives a test pair exactly when the component whose weight has the sign of `−n` vanishes,
  its degree is `n·deg M`, and `Z_V = 0`. So `(M, 0)` with `deg M = 0` is polystable: every `n`
  tests with equality, and `L(n) = H`. The uniformising pair, with `M² ≅ ω_X`, `γ = 1` and
  `β = 0`, is stable: among `n ≠ 0` only `n < 0` tests, with `n·(g − 1) < 0`. Both lie in
  `M^0_{ω_X}(H, 𝔭^ℂ)`, with `deg M = 0` and `deg M = g − 1`, so this set meets two topological
  classes and is no single `M_d(G^ℝ)`.

*Needs:* 6.1, 7.1, 8.1; SchemeAndStackFoundations §1.18.

### 9.2 The moduli-space predicate

Let `k` be a field and `Pairs^{α-ss}_L(H, V) ⊆ Pairs_L(H, V)` the substack of families whose
geometric fibres are geometrically α-semistable. A moduli space of α-semistable pairs is an
algebraic space `M` over `k` with a morphism `ψ : Pairs^{α-ss}_L(H, V) → M` such that:

- `ψ` is a categorical moduli space, universally for flat base change
  (SchemeAndStackFoundations §1.23, `IsCategoricalModuliSpace` and `IsUniform`);
- for every algebraically closed field `K ⊇ k`, `ψ` induces a bijection from the S-equivalence
  classes of α-semistable pairs on `X_K` onto `M(K)`.

Here the torus `T`, the form `B` and the parameter `α` of 7.2 and 8.1 are chosen for the base
change of `H` to an algebraic closure `k̄` of `k`. Over an algebraically closed field `K ⊇ k` (a
geometric fibre, or the `K` of the second clause) they are carried to `H_K` by base change along an
embedding of `k̄` in `K` over `k`, and the substack and the second clause ask their conditions for
every such embedding.

The predicate has the following API.

- A moduli space is unique up to unique isomorphism, by the universal property.
- If S-equivalence of α-semistable pairs over algebraically closed fields is isomorphism, the
  predicate is SchemeAndStackFoundations §1.23's `IsCoarseModuliSpace` together with its
  `IsUniform`.
- Cited, not proved here, on existence:
  - over `ℂ`, for connected `G^ℝ` and a fixed topological class, the isomorphism classes of
    polystable `G^ℝ`-Higgs bundles form a complex analytic variety, algebraic when `G^ℝ` is
    algebraic. Schmitt's construction behind this covers `L`-twisted pairs (GGM09, §3.2, Theorem 3.4
    and Remark 3.5, p. 25). Its points are the S-equivalence classes of semistable objects, for the
    S-equivalence of that construction (BCGGO24, Remark 6.6, p. 40), whose agreement with that of
    9.1 is not proved here;
  - for `H = GL_n` with the adjoint representation, `L`-twisted Higgs bundles are modules over
    `Λ = Sym(L^∨)`, and Langer constructs the moduli space of their families over a base of finite
    type over a universally Japanese ring, with uniform corepresentation (Lan14, Theorem 1.1,
    p. 4). On a curve, Gieseker semistability of Λ-modules is slope semistability.

**Checks.**

- `n = 1`: `H = GL₁` with the adjoint representation, which has weight `0`. So `Z_V = X_*(GL₁)`, and
  every pair `(M, φ)` with `deg M = α` is stable, with `φ ∈ H⁰(L)` arbitrary. S-equivalence is
  isomorphism: automorphisms of `M` fix `φ`, so a `𝔾_m`-equivariant family has constant `φ`, and
  line bundles on `X × 𝔸¹` come from `X`. The stack is the product of the degree-`α` Picard stack
  with the affine space `H⁰(L)`, and `ψ` to `Pic^α_X × H⁰(L)` forgets the `𝔾_m` of automorphisms
  (SchemeAndStackFoundations §3.7). So it is a moduli space in the coarse sense.
- Compact `G^ℝ`: pairs are `H`-torsors, and the predicate is that of moduli of semistable
  `H`-torsors.

*Needs:* 9.1; SchemeAndStackFoundations §§1.18, 1.23, 3.7.

### Examples

The moduli of line bundles with a twisted endomorphism; the extension `W` of `O` by `O`.

### Dependencies

Layer 8; SchemeAndStackFoundations §§1.18, 1.23, 3.7.

## Downstream consumers

SurfaceGroupCharacterVarieties names a nonabelian Hodge and higher Teichmüller roadmap among its
consumers, and this roadmap supplies its definitions. The research roadmaps that would cite this
one, by the papers they formalise:

- Θ-positive representations of surface groups (GLW26, abstract, p. 1, and §1) and the general
  Cayley correspondence (BCGGO24, §§5–6, pp. 33–40) use Layers 3, 4 and 6–9. The topology in which
  BCGGO24's Cayley map is open and closed is not defined here (9.1).
- Divisible convex sets with properly embedded cones (BV25, §3.1, pp. 21–22) use Layers 1–2.
- Robust quasi-isometric embeddings that are not limits of Anosov representations (Tso26, §1,
  p. 2, and Definition 2.3, p. 4) use §§3.2 and 4.1–4.4.
- Temperedness for Borel Anosov subgroups (LWW26, §1, p. 5) uses Layer 4 with `Θ = Π`. Anosov
  surface subgroups of lattices (KLM24, abstract, p. 1) and Anosov representations of strict
  hyperbolizations (LR24, §1, p. 3) use Layer 4.
- Exponential mixing for geometrically finite and convex cocompact groups in rank one (Kha26,
  §2.1, pp. 6–7) uses §§5.1–5.2.
- Unstable minimal surfaces in symmetric spaces (SS26, §2.4.3, Definition 2.26, p. 17) use §7.1.
- Counting and mirror symmetry for Higgs moduli (GWZ20, §7.1, Definitions 7.1(b) and 7.4,
  pp. 42–43; S16, §6, p. 22; Yu23, §3.2.3, p. 16) use §§7.1, 8.1 and 9.2 for `GL_n` and `PGL_n`.
  GWZ20's `SL_n` moduli (Definition 7.1(c), p. 42) fix the determinant to a line bundle `L` of
  degree `d`. Unless `L ≅ O_X`, for instance when `d ≠ 0`, their objects are not `(SL_n, 𝔰𝔩_n)`-pairs
  of 7.1, since the vector bundle of an `SL_n`-torsor has trivial determinant.

## Scope and ownership

This roadmap owns:

- properly convex and strictly convex subsets of `ℙ(V)` and of `S(V)`, their hulls, supporting
  hyperplanes, C¹ points, faces, extremal and exposed points, automorphism groups and
  divisibility (Layers 1–2);
- transverse flags, the singular-value gaps of matrices over `ℝ`, `ℂ` and the fraction field of a
  discrete valuation ring, and flow spaces of hyperbolic groups (Layer 3);
- Anosov representations in Cartan-projection form and in flow form, their boundary maps and
  Anosov loci (Layer 4);
- limit sets and convex cocompactness on proper CAT(0) Gromov hyperbolic spaces, and full orbital
  limit sets, convex cores and the three convex cocompactness notions in projective space
  (Layer 5);
- the isotropy datum of a real reductive group and the cocharacter filtrations `V(λ)`, `V(λ)⁰`
  (Layer 6);
- twisted `(H, V)`-pairs, real-group Higgs bundles as an instance, and degrees of reductions
  (Layer 7);
- α-semistability, α-stability and α-polystability (Layer 8);
- S-equivalence and the moduli-space predicate for semistable pairs (Layer 9).

It uses without restating: the parabolic subgroups, Bruhat cells, vector-valued distance and maximal
compact subgroups of RealSemisimpleLieGroups; the Cartan involution, Iwasawa data and KAK
decomposition of LieGroups; real reductive data, realizations and representation spaces of
SurfaceGroupCharacterVarieties; Gromov hyperbolic spaces, their boundaries, hyperbolic groups and
proper and cocompact actions of CoarseGeometryOfGroupsDictionary; geodesically convex sets and the
CAT(0) examples of CATZeroSpaces; supporting hyperplanes of ConvexAnalysisAndDuality; torsors,
contracted products, stacks, moduli-space predicates, degrees on curves and Picard stacks of
SchemeAndStackFoundations; the vector bundle associated with a torsor and a representation, and its
change of structure group, of AutomorphicBundles; parabolic subgroup schemes of ReductiveGroups;
homogeneous spaces of SmoothBundlesConnections. The dynamic subgroups of a cocharacter, the KAK and
non-archimedean Cartan decompositions of `GL_n`, contracted products of torsors with schemes affine
over the base, and line-bundle degrees come from Tau Ceti.

Cited and not stated as targets here:

- the equivalences among the Cartan-projection, flow, section and coset-distance forms of the Anosov
  condition (GGKW17, Theorem 1.3; BPS19, Propositions 4.5 and 4.9 and Theorem 8.4; KLP17, Theorem
  1.1 and Remark 1.2);
- openness of Anosov loci, and hyperbolicity of groups admitting Anosov representations;
- existence and uniqueness of flow spaces;
- the Hilbert metric and the structure theory of divisible convex sets;
- the Hitchin–Kobayashi correspondence and nonabelian Hodge theory;
- existence of moduli spaces of semistable pairs, with their analytic or gauge-theoretic topology
  over `ℂ`, and Jordan–Hölder filtrations of twisted Higgs bundles;
- GAGA, and the comparison of Chern–Weil and algebraic degrees.

They are outside this roadmap. So are Hitchin, maximal and Θ-positive representations, and the
uniqueness of polystable representatives in S-equivalence classes, which no source cited here
states for the relation of 9.1 and no roadmap owns. The Hilbert metric `d_Ω` of a properly convex
domain `Ω = ℙ(C)` (DGK24, §2.1, (2.1), p. 16) is half the Hilbert distance of
ProbabilisticAndMetricNumberTheoryPartII §3.3 on the closed cone `C̄` of 1.2, evaluated on lifts.

Comparisons, not suppliers:

- Tau Ceti's `Subgroup.limitSet` is the limit set of a subgroup of `PSL(2, ℝ)` in `OnePoint ℝ`
  (`Subgroup.limitSet_eq_idealBoundary_orbit`). It is the Fuchsian case of 5.1, read through the
  identification of the Gromov boundary of `ℍ²` with the ideal circle, which no supplier states.
- CoarseGeometryOfGroupsDictionary §5.1's limit set of an action by homeomorphisms on a space `Y` is
  the set of accumulation points in `Y` of orbits. The limit set of 5.1 is a different object with
  the same name: the boundary points of the closure in `X̄` of the orbit of a point of `X`. For the
  rotations of `ℍ²` about `i`, acting on `X̄`, the first contains all of `∂X`, since the orbit of
  a boundary point is all of `∂X`, which has no isolated points, and the second is empty, since the
  orbit of `i` is bounded (5.1).
- FuchsianOrbifoldsPartII §0.1's limit set of a discrete subgroup of `PSL₂(ℝ)`, the ideal-boundary
  accumulation points of an orbit in the closed-disc compactification of `ℍ`, is the Fuchsian case
  of 5.1 read through the same identification of the Gromov boundary of `ℍ²` with the ideal
  circle. Its §0.2 Nielsen core is the convex hull of 5.2 for nonelementary Fuchsian groups, built
  from supporting half-planes.
- RealSemisimpleLieGroups §5.3 proves the irreducibility of the isotropy representation of `K` on
  `𝔭` for simple noncompact `𝔤₀`. The isotropy datum of 6.1 is its algebraic complexification, the
  Zariski closure of `K` acting on `𝔭 ⊗ ℂ`.
- EndoscopicTransferAndUnitaryTraceComparison §3.6's Hitchin stack over a finite field is the
  case of 7.1 with the adjoint representation, for quasi-split group schemes over the curve.
  AutomorphicSpectralTheory §6.22b's `D`-Higgs pairs are its `GL_n` case.
- EndoscopicTransferAndUnitaryTraceComparison §3.18a defines the degree of a parabolic reduction of
  a marked Hitchin triple, for a connected semisimple group over `𝔽̄_q` and parabolics containing a
  fixed maximal torus, by the degrees of the line bundles `E_P ×^P k_λ`. This is `deg_σ` of 7.2 in
  that setting. Its `ξ`-stability, by cones in `a_P`, is a different condition from the
  α-stability of 8.1.
- EndoscopicTransferAndUnitaryTraceComparison §3.7 defines semistability of Higgs sheaves of class
  `(r, d)` on a smooth projective geometrically connected curve, twisted by the canonical bundle,
  by slopes of Higgs subsheaves. For `H = GL_n` acting on its Lie algebra, `L = ω_X`, a vector
  bundle `W` of degree `d` and `α = (d/n)·1`, the α-semistability of 8.1 is that notion restricted
  to locally free sheaves: a Higgs subsheaf and its saturation, a Higgs subbundle, have the same
  rank, and the saturation has degree at least as large (8.1, Checks).
- CountingBundlesAndHallAlgebrasOfCurves §7.3 constructs stable canonical Higgs moduli for
  `GL_r` in coprime degree, a coarse space of a stable locus: the coprime case of 9.2, where
  S-equivalence is isomorphism. TopologicalMirrorSymmetryForHitchinSystems §3.1 constructs the
  `μ_n`-rigidified moduli of stable trace-free Higgs bundles whose determinant is fixed to a line
  bundle of degree `d` prime to `n`, and the quotient stack of stable `PGL_n`-Higgs bundles of class
  `d`. For `n ≥ 2` the first is no moduli space of `(SL_n, 𝔰𝔩_n)`-pairs, since `d ≠ 0` while the
  vector bundle of an `SL_n`-torsor has trivial determinant, and the second is a stack, not a coarse
  space. The stack of 9.2 is not rigidified.

Notions moved down from later roadmaps: none. Every notion here is new to the content tree,
except those listed above as used without restating.

## Exact supplier contracts

### From Mathlib

- Projective space and rays: `Projectivization`, `Projectivization.instTopologicalSpace`,
  `Module.Ray`, `rayOfNeZero`, `LinearMap.GeneralLinearGroup`, `Matrix.ProjGenLinGroup`, and the
  `MulAction` instances of `GL(V)` on both; the `MulAction` instance of `Matrix.ProjGenLinGroup` on
  the projective space of `ι → K` (file `Mathlib/LinearAlgebra/Projectivization/Action.lean`), with
  `Matrix.ProjGenLinGroup.mulActionOfGL` and `Projectivization.PGL.mk_smul_mk`.
- Convexity: `Convex`, `ConvexCone`, `ConvexCone.Salient`, `ConvexCone.closure`, `ProperCone`,
  `convexHull`, `segment`, `intrinsicInterior`, `intrinsicFrontier`, `IsExposed`, `IsExtreme`,
  `Set.exposedPoints`, `Set.extremePoints`.
- Singular values: `Matrix.toEuclideanLin`, `LinearMap.singularValues`,
  `LinearMap.singularValues_antitone`.
- Discrete valuation rings and double cosets: `IsDiscreteValuationRing`, `IsFractionRing`,
  `Irreducible`, `DoubleCoset.doubleCoset`, `Matrix.GeneralLinearGroup.map`, used to state the
  Cartan exponents of 3.2.
- Groups and actions: `Group.Generators`, `Group.Generators.wordLength`,
  `Group.Generators.wordLength_inv`, `Group.Generators.normedGroup`, `ProperlyDiscontinuousSMul`,
  `IsIsometricSMul`, `ProperSpace`.
- The hyperbolic plane: `UpperHalfPlane`, `UpperHalfPlane.cosh_dist`.

### From Tau Ceti

- Matrix decompositions:
  `Matrix.GeneralLinearGroup.existsUnique_pos_antitone_and_eq_unitary_mul_diagonal_mul_unitary`,
  `Matrix.GeneralLinearGroup.mem_doubleCoset_unitarySubgroup_iff_singularValues_eq`,
  `TauCeti.existsUnique_monotone_mem_doubleCoset_diagGL_zpow`, `TauCeti.diagGL`.
- Projective space: `Projectivization.instT2Space`, `Projectivization.instCompactSpace`,
  `Projectivization.mk_eq_mk_iff_of_norm_eq_one`, `Projectivization.linearProjectionDomain`,
  `Projectivization.isOpen_linearProjectionDomain`, `Projectivization.normalizedRep`,
  `Projectivization.continuousOn_normalizedRep`, `Projectivization.instContinuousSMul`,
  `Projectivization.instContinuousSMulPSL`; for `PGL_d`,
  `Matrix.ProjGenLinGroup.instTopologicalSpacePGL`, the `IsTopologicalGroup` instance and, over a
  Hausdorff ring, the `T3Space` instance on `Matrix.ProjGenLinGroup` (file
  `TauCeti/Topology/Algebra/Matrix/GeneralLinearGroup/ProjGenLinGroup.lean`),
  `Matrix.ProjGenLinGroup.isOpenQuotientMap_mk`.
- Metric geometry: `TauCeti.IsGeodesicSpace`, `TauCeti.IsGeodesicSegment`, `TauCeti.IsCATZeroSpace`,
  `TauCeti.instIsCATZeroSpace`.
- Dynamic subgroups: `TauCeti.Cocharacter.parabolic`, `TauCeti.Cocharacter.levi`,
  `TauCeti.Cocharacter.parabolicDefiningHopfIdeal`, `TauCeti.Cocharacter.leviDefiningHopfIdeal`,
  `TauCeti.Cocharacter.parabolic_inf_oppositeCocharacter`,
  `TauCeti.Cocharacter.levi_oppositeCocharacter`,
  `BialgHom.parabolic_powCocharacter`, `BialgHom.levi_powCocharacter`,
  `BialgHom.parabolicDefiningHopfIdeal_powCocharacter`,
  `BialgHom.leviDefiningHopfIdeal_powCocharacter`.
- Torsors under group schemes: `CategoryTheory.Sheaf.Torsor.contractedProductScheme` (the
  contracted product with a scheme affine over the base, represented by a scheme affine over the
  base) and `TauCeti.GroupScheme.pushforwardTorsor` (extension of structure group along a
  homomorphism to an affine group scheme), used in the Conventions and in 7.1.
- Line bundles and degrees: `TauCeti.AlgebraicGeometry.InvertibleSheaf`,
  `TauCeti.AlgebraicGeometry.InvertibleSheaf.eulerDegree`,
  `TauCeti.AlgebraicGeometry.LineBundleClass`,
  `TauCeti.AlgebraicGeometry.LineBundleClass.eulerDegree`,
  `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree`.

### From TauCetiRoadmap.CoarseGeometryOfGroupsDictionary

§1.2 (quasi-isometric embeddings), §1.4 (word length), §2.1 (cobounded, cocompact and
quotient-cocompact actions), §2.2 (metrically proper actions), §3.1 (Gromov hyperbolic spaces, and
the hyperbolic plane Check), §3.2 (the sequential boundary, the extended Gromov product, the
bordification and the action of isometries on it), §3.3 (Rips hyperbolicity implies Gromov
hyperbolicity for geodesic spaces), §4.1 (hyperbolic groups), §4.3 (the boundary of a hyperbolic
group).

### From TauCetiRoadmap.RealSemisimpleLieGroups

Conventions (restricted roots, simple roots, closed chamber), §3.3 (Bruhat decomposition and big
cell), §4.2 (standard parabolic subgroups `Q_{Π′}`), §4.3 (Levi subgroups), §4.4 (flag manifolds
and `dynamicalParabolic`), §5.4 (maximal compact subgroups), §5.5 (vector-valued distance).

### From TauCetiRoadmap.RepresentationTheory.LieGroups

§§7.6–7.7 (complexification of compact groups and its algebraic realization), Layer 9:
`CartanInvolution` (§9.2), `IwasawaData` (§9.4), `kakDecomposition` (§9.5).

### From TauCetiRoadmap.SurfaceGroupCharacterVarieties

§4.2 (`pointwiseTopology` on `Hom(Γ, G)`), §5.1 (real reductive data), §5.3 (Cartan-compatible
realizations).

### From TauCetiRoadmap.ConvexAnalysisAndDuality

§1.1 (`exists_support_of_mem_frontier`).

### From TauCetiRoadmap.CATZeroSpaces

§3.1 (`IsGeodesicallyConvexSet`, and convexity of geodesic lines), §6.1 (convex subsets), §6.3
(the positive definite cone).

### From TauCetiRoadmap.SchemeAndStackFoundations

§1.1 (`qcoh_fpqc_descent`), §1.1a (effective descent of affine morphisms), §1.15 (`IsTorsor`,
`picEquiv`), §1.16 (contracted products and `pushforwardTorsor`), §1.18 (stacks), §1.23
(`IsCategoricalModuliSpace`, `IsCoarseModuliSpace`, `IsUniform`), Layer 3 (curves), §3.3 (degrees
on curves), §3.7 (Picard stacks).

### From TauCetiRoadmap.AutomorphicBundles

§0.4 (`associatedCoefficient`: for a right torsor `P → S` under a flat affine group `G` and a
representation `V` of `G` on a finite locally free module, the finite locally free sheaf `P ×^G V`
of rank `rk V`, with `associatedCoefficient_pullback`, `associatedCoefficient_map`,
`associatedCoefficient_tensor`, `associatedCoefficient_baseChange`, `associatedCoefficient_rank`,
the identification of its total space with the contracted product, and its Check on the frame
torsor of a line bundle), §0.11 (change of structure group and exactness of associated
coefficients).

### From TauCetiRoadmap.ReductiveGroups

§6.1 (reductive groups), §7.3 (parabolic subgroup schemes and Levi decompositions).

### From TauCetiRoadmap.SmoothBundlesConnections

B1.4 (homogeneous spaces `G/H` as smooth manifolds).

## References

- [BCGGO24] S. Bradlow, B. Collier, O. García-Prada, P. Gothen, A. Oliveira, *A general Cayley
  correspondence and higher Teichmüller spaces*, Ann. of Math. 200 (2024), no. 3;
  arXiv:2101.09377v2.
- [BPS19] J. Bochi, R. Potrie, A. Sambarino, *Anosov representations and dominated splittings*,
  J. Eur. Math. Soc. 21 (2019), no. 11, 3343–3414; arXiv:1605.01742v3.
- [BV25] P.-L. Blayac, G. Viaggi, *Divisible convex sets with properly embedded cones*, Publ. Math.
  IHÉS 141 (2025), 99–189; arXiv:2302.07177v1.
- [DGK24] J. Danciger, F. Guéritaud, F. Kassel, *Convex cocompact actions in real projective
  geometry*, arXiv:1704.08711v4.
- [GGKW17] F. Guéritaud, O. Guichard, F. Kassel, A. Wienhard, *Anosov representations and proper
  actions*, Geom. Topol. 21 (2017), 485–584; arXiv:1502.03811v5.
- [GGM09] O. García-Prada, P. B. Gothen, I. Mundet i Riera, *The Hitchin–Kobayashi
  correspondence, Higgs pairs and surface group representations*, arXiv:0909.4487v3.
- [GLW26] O. Guichard, F. Labourie, A. Wienhard, *Positivity and representations of surface
  groups*, Forum Math. Pi 14 (2026), e6; arXiv:2106.14584v4.
- [GW12] O. Guichard, A. Wienhard, *Anosov representations: domains of discontinuity and
  applications*, Invent. Math. (2012); arXiv:1108.0733v2.
- [GWZ20] M. Groechenig, D. Wyss, P. Ziegler, *Mirror symmetry for moduli spaces of Higgs bundles
  via p-adic integration*, Invent. Math. (2020); arXiv:1707.06417v3.
- [Kha26] O. Khalil, *Exponential mixing via additive combinatorics*, J. Amer. Math. Soc. 39 (2026);
  arXiv:2305.00527v3.
- [KLM24] J. Kahn, F. Labourie, S. Mozes, *Surface groups in uniform lattices of some semi-simple
  groups*, Acta Math. 232 (2024); arXiv:1805.10189v4.
- [KLP17] M. Kapovich, B. Leeb, J. Porti, *Anosov subgroups: dynamical and geometric
  characterizations*, arXiv:1703.01647v1.
- [Lab06] F. Labourie, *Anosov flows, surface groups and curves in projective space*, Invent.
  Math. (2006); arXiv:math/0401230v2.
- [Lan14] A. Langer, *Semistable modules over Lie algebroids in positive characteristic*, Doc.
  Math. 19 (2014), 509–540; arXiv:1311.2794v2.
- [LR24] J.-F. Lafont, L. Ruffoni, *Special cubulation of strict hyperbolization*, Invent. Math.
  236 (2024); arXiv:2206.03620v4.
- [LWW26] C. Lutsko, T. Weich, L. L. Wolf, *Polyhedral bounds on the joint spectrum and temperedness
  of locally symmetric spaces*, Duke Math. J. 175 (2026); arXiv:2402.02530v3.
- [S16] O. Schiffmann, *Indecomposable vector bundles and stable Higgs bundles over smooth projective
  curves*, Ann. of Math. 183 (2016); arXiv:1406.3839v2.
- [SS26] N. Sagman, P. Smillie, *Unstable minimal surfaces in symmetric spaces of non-compact
  type*, Ann. of Math. 204 (2026); arXiv:2208.04885v2.
- [Tso26] K. Tsouvalas, *Robust quasi-isometric embeddings inapproximable by Anosov
  representations*, Duke Math. J. 175 (2026); arXiv:2402.09339v4.
- [Yu23] H. Yu, *Comptage des systèmes locaux ℓ-adiques sur une courbe*, Ann. of Math. 197 (2023);
  arXiv:1807.04659v5.

Locators and printed page numbers are to the arXiv versions listed.
