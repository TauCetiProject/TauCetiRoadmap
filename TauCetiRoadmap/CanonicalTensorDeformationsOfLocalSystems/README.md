# Roadmap: canonical tensor deformations of local systems

**Summary.** This roadmap supplies the analytic foundation for
GeometricBraidedFunctorsAndSemisimplicity’s proof of semisimplicity of braid
group representations associated to braided fusion categories and mapping
class group representations associated to modular fusion categories
(Godfard). It constructs a canonical semisimplification of
finite-rank complex flat bundles on compact Kähler manifolds, and a
polynomial family of flat connections from each bundle to that
semisimplification. The construction is a functor and preserves sums,
tensor products, duals and holomorphic pullback. It then descends the
construction to smooth proper algebraic Deligne–Mumford stacks by
projective hypercovers.

SmoothBundlesConnections supplies smooth bundles, connections, curvature
and transport. ComplexKahlerGeometry supplies bundle-valued elliptic
estimates and scalar and twisted Kähler identities; the harmonic-metric and
local-system identities are built here. SchemeAndStackFoundations and
ResolutionOfSingularitiesCharacteristicZero supply the algebraic
construction ingredients, with the specific projective hypercover and
differential-geometric descent built here. Generic finite-index
semisimplicity transfer is supplied by the representation-theory library.

Layer 0 constructs the flat-bundle and harmonic operators. Layer 1
proves formality and constructs nilpotent extensions. Layer 2 obtains
canonical representatives and their polynomial deformation. Layer 3
constructs and descends along projective hypercovers. Layer 4 supplies
the continuity of parallel transport needed by the geometric consumer.

The analytic assertions below are construction targets, not consequences
of scalar Hodge theory alone. The harmonic-metric existence route is the
continuity proof of Wu–Zhang; the compact-Kähler harmonic-bundle and
coefficient formality arguments follow Simpson and Godfard.

## Conventions

- Coefficients are ℂ, rank is finite, and connections are smooth.
  On a compact Kähler manifold use the actual `TauCeti.SmoothTwoForm.IsKahler` structure and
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

Consume flat bundle morphisms, tensor/dual/Hom connections and
pullbacks from SmoothBundlesConnections §§B3.3 and B4.1. The generic finite-direct-sum
connection belongs to SmoothBundlesConnections §B3.3; its local-system
comparison and the finite-extension comparisons are adapters owned by this
section. Consume B5.2's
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

*Needs:* SmoothBundlesConnections §§B3.3, B4.1 and B5.2;
ComplexKahlerGeometry §4.4; native finite-dimensional modules,
submodules and composition filtrations.

Those existing suppliers own the flat-frame/local-system dictionary;
this section owns the finite extension adapters and their compatibility
with the dictionary.

### 0.2 Harmonic metrics and metric-independent D′,D″

For a semisimple complex flat bundle on a compact Riemannian manifold
without boundary, construct a harmonic metric and prove the converse.
This is Wu–Zhang 2304.10800v1, Theorem 2.1, with the continuity proof
in Propositions 2.1–2.2 and Lemmas 2.1–2.2. The metric-existence
statement uses no complex structure on the base; the Kähler hypothesis
enters with the operators and Bochner identities below. Make contact with the reductive monodromy
criterion, the positive-Hermitian-form model of GLₙ(ℂ)/U(n), and the
equivariant harmonic-map formulation. Build the required existence and
regularity argument, including its nonlinear elliptic
estimates and treatment of normalization by flat automorphisms.
Do not infer existence from a scalar Green operator, and do not assert
unqualified uniqueness of the metric itself.

Use the explicit continuity-method route of Wu–Zhang 2304.10800v1
§2, specialized to flat complex bundles.

For a Hermitian metric K and connection ∇ define ψ_K by

K(ψ_K(u),v)=½(K(∇u,v)+K(u,∇v)−dK(u,v)).

Then ψ_K is K-self-adjoint, ∇_K=∇−ψ_K preserves K, and the harmonic
equation is ∇_H*ψ_H=0. The star is the L² formal adjoint for the
metric-compatible connection on End(E)-valued forms and the base
Riemannian volume; it is not an adjoint on an unspecified category.
The metric functional is ½∫|ψ_K|². Construct its first variation.

For H=Kf, f is a positive K-self-adjoint bundle endomorphism. The
source uses δ_K=∇_K−ψ_K and proves

