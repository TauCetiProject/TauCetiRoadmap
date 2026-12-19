# Roadmap: canonical tensor deformations of local systems

**Summary.** This roadmap constructs a canonical semisimplification of
finite-rank complex flat bundles on compact Kähler manifolds, and a
polynomial family of flat connections from each bundle to that
semisimplification. The construction is a functor and preserves sums,
tensor products, duals and holomorphic pullback. It then descends the
construction to smooth proper algebraic Deligne–Mumford stacks by
projective hypercovers. It is the analytic foundation for the geometric
braided-functor proof of braid semisimplicity.

SmoothBundlesConnections supplies smooth bundles, connections, curvature
and transport. ComplexKahlerGeometry supplies bundle-valued elliptic
estimates and scalar Kähler identities; the harmonic-metric and
local-system identities are built here. SchemeAndStackFoundations and
ResolutionOfSingularitiesCharacteristicZero supply the algebraic
construction ingredients, with the specific projective hypercover and
differential-geometric descent built here. Generic finite-index semisimplicity transfer is
RepresentationTheory/InductionRestriction §5.4.

Layer 0 constructs the flat-bundle and harmonic operators. Layer 1
proves formality and constructs nilpotent extensions. Layer 2 obtains
canonical representatives and their polynomial deformation. Layer 3
constructs and descends along projective hypercovers. Layer 4 supplies
the continuity of parallel transport needed by the geometric consumer.

The analytic assertions below are construction targets, not consequences
of scalar Hodge theory alone. The harmonic-metric existence route is the
continuity proof of Wu–Zhang; the compact-Kähler harmonic-bundle and
coefficient formality arguments follow Simpson and Godfard. The source
notes expand the proof contracts; this README remains the specification.

## Conventions

- Coefficients are ℂ, rank is finite, and connections are smooth.
  On a compact Kähler manifold use the actual `IsKahler` structure and
  the bundle-valued form and differential-operator carriers of the
  existing geometric roadmaps. Flatness is the vanishing of curvature.
- Semisimplicity refers to the associated finite-dimensional monodromy
  module. It does not mean unitarity or a chosen decomposition of the
  underlying smooth vector bundle.
- Extend D and D′ to graded differential operators on bundle-valued
  forms, with the usual Koszul signs. Negative-degree form spaces are
  zero. Composition of Hom-valued forms includes wedge multiplication.
- A harmonic metric is geometric data satisfying the harmonic-bundle
  equation, not a `Prop` placeholder saying a desired decomposition
  exists. Metric choices are compared before the canonical operators
  or deformation are asserted to be independent of them.
- The stack target is smooth proper algebraic DM over ℂ. Work with its
  analytic/differentiable realization and actual equivariant bundles
  on étale charts. No claim that every such stack is Kähler or has a
  finite étale projective cover is used.

## Layer 0: flat bundles and canonical operators

### 0.1 Flat bundles, local systems and finite extensions

Consume flat bundle morphisms, sums, tensor/dual/Hom connections and
pullbacks from SmoothBundlesConnections B3.3,B4.1. Consume B5.2's
flat-frame/monodromy equivalence with `FundamentalGroupoid` representations,
including its morphisms and inverse construction. Use
ComplexKahlerGeometry §4.4 for the componentwise finite-rank assembly
and its smooth/holomorphic/local-system comparisons, with no uniform
rank bound imposed across disconnected components. Prove only the
remaining comparison of these native equivalences with tensor, dual
and finite extension filtrations needed below; retain their actual
basepoint conjugation and pullback maps.

Every finite-dimensional monodromy module has a finite composition
filtration. Transport it to flat subbundles, choose smooth splittings
for the construction, and express the connection by semisimple
diagonal blocks and strictly triangular off-diagonal one-forms.
The filtration and splitting are proof data; general flat morphisms
are not required to preserve an arbitrary chosen filtration.

*Needs:* SmoothBundlesConnections B3.3,B4.1,B5.2;
ComplexKahlerGeometry §4.4; native finite-dimensional modules,
submodules and composition filtrations. Those existing suppliers own
the flat-frame/local-system dictionary; this section owns the finite
extension adapters and their compatibility with the dictionary.

### 0.2 Harmonic metrics and metric-independent D′,D″

