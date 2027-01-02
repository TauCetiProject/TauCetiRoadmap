# Roadmap: smooth principal bundles, connections, and holonomy

**Summary.** A principal bundle with structure group G over a manifold M is a manifold P with a
projection to M and a right action of G that, over small open sets U of M, looks like `U × G` with
G acting by right multiplication. A representation of G on a vector space turns P into an
associated vector bundle, and every finite-rank real or complex vector bundle comes from its frame
bundle. A connection on P carries fibres along paths in M; when its curvature vanishes, this
transport depends only on the homotopy class of the path. This roadmap builds these objects and
develops their theory as far as holonomy and the classification of circle bundles. Bases are
finite-dimensional, Hausdorff, second-countable smooth real manifolds without boundary, and
structure groups are finite-dimensional real Lie groups, Hausdorff and second countable.

Two theorems produce bundles from geometric data. In the free proper quotient theorem, G acts
smoothly, freely and properly on a manifold M of the same kind as the bases. The orbit space, with
its quotient topology, is then a smooth manifold of dimension `dim M − dim G` for which the
projection is a submersion, and M is a smooth principal G-bundle over it. Instances include
`G → G/H` for a closed subgroup H and the Hopf bundle `S³ → S³/Circle = ℂP¹`. Ehresmann's
fibration theorem says that a proper surjective submersion between manifolds of this kind, onto a
connected base, is a locally trivial smooth fibre bundle whose model fibre is the fibre over any
chosen point.

Fix a connection on P over a connected base, and a point p of P over the base point. Transport
around each loop at the base point moves p to `p·g` for some g in G, and these elements form the
holonomy group. It is an immersed Lie subgroup of G, not necessarily closed. The Ambrose–Singer
theorem says that the Lie algebra of its identity component, the restricted holonomy group, is
spanned by the values of the curvature transported to the base point. Up to isomorphism, principal
G-bundles with a flat connection correspond, through holonomy, to homomorphisms from the
fundamental group of M to G up to conjugation.

Circle bundles lead to integral cohomology. The tool is the smooth good cover: every open cover of
a base has a locally finite refinement whose nonempty finite intersections are smoothly
contractible. On such covers Čech cohomology is compared with de Rham and singular cohomology. The
first Chern class `c₁`, defined from the transition functions through the exponential sequence, is
a bijection from isomorphism classes of principal circle bundles over M onto `H²(M;ℤ)`, natural
under pullback. With the orientation and sign conventions fixed in the Conventions, the Hopf bundle
has `⟨c₁,[ℂP¹]⟩ = 1`. Rank-one Chern–Weil theory identifies the real image of `c₁` with the de Rham
class of `F/(2π)`, for F the curvature of a connection. Integral classes see more than curvature:
over the lens space `L(n,1)`, n ≥ 2, the pulled-back Hopf bundle carries a flat connection, yet its
first Chern class has order n.

The roadmap builds on what Tau Ceti already has: principal bundles as a structure on Mathlib's fibre
bundles, smooth fibre bundles, and differential forms with de Rham cohomology. Singular cohomology
comes from the AlgebraicTopology roadmap. In turn, HamiltonianReduction uses the quotients, and
GeometricQuantization uses circle bundles with connection as prequantum bundles. The Yang–Mills
energy, which needs the elliptic theory of bundle-valued forms, is left to SmoothBundlesConnections,
Part II.

Layer 1, starting from transverse fibre products, presents principal bundles by a given total
space, classifies them by cocycles, and proves the quotient and fibration theorems. Layer 2 builds
associated and frame bundles and the Hilbert space of square-integrable sections of a finite-rank
bundle with a fibre metric. Layers 3 and 4 put connections, curvature and gauge transformations on
these bundles. Layer 5 constructs parallel transport, reconstructs connections on vector bundles
from smooth transport, and studies holonomy and flat bundles. The first two sections of Layer 6, on
good covers and Čech comparisons, are independent of Layers 1–5; the rest combines both strands
into the integral theory of circle and torus bundles. Layer 7 fixes the acceptance examples.

## Conventions

Bases are finite-dimensional, Hausdorff, second-countable smooth real manifolds without boundary.
Structure groups are finite-dimensional real Lie groups, Hausdorff and second-countable. Vector
representations are finite-dimensional over ℝ or ℂ. Statements about a chosen base point assume a
connected nonempty base. Compactness is imposed only where stated. Smooth means `ContMDiff … ∞`.
Total spaces of bundles over these bases are Hausdorff; the regular fibres, fibre products and
kernel distributions of B1.0 are stated without a Hausdorff hypothesis on the ambient manifold,
because LieGroupoidsPoisson applies them to non-Hausdorff arrow manifolds.

Use Mathlib's `FiberBundle`, `FiberBundleCore`, `Trivialization`, `Bundle.TotalSpace`,
`VectorBundle` and `ContMDiffVectorBundle`. Principal structure is Tau Ceti's mixin
`TauCeti.PrincipalBundle` on this bundle data: every trivialization of the atlas is
`Bundle.Trivialization.IsEquivariant`. A fibre bundle whose model fibre is a manifold is smooth when
`TauCeti.ContMDiffFiberBundle` holds, and its total space is charted on the type copy
`TauCeti.ManifoldTotalSpace`, identified with `Bundle.TotalSpace` by
`TauCeti.ManifoldTotalSpace.homeomorph`. Build the remaining principal-bundle APIs in Tau Ceti with
these interfaces. A principal bundle has a **right** action, encoded
by `MulAction (MulOpposite G)`. Every atlas trivialization is equivariant on its source, not only
the chosen trivialization at each point. Freeness and transitivity are fibrewise; smooth local
triviality supplies the projection's surjectivity and submersion property. Do not introduce a
second total-space topology. Open restrictions are pullbacks along `Subtype.val`; their chart maps
consume `Bundle.Trivialization.restrictPreimage`.

A principal bundle in the classical form is a manifold `P` with a projection to the base and a
right action of G. It is not a second definition: B1.1's presentation theorem turns such data into
the mixin form on the fibre family `b ↦ π⁻¹(b)`, with the topology of `P` transported to the total
space, and compares the two smooth structures by an equivariant diffeomorphism over the base from
the charted total space `TauCeti.ManifoldTotalSpace` onto `P`.
Bundles that arise with a given total space, namely `G → G/H`, the free proper quotients and the
Hopf bundle (B1.4) and the frame bundles (B2.5), are constructed through that theorem, and
statements about them are stated on `P`.