ψ_H=ψ_K−½f⁻¹δ_Kf,
∇_H=∇_K+½f⁻¹δ_Kf,
∇_H*ψ_H=∇_K*ψ_K+½tr_g ∇(f⁻¹δ_Kf).

These include noncommuting multiplication: f⁻¹ and δ_Kf must not
be rearranged. Positive square roots, logarithms and exponentials
are fiberwise spectral/functional-calculus constructions, with frame
covariance and smoothness proved on the positive cone.

The analytic construction has the following eight targets.

1. **Metric decomposition and change of metric.** Prove the equations
   above using native covariant derivatives, Hermitian bundle metrics,
   End(E)-valued forms and formal adjoints. Fix `Δ=div grad` for the
   source's scalar maximum-principle signs and compare it with the
   nonnegative Hodge Laplacian used by the elliptic supplier.
2. **Normalize the scalar direction and initialize.** For a background
   K₀ solve Δu=−2 rank(E)⁻¹ tr(∇_K₀*ψ_K₀), after proving the
   right side has integral zero. On each positive-rank connected
   component put K̂=eᵘK₀ and K=K̂ exp(−∇_K̂*ψ_K̂). Prove
   tr(∇_K*ψ_K)=0 and that f₁=exp(∇_K̂*ψ_K̂) solves the ε=1
   equation. Handle rank zero separately, rather than dividing by it.
3. **Perturbed equation and openness.** Solve
   ∇_(Kf_ε)*ψ_(Kf_ε)=ε log f_ε for 0<ε≤1. Use the
   positive-self-adjoint Sobolev cone and the nonlinear operator
   f(∇_(Kf)*ψ_(Kf)−ε log f). Prove its linearization is elliptic,
   the log-derivative positivity estimate, the maximum-principle
   vanishing of its kernel, and the Fredholm index-zero argument
   giving surjectivity. Then apply the Banach implicit function theorem.
   Openness is relative to (0,1]; it does not already include ε=0.
4. **Uniform regularity from a C⁰ log bound.** A uniform bound on
   log f and compactness bound both f and f⁻¹. Derive the source's
   maximum-principle estimate for A tr f+|ψ_H|², then its C¹ bound,
   Lᵖ₂ elliptic bound and higher-order bootstrapping. State which
   background derivatives and bound determine the constants. Prove
   this for fixed ∇; no uniformity over arbitrary connections is asserted.
5. **No blow-up on a simple bundle.** If l_ε=‖log f_ε‖₂→∞,
   normalize u_ε=log f_ε/l_ε. Prove the H¹ bound, weak H¹ and
   strong L² subsequence, and the norm-one, trace-zero limit u_∞.
   Use the spectral inequality to prove its eigenvalues are constant
   almost everywhere and there are at least two of them. Construct
   nontrivial self-adjoint projections Π from spectral gaps and prove
   (1−Π)∇Π=0 weakly. Bootstrap the first-order projection equation
   to smoothness and constant rank; its image is a nontrivial
   ∇-invariant subbundle, contradicting simplicity.
   Use Φ(x,y)=(exp(y−x)−1)/(y−x), with Φ(x,x)=1:
   lΦ(lx,ly)=l when x=y and lΦ(lx,ly)≥l when x<y.
   For each spectral projection choose a smooth cutoff transitioning
   strictly inside the gap (λ_s,λ_(s+1)). These are the intended
   inequality and cutoff in Wu–Zhang, Lemma 2.2, rather than the
   displayed equality for x≤y or a discontinuous step function.
6. **Reach ε=0.** Combine the simple-bundle no-blow-up result, the
   scalar differential inequality, the C⁰ bound and regularity to
   pass to a smooth positive limiting metric. For ε bounded away
   from zero first prove closedness of the solvability set, so the
   continuation covers all (0,1]. Openness alone is not existence
   on the whole interval. The limit solves the harmonic equation.
7. **Semisimple bundles and the converse.** For a finite direct sum
   of simple flat bundles take the orthogonal sum of their harmonic
   metrics and verify the equation blockwise. Conversely write a
   ∇-invariant subbundle F and its orthogonal complement with
   off-diagonal second fundamental form β. The harmonic equation
   gives 2∇_(F,H)*ψ_(F,H)=Σᵢβ(eᵢ)β(eᵢ)*. Trace and integrate
   to get β=0; induct on rank. This proves semisimplicity of a
   harmonic flat bundle, not unitarity of the original connection.