For a semisimple complex local system on a compact Kähler manifold,
construct a harmonic metric. Make contact with the reductive monodromy
criterion, the positive-Hermitian-form model of GLₙ(ℂ)/U(n), and the
equivariant harmonic-map formulation. Build the required existence and
regularity argument, including its nonlinear elliptic
estimates and treatment of normalization by flat automorphisms.
Do not infer existence from a scalar Green operator, and do not assert
unqualified uniqueness of the metric itself.

Use the explicit continuity-method route of Wu–Zhang 2304.10800v1
§2, specialized to flat complex bundles, as follows. Construct the
self-adjoint metric defect ψ_K and metric-compatible ∇_K=∇−ψ_K;
harmonicity is ∇_H*ψ_H=0. Normalize the scalar direction by a
Poisson solution with integral-zero right side. Solve
∇_(Kf_ε)*ψ_(Kf_ε)=ε log f_ε for 0<ε≤1 on the
positive-self-adjoint Sobolev cone, including the actual initial
solution, elliptic linearization, Fredholm index-zero and openness.
Prove C⁰ log bounds imply C¹ and higher elliptic bounds. If the L²
log norm diverges on a simple bundle, normalize, take the weak H¹/
strong L² limit, construct its spectral-gap projections, and bootstrap
them to smooth invariant subbundles, contradicting simplicity. Prove
closedness away from zero and convergence at ε=0; assemble the
semisimple direct sum. For the converse use the second fundamental
form and trace/integration to split each invariant subbundle.

The [continuity source check](HARMONIC_METRIC_CONTINUITY_SOURCE_CHECK.md)
expands these eight analytic targets and records the exact metric-change
formulas and source shorthand corrections. It provides a read existence
route; Simpson's metric-independent harmonic-bundle operators below
still require their own Kähler proof and source comparison.

Write D=∇_H+ψ_H, θ=ψ_H^(1,0) and θ†=ψ_H^(0,1).
Construct D′=∂_H+θ† and D″=∂̄_H+θ with the ∂ and ∂̄ Leibniz symbols;
their wedge terms need not have the same type as those symbols.
Use the compact-Kähler harmonic-bundle Bochner argument, starting from
flatness and harmonicity, to prove D′²=D″²=0 and D′D″+D″D′=0
on forms; D²=0 is the original flatness assumption. Prove the operators
are independent of harmonic-metric choices and commute with flat
bundle maps, tensor products, duals and holomorphic pullbacks between
compact Kähler manifolds. In the unitary case compare them with the
ordinary type components; the general case is not reduced to that case.

*Needs:* §0.1; SmoothBundlesConnections B2.2,B3.3,B4.1;
ComplexKahlerGeometry §§5.4,5.7,5.10,6.1; native Hermitian forms and
bundle-valued elliptic estimates. The harmonic existence and
local-system Kähler identities are targets here, with Simpson 1992
§§1–2 and Corlette 1988 as source contracts;
Wu–Zhang 2304.10800v1 §2 provides the independently read continuity route.

## Layer 1: formality and nilpotent extension completion

### 1.1 DD′ lemma and a tensor dg-category zigzag

Use L=ω∧−, Λ=L*, and the nonnegative convention Δ_A=AA*+A*A.
Prove [Λ,D′]=i(D″)*, [Λ,D″]=−i(D′)* and
Δ_D=2Δ_(D′)=2Δ_(D″), using §0.2's harmonic-bundle relations
and the unitary trivial-line sign check. Establish the common
harmonic kernel and commutation of the smooth Green operators with D
and D′. These are coefficient identities, not consequences of scalar
Kähler identities alone.

For semisimple flat E prove: if α is killed by D and D′ and lies
in the image of either operator, then α=DD′β for a form β two
degrees lower. With the displayed conventions take β=2iΛGα:
prove Pα=0 and α=DD*Gα=2iDD′ΛGα. Degrees 0 and 1 give α=0.
The [operator specification](LOCAL_SYSTEM_DDPRIME_OPERATOR_SPEC.md)
records the required geometric, domain and signed algebraic steps.

Use forms in Hom(E,F) as the dg-category morphism complexes for
semisimple flat E,F. Construct the D′-closed subcomplex with
differential D and the D′-cohomology category with zero differential.
Show D induces zero on D′ cohomology. Prove both arrows
Ω•←ker D′→H•_(D′) are quasi-equivalences, and prove compatibility
with composition, tensor product, duals, sums and holomorphic pullback.
The result is stronger than formality of the scalar de Rham algebra.