Use [`GroupLieAlgebra I G`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Geometry/Manifold/GroupLieAlgebra.html#GroupLieAlgebra)
for the structure Lie algebra. Its tangent-space definition and bracket are Mathlib's; the
left-invariant-derivation comparison is a theorem, not a choice of a competing Lie algebra. For `A`
in this Lie algebra, the fundamental vector at `p` is the derivative of `t ↦ p·exp(tA)` at zero.
For a right principal action these fundamental vector fields preserve the Lie bracket. Distinguish
this from the sign for fundamental fields of a left action. Consume Tau Ceti's
`leftInvariantDerivationLieEquivGroupLieAlgebra` in `Geometry/Lie/Tangent/LieEquiv.lean` and the
tangent exponential `mulInvariantExp` in `Geometry/Lie/Exponential/Basic.lean`; its
`lieExp_eq_mulInvariantExp` identifies the derivation-based exponential. The identity-interior
hypothesis holds for the boundaryless groups here.

The connection form satisfies `ω(A#)=A` and `R_g*ω=Ad_(g⁻¹)ω` (Freed, equations (1.9)–(1.10);
Kobayashi–Nomizu I, Ch. II §1). Curvature is `Ω=dω + ½[ω∧ω]`, so `Ω(X,Y)=dω(X,Y)+[ω(X),ω(Y)]`
in the determinant-style wedge normalization of DifferentialGeometry and Mathlib's `extDeriv`,
where `[ω∧ω](X,Y)=[ω(X),ω(Y)]−[ω(Y),ω(X)]=2[ω(X),ω(Y)]` (Freed, equation (1.13)). A change of
local section `s′=s·g` gives `A′=Ad_(g⁻¹)A + g⁻¹dg`. For the associated bundle use
`(p·g,v) ~ (p,ρ(g)v)`. Mathlib's covariant derivative takes its section argument first:
`∇ σ x (X x)` denotes `∇_X σ`. Sections of `P×_G V` correspond to functions `u(pg)=ρ(g)⁻¹u(p)`.
Pin `s_j=s_i g_ij`, so the bundle-core coordinate change from chart i to j is left multiplication
by `g_ij⁻¹`, and changing `s_i` to `s_i h_i` gives `g_ij′=h_i⁻¹g_ijh_j`. The left Maurer–Cartan
form is `θ_g=dL_(g⁻¹)` and satisfies `dθ+½[θ∧θ]=0` in the same normalization (Freed, equation
(1.5)).

The circle is Mathlib's `Circle`, identified explicitly with `ℝ/(2πℤ)` by `t ↦ exp(it)`. Identify
its Lie algebra with ℝ using this parameter, so a real connection has `ω(X)=1` for the fundamental
field X of 1∈ℝ and real curvature `F`, with integral class mapping to `[F/(2π)]`. The associated
complex line bundle uses the circle's dual character `z ↦ z⁻¹` for the prequantum line convention:
its unitary curvature is `-iF`, and its first Chern representative is `F/(2π)`. Here `c₁(P)`
denotes the first Chern class of this associated line. The line associated to the standard
character has the opposite class. Scaling to coefficients `ℝ/ℤ` is `t ↦ t/(2π)`. The circle
Lie-algebra identification with ℝ is `t ↦ t • (mfderiv 𝓘(ℝ,ℝ) (𝓡 1) Circle.exp 0 1)`. Prove this
is a linear equivalence and that its exponential is `t↦exp(it)`; no sign of the chosen
stereographic-coordinate basis is assumed.

Throughout, `ℂP¹` denotes the orbit manifold `S³/Circle` of the Hopf action `(z₁,z₂)·λ=(z₁λ,z₂λ)`
on the unit sphere `S³` of `EuclideanSpace ℂ (Fin 2)`, with the smooth structure of B1.4's free
proper quotient theorem. Its carrier is Tau Ceti's `TauCeti.ComplexProjectiveSpace 1`, which is by
definition `MulAction.orbitRel.Quotient (sphere (0:ℂ) 1) S³` for scalar multiplication by unit
complex numbers. Scalars commute and `sphere (0:ℂ) 1` is the carrier of Mathlib's `Circle`, so
these orbits are the Hopf orbits, and the orbit space of B1.4's theorem for the Hopf action is this
type through the identity on orbits, a homeomorphism of quotient spaces of `S³`. `[z₁:z₂]` denotes
`TauCeti.ComplexProjectiveSpace.mk 1 (z₁,z₂)`, and the Hopf bundle is this orbit projection. B1.4
proves that the quotient smooth structure is the real structure underlying Tau Ceti's
homogeneous-ratio atlas, whose charts `TauCeti.ComplexProjectiveSpace.affineChart 0` and
`TauCeti.ComplexProjectiveSpace.affineChart 1` read `z₂/z₁` on `z₁ ≠ 0` and `z₁/z₂` on `z₂ ≠ 0`,
with inverses the parametrizations `z ↦ [1:z]` and `w ↦ [w:1]`
(`TauCeti.ComplexProjectiveSpace.affineParam 0` and `1`, through `Fin 1 → ℂ ≃ ℂ`). The
`Projectivization` carrier and its comparison with this one (ComplexKahlerGeometry K7.1) are not
used here. Orient `ℂP¹` by the quotient orientation: `ℂ²` carries `dx₁∧dy₁∧dx₂∧dy₂`, `S³` the
boundary orientation of the unit ball (outward normal first), and a frame `(v₁,v₂)` of `T_bℂP¹`
is positive when `(ṽ₁,ṽ₂,X)` is a positive frame of `S³`, for lifts `ṽ_k` of `v_k` at a point over b and the fundamental field `X` of
the action; the lifts are unique modulo X, so the choice does not matter. For the connection
`Im(z̄₁dz₁+z̄₂dz₂)`, require `∫_(ℂP¹)F=2π` in this orientation and `⟨c₁(P),[ℂP¹]⟩=1`; the
dual-character line is O(1). B6.2 computes both values and proves that the parametrization
`z ↦ [1:z]` preserves orientation from `ℂ`. The invariant map `(z₁,z₂) ↦ (2z̄₁z₂, |z₁|²−|z₂|²)`
descends, through B1.1, to an orientation-preserving diffeomorphism of `ℂP¹` with the unit sphere
`S² ⊂ ℝ³` (outward normal first); a Check that speaks of the unit `S²` uses this identification.

On the two-torus use angular coordinates `x,y ∈ ℝ/(2πℤ)`, oriented by `dx∧dy`. Thus the
periods of `a dx+b dy` are `(2πa,2πb)`: the coefficient lattice of gauge shifts is `ℤ²`,
whereas the period lattice is `2πℤ²`. The angular coordinate θ on `S¹` has the same period.

Use the alternating Čech coboundary `(δt)_ijk=t_jk−t_ik+t_ij` and total Čech/de Rham differential
`D=δ+(-1)^p d` on Čech degree p. If `g_ij=exp(i φ_ij)`, the integer representative of the
dual-character class is `−(δφ)_ijk/(2π)`; the comparison sends it to `[F/(2π)]` and gives the Hopf
value above (B6.2).

Define holonomy by `τ_γ(p)=p·hol_p(γ)`. Mathlib's fundamental-group multiplication is
`p*q=q.trans p`, so holonomy is a homomorphism and `hol_(p g)=g⁻¹hol_p g`. For the exponential
coefficient Bockstein β and holonomy character `h(γ)=arg hol(γ)/(2π)`, the class convention is
`c₁(P)=β(h)` on flat bundles. Here the singular Bockstein is `β[h]=[d h̃]` for a real lift of a
circle-valued singular cocycle, with the ordinary alternating singular coboundary. For parallel
local sections, crossing from i to j multiplies the fibre coordinate by `g_ij⁻¹`, so the holonomy
around a subdivided loop, with final chart `i_n=i_0` and basepoint `p=s_(i_0)(γ(0))`, is
`g_(i_(n−1)i_n)⁻¹⋯g_(i_0 i_1)⁻¹`, with the last crossing leftmost. For `p·a` conjugate this
expression by `a⁻¹` and `a`. The dual-character line has the inverse transition cocycle, so its
exponential connecting class is `β(h)`; B6.4 proves this dictionary and B7 tests it on lens spaces.

## Layer 1: Principal bundles and descent

### B1.0 Regular fibres, fibre products and kernel distributions of submersions

These three constructions concern smooth maps between finite-dimensional boundaryless real
manifolds, with no Hausdorff hypothesis on the ambient manifolds; the fibre may be empty.

The regular fibre of a smooth map `f : X → N` over `c : N` is the subtype `{x : X // f x = c}` with
its subspace topology, under the hypothesis that `mfderiv f x` is surjective at every point x of the
fibre. It is Tau Ceti's: `TauCeti.exists_regularFiber_smoothEmbedding` gives it a smooth atlas
modelled on `Fin (dim X − dim N) → ℝ` with its self model `𝓘`, for which `Subtype.val` is
`Manifold.IsSmoothEmbedding` with `range (mfderiv … Subtype.val z) = ker (mfderiv … f z)` at every
point, for `C^m` maps with `1 ≤ m` and a value in the interior of the target model, with no
separation hypothesis (Lee, *Introduction to Smooth Manifolds*, 2nd ed., Corollary 5.14 and
Proposition 5.38, in the Hausdorff case). The atlas `TauCeti.regularFiberChartedSpace` uses the
preferred target chart `TauCeti.extChartPartialDiffeomorph` at c, and
`TauCeti.RegularFiber.exists_diffeomorph_apply_eq_self` identifies the atlases of any two target
charts by the identity, while `TauCeti.exists_diffeomorph_regularFiber_regularLevel_apply_eq_self`
compares it with the regular-level atlas for a model-space target. The smooth universal property, a
map into the fibre is smooth iff its composite with the inclusion is, is Mathlib's
`ContMDiff.iff_comp_isImmersion` applied to that embedding. Prove open restriction: for an open
`U ⊆ X` the regular fibre of `f|U` over c is the open subset `U ∩ f⁻¹(c)` of the regular fibre of f,
and the identity between the two atlases is a diffeomorphism, by the same chart independence.

- Open restriction: the regular fibre of `f|U` over c is the open submanifold `U ∩ f⁻¹(c)` of the
  regular fibre of f, by a diffeomorphism that is the identity on points.
- When the fibre is nonempty the surjectivity hypothesis forces `dim N ≤ dim X`, so the
  natural-number subtraction in the dimension is exact.

**Checks.**

- For the coordinate projection `ℝⁿ → ℝᵐ` and any c, the fibre is the affine subspace `ℝⁿ⁻ᵐ`, the
  charts are affine, and the tangent image is the coordinate kernel; a definition giving dimension
  n instead of n − m fails the tangent-kernel statement.
- For `‖·‖² : EuclideanSpace ℝ (Fin (n+1)) → ℝ` over 1, the fibre is the unit sphere and the
  identity to Mathlib's sphere manifold structure is a diffeomorphism.
- For `(x,y) ↦ x² − y²` over 0 the derivative vanishes at the origin, the hypothesis fails there,
  and the fibre (two crossing lines) is not a manifold at the origin; the hypothesis is not
  removable.
- The empty fibre (c outside the range) satisfies the hypothesis vacuously and receives the empty
  manifold of dimension `dim X − dim N`.
- On the line with two origins mapped to ℝ by the obvious map, the fibre over 0 is a two-point
  0-manifold; the construction uses no Hausdorffness.
- For the first-coordinate projection `ℝ² → ℝ` over 0 and `U` the open unit disc, the fibre of
  `f|U` is the open segment `{0} × (−1,1)` of the fibre `{0} × ℝ`; for `U` the disc of radius 1
  about `(2,0)` it is empty while the fibre of f is not, so restriction is not surjective onto the
  fibre of f.

Define the transverse fibre product of smooth maps `f : X → N`, `g : Y → N` as the subtype
`{(x,y) : X × Y // f x = g y}` with its subspace topology, under transversality
`range (mfderiv f x) + range (mfderiv g y) = T_(f x) N` at every pair with `f x = g y`. Over a target
chart φ, the fibre product meets the open set of pairs with `f x, g y ∈ φ.source` in the zero set of
Tau Ceti's local equation `PartialDiffeomorph.fiberProductEquation`, `(x,y) ↦ φ(f x) − φ(g y)`;
transversality is exactly regularity of this equation
(`PartialDiffeomorph.isRegularPoint_fiberProductEquation_iff`), and its kernel has dimension
`dim X + dim Y − dim N` (`PartialDiffeomorph.finrank_ker_mvfderiv_fiberProductEquation`). Give each
such piece the regular-fibre atlas of that equation, with model `Fin (dim X + dim Y − dim N) → ℝ`,
and glue over the target charts: on overlaps the identity is a diffeomorphism, since both atlases
make the inclusion into `X × Y` a smooth embedding. Prove the local universal property before
gluing. Its API consists of the following assertions.

- The inclusion is a smooth embedding, the projections are `ContMDiff`, and the tangent space
  at (x,y) is `ker (mfderiv f x − mfderiv g y)` with dimension `dim X + dim Y − dim N`.
- The structure is independent of the charts and satisfies the smooth universal property.
- Either projection is a submersion when the other map is a submersion; for a submersion f
  the transversality hypothesis holds automatically.

**Checks.**

- For `f = g = id_X` the fibre product is the diagonal, diffeomorphic to X by either projection.
- For f a submersion and g the constant map at m, the fibre product is `f⁻¹(m) × Y`, agreeing with
  the regular-fibre structure on the first factor.
- For the trivial bundle `M × G → M` the fibre product with itself is `M × G × G`, the local model
  of B1.1.
- For `f = g = (x ↦ x²) : ℝ → ℝ` the pair `(0,0)` violates transversality (both derivatives vanish),
  and the fibre product `{x² = y²}` is two crossing lines, not a manifold.

The kernel distribution of a submersion `f : X → N`, the family `x ↦ ker (mfderiv f x)`, is Tau
Ceti's: `Manifold.IsSubmersion.isContMDiffDistribution_ker_mfderiv` makes it a
`TauCeti.IsContMDiffDistribution` of rank `dim X − dim N` whose local frames are the
submersion-coordinate frames of Mathlib's `Manifold.IsSubmersionAt`, and
`Manifold.IsSubmersion.contMDiffVectorBundle_ker_mfderiv` gives the kernel fibres their
`ContMDiffVectorBundle` structure modelled on `Fin (dim X − dim N) → ℝ`, with the subspace topology
of the tangent bundle. Its pullback along a smooth map into X is a smooth vector bundle by
Mathlib's instance `ContMDiffVectorBundle.pullback`. Prove that the pulled-back
submersion-coordinate frames are smooth local frames of that pullback bundle. No Hausdorff
hypothesis is used.

- The pullbacks of the submersion-coordinate frames of the kernel bundle along a smooth map into X
  are smooth local frames of the pullback bundle, over the preimages of their domains.

**Checks.**

- For the coordinate projection `ℝⁿ → ℝᵐ` the kernel is the constant distribution spanned by the
  last `n − m` coordinate fields.
- For the Hopf map `S³ → S²` the kernel is the line spanned by the fundamental field of the circle
  action, the vertical distribution of B1.1.
- For the non-submersion `x ↦ x³` on ℝ the kernel has rank 1 at 0 and rank 0 elsewhere; the
  constant-rank conclusion fails, so the submersion hypothesis is used.
- Pulling the kernel bundle of the coordinate projection `ℝ³ → ℝ` back along the inclusion of the
  unit sphere gives the rank-two bundle with fibre `ker(dx₁) = span(∂₂,∂₃)` at every point of the
  sphere, which is not the tangent bundle of the sphere (they differ at `(0,1,0)`).

*Needs:* Tau Ceti `TauCeti.exists_regularFiber_smoothEmbedding`, `TauCeti.regularFiberChartedSpace`,
`TauCeti.RegularFiber.exists_diffeomorph_apply_eq_self`,
`TauCeti.exists_diffeomorph_regularFiber_regularLevel_apply_eq_self`,
`TauCeti.extChartPartialDiffeomorph`, `PartialDiffeomorph.fiberProductEquation`,
`PartialDiffeomorph.isRegularPoint_fiberProductEquation_iff`,
`PartialDiffeomorph.finrank_ker_mvfderiv_fiberProductEquation`,
`Manifold.IsSubmersion.isContMDiffDistribution_ker_mfderiv`,
`Manifold.IsSubmersion.contMDiffVectorBundle_ker_mfderiv`, `IsContMDiffDistribution`; Mathlib
`ContMDiff.iff_comp_isImmersion`, `Manifold.IsSubmersionAt`, `Manifold.IsSmoothEmbedding`,
`ContMDiffVectorBundle.pullback`.

### B1.1 Principal structure, descent and the fibre product

Principal bundles, their smooth atlas, division and descent are Tau Ceti's, and this subsection
consumes them (Kolář–Michor–Slovák §10.2; Kobayashi–Nomizu I, Ch. I §5). A principal G-bundle is
`TauCeti.PrincipalBundle G P` on a Mathlib `FiberBundle G P` whose fibres carry
`MulAction Gᵐᵒᵖ`: every atlas trivialization is `Bundle.Trivialization.IsEquivariant`, so coordinate
changes are left multiplications (`Bundle.Trivialization.coordChange_eq_mul`), each fibre is a
G-torsor, and `TauCeti.PrincipalBundle.division` is the unique g with `p·g=q`. A fibre bundle with a
manifold F as model fibre is smooth when `TauCeti.ContMDiffFiberBundle` holds; its total space is
then a smooth manifold modelled on `IB.prod IF` on the type copy `TauCeti.ManifoldTotalSpace F E`
(`TauCeti.ManifoldTotalSpace.isManifold`), identified with `Bundle.TotalSpace` by
`TauCeti.ManifoldTotalSpace.homeomorph`, so no second topology is installed and Mathlib's
fibre-bundle chart instance, whose model contains G itself, is not competed with. For a principal
bundle, smoothness reduces to the G-valued transition functions
(`TauCeti.PrincipalBundle.contMDiffFiberBundle_iff`). Consume, on the charted total space: the
projection is a submersion (`TauCeti.ManifoldTotalSpace.isSubmersion_proj`); the action and the
division map are smooth for families over a varying base point (`ContMDiff.totalSpaceMk_smul`,
`ContMDiff.division`); a smooth local section gives a smooth equivariant trivialization
(`TauCeti.PrincipalBundle.trivializationOfSection`,
`TauCeti.PrincipalBundle.contMDiffOn_trivializationOfSection`); a map from the base is smooth iff
its composite with the projection is, and a smooth map constant on the fibres descends uniquely
(`TauCeti.ManifoldTotalSpace.contMDiff_comp_proj_iff`,
`TauCeti.ManifoldTotalSpace.existsUnique_contMDiff_comp_proj_eq`), which applies to invariant maps
because each fibre is one orbit; `ker(dπ_p)=range(d(g↦p·g)_1)`, with injective orbit derivative and
vertical rank `dim G` (`TauCeti.PrincipalBundle.ker_mfderiv_proj_eq_range_mfderiv_totalSpaceMk_smul_one`,
`TauCeti.PrincipalBundle.mfderiv_totalSpaceMk_smul_injective`,
`TauCeti.PrincipalBundle.finrank_ker_mfderiv_proj`), so the vertical distribution is B1.0's kernel
distribution of the projection; and a smooth fibrewise equivariant equivalence of principal bundles
over one base is a diffeomorphism of charted total spaces
(`TauCeti.PrincipalBundle.diffeomorphOfEquivariant`), so isomorphisms compose and invert by the
`Diffeomorph` API.

Construct `P×_M P` as B1.0's fibre product of the projection with itself; identify its inherited
topology and charts with the principal local model `M×G×G`. Division is smooth on this manifold,
by `ContMDiff.division` applied to its two projections, not a function on unrelated pairs. Prove
that bundle isomorphisms restrict to open subsets of the base, as maps of the pullbacks along
`Subtype.val`, compatibly with composition and inverse, and that an isomorphism is determined by its
values on one local section over each member of an open cover.

Prove the presentation theorem for a given total space. The data are a smooth manifold `P`, a
smooth map `π : P → M`, a smooth right action of G on `P` that preserves each fibre of π, and a
cover of M by open sets U with diffeomorphisms `π⁻¹(U) ≃ U × G` over U that intertwine the action
with right multiplication on the second factor (Kobayashi–Nomizu I, Ch. I §5). Put `P_b = π⁻¹(b)`
with its subspace topology, and give `Bundle.TotalSpace G P_•` the topology of `P` transported
along the bijection `⟨b,p⟩ ↦ p`; this is its only topology. Prove that the given trivializations
generate a `FiberBundle G P_•` atlas, that the restricted action makes it a
`TauCeti.PrincipalBundle` satisfying `TauCeti.ContMDiffFiberBundle`, and that the map
`x ↦ ((TauCeti.ManifoldTotalSpace.homeomorph G P_•).symm x).2`, read in `P`, is a G-equivariant
diffeomorphism from `TauCeti.ManifoldTotalSpace G P_•` onto `P` carrying the bundle projection to π.
Its two sides have different models, `IB.prod IG` and the model of `P`. Transport along this
diffeomorphism gives the division map, the fibre product, descent and the vertical distribution on
`P` itself: a map from M to a smooth manifold is smooth iff its composite with π is, and an
invariant smooth map on `P` descends uniquely to a smooth map on M. Groupoid actions and
Hamiltonian reduction consume these on their given total spaces.

Conversely, a surjective submersion `π : P → M` from a boundaryless Hausdorff manifold, with a
smooth free right action of G whose orbits are exactly the fibres, has such trivializations, the
maps `Φ(x,g) = s(x)·g` for smooth local sections s of π, and is therefore a principal bundle
(Kolář–Michor–Slovák, Lemma 10.3, whose proof asserts without argument that the tangent map of Φ
is invertible). Prove that invertibility in three steps. First, the orbit map `o_p : g ↦ p·g` has
injective derivative at 1. The left action `g • q = q·g⁻¹` has orbit map `o_p` composed with
inversion of G, so the same kernel at 1; for A in that kernel, `t ↦ exp(tA) • p` is an integral
curve of the fundamental vector field `TauCeti.fundamentalVectorField` of A
(`TauCeti.isMIntegralCurve_mulInvariantExp_smul_smul`) through a zero of that field, hence constant
by Mathlib's `isMIntegralCurve_eq_of_contMDiff`, so `exp(tA)` fixes p, freeness gives `exp(tA)=1`
for all t, and `A=0`. Since `o_p(gh)=o_p(g)·h`, the derivative is injective at every point.
Second, `o_p` is a bijective immersion onto the regular fibre `π⁻¹(π p)` of B1.0, of dimension
`dim P − dim M`. As G
is second countable it is a countable union of compact sets that `o_p` embeds; if
`dim G < dim P − dim M` their images are closed with empty interior, which the Baire category
theorem (`BaireSpace.of_t2Space_locallyCompactSpace`) excludes in the locally compact Hausdorff
fibre. So the dimensions agree and `o_p` is a diffeomorphism onto the fibre. Third, `dπ ∘ dΦ` at
`(x,g)` is the projection onto `T_x U`, and on `T_g G` the map dΦ is `d(o_(s x))_g`, an isomorphism
onto `ker dπ`; so dΦ is invertible, and the bijection Φ is a diffeomorphism onto `π⁻¹(U)`.

- For points p,q in a common fibre, division is smooth on the manifold `P×_M P`, whose charts are
  those of the local model `M×G×G`, and is the unique g with `p·g=q`.
- Bundle isomorphisms restrict to open subsets of the base compatibly with composition and
  inverse, and are determined by their values on local sections over an open cover.
- A manifold `P` with a projection, a fibre-preserving smooth right action and equivariant local
  product diffeomorphisms presents a principal bundle on its fibre family, by an equivariant
  diffeomorphism of the charted total space onto `P` over the base; a surjective submersion with a
  smooth free right action whose orbits are the fibres is one.
- On a presented bundle, maps from the base are smooth iff their composites with π are, and
  invariant smooth maps on `P` descend uniquely to the base.

**Checks.**

- On the trivial bundle `M × G`, `δ((x,g),(x,h)) = g⁻¹h`; the other order of multiplication would
  give `h g⁻¹`, which fails `p·δ(p,q) = q` for non-abelian G.
- On the Hopf bundle `S³ → ℂP¹` with action `(z₁,z₂)·λ`, `δ(p, pλ) = λ`, and `|z₁|²` descends to
  the smooth function `[z₁:z₂] ↦ |z₁|²/(|z₁|²+|z₂|²)` on `ℂP¹`; the non-invariant function
  `Re z₁` does not descend.
- `ker dπ_p` has dimension `dim G`, and for G finite (a covering) the vertical distribution is zero.
- For a non-free action (the trivial action of a nontrivial G on M) the division map is not
  defined: the fibrewise torsor axiom excludes it.
- For `P = M × G` with the first projection and the action `(x,h)·g = (x,hg)`, the fibre over x is
  `{x} × G`, the presented bundle is isomorphic to the trivial bundle, and the comparison
  diffeomorphism is `⟨x,(x,h)⟩ ↦ (x,h)`.
- The squaring map `S¹ → S¹` with `ℤ/2` acting by `z ↦ −z` is a surjective submersion with a free
  action whose orbits are its fibres; it presents the nontrivial principal `ℤ/2`-bundle over `S¹`.
- For nontrivial G acting on the last factor of `M × G × G`, the action is free and preserves the
  fibres of the first projection, but each fibre `G × G` is more than one orbit, so the hypothesis
  that orbits are exactly the fibres cannot be dropped.
- The additive group ℝ with the discrete topology, a 0-dimensional Lie group that is not second
  countable, acts on `ℝ²` by `(x,y)·g = (x,y+g)` freely, with orbits the fibres `{x} × ℝ` of the
  surjective submersion `(x,y) ↦ x`; but `Φ(x,g) = (x,g)` from `ℝ × ℝ_discrete` has rank 1 < 2 and
  the fibre ℝ is connected while G is discrete, so the converse fails. The second countability of
  structure groups in the Conventions excludes this action.
- For `π(x) = x³` on ℝ and G trivial, the action is free, its orbits are the fibres and π is a
  bijection, but `dπ(0) = 0` and the inverse `y ↦ ∛y` is not smooth at 0, so π is not a principal
  bundle (a principal bundle for the trivial group is a diffeomorphism); the submersion hypothesis
  is used.

*Needs:* Mathlib `FiberBundle`, `Trivialization`, `Manifold.IsSubmersionAt`,
`isMIntegralCurve_eq_of_contMDiff`, `BaireSpace.of_t2Space_locallyCompactSpace`; Tau Ceti
`TauCeti.PrincipalBundle`, `TauCeti.ContMDiffFiberBundle`, `TauCeti.ManifoldTotalSpace`,
`TauCeti.ManifoldTotalSpace.homeomorph`, `TauCeti.ManifoldTotalSpace.isSubmersion_proj`,
`ContMDiff.division`, `TauCeti.PrincipalBundle.trivializationOfSection`,
`TauCeti.ManifoldTotalSpace.existsUnique_contMDiff_comp_proj_eq`,
`TauCeti.PrincipalBundle.ker_mfderiv_proj_eq_range_mfderiv_totalSpaceMk_smul_one`,
`TauCeti.PrincipalBundle.diffeomorphOfEquivariant`, `TauCeti.fundamentalVectorField`,
`TauCeti.isMIntegralCurve_mulInvariantExp_smul_smul`, `mulInvariantExp`; B1.0.

### B1.2 Trivial bundles, restrictions, pullbacks and products

Trivial bundles and pullbacks are Tau Ceti's: the instances `TauCeti.PrincipalBundle.trivial` and
`TauCeti.ContMDiffFiberBundle.trivial` make `Bundle.Trivial M G` with right multiplication a smooth
principal bundle, `TauCeti.PrincipalBundle.pullback` and `TauCeti.ContMDiffFiberBundle.pullback`
make the pullback along a continuous, respectively smooth, map a principal, respectively smooth,
bundle, and `TauCeti.ManifoldTotalSpace.contMDiff_pullback_iff` characterizes smooth maps into the
pullback. Restriction to an open set is the pullback along `Subtype.val`. Construct products over a
common base, the universal property of the pullback for equivariant maps, and the coherent
identity/composition comparisons. Convert a left principal action to a right action by
`p·g=g⁻¹p`; prove the infinitesimal generator changes sign (Kolář–Michor–Slovák §§10.2, 10.6,
pp. 87, 89–90).

- Restriction to an open U is the pullback along its inclusion; the projection and action commute
  with the map of total spaces.
- For smooth `f:N→M`, equivariant maps to P covering f factor uniquely and smoothly through `f*P`;
  pullback along the identity and along a composite give coherent bundle isomorphisms.
- The fibre product of a principal G-bundle and a principal H-bundle over M is principal for
  `G×H`, with the componentwise action and projection universal property.
- Converting a left action to the displayed right action preserves freeness and transitivity and
  negates the derivative of `t ↦ exp(tA)·p`.

**Checks.**

- The pullback along the identity is the identity bundle, and the pullback of a trivial bundle is
  trivial.
- The restriction of `M × G` to an open U is `U × G` through `Subtype.val`.
- For G acting on itself by left translation, the converted right action is `p·g = g⁻¹p`, and the
  fundamental field of A is the negative of the right-invariant field of A; forgetting the sign
  would make the fundamental fields anti-preserve the bracket.
- For `S₃` acting on itself on the left, set `g=(12)` and `h=(23)`, composing right to left. The
  rule `p·g = g • p` without the inverse gives `(p·g)·h = hg • p = (1 3 2) • p` but
  `p·(gh) = gh • p = (1 2 3) • p`, so it is not a right action; with `p·g = g⁻¹ • p` both sides
  are `(gh)⁻¹ • p = (1 3 2) • p`.

*Needs:* B1.1; Tau Ceti `TauCeti.PrincipalBundle.trivial`, `TauCeti.PrincipalBundle.pullback`,
`TauCeti.ContMDiffFiberBundle.trivial`, `TauCeti.ContMDiffFiberBundle.pullback`,
`TauCeti.ManifoldTotalSpace.contMDiff_pullback_iff`.

### B1.3 Cocycles and nonabelian Čech H¹

Gluing is Tau Ceti's. For a cocycle `c` on an open cover with `c j k * c i j = c i k`,
`TauCeti.fiberBundleCoreOfGroupCocycle` glues the bundle whose chart change from i to j is left
multiplication by `c i j`, `TauCeti.principalBundle_fiberBundleCoreOfGroupCocycle` makes it
principal for right multiplication, `TauCeti.contMDiffFiberBundle_fiberBundleCoreOfGroupCocycle`
makes it smooth for smooth `c`, and `TauCeti.diffeomorphOfCohomologous` (over
`TauCeti.homeomorphOfCohomologous`) identifies the bundles of cohomologous cocycles
`c′ i j = (h j)⁻¹ * c i j * h i`. In the conventions above `c i j = g_ji = g_ij⁻¹`, the local
sections of the charts satisfy `s_j = s_i g_ij`, and the cohomologous cocycle reads `h_i⁻¹g_ijh_j`
(Kolář–Michor–Slovák §10.2 and Corollary 10.8). Prove the classification up to equivariant
isomorphism: every principal bundle is isomorphic to the bundle glued from its transition cocycle in
any atlas of local sections, every isomorphism is locally a change of sections by a smooth
0-cochain, and the class is independent of cover refinement. Define nonabelian Čech H¹ as the pointed set of these cocycle classes, with its
refinement maps.

- Every principal bundle is isomorphic to the bundle glued from its transition cocycle, whose charts
  have that cocycle.
- Changing sections by a smooth 0-cochain gives an isomorphic bundle; every isomorphism is locally
  such a change, so nonabelian Čech H¹ classifies bundles.
- Identity and composite refinements preserve the cocycle class and the reconstructed bundle.

**Checks.**

- The constant cocycle 1 gives the trivial bundle, the base point of the pointed set.
- For the Hopf bundle with sections `s₀([1:z]) = (1,z)/√(1+|z|²)` and
  `s₁([w:1]) = (w,1)/√(1+|w|²)`, the pinned convention `s₁ = s₀ g₀₁` gives `g₀₁([1:z]) = z̄/|z|`;
  the opposite convention `s₀ = s₁ g₀₁` would give `z/|z|`.
- On the two-arc cover of `S¹`, the `ℤ/2` cocycle equal to 1 on one component of the overlap and
  −1 on the other gives the connected double cover, not the trivial one; it is not a coboundary.
- Changing `s_i` to `s_i h_i` replaces `g_ij` by `h_i⁻¹ g_ij h_j`; the formula `h_i g_ij h_j⁻¹`
  corresponds to `s_i h_i⁻¹` and is excluded by `s_j = s_i g_ij`.

*Needs:* B1.1, B1.2; Tau Ceti `TauCeti.fiberBundleCoreOfGroupCocycle`,
`TauCeti.principalBundle_fiberBundleCoreOfGroupCocycle`,
`TauCeti.contMDiffFiberBundle_fiberBundleCoreOfGroupCocycle`, `TauCeti.diffeomorphOfCohomologous`.

### B1.4 Slices, quotients and homogeneous spaces

For a smooth action of a compact Lie group H on M and a smooth positive-definite auxiliary
metric h, construct its average `h̄_x(v,w)=∫_H h_(a·x)(d(a·)_x v,d(a·)_x w) dμ_H(a)`, where
μ_H is Haar probability measure. Prove smoothness by differentiating the chartwise integral over
the compact parameter H, positivity for nonzero v, and H-invariance by right invariance of μ_H.
At an H-fixed point x, use the exponential of h̄ to give an H-equivariant diffeomorphism from a
small invariant ball in `T_x M` onto an invariant neighbourhood of x; its derivative at zero is
the identity. These averaging and equivariant-chart constructions are targets here
(Meinrenken, proof of Theorem 1.23, p. 11).

Prove the free proper quotient theorem first by transverse local charts and properness
(Meinrenken, proof of Theorem 1.21, pp. 10–11; Lee, *Introduction to Smooth Manifolds*, 2nd ed.,
Theorem 21.10). For a general proper smooth G-action, prove that its stabilizer `H=G_x` is compact.
Apply the preceding H-averaging, take the H-invariant orthogonal complement V of the orbit tangent,
and shrink the equivariant chart on V to a ball B. Construct `G×_H B` using local principal charts
of `G→G/H`, and prove that `[g,v] ↦ g·exp_x(v)` is a diffeomorphism onto a G-invariant open
neighbourhood of the orbit, using properness for injectivity after shrinking. This is the slice
and orbit tubular-neighbourhood theorem (Meinrenken, Theorem 1.25 and proof, p. 12).
Free proper actions give smooth
quotient manifolds with surjective submersion projection and a principal bundle (Meinrenken,
Theorem 1.21); the principal structure is B1.1's presentation of the given manifold M with its
orbit projection, for the right action `x·g = g⁻¹ • x` of B1.2's conversion, since the headline's
action is a left `MulAction G M`. The headline `exists_freeProperQuotient_isSubmersion` quantifies
over arbitrary finite-dimensional boundaryless real models for M and G, with both manifolds
Hausdorff and second countable, a smooth action, `ProperSMul G M`, and freeness
`∀ g x, g • x = x → g = 1`. It asserts existence of a `ChartedSpace` on
`MulAction.orbitRel.Quotient G M`, retaining its quotient topology, modelled on
`Fin (dim M - dim G) → ℝ`, making it a smooth manifold and `Quotient.mk''` a
`Manifold.IsSubmersion`; surjectivity is intrinsic to the quotient map. The source may be empty.
The headline `exists_principalBundle_orbitFiber` states the principal bundle under the same
hypotheses. Its fibre over an orbit q is `orbitFiber G M q`, the orbit q itself as a subspace of M,
with the right action `orbitFiber.rightAction`, `x·g = g⁻¹ • x`. For some smooth atlas on the orbit
space of that model and quotient topology, these fibres carry a `FiberBundle G` structure that is a
`TauCeti.PrincipalBundle` satisfying `TauCeti.ContMDiffFiberBundle`, and
`TauCeti.ManifoldTotalSpace G (orbitFiber G M)` is diffeomorphic to M by `⟨q,x⟩ ↦ x`. That
diffeomorphism forces the total-space topology to be that of M and carries the bundle action to
`x ↦ g⁻¹ • x`.

The Hopf bundle is the instance of `exists_principalBundle_orbitFiber` for `G = Circle` and the
left action `λ • z = λ⁻¹z` on `S³`, whose conversion `z·λ = (λ⁻¹)⁻¹z = λz` is the Hopf action of
the Conventions; Mathlib's scalar action `λ • z = λz` converts instead to the inverse action
`z·λ = λ̄z` (`Circle.coe_inv_eq_conj`). Its orbit space is `TauCeti.ComplexProjectiveSpace 1`
through the identity on orbits. Prove that the quotient smooth structure on it is the real
structure underlying Tau Ceti's homogeneous-ratio atlas: the charted space
`TauCeti.ComplexProjectiveSpace.instChartedSpace` with the real model `𝓘(ℝ, Fin 1 → ℂ)`, a smooth
manifold by `IsManifold.restrictScalars_of_ne_zero` applied to
`TauCeti.ComplexProjectiveSpace.instIsManifold`, whose transitions are holomorphic
(`TauCeti.ComplexProjectiveSpace.contDiffOn_affineChart_transition`). The orbit projection is a
submersion for this structure, so the identity of `ℂP¹` is a diffeomorphism between the two
structures by the uniqueness clause of Meinrenken, Theorem 1.21, p. 10: a map out of either
structure is smooth exactly when its composite with the surjective submersion is. For the
submersion, on `S³ ∩ {z₁ ≠ 0}` the composite of the projection with
`TauCeti.ComplexProjectiveSpace.affineChart 0` is `(z₁,z₂) ↦ z₂/z₁`, which is smooth and has the
smooth section `z ↦ (1,z)/√(1+|z|²)`, the representative of
`TauCeti.ComplexProjectiveSpace.affineParam 0 z`; so its derivative is onto along that section, and
at every point of `S³ ∩ {z₁ ≠ 0}` because the composite is invariant under the circle action, which
carries the section through every orbit. The chart `TauCeti.ComplexProjectiveSpace.affineChart 1`
on `z₂ ≠ 0` is the same with the coordinates exchanged.

For proper locally free actions with finite stabilizers, construct transverse slices
with finite isotropy actions and equivariant quotient-chart transitions. HamiltonianReduction owns
gluing symplectic forms and its orbifold reduction theorem on these charts. Prove properness of the
right action on any principal bundle over these bases: `(p,g) ↦ (p,pg)` is a homeomorphism onto
`P ×_M P`, which is closed in `P × P` because M is Hausdorff. For a closed Lie subgroup H≤G,
consume LieGroups' closed-subgroup structure and apply the quotient theorems to the free proper left
action `h • g = g h⁻¹` of H on G, whose orbits are the cosets gH, to construct G/H; prove G→G/H is a
principal H-bundle for the right action `g·h = gh`, which is B1.2's conversion of that left action,
presented by the total space G through B1.1, and its tangent quotient description
(Kolář–Michor–Slovák §10.5, Theorem; Lee, Theorem 21.17). Reuse Tau Ceti's smooth quotient
construction for discrete actions (`Geometry/Manifold/Instances/Quotient.lean`) in that
specialization.

As a corollary, characterize principal bundles given by their total space. Let a left
`MulAction G P` satisfy the hypotheses of `exists_freeProperQuotient_isSubmersion` (smooth, free,
proper, with P for its M), give the orbit space `P/G` an atlas from that theorem, for which
`q = Quotient.mk''` is a submersion, and let `π : P → M` be a map to a base. Prove that these are
equivalent: (a) P, with π and the right action `p·g = g⁻¹ • p` of B1.2's conversion, is a principal
G-bundle in the classical form, that is, it carries the data of B1.1's presentation theorem: the
action preserves each fibre of π, and M is covered by open sets U with diffeomorphisms
`π⁻¹(U) ≃ U × G` over U intertwining it with right multiplication; (b) some diffeomorphism
`φ : P/G → M`, unique as q is onto, has `φ ∘ q = π`; (c) π is a surjective submersion whose fibres
are exactly the orbits. That π is smooth and constant on orbits is part of each condition, not a
hypothesis. (b) gives (a): the quotient theorem presents q through B1.1, by local products
`q⁻¹(V) ≃ V × G` from B1.1's converse; as `π⁻¹(φ(V)) = q⁻¹(V)`, composing with `φ × id_G` gives
those of π. (a) gives (c): π is locally `U × G → U`, with fibre `{x} × G`, one orbit. (c) gives
(b): π and q are presented by B1.1's converse with the same fibres, so by B1.1's descent each
descends along the other to a smooth map, and the two are inverse. Every principal bundle given by
its total space is covered, since (a) forces the hypotheses for `g • p = p·g⁻¹`: its fibres are
torsors, the preceding paragraph's argument makes the action proper, and P is Hausdorff, second
countable and boundaryless, being locally `U × G` over a base.

- Compact-group averaging preserves smoothness and positive definiteness and produces an invariant
  metric; it fixes invariant metrics when Haar measure has total mass one.
- The equivariant exponential chart fixes the origin and has identity derivative there.
- The slice model maps `[g,v]` to `g·exp_x(v)` and identifies the zero section with the orbit;
  in the free case its quotient charts make the projection a submersion.
- For the Hopf action, the quotient smooth structure on `TauCeti.ComplexProjectiveSpace 1` is the
  real structure underlying Tau Ceti's homogeneous-ratio atlas: the identity is a diffeomorphism
  between them.
- Under the quotient theorem's hypotheses, P with π is a principal bundle for `p·g = g⁻¹ • p` iff a
  diffeomorphism of the orbit manifold onto the base carries the orbit projection to π, iff π is a
  surjective submersion with the orbits as fibres; every principal bundle meets these hypotheses.

**Checks.**

- For the coordinate-swapping action of `ℤ/2` on `ℝ²`, `h=diag(1,4)` is positive but
  not invariant; its Haar average is `(diag(1,4)+diag(4,1))/2=diag(5/2,5/2)`, fixed by the swap.
- For the trivial group acting on M, the quotient is M, the projection is the identity and
  its dimension is `dim M - 0 = dim M`; for translations of ℤ on ℝ, the quotient is `ℝ/ℤ`
  with dimension `1 - 0 = 1` and a locally invertible projection.
- For an empty source of model dimension 0 and G of dimension 1, the orbit space is empty;
  natural subtraction gives `0 - 1 = 0`, and its atlas and submersion conditions are vacuous.
- For the trivial H-action the average equals h because `μ_H(H)=1`; replacing Haar probability
  by twice that measure gives `2h` and fails this normalization.
- For H trivial, the local exponential chart has derivative the identity; for the zero-dimensional
  tangent space its ball and chart both consist of one point.
- ℤ acting on ℝ by translation is free and proper; the quotient is `S¹` and `ℝ → S¹` is a principal
  ℤ-bundle. With the right action `x·n = x − n` of the conversion, the orbit fibre over the class
  of 0 is ℤ and `0·1 = −1`; the unconverted rule `x·n = x + n` is also a right action here because ℤ
  is abelian, so the conversion is tested on the non-abelian case of B1.2.
- The irrational linear flow of ℝ on `T²` is free but not proper; its orbit space is not Hausdorff,
  so properness cannot be dropped.
- The Hopf action of `Circle` on `S³` is free and proper with quotient `ℂP¹`; for `ℤ/n ⊂ Circle`
  the quotient is Tau Ceti's `LensSpace n ![1,1]`, and the quotient atlas agrees with the discrete
  quotient construction.
- Mathlib's scalar action `λ • z = λz` of `Circle` on `S³` converts to `z·λ = λ̄z`. Its
  fundamental field of `1 ∈ ℝ` at `(1,0)` is `−∂_(y₁)`, on which `Im(z̄₁dz₁+z̄₂dz₂)` is `−1`, so
  the Hopf form fails the reproduction `ω(X_1) = 1` of B3.1, and the quotient orientation of the
  Conventions would make `z ↦ [1:z]` reverse orientation. The left action `λ • z = λ⁻¹z` converts
  to `z·λ = λz`, whose field `iz` is `∂_(y₁)` at `(1,0)`, where the form is `1`. The converted
  scalar action is the dual of the Hopf bundle: against the orientation in which `z ↦ [1:z]`
  preserves orientation it has `⟨c₁,[ℂP¹]⟩ = −1`.
- At `[1:0]` the section `z ↦ (1,z)/√(1+|z|²)` sends `∂_u, ∂_v` (`z = u + iv`) to `∂_(x₂), ∂_(y₂)`
  at `(1,0)`, and the derivative of `z₂/z₁` sends these to `1` and `i`, so the composite is the
  identity of `ℂ`, as the submersion argument needs; the unnormalized `z ↦ (1,z)` leaves `S³` for
  `z ≠ 0`. The transition of the two charts is `z ↦ 1/z` on `z ≠ 0`: the point `[1:z]` has
  homogeneous coordinates `(1,z)`, and the chart on `z₂ ≠ 0` reads the ratio `1/z` of its first
  coordinate to its second; a chart on `z₂ ≠ 0` reading `z₂/z₁` instead would be undefined at
  `[0:1]`, which its domain contains.
- The weighted action `λ·(z₁,z₂) = (λz₁, λ²z₂)` on `S³` is proper and locally free with stabilizer
  `ℤ/2` on the circle `z₁ = 0`; the slice there has a nontrivial finite isotropy action.
- `SO(3)/SO(2) ≅ S²` with `SO(3) → S²` the principal `SO(2)`-bundle of oriented orthonormal frames.
- For `G = SO(3)`, `H = SO(2)` the rotations fixing `e₃` and `π(g) = ge₃` onto `S² ⊂ ℝ³`, π is
  onto, `dπ_g(gX) = gXe₃` fills `T_(ge₃)S²` for skew X, and its fibres are the orbits gH of
  `h • g = gh⁻¹`, not the cosets Hg (`hge₃ = ge₃` for h ≠ 1 only if `ge₃ = ±e₃`); so condition (c)
  of the characterization gives the diffeomorphism `gH ↦ ge₃` and, for `g·h = gh`, the preceding
  Check's bundle.
- For the Hopf action and `π = TauCeti.ComplexProjectiveSpace.mk 1` onto `ℂP¹` with its
  homogeneous-ratio structure, condition (c) holds (the submersion argument above), and φ is the
  identity on orbits. Over `z₁ ≠ 0` the local product `(z₁,z₂) ↦ ([z₁:z₂], z₁/|z₁|)`, inverse to
  `([1:z],λ) ↦ λ(1,z)/√(1+|z|²)`, carries `z·λ = λz` to right multiplication by λ, but Mathlib's
  scalar action, converted to `z·λ = λ̄z`, to multiplication by `λ̄`.
- Freeness cannot be dropped: `ℤ/2` acting trivially on `S¹` is smooth and proper, q is a
  diffeomorphism for the atlas transported from `S¹`, and `π = id` satisfies (b) and (c), but not
  (a): over each x ∈ U, `U × ℤ/2` has two points and `π⁻¹(U) = U` has one.

*Needs:* B1.1, B1.2; LieGroups Layer 2; Tau Ceti `Geometry/Manifold/Instances/Quotient.lean`,
`TauCeti.PrincipalBundle`, `TauCeti.ContMDiffFiberBundle`, `TauCeti.ManifoldTotalSpace`;
Tau Ceti `TauCeti.nonempty_contMDiffRiemannianMetric` (an auxiliary metric); HopfRinow Layer 1
(its exponential `TauCeti.Manifold.riemannianExp`); for the Hopf quotient, Tau Ceti
`TauCeti.ComplexProjectiveSpace`, `TauCeti.ComplexProjectiveSpace.mk`,
`TauCeti.ComplexProjectiveSpace.affineChart`, `TauCeti.ComplexProjectiveSpace.affineParam`,
`TauCeti.ComplexProjectiveSpace.instIsManifold`,
`TauCeti.ComplexProjectiveSpace.contDiffOn_affineChart_transition`,
`IsManifold.restrictScalars_of_ne_zero` and Mathlib `Circle.coe_inv_eq_conj`;
Mathlib `MeasureTheory.Measure.haarMeasure`, `MeasureTheory.Measure.haarMeasure_self`,
`MeasureTheory.Measure.isHaarMeasure_eq_of_isProbabilityMeasure` and
`hasFDerivAt_integral_of_dominated_of_fderiv_le`. Normalize on the whole compact group; compactness
bounds chartwise derivatives locally, and induction gives smoothness of the averaged metric.
Compact-isotropy averaging and the equivariant-chart comparison are constructed in this subsection.

### B1.5 Ehresmann connections and Ehresmann's fibration theorem

For a smooth surjective submersion `π:P→B` between these manifolds, define an Ehresmann connection
as a distribution H complementary to `ker(mfderiv π)` at every point, with native
`TauCeti.IsContMDiffDistribution` from DifferentialGeometry Layer 4 (Kolář–Michor–Slovák §9.3).
Construct H as the orthogonal complement of B1.0's kernel distribution for an auxiliary metric from
Tau Ceti's `TauCeti.nonempty_contMDiffRiemannianMetric`. Specialize this same construction to smooth fibre bundles. Develop
pullback, restriction and local horizontal lifts; transport exists on its maximal interval and need
not be complete for an arbitrary connection (Kolář–Michor–Slovák, Theorem 9.8 and §9.9). Prove
Ehresmann's fibration theorem: a proper surjective submersion with connected base is a locally
trivial smooth fibre bundle with model fibre `π⁻¹(b₀)` for one fixed b₀ (Kolář–Michor–Slovák,
Lemma 9.2). The headline `exists_contMDiffFiberBundle_of_isProperMap` states it for a proper
surjective submersion `π : P → B` between finite-dimensional boundaryless Hausdorff
second-countable manifolds, with B connected and a chosen `b₀`: for some smooth atlas of dimension
`dim P − dim B` on the model fibre `π⁻¹(b₀)`, the fibre family `b ↦ π⁻¹(b)` with its subspace
topologies carries a `FiberBundle` structure satisfying `TauCeti.ContMDiffFiberBundle`, and its
charted total space `TauCeti.ManifoldTotalSpace` is diffeomorphic to P by `⟨b,p⟩ ↦ p`, which forces
the total-space topology to be that of P. Each fibre carries B1.0's regular-fibre manifold structure, with tangent `ker(dπ)`.
Horizontal lifts over compact inverse images give path-transport diffeomorphisms `π⁻¹(b)≃π⁻¹(b₀)`
for each b, by a chosen piecewise smooth path. Around each b choose a coordinate ball U and
transport along its radial paths to obtain `π⁻¹(U)≃U×π⁻¹(b)`, smoothly in both variables. Compose
with the fixed-fibre comparison to obtain the bundle charts and prove its projection identity and
smooth comparison maps. For disconnected B construct this bundle separately on each connected
component; different components need not have diffeomorphic fibres. IntegrableSystems consumes this
local trivialization.

- The horizontal and vertical projections sum to the identity; pullback and restriction preserve
  that splitting and agree on overlaps.
- A horizontal lift is unique for its initial point on its maximal interval, with local smooth
  dependence on the initial point and path parameters.
- For a proper surjective submersion, local transport gives smooth product charts and
  diffeomorphisms between fibres on each connected component of the base.

**Checks.**

- On the trivial bundle `M × F` the product connection has horizontal lifts constant in the fibre
  coordinate; transport is the identity of F.
- On `ℝ × ℝ → ℝ` the connection with horizontal field `∂_x + y²∂_y` has transport `y ↦ y/(1−xy)`
  from 0 to x, undefined at `x = 1/y`; completeness fails, so the maximal-interval statement is the
  general one.
- The first-coordinate projection `ℝ² ∖ {0} → ℝ` is a non-proper surjective submersion whose fibre
  over 0 is `ℝ ∖ {0}` and over 1 is ℝ; it is not locally trivial, so properness cannot be dropped.
- A proper submersion over the disconnected base `ℝ ⊔ ℝ` with fibre a point over the first copy and
  two points over the second is a fibre bundle over each component with different fibres; this is
  why the headline assumes a connected base.
- Over a one-point base, a compact nonempty P with the constant map is a bundle with model fibre P itself,
  and the comparison `⟨b,p⟩ ↦ p` is the identity of P.

*Needs:* B1.0, B1.1; DifferentialGeometry 4.1; Tau Ceti `IsContMDiffDistribution`,
`TauCeti.nonempty_contMDiffRiemannianMetric`, `TauCeti.ContMDiffFiberBundle`,
`TauCeti.ManifoldTotalSpace`.

### Examples

The trivial bundle `M × G` and the Hopf circle bundle `S³ → ℂP¹`, the orbit projection of the
free proper Hopf action (B1.4) onto the orbit manifold `ℂP¹ = S³/Circle` of the Conventions,
Tau Ceti's `TauCeti.ComplexProjectiveSpace 1`. Its two affine parametrizations `z ↦ [1:z]` and
`w ↦ [w:1]` are Tau Ceti's `TauCeti.ComplexProjectiveSpace.affineParam 0` and `1`: the composites
of the smooth maps `z ↦ (1,z)/√(1+|z|²)` and `w ↦ (w,1)/√(1+|w|²)` into `S³` with the orbit
projection, inverse to the charts `TauCeti.ComplexProjectiveSpace.affineChart 0` and `1` on the
open sets `z₁ ≠ 0` and `z₂ ≠ 0`, which read `z₂/z₁` and `z₁/z₂`, with transition `z ↦ 1/z` on
`z ≠ 0` (`TauCeti.ComplexProjectiveSpace.affineChart_transition`). B1.4's comparison of the
quotient structure with the real structure of these charts makes them diffeomorphisms of `ℂ` onto
those open sets. Prove that the orbit projection is a principal circle bundle with the transition
function `g₀₁([1:z]) = z̄/|z|` of B1.3 in these parametrizations. The frame-bundle example
belongs to B2.

### Dependencies

B1.0 uses Tau Ceti's regular fibres, fibre-product equations and kernel distributions and
Mathlib's immersion and submersion API only. B1.1–B1.3 use B1.0, Mathlib's fibre bundles and Tau
Ceti's principal and smooth fibre bundles, pullbacks and cocycle gluing. B1.4 uses B1.1, B1.2,
LieGroups Layer 2, Tau Ceti's existence of metrics, HopfRinow Layer 1, compact-group
integration and, for the Hopf quotient, Tau Ceti's sphere quotient `TauCeti.ComplexProjectiveSpace`
with its homogeneous-ratio atlas. B1.5 uses B1.0, B1.1, DifferentialGeometry Layer 4 and Tau
Ceti's existence of metrics. Nothing in B1 uses B2–B7.

## Layer 2: Associated bundles, frames and square-integrable sections

### B2.1 Associated bundles and complex structures

Construct `P×_G V` and its smooth local trivializations, section/equivariant-map correspondence,
functoriality and pullback comparisons (Kolář–Michor–Slovák §§10.7, 10.9, 10.11, 10.12).
Construct smooth finite-rank tensor, dual, exterior-power, direct-sum and Hom bundles and prove that
their associated-bundle descriptions agree. Use existing Mathlib constructions for dual and Hom
rather than introduce replacements.

Complex bundles over a real base are real smooth vector bundles with fibrewise complex structure and
complex-linear transition maps; supply the compatible `VectorBundle ℂ` structures without asserting
a complex structure on the base. Mathlib's smooth Hom bundle `ContMDiffVectorBundle.continuousLinearMap`
is linear over the field of the base model, so over a real base it is the bundle of ℝ-linear maps.
For complex bundles E and E′ over a real base, construct the ℂ-linear Hom bundle
`x ↦ (E x →L[ℂ] E′ x)` as the closed real smooth subbundle of that real Hom bundle cut out by
commuting with the fibrewise complex structures, with its compatible `VectorBundle ℂ` structure and
charts the ℂ-linear chart maps. Construct complexification of real bundles and the decomposition
maps needed for complex tangent spaces. For finite-rank real bundles V and D, construct the smooth
complex-linear comparison `(V_ℂ)*⊗_ℂ D_ℂ ≃ (V*⊗_ℝ D)_ℂ`, with complex-linear dual on the left and
real dual on the right. Fix the dual map by `(z⊗ℓ)(w⊗v)=zwℓ(v)` and use the complexified tensor map
for D. On the complex dual define conjugation by `(κξ)(u)=conj(ξ(κu))`. Prove inverse, chart
compatibility, conjugation equivariance, real-inclusion compatibility and naturality under bundle
isomorphisms and base diffeomorphisms.
[ComplexKahlerGeometry K5a](../ComplexKahlerGeometry/README.md#51-pointwise-algebra-densities-bundle-tests-and-distributions-k5a)
applies this generic comparison to its real density line, including its absolute-Jacobian
transition and pushforward laws; B2 does not construct that line. Build Hermitian bundle metrics
with their real metric comparison, positivity, local matrices, dual/tensor and pullback APIs.

- Associated-bundle charts intertwine the representation; sections correspond bijectively to
  equivariant functions, naturally under pullback and representation intertwiners.
- Tensor, dual, exterior-power, direct-sum and Hom bundle charts are the corresponding fibrewise
  operations and agree with their associated-bundle descriptions.
- Complexification commutes with real dual and tensor through the displayed maps; these maps
  preserve real inclusions, commute with conjugation and are natural under bundle isomorphisms.
- Hermitian metrics have positive local matrices, continuous real parts, and compatible dual,
  tensor and pullback metrics.
- The ℂ-linear Hom bundle of complex bundles over a real base is a closed real smooth subbundle of
  the real Hom bundle, of complex rank the product of the complex ranks.

**Checks.**

- The bundle associated to the trivial representation is `M × V`, and a section is a function
  `M → V`; the equivariant-map description gives constant-on-fibres functions `u(pg) = u(p)`.
- For the frame bundle of a vector bundle E with the standard representation, `[f,v] ↦ f(v)` is
  an isomorphism `P ×_G ℝⁿ ≅ E`; with the convention `(p·g,v) ~ (p,ρ(g)⁻¹v)` it would not be well
  defined.
- For `V = D = ℝ` (rank one) the comparison is the identity of ℂ with `(z⊗ℓ)(w⊗v) = zwℓ(v)`; the
  conjugation `κ` is conjugate-linear and involutive, and `κ` composed with the real inclusion is the
  real inclusion.
- For the trivial complex line, the Hermitian metric `h(u,v) = ū v` is conjugate-linear in the
  first slot, as Mathlib's `inner`; its real part is the Euclidean metric of `ℝ²`.
- For the trivial complex line over a point, the real Hom fibre is `M₂(ℝ)`, of real dimension 4,
  while the ℂ-linear Hom fibre consists of the matrices `[[a,−b],[b,a]]`, a copy of ℂ of real
  dimension 2; its invertible elements form the connected set `ℂ∖{0}`, whereas the invertible
  real matrices form `GL₂(ℝ)`, with two components.

*Needs:* B1.1–B1.3; Mathlib `VectorBundle`, `ContMDiffVectorBundle`.

### B2.2 Fibre metrics and the Hilbert space of square-integrable sections

For the analytic section theory work over `[RCLike 𝕜]` (both real Riemannian and complex Hermitian
fibres) with **finite-rank** bundles, with continuous positive-definite fibre products compatible
with the bundle topology. Metrics are explicit data h on fixed topological-module fibres, with
`h.inner x : E x →L⋆[𝕜] E x →L[𝕜] 𝕜`, Hermitian symmetry, positive definiteness and continuous
dependence in charts. Prove the induced norm `sqrt(re(h.inner x v v))` gives the original fibre
topology, and parametrize `L²(E,h,μ)` by h rather than changing ambient fibre instances. Smooth
metrics are used for smooth unitary frames; only continuity is needed for the Hilbert construction.
Products are conjugate-linear in the first slot, as in Mathlib's `inner`. Consume
`IsContinuousRiemannianBundle`/`Bundle.ContinuousRiemannianMetric` in the real case. Over any
`RCLike` field the counterpart of the class `IsContinuousRiemannianBundle` is Tau Ceti's
`TauCeti.ContinuousFiberNorm` (continuity of the fibre norm on the total space, which gives
continuity of the fibre products by polarization), consumed; prove that the metric-specific copy of
the fibres of B2.3, normed by `sqrt(re(h.inner x v v))`, satisfies it. Build the Hermitian
counterpart of the data structure `Bundle.ContinuousRiemannianMetric` and the real-part comparison.
Construct the equivalence of real
continuous fibre-metric data with native `Bundle.ContinuousRiemannianMetric F E`, proving chartwise joint
continuity is equivalent to continuity in its Hom-bundle and positive metric unit balls are von
Neumann bounded in finite dimension. Preserve the given fibre topology.

Fix `[MeasurableSpace M] [BorelSpace M]` and a Borel measure μ. Define a section s to be
a.e.-strongly measurable when its coordinates in every atlas trivialization e are
`AEStronglyMeasurable` for `μ.restrict e.baseSet`; extend coordinates by zero outside that chart.
Prove independence under continuous linear bundle transitions, using a countable atlas, and
equivalence with `AEMeasurable (fun x ↦ (⟨x,s x⟩ : TotalSpace F E))` when the compatible Borel
total-space structure is installed. Define section support as `closure {x | s x ≠ 0}`. The `L²`
carrier consists of these sections with `MemLp (fun x ↦ ‖s x‖_h) 2 μ`, modulo a.e. equality. Prove
global norm a.e. measurability from a countable subatlas, and its equivalence to finite
`∫⁻ x, ‖s x‖ₑ,h^2 ∂μ`; the MemLp formulation retains measurability explicitly. Construct its
vector-space, norm and inner-product structures with `⟪s,t⟫=∫ x,⟪s x,t x⟫∂μ`; prove
well-definedness, Cauchy–Schwarz, completeness and identification with Mathlib's
`MeasureTheory.Lp` in the trivial bundle, using `MeasureTheory.L2.inner_def` for that comparison.
Nicolaescu, Definition 10.2.30 and Proposition 10.2.31, pp. 487–488, give the metric-volume
case; here the arbitrary-Borel-measure extension is constructed by countably many measurable
unitary charts and native `MeasureTheory.Lp` completeness, with no connection or orientation.
Finite-dimensionality of the model fibre F is a hypothesis in the signature of the completeness
theorem, of the Hilbert-space structure and of the trivial-bundle isometry, not only of an ambient
context. Completeness for an arbitrary measure holds in finite rank because each fibre norm is
equivalent, uniformly on compact chart domains, to a norm on the complete model fibre.

Fix the unitary chart model as `EuclideanSpace 𝕜 (Fin n)` with its standard inner product; compare
any original finite-dimensional bundle model by a fixed linear equivalence. Continuous unitary
local frames are Tau Ceti's `Bundle.Trivialization.orthonormalBasis`, the normalized Gram–Schmidt
family of the inverse images of a model basis under a trivialization, defined over its base set and
continuous by `Bundle.Trivialization.continuous_orthonormalBasis`
(`Module.Basis.exists_continuous_local_orthonormalBasis` gives one near every point); apply them to
the metric-specific copy of the fibres. Prove that for a smooth metric and a smooth trivialization
these frames, which are Gram–Schmidt on `Bundle.Trivialization.localFrame`, are smooth. For a
unitary chart, prove the coordinate map is a linear
isometry between the restricted `L²` section space and `Lp (EuclideanSpace 𝕜 (Fin n)) 2 (μ.restrict U)`,
including the inverse. For a general frame assert bounded coordinate equivalence only on a
relatively compact open U whose closure lies in the frame domain; prove uniform bounds for the
metric matrix and its inverse there. Do not assert that arbitrary noncompact frame coordinates give
bounded maps. The trivial-bundle comparison is globally `L²(Bundle.Trivial M F,μ) ≃ₗᵢ[𝕜] Lp F 2 μ`
for its standard product metric.

Under `IsLocallyFiniteMeasure μ`, prove density of compactly supported smooth sections by
localization in relatively compact smooth frames with metric bounds and partitions of unity,
consuming `MeasureTheory.Lp.dense_hasCompactSupport_contDiff` and
`MeasureTheory.MemLp.exists_hasCompactSupport_eLpNorm_sub_le` in the scalar/model-fibre case. The base is the
second-countable finite-dimensional smooth manifold above. The map from smooth compactly supported
sections has zero kernel precisely up to a.e. equality; under `IsOpenPosMeasure μ`, prove it is
injective and `L²` is its Hilbert completion with the integral norm. Without that hypothesis use
the quotient by the zero seminorm before completion. Prove separability using a countable atlas and
the finite-dimensional coefficient Lp separability theorem. The compact smooth-density case is
Nicolaescu, Theorem 10.2.36(a)–(b), p. 490; the locally finite Borel-measure extension uses the
pinned approximation theorems named here.

- A continuous fibre metric induces the original fibre topology and a chart-independent norm;
  in the real case its data are equivalent to the native continuous Riemannian metric.
- Measurability, a.e. equality and the integral inner product are independent of the chosen atlas;
  their quotient is a complete Hilbert space in finite rank for any Borel measure.
- Unitary frames give isometries to the native L² space on the chart; general frames give bounded
  coordinate comparisons on relatively compact domains with closure in the frame domain.
- Locally finite measures give density of smooth compactly supported sections and separability;
  open-positive measures make the smooth-section map injective.

**Checks.**

- For F the finitely supported real sequences with the ℓ² product, a one-point base with unit mass
  gives `L² ≅ Lp F 2 μ ≅ F`, which is not complete; the completeness theorem is false without the
  finite-rank hypothesis, which is why it appears in the signature.
- For the trivial line bundle over ℝ with Lebesgue measure, the carrier is `L²(ℝ)` and the
  comparison isometry is the identity on representatives.
- In the frame `(e₁,2e₂)` of the trivial rank-2 bundle with its standard orthonormal basis,
  the coordinate map sends `e₂ ↦ (0,1/2)`, changing norm 1 to 1/2; synthesis sends
  `(0,1) ↦ 2e₂`, changing norm 1 to 2. Both are bounded and neither is an isometry to the
  standard coordinate metric; the Gram–Schmidt frame `(e₁,e₂)` restores the isometry.
- For μ the zero measure every section is a.e. zero, `L² = 0`, and the smooth-section map has
  nonzero kernel; `IsOpenPosMeasure` excludes this.
- The a.e.-measurability of a section is independent of the atlas: for the Möbius line bundle over
  `S¹`, a section measurable in one two-chart atlas is measurable in any other.

*Needs:* B2.1; Mathlib `Bundle.ContinuousRiemannianMetric`, `MeasureTheory.Lp`, `MeasureTheory.L2.inner_def`,
`Bundle.Trivialization.localFrame`, `MeasureTheory.Lp.dense_hasCompactSupport_contDiff`,
`MeasureTheory.MemLp.exists_hasCompactSupport_eLpNorm_sub_le`; Tau Ceti `TauCeti.ContinuousFiberNorm`,
`Bundle.Trivialization.orthonormalBasis`, `Bundle.Trivialization.continuous_orthonormalBasis`,
`Module.Basis.exists_continuous_local_orthonormalBasis`.

### B2.3 Operations on square-integrable sections

Supply restriction to measurable sets with restricted measures, extension by zero, their
isometry/projection identities and the orthogonal splitting over U and its complement. Restriction
of the smooth bundle to an open U means pullback along `Subtype.val`, with measure
`μ.comap Subtype.val`; use `MeasurableEmbedding.subtype_coe` and `map_comap_subtype_coe` to prove
`L²(E|_U,μ.comap (↑))≃ₗᵢ[𝕜]L²(E,μ.restrict U)`. Construct direct-sum isometries, dual/tensor
functoriality for bounded bundle maps and bounded multiplication by essentially bounded measurable
scalar functions, with operator bound `‖M_f‖≤essSup ‖f‖`, composition and adjoint `M_f*=M_(star f)`.
Smooth compactly supported domain formulas agree with these operators; unbounded multiplication
requires its explicitly defined dense domain and is not asserted to be bounded.

For continuous metrics h₀,h₁ on a compact base prove equivalence of `L²` norms. Construct the
positive fibre operator H characterized by `h₁(u,v)=h₀(Hu,v)` and the unitary metric-change map
`H^(1/2)` from h₁ to h₀. Work in local h₀-unitary frames and prove independence of that choice,
consuming finite-dimensional `CFC.sqrt` (`Matrix.PosSemidef.inv_sqrt`, `Matrix.PosSemidef.det_sqrt`
and the positive-operator calculus) and proving the continuous bundle transport/local matrix
comparison (Nicolaescu, Theorem 10.2.36(a), p. 490, for compact metric equivalence; the square-root
isometry is the specified finite-dimensional positive-operator construction). For equivalent measures `ν=μ.withDensity w`, with measurable `w:M→ℝ≥0∞` and `0<w<∞`
μ-a.e., construct the unitary `s↦sqrt(w.toReal)s` from `L²(ν)` to `L²(μ)`, its inverse and integral
identities. Prove mutual absolute continuity from `0<w<∞` and transfer a.e. measurability/equality
between μ and ν before defining the class map. No boundedness of w or its inverse is required for
this unitary. Unweighted identity norm equivalence instead requires essential upper and lower
bounds.

Construct the conjugate-linear fibrewise Riesz bijection `u↦h.inner x u` to the continuous dual
bundle by finite dimension and positivity. Define the dual metric by the explicit formula
`h*(Ru,Rv)=h(v,u)`, where R is this conjugate-linear Riesz map; prove its continuity in dual
trivializations and its norm formula `‖φ‖_(h*)=sup_(‖u‖_h≤1) ‖φ u‖`. When consuming
`InnerProductSpace.toDual`/`ofCoreOfTopology`, use a metric-specific type copy of the fibre carrying
the induced inner product and the inherited topology, with an explicit identity transport back to
the fixed bundle. No global norm-instance change on E is part of the construction. The resulting
Riesz map is `≃ₗᵢ⋆[𝕜]` between those metric-specific Hilbert fibres, and its `L²` counterpart is
conjugate-linear. Bilinear integral evaluation identifies `L²(E*,h*,μ)` complex-linearly with
`StrongDual 𝕜 (L²(E,h,μ))`.

For real E use fibre `ℂ ⊗[ℝ] E x`. Give it the product topology transported through the
real/imaginary-part equivalence with `E x × E x`, and choose model `EuclideanSpace ℂ (Fin n)` for
real rank n after a fixed basis of the original model. Construct the complex scalar structure and
Hermitian product and prove compatibility with the complex bundle charts and existing real
complexification. Do not infer a complex inner product from Mathlib's real tensor-product one. Prove
the `L²` complexification identity using pairs `(s,t)` with `J(s,t)=(-t,s)`, product
`⟪(s,t),(s′,t′)⟫=⟪s,s′⟫+⟪t,t′⟫+i(⟪s,t′⟫−⟪t,s′⟫)` and squared norm `‖s‖²+‖t‖²`; compare the
fibrewise real/imaginary-part maps.

For a unitary bundle isomorphism A covering a `MeasurePreserving` diffeomorphism φ from (M,μ) to
(N,ν), construct the unitary from `L²(E,μ)` to `L²(E′,ν)` given by `(U_A s)(y)=A_(φ⁻¹y)(s(φ⁻¹y))`;
prove inverse, composition, a.e. transport and smooth compact-support compatibility. Its inverse is
`(U_A⁻¹t)(x)=A_x⁻¹(t(φ(x)))`, the pullback used by GeometricQuantization's flow operators.

- Restriction and zero extension split the Hilbert space orthogonally over a measurable subset
  and its complement; essentially bounded bundle maps induce bounded operators with fibrewise adjoints.
- The positive metric-change operator gives a unitary by its positive square root; an equivalent
  measure gives the unitary multiplication by the square root of its density.
- The Riesz map is conjugate-linear and transports the dual metric; bilinear integral evaluation
  identifies dual sections complex-linearly with the strong dual of the section Hilbert space.
- Real/imaginary decomposition gives the complexification isometry; unitary bundle maps over
  measure-preserving diffeomorphisms give unitaries respecting inverse and composition.

**Checks.**

- For `h₁ = 4h₀` the fibre operator is `H = 4`, `H^(1/2) = 2`, and `‖2s‖²_(h₀) = 4‖s‖²_(h₀) = ‖s‖²_(h₁)`,
  so `s ↦ 2s` is unitary from `(L²,h₁)` to `(L²,h₀)`; the map `s ↦ s/2` would be its inverse, not
  the metric-change map.
- For `ν = μ.withDensity w`, `∫ |√w·s|² dμ = ∫ |s|² w dμ = ∫ |s|² dν`, so `s ↦ √w s` is an isometry
  from `L²(ν)` onto `L²(μ)`; for `w = 0` on a set of positive μ-measure the map is not surjective
  and `0 < w` is used.
- Multiplication by the indicator of a measurable set U is the orthogonal projection onto
  sections supported a.e. in U. Its norm is 1 when μ is locally finite, `μ(U)>0`, and the fibre
  rank is positive on U: a nonzero square-integrable section supported in U is fixed. Its norm
  is 0 when U is null or the fibre rank is zero; for arbitrary μ, the exact criterion is that
  the supported `L²` subspace be nonzero. For example, on a one-point base of infinite mass
  even a rank-one bundle has `L²=0`, so positive measure and positive rank alone do not suffice.
- The dual of the standard metric on the trivial bundle is the standard metric, and the Riesz map
  sends `u` to `⟨u,·⟩`, conjugate-linearly: `R(iu) = −i R(u)`.
- For the real trivial line the complexification identity sends `(s,t)` to `s + it` with
  `‖s+it‖² = ‖s‖² + ‖t‖²`, and `J` is multiplication by i.
- For φ a rotation of `S¹` with its arc-length measure and A the identity of the trivial line,
  `U_A` is the Koopman operator, unitary with inverse the opposite rotation.

*Needs:* B2.2; Mathlib `CFC.sqrt`, `Matrix.PosSemidef.inv_sqrt`, `MeasurableEmbedding.subtype_coe`,
`InnerProductSpace.toDual`, `InnerProductSpace.ofCoreOfTopology`.

### B2.4 Measures from smooth densities

Construct the Borel measure associated with a smooth positive density, using local Lebesgue
densities and proving overlap independence and equality of its integral with DifferentialGeometry
5.5's density integral. Prove local finiteness and positivity on nonempty open sets. Compare with
`TauCeti.riemannianVolume` for Riemannian densities and construct the Liouville measure of a
symplectic form, agreeing with its oriented top-form integral. These are instances of the
measure-parametrized theory of B2.2–B2.3, not prerequisites silently supplied by a density.
ComplexKahlerGeometry K5 and GeometricQuantization Q2 consume this entire real/complex `L²`
construction; no complex structure on the base is needed.

- The locally defined density measures agree on overlaps and are natural under coordinate change.
- A positive smooth density gives a locally finite Borel measure positive on nonempty opens.
- Its integral agrees with the density integral; Riemannian and symplectic densities give the
  Riemannian-volume and Liouville specializations.

**Checks.**

- The Lebesgue density on ℝⁿ gives Lebesgue measure.
- The Riemannian density of the round unit circle gives total mass `2π`, agreeing with
  DifferentialGeometry 12.1's `volume_circle`.
- The Liouville measure of `dx∧dy` on `ℝ²` is Lebesgue measure, and that of `2dx∧dy` is twice it;
  the orientation is irrelevant for the measure though not for the top-form integral.

*Needs:* DifferentialGeometry §§5.5a and 12.4; Tau Ceti `riemannianVolume`.

### B2.5 Frame bundles, reductions and the adjoint bundle

Construct real rank-n and complex rank-n frame bundles with `Matrix.GeneralLinearGroup (Fin n) ℝ`
and `Matrix.GeneralLinearGroup (Fin n) ℂ`, the latter regarded as a real Lie group. Pin the matrix
normed-ring instances to `Matrix.linftyOpNormedRing` and the topological-space instances to
`Matrix.linftyOpTopologicalSpace`, for both real and complex matrices, as in Tau Ceti's native
general-linear Lie construction. Prove the identity homeomorphism with the default entrywise matrix
topology by finite-dimensional norm equivalence, and its induced units-level homeomorphism on
`Matrix.GeneralLinearGroup (Fin n) 𝕜`, for `𝕜=ℝ,ℂ`. Prove compatibility of multiplication,
inversion, frame evaluation and manifold charts. The right action is `f·g=f∘g`; recovery is
`[f,v]↦f(v)`. The total space of the frame bundle of E is the set of fibrewise invertible maps in
the total space of the Hom bundle of 𝕜-linear maps `𝕜ⁿ → E_x`: Mathlib's smooth Hom bundle for
`𝕜=ℝ`, and for `𝕜=ℂ` B2.1's ℂ-linear Hom bundle, a real smooth vector bundle. Prove that this set is open, give it the topology and smooth structure of an open
subset, and obtain its principal structure from local frames of E by B1.1's presentation theorem;
no separate topology or atlas is built for frames.
Prove an equivalence of **groupoids of isomorphisms** between the corresponding
smooth vector bundles and principal GL_n bundles. Orthogonal, unitary and symplectic reductions
encode the corresponding nondegenerate fibrewise structures; give their transition criteria. The
orthogonal and unitary frame bundles are Tau Ceti's `TauCeti.OrthonormalFrameBundle 𝕜 F E V`, for a
bundle with fibre inner products of continuous norm (`TauCeti.ContinuousFiberNorm`) and
`V = EuclideanSpace 𝕜 (Fin n)`: the pairs of a base point b and a linear isometry `V ≃ₗᵢ[𝕜] E_b`,
with the topology of pointwise convergence of frames, the right action of
`unitary (V →L[𝕜] V)` by precomposition, equivariant trivializations from Gram–Schmidt frames
(`Bundle.Trivialization.orthonormalFrameBundle`, `TauCeti.OrthonormalFrameBundle.exists_trivialization`)
and the associated-bundle homeomorphism `TauCeti.OrthonormalFrameBundle.associatedHomeomorph`; no
second orthonormal frame bundle is built. Prove that `(b,φ) ↦ φ` is a homeomorphism from it onto the
closed subset of fibrewise isometric frames of the frame bundle, equivariant along the inclusion of
`unitary (V →L[𝕜] V)` into `Matrix.GeneralLinearGroup (Fin n) 𝕜` by matrices in the standard
basis. For a smooth fibre metric, give the unitary group the Lie group structure of the
closed-subgroup theorem (LieGroups Layer 2); the Gram–Schmidt trivializations are then smooth by
B2.2's unitary frames and are the equivariant local product diffeomorphisms of B1.1's presentation
theorem on the image, a closed embedded submanifold of the frame bundle, which presents the
orthogonal and unitary reductions of the frame bundle as principal bundles.
Positive metrics exist by partitions of unity. Define reduction of structure group to a closed Lie
subgroup as a principal subbundle inducing the original bundle; reductions to a closed subgroup H
correspond to sections of the associated `G/H`-bundle (Kolář–Michor–Slovák, Theorem 10.13). Also
define reductions to immersed Lie subgroups, with the reduced bundle carrying its own manifold
structure and an injective immersed map into P; no subspace topology is imposed on it. Define
extension along a smooth group homomorphism as the associated principal bundle. Prove
functoriality, pullback and extension/reduction identities. Circle tensor and dual bundles are
extensions along multiplication and inversion.

Construct `ad(P)` with its pointwise Lie bracket. An Ad-invariant bilinear form on the structure
Lie algebra induces a well-defined smooth fibre pairing on `ad(P)`; prove nondegeneracy when
assumed and its pullback compatibility. All equivalences expose maps on morphisms, unit/counit and
naturality. The tangent/frame example uses Mathlib's tangent bundle and metric interfaces, with no
competing tangent norms.

- Frame evaluation recovers the original vector bundle, and this correspondence respects
  isomorphisms, pullback and the unit/counit of the groupoid equivalence.
- For a bundle with fibre inner products, `(b,φ) ↦ φ` maps Tau Ceti's orthonormal frame bundle
  homeomorphically onto the closed set of fibrewise isometric frames, equivariantly along the
  inclusion of the unitary group into `GL_n(𝕜)`; for a smooth metric it presents the orthogonal or
  unitary reduction through B1.1.
- Reductions to a closed H correspond to sections of the associated `G/H`-bundle; extension
  along a smooth group homomorphism respects composition and pullback.
- The adjoint bundle has a well-defined pointwise bracket; Ad-invariant pairings descend to it,
  remain nondegenerate when assumed, and commute with pullback.

**Checks.**

- The frame bundle of the trivial bundle `M × ℝⁿ` is `M × GL_n(ℝ)`, and `[f,v] ↦ f(v)` recovers
  `M × ℝⁿ`; the left action `g·f = g∘f` would not commute with the recovery map.
- Over a point, with rank-one real fibre and metric `h(u,u) = 4u²`, the frames are the maps
  `1 ↦ a` with `a ∈ ℝ∖{0}`, and the orthonormal ones satisfy `4a² = 1`, so `a = ±1/2`, a closed
  subset of `ℝ∖{0}`; the pointwise-convergence and subspace topologies on these two points are both
  discrete. Orthonormality for the standard metric would give `±1` instead.
- For `𝕜=ℂ` and n = 1 over a point, the frames are the ℂ-linear invertible maps `ℂ → ℂ`, the set
  `ℂ∖{0}`, a torsor for `GL₁(ℂ)`; the invertible ℝ-linear maps form `GL₂(ℝ)`, of real dimension 4,
  on which the 2-dimensional `GL₁(ℂ)` does not act transitively.
- An orthogonal reduction of the frame bundle of E is the same as a Riemannian metric on E; the
  oriented orthonormal frame bundle of the round `S²` is `SO(3) → S²`, a reduction of its frame
  bundle to `SO(2)`.
- For G abelian, `ad(P)` is the trivial bundle `M × 𝔤` with zero bracket; for the frame bundle of E,
  `ad(P) ≅ End(E)` with the commutator bracket.
- The negative of the Killing form of `𝔰𝔲(2)` is Ad-invariant and positive definite, so it induces
  a positive fibre pairing on `ad(P)` for every `SU(2)`-bundle; the Killing form itself is negative
  definite, so a positive pairing on `ad(P)` is its negative, never the form itself.
- The extension of a circle bundle along `z ↦ z²` is its tensor square, with class `2c₁`; along
  `z ↦ z⁻¹` it is the dual, with class `−c₁` (B6.2).

*Needs:* B1.1–B1.4, B2.1, B2.2; Mathlib `Matrix.GeneralLinearGroup`, `Matrix.linftyOpNormedRing`,
`ContMDiffVectorBundle.continuousLinearMap`; Tau Ceti `TauCeti.OrthonormalFrameBundle`,
`TauCeti.ContinuousFiberNorm`, `Bundle.Trivialization.orthonormalFrameBundle`,
`TauCeti.OrthonormalFrameBundle.exists_trivialization`,
`TauCeti.OrthonormalFrameBundle.associatedHomeomorph`; LieGroups Layer 2 for the closed unitary
subgroups and Layer 4 for immersed subgroups.

### Examples

The frame bundle of the tangent bundle with its orthonormal reductions; the trivial bundle with a
non-standard metric; the Möbius line bundle over `S¹` with the Lebesgue measure of arc length, whose
`L²` sections are represented by measurable functions satisfying `f(t+2π)=−f(t)` a.e. and
`∫_[0,2π) |f(t)|² dt < ∞`, modulo a.e. equality on that interval. The squared norm is this
one-period integral. For `f(t)=sin(t/2)` it equals π, while the integral over ℝ is infinite;
only the zero class is square-integrable on all of ℝ.

### Dependencies

B2.1 uses B1; B2.5 uses B1, B2.1, B2.2, Tau Ceti's orthonormal frame bundle and LieGroups Layer 2.
B2.2–B2.3 use B2.1, Mathlib's `Lp` and the pinned matrix calculus; they use no
connection. B2.4 uses DifferentialGeometry §§5.5 and 12.4.

## Layer 3: Connections and covariant differentiation

### B3.1 Principal connections

Use Tau Ceti's `TauCeti.SmoothBundleForm` carrier and its fixed-coefficient specialization for
the principal Lie-algebra-valued form on the charted total space `TauCeti.ManifoldTotalSpace G P`.
Use the `TauCeti.bracketWedge` normalization and `TauCeti.CurvatureForm` for induced
endomorphism-valued curvature. Define connections by reproduction `ω(A#)=A` and
equivariance `R_g*ω=Ad_(g⁻¹)ω` (Freed, equations (1.9)–(1.10); Kobayashi–Nomizu I, Ch. II §1;
Kolář–Michor–Slovák §11.1), and equivalently by equivariant horizontal complements using B1.5's
native smooth-distribution carrier. Prove vertical-fibre identification, horizontal projections,
smoothness, pullback, restriction and isomorphism transport. The difference of two connections is
a basic `ad(P)`-valued one-form; build the affine action of `Ω¹(M;ad(P))`, addition/difference
identities and existence by locally finite partitions of unity (Kolář–Michor–Slovák, Lemma 11.3;
Kobayashi–Nomizu I, Ch. II §2). Prove the local-potential transformation `A′=Ad_(g⁻¹)A + g⁻¹dg` for
`s′=s·g` and the inverse gluing construction from local potentials satisfying it
(Kolář–Michor–Slovák §11.4), and the left Maurer–Cartan equation with the normalization above.

- Reproduction and equivariance identify connection forms with equivariant horizontal complements.
- Restriction, pullback and bundle isomorphisms preserve connections; differences are basic
  adjoint-valued one-forms, with addition and difference inverse affine operations.
- Local potentials transform by the displayed law and glue uniquely; locally finite partitions
  of unity give existence on the standing bases.

**Checks.**

- On the trivial bundle `M × G` the pullback of the Maurer–Cartan form by the second projection is
  a connection: `ω(A#) = A` since `A#_(x,g) = (0, dL_g A)`, and it is flat.
- For G abelian the transformation law is `A′ = A + g⁻¹dg`; for the circle and `g = exp(iφ)` it is
  `A′ = A + i dφ`, so in the real identification the potential changes by `dφ`.
- The Hopf connection `ω = Im(z̄₁dz₁ + z̄₂dz₂)` on `S³` satisfies `ω(X_1) = Im(z̄·iz) = |z|² = 1`
  for the fundamental field of `1 ∈ ℝ`, and is `Circle`-invariant; the form `Im(z₁dz̄₁ + z₂dz̄₂)`
  gives `−1` and is excluded.
- The difference of two connections vanishes on vertical vectors and is equivariant, hence a
  section of `T*M ⊗ ad(P)`; the sum of two connections is not a connection (it reproduces `2A`).

*Needs:* B1.5, B2.5; Tau Ceti `TauCeti.SmoothBundleForm`, `TauCeti.bracketWedge`,
`TauCeti.CurvatureForm`, `TauCeti.mextDeriv`, `TauCeti.fundamentalVectorField`; LieGroups Layer 1.

### B3.2 The Atiyah sequence

Construct the smooth vector bundle `TP/G` and identify its sections with G-invariant vector fields
on P. Build the exact Atiyah sequence `0 → ad(P) → TP/G → TM → 0`; use `ξ ↦ −V_ξ` for the first
map, where `V_ξ(p)=ξ(p)#`, so its pointwise bracket agrees with the invariant-field bracket.
Connections correspond to smooth splittings `s(X)=X^h`; for the injection `j(ξ)=−V_ξ` prove
`ω(j(ξ))=−ξ` and `[s(X),s(Y)]−s([X,Y])=j(F(X,Y))`. LieGroupoidsPoisson owns the resulting Lie
algebroid structure and integration by the gauge groupoid. Prove the horizontal-field identity
`[X^h,Y^h]=[X,Y]^h−V_(F(X,Y))`. Obtain the sequence by descending the tangent and vertical
bundle constructions (Kolář–Michor–Slovák, Theorem 10.18(1)–(2), pp. 98–99), its splittings
from §11.1, pp. 99–100, and the bracket defect from the proof of Theorem 11.2, p. 101;
the negative injection j fixes the bracket convention.

- The quotient tangent bundle has the stated exact sequence, with injection `j(ξ)=−V_ξ`.
- Its sections are invariant vector fields, and smooth splittings correspond to connections.
- The curvature measures failure of the horizontal splitting to preserve brackets, with the
  displayed sign for j.

**Checks.**

- For the trivial bundle, `TP/G = TM ⊕ (M × 𝔤)` and the sequence splits by the trivial connection.
- For M a point and `P = G`, an equivariant `ξ : G → 𝔤` has `ξ(g) = Ad(g⁻¹)ξ(e)` and `V_ξ` is the
  right-invariant field of `ξ(e)`; since right-invariant fields satisfy `[ξ^R,η^R] = −[ξ,η]^R`, one
  gets `[V_ξ,V_η] = −V_[ξ,η]`, so `j = −V` preserves brackets and `V` itself does not.
- For the Hopf connection, `[X^h,Y^h] − [X,Y]^h = −V_(F(X,Y))` with `F` the curvature of the
  Conventions, which integrates to `2π` over `ℂP¹` and is therefore nonzero; the horizontal
  distribution is not involutive.

*Needs:* B3.1; Mathlib `VectorField.mlieBracket`.

### B3.3 Induced connections on associated bundles

Induce a connection on each associated bundle and identify it with Mathlib's `CovariantDerivative`
(Kolář–Michor–Slovák §§11.8, 11.10). Prove `∇=d+ρ_*(A)` in local frames, complex linearity for
complex representations, and agreement with the frame-bundle description. Develop induced
dual/tensor/exterior/Hom connections and their pairing rules. For a vector fixed by the
structure-group representation, construct its associated section and prove it is parallel for every
induced principal connection. Apply this to invariant tensors as well as vectors, with the explicit
local equivariance and covariant-derivative comparison. Construct metric- and symplectic-compatible
connections by the corresponding principal reductions. Use Mathlib's `CovariantDerivative.leviCivitaConnection` and
Tau Ceti's regularity results for Levi-Civita; this roadmap supplies its frame-bundle description.

- The associated covariant derivative has local expression `d+ρ_*(A)` and respects pullback.
- Dual, tensor, exterior-power and Hom connections obey the corresponding pairing rules.
- Invariant vectors and tensors give parallel associated sections; structure-group reductions
  produce compatible metrics and symplectic forms.

**Checks.**

- On the trivial circle bundle with real potential a, the line of the dual character `z ↦ z⁻¹` has
  induced operator `∇σ = dσ − ia σ` and curvature `−iF`, as the Conventions require; the standard
  character gives `dσ + ia σ` and curvature `iF`.
- The induced connection on `E* ⊗ E = End(E)` satisfies `∇(id) = 0`, the identity being fixed by
  the representation.
- The Levi-Civita connection is the connection induced from the unique torsion-free connection on
  the orthonormal frame bundle; the induced metric on `TM` is parallel.
- A metric-compatible connection on a real line bundle has potentials in `𝔬(1) = 0`, so it is flat;
  a non-compatible connection `d + a` with `a ≠ 0` is excluded by the `O(1)`-reduction.

*Needs:* B2.1, B2.5, B3.1; Mathlib `CovariantDerivative`, `CovariantDerivative.leviCivitaConnection`.

### Examples

The trivial connection and its flatness, the Hopf connection with `ω(X_1) = 1`, the Levi-Civita
connection of the round sphere through `SO(3) → S²`.

### Dependencies

B3 uses B1–B2, Tau Ceti's forms and exterior derivative, DifferentialGeometry Layer 4, and
LieGroups Layers 0–1. It uses nothing from
B4–B7.

## Layer 4: Curvature and gauge transformations

### B4.1 Curvature and the exterior covariant derivative

Prove curvature horizontal and equivariant, descending to `Ω²(M;ad(P))` (Freed, equations
(1.13)–(1.15); Kobayashi–Nomizu I, Ch. II §5; Kolář–Michor–Slovák §11.2). Build the exterior
covariant derivative `d_∇` here on the generic bundle forms, its graded Leibniz rule and
`d_∇²α=ρ_*(F)∧α` (Kolář–Michor–Slovák §§11.5, 11.13 and Theorem 11.15). For the Ad-invariant
fibre pairing B, define the wedge pairing on adjoint-valued forms and prove
`d B(α∧β)=B(d_Aα∧β)+(-1)^degα B(α∧d_Aβ)`; combine with Stokes for the integration-by-parts identity
used by HamiltonianReduction R5. Identify the endomorphism curvature with Tau Ceti's
`CovariantDerivative.curvatureOperator`: `∇_X∇_Yσ−∇_Y∇_Xσ−∇_[X,Y]σ=ρ_*(F(X,Y))σ`. Prove the
structure equation, Bianchi `d_AF=0` (Freed, equation (1.16)), pullback, dual/tensor curvature,
and `F_(A+a)=F_A+d_Aa+½[a∧a]`.

- Curvature is horizontal and equivariant, descends to the adjoint bundle and commutes with pullback.
- The exterior covariant derivative satisfies the graded Leibniz rule, its curvature-square
  identity and the Bianchi identity.
- The invariant wedge pairing satisfies the paired Leibniz rule and the stated closed-manifold
  integration-by-parts formula; induced curvature agrees with the native curvature operator.

**Checks.**

- For G abelian the bracket term vanishes and `F_(A+a) = F_A + da`; for the Hopf connection
  `F = dω` descends to `½ dvol` on the unit `S²`, with `∫F = 2π`.
- The Maurer–Cartan form on `G → pt` has `dθ + ½[θ∧θ] = 0`, so its curvature vanishes; dropping
  the ½ (with the determinant-style wedge) would give `dθ + [θ∧θ] = ½[θ∧θ] ≠ 0` on a non-abelian G.
- On a flat bundle `d_∇² = 0`; on the Hopf line bundle `d_∇²σ = −iF σ`, nonzero.
- Integration by parts: on a closed M, `∫ B(d_Aα∧β) = (−1)^(deg α + 1) ∫ B(α∧d_Aβ)`; the sign is
  tested on `α` a 0-form and `β` an `(n−1)`-form, where it reads `∫ B(d_Aα∧β) = −∫ B(α∧d_Aβ)`.

*Needs:* B3.1, B3.3; Tau Ceti `TauCeti.mextDeriv`, `TauCeti.integralTopForm_mextDeriv_eq_zero`
(Stokes on a closed manifold), `CovariantDerivative.curvatureOperator`.

### B4.2 The gauge group

The gauge group is the group of smooth equivariant bundle automorphisms covering the identity,
identified with `u:P→G`, `u(pg)=g⁻¹u(p)g`, acting by `p↦p u(p)` (Freed, equation (1.8);
Kolář–Michor–Slovák §10.14). The left action on associated sections is
`f↦ρ(u)f=(Φ_(u⁻¹))^*f`; prove covariance with the inverse-pullback connection action. Prove its
actions on associated sections, connections and curvature, local formulas, composition, stabilizers
and connection-preserving subgroup. In a local section the inverse-pullback left action is
`u·A=Ad(u)A−du·u⁻¹` and `F_(u·A)=Ad(u)F_A`. The pullback right action instead has
`A↦Ad(u⁻¹)A+u⁻¹du` and `F↦Ad(u⁻¹)F` (Freed, equations (1.18)–(1.19), p. 9, with u
replaced by u⁻¹ for the left action). For the pullback action by `u=exp(tξ)`, differentiate to
`δA=d_Aξ`; the inverse-pullback left action has generator `−d_Aξ`. For equivariant adjoint
sections prove `[V_ξ,V_η]=−V_[ξ,η]`, `[−V_ξ,−V_η]=−V_[ξ,η]`, and `Φ_u∘Φ_v=Φ_(uv)` for
`Φ_u(p)=p u(p)`; distinguish the derivative of this left evaluation action from the
bracket-preserving Atiyah injection j. These are groups of smooth maps; Sobolev completions and
Coulomb slices for surface gauge reduction are HamiltonianReduction R5's work. Construct
connection-preserving bundle maps covering base diffeomorphisms and their coherent
pullback/composition identities, for GeometricQuantization.

- Equivariant gauge functions identify with principal automorphisms; multiplication corresponds
  to composition and inverse functions to inverse automorphisms.
- The gauge actions on associated sections, connections and curvature are compatible, with
  infinitesimal generators determined by pullback versus inverse pullback.
- Connection-preserving maps covering base diffeomorphisms respect composition and pullback;
  stabilizers identify with holonomy centralizers.

**Checks.**

- `Φ_u∘Φ_v(p) = p·v(p)·u(p·v(p)) = p·v(p)·v(p)⁻¹u(p)v(p) = Φ_(uv)(p)`, and
  `Φ_u(pg) = pg·g⁻¹u(p)g = Φ_u(p)g`; with the law `u(pg) = g u(p) g⁻¹` instead, `Φ_u` would not be
  equivariant for non-abelian G.
- For the trivial circle bundle, a real potential A and `u = exp(iφ)`, the pullback action
  sends `A` to `A+dφ`; in imaginary-valued coordinates this is `iA ↦ iA+i dφ`. For
  `u = exp(itξ)` the real derivative is `dξ = d_Aξ`; inverse pullback gives `A−dφ` and
  generator `−dξ`. Taking `φ=θ` shifts the angular coefficient by 1, as in the torus example.
- A constant central `u` acts trivially on connections and curvature; the stabilizer of a connection
  is the centralizer of its holonomy group (B5.2), which for an irreducible connection is the
  centre of G.
- On the trivial SO(3)-bundle over the angular torus take `A=sin(x)X dy`, where X generates
  rotations about the x-axis, and let g rotate by π/2 about z. Then `F_A=cos(x)X dx∧dy`;
  at x=0 the left action gives `Ad(g)X=Y`, while pullback gives `Ad(g⁻¹)X=−Y`, with Y the
  positive y-axis generator. Both have squared norm 1 for the rotation-vector metric, so a norm
  check alone cannot distinguish the two actions.
- On M a point, `[V_ξ,V_η] = −V_[ξ,η]` is the right-invariant bracket identity of B3.2.

*Needs:* B3.1–B3.3, B4.1.

### Examples

Gauge transformations of the trivial circle bundle over `T²` and their action on the flat
real potentials `A=a dx+b dy`. Under the pullback right action, the gauge `exp(i(mx+ny))`,
for integers m,n, sends
`A ↦ A+m dx+n dy`; hence coefficient classes form `(ℝ/ℤ)²`. Their period coordinates
`(2πa,2πb)` identify the same quotient with `(ℝ/2πℤ)²` (B6.5). In particular `a=1,b=0`
has holonomies `(exp(−2πi),1)=(1,1)` and is gauge-equivalent to `A=0`.

### Dependencies

B4 uses B3, Tau Ceti's exterior derivative, top-form integration and curvature operator.

## Layer 5: Parallel transport, holonomy, and flat bundles

### B5.0 Horizontal lifts and the group equation

Construct unique horizontal lifts of piecewise `C¹` paths with prescribed initial point, throughout
each compact path interval (Kobayashi–Nomizu I, Ch. II §3; Kolář–Michor–Slovák, Theorem 11.6).
Use local trivializations and complete Lie-group evolution for the time-dependent group equation;
arbitrary Ehresmann connections do not inherit this completeness. Develop identity, concatenation,
reversal, reparametrization, equivariance and pullback. Compare associated transport with Tau Ceti's
covariant derivative along curves. Prove smooth dependence for smooth finite-dimensional families on
a common interval. Consume Tau Ceti's `contMDiffOn_maximalIntegralCurve` and
`exists_contDiffOn_localFlow` on the parameter- and time-augmented field, with DifferentialGeometry
3.5's manifold-flow interface. Prove local chart extension and uniqueness-based patching across the
compact interval. Prove complete evolution for the group equation `ġ=−dR_g(A(γ̇(t)))`: on a compact
time interval the coefficient has compact range, so right translation of a fixed identity
neighbourhood gives a uniform local existence time; finite iteration covers the interval. This is a
B5 target, not an assumed LieGroups theorem. The autonomous Picard theorem in
`Analysis/ODE/SmoothParameter.lean` requires a zero-field base parameter; use it only after time
rescaling supplies that hypothesis, not directly on an augmented field whose time component is 1.

- Horizontal transport exists on compact path intervals and is uniquely fixed by its initial point.
- Constant paths, reversal, concatenation and reparametrization give identity, inverse and
  composition of transports; principal equivariance and pullback commute with transport.
- Smooth finite-dimensional path families give smooth transport in initial points and parameters,
  and associated transport agrees with covariant differentiation along curves.
- Smooth finite-dimensional families of principal connections on a fixed bundle give smooth
  transport along a fixed piecewise smooth path on its compact interval, in initial points and
  connection parameters. In a local frame the coefficient is A(a,γ(t))(γ̇(t)); prove the
  parameter-augmented-field adapter, gauge/frame covariance and uniqueness-based patching. On
  each smooth path piece the transport is smooth in the initial point and the parameter;
  compose the finitely many piece transports. The finite chart/interval cover depends only on
  the fixed path. On a compact parameter set, the coefficient is uniformly bounded on
  each compact path interval; use this bound to obtain a common local existence time
  and uniform continuity of transport in the parameter. Associated vector-bundle
  transport has the same property, hence is continuous for polynomial parameter families of
  connection forms. No polynomiality of the transport itself is asserted.

**Checks.**

- With `p = s(γ)g` horizontal, `Ad(g⁻¹)A(γ̇) + g⁻¹ġ = 0` gives `ġ = −dR_g(A(γ̇))`; the equation
  `ġ = dR_g(A(γ̇))` instead gives horizontality for the connection with potential `−A` in this
  fixed trivialization, whose form is `θ_MC − Ad(g⁻¹)A` (B3.1). On the trivial circle bundle over
  ℝ, take `ω = dθ + dx` and `γ(t)=t`: the positive-sign solution `θ(t)=t` gives `ω(ṗ)=2` and
  `(−ω)(ṗ)=−2`, whereas `(dθ−dx)(ṗ)=0` and `(dθ−dx)(∂_θ)=1`. Negating ω preserves its kernel
  and gives `(−ω)(∂_θ)=−1`, violating reproduction of the vertical generator.
- For the trivial circle bundle over `S¹` with constant potential `a dθ`, the lift from `(0,1)`
  is `θ ↦ (θ, exp(−iaθ))`, and the transport around the loop multiplies the fibre by `exp(−2πia)`;
  the opposite sign convention would give `exp(2πia)`.
- Reversal: transport along the reversed path is the inverse map; concatenation composes in
  traversal order, `T_(γ followed by η) = T_η ∘ T_γ`.
- For the Ehresmann connection `∂_x + y²∂_y` of B1.5 the lift leaves every compact set in finite
  time, so the completeness statement is specific to principal connections.

*Needs:* B3.1, B3.3; Tau Ceti `contMDiffOn_maximalIntegralCurve`, `exists_contDiffOn_localFlow`;
DifferentialGeometry 3.5; LieGroups Layer 0.

### B5.1 Reconstructing connections from smooth transport

For a fixed smooth finite-rank real or complex vector bundle E→M, construct the inverse dictionary
from smooth transport to a smooth connection (Schreiber–Waldorf, Proposition 4.7 with its proof in
Appendix B.4, and Theorem 5.8). Keep the base real and finite-dimensional; for complex fibres use
their real smooth structure and complex-linear fibre maps. The data and compatibility conditions
below are part of the theorem.

Use smooth paths with sitting instants, constant near both ends, and smooth endpoint-fixed thin
homotopies whose differential has rank at most one. Construct the thin path groupoid: objects are
points of M, arrows are thin classes, and composition follows traversal order. Prove identity,
associativity and inverse via the explicit thin homotopies, with reversal and sitting-instant
reparametrizations. This is a smooth-path refinement of the ordinary fundamental groupoid, with a
comparison functor to it.

Transport assigns the actual fibre `E_x` to x and a continuous linear equivalence `T_γ:E_x→E_y` to
each arrow γ:x→y. Require `T_constant=id` and `T_(γ followed by η)=T_η∘T_γ`. Specify smoothness in
finite-dimensional families: for every open `U⊂ℝ^k` and smooth family `c:U×[0,1]→M` of
sitting-instant paths, with locally common sitting collars, the matrices of `T_(c_u)` in endpoint
bundle frames vary smoothly with u wherever those frames are defined. Prove independence of the
chosen frames, restriction and pullback compatibility. Include families with varying endpoints;
based-loop smoothness alone is not the stated hypothesis. No first-jet-locality axiom is imposed on
this data.

In a bundle frame and base chart, choose a fixed smooth sitting function ρ with ρ=0 near 0 and ρ=1
near 1, and put `γ_(x,v,t)(r)=chart⁻¹(chart(x)+t ρ(r) v)` on its local domain. Let `P(x,v,t)` be
its transport matrix, so `P(x,v,0)=Id`. Construct `A_x(v)=−∂_t P(x,v,t)|_(t=0)`. Prove independence
from the sitting function and the chart curve with prescribed initial velocity, linearity in v and
smoothness in x. Own the finite-family first-variation lemmas needed for these assertions:
reparametrization and thin invariance remove pauses and backtracking, and the smooth transport
around a small two-parameter triangle is the identity when either side parameter vanishes, so its
first variation on the diagonal is zero. Use this estimate and the composition law to prove
additivity; prove scalar homogeneity and the general same-initial-velocity comparison. These are
construction targets, rather than assumptions about a path-space derivative.

If the new frame is `e′=e g`, prove `P′_γ=g(y)⁻¹ P_γ g(x)` and `A′=g⁻¹ A g+g⁻¹ dg`. Glue these
local forms by B3.1's local-potential construction to a native `CovariantDerivative`, with
`∇=d+A`. On complex bundles first use the real native operator and prove the additional
complex-linearity law. Recover its derivative from transport:

`(∇_v σ)_x = d/dt|_0 [T_(γ|[0,t])⁻¹ σ(γ(t))]`,

where `γ(0)=x`, `γ′(0)=v` and the short segment is smoothly flattened at its ends; t may have
either sign. Prove that the expression depends only on v and the section's first jet. Prove
additivity, the scalar Leibniz rule and agreement with the existing covariant derivative along
curves; on tangent bundles use the native pulled-back-field comparison. Establish the general bundle
version by local trivializations on the actual pullback bundle. The native bundled operator accepts
arbitrary raw sections but its axioms constrain differentiable inputs. State uniqueness on smooth
local sections and differentiable section germs; extensional equality on all raw sections requires
the same chosen extension convention at nondifferentiable inputs.

Prove the two inverse constructions. The reconstructed connection's parallel-transport ODE has
precisely T as its solution, by differentiating short segments and using composition; uniqueness on
each compact interval identifies the transports. Conversely, reconstructing the forward transport of
a connection recovers its local potentials and its operator on differentiable germs. Prove
naturality under base maps and bundle isomorphisms. A smooth bundle map intertwines all transports
iff it is connection-preserving; include noninvertible linear maps and specialize to the
isomorphism groupoids. Metrics are preserved by all transports iff the connection is
metric-compatible; give the real and Hermitian versions. Ordinary endpoint-fixed homotopy invariance
is the additional flatness condition, proved by the curvature/infinitesimal-holonomy comparison.

Schreiber–Waldorf's Proposition 4.7 and Appendix B supply the local smooth-functor/one-form
construction and its curve-choice lemmas; apply it to the real Lie groups `GL_n(ℝ)` and `GL_n(ℂ)`
and the frame bundle of B2.5. Their Theorem 5.8 treats Hermitian/unitary bundles; prove the
unrestricted real/complex fixed-bundle forms by the frame-group construction above.

- Thin path classes form a groupoid with the stated composition and inverse; transport respects
  its operations and smooth path families with varying endpoints.
- Reconstructed local potentials are linear in velocity, smooth in the base and transform by
  the displayed passive-frame law, so they glue to a covariant derivative.
- The two constructions are inverse on smooth local sections and differentiable germs;
  transport-intertwining bundle maps correspond to connection-preserving maps, including
  noninvertible ones, and isometric transport corresponds to metric compatibility.

**Checks.**

- The trivial flat transport `P ≡ Id` reconstructs `A = 0` and `∇ = d`.
- For a constant matrix potential A on the trivial bundle, `P(x,v,t) = exp(−tA(v))`, so
  `−∂_tP|_0 = A(v)`; the convention `A = +∂_tP` would reconstruct `−A`.
- Inverse-transport derivative sign: for `P(t) = exp(−tA)` and `σ(t) = σ₀ + tw`,
  `d/dt|_0 P(t)⁻¹σ(t) = d/dt|_0 exp(tA)(σ₀ + tw) = w + Aσ₀`, which is `(∇_v σ)` for `∇ = d + A`; the
  opposite sign convention would give `w − Aσ₀`.
- Changing the frame by a nonconstant g gives `A′ = g⁻¹Ag + g⁻¹dg`; the flat transport in the
  frame `e g` has potential `g⁻¹dg ≠ 0`, so a reconstruction ignoring the frame term is wrong.
- For A skew-adjoint the transports `exp(−tA(v))` are isometries, and conversely isometric
  transport forces the reconstructed potential to be skew-adjoint.
- A path that pauses or backtracks is thinly homotopic to one that does not, and has the same
  transport; a transport functor sensitive to pauses violates thin invariance.
- On the tangent bundle, the reconstruction formula recovers the Levi-Civita covariant derivative
  along curves from its own parallel transport.

*Needs:* B2.5, B3.1, B3.3, B5.0; Mathlib `CovariantDerivative`, `HasDerivAt`; DifferentialGeometry
Layer 1.

### B5.2 Holonomy and flat connections

Define based holonomy with the convention above and its conjugation under change of fibre point
(Kolář–Michor–Slovák, Theorem 11.7 (1); Kobayashi–Nomizu I, Ch. II §4). Prove zero curvature iff
local parallel trivializations exist, applying DifferentialGeometry 4.3's Frobenius theorem to B1.5's
horizontal distribution (Kolář–Michor–Slovák §9.6 and Theorem 11.7 (7); Kobayashi–Nomizu I, Ch. II
§9). For flat connections extend transport to **continuous** paths by local parallel charts and
finite subdivision, prove independence of subdivision and agreement with piecewise `C¹` transport,
and prove invariance under continuous homotopies rel endpoints. Thus the flat principal-bundle
groupoid is equivalent to representations of Mathlib's `FundamentalGroupoid` in right G-torsors.
The arrow sends its source fibre to its target fibre. Prove the morphism/intertwiner
correspondence. On connected based M identify isomorphism classes with `Hom(π₁(M),G)/conjugacy`.
Construct the inverse from Tau Ceti's smooth universal cover, identifying its path model and right
deck action `[a]·[γ]=[γ.trans a]`. Define the quotient using the right π₁-action
`([a],g)·γ=([a]·γ,ρ(γ)⁻¹g)` and the principal action `[a,g]·h=[a,gh]`; prove the lifted γ ends at
`[a₀,ρ(γ)]`, giving holonomy ρ. Supply the adapter to the existing universal-cover representation.
Associated vector bundles give the linear equivalence.

Prove that the fundamental group of a connected, second-countable, locally path-connected and
locally simply connected space is countable: choose a countable cover by simply connected
path-connected opens, use the countably many path components of each pairwise intersection, and
subdivide loops to obtain a countable generating family. Explicitly, choose a point in each
cover member and each path component of every pairwise overlap, with paths in the cover members
joining these chosen points. Each loop is homotopic to a finite word in the resulting countable
set of connecting paths: local simple connectivity removes choices within a member, and paths
inside overlap components remove choices of crossing points. Thus countably many finite words
surject onto the based fundamental group. A connected second-countable manifold satisfies the
hypotheses, verified by sufficiently small convex coordinate neighbourhoods (for this manifold
case see Kolář–Michor–Slovák, proof of Theorem 9.11, Step 4, p. 85; the cover argument here
also proves the stated topological generality without its Morse-theory route). This
topological theorem uses no metric, connection or holonomy; OperatorAlgebraDynamics and
LieGroupoidsPoisson consume it.

On a connected based M with a chosen point of P over the basepoint, construct the restricted
holonomy `H⁰` and full holonomy H with their immersed Lie-group topologies, using LieGroups'
`integralSubgroup` carrier. Prove the subgroup theorem used here: a subgroup connected by piecewise
`C¹` arcs is an immersed Lie subgroup (Kobayashi–Nomizu I, Appendix 4). Prove Ambrose–Singer:
`Lie(H⁰)` is the linear span of curvature values transported to the base point, and that span is
bracket closed (Kobayashi–Nomizu I, Theorem II.8.1; Kolář–Michor–Slovák, Theorem 11.7 (4) and
§9.11). Identify `H⁰` with the identity component of H in its immersed topology; construct
`π₁(M)→H/H⁰`, surjective, so the countability theorem above makes `H/H⁰` countable
(Kolář–Michor–Slovák, Theorem 11.7 (3)). Give the countable coset union its Lie-group topology.

Construct the connection-preserving immersed principal **H** reduction Q→M using B2.5's reduction
notion, with smooth inclusion Q→P and the restricted connection (Kobayashi–Nomizu I, Theorem
II.7.1; Kolář–Michor–Slovák, Theorem 11.7 (5)). Form the regular covering `M'=Q/H⁰→M` and prove its
deck-group identification with `H/H⁰`; for right-action conventions use the left deck action
`[h]·[q]=[q h⁻¹]`. Construct the principal `H⁰`-bundle Q→M' and its connection-preserving map
`q↦([q],q)` into the pullback of P to M'. After pullback to the universal cover, construct the
restricted-holonomy reduction there as well. Over M itself this reduction applies when `H=H⁰`, in
particular when M is simply connected. Prove the base-change and basepoint-conjugation comparisons
on these actual bundles. Closedness of holonomy in G is not asserted.

- Based holonomy changes by conjugation with the fibre point and gives the flat representation
  dictionary, including its morphisms and inverse universal-cover construction.
- Full and restricted holonomy have their immersed Lie-group topologies; Ambrose–Singer gives
  the curvature-generated Lie algebra.
- The holonomy reduction over M and the restricted reduction over its covering base preserve
  the connection and distinguish discrete from connected holonomy.

**Checks.**

- `hol_(pg) = g⁻¹hol_p g`: for the subdivided-loop formula, `p·a` replaces each `s_(i_0)`-coordinate
  by its conjugate, giving `a⁻¹(⋯)a`; the formula `g hol_p g⁻¹` would correspond to a left action.
- The flat connection `a dx + b dy` on the trivial circle bundle over `T²` has holonomy
  `exp(−2πia)` and `exp(−2πib)` around the two generators and trivial restricted holonomy;
  `Hom(ℤ²,Circle)/conj = T²` recovers `(a,b) mod ℤ²`.
- The Hopf connection has `F ≠ 0`, so it admits no local parallel trivialization, and
  Ambrose–Singer gives `Lie(H⁰) = ℝ`, `H⁰ = Circle`.
- A flat connection has `H⁰ = 1`, `Lie(H⁰) = 0 = span of curvature values`; the holonomy bundle Q is
  a covering of M (lens-space case in B7).
- Countability: `π₁ = ℤ²` for `T²`, `ℤ/n` for the lens space `L(n,1)`, trivial for `ℝⁿ`; the
  Hawaiian earring is compact, path-connected and second countable but not locally simply
  connected, and its fundamental group is uncountable, so the local hypothesis is used.
- On `S¹`, flat G-bundles up to isomorphism are `Hom(ℤ,G)/conj`, the conjugacy classes of G; for
  `G = ℤ/2` this gives the trivial bundle and the connected double cover of B1.3.
- The arcwise-connected subgroup theorem is needed because H need not be closed: for the flat
  connection on the trivial `T²`-bundle over `S¹` with holonomy `(e^(2πiα), e^(2πiβ))`, α, β, 1
  rationally independent, `H⁰` is trivial and H is a dense infinite cyclic subgroup of `T²`, an
  immersed 0-dimensional Lie subgroup that is not embedded.

*Needs:* B1.5, B2.5, B3.1, B4.1, B5.0; DifferentialGeometry 4.3; LieGroups Layer 4; Tau Ceti
`UniversalCover`; Mathlib `FundamentalGroupoid`, `FundamentalGroup`.

### Examples

Flat torus connections, circle bundles with prescribed loop holonomy, the trivial bundle with
nontrivial holonomy `exp(−2πia)`, and the lens-space reductions of B7.

### Dependencies

B5.0 uses B3 and Tau Ceti's flow theory; B5.1 uses B2.5, B3 and B5.0; B5.2 uses B1.5, B3–B4,
B5.0, DifferentialGeometry 4.3, LieGroups Layer 4 and Tau Ceti's universal cover. The countability
theorem uses only point-set topology.

## Layer 6: Circle bundles, integral classes, and flat ambiguity

### B6.0 Smooth good covers

Define `SmoothGoodCover I` as a locally finite indexed open cover together with, for every
nonempty finite set of indices whose intersection W is nonempty, a chosen centre in W and a smooth
map `ℝ×W→W` equal to the constant map at the centre at time 0, to the identity at time 1, and fixing
the centre at all times. Prove `exists_smoothGoodCover_refining`: every open cover of a
finite-dimensional Hausdorff second-countable boundaryless smooth manifold has a refinement by a
smooth good cover; and `exists_finite_smoothGoodCover_refining`: on a compact such manifold the
refinement can be taken finite (compactness implies second countability for a manifold, so the
compact statement carries no second-countability hypothesis).

On finite-dimensional Hausdorff second-countable manifolds with boundaryless model, prove the
following for **any chosen smooth positive-definite Riemannian metric**, including its given-metric
convexity radii and endpoint maps. Tau Ceti's `TauCeti.nonempty_contMDiffRiemannianMetric` gives an
auxiliary metric when none is specified. Construct the compatible extended metric using `EMetricSpace.ofRiemannianMetric`;
the `T3Space` hypothesis it requires follows from Hausdorffness and local compactness. Consume
HopfRinow's exponential/logarithm and Gauss-lemma APIs (HopfRinow Layer 2, as implemented in Tau
Ceti). Prove the variable-base
inverse-function theorem for `(x,v)↦(x,exp_x v)`, then strict convexity of squared local radial
distance along sufficiently short geodesics (Lee, *Introduction to Riemannian Manifolds*, 2nd ed.,
Lemma 6.16 and Theorem 6.17). Construct strongly geodesically convex neighbourhoods in Lee's sense:
any pair is joined by a unique globally minimizing geodesic, entirely in the neighbourhood. Export
positive uniform normal and strong-convexity radius bounds on each compact set for the given metric,
with `IsNormalDomain` on every tangent ball of that normal radius. Prove these bounds by the
variable-base inverse-function neighbourhoods and a finite compact subcover; they do not require a
separately defined global injectivity-radius function. Export smooth dependence of the segment on
its endpoint pair and time. Build locally finite good-cover refinements, finite when compact.
Require each cover member V to be uniformly normal: for every q∈V choose `r_q>0` with
`IsNormalDomain` on `B(0,r_q)` and `V⊆exp_q(B(0,r_q))`. Each nonempty finite intersection W inherits
this property and strong convexity. Export a chosen q∈W, its normal ball parameter, and
`H(s,x)=exp_q(s log_q x)` on its natural open domain containing `[0,1]×W`. Use
`riemannianLog I M q (B(0,r_q))` and `contMDiffOn_riemannianLog` with the explicit normal-domain
witness. Unique minimizers and strong convexity keep H in W. For a globally smooth homotopy
`ℝ×W→W` usable by Tau Ceti's homotopy operator, reparametrize with a fixed smooth step `ρ:ℝ→[0,1]`,
`ρ(0)=0` and `ρ(1)=1`, constant outside `[0,1]`, and prove the endpoint/basepoint and slice
identities. Raw H and its reparametrization have separate domain statements. Use product swap and
explicit restriction to `W×Icc(0,1)`, with model `I.prod(𝓡∂1)`, for the actual
`TauCeti.homotopyOperator`. These covers and contractions precede the principal bundle/connection
layers and are inputs to that homotopy operator.

- Every nonempty finite intersection of a smooth good cover is path connected (the path
  `t ↦ contract(t,x)` joins the centre to x), hence connected, and smoothly contractible.
- `exists_smoothGoodCover_refining` under `IsManifold I ∞ M`, `FiniteDimensional ℝ E`, `T2Space M`,
  `SecondCountableTopology M`, `I.Boundaryless`; `exists_finite_smoothGoodCover_refining` with
  `CompactSpace M` in place of second countability and `Finite C.Index` in the conclusion.
- The strong-convexity radius is positive and locally uniform; the uniformly normal property passes
  to subsets.

**Checks.**

- On ℝⁿ the one-member cover by ℝⁿ with centre 0 and `contract(t,x) = ρ(t)x` is a smooth good
  cover; without the step ρ the map `(t,x) ↦ tx` is fine on ℝⁿ but leaves a ball, so the
  reparametrization is what makes balls admissible.
- The two-arc cover of `S¹` whose arcs meet in two components is not a good cover: the intersection
  is nonempty but disconnected, and no contraction to a centre exists (the path from the centre
  would connect the components).
- An annulus is not an admissible member: a smooth contraction would make it simply connected, but
  its fundamental group is ℤ.
- On the unit circle the strong-convexity radius at every point is `π/2`: an open arc of length
  `π` is strongly convex, while an arc of length `π + ε` contains pairs at distance exactly `π` with
  two minimizing geodesics.
- The empty manifold has the good cover with empty index type; on a compact manifold with the cover
  by all coordinate balls, the refinement is finite.
- For `W` a ball in a normal neighbourhood, `H(s,x) = exp_q(s log_q x)` satisfies `H(0,x) = q`,
  `H(1,x) = x` and `H(s,q) = q`; a definition with `log_q` on a non-normal domain would be
  multivalued across the cut locus of `S¹`.

*Needs:* HopfRinow Layers 1–2; Mathlib `EMetricSpace.ofRiemannianMetric`; Tau Ceti
`TauCeti.nonempty_contMDiffRiemannianMetric`, `TauCeti.homotopyOperator`,
`TauCeti.Manifold.riemannianLog`, `TauCeti.Manifold.IsNormalDomain`, `contMDiffOn_riemannianLog`.

### B6.1 Sheaves, native Čech complexes and the comparisons on good covers

**Sheaves and exactness.** Use the native `TopCat.Sheaf` carriers: `smoothSheafAddCommGroup` for
smooth ℝ-valued functions and `smoothSheafCommGroup` for `Circle`. Use `Additive Circle` and its
transported manifold model to put the exponential homomorphism into the additive sheaf category,
and consume `smoothSheafAddCommGroup.compLeft`; compare with the multiplicative circle sheaf.
Construct the locally constant integer sheaf and identify it with the exponential kernel, proving
exactness of `t↦exp(2πit)` on stalks.

Prove that soft sheaves have no higher sheaf cohomology. A sheaf F of abelian groups on a
topological space X is soft when every section over an open neighbourhood of a closed set S agrees,
on some smaller open neighbourhood of S, with a global section; on a paracompact space this is the
surjectivity of global sections onto sections over S (Demailly, Chapter IV, Definition (4.9),
p. 204). On a paracompact Hausdorff space a soft sheaf has Mathlib's `Sheaf.H` zero in every
positive degree (Demailly, Chapter IV, Theorem (4.15), p. 205, where cohomology is computed by
flabby resolutions). `Sheaf.H` is an `Ext` group in the sheaf category, so the route is dimension
shifting along an embedding `0 → F → I → Q → 0` into an injective sheaf, as in Tau Ceti's
`TauCeti.Topology.subsingleton_H_succ_of_isFlasque` for flasque sheaves: I is flasque
(`TauCeti.Topology.isFlasque_of_injective`), hence soft (Demailly, Example (4.10), p. 204); global
sections of I map onto those of Q because F is soft, and Q is soft as a quotient of soft sheaves
(Demailly, Proposition (4.14), p. 205); induction on the degree, for all soft sheaves at once,
concludes. Prove that `smoothSheafAddCommGroup` of smooth real functions on a finite-dimensional
Hausdorff second-countable smooth manifold is soft: multiply a section near S by a smooth function
equal to 1 near S and vanishing outside a closed subset of its domain, from Mathlib's
`exists_contMDiff_zero_iff_one_iff_of_isClosed` (Demailly, Example (4.12), p. 204). Hence
`subsingleton_H_smoothSheafAddCommGroup`: the sheaf cohomology `Sheaf.H` of
`smoothSheafAddCommGroup` with values in ℝ on such a manifold vanishes in every positive degree.
Prove the module form: on such a manifold, every sheaf of modules over the sheaf of rings of smooth
real functions (Mathlib's `SheafOfModules` over `smoothSheafCommRing`, through the forgetful functor
from commutative rings to rings) has a soft underlying abelian sheaf `SheafOfModules.toSheaf`, since
a section near S times a smooth function equal to 1 near S and vanishing outside a closed subset of
its domain extends by zero to a global section; hence that sheaf has no higher `Sheaf.H` (Demailly,
Chapter IV, Lemma (4.18) and Corollary (4.19), p. 205). In particular every sheaf of smooth forms of
a given type, real or complex valued, is soft and acyclic.
The Čech form of this vanishing, used on good covers below, is Nicolaescu, Example 7.5.31 and
Proposition 7.5.32, p. 327; Remark 8.2.2, pp. 350–351, gives the smooth exponential sequence. The
bump-function argument also applies to models with corners; the acyclicity headline has no
boundaryless hypothesis.

*Needs:* Mathlib `smoothSheafAddCommGroup`, `smoothSheafCommGroup`,
`smoothSheafAddCommGroup.compLeft`, `CategoryTheory.Sheaf.H`, `smoothSheafCommRing`,
`SheafOfModules`, `SheafOfModules.toSheaf`,
`exists_contMDiff_zero_iff_one_iff_of_isClosed`; Tau Ceti `TauCeti.Topology.isFlasque_of_injective`
and the dimension shift of `TauCeti.Topology.subsingleton_H_succ_of_isFlasque`; local smooth
logarithms of `Circle.exp`.

**Checks.**

- On `S¹` the constant sheaf ℝ has `H¹ = ℝ`, so acyclicity is specific to the soft sheaf of smooth
  functions and is not a property of all sheaves on a manifold.
- The constant sheaf ℝ on `S¹` is not soft: for the closed set `S = {1, −1}` and a neighbourhood
  made of two disjoint arcs, the locally constant section equal to 0 on one arc and 1 on the other
  agrees near S with no global locally constant function, since `S¹` is connected; so the soft
  theorem does not apply to it, consistently with the preceding Check.
- The constant sheaf ℝ on `S¹` is not a sheaf of modules over the smooth functions: the constant
  section 1 times the smooth function `cos θ` is not locally constant. So the module form does not
  reach it, whereas the sheaf of smooth one-forms `f dθ` on `S¹` is such a module, hence soft, and
  has `H¹ = 0`.
- On the two-arc cover of `S¹`, a smooth function on the two-component overlap is a difference
  `f₁ − f₂` of smooth functions on the arcs, by a partition of unity; this is the degree-one case of
  acyclicity in Čech form.
- The exponential sequence is not sectionwise surjective: `z ↦ z` on `S¹ ⊂ ℂ` is a smooth
  circle-valued function with no global real logarithm, while locally it has one; the stalk
  statement is the correct one.
- The kernel of `exp(2πi·)` on a connected open set is the constant integers, and on the empty set
  it is zero, matching the locally constant sheaf and not the constant presheaf.

**Native fixed-cover complex and the displayed coordinates.** For every indexed open cover
`U : ι → Opens M`, use Mathlib's actual `CategoryTheory.cechComplexFunctor U` on the actual
presheaf underlying each relevant sheaf. In degree p its factors are indexed by every ordered
tuple `i : Fin (p+1) → ι`, including repetitions, and are sections over the categorical product
`∏ᶜ fun j ↦ U (i j)`, which in `Opens M` is their intersection. Construct the canonical
product/intersection isomorphism, including repeated factors; do not replace the native tuple
index by distinct finite subsets. Write `cechIntersection C i` for the intersection of the members
of a good cover C indexed by an ordered tuple i, and `locallyConstantRealSheaf` for Mathlib's
`constantSheaf` with value ℝ on the opens site. Define `cechTupleConstantSection C i` as the unit
of `constantSheafAdj` at ℝ followed by restriction from the whole space to the native product open
of the tuple. Prove `cechTupleConstantSection_bijective_iff`: this map is a bijection from ℝ onto
the sections over the tuple intersection exactly when that intersection is nonempty. Identify the
module of real cochains on ordered tuples that vanish on tuples with empty intersection with the
native complex of the locally constant real sheaf by these constant sections, factor by factor. The
finite contraction in B6.0 makes each nonempty intersection connected, so every locally constant
real section there is constant. On an empty intersection the locally constant sheaf has the zero
module, matching the zero-only factor of the coordinate cochains; the pointwise constant presheaf
with a spurious ℝ-valued section on `∅` is not this sheaf. Prove the degreewise maps are mutually
inverse and commute with every face restriction. Thus the native alternating-coface differential
`δc(i)=Σ_j (-1)^j c(i∘j.succAbove)|_{∩U_{i_k}}` is exactly the displayed formula, for repeated
tuples and empty intersections as well as distinct nonempty ones. Do this for integer and real
locally constant coefficients; use the additive-group-valued native sheaf for `Additive Circle`,
not a fictitious ℝ-module structure on the circle (Stacks Project, Cohomology of Sheaves §9,
Tag 01ED, pp. 9–10; Meinrenken, Example 3.16, p. 36, for locally constant coordinates).

*Needs:* B6.0; Mathlib `CategoryTheory.cechComplexFunctor`, `CategoryTheory.constantSheaf`,
`CategoryTheory.constantSheafAdj` and products in the coefficient category. The generic
universe/product convention in the refinement paragraph applies to this native complex too.

- The ordered-tuple intersection agrees with the categorical product open, including repetitions.
- The locally constant sheaf has constant sections on connected nonempty intersections and only
  its zero section on the empty intersection.
- The constant-section map commutes with restriction; on nonempty good-cover intersections it
  is bijective and gives the degreewise inverse coordinate comparison.

**Checks.**

- For `p = 1` and `i = (a,b)`, `δc(a,b) = c(b)|_W − c(a)|_W`, the pinned `(δt)_ij = t_j − t_i`; for
  `(a,b,c)` it is `c(b,c) − c(a,c) + c(a,b)`, the pinned `(δt)_ijk = t_jk − t_ik + t_ij`.
- For an empty tuple intersection the factor is the zero module and the constant section `ℝ → 0`
  is not injective; the bijectivity statement is false there, as it must be, and the coordinate
  cochain is forced to vanish.
- For the repeated tuple `(a,a)` the intersection is `U_a`, the same factor as the tuple `(a)`; the
  native complex keeps both factors and the differential `δc(a,a) = c(a) − c(a) = 0` on them.
- On a disconnected open set (not an intersection of a good cover) the locally constant sections
  are `ℝ²`, so the constant section is not surjective; connectedness of the good-cover intersections
  is what the bijection uses.

**Augmentation is a separate, conditional comparison.** For the actual terminal object `T=⊤` of
`Opens M`, consume Tau Ceti's `cechAugmentation U hT P`. Its degree-zero component followed by the
projection indexed by `a : Fin 1 → ι` is exactly `P.map (hT.from (∏ᶜ fun j : Fin 1 => U (a j))).op`
(`cechAugmentation_f_zero_comp_π`). Specialize this component equation to the locally constant,
smooth-function, and additive-circle sheaves. Do not infer from this coordinate isomorphism that
the augmentation is a quasi-isomorphism. Tau Ceti's criterion `quasiIsoAt_cechAugmentation_zero_iff`
says the degree-zero statement holds exactly when the presieve sheaf condition holds, and the full
statement additionally needs exactness of the native Čech complex in each positive degree; prove
those hypotheses at the later good-cover/fine-sheaf comparison where they apply. A fixed-cover
augmentation for an arbitrary presheaf or arbitrary cover is not automatically a quasi-isomorphism
(Stacks Project, Lemma 9.2, Tag 01EG, p. 10, and Lemma 11.6, Tag 01ET, p. 15).

*Needs:* Tau Ceti `TauCeti.CategoryTheory.cechAugmentation`,
`TauCeti.CategoryTheory.cechAugmentation_f_zero_comp_π`,
`TauCeti.CategoryTheory.quasiIsoAt_cechAugmentation_zero_iff`; the preceding native complex.

**Checks.**

- For the one-member cover `(X)`, augmentation is restriction along the identity and sends
  `s ↦ s` in degree zero.
- For a good cover of `S¹` with constant ℝ coefficients, the global-sections complex, concentrated in degree
  zero, has zero degree-one cohomology, but the Čech complex has `H¹=ℝ`; full quasi-isomorphism fails.
- For the smooth real sheaf on that circle cover, the partition-of-unity contraction gives
  `H¹=0`; its degree-zero sections are exactly the glued smooth functions.

**Refinement maps and homotopies.** Consume Tau Ceti's refinement maps of native Čech complexes
in the following generality, which every Čech complex of this section keeps. Fix universes u, u′,
v′, w, a topological space `X : Type u`, and an abelian category `A : Type u′` with
`Category.{v′} A` and `CategoryTheory.Limits.HasProducts.{w} A`; let P be any presheaf on
`Opens X` with values in A, and let `U : ι → Opens X` and `V : κ → Opens X` be indexed open covers
with `ι κ : Type w`. A refinement function `r : κ → ι` with inclusions `V a ≤ U (r a)` is a
morphism `FormalCoproduct.mk _ V ⟶ FormalCoproduct.mk _ U` of formal coproducts, and
`TauCeti.CategoryTheory.cechComplexMap P` sends it to the cochain map from the native complex of U
to that of V whose factor at a tuple j is the factor at `r ∘ j` restricted to the smaller
intersection (`TauCeti.CategoryTheory.cechComplexMap_f_π`). Consume its identity, composition and
naturality laws (`TauCeti.CategoryTheory.cechComplexMap_id`,
`TauCeti.CategoryTheory.cechComplexMap_comp`, `TauCeti.CategoryTheory.cechComplexMap_naturality`),
the homotopy between the maps of two refinement functions of the same covers
(`TauCeti.CategoryTheory.cechComplexMapHomotopy`) and their resulting equality on Čech cohomology
(`TauCeti.CategoryTheory.cechComplexHomologyMap_eq`), the identification of the Čech complex after
a change of coefficients along an additive functor into another preadditive category with these
products that preserves the products indexed by tuples
(`TauCeti.CategoryTheory.cechComplexFunctorMapIso`), and the diagram of degree-n Čech cohomology
over a system of covers indexed by a preorder in which the cover at j refines the cover at i
whenever `i ≤ j` (`TauCeti.CategoryTheory.cechCohomologyDiagram`). None of these uses a sheaf
condition, exactness of infinite products or a manifold, and repeated indices are retained. On a
manifold with B6.0's hypotheses, the smooth good covers ordered by existence of a refinement
function form such a system, and they are cofinal among all open covers by
`exists_smoothGoodCover_refining`. TopologicalSheafCohomology's cover-colimit Čech cohomology on
arbitrary and compact spaces and its derived comparison are not needed here and are not targets
here.

*Needs:* Mathlib `CategoryTheory.cechComplexFunctor`, `CategoryTheory.Limits.FormalCoproduct`,
`CategoryTheory.Limits.HasProducts`; Tau Ceti `TauCeti.CategoryTheory.cechComplexMap`,
`TauCeti.CategoryTheory.cechComplexMap_f_π`, `TauCeti.CategoryTheory.cechComplexMap_id`,
`TauCeti.CategoryTheory.cechComplexMap_comp`, `TauCeti.CategoryTheory.cechComplexMap_naturality`,
`TauCeti.CategoryTheory.cechComplexMapHomotopy`, `TauCeti.CategoryTheory.cechComplexHomologyMap_eq`,
`TauCeti.CategoryTheory.cechComplexFunctorMapIso`, `TauCeti.CategoryTheory.cechCohomologyDiagram`;
B6.0's `exists_smoothGoodCover_refining` for cofinality.

**Checks.**

- For the cover `U = (X, X)` with two copies of X and `V = (X)`, the two refinement functions
  r: `0 ↦ 0` and s: `0 ↦ 1` induce different cochain maps `T_r`, `T_s` (they pick different
  degree-zero factors) but the same map `H⁰ = P(X) → P(X)`, the identity. With constant ℤ
  coefficients and the degree-zero cochain `(2,5)`, `T_r(2,5) = 2` and `T_s(2,5) = 5`, so a
  homotopy H from `T_r` to `T_s` in Mathlib's convention `T_r − T_s = dH + Hd` sends `δ(2,5)` to
  `2 − 5 = −3`, whatever its construction. The finite alternating insertion formula
  `(hα)_(j₀…j_p)=Σ_(a=0)^p (-1)^a α_(r j₀…r j_a,s j_a…s j_p)|_(V_j₀∩…∩V_j_p)`, from degree p+1
  on U to degree p on V, satisfies `T_s−T_r=δh+hδ` instead (Stacks Project, §15, Tag 09UY, p. 24,
  displayed insertion formula, with this sign convention): `hδ(2,5)=(δ(2,5))_(0,1)=5−2=3`, so h
  is a homotopy from `T_s` to `T_r`, and `−h` is one from `T_r` to `T_s`.
- Refinement commutes with the coordinate identification: a coordinate cochain supported on
  nonempty intersections of a good cover pulls back to one supported on nonempty intersections of
  the finer good cover.
- On the discrete two-point space take `P(∅)=ℤ` and `P(U)=0` for every nonempty U, with
  identity restriction on ∅ and zero restrictions into it. On the cover by the two singletons,
  `C⁰=0`, `C¹=ℤ²` on tuples `(0,1),(1,0)`, and `ker d¹={(a,−a)}`, so `H¹=ℤ`.
  This class survives refinement because the singleton cover refines every cover and composites
  back to it induce the identity on cohomology. By contrast the constant presheaf ℤ has
  `C⁰=ℤ²`, `C¹=ℤ⁴`, ranks `d⁰=1`, `d¹=3`, and `H¹=0` on that same cover.
- On the ℕ-indexed repeated cover of a point with coefficients in `ModuleCat ℚ`, `C⁰=ℚ^ℕ`
  and a refinement selects exactly its indexed coordinates. Finite-dimensional ℚ-vector spaces
  have no such product, so the product hypothesis excludes that coefficient category without
  excluding infinite covers.

**Coefficient maps and the connecting morphism.** Distinguish the two stalk-exact sequences
`0 → ℤ_const → ℝ_const → (ℝ/ℤ)_const → 0` and
`0 → ℤ_const → C∞(ℝ) → C∞(ℝ/ℤ) → 0`. Here the subscript const denotes the sheaf of locally
constant functions, while C∞ denotes smooth functions; identify ℝ/ℤ with `Additive Circle` by
`t mod ℤ ↦ exp(2πit)`. Inclusion of locally constant functions into smooth functions gives a
morphism from the first sequence to the second, with identity on ℤ_const. Construct the native
Čech coefficient maps and the connecting maps δ_const and δ_sm by local lifts, with the
alternating-Čech sign. Prove, in every degree q, the naturality square
`δ_sm ∘ H^q(j) = δ_const : H^q(M;(ℝ/ℤ)_const) → H^(q+1)(M;ℤ_const)`, where j is that inclusion
and the vertical map on the target is the identity. Under the good-cover comparison for constant
coefficients, δ_const is AlgebraicTopology Stage 6.1's singular Bockstein β; the smooth sequence
is related to β only through `H^q(j)`. In degree one this gives the flat-bundle characteristic
class, with the dual-character cocycle and holonomy convention of B6.4. Do not assert that
`H^q(j)` is an isomorphism. Exactness of the smooth sequence is stalkwise; use local logarithms
and the good-cover/fine-sheaf hypotheses where cochain lifts and comparisons require them
(Nicolaescu, Theorem 7.5.28, p. 326, for natural connecting maps, and Remark 8.2.2,
pp. 350–351, for the smooth sequence). On good covers, local logarithms on contractible
intersections supply the smooth lifts; constant sheaf sections lift as constant functions. These
are different lifting arguments, and neither assumes surjectivity on arbitrary open sections.

*Needs:* the preceding sheaf exactness, native complex and refinement maps; B6.0; the
constant-sheaf/singular comparison below; AlgebraicTopology Stage 6.1's coefficient Bockstein.

**Čech–de Rham and Čech–singular comparisons.** Build Čech cochains, refinement and comparison with
singular integral cohomology on smooth manifolds using B6.0's locally finite smooth good covers
(Meinrenken, Theorem 3.17, p. 37; Nicolaescu, Theorem 7.5.34 and Corollary 7.5.35, p. 328,
and Theorem 7.5.38, p. 329). In
the double complex `Č^p(U;S^q)` use `D=δ+(-1)^p d_sing` and both edge inclusions. Require
coefficient naturality for ℤ, ℝ and ℝ/ℤ and exact compatibility with connecting maps. Consume
Tau Ceti's smooth singular chains (`TauCeti.SmoothSimplex`, `TauCeti.smoothSingularSubcomplex`) and
DifferentialGeometry 8.3–8.4's `smoothToSingular` and `chainIntegral` for
the map of double complexes from the Čech/de Rham complex to the Čech–smooth-singular complex.
Prove that native singular subdivision and `singularSubdivisionHomotopy` factor through
`smoothToSingular` as `S∘ι=ι∘S∞` and `P∘ι=ι∘P∞`: their affine-simplex pushforwards are smooth and
compatible on faces. Use Tau Ceti's `TauCeti.fullSimplex` and its identification
`TauCeti.fullSimplexEquivStdSimplex` with Mathlib's `Convexity.StdSimplex` for
these factorizations. Prove the smooth small-chain theorem using these operators. Each horizontal
row, augmented by cover-small cochains on M, is exact simplexwise: it is the augmented Čech complex
on the nonempty set of cover indices containing that small simplex. Restriction along the natural
inclusion `smoothToSingular` gives a map from the Čech–continuous-singular to the
Čech–smooth-singular double complex.

The following are targets here, with their hypotheses, not consumed from DifferentialGeometry:

- *Smooth restriction on intersections.* On every open subset W of a T2 σ-compact finite-dimensional
  smooth manifold, restriction from all real singular cochains to smooth cochains (the dual of
  `smoothToSingular`) is a quasi-isomorphism, and so is restriction from all cochains to cover-small
  cochains for an open cover of W; both follow from DifferentialGeometry 8.3's smoothing chain
  homotopies and AlgebraicTopology Stage 3.2's small-chain theorem applied on W, and products of
  real modules preserve exactness. Hence the induced total map of double complexes is a
  quasi-isomorphism, by the Čech-degree filtration, finite in every total degree.
  *Needs:* DifferentialGeometry 8.3; AlgebraicTopology Stage 3.2; products of real modules and
  the bounded-in-each-total-degree double-complex comparison.
- *Naturality of chain integration.* For a smooth map `f : M → N`, a smooth chain c on M and a form
  η on N, `chainIntegral (f_* c) η = chainIntegral c (f^* η)`; `chainIntegral` is DifferentialGeometry
  8.4's, and its column-zero square with the de Rham differential is Stokes for chains
  (`SmoothSimplex.integral_mextDeriv`).
  *Needs:* DifferentialGeometry 8.4's simplex integral and pullback formula; no fundamental class.
- *One de Rham comparison.* The cohomology comparison produced by the double complex agrees with
  DifferentialGeometry 8.4's `deRhamHom`, including the coefficient and sign normalization; there is
  one de Rham comparison.
  *Needs:* Tau Ceti `TauCeti.homotopyOperator`, `TauCeti.deRhamCohomology`; DifferentialGeometry
  8.4; B6.0's contractions, the native Čech
  coordinate comparison and the preceding integration-naturality target.
- *Fundamental-class pairing.* For a closed oriented M, `∫_M η = ⟨deRhamHom [η], [M]_ℝ⟩`, where
  `[M]_ℝ` is the real image of AlgebraicTopology Stage 6.3's integral fundamental class for the
  orientation local system compared with the smooth orientation by Stage 6.3's tangent-orientation
  comparison, and `∫_M` is Tau Ceti's top-form integral `TauCeti.integralTopForm`. Route: both
  sides are
  natural and additive, and agree on a small top-dimensional simplex by Stage 6.3's local generator
  using DifferentialGeometry 8.4's chain Stokes formula and AlgebraicTopology Stage 6.3's
  normalization of the local fundamental class.
  *Needs:* Tau Ceti `TauCeti.integralTopForm`; DifferentialGeometry 8.4; AlgebraicTopology Stage
  6.3's local generators,
  tangent-orientation comparison and fundamental class; the preceding equality of de Rham maps.

Prove the real-constant-coefficient Čech–de Rham isomorphism using the specified smooth contractions
and partition-of-unity double-complex maps, with refinement naturality. Write the two edge cochains
explicitly: a global q-form restricts to the `p=0` column, and a locally constant real p-cochain is
included as a constant `q=0` form. Check horizontal restriction and vertical de Rham differential
separately, then verify the total sign `D=δ+(-1)^p d` makes both inclusions cochain maps. The
vertical contraction and horizontal partition-of-unity contraction give the two comparison
directions; state their chain homotopies and refinement/coefficient naturality instead of
postulating an abstract isomorphism. Identify the horizontal row with the native fixed-cover Čech
complex above before using its augmentation or refinement; identify the vertical column with the
actual smooth de Rham resolution on that intersection. The integer-to-real and real-to-circle
connecting squares use these same edge maps and the pinned exponential/Bockstein sign consumed by
B6.2–B6.4. Pin the actual cochain maps and inverse homotopies by contracting each vertical column
with `dK+Kd=1−ι∘ev_q` and each horizontal row by the partition of unity. Prove the finite-degree
homological perturbation/totalization lemma for these contractions and its explicit zig-zag
formula, including smooth parameter dependence. For the continuous Čech–singular double complex use
AlgebraicTopology Stage 3.2's small-chain comparison; for the smooth one use the preceding smooth
subdivision theorem for the restriction from all cochains to cover-small cochains. An exact de Rham
form therefore maps to a Čech coboundary; export this implication and the explicit cochain maps.
Consume AlgebraicTopology Stage 6.1's coefficient long exact sequence and Bockstein on its actual
absolute/relative singular cochain complexes, including `0→ℤ→[×2]ℤ→F₂→0` and `0→ℤ→ℝ→ℝ/ℤ→0` on
arbitrary spaces/pairs. Prove the good-cover/sheaf comparison commutes with those maps, with
naturality and the exponential normalization above. In degree one, export the explicit value of the
comparison on a cover-small loop: for a Čech 1-cocycle `c` with locally constant coefficients, the
image singular class evaluates on a loop subdivided into pieces lying in cover members, crossing
from member i to member j at each subdivision point, to the sum of the `c_ij` over the crossings
(a crossing in the reverse direction contributes `c_ji = −c_ij`). B6.4 identifies this sum with a
holonomy character. The comparison is a statement about cochains and connecting maps; it does not
pass through the fundamental group, and no Hurewicz theorem is used or restated here.

**Checks.**

- On `S¹` with the good cover by three arcs, the Čech 1-cocycle of the locally constant integer
  sheaf with value 1 on one overlap and 0 on the others generates `Ȟ¹ = ℤ`, and the comparison sends
  it to the generator of `H¹(S¹;ℤ)` evaluating to 1 on the oriented circle; the de Rham edge sends
  `dθ/(2π)` to the same class.
- The sign `D = δ + (−1)^p d`: for a 0-cochain of 1-forms `(ω_i)`, the bidegree `(1,2)` component
  of `D²ω` is `δ(dω) − d(δω) = 0` because δ and d commute; with `D = δ + d` it would be `2δdω`,
  nonzero for `ω` equal to `x dy` on one chart of `ℝ²` and 0 on another.
- An exact form `η = dα` on M maps to the Čech coboundary of `(α|_{U_i})` plus a zig-zag; on `S¹`
  the form `dθ` is not exact and maps to the nonzero class above.
- The fundamental-class pairing on `S¹` with `η = dθ` gives `2π` on both sides (DifferentialGeometry
  8.5's `circleLoop` acceptance), and on `ℂP¹` with the Hopf curvature gives `2π` (B6.2).
- On `S¹`, let e be the integral class evaluating to 1 on the positively oriented circle. Then
  the smooth function `z ↦ z` has `δ_sm(z ↦ z)=−e`: with `t=θ/(2π)` and successive arcs
  `0→1→2→0`, choose local logarithms whose differences at the crossings are `0, 0, −1`
  (the branch on the first arc is `t−1` near the final crossing). Their sum is `−1`.
  Also `Df=δf+df` for the local logarithms f, so `[δf]=−[df]` in the total complex;
  `df=dθ/(2π)` integrates to 1. The identity function is not a locally constant section and
  not a singular 0-cocycle.
- On a constant function `z ↦ exp(2πia)`, the constant-sequence connecting class and the smooth
  connecting class are both zero, using the global lift a. In fact `β⁰=0` on `S¹`, since
  `H⁰(S¹;ℝ) → H⁰(S¹;ℝ/ℤ)` is surjective.
- On `S²`, `H¹((ℝ/ℤ)_const)=0` but `H¹(C∞(ℝ/ℤ))=ℤ` by smooth-real acyclicity and
  `H²(S²;ℤ)=ℤ`; the vertical map is `0→ℤ`, not an isomorphism.
- The degree-one evaluation on `S¹` with the three-arc cover and the integer cocycle of the first
  Check: the loop once around in the positive direction crosses `0→1`, `1→2`, `2→0` and evaluates
  to `1 + 0 + 0 = 1`, the value of the generator on the oriented circle; a loop that enters `U₁`
  from `U₀` and returns the same way evaluates to `1 − 1 = 0`, as a null-homotopic loop must.

*Needs:* B6.0; Mathlib `cechComplexFunctor`, `constantSheaf`, `constantSheafAdj`, `Sheaf.H`,
`smoothSheafAddCommGroup`, `smoothSheafCommGroup`; Tau Ceti `cechAugmentation`,
`TauCeti.CategoryTheory.cechComplexMap`,
`singularSubdivisionHomotopy`, `smallSingularChainHomotopyEquiv`, `TauCeti.integralTopForm`,
`TauCeti.homotopyOperator`, `TauCeti.deRhamCohomology`, `TauCeti.smoothSingularSubcomplex`;
DifferentialGeometry §§8.3 and 8.4; AlgebraicTopology Stages 3.2, 6.1, 6.3.

### B6.2 The first Chern class and the classification of circle bundles

Define `c₁(P)` using the exponential connecting map on the transition cocycle for the
**dual-character** associated line. With the comparison fixed in B6.1, use the fundamental-class
pairing of B6.1 on the orbit manifold `ℂP¹ = S³/Circle` of B1.4, oriented by the quotient
orientation of the Conventions and AlgebraicTopology Stage 6.3's tangent-orientation comparison:
`∫_(ℂP¹)η=⟨deRhamHom[η],[ℂP¹]_ℝ⟩`.
The integral is Tau Ceti's `TauCeti.integralTopForm`; the class is the real image of
Stage 6.3's integral fundamental class. Prove that the parametrization `z ↦ [1:z]` of B1's Examples
preserves orientation from `ℂ` with `du∧dv` (`z = u + iv`), and compute the Hopf curvature in it as
`2 du∧dv/(1+|z|²)²`. Prove the Hopf normalization `⟨c₁(Hopf),[ℂP¹]⟩ = 1` as a
theorem and prove circle-bundle classification by `H²(M;ℤ)`: `c₁` is a bijection from isomorphism
classes of principal circle bundles to `H²(M;ℤ)`, natural under pullback. Tensor, dual and pullback
give sum, negation and pullback. Construct tensor products of bundles **with connection** and prove
curvature/holonomy addition and coherent associativity/unit (Nicolaescu, Remark 8.2.2,
pp. 350–351, for the exponential classification, with the dual-character sign fixed here).

- The normalized first Chern class classifies circle bundles and is natural under smooth pullback.
- Tensor product, dual and the trivial bundle give sum, negation and zero in integral cohomology.
- Tensor product with connection adds curvatures and multiplies holonomies, coherently with the
  unit and associativity isomorphisms.

**Checks.**

- The quotient orientation at `[1:0]`: the fundamental field at `(1,0)` is `∂_(y₁)`; the lifts of
  `∂_u, ∂_v` along `z ↦ (1,z)/√(1+|z|²)` are `∂_(x₂), ∂_(y₂)`, horizontal because `ω_(1,0) = dy₁`;
  and `(∂_(x₁), ∂_(x₂), ∂_(y₂), ∂_(y₁))` is an even permutation of `(∂_(x₁), ∂_(y₁), ∂_(x₂), ∂_(y₂))`.
  So `(∂_u, ∂_v)` is positive and `z ↦ [1:z]` preserves orientation. Along this parametrization
  `z₁` is real, so `Im(dz̄₁∧dz₁) = 0`, and `Im(dz̄₂∧dz₂) = 2 du∧dv/(1+|z|²)²`; hence
  `∫_(ℂP¹)F = ∫_ℂ 2 du dv/(1+|z|²)² = 2π`. The opposite orientation gives `−2π` and
  `⟨c₁(Hopf),[ℂP¹]⟩ = −1`.
- The identification with the unit `S²`: along `z ↦ [1:z]` the map `(2z̄₁z₂, |z₁|²−|z₂|²)` is
  `(2z/(1+|z|²), (1−|z|²)/(1+|z|²))`, sending `(∂_u, ∂_v)` at `z = 0` to `(2∂_X, 2∂_Y)` at the north
  pole, a positive frame for the outward-normal-first orientation of `S²`; with first coordinate
  `2z₁z̄₂` instead, the image would be `(2∂_X, −2∂_Y)`, negative. Hence `F = ½ dvol` on the unit
  `S²`, as `∫F = 2π = ½·4π` and F is a constant multiple of `dvol` by `U(2)`-invariance.
- `⟨c₁(Hopf),[ℂP¹]⟩ = 1` with the dual character; the standard-character line `O(−1)` has `−1`;
  the Hopf curvature integrates to `2π` and `F/(2π)` integrates to 1, consistent with B6.3.
- The integer representative `−(δφ)_ijk/(2π)` for `g_ij = exp(iφ_ij)`: for the line with cocycle
  `g_ij` the class is `(δφ)/(2π)`, and the dual line has cocycle `g_ij⁻¹`, hence the sign.
- The trivial bundle has `c₁ = 0`; `c₁(P ⊗ Q) = c₁(P) + c₁(Q)` and `c₁(P^*) = −c₁(P)`, tested on
  `Hopf ⊗ Hopf` (class 2) and `Hopf ⊗ Hopf^*` (trivial).
- Pullback along a constant map gives `c₁ = 0`; pullback of the Hopf bundle along a degree-d map
  `S² → S²` has class d.

*Needs:* B1.3, B1.4, B2.5, B3.3, B4.1, B6.1; AlgebraicTopology Stage 6.3;
Tau Ceti `TauCeti.integralTopForm`; DifferentialGeometry 8.4.

### B6.3 Rank-one Chern–Weil

Prove rank-one Chern–Weil: `c₁(P)_ℝ=[F/(2π)]` under DifferentialGeometry 8.4's `deRhamHom`,
identified with the Čech comparison by B6.1. A prescribed closed real two-form F is circle
curvature iff its class divided by `2π` lies in the integral image. Prove adjustment of a chosen
connection by a global one-form and the equivalent integral-period criterion on singular
two-cycles (Nicolaescu, Remark 8.2.2, pp. 350–351, for the integral/de Rham comparison;
the curvature adjustment uses B3.1 and the exact-form criterion of B6.1).

**Checks.**

- On the unit `S²`, `F = c·dvol` is a circle curvature iff `4πc ∈ 2πℤ`, that is `c ∈ ½ℤ`; `c = ½`
  is the Hopf connection and `c = 1/3` is excluded.
- Changing the connection by a one-form a changes F by da, leaving the class unchanged; on `T²` the
  constant forms `F=c dx∧dy` are curvatures exactly when `2πc ∈ ℤ`, since their period is
  `4π²c`. For `c=1/(2π)`, that period is `2π` and the Chern number is 1; for `c=1/(4π)`
  they are π and 1/2, so the latter is excluded.
- The period criterion on a torsion class: a flat bundle with nonzero torsion `c₁` has `F = 0`,
  all periods zero, and real class zero (B6.4), so the period criterion decides realizability of F,
  not the bundle.

*Needs:* B6.1, B6.2; DifferentialGeometry 8.4.

### B6.4 Flat circle bundles

Flat circle bundles with connection are classified by `H¹(M;ℝ/ℤ)`. Construct the class from B5.2
and B1.3: a flat connection has parallel local sections over the members of a good cover (B5.2),
whose transition functions `g_ij = exp(iφ_ij)` are locally constant, and the class of the flat
bundle is the Čech class `[−φ/(2π)]` of its dual-character cocycle in the locally constant sheaf
`(ℝ/ℤ)_M`, carried to singular `H¹(M;ℝ/ℤ)` by B6.1's comparison. Prove that it is well defined (a
change of parallel sections changes φ by a locally constant 0-cochain), natural under pullback, and
a bijection from isomorphism classes of flat circle bundles with connection: a locally constant
cocycle glues, by B1.3, a bundle whose local sections are declared parallel, and the resulting
connection is flat. On connected based M, B5.2's dictionary identifies the same isomorphism
classes with `Hom(π₁(M),ℝ/ℤ)`, conjugation being trivial for the abelian circle; prove that the two
classifications agree, by the subdivided-loop holonomy formula of the Conventions: B6.1's
degree-one evaluation of `[−φ/(2π)]` on a loop γ is the holonomy character
`h(γ) = arg hol(γ)/(2π)`, and the evaluation of the principal cocycle's class `[φ/(2π)]` is
`−h(γ)`. Use the groupoid or product over components otherwise. Their Chern class is
`β(h)` for the holonomy convention fixed above. Flatness exists on a fixed bundle iff its real Chern
class is zero. Prove the kernel of `H²(M;ℤ) → H²(M;ℝ)` is the universal-coefficient subgroup
`Ext(H₁(M;ℤ),ℤ)`. It equals the torsion subgroup when `H₁(M;ℤ)` is finitely generated; prove that
specialization using universal coefficients. No finite-generation-free identification with torsion
is asserted (Kolář–Michor–Slovák, Theorem 11.7(7), for flat local trivializations;
AlgebraicTopology Stage 6.1's coefficient sequence and universal coefficients supply the
cohomological calculation).

**Checks.**

- On `S¹`, flat circle bundles with connection are `Hom(ℤ,ℝ/ℤ) = ℝ/ℤ`, the holonomy `−a mod 1` of
  the connection `a dθ` (B5.0), and all have `c₁ = 0`.
- On the two-arc cover of `S¹`, the locally constant cocycle `g₀₁ = exp(2πia)` on one component of
  the overlap and 1 on the other has subdivided-loop holonomy `1·exp(−2πia)`, character `h = −a`;
  the principal class `[φ/(2π)]` evaluates on the loop to `a − 0 = a = −h` and the dual-character
  class `[−φ/(2π)]` to `h`, so the dual-character cocycle is the one whose class is the holonomy
  character. Using `g_ij` in place of `g_ij⁻¹` in the loop formula would reverse both signs.
- On the lens space `L(n,1)`, the flat bundle with holonomy character `exp(2πik/n)` has
  `c₁ = k·u` (B7), torsion of order `n/gcd(n,k)`, and zero real class.
- `ker(H²(ℤ)→H²(ℝ)) = ker(H²(ℤ)→Hom(H₂,ℤ)) = Ext(H₁,ℤ)` because `Hom(H₂,ℤ)→Hom(H₂,ℝ)` is injective;
  for a space with `H₁ = ℚ` the kernel `Ext(ℚ,ℤ)` is torsion-free and uncountable, so finite
  generation is needed for the identification with torsion.

*Needs:* B1.3, B5.2, B6.1, B6.2; AlgebraicTopology Stage 6.1.

### B6.5 Fixed curvature and the torsor of connections

If a fixed curvature F has a realization, its bundle-with-connection isomorphism classes form a
torsor for `H¹(M;ℝ/ℤ)`. On a fixed underlying bundle with a curvature-F connection `A₀`, the
equal-curvature gauge classes form a torsor for `H¹_dR(M;ℝ)/(2π·image of H¹(M;ℤ))`. The chosen
origin `A₀` identifies it with that group by `[A]↦[A−A₀]`; replacing `A₀` by `A₁` translates
coordinates by `−[A₁−A₀]`. Prove the exact-sequence relationship retaining torsion classes and the
distinction between bundle and connection isomorphisms. The proof tensors two realizations with
one dual to produce a flat difference, then uses B6.4; on a fixed bundle, B4.2 identifies gauge
shifts with closed one-forms of periods in `2πℤ` (Nicolaescu, Remark 8.2.2, pp. 350–351,
combined with the natural exact sequence of Theorem 7.5.28, p. 326).

- Tensoring by a flat bundle acts freely and transitively on realizations of a fixed curvature.
- On a fixed bundle, differences from a reference connection are closed one-forms modulo the
  integral-period lattice precisely when curvature agrees.
- Changing the reference connection translates coordinates by the negative of its difference;
  the coefficient exact sequence relates this quotient to all flat-bundle classes.

**Checks.**

- On `S¹` with `F = 0`, the gauge classes of flat connections on the trivial bundle are
  `H¹_dR(S¹)/2πℤ = ℝ/2πℤ`, parametrized by the holonomy; the change of origin from `A₀ = 0` to
  `A₁ = a dθ` subtracts `[a dθ]`.
- On `T²` the torsor in period coordinates is `(ℝ/2πℤ)²`; in angular coefficients `(a,b)`
  it is `(ℝ/ℤ)²`. Multiplication by `2π` relates these coordinates, matching B4's Examples.
- On `L(n,1)` with `F = 0`, bundle-with-connection classes form `ℤ/n` (torsion bundles, each with
  one flat connection up to gauge since `H¹_dR = 0`), so the two torsors differ: the first has n
  elements and the second one.

*Needs:* B4.2, B6.2–B6.4.

### B6.6 Lattice local systems and affine torus bundles

Generalize the exponential/Čech theory to an integral rank-n lattice local system Λ and its
associated real vector bundle. Construct the torus bundle `(Λ⊗ℝ)/Λ`, its sheaf of smooth sections,
and the affine torus bundle torsors with fixed lattice local system Λ; morphisms induce the identity
on Λ. Prove their characteristic class classification by singular cohomology with local
coefficients `H²(M;Λ)`. Construct Čech cohomology of the locally constant sheaf Λ and its natural
comparison with AlgebraicTopology's singular local-system cohomology carrier, compatible with the
exponential connecting map. For additive transition sections pinned by `s_j=s_i+t_ij`, fix
the characteristic class as the negative connecting class `−δ[t]`, so rank one agrees with
the dual-character convention of B6.2. The proof of the exponential-sequence classification
(Nicolaescu, Remark 8.2.2, pp. 350–351) applies in local integral frames: the vector-section
sheaf is fine by Example 7.5.31, p. 327, and its kernel is the locally constant lattice sheaf.
Prove triviality iff the class vanishes, refinement/naturality and the
locally constant `GL_n(ℤ)` transition rule. This owns the topological torus-bundle obstruction for
IntegrableSystems; its symplectic/Lagrangian obstruction is owned there.

- Integral changes of local frame preserve the lattice and descend to smooth torus-bundle charts.
- Torsor transition cocycles glue, and changing local sections changes them by a coboundary;
  the negative connecting class gives the stated classification with fixed Λ.
- The class is natural under pullback and refinement, vanishes precisely on the trivial torsor,
  and has the circle normalization in rank one.

**Checks.**

- For the trivial rank-one system `Λ = ℤ` the torus bundle is the circle bundle `ℝ/ℤ`, and the class
  in `H²(M;ℤ)` is `c₁` of B6.2 (the two classifications agree).
- For Λ the Möbius local system over `S¹` (monodromy −1), `H²(S¹;Λ) = 0`, so every affine torus
  bundle with this local system is trivial as a torsor, although the local system itself is not.
- If lifts of an additive transition cocycle have `δt=1 ∈ ℤ`, its characteristic cocycle is
  −1; in rank one `φ=2πt` gives `−δφ/(2π)=−1` as in B6.2. In rank zero both sheaves and
  the characteristic group are zero, so there is exactly one torsor class.
- The transition rule: a change of local integral basis acts by `GL_n(ℤ)` on the fibre coordinates
  and is locally constant; a transition in `GL_n(ℝ) ∖ GL_n(ℤ)` does not preserve Λ.

*Needs:* B6.1, B6.2; AlgebraicTopology Stage 6.1 (local coefficients).

### Examples

Circle bundles and connections on the two-torus, the Hopf bundle, the trivial flat bundle with
nontrivial holonomy, and the torsion circle bundles on lens spaces of B7.

### Dependencies

B6.0 uses HopfRinow Layers 1–2 and Tau Ceti's existence of metrics and homotopy operator. B6.1
uses B6.0, Mathlib's sites and smooth sheaves, Tau Ceti's Čech augmentation and refinement maps, subdivision, flasque
sheaves, forms, top-form integration and de Rham cohomology, DifferentialGeometry Layer 8 and AlgebraicTopology Stages 3.2, 6.1, 6.3; nothing of B1–B5. B6.2–B6.6
use B1–B5 and B6.1; B6.2 also uses B1.4's Hopf quotient and the affine parametrizations of B1's
Examples.

## Layer 7: Acceptance examples and dependency order

B1 precedes B2; B3 uses B1–B2 and generic differential forms. B4 follows B3. B5 uses B3–B4,
universal covers and Lie subgroup theory. B6.0–B6.1 use differential forms, smooth partitions of
unity and the cohomological/convex-neighbourhood suppliers independently of B1–B5. The
circle-bundle and connection items B6.2–B6.6 consume B1–B5 as specified above, singular cohomology
and the de Rham comparison, while B6.0–B6.1 build the Čech/sheaf comparison and
convex-neighbourhood results from HopfRinow. B1's Hopf test uses B1.4's quotient theorem, B1.1's
descent and Tau Ceti's sphere quotient `TauCeti.ComplexProjectiveSpace 1` with its
homogeneous-ratio atlas; the `Projectivization` carrier is not consumed. The local curvature
identities and flat classification can be developed independently of B6's integral theory.

### Examples

In addition to the examples already named, compute circle bundles and connections on the
two-torus, the trivial flat bundle with nontrivial holonomy, and a torsion circle bundle on a lens
space with nonzero integral class and zero real class. For the flat connection on `p*Hopf` fixed
below, with holonomy `ζ=exp(2πi/n)`, compute full holonomy `μ_n` and trivial restricted holonomy;
its full holonomy reduction is the `S³` covering and its restricted reduction has base `S³`. For
the character `exp(2πik/n)`, prove that full holonomy is `μ_(n/gcd(n,k))` and the covering
underlying the full reduction is `S³/μ_gcd(n,k)`, which is also the base of the restricted
reduction. Use these to test the tensor/pullback operations and the distinction between curvature,
integral class and holonomy. Consume Tau Ceti's existing lens-space manifold and
fundamental-group APIs (`LensSpace`, `LensSpace.fundamentalGroupMulEquiv`); construct on the native
`LensSpace n ![1,1]` carrier a CW structure with one cell in each degree 0–3, with explicit
characteristic maps. The one-cell loop is γ below; choose the two-cell generator so its boundary is
n times that loop, and prove `d₁=d₃=0`. Compute `H²` and the Bockstein from these cellular
complexes and AlgebraicTopology's universal-coefficient/coefficient-LES maps. Prove the
cellular-to-singular comparison commutes with Bocksteins by dualizing AlgebraicTopology Stage 4's
degreewise-free integral chain-homotopy comparison and comparing the coefficient short exact
sequences and lifted coboundaries. The residue of the dual two-cell cochain fixes the `ℤ/n`
identification. For `L(n,1)`, `n≥2` (and `n≥3` for a sign-distinguishing test), use the explicit
loop `γ(t)=[exp(2πit/n)w₀]` and `χ(γ)=1/n mod ℤ`. For the projection `p:L(n,1)→ℂP¹`, compute
`u=p^*c₁(Hopf)` as the class corresponding to 1 in this fixed `ℤ/n` identification: compute the
explicit pullback Hopf transition cocycle through B6.1 and compare it to the dual two-cell cocycle.
This is a calculation, not a definition of the generator. The pullback Hopf bundle is
`(S³×Circle)/μ_n`, with `(v,λ)~(vζ,ζ⁻¹λ)`. Construct its equivariant isomorphism to `p*Hopf` by
`[(v,λ)]↦([v],vλ)`, with right action `[(v,λ)]·μ=[(v,λμ)]`, and prove projection, action and chart
identities. Construct a flat connection and calculate its holonomy along γ as ζ. Prove
independently that `β(χ)=u`, tying the torsion sign to Hopf's value. The flat principal bundle with
holonomy `exp(2πik/n)` has `c₁=k u` in the dual-character convention. This is the torsion sign test
in addition to the Hopf test.

**Checks.**

- The map `[(v,λ)] ↦ ([v],vλ)` is well defined: `(vζ,ζ⁻¹λ) ↦ ([vζ], vζζ⁻¹λ) = ([v], vλ)`; with the
  relation `(vζ,ζλ)` it would not be.
- For `k = 1` the image of `ℤ/n → Circle` is `μ_n`, the kernel is trivial, the holonomy bundle is
  `S³ → L(n,1)` itself; for general k the image is `μ_(n/g)` with `g = gcd(n,k)`, the kernel is
  `ℤ/g`, and the holonomy bundle is `S³/μ_g`.
- `β(χ) = u` for `χ = 1/n mod ℤ`: a real lift of the cellular cocycle `χ` has coboundary `n·(1/n) = 1`
  on the two-cell, the dual two-cell generator; the opposite orientation of the two-cell would give
  `−u`, which is why `n ≥ 3` is needed to detect the sign.
- `c₁(p*Hopf) = u` has order n, nonzero in `H²(L(n,1);ℤ) = ℤ/n` and zero in `H²(L(n,1);ℝ) = 0`:
  nonzero integral class, zero real class, zero curvature for the flat connection.

### Dependencies

The lens-space calculations use B1.3, B5.2 and B6.1–B6.4; Tau Ceti's `LensSpace` and
`LensSpace.fundamentalGroupMulEquiv`; AlgebraicTopology Stage 4's cellular-to-singular comparison
and Stage 6.1's coefficient sequence. The Hopf bundle and its affine parametrizations are those of
B1.4 and B1's Examples.

## Downstream consumers

GeometricQuantization consumes B3–B6 for prequantum bundles and connection-preserving lifts, B2 for
Hermitian `L²` spaces and B4.2's bundle maps covering base diffeomorphisms; it owns polarized
sections and quantization operators. [HamiltonianReduction](../SymplecticGeometry/HamiltonianReduction/README.md)
consumes B1.1's descent, B1.4's quotients and homogeneous spaces, and B3–B5 for gauge spaces and
curvature moment maps. [LieGroupoidsPoisson](../LieGroupoidsPoisson/README.md) consumes B1.0's
fibre products and kernel bundles over Tau Ceti's regular fibres and kernel distributions, B1.1's
division and descent on presented bundles, B1.4's
quotient atlas, B2's complexification, B3.2's Atiyah bundle sequence, B5.2's flat-bundle dictionary
and countability theorem; the Lie algebroid/groupoid structures and their integrations are owned
there. [IntegrableSystems](../SymplecticGeometry/IntegrableSystems/README.md) consumes B1.5's
Ehresmann trivialization and B6.1/B6.6's Čech comparison and affine torus classification.
ComplexKahlerGeometry K5 consumes B2's `L²` construction and B2.1's complexification comparison,
its 2.5 consumes B6's scalar good-cover comparison, and its K7.2 compares the
Fubini–Study class with B6.2's Hopf class through B6.3. DGFloer Layer 1 consumes B1.4's free
proper quotients. OperatorAlgebraDynamics consumes B5.2's countability theorem.
CharacteristicClasses and TopologicalKTheory consume the circle-bundle classification and the
frame-bundle groupoid equivalence. SmoothBundlesConnections, Part II consumes B1–B7 together
with ComplexKahlerGeometry K5a and K7.1 for the Yang–Mills variational calculus, the transport of
the Hopf bundle along K7.1's comparison of `TauCeti.ComplexProjectiveSpace 1` with the
`Projectivization` carrier and the Hurewicz identification of B6.4's dictionary.

## Scope and ownership

This roadmap owns, on Tau Ceti's principal bundles and smooth fibre bundles with a manifold fibre
(Exact supplier contracts): the open restriction of regular fibres, the transverse fibre product of
smooth maps and the smooth local frames of the pulled-back kernel bundle of a submersion, all
without a Hausdorff hypothesis on the total space (B1.0); the presentation of a principal bundle by a given total space,
its converse for free actions whose orbits are the fibres of a submersion, smooth descent along the
projection of a presented bundle, the fibre product `P ×_M P` with smooth division on it, and the
restriction of bundle isomorphisms (B1.1); products of principal bundles and the conversion of left
actions into right actions (B1.2); the classification of principal bundles by their cocycles and
nonabelian Čech H¹ (B1.3); the slice theorem for proper
actions, free proper quotients, the characterization of principal bundles given by their total
space as such quotients, homogeneous spaces `G/H` and the properness of the principal right
action (B1.4); Ehresmann connections and Ehresmann's fibration theorem (B1.5); associated,
frame, tensor, dual, Hom and complexified bundles, reductions and extensions of the structure group,
and the adjoint bundle (B2); fibre metrics and the Hilbert space `L²(E,h,μ)` of sections of a
finite-rank bundle with all its functoriality (B2); principal connections, the Atiyah sequence as a
vector-bundle sequence, induced covariant derivatives (B3); curvature, exterior covariant
derivatives and the gauge group (B4); horizontal lifts, the reconstruction of connections from smooth
transport, holonomy groups, Ambrose–Singer, the holonomy reductions, the flat-bundle dictionary
and the countability of the fundamental group of a connected second-countable manifold (B5);
smooth good covers, the identification of the native Čech complex of a good cover in locally
constant, smooth and circle coefficients, the vanishing of Mathlib's `Sheaf.H` in positive degrees
for soft sheaves on paracompact Hausdorff spaces, the softness of smooth functions and of sheaves of
modules over them, the Čech–de Rham and Čech–singular comparisons on good
covers, and the integral theory of circle bundles and lattice torus bundles (B6), with the Hopf
bundle over Tau Ceti's sphere quotient `ℂP¹ = S³/Circle`, the agreement of B1.4's quotient smooth
structure on it with the real structure underlying Tau Ceti's homogeneous-ratio atlas, and the Hopf
normalization stated on that orbit manifold (B1.4, B6.2, B7).

It leaves to named roadmaps: time-dependent flows, distributions and Frobenius, densities,
integration over smooth chains, the de Rham homomorphism and theorem, and the volume of the round
circle to [DifferentialGeometry](../DifferentialGeometry/README.md) (Layers 4 and 8, and 3.5,
5.5, 12.1, 12.4);
the exponential map, adjoint representation, closed-subgroup theorem and immersed Lie subgroups
(the carrier `integralSubgroup`) to [LieGroups](../RepresentationTheory/LieGroups/README.md)
(Layers 0–2, 4); singular cohomology, cup and cap products, coefficient sequences and the
Bockstein, orientation local systems and fundamental classes, and the projectivization topology
to [AlgebraicTopology](../AlgebraicTopology/README.md) (Stages 3.2, 6.1, 6.3); the Levi-Civita
connection, geodesics, the exponential map, normal neighbourhoods, the local logarithm and the Gauss
lemma to the completed [HopfRinow](../../Completed/HopfRinow/README.md) roadmap (Layers 1–2), as
implemented in Tau Ceti; the universal cover's
manifold structure to Tau Ceti and the [UniversalCovers](../../Completed/UniversalCovers/README.md)
roadmap. Two roadmaps that consume this one are never its suppliers:
[DGFloer](../DGFloer/README.md) consumes B1.4 and owns the degree-one Hurewicz isomorphism, and
[ComplexKahlerGeometry](../ComplexKahlerGeometry/README.md) consumes B2–B4 and B6 and owns the
projective charts, complex structure and complex orientation of `ℂP¹` on the `Projectivization`
carrier and the comparison of that carrier with Tau Ceti's sphere quotient
`TauCeti.ComplexProjectiveSpace` (K7.1), together with the density line, the real Hodge star, the
elliptic and Sobolev theory of bundle-valued forms and the compact real Hodge theorem (K5a).
Everything that would need those results is left to SmoothBundlesConnections, Part II, which begins
where this roadmap stops: the transport of the Hopf bundle and its normalization along K7.1's
comparison to the `Projectivization` carrier, with matching orientations; the identification of the
degree-one singular group `H¹(M;A)` with `Hom(π₁(M),A)` through the Hurewicz isomorphism and its
agreement with the holonomy dictionary of B6.4; and the Yang–Mills energy on a closed Riemannian
manifold with its formal adjoints, first and second variations, gauge-fixed elliptic operator,
conformal scaling and stationary circle connections. Algebraic vector bundles on schemes are
[AlgebraicVectorBundles](../AlgebraicVectorBundles/README.md)'s objects; no analytification or
algebraic-to-topological comparison is asserted here.

Mathlib already provides smooth vector bundles and
[`CovariantDerivative`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Geometry/Manifold/VectorBundle/CovariantDerivative/Basic.html#CovariantDerivative),
its `addOneForm` and `difference` API, and smoothness classes. Tau Ceti supplies curvature
operators and their basic linearity and Bianchi results; principal bundles as a mixin on
fibre-bundle data, smooth fibre bundles with a manifold fibre and their charted total space, the
smooth division map, descent along the projection, the vertical tangent spaces, equivariant
diffeomorphisms, pullbacks and the gluing of group-valued cocycles; regular fibres and the kernel
distribution of a submersion; continuous fibre norms, continuous local orthonormal frames by
Gram–Schmidt and the orthogonal and unitary frame bundles of a bundle with fibre inner products;
differential forms with the wedge, the exterior derivative, the homotopy
operator, integration of top forms, de Rham cohomology and the existence of Riemannian metrics;
the maps of native Čech complexes induced by refinements of covers, with their laws, the homotopy
between the maps of two refinements, the change of coefficients and the diagram of Čech
cohomology over a system of covers;
and complex projective space as the circle quotient of the unit sphere, with its homogeneous-ratio
charts, its complex atlas and the real structure underlying a complex manifold.
Consume those objects, supplying principal/associated-bundle bridges and missing general bundle
operations here.

Consumers that build on these layers and own what lies beyond them:
[LieGroupoidsPoisson](../LieGroupoidsPoisson/README.md) owns the Lie algebroid bracket on the
Atiyah bundle, its integration by the gauge groupoid, the constant-rank theorem, the bracket
naturality for related vector fields and the smooth-subbundle API, and consumes B1.0, B1.1, B1.4,
B2, B3 and B5; [HamiltonianReduction](../SymplecticGeometry/HamiltonianReduction/README.md) owns
the gluing of symplectic forms on slice charts, its orbifold reduction theorem, Sobolev completions
of gauge groups and Coulomb slices over a surface (R5); GeometricQuantization owns polarized
sections and quantization operators; [IntegrableSystems](../SymplecticGeometry/IntegrableSystems/README.md)
owns the symplectic and Lagrangian torus-bundle obstruction; FourManifolds (F5) and
InstantonFloerTheory (IF1) own the self-dual and anti-self-dual energy comparisons, the BPST
solution, instanton moduli, nonlinear gauge slices and their stabilizers; TopologicalSheafCohomology
owns Čech cohomology as a cover colimit on arbitrary and compact spaces and its comparison with
derived global sections; OperatorAlgebraDynamics consumes the countability theorem of B5.2 for its
topological groupoid layer.

Kept variants: the Čech complex used here is Mathlib's native fixed-cover complex on a smooth good
cover, identified degreewise with coordinate cochains, not a cover-colimit Čech cohomology; the
holonomy groups carry the immersed Lie-group topology, never the subspace topology of `G`; the
`L²` space is parametrized by an explicit fibre metric and a Borel measure, never by a density
alone; the Hopf bundle is the orbit projection onto the orbit manifold `S³/Circle` of B1.4, which
is Tau Ceti's `TauCeti.ComplexProjectiveSpace 1`, with its unit-sphere identification descended
from `S³`, whereas the Hopf map `z ↦ ℂ·z` onto the projective line of complex lines and that
carrier's comparison with the unit sphere are [RiemannianGeometry](../RiemannianGeometry/README.md)
R3.3c's, a consumer of this roadmap.

## Exact supplier contracts

| Supplier | Exact interface consumed |
| --- | --- |
| Mathlib, at the pin | `FiberBundle`, `FiberBundleCore`, `Trivialization` (with `Bundle.Trivialization.restrictPreimage`, `Bundle.Trivialization.localFrame`), `Bundle.TotalSpace`, `VectorBundle`, `ContMDiffVectorBundle`, `ContMDiffVectorBundle.pullback`; `GroupLieAlgebra`, `LieGroup`; `Manifold.IsSubmersionAt`, `Manifold.IsSubmersion`, `Manifold.IsSmoothEmbedding`; `MulAction.instChartedSpaceQuotient` (properly discontinuous actions only); `CovariantDerivative`, `CovariantDerivative.addOneForm`, `CovariantDerivative.difference`, `CovariantDerivative.leviCivitaConnection`; `IsContinuousRiemannianBundle`, `Bundle.ContinuousRiemannianMetric`, `EMetricSpace.ofRiemannianMetric` (which requires `T3Space`); `Circle`, `Circle.exp`, `FundamentalGroupoid`, `FundamentalGroup`; `MeasureTheory.Lp`, `MeasureTheory.L2.inner_def`, `MeasureTheory.Lp.dense_hasCompactSupport_contDiff`, `MeasureTheory.MemLp.exists_hasCompactSupport_eLpNorm_sub_le`, `MeasurableEmbedding.subtype_coe`, `map_comap_subtype_coe`; `InnerProductSpace.toDual`, `InnerProductSpace.ofCoreOfTopology`; `Matrix.GeneralLinearGroup`, `Matrix.linftyOpNormedRing`, `CFC.sqrt` with `Matrix.PosSemidef.inv_sqrt` and `Matrix.PosSemidef.det_sqrt`; `CategoryTheory.constantSheaf`, `CategoryTheory.constantSheafAdj`, `CategoryTheory.cechComplexFunctor`, `CategoryTheory.Limits.FormalCoproduct`, `CategoryTheory.Limits.isTerminalTop`, `CategoryTheory.Sheaf.H`; `smoothSheafCommGroup`, `smoothSheafAddCommGroup` and `smoothSheafAddCommGroup.compLeft`. |
| Tau Ceti, at the pin | `TauCeti.PrincipalBundle` with `Bundle.Trivialization.IsEquivariant`, `Bundle.Trivialization.coordChange_eq_mul`, `TauCeti.PrincipalBundle.division`, `TauCeti.PrincipalBundle.trivializationOfSection` and the instances `TauCeti.PrincipalBundle.trivial` and `TauCeti.PrincipalBundle.pullback` (`Topology/FiberBundle/Principal/Basic.lean`); `TauCeti.ContMDiffFiberBundle`, `TauCeti.ContMDiffFiberBundle.trivial`, `TauCeti.ManifoldTotalSpace`, `TauCeti.ManifoldTotalSpace.homeomorph`, `TauCeti.ManifoldTotalSpace.isManifold`, `TauCeti.ManifoldTotalSpace.contMDiff_proj`, `TauCeti.ManifoldTotalSpace.contMDiff_comp_proj_iff` and `TauCeti.ManifoldTotalSpace.existsUnique_contMDiff_comp_proj_eq` (`Geometry/Manifold/FiberBundle/Basic.lean`), `TauCeti.ManifoldTotalSpace.isSubmersion_proj` (`Geometry/Manifold/FiberBundle/Submersion.lean`); `TauCeti.PrincipalBundle.contMDiffFiberBundle_iff`, `ContMDiff.totalSpaceMk_smul`, `ContMDiff.division`, `TauCeti.PrincipalBundle.contMDiffOn_trivializationOfSection`, `TauCeti.PrincipalBundle.ker_mfderiv_proj_eq_range_mfderiv_totalSpaceMk_smul_one`, `TauCeti.PrincipalBundle.mfderiv_totalSpaceMk_smul_injective` and `TauCeti.PrincipalBundle.finrank_ker_mfderiv_proj` (`Geometry/Manifold/FiberBundle/Principal.lean`), `TauCeti.PrincipalBundle.diffeomorphOfEquivariant` (`Geometry/Manifold/FiberBundle/Principal/Equivariant.lean`); `TauCeti.ContMDiffFiberBundle.pullback` and `TauCeti.ManifoldTotalSpace.contMDiff_pullback_iff` (`Geometry/Manifold/FiberBundle/Pullback/Basic.lean`); `TauCeti.fiberBundleCoreOfGroupCocycle`, `TauCeti.principalBundle_fiberBundleCoreOfGroupCocycle`, `TauCeti.homeomorphOfCohomologous`, `TauCeti.contMDiffFiberBundle_fiberBundleCoreOfGroupCocycle` and `TauCeti.diffeomorphOfCohomologous` (bundles glued from group-valued cocycles); `TauCeti.exists_regularFiber_smoothEmbedding`, `TauCeti.regularFiberChartedSpace`, `TauCeti.isManifold_regularFiber`, `TauCeti.isSmoothEmbedding_coe_regularFiber`, `TauCeti.range_mfderiv_coe_regularFiber`, `TauCeti.RegularFiber.exists_diffeomorph_apply_eq_self` and `TauCeti.exists_diffeomorph_regularFiber_regularLevel_apply_eq_self` (regular fibres of `C^m` maps, `1 ≤ m`, over interior values, with no separation hypothesis); `PartialDiffeomorph.fiberProductEquation`, `PartialDiffeomorph.isRegularPoint_fiberProductEquation_iff` and `PartialDiffeomorph.finrank_ker_mvfderiv_fiberProductEquation` (local equations of transverse fibre products); `TauCeti.IsContMDiffDistribution`, `TauCeti.IsDistributionFrameOn`, `Manifold.IsSubmersion.isContMDiffDistribution_ker_mfderiv`, `Manifold.IsSubmersion.contMDiffVectorBundle_ker_mfderiv`; `TauCeti.ContinuousFiberNorm` (`Topology/VectorBundle/Riemannian/Hermitian.lean`), `Bundle.Trivialization.orthonormalBasis`, `Bundle.Trivialization.continuous_orthonormalBasis` and `Module.Basis.exists_continuous_local_orthonormalBasis` (`Topology/VectorBundle/GramSchmidt.lean`: continuous local orthonormal frames by Gram–Schmidt, over any `RCLike` field); `TauCeti.OrthonormalFrameBundle`, `Bundle.Trivialization.orthonormalFrameBundle`, `TauCeti.OrthonormalFrameBundle.exists_trivialization` and `TauCeti.OrthonormalFrameBundle.associatedHomeomorph` (`Topology/VectorBundle/OrthonormalFrame/Basic.lean`); `TauCeti.SmoothBundleForm` with its fixed-coefficient specialization, `ContinuousAlternatingMap.pairedWedge`, `TauCeti.bracketWedge`, `TauCeti.CurvatureForm`, `TauCeti.mextDeriv`, `TauCeti.homotopyOperator` on `M × Icc 0 1`, `TauCeti.integralTopForm` and `TauCeti.integralTopForm_mextDeriv_eq_zero`, `TauCeti.deRhamCohomology`, `TauCeti.fullSimplex` and `TauCeti.fullSimplexEquivStdSimplex`, `TauCeti.SmoothSimplex` and `TauCeti.smoothSingularSubcomplex` (smooth singular chains), `TauCeti.poincarePairing`, `TauCeti.riemannianVolumeForm`, `TauCeti.nonempty_contMDiffRiemannianMetric`; `TauCeti.fundamentalVectorField` and `TauCeti.isMIntegralCurve_mulInvariantExp_smul_smul` (`Geometry/Lie/FundamentalVectorField.lean`); `leftInvariantDerivationLieEquivGroupLieAlgebra`, `mulInvariantExp`, `lieExp_eq_mulInvariantExp`, `TauCeti.extChartPartialDiffeomorph`, `TauCeti.isLocalDiffeomorphAt_of_mfderiv_eq`; `CovariantDerivative.curvatureOperator` and its Bianchi and linearity results; `TauCeti.contMDiffOn_maximalIntegralCurve`, `ODE.exists_contDiffOn_localFlow`, `ODE.exists_contDiffAt_picard_solution` (whose zero-field base-parameter hypothesis is honoured in B5.0); `TauCeti.Manifold.riemannianExp`, `TauCeti.Manifold.riemannianLog`, `TauCeti.Manifold.IsNormalDomain` and `TauCeti.Manifold.IsNormalDomain.contMDiffOn_riemannianLog`; `TauCeti.riemannianVolume`; `Matrix.linftyOpTopologicalSpace` (Tau Ceti's `L∞`-operator topology on matrices); `TauCeti.UniversalCover` with its `ChartedSpace` and `IsManifold` instances; `TauCeti.LensSpace`, `TauCeti.LensSpace.fundamentalGroupMulEquiv`; `TauCeti.ComplexProjectiveSpace`, `TauCeti.ComplexProjectiveSpace.mk` and `TauCeti.ComplexProjectiveSpace.mk_eq_mk_iff` (`Topology/ComplexProjectiveSpace/Basic.lean`), `TauCeti.ComplexProjectiveSpace.ratio`, `TauCeti.ComplexProjectiveSpace.affineParam`, `TauCeti.ComplexProjectiveSpace.affineChart` and `TauCeti.ComplexProjectiveSpace.affineChart_transition` (`Topology/ComplexProjectiveSpace/Charts.lean`), `TauCeti.ComplexProjectiveSpace.contDiffOn_affineChart_transition` and the instances `TauCeti.ComplexProjectiveSpace.instChartedSpace` and `TauCeti.ComplexProjectiveSpace.instIsManifold` (`Geometry/Manifold/Instances/ComplexProjectiveSpace/Basic.lean`), and `IsManifold.restrictScalars_of_ne_zero` (`Geometry/Manifold/Complex/Analytic.lean`: a complex manifold modelled on `𝓘(ℂ, E)` is, with the same charts, a real smooth manifold modelled on `𝓘(ℝ, E)`); `TauCeti.CategoryTheory.cechAugmentation` and `TauCeti.CategoryTheory.cechAugmentation_f_zero_comp_π`, `TauCeti.CategoryTheory.quasiIsoAt_cechAugmentation_zero_iff`, `TauCeti.CategoryTheory.cechComplexMap` with `TauCeti.CategoryTheory.cechComplexMap_f_π`, `TauCeti.CategoryTheory.cechComplexMap_id`, `TauCeti.CategoryTheory.cechComplexMap_comp` and `TauCeti.CategoryTheory.cechComplexMap_naturality`, `TauCeti.CategoryTheory.cechComplexMapHomotopy` and `TauCeti.CategoryTheory.cechComplexHomologyMap_eq` (`CategoryTheory/Sites/SheafCohomology/Cech/Basic.lean`: refinement maps of native Čech complexes and their homotopies), `TauCeti.CategoryTheory.cechComplexFunctorMapIso` (`Cech/Coefficients.lean`: change of coefficients), `TauCeti.CategoryTheory.cechCohomologyDiagram` (`Cech/Colimit.lean`: Čech cohomology over a system of covers); `TauCeti.singularSubdivisionHomotopy`, `TauCeti.smallSingularChainHomotopyEquiv`; `TauCeti.Topology.isFlasque_of_injective` and `TauCeti.Topology.subsingleton_H_succ_of_isFlasque` (injective abelian sheaves are flasque, and flasque sheaves have no higher `Sheaf.H`); the smooth quotient construction for discrete actions in `Geometry/Manifold/Instances/Quotient.lean`. |
| DifferentialGeometry | 3.5 (time-dependent flows), 4.1–4.3 (distributions, integral manifolds and the local Frobenius theorem on the native carriers), 5.5 (densities and `integralDensity`), 8.3 (smooth chains, `smoothToSingular` and the smoothing theorem with its chain homotopies, under T2, σ-compact, finite-dimensional hypotheses), 8.4 (`simplexFace`, `chainIntegral`, `SmoothSimplex.integral_mextDeriv`, `deRhamHom`), 8.5 (`deRhamEquiv`, `circleLoop`), 12.1 (`volume_circle`), 12.4 (`riemannianDensity`). Its Layers 0, 1 and 6, 5.2–5.4, 9.1's pairing and 12.1's existence of metrics are realized by the Tau Ceti declarations of the preceding row and are consumed from there. |
| LieGroups | Layer 0 (`lieExp`, one-parameter subgroups), Layer 1 (`Ad`, `ad`), Layer 2 (the closed-subgroup theorem and embedded Lie subgroups), Layer 4 (`integralSubgroup`, `IsImmersedLieSubgroup`). |
| AlgebraicTopology | Stage 3.2 (the small-chain theorem for an open cover), Stage 4 (cellular chains and the cellular-to-singular comparison as a chain-homotopy equivalence), Stage 6.1 (absolute and relative singular cochains, the coefficient long exact sequence and the Bockstein for `0→ℤ→ℝ→ℝ/ℤ→0` and `0→ℤ→[×2]ℤ→F₂→0`, universal coefficients), Stage 6.3 (the integral orientation local system, the tangent-orientation comparison and the fundamental class of a closed oriented manifold). |
| HopfRinow (completed) | Layer 1 (the geodesic flow and `exp_p`), Layer 2 (normal neighbourhoods, `log_p` on a normal ball, the Gauss lemma, radial minimization), as implemented in Tau Ceti: `TauCeti.Manifold.riemannianExp`, `TauCeti.Manifold.riemannianLog`, `TauCeti.Manifold.IsNormalDomain` and the Gauss lemma of `Geometry/Manifold/Riemannian/Geodesic/Gauss/Basic.lean`. |
| UniversalCovers (completed) | the universal cover's path model, its deck group and the identification of the deck group with `π₁`, as implemented in Tau Ceti. |

Every declaration named in this table is consumed, never restated.

## References

- S. Kobayashi and K. Nomizu, *Foundations of Differential Geometry*, volume I, Interscience,
  1963: Ch. I §5 (principal bundles), Ch. II §1 (connections), §2 (existence), §3 (parallelism),
  §4 (holonomy groups), §5 (curvature form and structure equation), §7 (reduction theorem,
  Theorem 7.1), §8 (Theorem 8.1, Ambrose–Singer), §9 (flat connections), Appendix 4 (arcwise
  connected subgroups). Formulas are translated to the determinant-style wedge normalization above.
- I. Kolář, P. W. Michor and J. Slovák, [*Natural Operations in Differential Geometry*](https://www.mat.univie.ac.at/~michor/kmsbookh.pdf),
  Springer, 1993: §9.2 (Ehresmann's fibration theorem), §9.3 (connections on fibre bundles), §9.6
  (flat connections), Theorem 9.8 and §9.9 (parallel transport and completeness), §9.11 (the
  Ambrose–Singer generalization), §§10.2–10.3, 10.5, 10.7, 10.9, 10.11–10.14 (principal and
  associated bundles, homogeneous spaces, reductions, the bundle of gauges), §§11.1–11.8, 11.10,
  11.13, 11.15 (principal connections, curvature, local descriptions, covariant derivatives,
  holonomy Theorem 11.7, induced connections); Theorem 10.18(1)–(2), pp. 98–99, §11.1,
  pp. 99–100, and Theorem 11.2, p. 101 (tangent/vertical bundles, splittings and curvature);
  proof of Theorem 9.11, Step 4, p. 85 (countability of the manifold fundamental group).
- E. Meinrenken, [*Group actions on manifolds*](https://www.math.utoronto.ca/mein/teaching/LectureNotes/action.pdf),
  lecture notes: Theorem 1.21 (free proper quotients) and Theorem 1.25 (slice theorem for proper
  actions).
- J. M. Lee, *Introduction to Smooth Manifolds*, 2nd ed., Springer, 2013: Corollary 5.14 and
  Proposition 5.38 (regular level sets), Theorem 21.10 (quotient manifold theorem), Theorem 21.17
  (homogeneous spaces).
- J. M. Lee, *Introduction to Riemannian Manifolds*, 2nd ed., Springer, 2018: Lemma 6.16 and
  Theorem 6.17 (uniformly normal and geodesically convex neighbourhoods).
- U. Schreiber and K. Waldorf, [*Parallel transport and functors*](https://arxiv.org/abs/0705.0452),
  arXiv:0705.0452v5 (25 August 2014): Proposition 4.7, p. 30, with proof in Appendix B.4,
  pp. 63–66, and Theorem 5.8, p. 39, for B5.1. These are the preprint's locators;
  the journal publication is J. Homotopy Relat. Struct. 4 (2009).
- D. S. Freed, [*Classical Chern–Simons theory, Part 1*](https://arxiv.org/abs/hep-th/9206021),
  Adv. Math. 113 (1995): §1, equations (1.5), (1.8)–(1.10), (1.13)–(1.16), for connections, curvature,
  Bianchi, and equations (1.18)–(1.19), p. 9, for gauge transformations.
- The Stacks Project, [*Cohomology of Sheaves*](https://stacks.math.columbia.edu/download/cohomology.pdf),
  §9, Tags 01ED–01EG, pp. 9–10 (ordered-tuple Čech complex and augmentation);
  Lemma 11.6, Tag 01ET, p. 15 (acyclic-cover comparison); §15, Tag 09UY, p. 24 (refinement
  homotopies), for B6.1.
- J.-P. Demailly, [*Complex Analytic and Differential Geometry*](https://www-fourier.univ-grenoble-alpes.fr/~demailly/manuscripts/agbook.pdf),
  author's manuscript, version of 21 June 2012: Chapter IV, Definition (4.9), Example (4.10) and
  Example (4.12), p. 204, Proposition (4.14) and Theorem (4.15), p. 205 (soft sheaves and their
  acyclicity), Lemma (4.18) and Corollary (4.19), p. 205 (modules over a soft sheaf of rings), for
  B6.1.
- L. I. Nicolaescu, [*Lectures on the Geometry of Manifolds*](https://academicweb.nd.edu/~lnicolae/Lectures.pdf),
  author manuscript dated 21 February 2026: Theorem 7.5.28, p. 326; Example 7.5.31 and
  Proposition 7.5.32, p. 327; Theorem 7.5.34 and Corollary 7.5.35, p. 328; Theorem 7.5.38,
  p. 329; Remark 8.2.2, pp. 350–351; Definition 10.2.30 and Proposition 10.2.31,
  pp. 487–488; Theorem 10.2.36(a)–(b), p. 490. The B2 arbitrary-measure extensions are
  proved from the native measure-theoretic suppliers; the source's analytic statements use
  metric volume. The lattice-coefficient specialization in B6.6 uses local integral frames.
