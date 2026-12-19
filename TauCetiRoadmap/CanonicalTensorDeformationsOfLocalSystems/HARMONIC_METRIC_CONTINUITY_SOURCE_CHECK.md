# Harmonic metrics: a concrete analytic supplier route

The geometric braid-semisimplicity foundation needs harmonic metrics for
semisimple complex **flat** bundles on compact Kähler manifolds. This
note supplies independently read TeX evidence for an existence route,
with explicit estimates and corrections to source shorthand. It is
not a formal proof and does not discharge the separate metric-independent
D′/D″ and local-system Kähler identities.

## Source and inspected scope

Di Wu and Xi Zhang, *Harmonic metrics and semi-simpleness*,
arXiv:2304.10800v1, updated 2023-04-21T08:16:09Z, original
`HarmonicSemisimpleness.tex`. Independently read the introduction,
§2.1 metric decomposition, and §2.2–2.3: `continuitypath`, `openness`,
`c1estimate`, `c0contradiction`, `existence` and `semisimpleharmonic`.
Commented-out earlier proof passages in the TeX are not used as source
claims. The actual theorem allows an arbitrary connection on a compact
Riemannian manifold; our flat complex compact-Kähler use is a specialization.
The paper cites Corlette and Donaldson for that original flat theorem.

Simpson 1992 and Corlette 1988 have not independently been read in full.
This source provides a second explicit existence proof; it does not
retroactively make those source inspections complete.

## Actual data and equations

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

## Eight analytic construction targets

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

## Source shorthand that must not enter definitions

- In `c0contradiction` the source defines
  Φ(x,y)=(exp(y−x)−1)/(y−x), Φ(x,x)=1, and then displays
  lΦ(lx,ly)=l for x≤y. For x<y the equality is false: the
  correct bound is lΦ(lx,ly)≥l. The conclusion that it tends
  to infinity still follows. For x>y the expression increases
  to 1/(x−y). Specify the actual formula and inequalities.
- The stated smooth function taking value 1 for every x≤λ_s and
  0 for every x>λ_s cannot be smooth. Choose a smooth cutoff
  transitioning strictly inside the gap (λ_s,λ_(s+1)); its values
  on the finite spectrum give the same spectral projection.
- The normalized weak-compactness step needs u_ε bounded in H¹,
  not a silently assumed H² bound. Derive exactly that bound from
  the weighted first-derivative estimate before using Rellich.
- Symbols `h_ε`, `f_ε`, `I`, `J` and the last references to
  `keyinequality` are inconsistent in several source lines. Use
  one metric ratio f_ε, one solvability set and the actual
  `keyinequality` displayed in the no-blow-up proof. They are
  typographical issues, not new mathematical objects.

## Native supplier contacts checked

- SmoothBundlesConnections B2.2: fiber metrics and L² section spaces;
  B3.3: induced tensor/dual/Hom covariant derivatives; B4.1: curvature
  and exterior covariant derivative; B5.0: compact-interval transport;
  B5.2: flat-bundle/fundamental-groupoid dictionary.
- ComplexKahlerGeometry §4.4: componentwise finite-rank carriers and
  local-system assembly; §5.4: compact-bundle Sobolev scales;
  §5.7: bundle-valued Laplace-type estimates and Green operators;
  §6.1: scalar local Kähler identities. The required nonlinear
  estimates, positive-endomorphism spectral derivatives and local-system
  Kähler identities are not asserted already covered by those sections.
- The future foundation uses those carriers directly. Its harmonic
  equation, spectral projections and extension forms need genuine
  data-bearing prototypes once the bundle-form interfaces are selected.

Prepared aided by Muse Spark and Codex. No PDF/image inspection,
local Lean/Lake/Python or heavy computation was used.