*Needs:* §§0.1–0.2; ComplexKahlerGeometry §§5.7,5.10;
native cochain complexes and cohomology; the dg-category/composition
and Hom-valued wedge constructions, owned here.

### 1.2 Nilpotent Maurer–Cartan extension categories

Complete the semisimple dg-category under finite nilpotent extensions.
An object consists of a semisimple (E,D) and an End(E)-valued one-form
η with Dη+η∧η=0, admitting a finite D-stable splitting in which η
is strictly triangular. Construct the independence of the splitting.
For a homogeneous Hom-valued form f of degree j from (E,η) to (F,ξ),
the differential is Df+ξ∧f−(−1)ʲf∧η. Prove its square is zero,
the signed composition identity and the tensor/dual filtrations.

Construct the analogous completion of the D′-closed and cohomology
categories. Prove the zigzag's completed arrows are quasi-equivalences
by induction on finite extension length, with comparison maps and
tensor/dual/pullback compatibility. Construct the comparison to all
flat bundles, not only filtration-preserving morphisms.

*Needs:* §1.1 and §0.1; native finite filtrations and complex cohomology;
the finite nilpotent extension/quasi-equivalence proof, owned here.

## Layer 2: canonical representatives and polynomial deformation

### 2.1 Normalized representatives on the actual smooth bundle

Describe H⁰ of the normalized completion explicitly: its objects
satisfy Dη+η²=0 and D′η=0, and its morphisms are D-flat maps f with
fη=ξf. Describe the cohomology completion by nilpotent degree-one
classes u with u²=0 and flat maps intertwining those classes.

Prove the completed arrows induce isomorphisms of these ordinary
categories with all flat bundles. Transport an essentially-surjective
representative onto the given underlying bundle, and use full
faithfulness on its identity map to prove actual uniqueness of D and
η. Thus every ∇ has a unique normalized decomposition ∇=D+η,
and forgetting η gives a functorial semisimplification. Give tensor,
dual, sum and holomorphic-pullback comparisons with their coherence.

*Needs:* §§1.1–1.2,0.1–0.2; native equivalences and bundle isomorphisms.

### 2.2 Canonical η_h and the polynomial degree bound

For h∈ℂ take the unique normalized representative η_h of h[η] in
D′ cohomology. Prove ∇_h=D+η_h is flat, ∇₁=∇, ∇₀=D, and each
parameter yields a functor preserving tensor, dual, sum and pullback.
Construct its action on structural maps explicitly from §2.1.

For a connection of extension length d, prove polynomial degree at
most d by induction on triangular blocks. The final block solves
the affine system Dη₀,d,h=−Σᵢη₀,i,hηᵢ,d,h, D′η₀,d,h=0,
[η₀,d,h]=h[η₀,d,1]. Interpolate at d+1 distinct complex parameters
and use uniqueness. The construction is independent of the filtration
used to prove the bound.

*Needs:* §§2.1,1.2; native polynomial interpolation and finite-dimensional
linear algebra applied to the finite coefficient span.

**Check.** For η=dx E₁₂+dy E₂₃−xdy E₁₃ on a coordinate plane,
hη has curvature (h²−h)dx∧dy E₁₃. A uniform linear rescaling
of extension forms is not a flat deformation. This is a local
negative control, not the compact-Kähler canonical construction.

## Layer 3: smooth proper stack descent

### 3.1 Projective hypercovers and differential-geometric descent

For a smooth proper DM stack construct the projective simplicial
hypercover with split degeneracies and a dense étale-surjective
open Z′⊂Z₀. Construct common refinements. Its first three levels
(Z,R,K) carry a bundle on Z, an invertible face comparison on R,
and the cocycle on K; prove degeneracy compatibility and the
equivalence with full simplicial descent data.

Prove effective descent of bundles and morphisms by first descending
over Z′, then extending comparisons using Z′×ₓZ and the cocycle.
Descend connections by the equality on the dense étale open, with
analogous full statements for smooth bundles, metrics, Hom-valued
forms and the differential operators. Those smooth statements are
construction targets; Simpson explicitly leaves their formulation
to the reader after the algebraic connection lemma.

*Needs:* §0.1; SchemeAndStackFoundations §§1.18–1.19 and native étale descent;
ResolutionOfSingularitiesCharacteristicZero §5.5; smooth-bundle
pullbacks and the analytic/differentiable stack realization, owned here.
The specific projective stack hypercover is also owned here and is
not supplied by an abelian-sheaf cohomological descent theorem.