8. **Interface to D′/D″.** The harmonic metric supplies the input
   to Simpson's compact-Kähler harmonic-bundle construction. Prove
   the local-system Kähler identities, independence of the resulting
   operators and functoriality separately. A metric existence theorem
   or its arbitrary-Riemannian generalization is not a DD′ lemma.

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

*Needs:* §0.1; SmoothBundlesConnections §§B2.2, B3.3 and B4.1;
ComplexKahlerGeometry §§5.4, 5.7, 5.10 and 6.1; native Hermitian forms and
bundle-valued elliptic estimates.

The harmonic existence and local-system Kähler identities are targets here, with Simpson 1992
§§1–2 as their source; Wu–Zhang 2304.10800v1 §2 supplies the
continuity-method existence and converse argument.

## Layer 1: formality and nilpotent extension completion

### 1.1 DD′ lemma and a tensor dg-category zigzag

Use L=ω∧−, Λ=L*, and the nonnegative convention Δ_A=AA*+A*A.
Prove [Λ,D′]=i(D″)*, [Λ,D″]=−i(D′)* and
Δ_D=2Δ_(D′)=2Δ_(D″), using §0.2's harmonic-bundle relations
and the unitary trivial-line sign check. Establish the common
harmonic kernel and commutation of the smooth Green operators with D
and D′. These are coefficient identities, not consequences of scalar
Kähler identities alone.

For semisimple flat E prove the DD′ lemma (Godfard, Lemma 3.1):
if α is killed by D and D′ and lies
in the image of either operator, then α=DD′β for a form β two
degrees lower. With the displayed conventions take β=2iΛGα:
prove Pα=0 and α=DD*Gα=2iDD′ΛGα. Degrees 0 and 1 give α=0.
Fix scalar conventions by checking the unitary trivial line, where
these reduce to the ordinary Kähler identities. Prove the wedge/
contraction identities for θ and θ† separately, consuming the twisted
Kähler identities and their adjoints from ComplexKahlerGeometry §6.1
for the ∂_H and ∂̄_H integration-by-parts calculations. Multiplication and derivative
terms have different adjoint calculations; a sign must not be inferred
by simply replacing ∂ with θ.

On each form degree use the nonnegative self-adjoint Laplace-type
realization of Δ_D. Prove its principal symbol, finite-dimensional
smooth kernel, orthogonal harmonic projection P and Green operator G:

Δ_D G=G Δ_D=1−P.

Own the domain and degree comparisons and show that D and D′ commute
with the degreewise Green operators on smooth forms. The identity
Δ_D=2Δ_(D′) identifies the two harmonic kernels. Therefore a form
exact for D or D′ is orthogonal to the common kernel. This is the
necessary justification for Pα=0 in both cases.

If Dα=D′α=0 and α is exact for either differential, then
D Gα=D′ Gα=0 and

α=D D*Gα.

The Kähler identities give D*=i[Λ,D″−D′]=i[Λ,D−2D′].
Thus, using D²=0 and D Gα=D′ Gα=0,

α=2i D D′ Λ Gα.

The requested representative is β=2i Λ Gα, of degree two below α.
All signs and the factor 2 are tied to the displayed conventions;
prove this algebraic calculation after proving the geometric identities.
For degrees 0 and 1, ΛGα is zero, so the same calculation shows α=0.
Do not create negative-degree bundles to hide that case.

Godfard, Lemma 3.3 and Proposition 3.6, give the following tensor
formality zigzag. Use forms in Hom(E,F) as the dg-category morphism complexes for
semisimple flat E,F. Construct the D′-closed subcomplex with
differential D and the D′-cohomology category with zero differential.
Use graded anticommutation D D′=−D′ D, not ordinary commutation,
to show that D preserves ker D′. Show D induces zero on D′ cohomology.
Prove both arrows
Ω•←ker D′→H•_(D′) are quasi-equivalences, and prove compatibility
with composition, tensor product, duals, sums and holomorphic pullback.
The result is stronger than formality of the scalar de Rham algebra.

*Needs:* §§0.1–0.2; ComplexKahlerGeometry §§5.7, 5.10 and 6.1;
native cochain complexes and cohomology; the dg-category/composition
and Hom-valued wedge constructions, owned here.

### 1.2 Nilpotent Maurer–Cartan extension categories

Complete the semisimple dg-category under finite nilpotent extensions
(Godfard, Definition 3.8 and Theorem 3.12).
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

Describe H⁰ of the normalized completion explicitly (Godfard,
Proposition 3.13): its objects
consist of a semisimple flat (E,D) and an iterated extension η: as in
§1.2, η is strictly triangular in a finite D-stable splitting. They
satisfy Dη+η²=0 and D′η=0, and their morphisms are D-flat maps f with
fη=ξf. Describe the cohomology completion by nilpotent degree-one
classes u with u²=0 and flat maps intertwining those classes.

Prove the completed arrows induce isomorphisms of these ordinary
categories with all flat bundles (Godfard, Corollary 3.14). Transport an essentially-surjective
representative onto the given underlying bundle, and use full
faithfulness on its identity map to prove actual uniqueness of D and
η within this iterated-extension category, not among arbitrary solutions
of the two displayed equations. Thus every ∇ has a unique normalized decomposition ∇=D+η
(Godfard, Corollary 3.15),
and forgetting η gives a functorial semisimplification. Give tensor,
dual, sum and holomorphic-pullback comparisons with their coherence.

*Needs:* §§1.1–1.2,0.1–0.2; native equivalences and bundle isomorphisms.

**Check.** On an elliptic curve, take the trivial line with ∇=d+a,
where a is a nonzero harmonic holomorphic one-form. The pair D=d, η=a
satisfies Dη+η∧η=0 and D′η=∂a=0. It is not an iterated-extension
representative: on a line, strict triangularity forces η=0. The
normalized decomposition is D=∇, η=0, since every rank-one flat bundle
is semisimple. This separates the normalization from the equations alone.

### 2.2 Canonical η_h and the polynomial degree bound

For h∈ℂ take the unique normalized representative η_h of h[η] in
D′ cohomology. Prove ∇_h=D+η_h is flat, ∇₁=∇, ∇₀=D, and each
parameter yields a functor preserving tensor, dual, sum and pullback.
Construct its action on structural maps explicitly from §2.1.

Let d be the least number of successive extensions needed to build
the flat bundle from semisimple flat bundles, so a witnessing splitting
has d+1 blocks E₀,…,E_d. Semisimple bundles have d=0. Prove polynomial
degree at most d by induction on triangular blocks (Godfard,
Corollary 3.16 and equation (1)). The final block solves
the affine system Dη₀,d,h=−Σ_(i=1)^(d−1)η₀,i,hηᵢ,d,h, D′η₀,d,h=0,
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

For a smooth proper algebraic DM stack X of finite type over ℂ,
construct a smooth projective scheme Z and a morphism Z→X whose
étale locus Z′ still surjects onto X (Simpson 1010.3363v1, Theorem 5.4).
A finite disjoint union of smooth projective varieties is allowed.
Surjectivity of the proper map Z→X is not enough: every point of X
must have an étale lift in Z′.

Build the construction with the following explicit inputs and adapters.
The coarse space Xᶜ is supplied by SchemeAndStackFoundations §1.23.
For a smooth affine étale chart U→X, construct a smooth projective
completion U⊂P and the closure C of its graph in P×Xᶜ. The needed
algebraic-space form of the Chow lemma says that a separated proper
algebraic space with a quasi-projective open U has a projective
modification which is an isomorphism over U. Build this refinement of
SchemeAndStackFoundations §4.12's scheme statement here; Simpson's
proof of Theorem 5.4 states this exact refinement, citing
Raynaud–Gruson, Corollary 5.7.14. Applying it to C reduces the
algebraic-space resolution step to projective schemes. Construct a
projective resolution and boundary cleanup, unchanged over U, yielding
a smooth projective Y with Y∖U a simple normal crossings divisor.
The projective blowup-tower and boundary-cleanup adapters are targets
here, not a projectivity conclusion of ResolutionOfSingularitiesCharacteristicZero §5.5.

Work componentwise with X irreducible, as required by Simpson,
Proposition 4.4. For the map U→X over Y→Xᶜ, construct the extension over a root stack
Y[D₁/n₁,…,D_k/n_k]→X, unique up to unique isomorphism for fixed
indices and existing for some positive indices (Simpson, Proposition 4.4).
Use SchemeAndStackFoundations §1.21's root-stack carriers, and build
the extension from finite local torsors and their finite coarse-space
maps. Adapt ToroidalSemistableReduction §7.1's Kawamata covers to a
finite flat map from a smooth projective scheme to this root stack
that is étale above a prescribed point (Simpson, Lemma 4.3). Choose the
auxiliary branch divisors to miss that point. A finite collection of
these pointwise constructions gives Z′→X surjective.