Construct the analytic/differentiable realization using étale complex
charts, the analytic groupoid of chart changes and its descent category,
retaining isotropy and 2-morphisms. Prove independence of the atlas,
pullback, and comparison with the realization of the projective
hypercover; do not replace the stack by its coarse topological space.
The étale open Z′→X must still surject onto X. In the partial
resolution, R contains Z′×ₓZ and Z×ₓZ′ as smooth open pieces.
Use these pieces for étale-local extension of the descended isomorphism
and its smooth structures. Proper surjectivity alone gives only the
continuous comparison on Z×ₓZ and is not the smooth descent theorem.

### 3.2 Semisimplicity descent and canonical deformation on stacks

Prove the finite-index fundamental-group condition for the constructed
hypercover of a connected smooth proper stack and the comparison of
semisimplicity with a dominating connected component of Z₀. Retain
the geometrically unibranched hypothesis in the more general source
theorem; do not generalize to all simplicial projective spaces.

Apply §§2.1–2.2 on projective levels, descend the operators and every
parameter, and prove independence of refinements. Give uniqueness,
tensor/dual/sum compatibility and compatibility with algebraic
pullback between smooth proper DM stacks. Descend polynomiality
through the dense étale open and identify the semisimple endpoint
using the finite-index comparison. The proof does not put a Kähler
metric on the stack by assumption.

*Needs:* §§3.1,0.2,2.1–2.2; RepresentationTheory/InductionRestriction §5.4;
Simpson 1010.3363v1
`finiteindex`, `fiex`, `unibranch` and the smooth-case descent.

## Layer 4: parameter-dependent parallel transport

### 4.1 Continuous holonomy and coherent finite fiber comparisons

For the polynomial family ∇_h on a fixed smooth bundle, prove
continuous dependence of parallel transport along a fixed piecewise
smooth path on h, uniformly on compact parameter sets. Reuse
SmoothBundlesConnections B5.0's compact-interval evolution, smooth
finite-dimensional parameter theorem, chart extension and patching.
Specify there, in the same PR, its specialization to a smooth family
of principal connections on a fixed bundle and a common path interval.
In local frames the coefficient is A(h,γ(t))(γ̇(t)); include the
parameter-augmented-field adapter and conjugation under changes of
frame. Continuity for polynomial h follows from this smooth-family
theorem. Do not rebuild the underlying group evolution here.
Give the analogous statement on the stack realization through its
étale charts and descent.

Prove compatibility of these parameter-dependent maps with flat bundle
morphisms, gluing pullbacks, permutations and tensor products. For a
geometric consumer this yields continuous associator matrices between
fixed finite fibers. No polynomial assertion about the holonomy is made.

*Needs:* §§0.1,2.2,3.1–3.2; SmoothBundlesConnections B5.0 with the
same-PR family-of-connections clarification. This section owns its
application to the normalized deformation and stack descent.

## Scope and ownership

This foundation does not use fusion-category braid semisimplicity,
Ocneanu rigidity, accessible endomorphisms or localization necessity.
The geometric braided-functor consumer supplies those categorical
applications separately. The scalar Kähler, ordinary bundle and
cohomological-descent libraries are reused; their local-system and
nonabelian enhancements above are explicit targets of this roadmap.

## References

- C. Simpson, *Higgs bundles and local systems*, IHÉS 75 (1992),
  5–95, §§1–3, doi:10.1007/BF02699491.
- K. Corlette, *Flat G-bundles with canonical metrics*, J. Differential
  Geometry 28 (1988), 361–382; source for the analytic existence target.
- Di Wu and Xi Zhang, [*Harmonic metrics and semi-simpleness*](https://arxiv.org/abs/2304.10800),
  v1, §2, for the explicit continuity, spectral-projection and compactness proof of §0.2.
- C. Simpson, *Local systems on proper algebraic V-manifolds*,
  arXiv:1010.3363v1, §§5,8–9, published PAMQ 7(4) (2011).
- P. Godfard, *Semisimplicity of conformal blocks*,
  arXiv:2507.06318v2, §3, especially `zigzag`, `equivalences`,
  `morphisms`, `semisimplification`, `equationeta` and
  `semisimplificationstacks` in the original TeX.

Prepared aided by Muse Spark and Codex.