Prove Z×ₓZ and Z×ₓZ×ₓZ projective using the finite diagonal of the
proper DM stack (Simpson, Lemma 5.7). Put
R′=(Z′×ₓZ)∪(Z×ₓZ′). Resolve the components meeting R′ by projective
blowup towers unchanged over this smooth open, and keep the diagonal
completion as a separate Z summand. Construct the next projective
matching object in R³, resolve it projectively and add the split
degeneracy summands to obtain K. Thus the resolved R and K remain
projective; §5.5's abstract proper resolution alone is not sufficient.

Complete (Z,R,K) to a proper surjective simplicial hypercover by smooth
projective schemes with split degeneracies, and construct common
refinements (Simpson, Theorem 5.8). Build the higher matching-object
and split-degeneracy completion here. The first three levels carry a
bundle on Z, an invertible face comparison on R and its cocycle on K;
prove degeneracy compatibility and equivalence with full simplicial
descent data, retaining the 2-isomorphisms over X.

Prove effective descent of bundles and morphisms by first descending
over Z′, then extending comparisons using Z′×ₓZ and the cocycle.
Use Simpson, Lemmas 5.9, 5.11–5.12 and Remark 5.10.
Descend connections by the equality on the dense étale open, with
analogous full statements for smooth bundles, metrics, Hom-valued
forms and the differential operators. Those smooth statements are
construction targets; Simpson explicitly leaves their formulation
to the reader after the algebraic connection lemma.

The hypercover, its projective algebraic-space reduction, root-stack
extension and smooth descent adapters are owned here; an abelian-sheaf
cohomological descent theorem does not supply them.

*Needs:* §0.1; SchemeAndStackFoundations §§1.18–1.21,1.23,4.12;
ResolutionOfSingularitiesCharacteristicZero §§5.5–5.6;
ToroidalSemistableReduction §7.1; Mathlib étale descent and smooth-bundle
pullbacks; the analytic/differentiable realization constructed here.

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
hypercover of a connected smooth proper stack (Simpson, Condition 8.1,
Lemma 8.2 and Theorem 8.4) and the comparison of
semisimplicity with a dominating connected component of Z₀. Retain
the geometrically unibranched hypothesis in the more general source
theorem; do not generalize to all simplicial projective spaces.

Use Simpson, Theorem 9.7, for the harmonic-bundle structures on étale
charts and Godfard, Proposition 3.18, for the canonical stack deformation.
Apply §§2.1–2.2 on projective levels, descend the operators and every
parameter, and prove independence of refinements. Give uniqueness,
tensor/dual/sum compatibility and compatibility with algebraic
pullback between smooth proper DM stacks. Descend polynomiality
through the dense étale open and identify the semisimple endpoint
using the finite-index comparison. The proof does not put a Kähler
metric on the stack by assumption.

*Needs:* §§3.1,0.2,2.1–2.2; Tau Ceti
`Representation.isSemisimpleRepresentation_of_comp_subtype` and
`Representation.isSemisimpleRepresentation_comp_subtype_of_normal_le`;
the smooth-case descent constructed in §3.1.

## Layer 4: parameter-dependent parallel transport

### 4.1 Continuous holonomy and coherent finite fiber comparisons

For the polynomial family ∇_h on a fixed smooth bundle, prove
continuous dependence of parallel transport along a fixed piecewise
smooth path on h, uniformly on compact parameter sets. Reuse
SmoothBundlesConnections §B5.0's compact-interval evolution, smooth
finite-dimensional parameter theorem, chart extension and patching.
B5.0 includes smooth families of principal connections on a fixed
bundle and a common path interval.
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

This section owns the application to the normalized deformation and stack descent.

*Needs:* §§0.1,2.2,3.1–3.2; SmoothBundlesConnections §B5.0.

## Scope and ownership

This foundation does not use fusion-category braid semisimplicity,
Ocneanu rigidity, accessible endomorphisms or localization necessity.
The geometric braided-functor consumer supplies those categorical
applications separately. The scalar Kähler, ordinary bundle and
cohomological-descent libraries are reused; their local-system and
nonabelian enhancements above are explicit targets of this roadmap.

## Exact supplier contracts

### From SmoothBundlesConnections

B2.2 supplies fiber metrics and L² section spaces. B3.3 supplies induced
tensor, dual and Hom connections; B4.1 supplies curvature and the exterior
covariant differential. B5.2 supplies flat frames, monodromy and the
fundamental-groupoid dictionary. B5.0 supplies compact-interval principal
transport, its smooth finite-dimensional connection-parameter specialization,
frame covariance and patching. The generic finite-direct-sum connection
belongs to B3.3; its local-system comparison adapter is §0.1's.

### From ComplexKahlerGeometry

§4.4 supplies componentwise finite-rank assembly and the flat-bundle,
holomorphic and local-system comparisons. §5.4 supplies the compact-bundle
Sobolev scales, §5.7 bundle-valued Laplace-type estimates and Green operators,
§5.10 compact Dolbeault Hodge theory and Serre duality, and §6.1 scalar
and twisted Kähler identities for Hermitian holomorphic bundles.
The harmonic-metric nonlinear estimates and coefficient Kähler identities
of §§0.2–1.1 are constructed here.

### From SchemeAndStackFoundations

§§1.18–1.19 supply stack carriers and étale presentations; §1.20 supplies
properness, smoothness and finite-type morphism properties; §1.21 supplies
root-stack carriers; §1.23 supplies coarse moduli spaces. §4.12 supplies
the scheme Chow lemma. §3.1 builds its prescribed-open algebraic-space
refinement, projective resolution reduction and root-stack extension.
The analytic/differentiable realization and effective smooth descent are
§3.1's targets.

### From ResolutionOfSingularitiesCharacteristicZero

§§5.5–5.6 supply local-isomorphism and embedded boundary resolution
for reduced finite-type
characteristic-zero schemes. Its scheme statement does not itself supply
resolution of proper algebraic spaces or projectivity of a resolved
simplicial hypercover; those are distinct construction requirements in §3.1.

### From ToroidalSemistableReduction

§7.1 supplies Kawamata covers of a projective regular base with a strict
normal crossings divisor. §3.1 builds their root-stack lifting and
pointwise étale-surjectivity adapter, using Simpson, Lemma 4.3.

### From Tau Ceti representation theory

`Representation.isSemisimpleRepresentation_of_comp_subtype` in
`TauCeti/RepresentationTheory/Subrepresentation/RelativeMaschke.lean`
transfers semisimplicity from a subgroup whose index is nonzero in the field.
`Representation.isSemisimpleRepresentation_comp_subtype_of_normal_le` in
`TauCeti/RepresentationTheory/Semisimple/Restriction.lean` supplies restriction
for a finite-dimensional semisimple representation when the subgroup
contains N normal in the ambient group G, with N ≤ H and the index
[H : N] nonzero in the coefficient field. Here H is the subgroup to which
the representation is restricted. §3.2 uses these
native declarations, with the finite-index hypotheses retained, rather than
an additional InductionRestriction roadmap section.

## References

- C. Simpson, *Higgs bundles and local systems*, IHÉS 75 (1992),
  5–95, doi:10.1007/BF02699491. Lemma 1.1 (p. 17); Theorem 1 (p. 19);
  §2, higher-order Kähler identities and Lemma 2.1 (p. 22); Lemma 2.2
  (p. 24); §3, Lemmas 3.1–3.5 (pp. 33–36).
  [Numdam original](https://www.numdam.org/item/PMIHES_1992__75__5_0/).
- K. Corlette, *Flat G-bundles with canonical metrics*, J. Differential
  Geometry 28 (1988), 361–382; historical background cited by Wu–Zhang,
  not an additional existence input to §0.2.
- Di Wu and Xi Zhang, [*Harmonic metrics and semi-simpleness*](https://arxiv.org/abs/2304.10800),
  v1, §2, for the explicit continuity, spectral-projection and compactness proof of §0.2.
- C. Simpson, *Local systems on proper algebraic V-manifolds*,
  arXiv:1010.3363v1, §§5,8–9.
- P. Godfard, *Semisimplicity of conformal blocks*,
  arXiv:2507.06318v2, §3: Lemmas 3.1, 3.3; Proposition 3.6;
  Definition 3.8; Theorem 3.12; Proposition 3.13; Corollaries 3.14–3.16
  with equation (1); Proposition 3.18.
