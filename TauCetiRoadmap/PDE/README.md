# Roadmap: partial differential equations

**Summary.** Build the theory of second-order elliptic and parabolic partial differential
equations on top of Mathlib's analysis stack and the Sobolev, energy-form and potential-theory
material already in Tau Ceti: weak-derivative Sobolev spaces on domains with their density,
embedding, trace, extension and compactness package; the harmonic-analysis estimates
(maximal function, interpolation, Calderón–Zygmund, BMO and VMO); maximum principles, the Hopf
lemma, the Aleksandrov–Bakelman–Pucci estimate and potential theory; the energy method for the
Dirichlet problem with its Fredholm theory and spectrum, and for mixed and Neumann boundary
conditions; the two elliptic regularity tracks
(divergence-form weak solutions and non-divergence-form strong solutions); parabolic and
evolution equations with the classical whole-space Schauder theory; and the extension layers on
dyadic analysis, Strichartz estimates and quasilinear existence. The stochastic programme
built on these is PDE, Part II. The end
theorems for a bounded open `Ω ⊆ ℝⁿ` and a uniformly elliptic divergence-form operator
`L u = −∂ⱼ(aⁱʲ ∂ᵢ u) + bⁱ ∂ᵢ u + c u` with bounded measurable, not necessarily symmetric `a` are
the three pillars of the Dirichlet problem `L u = f` in `Ω`, `u = g` on `∂Ω`: solvability
(coercive existence, and at resonance the Fredholm compatibility condition against the weak
adjoint kernel), regularity (De Giorgi–Nash–Moser Hölder continuity for the homogeneous
equation, the `Hᵏ` bootstrap, `W^{1,p}` and `C^{1,β}` estimates in divergence form,
Krylov–Safonov, `C^{2,α}` and `W^{2,p}` estimates in non-divergence form), and the maximum,
Hopf and Harnack principles with their exact hypotheses. The roadmap is this README;
`Suggested.lean` states the headline theorems whose carriers exist at the pins.

## Scope and ownership

This roadmap owns, on Euclidean open sets: the weak-derivative Sobolev spaces `W^{k,p}(Ω)` and
`W^{k,p}_0(Ω)` beyond what the pinned Tau Ceti carries (the `p = ∞` closure and trace distinctions,
the Bessel-potential agreement, the critical and endpoint embeddings); the Lipschitz-domain
predicate, the Lipschitz-graph surface measure, the trace operator with its kernel, the extension
operator and Rellich compactness on `W^{1,p}` of bounded Lipschitz domains; Hölder spaces of order
`k ≥ 3` and on open subsets, with the local and Campanato spaces; Riesz–Thorin and off-diagonal
Marcinkiewicz interpolation, the Calderón–Zygmund decomposition, Calderón–Zygmund operators, the
Mihlin–Hörmander multiplier theorem, Gehring's lemma, BMO, John–Nirenberg, the
Coifman–Rochberg–Weiss commutator theorem and Sarason's VMO; the classical and weak maximum
principles for non-divergence operators, both Hopf lemmas, the comparison principle, the
Aleksandrov–Bakelman–Pucci estimate with its convex-envelope and contact-set lemmas, the Harnack
inequalities, the Green representation, barriers and regular boundary points, upper
semicontinuous subharmonic functions with the Riesz representation on balls and Hartogs' lemma; the energy
method with
`H⁻¹` forcing, `H¹` liftings, the Fredholm compatibility condition and the Dirichlet spectrum of
`−Δ`; admissible boundary parts, the spaces `W^{1,p}_Γ(Ω)` vanishing on them, Poincaré–Friedrichs,
and the mixed and Neumann problems with their spectra; every elliptic regularity theorem of Layer 5;
Bochner spaces, the Gelfand triple, Galerkin existence, the heat semigroup on `Lᵖ` and `BUC` with
its generator, and the complete classical whole-space parabolic Schauder theory; the Euclidean
dyadic partition, Bernstein and Littlewood–Paley estimates, Besov spaces and paraproducts;
Strichartz estimates for the Schrödinger and wave equations; and quasilinear existence by the
Schauder and Leray–Schauder fixed-point route.

Regularity up to the boundary for the mixed and Neumann problems of §4.5–§4.6 (global `H²` and
`C^∞` regularity on smooth domains, Grisvard, Chapter 2, and the corner behaviour on polygons,
Grisvard, Chapters 4–5) is not owned here: Layer 5's global estimates are Dirichlet, and the
mixed and Neumann case belongs to a later PDE part. Interior regularity of the eigenfunctions
follows from §5.1 as for Dirichlet.

- **Tau Ceti** already carries the weak-derivative carriers `W^{k,p}(Ω)` with completeness,
  `W^{1,p}_0` and `W^{k,p}_0`, restriction and zero extension, Meyers–Serrin density in every order
  on arbitrary open sets and every-order density on `ℝⁿ`, the `L²` difference-quotient criterion
  for weak derivatives, the Gagliardo–Nirenberg–Sobolev embedding of `W^{1,p}_0`, Morrey's
  theorem on `ℝⁿ`, zero-boundary Poincaré on slabs and balls, Poincaré–Wirtinger on convex
  sets, the hyperplane trace, Rellich compactness of `W^{1,p}_0` and of `W^{1,p}(Ω)` restricted to
  a relatively compact open subset, the Bessel comparison with equivalent norms, the
  bounded `C^{0,α}`, `C^{1,α}` and `C^{2,α}` Banach spaces on a whole normed space, the weak-type
  `(1,1)` and strong-type `(p,p)` maximal inequalities, diagonal Marcinkiewicz interpolation,
  the energy form on `H¹` and `H¹₀`, the coercive Dirichlet problem with `L²` forcing, the
  mass-shift Fredholm alternative, Fredholm operators with the index and its vanishing on
  compact perturbations of the identity, the Dirichlet spectrum of symmetric coercive forms,
  the weak maximum principle for weak solutions, interior `H²` regularity for locally
  Lipschitz principal coefficients, De Giorgi–Nash–Moser Hölder continuity and Moser's Harnack
  inequality in every dimension under the operator-bound ellipticity
  predicate, the mean-value property on balls with its converse, locally uniform and monotone
  limits of harmonic functions, continuous subharmonic functions with their comparison
  principle, the weak, strong and comparison principles and the Hopf lemma for `−Δ − b·∇ + c`
  with bounded drift and bounded nonnegative `c`, the Newtonian kernel, the Green and Poisson
  kernels of the ball, of the half-space and of the planar disk, the Poisson integral on the
  ball with its boundary attainment, Perron's solution, Harnack's inequality (with the sharp
  constant in the plane) and the strong maximum principle for harmonic functions, the
  classical parabolic maximum principle, the Gaussian heat kernel with its semigroup identity
  and Fourier transform, and strongly continuous semigroups with Hille–Yosida and
  Lumer–Phillips generation. Every such declaration is cited in the supplier contracts with its
  file and line, and no target restates it; the targets below are the extensions.
- **GeometricMeasureTheory**, G3–G6, extends the weak-derivative and `W^{1,1}` APIs of Layer 1
  to distributional BV, finite perimeter, scalar coarea, BV compactness and BV traces, and
  consumes Layer 1's Sobolev spaces, density, Poincaré, Lipschitz-domain predicate, trace and
  extension. It is a consumer of this roadmap, not a supplier: nothing here cites it. The
  Lipschitz-graph surface measure that both the Sobolev trace and the BV trace need is a target
  of §1.6 here, and the gradient-image measure estimate that the Aleksandrov–Bakelman–Pucci
  proof needs is taken from Mathlib's change-of-variables inequality in §3.2, so neither
  consumes the general area formula.
- **Isoperimetry**, I3 and I5, owns the sharp periodic Wirtinger inequality with its equality
  case and the sharp whole-space BV Sobolev inequality with its extremizers. The embeddings and
  Poincaré inequalities of Layer 1 are non-sharp and independent of those results.
- **OperatorTheory**, in the ownership boundaries of its family README, owns unbounded
  operators as Mathlib `LinearPMap`s with the shared `zI − A` resolvent vocabulary; the
  realizations of the interval derivative as closed operators (maximal and minimal domains,
  graph, adjoint, boundary conditions) belong to that family. Section 1.1 identifies the
  `W^{1,p}` classes on an interval with their absolutely continuous representatives and states
  no operator realization.
- **OneParameterSemigroups**, Part A, owns strongly continuous semigroups and groups, their
  generators as densely defined `LinearPMap`s, growth bounds, resolvents, Hille–Yosida and
  Lumer–Phillips; Tau Ceti implements it. Section 6.3 constructs the heat semigroup as an
  instance and identifies its generator; it builds no second generation engine.
- **VariationalMethods** owns the abstract direct method, the energy space of a coercive form,
  semibounded shifts, the ordered construction of successive minima and the represented operator of
  a compact form pair. Nothing here consumes it: the Dirichlet spectrum of §4.4 is built on the
  pinned Tau Ceti solution operator, the mixed and Neumann spectra of §4.6 on the pinned Tau Ceti
  eigenbasis of a coercive form along a compact map, and VariationalMethods uses the Dirichlet
  instance as an example.
- **BanachAlgebras**, A8, owns Schauder's compact-map fixed-point theorem on a nonempty closed
  bounded convex subset of a real Banach space, consuming the finite-dimensional Brouwer theorem
  of **AlgebraicTopology**, Stage 2, item 7. Section 9.2 applies it and derives the
  Leray–Schauder adapter it needs from it.
- **StochasticCalculus** owns finite-dimensional Brownian motion, the predictable stochastic
  integral with its isometry, versions and localization, and the Burkholder–Davis–Gundy
  inequalities, and consumes this roadmap's maximal function, harmonic-function theory,
  Dirichlet and parabolic inputs; nothing here cites it. The stochastic programme that needs
  it, namely the cylindrical stochastic integral, Krylov's analytic `Lᵖ` theory of linear
  stochastic equations, the two-dimensional stochastic quantization equation with its Wick
  renormalization and Gibbs measure, and the two-dimensional stochastic Navier–Stokes equation
  with its invariant-law global theory, is the subject of **PDE, Part II**, a later roadmap
  that consumes this roadmap's Layers 6 and 7 together with StochasticCalculus. This roadmap
  stops at the deterministic theory, the dyadic and Besov analysis, the Strichartz estimates
  and the quasilinear fixed-point existence theory.
- **PseudodifferentialOperators**, Layer 5, is a consumer, not a supplier. Sections 7.1–7.2
  own the Euclidean dyadic partition and the Besov carrier with its single-block norm;
  PseudodifferentialOperators §5.3's bundle transport and real-interpolation identities are to
  consume them, together with Layer 1's Sobolev theory and Layer 2's maximal, interpolation and
  multiplier estimates.
- Viscosity solutions, elliptic systems, boundary-value stochastic equations and
  three-dimensional Navier–Stokes are outside this roadmap: every statement below is scalar,
  and the non-divergence track is for strong and classical solutions.

## Conventions

Throughout, `n ≥ 1` is the dimension for the elliptic inequalities, gradient and boundary
theorems; the dimension-zero function spaces and their finite-dimensional algebraic cases are
kept, and no positive-domain Poincaré inequality is applied to zero-dimensional constants.
`Ω ⊆ ℝⁿ` is open; boundedness, connectedness and boundary regularity are named hypotheses of
each statement, never standing assumptions. Interior estimates need no boundary regularity;
global ones name theirs (Lipschitz, `C¹`, `C^{1,1}`, `C^{2,α}`). Lebesgue measure is Mathlib's
`volume` on `EuclideanSpace ℝ (Fin n)`; the Tau Ceti Sobolev carriers are stated for an
arbitrary additive Haar measure `mu` and are used with `volume`. Mathlib's uniform hypothesis
style is followed: a coefficient bound is the inline hypothesis `∀ x ∈ Ω, ‖b x‖ ≤ β`, never a
bespoke boundedness predicate.

**Solution concepts.** Every theorem names whether it is about classical solutions (`C²`, the
equation holds pointwise), strong solutions (`W^{2,p}`, almost everywhere) or weak solutions
(`H¹`, tested against `H¹₀`), and which of these it assumes and produces. The regularity layer
is the passage from weak to classical.

**Uniform ellipticity.** Two predicates are used and never identified.

- The *inverse-coercive* predicate, written `IsUniformlyEllipticAE` in `Suggested.lean`, is the
  hypothesis of the divergence-form theory: for almost every `x ∈ Ω` and every `ξ`,
  `ξ · a(x)ξ ≥ λ‖ξ‖²` and `ξ · a(x)⁻¹ξ ≥ Λ⁻¹‖ξ‖²`, with `0 < λ ≤ Λ` and no symmetry. The first
  condition makes `a(x)` invertible. Substituting `y = a(x)ξ` in the second gives
  `‖a(x)ξ‖² ≤ Λ(ξ · a(x)ξ)`, and Cauchy–Schwarz then gives the quadratic bound
  `ξ · a(x)ξ ≤ Λ‖ξ‖²`, the operator bound `‖a(x)ξ‖ ≤ Λ‖ξ‖` and the mixed bound
  `|ζ · a(x)ξ| ≤ Λ‖ζ‖‖ξ‖`, all with the same `Λ`; these are derived, never primitive. For
  symmetric `a(x)` the two conditions are the Loewner bounds `λI ≤ a(x) ≤ ΛI`.
- The pinned *operator-bound* predicate `TauCeti.PDE.UniformlyEllipticOn Ω a λ Λ` asks, at every
  point of `Ω`, for `ξ · a(x)ξ ≥ λ‖ξ‖²` and `|η · a(x)ξ| ≤ Λ‖η‖‖ξ‖`. It is the hypothesis of
  the pinned Dirichlet, regularity and Hölder theorems and of the non-divergence statements
  below, which only see the symmetric part of `a`.
- Conversions: the inverse-coercive pair `(λ, Λ)` implies the operator-bound pair `(λ, Λ)`;
  the operator-bound pair `(λ, M)` implies the inverse-coercive pair `(λ, M²/λ)`, since
  `ξ · a⁻¹ξ ≥ λ‖a⁻¹ξ‖² ≥ (λ/M²)‖ξ‖²`. The gap is real: for `a = [[1, −k], [k, 1]]` one has
  `ξ · aξ = ‖ξ‖²`, so `λ = 1`, the operator norm is `M = √(1+k²)`, and the symmetric part of
  `a⁻¹` is `I/(1+k²)`, so the inverse-coercive upper constant is `Λ = 1+k²`. At `k = 1` the
  operator bound is `√2` while inverse coercivity needs `Λ = 2`. Every estimate says which
  pair its constants are calibrated against, and the adapter between the two predicates is the
  target of §4.1.

**Estimates.** Every energy, Harnack, Hölder, Schauder and Calderón–Zygmund estimate states how
its constants and exponents depend on `λ, Λ` (after normalization, on the ratio `Λ/λ`, since
the equations are invariant under `a ↦ a/λ`), on the dimension, the exponents, the domain
geometry and the coefficient moduli that enter. An unqualified `∃ C` is not a final statement.
Local estimates are stated in rescaling-compatible form on a ball of radius `r`: the coefficient
parameters are the dimensionless `r^α [a]_{C^{0,α}}`, `r‖∇a‖_∞`, `r‖b‖_∞` and `r²‖c‖_∞`, and the
estimate is quantitative in a local norm of the solution as well as in the data. For VMO
coefficients the VMO modulus and its small radius `r₀` are carried explicitly. Constants
depending only on the structural data and not on the solution are false for homogeneous
equations: `u ↦ Mu` maps solutions to solutions and scales every seminorm.

**Operator forms.** `L_div u = −div(a∇u)` and `L_nondiv u = −aⁱʲ∂ᵢ∂ⱼu` are kept apart. A
non-constant antisymmetric part of `a` enters the weak bilinear form of `L_div` and makes the
operator non-self-adjoint although it vanishes from the diagonal energy; a constant
antisymmetric part integrates to zero against `H¹₀` and changes nothing. In non-divergence form the
Hessian is symmetric, so only `(a + aᵀ)/2` enters, and that track assumes symmetric
coefficients without changing `λ, Λ`. For `a ∈ C¹` with bounded derivatives and `u ∈ C²`,
`∂ⱼ(aⁱʲ∂ᵢu) = aⁱʲ∂ᵢ∂ⱼu + bⁱ∂ᵢu` with `bⁱ = ∂ⱼaⁱʲ` summed over `j`, so classical theorems
transfer; for merely Lipschitz `a` the identity holds only almost everywhere and the pointwise
theorems do not apply as stated. De Giorgi–Nash–Moser is divergence-form and weak;
Krylov–Safonov is its non-divergence counterpart for `W^{2,n}_loc` strong solutions. Both are
scalar theories and are never generalized to systems.

**Signs and normalizations.** `Δ` has Mathlib's sign (`InnerProductSpace/Laplacian.lean`), so
`−Δ` is nonnegative and the heat generator is `A = Δ`; the shared resolvent convention is
`(λI − A)⁻¹`. The Fourier transform is Mathlib's, with the `2π` in the exponent, so the Bessel
potential is `(1 − (2π)⁻²Δ)^{s/2}`, the Fourier multiplier of `Δ` is `−4π²|ξ|²`, and the Gaussian
heat kernel has transform `exp(−4π²t|ξ|²)`. The fundamental solution `Φ` satisfies `−ΔΦ = δ`.
Maximum principles use the roadmap's sign: `c ≥ 0`, subsolutions satisfy `Lu ≤ 0`; the classical
Hopf lemma of §3.2 is stated in Gilbarg–Trudinger's opposite convention, and negating `L`
converts one to the other. Hölder exponents are `ℝ≥0` with `0 < α ≤ 1`, and a Hölder conclusion
for an `H¹` class is always about a representative. The parabolic distance is
`d_par((x,t),(y,s)) = ‖x − y‖ + √|t − s|`.

**Labels.** The identifiers A1–A8 (Layer 1), B8–B11 (Layer 2), C12–C15 (Layer 3), D16–D21
(Layer 4), E20–E26 (Layer 5), F24–F27.6 (Layer 6) and X0–X2 (Layers 7–9) appear in the
section headings; consumers cite either form, and the letter is part of the label, so D20 and
E20 are different sections. The stochastic programme X3 is PDE, Part II.

## Exact supplier contracts

### From Mathlib

- `Distribution`, `TestFunction`, `ContDiffMapSupportedIn`, `TemperedDistribution`,
  `SchwartzMap`, `FourierSchwartz`, `FourierMultiplier` and `Function.HasTemperateGrowth` in
  `Mathlib/Analysis/Distribution/`: the test-function and distribution pairing on a
  finite-dimensional domain, and `Lp.toTemperedDistribution`
  (`Mathlib/Analysis/Distribution/TemperedDistribution.lean:160`) attaching a tempered
  distribution to an `Lᵖ` function.
- `TemperedDistribution.besselPotential` and `TemperedDistribution.MemSobolev`
  (`Mathlib/Analysis/Distribution/Sobolev.lean:73,153`), with
  `MemSobolev.lineDerivOp` and `MemSobolev.laplacian`: the Bessel-potential scale `H^{s,p}` on
  `ℝⁿ`, a whole-space notion that §1.3 compares with the domain spaces and never reuses as the
  domain theory.
- `MeasureTheory.eLpNorm_le_eLpNorm_fderiv_of_eq`
  (`Mathlib/Analysis/FunctionalSpaces/SobolevInequality.lean:601`): the
  Gagliardo–Nirenberg–Sobolev inequality for compactly supported `C¹` functions, consumed by
  §1.4 for `1 ≤ p < n`.
- `Real.fourierIntegral`, Fourier inversion, Plancherel, `Mathlib/Analysis/Fourier/*`;
  `MeasureTheory.convolution` and `ContDiffBump`: the approximate-identity machinery.
- `InnerProductSpace.laplacian`, `HarmonicAt` and `HarmonicOnNhd` in
  `Mathlib/Analysis/InnerProductSpace/Harmonic/`; in the plane only, the circle mean-value
  property `InnerProductSpace.HarmonicOnNhd.circleAverage_eq`
  (`Mathlib/Analysis/Complex/Harmonic/MeanValue.lean:67`), Liouville's theorem
  `InnerProductSpace.bounded_harmonic_on_complex_plane_is_constant`
  (`Mathlib/Analysis/Complex/Harmonic/Liouville.lean:48`) and the Poisson kernel of the disk
  (`Mathlib/Analysis/Complex/Harmonic/Poisson.lean`). Mathlib has no mean-value theorem on balls
  in general dimension; that theorem and its converse are Tau Ceti's, cited below.
- `UpperSemicontinuous` (`Mathlib/Topology/Semicontinuity/Defs.lean:317`), `EReal`
  (`Mathlib/Data/EReal/Basic.lean:35`) and `MeasureTheory.LocallyIntegrableOn`
  (`Mathlib/MeasureTheory/Function/LocallyIntegrable.lean:50`), for the upper semicontinuous
  subharmonic functions of §§3.2a and 3.4a.
- `ContinuousLinearMap.IsFredholm` (`Mathlib/Analysis/Normed/Operator/Fredholm/Basic.lean:123`):
  Fredholm operators between normed spaces; the index and the compact-perturbation theorem are
  Tau Ceti's, cited below.
- `IsCoercive` and `IsCoercive.continuousLinearEquivOfBilin`
  (`Mathlib/Analysis/InnerProductSpace/LaxMilgram.lean:105`): Lax–Milgram for a coercive
  continuous bilinear form on a complete real Hilbert space, without symmetry;
  `InnerProductSpace.toDual` (Fréchet–Riesz); `ContinuousLinearMap.adjoint`.
- `IsCompactOperator.hasEigenvalue_or_mem_resolventSet`
  (`Mathlib/Analysis/Normed/Operator/Compact/FredholmAlternative.lean:164`) and the compact
  symmetric spectral theorem `LinearMap.IsSymmetric.orthogonalComplement_iSup_eigenspaces_eq_bot`
  (`Mathlib/Analysis/InnerProductSpace/Spectrum.lean:137`).
- Hahn–Banach, Banach–Steinhaus, the open mapping and closed graph theorems, `WeakDual`,
  Banach–Alaoglu, Arzelà–Ascoli (`Mathlib/Topology/ContinuousMap/Bounded/ArzelaAscoli.lean`),
  the Bochner integral, `Lp`, `eLpNorm`, Hölder and Minkowski, `VitaliFamily` and
  `VitaliFamily.ae_tendsto_average` (`Mathlib/MeasureTheory/Covering/Differentiation.lean:855`),
  which is the Lebesgue differentiation theorem; §2.1 does not restate it.
- `MeasureTheory.Measure.euclideanHausdorffMeasure` with notation `μHE[d]`
  (`Mathlib/Geometry/Euclidean/Volume/Measure.lean:68,72`), normalized to agree with Lebesgue
  measure on a `d`-dimensional Euclidean space, and
  `LinearMap.euclideanHausdorffMeasure_image_eq_normDet_mul_volume`
  (`Mathlib/Analysis/InnerProductSpace/NormDet.lean:433`): the boundary measure of §1.6 and
  the linear case of the graph surface measure. `LipschitzOnWith.hausdorffMeasure_image_le`
  (`Mathlib/MeasureTheory/Measure/Hausdorff.lean:733`) and Rademacher's theorem
  `LipschitzWith.ae_differentiableAt` (`Mathlib/Analysis/Calculus/Rademacher.lean:385`) are
  the Lipschitz inputs.
- `MeasureTheory.addHaar_image_le_lintegral_abs_det_fderiv`
  (`Mathlib/MeasureTheory/Function/Jacobian.lean:897`): the measure of the image of a measurable
  set under a map differentiable on it is at most the integral of the absolute Jacobian. This is
  the gradient-image estimate of the Aleksandrov–Bakelman–Pucci proof in §3.2, applied to the
  `C¹` map `∇u` of a `C²` approximant on the contact set.
- `HolderWith`, `HolderOnWith` (`Mathlib/Topology/MetricSpace/Holder.lean:51,57`), `eHolderNorm`
  and `MemHolder` (`Mathlib/Topology/MetricSpace/HolderNorm.lean`), `Metric.Snowflaking`
  (`Mathlib/Topology/MetricSpace/Snowflaking.lean`), `WithLp.prod_dist_eq_add`
  (`Mathlib/Analysis/Normed/Lp/ProdLp.lean:256`), `BoundedContinuousFunction` and
  `UniformEquicontinuous`: the Hölder and parabolic carriers of §1.7 and §6.4.
- Picard–Lindelöf and Grönwall in `Mathlib/Analysis/ODE/`: the Galerkin systems of §6.2.
- Mathlib has no Riesz–Thorin theorem, no Mihlin–Hörmander theorem, no Calderón–Zygmund
  operator theory and no maximal function.

### From Tau Ceti

All files are under `TauCeti/`. Line numbers refer to revision `2fd255d`.

- `TauCeti.HasWeakFDerivOn` and `TauCeti.HasWeakLineDerivOn`
  (`Analysis/Sobolev/WeakDeriv/Basic.lean:248,209`): weak derivatives of locally integrable
  functions on an open set, through the test-function pairing.
- `TauCeti.W1p` (`Analysis/Sobolev/W1p/Basic.lean:355`) with its completeness (`:359`),
  the continuous linear maps `W1p.value` and `W1p.gradient`; `TauCeti.Wkp` with `Wkp.instCompleteSpace`
  (`Analysis/Sobolev/Wkp/Basic.lean:145,165`), `Wkp.value`, `Wkp.lowerOrder`, `Wkp.firstOrder`
  and `Wkp.iteratedGradient` (`:236,181,195,221`): the weak Sobolev spaces of every order on an
  open set, for every `1 ≤ p ≤ ∞` and an additive Haar measure, with `k = 0` the native `Lᵖ`.
  Layer 1 builds no second carrier.
- `TauCeti.w1p0Submodule`, `TauCeti.W1p0`, `W1p0.valueL`, `W1p.ofTestFunctionₗ` and the
  completeness of `W1p0` (`Analysis/Sobolev/W1p/Zero.lean:123,147,161,87,246`);
  `TauCeti.wkp0Submodule`, `TauCeti.Wkp0` and `Wkp0.denseRange_ofTestFunctionₗ`
  (`Analysis/Sobolev/Wkp/Zero.lean:334,366,382`): the closure-defined zero-boundary spaces for
  every order and every `p`, including `p = ∞`.
- `TauCeti.W1p.restrictL`, `TauCeti.Wkp.restrictL` (`Analysis/Sobolev/W1p/Restriction.lean:155`,
  `Analysis/Sobolev/Wkp/Restriction.lean:141`); `TauCeti.W1p0.extendByZeroL` and
  `TauCeti.Wkp0.extendByZeroₗᵢ` (`Analysis/Sobolev/W1p/Extension.lean:220`,
  `Analysis/Sobolev/Wkp/Extension.lean:112`): restriction to a smaller open set and zero
  extension of zero-boundary functions, isometric in every order.
- `TauCeti.W1p.denseRange_restrictL_ofTestFunctionₗ_top`
  (`Analysis/Sobolev/LipschitzDomain/GlobalExtension.lean:142`, hypothesis `p ≠ ∞`): on a
  bounded open set of `WithLp 2 (ℝ × E)` satisfying Tau Ceti's `IsLipschitzDomainWith`, the
  restrictions of whole-space test functions are dense in `W^{1,p}(Ω)`; §1.8's `Γ = ∅` case.
  `TauCeti.W1p.compL` (`Analysis/Sobolev/W1p/ChangeOfVariables.lean:274`): precomposition with
  an injective differentiable map with bounded derivative and Jacobian bounded below is bounded
  on `W^{1,p}` for finite `p`; §1.8's Lipschitz shears.
- `TauCeti.Wkp.dense_contDiffOn_representatives`
  (`Analysis/Sobolev/Wkp/MeyersSerrin.lean:291`, hypothesis `p ≠ ⊤`): Meyers–Serrin in every
  order on an arbitrary open set, used at order one as `… hp 1`;
  `TauCeti.Wkp.dense_contDiff_representatives`
  (`Analysis/Sobolev/Wkp/SmoothDensity.lean:93`) and `TauCeti.wkp0Submodule_top_eq_top`
  (`Analysis/Sobolev/Wkp/Density.lean:130`), both under `p ≠ ⊤`: every-order smooth density on
  `ℝⁿ` and `W^{k,p}_0(ℝⁿ) = W^{k,p}(ℝⁿ)` for finite `p`.
- `TauCeti.W1p0.sobolevEmbeddingL` with `W1p0.norm_sobolevEmbeddingL_le`
  (`Analysis/Sobolev/Embedding.lean:385,422`): the Gagliardo–Nirenberg–Sobolev embedding
  `W^{1,p}_0(Ω) → L^{p*}(Ω)` for `1/p* = 1/p − 1/n`, `p* < ∞`.
- `TauCeti.W1p.morreyRepresentative`, `W1p.holderWith_morreyRepresentative` and
  `W1p.morreyEmbedding` (`Analysis/Sobolev/W1p/Morrey.lean:156,161`,
  `Analysis/Sobolev/W1p/HolderEmbedding.lean:157`): Morrey's theorem on `ℝⁿ` for `n < p < ∞`,
  with the `1 − n/p`-Hölder representative.
  `TauCeti.enorm_sub_setAverage_le_of_starConvex_of_finrank_lt`,
  `TauCeti.enorm_sub_setAverage_le_of_convex_of_finrank_lt`,
  `TauCeti.enorm_sub_le_of_mem_ball_of_finrank_lt`, `TauCeti.enorm_sub_le_of_contDiff_of_finrank_lt`
  and `TauCeti.holderWith_of_contDiff_of_finrank_lt`
  (`Analysis/Sobolev/Morrey.lean:145,166,181,248,276`): Morrey's inequality for `C¹` functions
  with `p > n`, as the deviation of `u(x)` from the mean of `u` over a subset of positive measure
  of an open set star-convex about `x`, respectively of a bounded convex open set, and as
  `‖u(x) − u(y)‖ ≤ C(n, p, μ)(2r)^{1−n/p}‖Du‖_{Lᵖ}` on a ball of radius `r` and
  `≤ C(n, p, μ)(2|x − y|)^{1−n/p}‖Du‖_{Lᵖ}` on the whole space, with the explicit constant
  `C = 2^{n+1}/(nω) · K^{1−1/p}`, `K = nω(p − 1)/(p − n)`, `ω = μ(B(0,1))`, and the
  `1 − n/p`-Hölder conclusion for `C¹` functions with `Du ∈ Lᵖ`. `TauCeti.W1p.mul`,
  `W1p.norm_mul_le` and `W1p.mulL` (`Analysis/Sobolev/W1p/SupercriticalMultiplication.lean:320,500,515`):
  `W^{1,p}(ℝⁿ)` is an algebra for `p > n`, with the weak Leibniz rule.
- `TauCeti.W1p.norm_value_le_mul_norm_gradient_of_subset_slab` and `…_of_subset_ball`
  (`Analysis/Sobolev/Poincare/W1p0.lean:92,112`, finite `p`): zero-boundary Poincaré with the
  enclosing width as constant. `TauCeti.W1p.eLpNorm_value_sub_setAverage_le_of_convex` and
  `…_of_eq_ball` (`Analysis/Sobolev/Poincare/Wirtinger/W1p.lean:168,303`, finite `p`):
  Poincaré–Wirtinger on bounded convex open sets, with constant `2^(n+1) R` on a ball of radius
  `R`. `TauCeti.not_exists_eLpNorm_le_const_mul_eLpNorm_fderiv` and
  `…_euclideanSpace` (`Analysis/Sobolev/Poincare/WholeSpace.lean:108,133`): on a
  finite-dimensional space with an additive Haar measure, and on `ℝⁿ` with Lebesgue measure, no
  constant `C` has `‖u‖_p ≤ C‖Du‖_p` for every compactly supported `C¹` function `u`, for any
  `p ≠ 0` including `p = ∞`, by dilation.
- `TauCeti.W1p.hyperplaneTrace` with `W1p.hyperplaneTrace_ofTestFunction_apply_ae`,
  `W1p.norm_hyperplaneTrace_le` and `W1p.hyperplaneTrace_unique`
  (`Analysis/Sobolev/Trace/Hyperplane.lean:182,187,199,219`): the `L²` trace of a whole-space
  `H¹` function on a hyperplane, agreeing with restriction on test functions;
  `ContDiff.norm_rpow_le_integral_Ioi` and `ContDiff.norm_rpow_le_integral`
  (`MeasureTheory/Integral/EndpointEstimates.lean`): the one-dimensional energy estimate
  `‖g(a)‖ʳ ≤ ∫_{t>a} ((r − 1)‖g‖ʳ + ‖g'‖ʳ)` for `1 ≤ r` and compactly supported `C¹` curves in a
  real normed space, at `r = 2` the estimate `g(a)² ≤ ∫_{t>a} (g² + g'²)`, the flat-boundary `H¹`
  trace inequality behind it.
- `TauCeti.W1p0.isCompactOperator_valueL` (`Analysis/Sobolev/RellichKondrachov.lean:141`,
  bounded open `Ω`, `p ≠ ∞`): Rellich compactness of `W^{1,p}_0(Ω) → Lᵖ(Ω)`.
  `TauCeti.W1p.isCompactOperator_value_restrictL` (`Analysis/Sobolev/W1p/LocalCompactness.lean`,
  `1 ≤ p ≤ ∞`): restriction of `W^{1,p}(Ω)` to an open `V` with compact closure inside `Ω` is compact
  into `Lᵖ(V)`, for every open `Ω`, with no boundary regularity.
- `TauCeti.exists_norm_le_hasWeakLineDerivOn_of_frequently_eLpNorm_inv_mul_sub_le`
  (`Analysis/Sobolev/DifferenceQuotient.lean:172`): the `L²` difference-quotient criterion; a
  locally integrable function on `Ω` whose difference quotients in a direction `v` are bounded by
  `C` in `L²(K)` for every compact `K ⊆ Ω` along arbitrarily small steps has a weak derivative in
  the direction `v` lying in `L²(Ω)` with norm at most `C`.
- `TauCeti.HasWeakFDerivOn.contDiff_smul` (`Analysis/Sobolev/Leibniz.lean:139`),
  `TauCeti.W1p.contDiffSMul`, `W1p.norm_contDiffSMul_le`, `W1p.contDiffSMulL` and
  `W1p.contDiffSMul_mem_w1p0Submodule` (`Analysis/Sobolev/W1p/Multiplication.lean:116,206,250`):
  the Leibniz rule for a smooth multiplier of a weakly differentiable function, and
  multiplication by a smooth `ψ` with `ψ, ∇ψ` bounded by `M` as a bounded operator of norm at
  most `2M` on `W^{1,p}(Ω)` preserving `W^{1,p}_0(Ω)`: the cut-off device of Layer 1.
  `TauCeti.W1p.posPartAbove` and `TauCeti.W1p.posPart` with `W1p.hasWeakFDerivOn_posPartAbove`
  (`Analysis/Sobolev/W1p/ChainRule.lean:759,791,587`), `TauCeti.W1p.continuous_posPartAbove`,
  `W1p.continuous_posPart`, `W1p.posPartAbove_mem_w1p0Submodule` and
  `W1p.posPart_mem_w1p0Submodule` (`Analysis/Sobolev/W1p/Truncation.lean:124,182,189,203`): for
  finite `p` and a level `k ≥ 0`, the truncation `(u − k)⁺` of `u ∈ W^{1,p}(Ω)` lies in
  `W^{1,p}(Ω)` with weak gradient `1_{u>k}∇u`, is continuous in the `W^{1,p}` norm, and lies in
  `W^{1,p}_0(Ω)` when `u` does, with no boundedness or boundary regularity of `Ω`.
- `TemperedDistribution.exists_w1p_value_ae_eq_of_mem_realSobolevFunctions`
  (`Analysis/Sobolev/BesselPotential/Basic.lean`): for `1 < p < ∞` and `s ≥ 1`, a real function
  in the Bessel space `H^{s,p}` agrees almost everywhere with the value of a `W^{1,p}(ℝⁿ)`
  element; at `p = 2`, `s = 1`, a real `L²` function in `H^{1,2}` is the value of a `W^{1,2}(ℝⁿ)`
  element.
- `TauCeti.HolderSpace` with its norm and completeness (`Analysis/Holder/Normed.lean:58,199,311`)
  and `TauCeti.holderSubmodule` (`Analysis/Holder/Basic.lean:45`): the bounded globally
  `α`-Hölder functions on a metric space as a Banach space, the `k = 0` case of §1.7; its
  pointwise product makes it a normed ring with `‖fg‖ ≤ ‖f‖‖g‖` in the supremum-plus-Hölder
  norm (`Analysis/Holder/Algebra.lean:63`, the `NonUnitalNormedRing` instance), the `k = 0`
  product estimate of §1.7.
  `TauCeti.C1HolderSpace` and `TauCeti.C2HolderSpace` (`Analysis/Holder/One.lean:94`,
  `Analysis/Holder/Two.lean:68`), complete when the codomain is: the bounded `C¹`, respectively
  `C²`, maps on a whole normed space with bounded derivatives and bounded globally `α`-Hölder top
  derivative, normed by the maximum of the supremum norm and the Hölder norm of the derivative
  data, which is equivalent to the sum norm `‖f‖_∞ + ‖Df‖_∞ + [Df]_α`; these are the `k = 1, 2`
  cases of `C_b^{k,α}(ℝⁿ)` in §1.7.
- `TauCeti.maximalFunction`, `TauCeti.mul_measure_lt_maximalFunction_le` and
  `measure_lt_maximalFunction_le` (`MeasureTheory/Integral/MaximalFunction.lean:125,363,406`),
  with `ae_maximalFunction_lt_top` following them: the centred Hardy–Littlewood
  maximal function on a finite-dimensional space with an additive Haar measure and its
  weak-type `(1,1)` bound with constant `4ⁿ`, for every function without a measurability
  hypothesis. `TauCeti.maximalFunction_le_eLpNormEssSup`, `maximalFunction_const`,
  `maximalFunction_zero` and `lowerSemicontinuous_maximalFunction` (`:171,179,211,292`): the
  `L^∞` bound with constant `1`, the values on constants and on `0`, and lower semicontinuity.
  `TauCeti.lintegral_rpow_maximalFunction_le` and `TauCeti.eLpNorm_maximalFunction_le`
  (`:447,484`): the strong-type `(p,p)` inequality for `1 < p < ∞`,
  `∫ (Mf)^p ≤ (2p·2^{p−1}/(p−1)) · 4ⁿ ∫ |f|^p`, for every `f` with `‖f‖ₑ` almost everywhere
  measurable, and its `eLpNorm` form; the constant blows up like `(p − 1)^{−1}` as `p → 1`.
- `TauCeti.lintegral_rpow_le_of_meas_ofReal_lt_le`
  (`MeasureTheory/Integral/Marcinkiewicz/General.lean:416`) and
  `TauCeti.lintegral_rpow_le_of_mul_meas_lt_le_of_le_eLpNormEssSup`
  (`MeasureTheory/Integral/Marcinkiewicz/Basic.lean:369`): the diagonal Marcinkiewicz
  interpolation engines, stated on distribution functions, between two finite exponents and
  between a weak-type `(p₀,p₀)` bound and an `L^∞` bound.
- `TauCeti.PDE.UniformlyEllipticOn` (`Analysis/PDE/Ellipticity/Basic.lean:474`): the pointwise
  operator-bound ellipticity predicate of the Conventions.
- `TauCeti.PDE.energyIntegrand` (`Analysis/PDE/EnergyForm/Basic.lean:86`),
  `TauCeti.PDE.energyFormH1`, `energyFormH1L` and `energyFormH1L0`
  (`Analysis/PDE/EnergyForm/Sobolev.lean:372,524,600`) with `energyFormH1_comm_of_isSymm_ae`
  (`:449`) and `energyFormH1_poincare_constant_pos` (`:459`): the energy bilinear form
  `∫ (∇v · a∇u + (b · ∇u) v + c u v)` on `H¹(Ω)` and `H¹₀(Ω)`, bounded whenever the energy
  density is essentially bounded.
- `IsCoercive.solutionOfFunctional` with `apply_solutionOfFunctional_eq` and
  `eq_solutionOfFunctional` (`Analysis/InnerProductSpace/LaxMilgram.lean:119`): the Lax–Milgram
  solution of `B(u, ·) = ℓ` for a coercive form and a continuous functional `ℓ`.
- `TauCeti.PDE.dirichletForcing`, `IsWeakSolutionDirichlet`,
  `isWeakSolutionDirichlet_iff_forall_testFunction`, `norm_le_of_isWeakSolutionDirichlet`,
  `isCoercive_energyFormH1L0`, `weakSolutionDirichlet`, `existsUnique_isWeakSolutionDirichlet`
  and `existsUnique_isWeakSolutionDirichlet_laplacian_of_subset_ball`
  (`Analysis/PDE/DirichletProblem.lean:135,175,194,227,245,260,292,444`): the weak Dirichlet
  problem with `L²` forcing, its a priori bound, and existence and uniqueness by Lax–Milgram,
  including the Poisson problem on every open set inside a ball.
- `TauCeti.PDE.dirichletMassOperator`, `IsWeakSolutionDirichletMassShift`,
  `finiteDimensional_ker_one_sub_smul_dirichletMassOperator` and
  `fredholmAlternative_isWeakSolutionDirichlet_sub_const`
  (`Analysis/PDE/FredholmAlternative.lean:75,105,177,193`), on top of
  `IsCoercive.formPerturbationOperator` and `IsCoercive.fredholmAlternative_formPerturbation`
  (`Analysis/InnerProductSpace/Variational/Fredholm.lean:65,132`): for a coercive bounded form on
  a bounded open set, the mass shift `c − κ` has either a nonzero homogeneous weak solution or a
  unique weak solution for every `L²` forcing, with finite-dimensional homogeneous space.
- `TauCeti.PDE.dirichletSolutionOperator`, `IsDirichletEigenvalue`,
  `firstDirichletEigenvalue`, `isDirichletEigenvalue_first`, `firstDirichletEigenvalue_pos`,
  `isLeast_rayleighQuotient_firstDirichletEigenvalue`,
  `exists_hilbertBasis_forall_isDirichletEigenvalue` and
  `existsUnique_isWeakSolutionDirichlet_sub_const_of_not_isDirichletEigenvalue`
  (`Analysis/PDE/Spectrum.lean:146,218,296,343,362,447,544,581`): for a symmetric coercive
  bounded form on a bounded open set, the compact self-adjoint solution operator, the Dirichlet
  eigenvalues as its reciprocal eigenvalues, the first eigenvalue as the least Rayleigh quotient
  on a **nonempty** domain, an orthonormal eigenbasis of `L²(Ω)` with positive eigenvalues and
  the eigenfunction expansion of the solution. The first-eigenvalue theorems carry the
  nonemptiness hypothesis `hOmega_nonempty` explicitly.
- `TauCeti.PDE.value_nonpos_of_energyFormH1_nonpos`, `value_le_of_energyFormH1_le` and
  `UniformlyEllipticOn.value_le_of_small_drift_of_subset_ball`
  (`Analysis/PDE/MaximumPrinciple/Weak.lean:141,196,420`): the weak maximum principle for weak
  sub- and supersolutions, with the small-drift and Poincaré hypotheses it needs.
- `TauCeti.PDE.UniformlyEllipticOn.exists_lowerOrder_eq_restrictL`
  (`Analysis/PDE/Regularity/Interior.lean:585`): interior `H²` regularity for a constant
  principal coefficient matrix, bounded `b, c` and `L²` forcing, with no boundary condition;
  `TauCeti.PDE.UniformlyEllipticOn.exists_lowerOrder_eq_restrictL_of_locallyLipschitzOn`
  (`Analysis/PDE/Regularity/Interior.lean:787`): the same for `x ↦ a(x)` locally Lipschitz on
  `Ω`; `TauCeti.PDE.UniformlyEllipticOn.exists_lowerOrder_eq` with `energyFormH1_translate` and
  `energyFormH1_differenceQuotient_eq_neg` (`Analysis/PDE/Regularity/Basic.lean:316,100,142`):
  the whole-space `H²` theorem for a constant principal matrix and `L²` forcing, with the
  translation and discrete integration-by-parts identities of the difference-quotient method.
- `TauCeti.PDE.exists_holderOnWith_preciseRepresentative` and
  `exists_holderOnWith_preciseRepresentative_of_isCompact`
  (`Analysis/PDE/Regularity/HolderContinuity.lean:76,162`): De Giorgi's Hölder continuity of
  weak solutions of `−∂ⱼ(aⁱʲ∂ᵢu) = 0` under `UniformlyEllipticOn`, in every dimension `n ≥ 1`,
  with exponent and constant depending only on
  `λ, Λ, n` and the constant `C R^(−α) R^(−n/2) ‖u‖_{L²(Ω)}` on a set whose closed
  `R`-thickening lies in `Ω`; the representative is the precise representative. Its two inputs
  are pinned under the same predicate.
  `TauCeti.PDE.UniformlyEllipticOn.setIntegral_sq_mul_max_sub_sq_le`,
  `TauCeti.PDE.exists_ae_value_le_add_mul_rpow_mul_rpow_mul_sqrt_setIntegral_of_forall_eLpNorm_le`,
  `TauCeti.PDE.exists_ae_value_le_add_mul_rpow_mul_sqrt_setIntegral` and
  `TauCeti.PDE.exists_ae_abs_value_le_mul_rpow_mul_sqrt_setIntegral`
  (`Analysis/PDE/Regularity/LocalBoundedness/Basic.lean`): De Giorgi's energy recursion
  between two truncation levels of a weak subsolution under a Sobolev inequality
  `‖v‖_q ≤ S‖∇v‖₂` on `W^{1,2}_0(Ω)` with `q > 2`; local boundedness above a level,
  `u ≤ k + D R^{−n/2}‖(u − k)⁺‖_{L²(B(x₀,R))}` almost everywhere on `B(x₀, R/2)` for a weak
  subsolution and `B(x₀, R) ⊆ Ω`, first under such a Sobolev inequality on the ball, with
  `S^{1/α} R^{−1/α}`, `α = 1 − 2/q`, in place of `R^{−n/2}`, and then in every dimension `n ≥ 1`;
  and the two-sided bound `|u| ≤ D R^{−n/2}‖u‖_{L²(B(x₀,R))}` almost everywhere on `B(x₀, R/2)`
  for weak solutions in every dimension `n ≥ 1`, with `D` depending on `λ, Λ, n` and the Haar
  normalization.
  `TauCeti.W1p.sub_mul_measureReal_mul_measureReal_le_of_convex`, `…_of_eq_ball`,
  `…_of_ball_subset` and `TauCeti.W1p.sq_sub_mul_measureReal_mul_measureReal_le_of_ball_subset`
  (`Analysis/Sobolev/Poincare/Wirtinger/DeGiorgi.lean:119,205,227,268`): De Giorgi's
  isoperimetric inequality `(l − k)|{u ≥ l}||{u ≤ k}| ≤ ω (diam Ω)^{n+1} ∫_{k<u<l} |∇u|` on
  bounded convex open sets and on balls, for every `1 ≤ p ≤ ∞`.
  `TauCeti.PDE.exists_sqrt_mul_measureReal_le_mul_measureReal_ball`
  (`Analysis/PDE/Regularity/LevelSetDecay.lean:112`): the decay
  `√j · |{u ≥ M − (M − k)/2^j} ∩ B(x₀, R)| ≤ C|B(x₀, R)|` of the upper level sets of a weak
  subsolution bounded by `M` on `B(x₀, 2R) ⊆ Ω` whose sublevel set `{u ≤ k}` fills a proportion
  `θ` of `B(x₀, R)`, with `C = C(λ, Λ, θ, n)` independent of `R` and of the Haar normalization.
  `TauCeti.PDE.exists_ae_value_le_sub_mul_sub`, `…_or_add_mul_sub_le`,
  `TauCeti.PDE.exists_ae_value_mem_Icc_add_pow_mul_sub`, `…_add_mul_rpow_mul_sub` and
  `TauCeti.PDE.exists_ae_value_mem_Icc_add_mul_rpow_mul_rpow_mul_sqrt_setIntegral`
  (`Analysis/PDE/Regularity/Oscillation.lean:96,215,297,361,436`), all in every dimension
  `n ≥ 1`: the reduction
  of the supremum `u ≤ M − δ(M − k)` on `B(x₀, R/2)`, the oscillation-decay dichotomy for weak
  solutions, the geometric decay along the balls `B(x₀, R/4^j)`, the power law
  `osc_{B(x₀,r)} u ≤ C(r/R)^α osc_{B(x₀,R)} u` with `0 < α ≤ 1`, and the interior oscillation
  estimate: for `B(x₀, R) ⊆ Ω` and `0 < r ≤ R/2`, a weak solution takes values almost everywhere
  on `B(x₀, r)` in an interval of length `C(r/R)^α R^{−n/2}‖u‖_{L²(B(x₀,R))}`, with `α, C`
  depending on `λ, Λ, n` and the Haar normalization.
- `TauCeti.PDE.W1p.setIntegral_sq_mul_norm_gradient_sq_le_of_pointwise` and
  `TauCeti.PDE.UniformlyEllipticOn.setIntegral_sq_mul_norm_gradient_sq_le`
  (`Analysis/PDE/Caccioppoli/Basic.lean:75,176`): the Caccioppoli inequality;
  `TauCeti.PDE.UniformlyEllipticOn.setIntegral_sq_mul_norm_gradient_posPartAbove_sq_le` and
  `TauCeti.PDE.exists_setIntegral_ball_norm_gradient_posPartAbove_sq_le`
  (`Analysis/PDE/Caccioppoli/Truncation.lean:198,226`): the Caccioppoli inequality for the
  truncation `(u − k)⁺` of a weak subsolution, `∫ ψ²|∇(u − k)⁺|² ≤ (2Λ/λ)²∫ |∇ψ|²((u − k)⁺)² +
  (2/λ)∫ ψ² f (u − k)⁺`, and its form on concentric balls.
- `TauCeti.newtonianKernel` with `laplacian_newtonianKernel`, `harmonicOnNhd_newtonianKernel`
  and `newtonianKernel_three` (`Analysis/PDE/FundamentalSolution/Euclidean/Basic.lean:56,246,272,343`),
  `TauCeti.hasWeakFDerivOn_newtonianKernel`, `TauCeti.integral_laplacian_mul_newtonianKernel`
  and `…_sub` (`Analysis/PDE/FundamentalSolution/Euclidean/DistributionalLaplacian.lean:205,261,284`):
  for `n ≥ 3` the kernel is weakly differentiable across its pole with its classical derivative
  and `−ΔΦ = δ₀` holds distributionally, `∫ Δf · Φ = −f(0)` and `∫ Δf · Φ(· − a) = −f(a)` for
  `C²` compactly supported `f`; `TauCeti.integral_laplacian_mul_ballGreenKernel`
  (`Analysis/PDE/GreenFunction/DistributionalLaplacian.lean:41`): the same identity for the
  Green kernel of the unit ball against test functions supported in the ball, `n ≥ 3`;
  `TauCeti.ballGreenKernel`, `ballGreenKernel_eq_zero_of_norm_eq_one_right`,
  `harmonicOnNhd_ballGreenKernel`, `ballPoissonKernel` and `ballPoissonKernel_pos`
  (`Analysis/PDE/GreenFunction/Ball.lean:273,295,317,365,378`): the fundamental solution in every
  dimension and the Green and Poisson kernels of the unit ball.
- `TauCeti.perronFamily`, `TauCeti.perronSolution` and `harmonicOnNhd_perronSolution`
  (`Analysis/PDE/Perron/Basic.lean:133,157,348`): Perron's upper solution on a bounded open set
  is harmonic. `TauCeti.IsBarrier`, `TauCeti.tendsto_perronSolution_of_isBarrier`,
  `perronSolution_eq_of_isBarrier`, `continuousOn_perronSolution`,
  `exists_harmonicOnNhd_continuousOn_closure_eqOn_frontier`, `isBarrier_newtonianKernel_sub`,
  `isBarrier_log_norm_sub` and
  `exists_harmonicOnNhd_continuousOn_closure_eqOn_frontier_of_exterior_sphere`
  (`Analysis/PDE/Perron/Barrier.lean:73,162,181,190,212,238,260,281`): a barrier at `ξ` relative
  to `Ω` is a function superharmonic on `Ω`, continuous on the closure, zero at `ξ` and positive
  elsewhere on the closure; at a barrier point where the bounded datum is continuous along the
  frontier, the Perron solution tends to the datum within the closure and equals it there; when
  every frontier point has a barrier, the Perron solution of continuous data is continuous on
  the closure and solves the Dirichlet problem; and the exterior-sphere condition (a closed ball
  centred at `y ≠ ξ` meeting the closure only at `ξ`) supplies the barrier
  `Φ(ξ − y) − Φ(x − y)` for `n ≠ 2` and `log|x − y| − log|ξ − y|` in two dimensions, so the
  Dirichlet problem is solvable on every bounded open subset of `ℝⁿ` with the exterior-sphere
  condition at each frontier point, in every dimension.
- `InnerProductSpace.HarmonicOnNhd.le_three_pow_mul_of_nonneg` and
  `IsCompact.harnack_inequality` (`Analysis/PDE/Harnack/Basic.lean:92,178`);
  `TauCeti.eqOn_const_of_harmonicOnNhd_of_isLocalMax` and `…_of_isMaxOn`
  (`Analysis/PDE/Harnack/StrongPrinciple.lean:104,181`): Harnack's inequality, in the
  scale-invariant form `u(x) ≤ 3ⁿ u(y)` for `x, y ∈ B(c, r)` and `u ≥ 0` harmonic on `B(c, 4r)`
  and in the compact-subset form, and the strong maximum principle for harmonic functions.
  `TauCeti.harnack_inequality` (`Analysis/PDE/Harnack/Planar.lean:307`): on a planar disk
  `B(c, R)`, `f(x) ≤ ((R + r)/(R − r))² f(y)` for `x, y` in the closed disk of radius `r < R` and
  `f ≥ 0` harmonic on `B(c, R)`, the sharp constant.
  `TauCeti.tendstoLocallyUniformlyOn_iSup_of_monotone` and `TauCeti.harmonicOnNhd_iSup_of_monotone`
  (`Analysis/PDE/Harnack/Convergence.lean:54,90`): Harnack's convergence theorem, a family of
  harmonic functions on a preconnected open set, monotone at every point and bounded above at
  one point, converges locally uniformly to a harmonic function.
- `InnerProductSpace.HarmonicOnNhd.setAverage_ball_eq`
  (`Analysis/InnerProductSpace/Harmonic/MeanValue/Basic.lean:328`),
  `TauCeti.harmonicOnNhd_of_setAverage_ball_eq` and
  `TauCeti.harmonicOnNhd_iff_continuousOn_setAverage_ball_eq`
  (`Analysis/InnerProductSpace/Harmonic/MeanValue/Converse.lean:68,116`): the mean-value property
  on balls in every dimension, for an additive Haar measure, and its converse: a function
  continuous on an open set that equals its ball average at every point for arbitrarily small
  radii is harmonic. `TauCeti.harmonicOnNhd_of_tendstoLocallyUniformlyOn`
  (`Analysis/InnerProductSpace/Harmonic/Convergence.lean:47`): a locally uniform limit of harmonic
  functions is harmonic. `TauCeti.SubharmonicOn` with `SubharmonicOn.le_of_le_frontier`,
  `SubharmonicOn.le_of_le_sphere` and `SubharmonicOn.le_of_le_frontier_of_subharmonicOn_neg`
  (`Analysis/InnerProductSpace/Harmonic/Subharmonic.lean:74,147,189,242`): continuous subharmonic
  functions defined by the local sub-mean-value inequality, closed under maxima, and their
  comparison with harmonic and superharmonic functions on bounded open sets and balls.
- `TauCeti.le_of_mul_le_laplacian_add_fderiv_le_frontier`
  (`Analysis/InnerProductSpace/Laplacian/LowerOrderMaximumPrinciple.lean:54`),
  `TauCeti.eqOn_const_of_mul_le_laplacian_add_fderiv_of_isMaxOn`
  (`Analysis/InnerProductSpace/Laplacian/StrongMaximumPrinciple.lean:212`),
  `TauCeti.le_of_laplacian_le_of_le_frontier`
  (`Analysis/InnerProductSpace/Laplacian/Comparison.lean:62`) and
  `TauCeti.fderiv_pos_of_mul_le_laplacian_add_fderiv_of_lt_ball_of_le_sphere`
  (`Analysis/InnerProductSpace/Laplacian/HopfLemma.lean:253`): for the identity principal
  coefficient, the operator `−Δ − b·∇ + c` on a finite-dimensional inner product space with
  `‖b‖ ≤ β` and `0 ≤ c ≤ γ`, in the roadmap's sign convention (subsolutions satisfy
  `c u ≤ Δu + b·∇u`): the weak maximum principle on a compact set (a `C²` subsolution bounded
  by `m ≥ 0` on the frontier is bounded by `m`), the strong maximum principle on a preconnected
  open set for a subsolution attaining a nonnegative maximum, the comparison principle
  `Δg ≤ Δf` inside and `f ≤ g` on the frontier give `f ≤ g` (for the Laplacian), and the Hopf
  lemma in derivative form: a subsolution on `B(y, R)`, continuous on the closed ball and
  differentiable at `x₀ = y + R e` with `‖e‖ = 1`, nonnegative at `x₀`, strictly below `u(x₀)`
  inside the ball and at most `u(x₀)` on the sphere, has `∂_e u(x₀) > 0`. The pure, zeroth-order
  and drift cases, with the comparison and Dirichlet-uniqueness statements for `−Δ + c` and
  `Δ + b·∇`, are `TauCeti.le_of_laplacian_nonneg_le_frontier`
  (`Analysis/InnerProductSpace/Laplacian/WeakMaximumPrinciple.lean:119`),
  `TauCeti.le_of_mul_le_laplacian_le_frontier` and
  `TauCeti.eqOn_of_laplacian_sub_mul_eq_of_eqOn_frontier`
  (`Analysis/InnerProductSpace/Laplacian/ZerothOrderMaximumPrinciple.lean:75,164`) and
  `TauCeti.le_of_laplacian_add_fderiv_nonneg_le_frontier` and
  `TauCeti.eqOn_of_laplacian_add_fderiv_eq_of_eqOn_frontier`
  (`Analysis/InnerProductSpace/Laplacian/DriftMaximumPrinciple.lean:288,353`), and the
  necessity of the sign condition `c ≥ 0`, witnessed by `sin` on `[0, π]` with `Δ sin = −sin`
  and, for every constant `c < 0`, by `sin(√(−c) x)` on `[0, π/√(−c)]` with `Δu = cu`,
  is `TauCeti.exists_laplacian_eq_mul_eqOn_zero_frontier_pos_of_neg`
  (`Analysis/InnerProductSpace/Laplacian/SignCondition.lean`). Section 3.2 extends
  all four to variable symmetric principal coefficients.
- `TauCeti.halfSpaceGreenKernel` with `halfSpaceGreenKernel_pos`,
  `harmonicOnNhd_halfSpaceGreenKernel` and `TauCeti.halfSpacePoissonKernel`
  (`Analysis/PDE/GreenFunction/HalfSpace.lean:39,76,92,115`): the method-of-images Green and
  Poisson kernels of the half-space with unit inward normal `v`, a Green kernel for `n = 1` and
  `n ≥ 3`, with no claim at `n = 2` where `newtonianKernel` is degenerate;
  `TauCeti.planarNewtonianKernel` (`Analysis/PDE/FundamentalSolution/Planar.lean:47`),
  `TauCeti.planarGreenKernel` and `TauCeti.planarGreenKernelDisk`
  (`Analysis/PDE/GreenFunction/Planar.lean:47`, `Analysis/PDE/GreenFunction/Disk.lean:35`): the
  logarithmic kernel `−(2π)^{−1} log|z|` of `−Δ` on `ℂ` and the Dirichlet Green kernels of planar
  disks built from it.
- `TauCeti.ballPoissonIntegral`, `harmonicOnNhd_ballPoissonIntegral`,
  `tendsto_ballPoissonIntegral` and
  `exists_harmonicOnNhd_ball_continuousOn_closedBall_eqOn_sphere`
  (`Analysis/PDE/PoissonIntegral/Ball.lean:138,153,261,362`): the Poisson integral of continuous
  data on the unit sphere is harmonic in the ball and attains its data at the sphere, so the
  Dirichlet problem on a ball with continuous boundary data has a solution continuous up to the
  boundary.
- `ContinuousLinearMap.index` (`Topology/Algebra/Module/ContinuousLinearMap/Index.lean:61`),
  `TauCeti.isFredholm_one_sub` and `ContinuousLinearMap.index_one_sub_eq_zero`
  (`Analysis/Fredholm/CompactPerturbation.lean:65,151`): the Fredholm index
  `dim ker T − dim coker T`, and the Riesz–Schauder theorem that `I − K` is Fredholm of index
  zero for a compact `K` on a Banach space over an `RCLike` field.
- `TauCeti.le_of_deriv_sub_laplacian_le_of_le_parabolicBoundary` and
  `eqOn_of_deriv_sub_laplacian_eq_of_eqOn_parabolicBoundary`
  (`Analysis/PDE/MaximumPrinciple/Parabolic.lean:252,301`): the classical parabolic maximum
  principle on a compact cylinder.
- `TauCeti.heatKernel` with `heatKernel_pos`, `integral_heatKernel`,
  `heatKernel_convolution_heatKernel`, `laplacian_heatKernel`, `hasDerivAt_heatKernel` and
  `fourier_heatKernel` (`Analysis/PDE/HeatKernel/Basic.lean:68,77,163,177,109,131,213`): the
  Gaussian kernel, its mass, semigroup identity, heat equation and Fourier transform
  `exp(−4π²t|ξ|²)`. `TauCeti.tendsto_setIntegral_compl_ball_heatKernel`,
  `TauCeti.norm_heatKernel_convolution_le`, `TauCeti.norm_heatKernel_convolution_sub_le`,
  `TauCeti.tendsto_heatKernel_convolution` and `TauCeti.tendstoUniformly_heatKernel_convolution`
  (`Analysis/PDE/HeatKernel/ApproximateIdentity.lean:83,115,130,169,194`): the kernel's mass
  outside any ball about the origin tends to `0` as `t ↓ 0`; `‖Γ(t) * g‖_∞ ≤ M` for every
  `t > 0` when `‖g‖ ≤ M` almost everywhere (the `L^∞` contraction); the two-region estimate
  `‖(Γ(t) * g)(x) − a‖ ≤ ε + (M + ‖a‖)∫_{|z|≥r} Γ(t)` when `‖g(x − z) − a‖ ≤ ε` for `|z| < r`;
  `(Γ(t) * g)(x) → g(x₀)` as `(t, x) → (0⁺, x₀)` at a point of continuity of a bounded
  measurable `g`; and `Γ(t) * g → g` uniformly as `t ↓ 0` for bounded uniformly continuous `g`,
  the strong continuity at `t = 0` of §6.3's `BUC` realization.
- `TauCeti.Semigroups.StronglyContinuousSemigroup` and `TauCeti.Semigroups.ContractionSemigroup`
  (`Analysis/Semigroups/Basic.lean:43,211`), the generator files under
  `Analysis/Semigroups/Generator/`, `TauCeti.Semigroups.hilleYosida_generation`
  (`Analysis/Semigroups/Generation/HilleYosida/Generation.lean:205`) and
  `Analysis/Semigroups/Generation/LumerPhillips.lean`, and
  `TauCeti.Semigroups.IsClassicalSolution`, `TauCeti.Semigroups.IsMildSolution` with
  `IsClassicalSolution.unique` and `IsMildSolution.unique`
  (`Analysis/Semigroups/CauchyProblem/Basic.lean:49,91`,
  `Analysis/Semigroups/CauchyProblem/Uniqueness.lean:80,86`), the abstract Cauchy problem
  `u' = Au`, `u(0) = x`, whose classical solutions are the orbits of domain points and whose
  mild solutions are the orbits of all points, uniquely: the implementation of
  OneParameterSemigroups Part A that §6.3 instantiates.
- Tau Ceti has no Riesz–Thorin theorem, no Calderón–Zygmund operator, no Lipschitz-domain predicate
  or domain trace on `EuclideanSpace ℝ (Fin (n+1))`, no Hölder space of order `k ≥ 3` or on a proper
  open subset, no Hölder space of parabolic type, no barrier under the exterior-cone condition, no
  heat convolution as a bounded operator on `Lᵖ` or on a space of uniformly continuous functions,
  and no classical maximum principle or Hopf lemma for variable principal coefficients.

### From TauCetiRoadmap.OneParameterSemigroups

Part A: strongly continuous semigroups on real Banach spaces, their generators as densely
defined `LinearPMap`s, the growth bound, the resolvent `R(λ, A)`, Hille–Yosida and
Lumer–Phillips, and the uniqueness of the semigroup generated by a given generator. Section 6.3
consumes the generation and uniqueness theorems through the Tau Ceti declarations above and
proves the heat semigroup's domain equalities as an instance.

### From TauCetiRoadmap.OperatorTheory

The ownership boundaries of its family README: unbounded operators are Mathlib `LinearPMap`s,
the resolvent vocabulary is `TauCeti.LinearPMap` with the `zI − A` convention, and the
partial-operator spectrum lives in that namespace. Sections 4.4 and 6.3 use this vocabulary for
the Dirichlet realization of `−Δ` and the heat generator and define no second one.

### From TauCetiRoadmap.BanachAlgebras and TauCetiRoadmap.AlgebraicTopology

BanachAlgebras A8: Schauder's fixed-point theorem for a continuous self-map with relatively
compact range of a nonempty closed bounded convex subset of a real Banach space, built on
AlgebraicTopology Stage 2, item 7, the finite-dimensional Brouwer theorem for nonempty compact
convex subsets. Section 9.2 consumes the real Schauder theorem; no fixed-point engine is built
here.

## How to read the build

Layer 1 builds the function spaces on a domain that everything else uses, from the pinned carriers
upward: interval classes, the `p = ∞` density distinctions, the Bessel comparison, embeddings,
Poincaré, the
Lipschitz-domain predicate with its graph measure, trace, extension and Rellich compactness, Hölder
spaces, and the spaces vanishing on a boundary part with Poincaré–Friedrichs. Layer 2 is the
harmonic-analysis engine: the uncentred and dyadic maximal functions with the Fefferman–Stein
inequality, interpolation, Calderón–Zygmund operators and multipliers, Gehring, BMO and VMO. Layer 3
is the classical constant-coefficient theory plus the Aleksandrov–Bakelman–Pucci estimate: mean
values, maximum principles and both Hopf lemmas, Harnack, fundamental solution, Green functions and
Perron, upper semicontinuous subharmonic functions with the Riesz representation on balls and
Hartogs' lemma. Layer 4 is the energy method: the weak form and Gårding, coercive existence with liftings
and `H⁻¹` data, the Fredholm compatibility condition, the spectrum, and the mixed and Neumann
problems with their spectra. Layer 5 is elliptic regularity in its two tracks. Layer 6 is parabolic
and evolution theory, ending with the complete classical whole-space Schauder programme F27. Layers
7–9 are the extension programmes: dyadic and Besov analysis, Strichartz estimates and quasilinear
existence. Layers 2, 3 and 4 depend only on Layer 1 and can be built in parallel; Layer 5 needs
Layers 2–4; Layer 6 needs Layers 1 and 4; Layer 7 needs Layer 2, §6.3 and §1.7; Layer 8 needs Layer
7; Layer 9 needs Layers 4 and 5.

## Layer 1: function spaces on a domain

### 1.1 Weak derivatives and Sobolev classes on intervals (A1)

The carriers are the pinned `TauCeti.HasWeakFDerivOn`, `TauCeti.W1p` and `TauCeti.Wkp`, built on
Mathlib's test-function pairing, with the honest definition
`∫ u ∂^α φ = (−1)^{|α|} ∫ (D^α u) φ` for every test function `φ` and completeness in every order.
Define, for a bounded interval `(a, b)` and `1 ≤ p ≤ ∞`, the absolutely continuous
representative of a `W^{1,p}(a,b)` class and prove the identification: every class has exactly
one representative that is absolutely continuous on `[a, b]` with classical derivative in
`Lᵖ(a,b)` equal to the weak derivative, and every absolutely continuous function with derivative
in `Lᵖ` is such a representative (Leoni, *A First Course in Sobolev Spaces*, Theorem 7.13).
Prove the endpoint
fundamental theorem of calculus `u(y) − u(x) = ∫_x^y u'` for the representative and the
integration-by-parts identity `∫_a^b u'v = u(b)v(b) − u(a)v(a) − ∫_a^b uv'` for two such
representatives. At `p = 2` the class is `H¹(a,b)`, not the class of all absolutely continuous
functions. The two endpoint values of the representative are the one-dimensional traces of
§1.6, and the finite-`p` kernel statement of §1.6 specializes to the absolutely continuous
functions vanishing at both endpoints.

- The representative is unique: two continuous functions equal almost everywhere on `(a, b)`
  are equal everywhere.
- The identification is linear and the representative of a constant class is the constant.
- The map from the class to the pair of endpoint values is bounded `W^{1,p}(a,b) → ℝ²`, with a
  constant depending on `b − a` and `p`.

**Checks.**

- `u(x) = x` on `(0, 1)`: the weak derivative is the constant `1` (testing `∫ x φ' = −∫ φ`),
  the representative is `x` itself, the endpoint values are `0` and `1`, and `u` is not in the
  kernel of the endpoint map.
- `u(x) = |x|` on `(−1, 1)`: the weak derivative is `sign x`, in `L^∞`; the representative is
  absolutely continuous but not `C¹`, so the identification does not produce classical
  differentiability.
- The Cantor function on `(0, 1)` is continuous with zero classical derivative almost
  everywhere but is not absolutely continuous and has no weak derivative in `L¹`: the candidate
  derivative `0` fails `∫ u φ' = −∫ 0 · φ` for `φ` with `∫ u φ' ≠ 0`. A plausible wrong
  definition that identifies `W^{1,1}` with functions differentiable almost everywhere admits it.
- `u(x) = x²` on `(0, 1)` against `φ` supported in `(0, 1)`: `∫ x² φ' = −∫ 2x φ`, so the weak
  derivative is `2x`, and the candidate `0` leaves a nonzero right-hand side for `φ ≥ 0`
  supported in `(1/2, 1)`.

*Needs:* Tau Ceti `TauCeti.W1p`, `TauCeti.HasWeakFDerivOn`; Mathlib's absolutely continuous
functions and the fundamental theorem of calculus for the Lebesgue integral.

### 1.2 Density and zero-boundary spaces (A2)

For every open `Ω` and every order `k ≥ 0` the zero-boundary space `W^{k,p}_0(Ω)` is the pinned
`TauCeti.Wkp0`, the closure of `C_c^∞(Ω)` in the full `W^{k,p}` norm, for all `1 ≤ p ≤ ∞`. For
`1 ≤ p < ∞`, arbitrary-open-set Meyers–Serrin density of `C^∞(Ω) ∩ W^{k,p}(Ω)` in every order is
the pinned `TauCeti.Wkp.dense_contDiffOn_representatives` (Meyers–Serrin, *Proc. Nat. Acad.
Sci. U.S.A.* 51 (1964), 1055–1056; Adams–Fournier, *Sobolev Spaces*, Theorem 3.17; Evans,
§5.3.2, Theorem 2, which states the bounded case), and on `ℝⁿ` smooth density in every order and
`W^{k,p}_0(ℝⁿ) = W^{k,p}(ℝⁿ)` are the pinned `TauCeti.Wkp.dense_contDiff_representatives` and
`TauCeti.wkp0Submodule_top_eq_top`; consume them. The pinned proof is the classical
construction: an interior exhaustion and a locally finite partition of unity, mollification of each
localized term at a support-preserving radius with summable Sobolev
errors, and summation using local finiteness and the derivative/convolution identities. On a
general domain `W^{k,p}_0 = W^{k,p}` is not inferred from smooth-interior density. Keep
`W^{k,∞}` for coefficient and solution hypotheses and prove local mollifier approximation in
lower norms and in the weak-star derivative topology under the appropriate boundedness
hypotheses; full `W^{k,∞}`-norm smooth density is false and is not asserted.

- `W^{k,p}_0(Ω)` is closed, and restriction to a smaller open set maps `W^{k,p}_0(Ω)` into
  `W^{k,p}(Ω')` (pinned `Wkp.restrictL`); zero extension maps `W^{k,p}_0(Ω)` isometrically into
  `W^{k,p}_0(Ω')` for `Ω ⊆ Ω'` (pinned `Wkp0.extendByZeroₗᵢ`).
- Mollification at radius `ε` of a compactly supported `W^{k,p}` function converges in
  `W^{k,p}` as `ε → 0` for finite `p`, and the weak derivatives of the mollification are the
  mollifications of the weak derivatives inside the support-preserving region.
- For finite `p`, `W^{k,p}(Ω)` is separable and `C^∞(Ω) ∩ W^{k,p}(Ω)` is dense; for `p = ∞`
  neither holds.

**Checks.**

- The constant `1` on `ℝⁿ` lies in `W^{k,∞}(ℝⁿ)` for every `k` and is at sup-distance `1`
  from every compactly supported function: `W^{k,∞}_0(ℝⁿ) ≠ W^{k,∞}(ℝⁿ)`, while for finite `p`
  the constant is not even in `Lᵖ`.
- `|x|` on `(−1, 1)` is in `W^{1,∞}` but at `W^{1,∞}`-distance at least `1` from every `C¹`
  function, since a continuous derivative cannot be uniformly close to `sign x`.
- `x(1 − x)` on `(0, 1)` has zero endpoint values and lies in `W^{1,p}_0` for finite `p`, but
  its derivative `1 − 2x` takes the values `±1` at the endpoints while every `C_c^∞(0,1)`
  function has derivative vanishing near them, so it is not in the `W^{1,∞}`-norm closure.
- On `Ω = (0, 1)` with `k = 2`, `p = 2`, the function `x^{3/2}` has second derivative
  `(3/4) x^{−1/2}`, whose square `(9/16) x^{−1}` is not integrable at `0`; so
  `x^{3/2} ∈ W^{1,2}(0,1)` but `x^{3/2} ∉ W^{2,2}(0,1)`, and the order-two density statement is
  about a strictly smaller space than the order-one one.

*Needs:* for density: Tau Ceti `TauCeti.Wkp.dense_contDiffOn_representatives` and
`TauCeti.Wkp.dense_contDiff_representatives`; for the zero-boundary API: Tau Ceti `TauCeti.Wkp0`,
`Wkp.restrictL`, `Wkp0.extendByZeroₗᵢ`; for the
`W^{k,∞}` approximation statements: the mollifier calculus above and nothing else.

### 1.3 Agreement with the Bessel-potential scale (A3)

Prove `W^{k,2}(ℝⁿ) = H^{k,2}(ℝⁿ)` with equivalent norms for every `k`: a real `L²` function lies
in Mathlib's `TemperedDistribution.MemSobolev k 2` exactly when it is the value of an element of
`W^{k,2}(ℝⁿ)`, with the pinned
`TemperedDistribution.exists_w1p_value_ae_eq_of_mem_realSobolevFunctions` at `p = 2`, `s = 1` as
the order-one inclusion `H^{1,2} ⊆ W^{1,2}`. Prove Calderón's agreement `W^{k,p}(ℝⁿ) = H^{k,p}(ℝⁿ)` for
`1 < p < ∞` and integer `k` (Stein, *Singular Integrals*, Chapter V, §3, Theorem 3), consuming
§2.3's Mihlin–Hörmander theorem for the multipliers `ξ^α (1 + 4π²|ξ|²)^{−k/2}`. The two scales
genuinely differ at `p = 1` and `p = ∞`, so the Bessel definition is never reused as the domain
theory.

- The identification commutes with weak derivatives and with Fourier multipliers of
  polynomial symbols.
- The norms are equivalent with constants depending on `n, k, p`; at `p = 2` the Plancherel
  identity gives explicit constants.

*In Tau Ceti:* `MeasureTheory.Lp.memSobolev_natCast_iff_exists_wkp_value_eq` (the agreement for `1 < p < ∞` and every natural `k`), `TauCeti.Wkp.toBesselPotentialSpace` and `TauCeti.Wkp.exists_norm_le_mul_norm_toBesselPotentialSpace` (the equivalence of norms, with constants depending on `n, k, p` and not made explicit), `TauCeti.Wkp.toDistr_toBesselPotentialSpace_iteratedLineDerivL` and `TauCeti.Wkp.fourierMultiplierCLM_toDistr_toBesselPotentialSpace` (weak derivatives and polynomial multipliers).

**Checks.**

- At `k = 0` both sides are `L²(ℝⁿ)` and the identification is the identity.
- For `u = 1_{[0,1]}` on `ℝ`, the Fourier transform decays like `1/|ξ|`, so
  `∫ (1 + 4π²ξ²)^{1/2} |û|²` diverges: `u ∉ H^{1,2}`, matching the absence of a weak derivative
  in `L²` (the distributional derivative is `δ₀ − δ₁`).
- The Gaussian `exp(−π|x|²)` is in both scales for every `k`, with `H^{k,2}` norm
  `(∫ (1 + 4π²|ξ|²)^k exp(−2π|ξ|²) dξ)^{1/2}`, finite for every `k`.
- The `2π` witness at `k = 1`, `p = 2` on `ℝ`: Mathlib's Bessel multiplier is `(1 + ξ²)^{1/2}`,
  so for `u = exp(−πx²)`, with `û = exp(−πξ²)`, the `H^{1,2}` norm squared is
  `∫ (1 + ξ²) exp(−2πξ²) dξ = (1/√2)(1 + 1/(4π))`, while the `W^{1,2}` norm squared
  `‖u‖₂² + ‖u'‖₂² = ∫ (1 + 4π²ξ²) exp(−2πξ²) dξ = (1/√2)(1 + π)`. The norms are equivalent with
  constants `1` and `4π²` on the derivative term, not equal; a model that drops the `2π`
  equates them.

*Needs:* Mathlib `TemperedDistribution.MemSobolev`, `Lp.toTemperedDistribution`; Tau Ceti
`TemperedDistribution.exists_w1p_value_ae_eq_of_mem_realSobolevFunctions`; §2.3 Mihlin–Hörmander.

### 1.4 Embeddings (A4)

Consume Mathlib's Gagliardo–Nirenberg–Sobolev inequality and the pinned
`TauCeti.W1p0.sobolevEmbeddingL` for `1 ≤ p < n` on `W^{1,p}_0(Ω)`, and the pinned
`TauCeti.W1p.morreyRepresentative` for `n < p < ∞` on `ℝⁿ` with a Hölder representative of
exponent `1 − n/p`. The `C¹` form of Morrey's inequality with its explicit constant is pinned on
balls, on open sets star-convex about the point, on bounded convex open sets and on `ℝⁿ`
(`TauCeti.enorm_sub_le_of_mem_ball_of_finrank_lt`,
`TauCeti.enorm_sub_setAverage_le_of_starConvex_of_finrank_lt`,
`TauCeti.holderWith_of_contDiff_of_finrank_lt`), so on a bounded convex open set the
`W^{1,p}(Ω) → C^{0,1−n/p}(Ω̄)` estimate follows from the star-convex form applied on
`Ω ∩ B(x, 2|x − y|)`, the convex domain's volume lower bound `|Ω ∩ B(x, r)| ≥ c(Ω) rⁿ` for
`r ≤ diam Ω`, and §1.2's smooth density; the bounded Lipschitz case is the target below. Prove
the `p = ∞` local and global Lipschitz representative theorem on its
stated domains: on `ℝⁿ` and on convex open sets a `W^{1,∞}` class has a representative that is
Lipschitz with constant `‖∇u‖_∞`; on a general open set only locally. Obtain domain-global
estimates `W^{1,p}(Ω) → L^{p*}(Ω)` and `W^{1,p}(Ω) → C^{0,1−n/p}(Ω̄)` through §1.6's extension
operator on bounded Lipschitz domains; on arbitrary open sets state interior estimates or use
the zero-extension class. For `n ≥ 2` build the critical `p = n` statements: `W^{1,n}_0(Ω)`
embeds into every `L^q(Ω)`, `q < ∞`, on bounded `Ω`, and into BMO on `ℝⁿ`, with the Trudinger
exponential integrability `∫_Ω exp((|u|/(C‖∇u‖_n))^{n/(n−1)}) ≤ C'|Ω|` (Gilbarg–Trudinger,
Theorem 7.15); not an `L^∞` embedding. Treat `n = 1`, `p = 1` by the absolutely continuous
representative of §1.1, which gives `‖u‖_∞ ≤ ‖u'‖_1` for `u ∈ W^{1,1}_0(a,b)`.

- The embedding constants depend only on `n, p` on `ℝⁿ` and on `W^{1,p}_0`, and additionally on
  the extension constant of `Ω` for `W^{1,p}(Ω)`.
- Higher-order embeddings `W^{k,p} → W^{k−1,p*}` follow by iteration and are stated with
  their exponent bookkeeping.

**Checks.**

- `u(x) = |x|^{−a}` near `0` in `ℝⁿ`: `u ∈ W^{1,p}` on the unit ball exactly when
  `(a + 1)p < n`, and `u ∈ L^{p*}` exactly when `a p* < n`; with `p* = np/(n − p)` the two
  conditions agree, so the Sobolev exponent is sharp.
- For `n = 2`, `p = 2`: `u(x) = log log(1 + 1/|x|)` is in `W^{1,2}` of the unit disk and
  unbounded, so the critical case has no `L^∞` embedding; it is in every `L^q`.
- For `n = 1`, `p = 1`: `u ∈ W^{1,1}_0(0,1)`, `u(x) = x(1 − x)`: `‖u‖_∞ = 1/4 ≤ ‖u'‖_1 = 1/2`.
- Morrey on `ℝ` with `p = 2`, exponent `1 − 1/2 = 1/2`: `u(x) = |x|^{3/4}` on `(−1, 1)` has
  derivative `(3/4)|x|^{−1/4}`, whose square `(9/16)|x|^{−1/2}` is integrable, so `u ∈ W^{1,2}`,
  and `u` is `3/4`-Hölder, hence `1/2`-Hölder as predicted. `v(x) = |x|^{1/4}` is `1/4`-Hölder
  and not `1/2`-Hölder; consistently, its derivative squared `(1/16)|x|^{−3/2}` is not
  integrable, so `v ∉ W^{1,2}` and Morrey makes no claim about it.

*Needs:* for the subcritical and supercritical whole-space and zero-boundary statements:
Mathlib `MeasureTheory.eLpNorm_le_eLpNorm_fderiv_of_eq`, Tau Ceti
`TauCeti.W1p0.sobolevEmbeddingL`, `TauCeti.W1p.morreyRepresentative`; for the Hölder estimate
on bounded convex open sets: Tau Ceti `TauCeti.enorm_sub_setAverage_le_of_starConvex_of_finrank_lt`
and §1.2 density; for the `p = ∞`
Lipschitz representative: §1.1 on intervals and Rademacher; for the domain-global estimates on
bounded Lipschitz domains: §1.6 extension; for the critical `p = n` statements: §1.5
Sobolev–Poincaré on balls and §2.4's BMO.

### 1.5 Poincaré and Sobolev–Poincaré (A5)

Zero-boundary Poincaré `‖u‖_p ≤ C‖∇u‖_p` on `W^{1,p}_0(Ω)` for bounded open `Ω` and finite `p`,
with the enclosing width as constant and no connectedness, is the pinned
`TauCeti.W1p.norm_value_le_mul_norm_gradient_of_subset_slab`. Prove it at `p = ∞` on the
closure-defined `W^{1,∞}_0(Ω)` from the Lipschitz representative. On a nonempty connected
bounded Lipschitz domain prove Poincaré–Wirtinger `‖u − u_Ω‖_p ≤ C(Ω, p)‖∇u‖_p` for finite `p`
(Evans, §5.8.1, Theorem 1, for `C¹` boundaries):
use §1.6's
extension and Rellich compactness, a normalized contradiction sequence, and the fact that a
distributional zero gradient on a connected open set is constant. At `p = ∞` use the extension
and local Lipschitz representative and a finite connected chart-chain bound with its dependence
on the charts, not finite-`p` density. Boundedness or finite measure alone does not give the
mean-zero inequality. On finitely many components normalize each component separately and take
the maximum constant; for infinitely many components require a uniform component constant.
The convex and ball cases are the pinned `TauCeti.W1p.eLpNorm_value_sub_setAverage_le_of_convex`
and `…_of_eq_ball`, and the failure of every zero-boundary inequality on all of `ℝⁿ`, for every
`p ≠ 0`, is pinned as well (`TauCeti.not_exists_eLpNorm_le_const_mul_eLpNorm_fderiv_euclideanSpace`),
which is why the enclosing width is the constant. On balls prove the scale-compatible
Sobolev–Poincaré inequality
`‖u − u_B‖_{L^{p*}(B)} ≤ C(n,p)‖∇u‖_{L^p(B)}` for `1 ≤ p < n`, which converts Caccioppoli into
§5.2's reverse-Hölder estimate.

- The Poincaré–Wirtinger constant scales linearly under dilation and is invariant under rigid
  motions.
- The componentwise theorem with uniform constants, and the failure of a single global mean
  on two disjoint balls.

*In Tau Ceti:* `TauCeti.W1p.exists_eLpNorm_value_sub_setAverage_le_of_isLipschitzDomain` (Poincaré–Wirtinger on a bounded preconnected open set satisfying `Set.IsLipschitzDomain`, which §1.6's predicate does by `isLipschitzDomain_iff_set_isLipschitzDomain`, for every additive Haar measure, every `1 ≤ p ≤ ∞` and the mean over any subset of `Ω` of positive measure).

**Checks.**

- `u(x) = x(1 − x)` on `(0, 1)`: `‖u‖₂² = 1/30`, `‖u'‖₂² = 1/3`, so `‖u‖₂/‖u'‖₂ = 1/√10`,
  below the sharp constant `1/π` of the interval; the enclosing-width constant `1` is not
  sharp but finite.
- On `ℝⁿ` the zero-boundary inequality fails: dilating a bump `u` to `u(x/R)` multiplies
  `‖u‖_p` by `R^{n/p}` and `‖∇u‖_p` by `R^{n/p − 1}`, so the ratio grows like `R`.
- Two disjoint balls `B₁ ∪ B₂` with `u = 1` on `B₁` and `u = −1` on `B₂`: `∇u = 0` while
  `u − u_Ω ≠ 0` for equal volumes, so connectedness is needed for the global mean-zero
  inequality; the componentwise version holds with constant `0` on each ball.
- Sobolev–Poincaré is dilation-invariant exactly at the exponent `p*`: replacing `u` by
  `u(x/R)` on `B(0,R)` multiplies `‖u − u_B‖_{L^{p*}(B)}` by `R^{n/p*}` and `‖∇u‖_{L^p(B)}` by
  `R^{n/p − 1} = R^{n/p*}`; any other target exponent `q` makes the ratio of the two sides a
  nonconstant power of `R`, so the inequality can hold for all balls only at `q = p*`.

*Needs:* for zero-boundary Poincaré at `p = ∞`: Tau Ceti
`TauCeti.W1p.norm_value_le_mul_norm_gradient_of_subset_slab` and §1.4 Lipschitz representatives;
for Poincaré–Wirtinger on Lipschitz domains: §1.6 extension and Rellich compactness, and the
constancy of functions with zero weak gradient on a connected open set; for the convex and
ball cases: Tau Ceti `TauCeti.W1p.eLpNorm_value_sub_setAverage_le_of_convex`; for
Sobolev–Poincaré on balls: §1.4's embedding of `W^{1,p}_0` applied to a cut-off of `u − u_B`,
with Tau Ceti `TauCeti.W1p.contDiffSMulL` for the multiplication by the cut-off.

### 1.6 Lipschitz domains, graph measure, trace, extension and Rellich (A6)

Define the Lipschitz-domain predicate for open subsets of `ℝ^{n+1}`: at each frontier point,
after a translation and a linear isometry, the domain inside an open cylinder of horizontal
radius `r` and vertical half-height `h` is exactly the region strictly above the graph of a
Lipschitz function of the first `n` coordinates (`IsLipschitzDomain` in `Suggested.lean`;
Grisvard, *Elliptic Problems in Nonsmooth Domains*, Definition 1.2.1.1), and prove that it is Tau
Ceti's `Set.IsLipschitzDomain` with model space `ℝⁿ` (`isLipschitzDomain_iff_set_isLipschitzDomain`
in `Suggested.lean`) by composing charts with the linear isometry `ℝ^{n+1} ≃ ℝ × ℝⁿ` that moves
the last coordinate first. Supply restriction to
smaller charts, rigid-coordinate transport and positive dilation, and for bounded domains a
finite chart cover with explicit Lipschitz constants. Prove that `C¹` domains satisfy it by the
local-graph comparison; cone conditions are separate hypotheses and do not redefine the
predicate. The boundary measure is Mathlib's normalized Euclidean Hausdorff measure `μHE[n]`
restricted to the frontier.

Prove the **Lipschitz-graph surface measure**: for a Lipschitz `γ : U → ℝ` on an open
`U ⊆ ℝⁿ`, the restriction of `μHE[n]` to the graph of `γ` is the pushforward of the measure
`√(1 + ‖∇γ(x)‖²) dx` on `U` under `x ↦ (x, γ(x))`. Route: the graph map is injective and
Lipschitz with Lipschitz inverse (the projection), so the two measures are mutually absolutely
continuous with a density; identify the density at points of differentiability of `γ`
(Rademacher) by comparison with the tangent plane, where Mathlib's
`LinearMap.euclideanHausdorffMeasure_image_eq_normDet_mul_volume` gives the factor
`√(1 + ‖∇γ‖²)` for the linear graph map; the Lipschitz image bound
`LipschitzOnWith.hausdorffMeasure_image_le` controls the exceptional set. This
chart-integration formula is owned here and is not the general area formula; the trace below
consumes it, and GeometricMeasureTheory G6's BV trace is to consume it in place of a derivation
from the area formula of its G2.

For `1 ≤ p < ∞` on a bounded Lipschitz domain construct the bounded trace
`T : W^{1,p}(Ω) → Lᵖ(∂Ω, μHE[n])` agreeing with restriction on functions continuous up to the
boundary, and prove `ker T = W^{1,p}_0(Ω)` in both directions by boundary charts, zero
extension and inward cutoff and mollification (`exists_trace` in `Suggested.lean`; Evans, §5.5,
Theorems 1 and 2, for `C¹` boundaries). Construct the bounded extension operator
`W^{1,p}(Ω) → W^{1,p}(ℝ^{n+1})`,
a right inverse of restriction, for every `1 ≤ p ≤ ∞` (Evans, §5.4,
Theorem 1 for `C¹` boundaries by reflection; Stein, *Singular Integrals*, Chapter VI, §3,
Theorem 5 for Lipschitz boundaries). At `p = ∞` retain the bounded trace from the Lipschitz
representative and its agreement with the finite-`p` traces, but not the kernel equality with
the full-norm closure `W^{1,∞}_0`, which is false. Keep zero extension and its precise trace
hypotheses separate from compact-support density. Prove Rellich compactness
`W^{1,p}(Ω) → Lᵖ(Ω)` on bounded Lipschitz domains for every `1 ≤ p ≤ ∞`
(Evans, §5.7, Theorem 1, for `C¹` boundaries): for
finite `p` by
extension and translation estimates, and at `p = ∞` through uniformly bounded equi-Lipschitz
extensions and Arzelà–Ascoli on the compact closure. The zero-boundary case on an arbitrary
bounded open set is the pinned `TauCeti.W1p0.isCompactOperator_valueL`, and the interior case,
restriction of `W^{1,p}(Ω)` to an open `V` with compact closure inside `Ω` compact into `Lᵖ(V)`
for every `1 ≤ p ≤ ∞` and every open `Ω`, is the pinned
`TauCeti.W1p.isCompactOperator_value_restrictL`;
the statement here is the one up to the boundary, which is where the Lipschitz hypothesis
enters. Give its target ranges `1 ≤ q < p*` if `p < n`, every finite `q` if `p = n`, and Hölder
compactness below the Morrey exponent if `p > n`. These constructions use no mean-zero Poincaré
theorem; §1.5 consumes them.

- `IsLipschitzDomain` is invariant under rigid motions and dilations, and stable under
  shrinking the chart radius and height.
- The trace is linear, bounded with a constant depending on the chart data and `p`, local
  (it depends only on the function near the boundary), and equal to the endpoint map of §1.1
  on intervals.
- The extension operator has norm depending on the chart data and `p`, and preserves
  nonnegativity when built by reflection.

*In Tau Ceti:* `TauCeti.W1p.exists_extensionL_of_isLipschitzDomain` (the extension operator, preserving almost-everywhere nonnegativity) and `TauCeti.W1p.isCompactOperator_value_of_isLipschitzDomain` (Rellich compactness), for every additive Haar measure and every `1 ≤ p ≤ ∞`, on bounded open sets satisfying `Set.IsLipschitzDomain`, which the predicate above does by `isLipschitzDomain_iff_set_isLipschitzDomain`.

**Checks.**

- The open square `(0,1)²` is a Lipschitz domain: at a corner the graph function is
  `γ(s) = |s|` after a rotation by `π/4`, with constant `1`. The slit disk `B(0,1) ∖ [0,1) × {0}`
  is not: no cylinder about a slit point meets the domain in an epigraph. The cusp
  `{(s, t) : t > √|s|}` is not Lipschitz at the origin, since `√|s|` has no finite Lipschitz
  constant there. A plausible wrong definition through cone conditions alone accepts the cusp's
  complement.
- Graph measure for a linear `γ(x) = m · x` on `U`: the formula gives `√(1 + ‖m‖²) · |U|`; for
  `n = 1`, `γ(s) = s` on `(0, 1)` the graph has length `√2`, and `γ = 0` recovers Lebesgue measure
  of `U`, as the normalization `μHE[n] = volume` on a hyperplane requires. Mathlib's unnormalized
  `μH[n]` would give a different constant on the Euclidean norm, which is why the normalized
  measure is used.
- `u(x) = x` on `(0, 1)`: the trace is the pair `(0, 1)`, nonzero, and `u ∉ W^{1,p}_0`; `x(1 − x)`
  has trace `(0, 0)` and is in `W^{1,p}_0` for finite `p`. At `p = ∞`, `x(1 − x)` has zero
  trace but is not in the full-norm closure (§1.2), so the kernel equality fails at `p = ∞`.
- Rellich: `u_j(x) = sin(jx)/j` on `(0, π)` has `‖u_j‖₂² = π/(2j²) → 0` and `‖u_j'‖₂² = π/2`:
  the sequence is bounded in `H¹` and converges in `L²`, while `v_j = sin(jx)` is bounded in
  `L²` with no convergent subsequence, so compactness genuinely uses the gradient bound.
- The half-space `{x_{n+1} > 0}` satisfies the local predicate at every frontier point with
  `γ = 0` but is unbounded, so the bounded-domain theorems do not apply to it; the hyperplane
  trace of the pinned `TauCeti.W1p.hyperplaneTrace` is the whole-space `H¹` case.

*Needs:* for the Lipschitz-domain predicate: Mathlib `LipschitzWith` and linear isometries only;
for the graph surface measure: Mathlib `MeasureTheory.Measure.euclideanHausdorffMeasure`,
`LinearMap.euclideanHausdorffMeasure_image_eq_normDet_mul_volume`,
`LipschitzOnWith.hausdorffMeasure_image_le`, `LipschitzWith.ae_differentiableAt`; for the trace
and its kernel: the graph measure, Tau Ceti `TauCeti.W1p.hyperplaneTrace` as the flat model
with its one-dimensional energy estimate `ContDiff.norm_rpow_le_integral_Ioi`,
`TauCeti.W1p0.extendByZeroL`, §1.2 density; for the extension operator: the predicate and §1.2
density, and §1.4 Lipschitz representatives at `p = ∞`; for Rellich compactness: the extension
operator, Tau Ceti `TauCeti.W1p0.isCompactOperator_valueL` and
`TauCeti.W1p.isCompactOperator_value_restrictL`, and Arzelà–Ascoli at `p = ∞`.

### 1.7 Hölder and Campanato spaces (A7)

For `k = 0` the bounded globally `α`-Hölder functions on a metric space with the norm
`‖f‖_∞ + [f]_α` form the pinned Banach space `TauCeti.HolderSpace`, and for `k = 1, 2` the
bounded `Cᵏ` maps on a whole normed space with bounded derivatives and globally `α`-Hölder
`k`-th derivative are the pinned Banach spaces `TauCeti.C1HolderSpace` and
`TauCeti.C2HolderSpace`, with a maximum norm equivalent to the sum norm. Define, for an open
`Ω ⊆ ℝⁿ`, integer `k ≥ 0` and `0 < α ≤ 1`, the globally finite-norm Banach space `C^{k,α}(Ω)`
of `Cᵏ` functions with bounded derivatives through order `k` and finite `α`-Hölder seminorm of
the `k`-th derivative over `Ω`, with norm the sum of the supremum norms of the iterated Fréchet
derivatives (in the continuous multilinear operator norm) through `k` and that seminorm;
prove completeness, the continuous inclusions between consecutive orders, restriction to
smaller open sets and the product and bounded-multiplication estimates; for `k = 0` the
submultiplicativity `‖fg‖ ≤ ‖f‖‖g‖` of the supremum-plus-Hölder norm is pinned as the
normed-ring structure of `TauCeti.HolderSpace`, and the target is the order-`k` Leibniz
estimate in the sum norm. Define `C^{k,α}_loc(Ω)`
with its compact-exhaustion topology, and distinguish it from a Banach claim about all locally
Hölder functions. Define the bounded global variant `C_b^{k,α}(ℝⁿ)` for every `k`, prove that
for `k ≤ 2` it is the pinned space with an equivalent norm, and export it as the spatial trace
space of Layer 6. Define the Campanato spaces `𝓛^{p,λ}(Ω)` by the mean-oscillation
condition `sup_{x,r} r^{−λ} ∫_{B(x,r) ∩ Ω} |u − u_{x,r}|^p < ∞` and prove the Campanato
characterization: on a bounded Lipschitz domain and for `n < λ ≤ n + p`, `𝓛^{p,λ}(Ω) = C^{0,α}(Ω̄)`
with `α = (λ − n)/p` and equivalent norms (Giaquinta–Martinazzi, *An Introduction to the
Regularity Theory for Elliptic Systems*, Theorem 5.5); this is the excess-decay input of §5.3.

- `C^{k,α}(Ω) ⊆ C^{k,β}(Ω)` continuously for `β ≤ α` on bounded `Ω`, and the inclusion fails on
  `ℝⁿ` without the global bound.
- The Hölder seminorm of a product satisfies `[fg]_α ≤ ‖f‖_∞[g]_α + [f]_α‖g‖_∞`, so the
  `C^{0,α}` sum norm is submultiplicative with constant `1`, as pinned, and the `C^{k,α}` norm
  is submultiplicative up to a constant depending on `k`.
- The spatial trace of a `C_b^{k,α}` function of space-time at a fixed time lies in
  `C_b^{k,α}(ℝⁿ)` with the obvious norm bound.

**Checks.**

- `|x|^α` on `(−1, 1)` has `α`-Hölder seminorm exactly `1` and is in no `C^{0,β}` with `β > α`;
  `|x|` is `1`-Hölder (Lipschitz) with seminorm `1`.
- An exponent `α > 1` on a connected open set forces constancy: the difference quotient bound
  `|f(x) − f(y)| ≤ C|x − y|^α` gives derivative zero, so `C^{0,α}` with `α > 1` is the constants;
  a definition allowing `α > 1` is not wrong but empty, which is why `0 < α ≤ 1`.
- `sin(x)` on `ℝ` is in `C_b^{k,α}(ℝ)` for every `k, α`: each derivative has supremum norm `1`
  and the `α`-seminorm of a derivative is at most `2` (the difference quotient is at most `1` for
  `|x − y| ≤ 1` and at most `2/|x − y|^α ≤ 2` beyond), so the norm is at most `k + 3`; it exceeds
  `k + 2` for small `α`, since `|sin(π/2) − sin(−π/2)|/π^α = 2π^{−α} → 2`. `x²` is in
  `C^{2,α}_loc(ℝ)` but in no `C_b^{k,α}(ℝ)`, since it is unbounded.
- Agreement with the pinned spaces at `k = 1`: for `f = sin` and `α = 1/2`, the sum norm
  `‖f‖_∞ + ‖f'‖_∞ + [f']_{1/2}` lies between `2 + 2/√π` (taking `x = 0`, `y = π` in the seminorm)
  and `4`, while the pinned `TauCeti.C1HolderSpace` norm `max(‖f‖_∞, ‖f'‖_∞ + [f']_{1/2})` lies
  between `1 + 2/√π` and `3`; the two norms are equivalent with constants `1` and `2`, never
  equal, and a definition identifying them literally is refuted.
- `C^{k,α}(Ω)` against `C^{k,α}_loc(Ω)`: on `Ω = (−1, 0) ∪ (0, 1)` the function `sign x` is smooth
  with all derivatives zero, so it lies in `C^{k,α}_loc(Ω)` for every `k`, but
  `|sign x − sign y|/|x − y|^α = 2/|x − y|^α` is unbounded for `x < 0 < y` near `0`, so
  `sign x ∉ C^{0,α}(Ω)`: the global seminorm sees across the gap and a definition by local
  seminorms admits it. `u = 1/x` on `(0, 1)` is in `C^{k,α}_loc((0, 1))` for every `k, α` and in
  no `C^{k,α}((0, 1))`, being unbounded.
- `C^{k,α}_loc(Ω)` is not normable: on `(0, 1)` a bump supported in `(0, 1/m)` has every seminorm
  over `[1/j, 1 − 1/j]`, `j ≤ m`, equal to `0` and the `(m + 1)`-st positive, so no single
  seminorm controls the others and the compact-exhaustion topology is a genuine Fréchet
  topology.
- Campanato on `(−1, 1)`, so `n = 1`, with `p = 2` and `u = |x|^α`: on `(−r, r)` the integral
  `∫ |u − u_r|²` scales like `r^{2α} · r`, so with `λ = 1 + 2α` the quotient `r^{−λ} · r^{1+2α}` is
  bounded and `u ∈ 𝓛^{2,1+2α}`, matching `α = (λ − n)/p`; the two-dimensional value
  `λ = 2 + 2α` would give the unbounded quotient `r^{−1}`, so the dimension in the exponent
  bookkeeping is load-bearing.
- The endpoint `λ = n` is excluded: `log|x|` on the unit ball of `ℝⁿ` has
  `r^{−n}∫_{B(0,r)} |u − u_{0,r}|` independent of `r` (dilation invariance), so it lies in
  `𝓛^{1,n}`, which is BMO, yet it is unbounded and in no `C^{0,α}`; the identification needs
  `λ > n`.
- Beyond `λ = n + p` the space is trivial on a connected domain: `α = (λ − n)/p > 1` forces
  constancy by the difference-quotient argument above, so `𝓛^{p,λ}(Ω)` is the constants and the
  bound `λ ≤ n + p` marks where the identification carries information.

*Needs:* for `C^{k,α}(Ω)`, `C^{k,α}_loc(Ω)` and `C_b^{k,α}(ℝⁿ)`: Mathlib `HolderOnWith`,
`eHolderNorm`, `iteratedFDeriv`, Tau Ceti `TauCeti.HolderSpace`, `TauCeti.C1HolderSpace`,
`TauCeti.C2HolderSpace`; for the Campanato characterization: §1.5 Poincaré on balls and §1.6
Lipschitz domains for the measure-density property `|B(x,r) ∩ Ω| ≥ c rⁿ`.

### 1.8 Boundary parts, functions vanishing on them, and Poincaré–Friedrichs (A8)

Throughout, `Ω ⊆ ℝ^{n+1}` is open, the boundary measure is §1.6's `μHE[n]` on `frontier Ω`, and
`T` is §1.6's trace. Define **admissible boundary parts**: a relatively open `Γ ⊆ frontier Ω`
of a Lipschitz domain `Ω` is admissible when every frontier point has a chart of §1.6's
predicate in which `Γ` inside the cylinder is the part of the graph of `γ` lying over all of the
base, over none of it, or (for `n ≥ 1`) over the open region strictly on one side of the graph
of a Lipschitz function of `n − 1` coordinates of the base, after a linear isometry of the base.
These are the strong Lipschitz pairs of Bauer–Pauly–Schomburg (§2.1, p. 6) in every dimension;
their weak Lipschitz pairs (Definitions 2.3–2.6, p. 5), defined through bi-Lipschitz charts, are
not targets. Supply the same restriction, rigid-motion and dilation API as §1.6 supplies for the
domain predicate, and prove that `∅` and `frontier Ω` are admissible for every Lipschitz domain.

For an open `Ω`, a set `Γ ⊆ ℝ^{n+1}` and `1 ≤ p ≤ ∞`, define `W^{1,p}_Γ(Ω)` as the
`W^{1,p}(Ω)`-closure of the restrictions to `Ω` of the smooth compactly supported `φ` on
`ℝ^{n+1}` with `tsupport φ` disjoint from `closure Γ` (`w1pVanishingOnSubmodule` in
`Suggested.lean`). Prove:

- `W^{1,p}_Γ(Ω) = W^{1,p}_0(Ω)` when `Γ = frontier Ω`, for every open `Ω` and every `p`
  (`w1pVanishingOnSubmodule_frontier`): a test function on `Ω` extends by zero to one whose
  support misses the frontier, and conversely a `φ` whose support misses the frontier restricts
  on `Ω` to a function supported in a compact subset of `Ω`.
- `W^{1,p}_∅(Ω) = W^{1,p}(Ω)` for bounded Lipschitz `Ω` and finite `p`: this is the pinned
  `TauCeti.W1p.denseRange_restrictL_ofTestFunctionₗ_top`, stated for Tau Ceti's
  `IsLipschitzDomainWith` on `WithLp 2 (ℝ × E)`; transport it along the linear isometry
  `ℝ^{n+1} ≃ ℝ × ℝⁿ` that moves the last coordinate first, under which §1.6's predicate gives
  Tau Ceti's.
- **Lipschitz shears.** For a Lipschitz `γ : ℝⁿ → ℝ`, the shear `Φ(x, t) = (x, t − γ(x))` and
  its inverse are bi-Lipschitz with Jacobian determinant `1`. For finite `p` and open `U`,
  `V = Φ(U)`, prove that `u ↦ u ∘ Φ` is a bounded map `W^{1,p}(V) → W^{1,p}(U)` with
  `∇(u ∘ Φ) = DΦᵀ(∇u ∘ Φ)` almost everywhere. Route: the mollified shears `Φ_ε` built from
  `γ * ρ_ε` are smooth, have determinant `1`, satisfy `‖DΦ_ε‖ ≤ 1 + Lip γ` and converge to `Φ`
  uniformly, so for `U' ⋐ U` and small `ε` they map `U'` into `V`, and the pinned
  `TauCeti.W1p.compL` (hypothesis `MapsTo Φ_ε U' V`) gives operators `W^{1,p}(V) → W^{1,p}(U')`
  bounded uniformly in `ε` and `U'`; pass to `ε → 0` on the smooth `u` of the pinned
  Meyers–Serrin density, with Rademacher's theorem for `DΦ`, conclude by density, and exhaust `U`
  by such `U'`. The same holds for the shear of the
  base that moves one coordinate by a Lipschitz function of the other `n − 1`, extended
  trivially in `t`.
- The **trace characterization**: for bounded Lipschitz `Ω`, admissible `Γ` and finite `p`,
  `W^{1,p}_Γ(Ω) = {u ∈ W^{1,p}(Ω) | T u = 0 μHE[n]-a.e. on Γ}`. For `Γ = frontier Ω` this is
  §1.6's kernel theorem. Bauer–Pauly–Schomburg prove the case `p = 2`, `n + 1 = 3` (Lemma 3.1,
  p. 7; proof in Appendix A); the general case is a target here. Route: by a partition of unity
  subordinate to the charts and two Lipschitz shears (the graph of `γ`, then the interface in the
  base), reduce to a half-space with `Γ` the
  half-hyperplane `{s < 0}`; translate by `t > 0` in `s`, so that the trace vanishes on
  `{s < t}`; split with a cutoff in `s` into a part with zero trace on the whole hyperplane, which
  lies in `W^{1,p}_0` by §1.6's kernel theorem, and a part supported in `{s > 0}`, approximated
  through the `Γ = ∅` case; mollify in the original coordinates.
- **Poincaré–Friedrichs**: for a connected bounded Lipschitz `Ω`, any `Γ ⊆ frontier Ω` with
  `μHE[n] Γ > 0` and finite `p`, there is `C(Ω, Γ, p)` with `‖u‖_p ≤ C‖∇u‖_p` on `W^{1,p}_Γ(Ω)`
  (`exists_poincare_friedrichs`; Bauer–Pauly–Schomburg, Theorem 4.8, p. 16, for `p = 2`, dimension
  three and weak Lipschitz pairs). Admissibility is not needed: every generator of `W^{1,p}_Γ(Ω)`
  vanishes near `closure Γ`, so by continuity of `T` every `u ∈ W^{1,p}_Γ(Ω)` has `T u = 0` almost
  everywhere on `Γ`. Route: as for Poincaré–Wirtinger in §1.5, a normalized contradiction sequence,
  §1.6's Rellich compactness, closedness of `W^{1,p}_Γ(Ω)` and the constancy of functions with zero
  weak gradient on a connected open set; a constant `c` in `W^{1,p}_Γ(Ω)` has trace `c` and
  vanishing trace on `Γ`, so `c · μHE[n] Γ = 0` forces `c = 0`.

- For every `Γ`, `W^{1,p}_Γ(Ω)` is a closed submodule, `Γ ⊆ Γ'` gives
  `W^{1,p}_{Γ'}(Ω) ⊆ W^{1,p}_Γ(Ω)`, and it depends on `Γ` only through `closure Γ`. For `Γ`
  disjoint from `Ω` (in particular `Γ ⊆ frontier Ω`), `closure Γ ∩ Ω = ∅`, every test function on
  `Ω` is a generator, and `W^{1,p}_Γ(Ω)` contains `W^{1,p}_0(Ω)`.
- Multiplication by a smooth `ψ` with `ψ, ∇ψ` bounded preserves `W^{1,p}_Γ(Ω)`, as the pinned
  `TauCeti.W1p.contDiffSMul_mem_w1p0Submodule` does for `W^{1,p}_0(Ω)`.
- Admissibility and `W^{1,p}_Γ` are invariant under rigid motions and dilations of the pair
  `(Ω, Γ)`, and the Poincaré–Friedrichs constant scales linearly under dilation.

**Checks.**

- On the open unit square, `Γ = {0} × (0,1)` is admissible: at the corner `(0,0)` the chart is
  rotated by `π/4`, with graph `t = |s|` of constant `1` as in §1.6, a base of dimension one,
  and `Γ` over one side of the single point `s = 0`.
- On the same square, `Γ = {0} × ⋃ₖ (1/(2k+1), 1/(2k))` is relatively open and not admissible:
  over every chart at `(0,0)` it alternates infinitely often, so it lies over neither all, nor
  none, nor one side of a point of the base.
- On the same square, `Γ = {0} × ((0,1) ∖ {1/2})` is relatively open, has the closure of the
  admissible `{0} × (0,1)` and hence the same `W^{1,p}_Γ`, but is not admissible: at `(0, 1/2)`
  it lies over both sides of the base point. Admissibility is not a property of `closure Γ`.
- On `(0, 1)` with `Γ = {0}` and finite `p`: `x ∈ W^{1,p}_Γ`, since the mollified `(x − ε)⁺`
  converge to it, and `1 − x ∉ W^{1,p}_Γ`, since evaluation at `0` is continuous on `W^{1,p}`
  (§1.1) and is `0` on every generator but `1` on `1 − x`.
- At `p = ∞` on the same data, `x ∉ W^{1,∞}_Γ`: every generator has derivative `0` near `0`, at
  distance `1` from `u' = 1`. So `W^{1,∞}_Γ` is strictly smaller than `{u | u = 0 on Γ}`, and the
  trace characterization is for finite `p` only.
- On `(0, 1)` with `Γ = {1/2}`, which meets `Ω`: every generator vanishes near `1/2`, so
  `W^{1,p}_Γ ⊆ {u(1/2) = 0}` for finite `p`, and a bump in `C_c^∞(0,1)` with value `1` at `1/2`
  lies in `W^{1,p}_0` but not in `W^{1,p}_Γ`; the containment of `W^{1,p}_0` needs `Γ` disjoint
  from `Ω`.
- On `(0, 1)` with `Γ = {0}` (so `n = 0` and `μHE[0]` is counting measure):
  `|u(x)| ≤ x^{1−1/p}‖u'‖_p`, so the Poincaré–Friedrichs constant is at most `1`; for `p = 2`
  the sharp constant is `2/π`, matching `λ₁ = π²/4 = 1/C²` of §4.6; with `Γ = ∅`
  the constant `1` has zero gradient and nonzero norm, so the hypothesis `μHE[n] Γ > 0` is
  load-bearing.
- The Lipschitz hypothesis is load-bearing: rooms `R_k` of side `2^{−k}` in a row, joined by
  passages of width `2^{−k(p+2)}`, form a bounded connected open set; with `Γ` the far side of
  `R_0` and `u_k` equal to `0` before `R_k` and to `1` from `R_k` on, linear along the passage,
  `‖∇u_k‖_p^p ≈ 2^{−3k}` and `‖u_k‖_p^p ≈ (4/3)4^{−k}`, so the ratio grows like `2^k`. The
  domain is not Lipschitz at the accumulation point of the rooms.

*Needs:* for admissibility: §1.6's predicate; for `W^{1,p}_Γ`: Tau Ceti `TauCeti.W1p`,
`W1p.restrictL`, Mathlib `ContDiff` and `HasCompactSupport`; for the frontier case: Tau Ceti
`TauCeti.w1p0Submodule`; for the empty case: Tau Ceti
`TauCeti.W1p.denseRange_restrictL_ofTestFunctionₗ_top` and §1.6's predicate; for Lipschitz shears:
Tau Ceti `TauCeti.W1p.compL` and `TauCeti.Wkp.dense_contDiffOn_representatives`, Mathlib
convolution, `ContDiffBump` and `LipschitzWith.ae_differentiableAt`; for the trace characterization:
§1.6's trace and kernel theorem, the empty case, the Lipschitz shears, and Tau Ceti
`TauCeti.W1p.contDiffSMulL` for the cutoffs; for Poincaré–Friedrichs: §1.6's Rellich compactness and
trace, and the constancy input of §1.5.

### Examples

The acceptance examples of this layer are the absolutely continuous identification on `(0,1)`
with the functions `x`, `|x|` and the Cantor function; the three endpoint counterexamples to
`W^{k,∞}` density (the constant `1` on `ℝⁿ`, `|x|` on `(−1,1)`, `x(1 − x)` on `(0,1)`); the
Poincaré constants on `(0,1)` and the dilation failure on `ℝⁿ`; the square, slit disk and cusp
for the Lipschitz predicate; the graph length `√2`; `sin(jx)/j` for Rellich; and the admissible
and oscillating boundary parts of the square, the Poincaré–Friedrichs constant on `(0,1)` and the
rooms and passages for §1.8.

### Dependencies

Mathlib: distributions and test functions, the Lebesgue and Bochner integrals, convolution and
bump functions, the Gagliardo–Nirenberg–Sobolev inequality, Hausdorff measure, Rademacher,
Arzelà–Ascoli, Hölder seminorms. Tau Ceti: the Sobolev carriers, density theorems, embeddings,
Poincaré inequalities, hyperplane trace, zero extension, Rellich for `W^{1,p}_0` and for
relatively compact subsets, Bessel comparison and the bounded Hölder spaces of order at most
`2`, as listed in the supplier contracts. Within the
roadmap: §2.3 (Mihlin–Hörmander) for the `1 < p < ∞` Bessel comparison of §1.3 only.

## Layer 2: harmonic-analysis estimates

The estimate engine for Calderón–Zygmund regularity and Schauder theory. The Carleson project
(van Doorn–Thiele) carries the maximal function and covering machinery in Lean and is the
reference formalization to follow where Tau Ceti lacks a statement.

### 2.1 The Hardy–Littlewood maximal function (B8)

The centred maximal function `Mf(x) = sup_{r>0} ⨍_{B(x,r)} |f|` and its weak-type `(1,1)` bound
with constant `4ⁿ` are the pinned `TauCeti.maximalFunction` and
`TauCeti.mul_measure_lt_maximalFunction_le`; the Lebesgue differentiation theorem is Mathlib's
`VitaliFamily.ae_tendsto_average`. The strong-type `(p,p)` bound for `1 < p < ∞`,
`∫ (Mf)^p ≤ (2p·2^{p−1}/(p−1)) · 4ⁿ ∫ |f|^p`, is the pinned
`TauCeti.lintegral_rpow_maximalFunction_le`, with `TauCeti.eLpNorm_maximalFunction_le` its
`Lᵖ`-norm form and `TauCeti.maximalFunction_le_eLpNormEssSup` the `p = ∞` bound with constant
`1` (Stein, *Singular Integrals*, Chapter I, §1, Theorem 1; Grafakos, *Classical Fourier
Analysis*, Theorem 2.1.6); it is proved there by the pinned Marcinkiewicz engine
`TauCeti.lintegral_rpow_le_of_mul_meas_lt_le_of_le_eLpNormEssSup` between the weak `(1,1)` bound
and the `L^∞` bound, and its constant blows up like `(p − 1)^{−1}` as `p → 1`. Consume it; no
second strong-type theorem is stated. Prove the uncentred and the dyadic maximal functions
comparable to `Mf` with dimensional constants, and the vector-valued Fefferman–Stein inequality
in the form Layer 7's square functions need:
`‖(Σ_j (M f_j)^2)^{1/2}‖_p ≤ C(n,p)‖(Σ_j |f_j|^2)^{1/2}‖_p` for `1 < p < ∞` (Grafakos, Theorem
5.6.6).

- `M` is sublinear, positively homogeneous and monotone, and `|f| ≤ Mf` almost everywhere.
- `Mf` is lower semicontinuous (pinned `TauCeti.lowerSemicontinuous_maximalFunction`).
- `M` commutes with translations and dilations, which fixes the constants' independence of
  scale.

**Checks.**

- `f = 1_{[0,1]}` on `ℝ`: `Mf(x) = 1` on `[0,1]` and `Mf(x) = 1/(2x)` for `x > 1`, attained at
  `r = x`; so `Mf ∉ L¹` while `t · |{Mf > t}| ≤ 1` for `t ≤ 1/2`, and `Mf ∈ Lᵖ` for every `p > 1`.
  A definition bounded on `L¹` is refuted.
- The constant `1` on `ℝⁿ` has `M1 = 1` (pinned `TauCeti.maximalFunction_const`), so the
  `L^∞` bound has constant `1`.
- `f = 0`: `Mf = 0` (pinned `TauCeti.maximalFunction_zero`), so no additive constant hides in
  the strong-type bound.
- On the zero-dimensional space every ball is the whole space and `Mf = |f|`, so the strong
  bound holds with constant `1`; the pinned constant at `p = 2`, `n = 0` is `2 · 2 · 2/1 · 1 = 8`,
  a bound and not the norm.
- Uncentred against centred on `ℝ`: for `f = 1_{[0,1]}` and `x > 1`, the uncentred maximal
  function takes the interval `(0, x + ε)` and gives the value `1/x`, twice the centred value
  `1/(2x)`; the comparability constant in dimension one is at least `2`, and in `ℝⁿ` it is
  `2ⁿ` by the same intervals replaced by balls of doubled radius.
- Fefferman–Stein with a single function (`f_j = 0` for `j ≥ 2`) is the scalar strong-type
  bound, and with `f_j = f 1_{Q_j}` for disjoint cubes `Q_j` the right side is `‖f‖_p` while the
  left is at least the scalar bound on each piece, so the vector-valued constant is at least
  the scalar one.

*Needs:* for the comparability of the maximal functions: Tau Ceti `TauCeti.maximalFunction`,
`TauCeti.mul_measure_lt_maximalFunction_le`, `TauCeti.lintegral_rpow_maximalFunction_le` and
dyadic cubes; for Fefferman–Stein: the same, §2.3's Calderón–Zygmund decomposition and
Mathlib `VitaliFamily.ae_tendsto_average`.

### 2.2 Interpolation (B9)

The diagonal Marcinkiewicz theorem, in distribution-function form between two finite exponents
and between a weak-type bound and an `L^∞` bound, is the pinned
`TauCeti.lintegral_rpow_le_of_meas_ofReal_lt_le` and `…_of_le_eLpNormEssSup`. Prove the
off-diagonal Marcinkiewicz theorem: a sublinear operator of weak types `(p₀, q₀)` and
`(p₁, q₁)` with `p_i ≤ q_i`, `p₀ ≠ p₁` and `q₀ ≠ q₁` is of strong type `(p, q)` for
`0 < θ < 1` along `1/p = (1−θ)/p₀ + θ/p₁`, `1/q = (1−θ)/q₀ + θ/q₁` (Grafakos, Theorem 1.4.19).
Prove the Riesz–Thorin theorem: a linear operator defined on simple functions with
`‖Tf‖_{q₀} ≤ M₀‖f‖_{p₀}` and `‖Tf‖_{q₁} ≤ M₁‖f‖_{p₁}`
satisfies `‖Tf‖_q ≤ M₀^{1−θ}M₁^θ‖f‖_p` on the interpolated exponents, with complex scalars and
Mathlib's three-lines theorem, including the endpoints `p_i, q_i = ∞` (Grafakos, Theorem 1.3.4).
Both carriers are maps defined on `L^{p₀} ∩ L^{p₁}` (equivalently on simple functions) with
values in `L^{q₀} + L^{q₁}`; define that sum space with its norm and prove that the two
extensions agree on the intersection. NoncommutativeIntegration consumes the scalar
Riesz–Thorin theorem from here.

- Riesz–Thorin's constant `M₀^{1−θ}M₁^θ` is exact, while Marcinkiewicz's degenerates at the
  endpoints.
- Both theorems hold for `σ`-finite measure spaces and for the counting measure, which gives
  Hausdorff–Young from the trivial `L¹ → L^∞` and Plancherel bounds.

**Checks.**

- The identity operator on `ℝ`: weak types `(1,1)` and `(∞,∞)` give strong type `(p,p)` with
  the engine's constant, which exceeds `1` and blows up as `p → 1`, although the true constant
  is `1`; a non-sharp constant is not a defect of the theorem.
- Hausdorff–Young from Riesz–Thorin: `‖f̂‖_∞ ≤ ‖f‖₁` and `‖f̂‖₂ = ‖f‖₂` interpolate to
  `‖f̂‖_{p'} ≤ ‖f‖_p` for `1 ≤ p ≤ 2`; for `p > 2` the inequality fails (a Gaussian with complex
  variance), so the hypothesis `p ≤ 2` is load-bearing.
- A sublinear operator that is of weak type `(1,1)` and *not* of strong type `(1,1)` is the
  maximal function of §2.1; Marcinkiewicz recovers its strong `(p,p)` bounds for `p > 1` and
  nothing at `p = 1`.
- With `q₀ = q₁ = 2` the rank-one operator `f ↦ (∫_0^1 f)|x|^{−1/2}` on `ℝ` is of weak types
  `(1, 2)` and `(2, 2)`, since `|x|^{−1/2} ∈ L^{2,∞}`, and not of strong type `(4/3, 2)`, since
  `|x|^{−1/2} ∉ L²`; the hypothesis `q₀ ≠ q₁` of the off-diagonal theorem is load-bearing.

*Needs:* for Riesz–Thorin: Mathlib's Hadamard three-lines theorem
(`Complex.HadamardThreeLines.norm_le_interpStrip_of_mem_verticalClosedStrip`,
`Mathlib/Analysis/Complex/Hadamard.lean:593`) and simple functions; for off-diagonal
Marcinkiewicz: Tau Ceti's Marcinkiewicz engines and the distribution-function calculus; for the
sum space `L^{q₀} + L^{q₁}`: Mathlib `Lp` and nothing from Layer 1.

### 2.3 Calderón–Zygmund theory (B10)

Prove the Calderón–Zygmund decomposition of an `L¹` function at height `t`: `f = g + Σ_k b_k`
with `‖g‖_∞ ≤ 2ⁿ t`, each `b_k` supported in a dyadic cube `Q_k` with `∫ b_k = 0` and
`Σ_k |Q_k| ≤ ‖f‖₁/t` (Grafakos, Theorem 5.3.1). Define a Calderón–Zygmund operator as a
**bounded linear operator on `L²(ℝⁿ)`** which, off the diagonal, is given by integration against
a standard kernel `K`: `|K(x,y)| ≤ A/|x−y|ⁿ`, and
`|K(x,y) − K(x,y')| + |K(y,x) − K(y',x)| ≤ A|y−y'|^δ/|x−y|^{n+δ}` for `|y−y'| ≤ |x−y|/2`, with
`Tf(x) = ∫ K(x,y) f(y) dy` for almost every `x` outside a compact set carrying `f`
(`CalderonZygmundOperator` in `Suggested.lean`; Stein, *Harmonic Analysis*, Chapter VII, §3;
Grafakos, §5.3). The `L²` bound is part of the hypothesis: kernel size and smoothness alone do
not give it. Prove that a Calderón–Zygmund operator is of weak type `(1,1)` and bounded on `Lᵖ`
for `1 < p < ∞`, with constants depending only on `n, p, A, δ` and `‖T‖_{L²→L²}`
(`CalderonZygmundOperator.eLpNorm_le`, `CalderonZygmundOperator.weakType_one`; Grafakos,
Theorem 5.3.3; Stein, *Harmonic Analysis*, Chapter VII, §3, Theorem 3), by the decomposition
for the weak endpoint, §2.2's Marcinkiewicz theorem for `1 < p < 2` and duality for `p > 2`.
Prove the Mihlin–Hörmander multiplier theorem: a symbol `m` on `ℝⁿ ∖ {0}` with
`|∂^α m(ξ)| ≤ C_α |ξ|^{−|α|}` for `|α| ≤ ⌊n/2⌋ + 1` defines an operator bounded on `Lᵖ` for
`1 < p < ∞` (Grafakos, Theorem 6.2.7; Stein, *Singular Integrals*, Chapter IV, §3, Theorem 3): the
bounded extension to `Lᵖ` of the `L²` multiplier `f ↦ 𝓕⁻¹(m 𝓕f)` on `L² ∩ Lᵖ`. Do not define it as
Mathlib's `FourierMultiplier` with symbol `m` on tempered distributions, which is `0` by convention
when `m` does not have temperate growth, as for `sign ξ`. The `L²` norm is `‖m‖_∞`, and the kernel
satisfies Hörmander's integral condition, which the decomposition argument uses in place of the
pointwise bounds. With only `⌊n/2⌋ + 1` derivatives the kernel need not be a standard kernel: for
`n = 1` and `m = 𝓕 1_{[1,2]}` it is `1_{[1,2]}(x − y)`, which jumps. If the bounds hold for
`|α| ≤ N` with `N > n + δ` and `0 < δ ≤ 1`, prove that it is a standard kernel of exponent `δ`, so
that the operator is a Calderón–Zygmund operator. A Calderón–Zygmund operator is
not bounded on `L¹` or on `L^∞`; the endpoints are weak `(1,1)` and `L^∞ → BMO` (§2.4), and an
`L¹` or `L^∞` bound is never stated.

- The kernel is determined by `T` off the diagonal, and two Calderón–Zygmund operators with
  the same kernel differ by a bounded multiplication operator; the operator, not the kernel, is
  the primitive datum.
- The class is closed under adjoints (with the transposed kernel) and under composition with
  bounded multiplications on the `L²` side.
- The Riesz transforms `R_j` with multiplier `−iξ_j/|ξ|` are Calderón–Zygmund operators with
  `‖R_j‖_{L²→L²} = 1` and kernel `c_n (x_j − y_j)/|x−y|^{n+1}`.

**Checks.**

- Multiplication by `x` on `ℝ`, `Tf(x) = x f(x)`: its off-diagonal kernel is `0`, which satisfies
  every size and smoothness estimate, yet for `f = 1_{[R,R+1]}`, `‖f‖₂² = 1` while
  `‖Tf‖₂² = ∫_R^{R+1} x² dx = R² + R + 1/3 → ∞`. It is not `L²`-bounded, hence not a
  Calderón–Zygmund operator; a definition by kernel bounds alone admits it and would claim a
  false `Lᵖ` bound.
- The Hilbert transform `H` on `ℝ`, multiplier `−i sign ξ`, kernel `1/(π(x−y))`: `‖H‖_{L²→L²} = 1`,
  `A = 1/π`, `δ = 1`; it is an instance. `H 1_{[0,1]}(x) = (1/π) log|x/(x−1)|` decays like
  `1/(π|x|)` at infinity, so `H 1_{[0,1]} ∉ L¹`: the weak `(1,1)` endpoint is sharp.
- The identity is a Calderón–Zygmund operator with kernel `0` (bounded on `L²`), so the class
  contains the trivial case and the theorem's constants are at least `1`.
- For the multiplier theorem, `m(ξ) = sign ξ` on `ℝ` satisfies the derivative bounds with
  `⌊1/2⌋ + 1 = 1` derivative away from `0` and gives `H`; the symbol `m(ξ) = 1_{ξ > 0}` of the
  Riesz projection satisfies them too; `m(ξ) = ξ` does not (unbounded), matching that `d/dx` is
  unbounded on every `Lᵖ`.

*In Tau Ceti:* for the multiplier theorem with `⌊n/2⌋ + 1` derivatives,
`TauCeti.exists_eLpNorm_fourierMultiplierCLM_le_of_norm_iteratedFDeriv_le`, and, for symbols of
temperate growth, `TauCeti.exists_fourierMultiplierCLM_eq_and_norm_le_of_norm_iteratedFDeriv_le`
(`TauCeti/Analysis/Fourier/MihlinHormander.lean`).

*Needs:* for the Calderón–Zygmund decomposition: §2.1's dyadic cubes and the Lebesgue
differentiation theorem; for the weak `(1,1)` and `Lᵖ` bounds: the decomposition, §2.2
Marcinkiewicz and duality; for Mihlin–Hörmander: Tau Ceti's `L²` Fourier
multiplier `MeasureTheory.Lp.fourierMultiplierCLM`, the Calderón–Zygmund theorem under Hörmander's
integral condition (Tau Ceti `TauCeti.exists_eLpNorm_le_of_hormander`) and Plancherel.

### 2.4 Gehring, BMO and VMO (B11)

Prove Gehring's lemma: a nonnegative `g ∈ L^q_loc` satisfying the reverse Hölder inequality
`(⨍_B g^q)^{1/q} ≤ C ⨍_{2B} g + (⨍_{2B} h^q)^{1/q}` on all balls lies in `L^{q+ε}_loc` with an
explicit estimate, `ε = ε(n, q, C) > 0` (Gehring, *Acta Math.* 130 (1973), Lemma 3;
Giaquinta–Martinazzi, Theorem 6.38). Define `BMO(ℝⁿ)` with the seminorm
`sup_B ⨍_B |f − f_B|`, prove the John–Nirenberg inequality
`|{x ∈ B : |f − f_B| > t}| ≤ C₁|B| exp(−C₂ t/‖f‖_{BMO})` (Grafakos, *Modern Fourier Analysis*,
Theorem 3.1.6) and the `L^∞ → BMO` bound for Calderón–Zygmund operators. Prove the
Coifman–Rochberg–Weiss commutator theorem: for a Calderón–Zygmund operator `T` and
`b ∈ BMO`, `‖[b, T]‖_{Lᵖ→Lᵖ} ≤ C(n,p,T)‖b‖_{BMO}` for `1 < p < ∞` (Coifman–Rochberg–Weiss,
*Ann. of Math.* 103 (1976), Theorem I). Define `VMO(ℝⁿ)` as the functions of vanishing mean
oscillation with the modulus `η(r) = sup_{|B| ≤ r} ⨍_B |f − f_B|`, prove Sarason's
characterization as the BMO-closure of the uniformly continuous functions (Sarason, *Trans.
Amer. Math. Soc.* 207 (1975), Theorem 1, on `ℝ`; the mollification argument of its proof works in
`ℝⁿ`), and the small-radius commutator estimate
`‖[b, T]‖_{Lᵖ(B_r)→Lᵖ(B_r)} ≤ C η_b(r)` which is the perturbative engine of §5.2 and §5.7.

- `L^∞ ⊆ BMO` with `‖f‖_{BMO} ≤ 2‖f‖_∞`, and `log|x| ∈ BMO(ℝⁿ) ∖ L^∞`.
- The BMO seminorm is invariant under translations and dilations and vanishes exactly on the
  constants.
- `VMO` is a closed subspace of `BMO` containing `C_c^∞`, and `η_b(r) → 0` is equivalent to
  membership.

**Checks.**

- `f = log|x|` on `ℝ`: for `B = (−r, r)`, `⨍_B |f − f_B|` is independent of `r` (dilation
  invariance), so `f ∈ BMO`; `f` is unbounded; and `η_f(r)` does not tend to `0`, so
  `f ∉ VMO`, while `log log(1/|x|)` near `0` smoothed at infinity is in `VMO`.
- John–Nirenberg forces exponential integrability of `|f − f_B|` at every rate below
  `C₂/‖f‖_{BMO}`: for `f = log|x|` on `(−1,1)`, `f_B = −1` and `∫ exp(c|f + 1|) ≈ ∫ |x|^{−c}`
  is finite exactly for `c < 1`, so `C₂ ≤ ‖log|x|‖_{BMO}`, a non-vacuous bound on the constant.
- Gehring with `q = 2` and `g = |x|^{−a}` on the unit ball of `ℝⁿ`: the reverse Hölder
  inequality holds for `a < n/2` with a constant depending on `a`, and the conclusion
  `g ∈ L^{2+ε}` holds exactly for `(2+ε)a < n`; so `ε(n, 2, C) → 0` as `a ↑ n/2`, and no
  universal `ε` exists, which a plausible wrong statement with `ε` independent of `C` claims.
- The commutator `[b, H]` with `b(x) = x` on `ℝ`: `[b,H]f(x) = (1/π)∫ f(y) dy`, since the
  kernel `(x − y)/(x − y)` is `1`; this rank-one operator is unbounded on `Lᵖ` for `p > 1`, and
  consistently `b = x ∉ BMO`.

*Needs:* for Gehring: §2.1's dyadic maximal function and the Calderón–Zygmund decomposition of
§2.3; for BMO and John–Nirenberg: dyadic cubes and Mathlib `eLpNorm`; for the commutator and
VMO theorems: §2.3 Calderón–Zygmund operators and Fefferman–Stein from §2.1.

### Examples

The acceptance examples of this layer are `M 1_{[0,1]}` with its `1/(2x)` tail; Hausdorff–Young
from Riesz–Thorin; the multiplication operator `x f(x)` as a non-instance and the Hilbert
transform as an instance of the Calderón–Zygmund class, with `H 1_{[0,1]} ∉ L¹`; and
`log|x| ∈ BMO ∖ (L^∞ ∪ VMO)`.

### Dependencies

Layer 1 for `Lᵖ` spaces and Sobolev classes only through Mathlib; Tau Ceti's maximal
inequalities and Marcinkiewicz engines; Mathlib's Fourier multipliers, Plancherel and the three-lines
theorem. No later layer is used.

## Layer 3: maximum principles and potential theory

Except for the Aleksandrov–Bakelman–Pucci estimate this is the classical constant-coefficient
theory, much of whose `n = 2` case and harmonic-function theory is in Mathlib and Tau Ceti.
The estimate is a variable-coefficient extension with its own convex-geometric lemmas, built
inside §3.2.

### 3.1 Mean values and harmonic functions (C12)

Consume Mathlib's `HarmonicOnNhd`, the pinned mean-value property on balls
`InnerProductSpace.HarmonicOnNhd.setAverage_ball_eq`, its pinned converse
`TauCeti.harmonicOnNhd_of_setAverage_ball_eq` (a continuous function on an open `Ω ⊆ ℝⁿ` equal
to its ball average at every point for arbitrarily small radii is harmonic; Evans, §2.2.3,
Theorem 3), the pinned stability under locally uniform limits
`TauCeti.harmonicOnNhd_of_tendstoLocallyUniformlyOn`, and the pinned Harnack inequality and
strong maximum principle for harmonic functions (`IsCompact.harnack_inequality`,
`TauCeti.eqOn_const_of_harmonicOnNhd_of_isMaxOn`). Prove the interior derivative estimates
`|D^α u(x₀)| ≤ C(n,k) r^{−n−k}‖u‖_{L¹(B(x₀,r))}` for `|α| = k` (Evans, §2.2.3, Theorem 7), by
mollification with a radial kernel, which fixes a harmonic function, and Liouville's theorem
in every dimension (the planar case is Mathlib's
`InnerProductSpace.bounded_harmonic_on_complex_plane_is_constant`).

- Harmonic functions are real analytic (Evans, §2.2.3, Theorem 10).
- Weyl's lemma: a locally integrable function that is weakly harmonic is almost everywhere
  equal to a harmonic function.

**Checks.**

- `u(x,y) = x² − y²` on `ℝ²`: the average over the circle of radius `r` about `(a,b)` is
  `a² − b²`, confirming the mean-value property; `v(x,y) = x²` averages to `a² + r²/2 ≠ a²`, so
  it is not harmonic, matching `Δv = 2`.
- `u = |x|^{2−n}` on `ℝⁿ ∖ {0}`, `n ≥ 3`, is harmonic there (pinned
  `TauCeti.harmonicOnNhd_newtonianKernel`) but has no harmonic extension across `0`: the
  mean-value property fails on balls containing `0`.
- Liouville: `u = x₁` is harmonic and unbounded; a bounded harmonic function on `ℝⁿ` is
  constant, and the derivative estimate at radius `r → ∞` gives `|∇u| ≤ C r^{−1}‖u‖_∞ → 0`.
- Weyl's lemma non-example: `u = 1_{x₁ > 0}` on `ℝⁿ` is locally integrable and not weakly
  harmonic, since `∫ u Δφ = −∫_{x₁=0} ∂₁φ ≠ 0` for suitable `φ`.

*Needs:* for the derivative estimates and Liouville: Mathlib `HarmonicOnNhd`, `ContDiffBump`,
Tau Ceti `InnerProductSpace.HarmonicOnNhd.setAverage_ball_eq`; for analyticity: the derivative
estimates and Mathlib's analytic functions; for Weyl's lemma: Tau Ceti
`TauCeti.harmonicOnNhd_of_setAverage_ball_eq` and mollification, with the converse direction
(a harmonic function is weakly harmonic) pinned as
`InnerProductSpace.HarmonicOnNhd.integral_laplacian_smul_eq_zero`
(`Analysis/Sobolev/WeakDeriv/Laplacian.lean:164`).

### 3.2 Maximum principles, the Hopf lemmas and the Aleksandrov–Bakelman–Pucci estimate (C13)

The weak maximum principle for weak solutions of divergence-form equations with `c ≥ 0` is the
pinned `TauCeti.PDE.value_le_of_energyFormH1_le` and
`UniformlyEllipticOn.value_le_of_small_drift_of_subset_ball`. For the identity principal
coefficient, the operator `−Δ − b·∇ + c` with bounded `b` and bounded `c ≥ 0`, the classical
weak maximum principle on a compact set, the strong maximum principle on a preconnected open
set, the comparison principle for the Laplacian and the Hopf lemma in derivative form are
pinned (`TauCeti.le_of_mul_le_laplacian_add_fderiv_le_frontier`,
`TauCeti.eqOn_const_of_mul_le_laplacian_add_fderiv_of_isMaxOn`,
`TauCeti.le_of_laplacian_le_of_le_frontier`,
`TauCeti.fderiv_pos_of_mul_le_laplacian_add_fderiv_of_lt_ball_of_le_sphere`). Prove them for
variable symmetric principal coefficients: the classical weak maximum principle for
non-divergence `L u = aⁱʲ∂ᵢⱼu + bⁱ∂ᵢu + cu` on a bounded open `Ω` for `u ∈ C²(Ω) ∩ C(Ω̄)` with
`Lu ≥ 0`, `|b|/λ` bounded, in the two forms `c = 0` and `c ≤ 0` (Gilbarg–Trudinger, Theorem 3.1
and Corollary 3.2), the comparison principle for `Lu ≥ Lv` with `u ≤ v` on the boundary, and
the strong maximum principle for connected `Ω` (Gilbarg–Trudinger, Theorem 3.5); the pinned
statements are the `a = I` instances and the barrier `exp(κx₁)` of their proofs is the same.
The strong maximum principle for divergence-form weak solutions does not go through the Hopf
lemma; it follows from the weak Harnack inequality of §5.4 (Gilbarg–Trudinger, Theorem 8.19).

**The classical Hopf boundary-point lemma** (`hopf_boundary_point` in `Suggested.lean`;
Gilbarg–Trudinger, Lemma 3.4), in Gilbarg–Trudinger's sign convention: `a` symmetric with
`λ‖ξ‖² ≤ ξ · a(x)ξ ≤ Λ‖ξ‖²` (the barrier needs the upper bound as well), `b` and `c` bounded on
`Ω`, no continuity of the coefficients; `u ∈ C²(Ω)` with `Lu ≥ 0` pointwise; `x₀ ∈ ∂Ω` with an
interior ball `B ⊆ Ω`, `x₀ ∈ ∂B`; `u` continuous at `x₀` relative to `Ω` and `u(x₀) > u(x)` for
every `x ∈ Ω`; and `c = 0`, or `c ≤ 0` with `u(x₀) ≥ 0`, or `u(x₀) = 0` with no sign on `c`.
Conclusion: with `ν` the outer normal of `B` at `x₀`, the inward difference quotients
`(u(x₀) − u(x₀ − tν))/t` are bounded below by a positive constant for all small `t > 0`, so
the outer normal derivative, if it exists, is positive. State this form as the theorem and the
derivative form as a corollary carrying the existence hypothesis; minimum versions follow by
`u ↦ −u` and are not separate targets. This generalizes the pinned Hopf lemma from `a = I`
to variable symmetric `a` and replaces its differentiability hypothesis at `x₀` by the
difference-quotient conclusion. The proof is the exponential barrier
`exp(−κ|x − y|²) − exp(−κR²)` on an annulus of `B` together with the classical weak maximum
principle above. The Hopf lemma does not inherit the standing bounded-measurable hypotheses:
in the half disk take `a = e_r ⊗ e_r + s² e_θ ⊗ e_θ` with `s > 1` and `u = r^s sin θ`; then `a`
is uniformly elliptic and bounded measurable, `div(a∇u) = 0`, `u > 0` inside, `u(0) = 0`, and
the inward normal derivative at the origin vanishes since `u` vanishes to order `s > 1`.

**The divergence-form Hopf lemma for weak solutions** is a separate target in dimension
`n ≥ 2`, carrying the contract of its source (Rosales, *Generalizing Hopf's boundary point
lemma*, arXiv:1806.07003, Theorem 4.1 with Remark 4.2, which assumes `n ≥ 2` throughout):
operator `Dᵢ(aⁱʲDⱼu + bⁱu) + cⁱDᵢu + du` on the unit ball with `aⁱʲ` and `bⁱ` in `C^{0,α}` on the
closed ball, `cⁱ ∈ L^q`, `d ∈ L^{q/2} ∩ L^{1,α}` (the Morrey space of exponent `α`) with `q > n`
and `0 < α < 1`; `b, d` weakly non-positive; `aⁱʲ` symmetric at the boundary point `−eₙ`;
`u ∈ C ∩ W^{1,2}` a weak supersolution with `u(x) > u(−eₙ)` on the ball and `u(−eₙ) ≤ 0`.
Conclusion: `liminf_{h↓0} u((h − 1)eₙ)/h > 0`. The restriction to an interior ball and the
affine rescaling to that normal form are part of the target; the proof consumes Morrey's
`C^{1,α}` estimate (§5.3), the weak-solution existence theorem Gilbarg–Trudinger 8.34 and a weak
maximum principle for weak solutions, all named inputs; a normal-derivative conclusion needs a
boundary `C^{1,α}` regularity theorem as a further input. The source's `n ≥ 2` is not dropped:
at `n = 1` its hypothesis `q > n` admits `q = 3/2`, hence `d ∈ L^{3/4}`, which is not a normed
space, so the theorem is not stated there. The one-dimensional statement is a separate target
by the flux argument of §1.1: for `−(au' + bu)' + cu' + du ≤ 0` on `(−1, 1)` with
`a ∈ C^{0,α}`, `a ≥ λ > 0`, `b ∈ C^{0,α}`, `c, d ∈ L^q` for some `q > 1`, `b, d` weakly
non-positive, and `u ∈ W^{1,2}` continuous with `u > u(−1) = 0` on `(−1, 1)`, the flux
`a u' + b u` is absolutely continuous and `liminf_{h↓0} u(−1 + h)/h > 0`.

**The Aleksandrov–Bakelman–Pucci estimate** for scalar non-divergence-form strong solutions,
the maximum-principle input of §5.5: for `u ∈ W^{2,n}_loc(Ω) ∩ C(Ω̄)` on a bounded open `Ω` with
`aⁱʲ∂ᵢⱼu ≥ f` almost everywhere, `a` measurable and symmetric positive definite with
`D* = (det a)^{1/n} > 0` and `f/D* ∈ Lⁿ(Ω)`, the bound
`sup_Ω u ≤ sup_{∂Ω} u⁺ + C(n) diam(Ω) ‖f⁻/D*‖_{Lⁿ(Γ⁺)}` holds, where `Γ⁺` is the upper contact
set of `u` (Gilbarg–Trudinger, Theorem 9.1; Lemmas 9.2 and 9.3 for the inputs). Own the
convex-envelope and contact-set construction: for smooth approximants with nonnegative boundary
values extend `min(u, 0)` by `0` to a larger enclosing ball and construct its lower convex
envelope; identify the interior negative contact set; prove the inclusion of the ball of radius
`sup|u|/diam` in the gradient image of the contact set; and bound that image measure by
`∫_Γ |det D²u|` using Mathlib's `MeasureTheory.addHaar_image_le_lintegral_abs_det_fderiv` for the
`C¹` map `∇u` on the closed contact set of a `C²` approximant, with the determinant-to-trace
inequality `det D²u ≤ (aⁱʲ∂ᵢⱼu / (n D*))ⁿ` on the contact set, where `D²u ≥ 0`. Exhaust and
approximate to the `W^{2,n}` statement with `Lⁿ` right-hand side; the right-hand side is
continuous in `W^{2,n}`. Neither the general area formula nor Alexandrov's twice
differentiability is used.

- Weak and strong maximum principles are stated with the sign condition as a named
  hypothesis; a Check records that it is necessary.
- The comparison principle gives uniqueness for the classical Dirichlet problem under `c ≤ 0`.
- The Hopf lemma's constants depend on `n, λ, Λ, R` and the bounds on `b, c`.

**Checks.**

- Sign condition: `u = sin x` on `(0, π)` satisfies `u'' + u = 0`, so `Lu = 0` for `c = 1 > 0`,
  with interior maximum `1` and boundary values `0`: the weak maximum principle fails without
  `c ≤ 0` (in the roadmap's sign, without `c ≥ 0`); `u = x(1−x)` with `u'' = −2 ≤ 0` attains
  its maximum `1/4` inside and is a supersolution, consistent with the principle for
  subsolutions only.
- Classical Hopf on `(−1, 1)` with `a = 1`, `b = c = 0`, `v = −(x + 1)`: `v'' = 0 ≥ 0`, strict
  maximum `0` at `x₀ = −1` with outer normal `ν = −1`, and `(v(−1) − v(−1 + t))/t = 1 > 0`.
  The same function with the roles reversed, `u = x + 1`, is the instance the one-dimensional
  weak version must produce: `u` vanishes at `−1` with inward quotient `1`; the `n ≥ 2` theorem
  does not claim it.
- The half-disk example `u = r^s sin θ`, `s > 1`: in polar coordinates
  `∇u = s r^{s−1} sin θ e_r + r^{s−1} cos θ e_θ` and `a∇u = s r^{s−1} sin θ e_r + s² r^{s−1} cos θ e_θ`, and
  `div(a∇u) = r^{−1}∂_r(s r^s sin θ) + r^{−1}∂_θ(s² r^{s−1} cos θ) = s² r^{s−2} sin θ − s² r^{s−2} sin θ = 0`;
  `a` has eigenvalues `1` and `s²`; `u(0,y) = y r^{s−1} → 0` faster than `y`, so the inward
  derivative at `0` is `0`. A statement of Hopf for bounded measurable divergence-form
  coefficients is refuted.
- Aleksandrov–Bakelman–Pucci for `u = (|x|² − 1)/(2n)` on the unit ball: `Δu = 1`, `u = 0` on the
  boundary, `inf u = −1/(2n)`; the estimate with `a = I`, `D* = 1`, `f = 1` on the lower contact
  set, which is the whole ball, gives `−inf u ≤ C(n) · 2 · |B|^{1/n}`, consistent, and the
  gradient image of the contact set is the ball of radius `1/n`, with
  `|∇u(B)| = ∫_B det D²u = |B| n^{−n}` exactly, which is the equality case of the Jacobian
  inequality.

*Needs:* for the classical principles with variable `a`: Mathlib `ContDiffOn` and the
second-derivative test at an interior maximum, with the pinned `a = I` statements as the model;
for the classical Hopf lemma: the classical weak maximum principle above and the exponential
barrier; for the divergence-form Hopf lemma: §5.3 Morrey's `C^{1,α}` estimate, a weak maximum
principle for weak solutions (Tau Ceti `TauCeti.PDE.value_le_of_energyFormH1_le`) and, for
`n = 1`, §1.1 absolutely continuous representatives; for Aleksandrov–Bakelman–Pucci: Mathlib
`MeasureTheory.addHaar_image_le_lintegral_abs_det_fderiv`, convex hulls and §1.4's continuity of
`W^{2,n}` functions.

### 3.2a Upper semicontinuous subharmonic functions

For an upper semicontinuous `u : Ω → [−∞, ∞)` on an open `Ω ⊆ ℝⁿ` and a closed ball
`B̄(x, r) ⊆ Ω`, `u` is bounded above on the sphere `∂B(x, r)` and on the ball, and its mean there is
the infimum of the means of the continuous functions `≥ u`; it equals `∫u⁺ − ∫u⁻` (normalised
measure) when `∫u⁻ < ∞` and `−∞` otherwise. Call `u` subharmonic on `Ω` when `u(x)` is at most the
mean of `u` over `∂B(x, r)` for every closed ball `B̄(x, r) ⊆ Ω`; the function `≡ −∞` is
subharmonic. Prove: (a) if `Ω` is connected and `u` is subharmonic on `Ω` and not `≡ −∞`, then
`u ∈ L¹_loc(Ω)`, the set `{u = −∞}` has Lebesgue measure zero, and `u(x)` is at most the mean of `u`
over every ball and every sphere centred at `x` with closure in `Ω`, these means being nondecreasing
in the radius and tending to `u(x)` as the radius tends to `0`; (b) the maximum principle: on a
connected `Ω`, a subharmonic function attaining its supremum is constant. (Demailly, *Complex
Analytic and Differential Geometry*, Chapter I, §4: Theorem-Definition 4.12 for the equivalent
mean-value forms of the definition, Lemma 4.13 and the maximum principle 4.14, Theorem 4.17 for
local integrability, Theorem 4.18 for the monotone means and the regularisation.)

The route of (a) is the standard argument. If the mean of `u` over a ball `B(x, r)` is `−∞`, the mean
over every ball containing `B(x, r)` is `−∞`, `u` being bounded above, so `u = −∞` on a
neighbourhood of `x`; the set of points near which `u` is integrable is therefore open and closed
in `Ω`, hence all of `Ω` when `u ≢ −∞`, and a locally integrable function is finite almost
everywhere. Ball means are averages of sphere means. For the monotonicity, the convolutions
`u ∗ ρ_ε` with a smooth radial mollifier are smooth, subharmonic and decrease to `u`; for `r′ < r`,
`u ∗ ρ_ε` lies on `B̄(x, r)` below the Poisson integral `h` of its values on `∂B(x, r)`
(`SubharmonicOn.le_of_le_sphere`), so its mean over `∂B(x, r′)` is at most that of `h`, which is
`h(x)`, the mean of `u ∗ ρ_ε` over `∂B(x, r)` (§3.1); upper semicontinuity bounds the `limsup` of the means by
`u(x)`, and the sub-mean-value inequality gives the reverse bound. For (b), if `u(x₀) = sup u`, the
sub-mean-value inequality on balls about `x₀` forces `u = u(x₀)` almost everywhere there, and the
limit of the ball means in (a) gives it everywhere; the set where the supremum is attained is open
and closed.

- An upper semicontinuous `u` with `u(x) ≤` the mean of `u` over `B(x, r_ν)`, or over
  `∂B(x, r_ν)`, for some sequence `r_ν → 0` at every `x` is subharmonic (Demailly,
  Theorem-Definition 4.12, d) ⇒ b) and e) ⇒ b)); for continuous real-valued `u` the ball form is
  the agreement with `TauCeti.SubharmonicOn`, whose sub-mean-value inequality is over balls of
  arbitrarily small radius.

**Checks.**

- `u(x) = log|x|` on the unit disc of `ℝ²`: the means over the circles `|x| = r` are `log r`,
  nondecreasing and tending to `u(0) = −∞`; `u` is integrable although `u(0) = −∞`.
- `u ≡ −∞` is subharmonic and not locally integrable; on the union of two disjoint balls, `u = 0` on
  one and `u = −∞` on the other is subharmonic and `≢ −∞` but not locally integrable, so (a) needs
  `Ω` connected.
- The function equal to `0` on `{|x| ≥ 1}` and to `−∞` on `{|x| < 1}` is upper semicontinuous with
  values in `[−∞, ∞)`, but its mean over every small sphere centred on `{|x| = 1}` is `−∞ < 0`: it is
  not subharmonic. A mean computed after sending `−∞` to `0` would be `0` there and would admit it.
- On the union of two disjoint balls, `u = 0` on one and `u = −1` on the other is harmonic, attains
  its supremum and is not constant, so (b) needs `Ω` connected.

*Needs:* §3.1 (mean values of harmonic functions); Tau Ceti `TauCeti.SubharmonicOn`,
`SubharmonicOn.le_of_le_sphere`, `TauCeti.ballPoissonIntegral`; Mathlib `UpperSemicontinuous`,
`EReal`, Lebesgue measure, `MeasureTheory.LocallyIntegrableOn`, `ContDiffBump` and convolution.

### 3.3 Harnack inequalities (C14)

Harnack's inequality for nonnegative harmonic functions is pinned in both of its usual forms:
on compact subsets of a preconnected open set (`IsCompact.harnack_inequality`) and in the
scale-invariant ball form `u(x) ≤ 3ⁿ u(y)` for `x, y ∈ B(c, r)` and `u ≥ 0` harmonic on `B(c, 4r)`
(`InnerProductSpace.HarmonicOnNhd.le_three_pow_mul_of_nonneg`); in the plane the sharp form
`f(x) ≤ ((R + r)/(R − r))² f(y)` on the closed disk of radius `r < R` is the pinned
`TauCeti.harnack_inequality`. Harnack's convergence theorem, that a monotone family of harmonic
functions on a preconnected open set bounded above at one point converges locally uniformly to
a harmonic limit, is the pinned `TauCeti.harmonicOnNhd_iSup_of_monotone`. Prove the sharp
Poisson-kernel form in every dimension, `u(x) ≤ ((R + r)/(R − r))ⁿ u(y)` for `x, y` in the closed
ball of radius `r < R` and `u ≥ 0` harmonic on `B(c, R)` (Gilbarg–Trudinger, Theorem 2.5;
Axler–Bourdon–Ramey, *Harmonic Function Theory*, Theorem 3.4, for the sharp constant), and the
dichotomy completing the convergence theorem: a monotone sequence of
harmonic functions on a connected open set either converges locally uniformly to a harmonic
function or tends to `+∞` locally uniformly (Gilbarg–Trudinger, Theorem 2.9). State the Harnack
inequality for nonnegative weak solutions of divergence-form equations with bounded measurable
coefficients as the target of §5.4, and for nonnegative strong solutions of non-divergence
equations as the target of §5.5: this section owns only the harmonic case and the interface.

- On concentric balls the Poisson-kernel bounds give the Harnack ratio `((R + r)/(R − r))ⁿ`,
  equal to `(5/3)ⁿ` at `r = R/4` and so below the pinned constant `3ⁿ` of
  `InnerProductSpace.HarmonicOnNhd.le_three_pow_mul_of_nonneg`, whose hypothesis is
  harmonicity on the ball of four times the radius.
- Harnack's inequality for nonnegative solutions is false for sign-changing solutions, so the
  nonnegativity hypothesis is named.

**Checks.**

- `u = 1 + x₁` on `B(0,1)`: nonnegative harmonic with `sup = 2`, `inf = 0` on the closed ball,
  so no Harnack inequality holds up to the boundary, while on `B(0,1/4)` the ratio is
  `(5/4)/(3/4) = 5/3`, exactly the sharp Poisson bound `((1 + 1/4)/(1 − 1/4))ⁿ` at `n = 1` and
  below `3ⁿ`.
- The dichotomy: `u_m = m` on any connected open set is monotone, harmonic and unbounded at
  every point, and tends to `+∞` locally uniformly; `u_m = x₁ − 1/m` on `B(0,1)` is monotone and
  bounded above, with harmonic limit `x₁`. A statement asserting a harmonic limit for every
  monotone sequence is refuted by the first family.
- Sign-changing `u = x₁` on `B(0,1)`: `inf = −1`, so the inequality `sup ≤ C inf` is false,
  which the nonnegativity hypothesis excludes.
- The Poisson kernel `P(x, ξ) = (1 − |x|²)/|x − ξ|ⁿ` on the unit ball, `|ξ| = 1`, is a nonnegative
  harmonic function of `x` whose ratio on `B(0,r)` is at most `((1+r)/(1−r))ⁿ`, the sharp
  Harnack constant, and a plausible wrong constant below it is refuted at `r → 1`.

*Needs:* for the sharp Poisson-kernel form: §3.4's Poisson kernel of the ball and the pinned
`TauCeti.ballPoissonKernel_pos`, with `TauCeti.harnack_inequality` as the planar model; for the
dichotomy: Tau Ceti `IsCompact.harnack_inequality`,
`TauCeti.tendstoLocallyUniformlyOn_iSup_of_monotone` and
`TauCeti.harmonicOnNhd_of_tendstoLocallyUniformlyOn`.

### 3.4 Fundamental solution, Green functions and Perron's method (C15)

The fundamental solution `Φ` of `−Δ` in every dimension, the Green and Poisson kernels of the
unit ball, the Poisson integral of continuous data on the unit sphere with its harmonicity and
boundary attainment, the planar logarithmic kernel with the Green kernels of planar disks, the
method-of-images Green and Poisson kernels of the half-space for `n ≠ 2`, continuous
subharmonic functions with their comparison principle, and Perron's harmonic upper solution
are pinned (`TauCeti.newtonianKernel`, `ballGreenKernel`, `ballPoissonKernel`,
`ballPoissonIntegral`, `exists_harmonicOnNhd_ball_continuousOn_closedBall_eqOn_sphere`,
`planarNewtonianKernel`, `planarGreenKernelDisk`, `halfSpaceGreenKernel`,
`halfSpacePoissonKernel`, `SubharmonicOn.le_of_le_frontier`, `harmonicOnNhd_perronSolution`).
Prove the Newtonian potential theorem: for `f ∈ C_c^∞(ℝⁿ)`, `Φ * f` is smooth and
`−Δ(Φ * f) = f` (Evans, §2.2.1, Theorem 1), with the convolution sign and normalization in each
dimension including `n = 1, 2`; for `n ≥ 3` the distributional identity `−ΔΦ = δ₀`, in the
form `∫ Δf · Φ(· − a) = −f(a)` for `C²` compactly supported `f`, is pinned
(`TauCeti.integral_laplacian_mul_newtonianKernel_sub`), and the theorem there is
differentiation under the convolution integral, while `n = 1, 2` are proved from the explicit
kernels. For a ball, construct the harmonic correction `H_B` from the
trace of `Φ * f` on the sphere by the pinned Poisson integral and prove the Green
representation `G_B f = Φ * f − H_B(trace(Φ * f))` with actual trace and weak equality and
uniqueness, first for smooth compactly supported data and then for `L²` data through the weak
solution map of §4.2; the distributional identity `−Δ_y G_B(x, y) = δ_x` inside the ball is
pinned for `n ≥ 3` (`TauCeti.integral_laplacian_mul_ballGreenKernel`). For the half-space prove
the Poisson representation: the Poisson integral
of bounded continuous boundary data against the pinned kernel is harmonic, bounded and attains
its data (Evans, §2.2.4, Theorem 14), and construct the planar half-plane Green kernel from the
logarithmic kernel by reflection, the `n = 2` case the pinned kernel does not cover. The
boundary behaviour of Perron's solution is pinned as far as barriers reach: a barrier at a
frontier point `ξ` is a function superharmonic on `Ω`, continuous on the closure, zero at `ξ`
and positive elsewhere on the closure (`TauCeti.IsBarrier`); at a barrier point where the
bounded datum is continuous along the frontier the Perron solution tends to the datum
(`TauCeti.tendsto_perronSolution_of_isBarrier`); when every frontier point has a barrier the
Perron solution of continuous data is continuous on the closure and solves the Dirichlet
problem (`TauCeti.continuousOn_perronSolution`,
`TauCeti.exists_harmonicOnNhd_continuousOn_closure_eqOn_frontier`); and the exterior-sphere
condition supplies the barrier in every dimension, `Φ(ξ − y) − Φ(x − y)` for `n ≠ 2` and
`log|x − y| − log|ξ − y|` for `n = 2` (`TauCeti.isBarrier_newtonianKernel_sub`,
`TauCeti.isBarrier_log_norm_sub`,
`TauCeti.exists_harmonicOnNhd_continuousOn_closure_eqOn_frontier_of_exterior_sphere`;
Gilbarg–Trudinger, §2.8, Lemma 2.13 and Theorem 2.14, with the exterior-sphere barrier
following them). Call a frontier point regular when it admits a barrier, and prove what the
pin does not: that a local barrier, a barrier relative to `Ω ∩ B(ξ, ρ)`, yields a barrier
relative to `Ω` by the cut-and-paste with a positive constant outside `B(ξ, ρ)`
(Gilbarg–Trudinger, §2.8, the remark following Lemma 2.13); the necessity half of the
characterization, that a bounded open set on which the Dirichlet problem is solvable for every
continuous datum has a barrier at every frontier point, the barrier at `ξ` being the solution
with datum `|x − ξ|` (Theorem 2.14); and the exterior-cone condition as a sufficient condition,
through a local barrier `r^μ f(θ)` in polar coordinates about `ξ`, with `f` positive on the
complement of the cone and `μ > 0` small (Gilbarg–Trudinger, §2.8 and the exercise on the
exterior cone condition among the problems of Chapter 2), using the pinned comparison
principle for subharmonic functions against the barrier. Boundary attainment is a separate
statement from harmonicity, which holds on any bounded open set.

- `Φ * f` for `f ∈ Lᵖ` with compact support lies in `W^{2,p}_loc` for `1 < p < ∞` (this is the
  constant-coefficient Calderón–Zygmund estimate of §5.7, recorded here as an interface).
- The Green function of the ball is symmetric, positive inside, zero on the sphere and
  dominated by `Φ`.
- Perron's solution is monotone in the data and unique among bounded harmonic functions
  attaining the data at regular points when all points are regular.

**Checks.**

- Unit ball in `ℝ³`, `f = 1`: the Newtonian potential of the ball is `(3 − |x|²)/6` inside,
  with `−Δ((3 − |x|²)/6) = 1`; its trace on the sphere is `1/3`, the harmonic correction is the
  constant `1/3`, and the Dirichlet Green potential is `u = (1 − |x|²)/6`, which vanishes on the
  sphere and solves `−Δu = 1`. Assigning zero boundary values to the uncorrected potential is
  the plausible wrong model.
- `n = 2`: `Φ(x) = −(1/2π) log|x|` satisfies `−ΔΦ = δ₀` in the sense that
  `∫ Φ Δφ = −φ(0)`; a sign error gives `+φ(0)`, detected by `φ` radial with `φ(0) = 1`.
- Exterior-sphere barrier on the unit disk: at `ξ` on the circle take `y = 2ξ`, so `|ξ − y| = 1`
  and `|x − y| ≥ 2 − |x| > 1` for `x ≠ ξ` in the closed disk; the pinned planar barrier is
  `w(x) = log|x − 2ξ|`, harmonic in the disk, zero at `ξ`, equal to `log 2` at the origin and
  positive elsewhere on the closed disk. In `ℝ³` with the same `y` the pinned barrier is
  `Φ(ξ − y) − Φ(x − y) = (1/4π)(1 − 1/|x − 2ξ|)`, again zero at `ξ` and positive elsewhere; the
  sign-reversed `Φ(x − y) − Φ(ξ − y)` is negative, since `Φ` decreases with the distance to the
  pole while `log` increases, which is why the two formulas differ by a sign.
- Lebesgue's spine: the complement of a sufficiently thin cusp in `ℝ³` has an irregular boundary
  point, so Perron's solution for continuous data need not attain the data there, while every
  boundary point of a domain with the exterior-cone condition is regular. In `ℝ²` an isolated
  boundary point is irregular (the singularity is removable), and a boundary point that is the
  endpoint of a nondegenerate continuum in the complement is regular.
- For the half-space `ℝⁿ × (0, ∞)` with boundary `ℝⁿ`, the Poisson kernel
  `c_n t/(|x − y|² + t²)^{(n+1)/2}` integrates to `1` over the boundary for every `t > 0`, which
  fixes `c_n = Γ((n+1)/2)/π^{(n+1)/2}`.

*Needs:* for the Newtonian potential theorem: Tau Ceti `TauCeti.newtonianKernel`,
`TauCeti.planarNewtonianKernel` and Mathlib convolution; for the Green representation on the
ball: Tau Ceti `ballGreenKernel`, `ballPoissonIntegral`, §1.6 trace, and §4.2's weak solution
map for the `L²` representation only; for the half-space representation: Tau Ceti
`halfSpacePoissonKernel`; for regular boundary points: Tau Ceti `TauCeti.IsBarrier`,
`TauCeti.tendsto_perronSolution_of_isBarrier`,
`TauCeti.exists_harmonicOnNhd_continuousOn_closure_eqOn_frontier_of_exterior_sphere`, and for
the local-barrier passage, the necessity half and the exterior-cone barrier:
`TauCeti.SubharmonicOn.le_of_le_frontier`,
`TauCeti.SubharmonicOn.le_of_le_frontier_of_subharmonicOn_neg` and the pinned mean-value
characterization of harmonicity.

### 3.4a The Riesz representation on balls and Hartogs' lemma

Prove: (a) let `u` be subharmonic (§3.2a) on a connected open `Ω ⊇ B̄(a, R)` of
`ℝⁿ` and not `≡ −∞`. Then the distributional Laplacian `Δu` is a positive Radon measure `μ_u`, and
for every `x ∈ B(a, R)`, `u(x) = P_{a,R}[u](x) − ∫_{B(a,R)} G_{a,R}(x, y) dμ_u(y)`, with `P_{a,R}[u]`
the Poisson integral of the restriction of `u` to `∂B(a, R)` (integrable by §3.2a) and
`G_{a,R} ≥ 0` the Dirichlet Green function of `B(a, R)` (§3.4). For a compact `K ⊂ Ω` and
`ψ ∈ C_c^∞(Ω)` with `0 ≤ ψ ≤ 1` and `ψ = 1` on `K`,
`μ_u(K) ≤ ∫_Ω u·Δψ ≤ ‖Δψ‖_∞·‖u‖_{L¹(supp ψ)}`.
(b) Hartogs' lemma: if `u_k` are subharmonic on a connected open `Ω ⊆ ℝⁿ` and locally uniformly
bounded above, then either `u_k → −∞` locally uniformly, or a subsequence `u_{k_j}` converges in
`L¹_loc(Ω)` to a subharmonic `u`; then `limsup_j u_{k_j}(x) ≤ u(x)` for every `x ∈ Ω`, by the
sub-mean-value inequality and §3.2a (a).
(Demailly, *Complex Analytic and Differential Geometry*, Chapter I, Corollary 4.19 for the measure,
Proposition 4.22 a) for the formula, Proposition 4.21 for the compactness in `L¹_loc` and, in its
proof, the mass bound; Hörmander, *The Analysis of Linear Partial Differential Operators I*,
Theorem 4.1.9, for Hartogs' lemma.)

(a) For `ε` smaller than the distance from `B̄(a, R)` to the complement of `Ω`, the smooth
subharmonic `u ∗ ρ_ε` of §3.2a is defined on a neighbourhood of `B̄(a, R)`, so Green's
representation formula holds for it on `B(a, R)` itself, with the Poisson kernel and the Green
function of that ball (§3.4); no smaller ball is needed. Let `ε → 0`: the left sides decrease to
`u(x)` and the Poisson integrals converge by monotone convergence on the sphere, so the potentials
`P_{a,R}[u ∗ ρ_ε] − u ∗ ρ_ε` converge pointwise on `B(a, R)` to the superharmonic function
`P_{a,R}[u] − u`. The Green potentials `∫_{B(a,R)} G_{a,R}(·, y) dμ_{u∗ρ_ε}(y)` converge in
`L¹(B(a, R))` to `∫_{B(a,R)} G_{a,R}(·, y) dμ_u(y)`: `μ_{u∗ρ_ε} = μ_u ∗ ρ_ε` converges weakly to `μ_u`
on a neighbourhood of `B̄(a, R)`, and `y ↦ 1_{B(a,R)}(y)·G_{a,R}(·, y)` is a continuous map into
`L¹(B(a, R))`, since `G_{a,R}(·, y) → 0` in `L¹` as `y` tends to the sphere. Two superharmonic
functions equal almost everywhere are equal, each being the limit of its means over small balls
(§3.2a), which gives the formula at every `x`. The mass bound is Green's formula against a cut-off.
(b) Suppose that `u_k` does not tend to `−∞` locally uniformly: there are a compact `K`, a constant
`c`, a subsequence `u_{k_j}` and points `x_j ∈ K` with `u_{k_j}(x_j) ≥ −c` and, `K` being compact,
`x_j → x₀`. Bound the means along this subsequence
from below: on a ball `B(w, ρ) ⋐ Ω` let `C` bound all `u_k` from above; if `u_{k_j}(w) ≥ −c′`, the
sub-mean-value inequality for `u_{k_j} − C ≤ 0` on `B(w, ρ)` bounds the mean of `u_{k_j}` over every
ball contained in `B(w, ρ)` (in particular over `B(y, ρ/2)` for `|y − w| < ρ/2`) from below, and a
mean bounded below gives points where `u_{k_j}` is bounded below. So the set of points having a ball
on which the means of the `u_{k_j}` are bounded below is open and closed in the connected `Ω`, and
it contains `x₀`: the `u_{k_j}` are bounded in
`L¹_loc(Ω)`. Then (a) and the weak compactness of the measures `μ_{u_{k_j}}` (of bounded mass by
(a)) make the Poisson parts compact and the Green potentials converge in `L¹_loc` along a further
subsequence; the `limsup` inequality comes from the sub-mean-value inequality on small balls and the
`L¹_loc` convergence. The means themselves need neither tend to `−∞` nor be bounded (fourth Check),
which is why the subsequence is chosen first.

**Checks.**

- `u = log|x|` on the unit disc of `ℝ²`: `μ_u = 2πδ₀`, `P_{0,1}[u] = 0`,
  `G_{0,1}(x, 0) = (2π)^{−1}log(1/|x|)`, and the formula gives
  `u(x) = −(2π)^{−1}log(1/|x|)·2π = log|x|`. In `n = 1`, `u = |x|` on `(−1, 1)`: `μ_u = 2δ₀`,
  `P_{0,1}[u] = 1`, `G_{0,1}(x, 0) = (1 − |x|)/2`, and the formula gives `1 − 2·(1 − |x|)/2 = |x|`;
  the kernel `1 − |x|` without the factor `1/2` would give `2|x| − 1`.
- `u_k = k·log|x|` on the unit disc: `sup_{|x|≤ρ} u_k = k·log ρ → −∞`, so `u_k → −∞` locally
  uniformly on the disc (the first alternative of (b)). `u_k = (1/k)·log|x|`: uniformly bounded
  above, converging in `L¹_loc` to `0` (the second alternative), while `u_k(0) = −∞` for every `k`.
- Take `(q_m)_{m≥1}` dense in the unit disc `D` of `ℝ²` and `v = Σ_m 2^{−m} log(|x − q_m|/2)`: each
  term is `≤ 0` on `D`, so `v` is a decreasing limit of subharmonic partial sums, hence subharmonic,
  and `‖v‖_{L¹(D)} ≤ 2π` since `∫_D log(2/|x − q|) dx ≤ 2π` for every `q ∈ D`. Then `u_k = v/k ≤ 0`
  converges in `L¹(D)` to `0`, while `u_k(q_m) = −∞` for every `k` and `m`: the inequality of (b) is
  strict on a dense set, so convergence in `L¹_loc` does not give pointwise convergence.
- The constants `0, −1, 0, −2, 0, −3, …` on the disc: their means neither tend to `−∞` nor stay
  bounded, the sequence does not tend to `−∞` locally uniformly, and the subsequence of zeros
  converges, as (b) asserts.

*Needs:* §3.2a; §3.1 (Weyl's lemma); §3.4 (the Green and Poisson kernels of the ball and the Green
representation); Tau Ceti `TauCeti.ballGreenKernel` for `n ≠ 2` (it vanishes identically for
`n = 2`), `TauCeti.planarGreenKernelDisk` for `n = 2`, `TauCeti.ballPoissonKernel`,
`TauCeti.ballPoissonIntegral`; Mathlib measures, `MeasureTheory.Lp` and convolution.

### Examples

The acceptance examples of this layer are the mean-value computation for `x² − y²`; the
sign-condition counterexample `sin x`; the one-dimensional Hopf instance `x + 1`; the half-disk
counterexample `r^s sin θ`; the Aleksandrov–Bakelman–Pucci equality case `(|x|² − 1)/(2n)`; and
the ball example `u = (1 − |x|²)/6` joining the Newtonian potential, the harmonic correction and
the Dirichlet problem. The function `log|x|` on the unit disc of `ℝ²` has sphere means `log r`
(§3.2a) and Riesz measure `2πδ₀` (§3.4a).

### Dependencies

Layer 1 (§1.1 for the one-dimensional weak Hopf lemma, §1.6 for traces); Mathlib's harmonic
functions, convolution, upper semicontinuous functions, measures and the Jacobian inequality;
Tau Ceti's potential theory and maximum
principles. The divergence-form Hopf lemma names §5.3 and §5.4 as inputs; nothing else in this
layer depends on Layers 4–5.

## Layer 4: linear elliptic existence by the energy method

The shortest path to a genuine existence theorem, since Lax–Milgram is in Mathlib and the
energy form, the coercive Dirichlet problem with `L²` forcing, the mass-shift Fredholm
alternative and the symmetric spectrum are in Tau Ceti. This layer assembles Layer 1 with those
and adds `H⁻¹` forcing, liftings, the full compatibility condition and the `−Δ` instance, and
then the mixed and Neumann problems on the spaces of §1.8 with their spectra.

### 4.1 Weak formulation and Gårding's inequality (D16)

The energy bilinear form `B(u, v) = ∫_Ω (∇v · a∇u + (b · ∇u) v + c u v)` on `H¹(Ω)` and `H¹₀(Ω)`,
bounded when the energy density is essentially bounded, is the pinned
`TauCeti.PDE.energyFormH1` and `energyFormH1L0`. Prove Gårding's inequality
`B(u, u) ≥ C₀‖u‖²_{H¹} − β‖u‖²_{L²}` on `H¹₀(Ω)` for every inverse-coercive `a` with constants
`λ, Λ` and bounded `b, c`, with `C₀ = λ/2` and `β = ‖b‖²_∞/(2λ) + ‖c‖_∞ + λ/2` (Evans, §6.2.2,
Theorem 2), using coercivity of `a` for the lower bound and no symmetry. Prove the adapter
between the two ellipticity predicates: an inverse-coercive pair `(λ, Λ)` almost everywhere
gives essentially bounded energy density with the mixed bound `|ζ · a(x)ξ| ≤ Λ‖ζ‖‖ξ‖` and hence
boundedness of `B` with the same `Λ`, and conversely the pinned pointwise predicate with
constants `(λ, M)` gives the inverse-coercive pair `(λ, M²/λ)`; the constants are never
identified. With homogeneous boundary data `u = g̃ + w`, `w ∈ H¹₀`, the weak problem for `u` is
the homogeneous problem for `w` with forcing `ℓ − B(g̃, ·)`.

- `B` is continuous on `H¹(Ω) × H¹(Ω)` with norm at most `Λ + ‖b‖_∞ + ‖c‖_∞`.
- For `a` almost everywhere symmetric, `B` is symmetric exactly when `b = 0` (pinned
  `energyFormH1_comm_of_isSymm_ae` for the reverse direction). Symmetry of `B` does not force
  symmetry of `a`: on `H¹₀(Ω)` a constant antisymmetric part changes nothing (see the checks).
  On `H¹(Ω)` it adds a boundary term: for `a = [[1, −1], [1, 1]]`, `b = c = 0` on `(0, 1)²`,
  `B(x₁, x₂) = 1` and `B(x₂, x₁) = −1`.
- For `c ≥ 0` and `b = 0`, `B` is coercive on `H¹₀(Ω)` of a bounded `Ω` with constant
  `λ/(1 + C_P²)`, `C_P` the Poincaré constant `‖u‖_{L²} ≤ C_P‖∇u‖_{L²}`: from
  `B(u,u) ≥ λ‖∇u‖²` and `‖u‖²_{H¹} ≤ (1 + C_P²)‖∇u‖²`. The pinned
  `energyFormH1_poincare_constant_pos` records the constant `(λ² − β²C_P²)/(2λ(1 + C_P²))` of the
  drift-absorbing estimate for `‖b‖_∞ ≤ β` with `βC_P < λ`, which at `β = 0` is
  `λ/(2(1 + C_P²))`, half of the constant above; the factor `2` is the price of absorbing the
  drift and is recovered here because there is none.

**Checks.**

- `a = I`, `b = 0`, `c = −2` on `(0, π)`, `u = sin x`: `B(u, u) = ∫ cos² − 2∫ sin² = π/2 − π = −π/2`,
  `‖u‖²_{H¹} = π`, `‖u‖²_{L²} = π/2`. The formula gives `C₀ = 1/2` and
  `β = 0 + 2 + 1/2 = 5/2`, and the inequality reads `π/2 ≤ −π/2 + 5π/4 = 3π/4`, true with slack
  `π/4`; the smallest shift that works with `C₀ = 1/2` on this `u` is `β = 2`, where it is an
  equality `π/2 = −π/2 + π`. So a shift is needed, the formula's shift is not optimal, and a
  claimed shift below `2` is refuted.
- `a = [[1, −1], [1, 1]]` on `ℝ²`: `ξ · aξ = ‖ξ‖²`, and the constant antisymmetric part
  contributes `∫ (∂₁u ∂₂v − ∂₂u ∂₁v) = ∫ ∇v · J∇u = −∫ u div(J∇v) = 0` for `u, v ∈ H¹₀`, so `B` is
  the Dirichlet form; the mixed bound holds with `Λ = 2` (inverse-coercive) and the operator
  bound with `M = √2`. With the variable field `a(x) = I + x₁J`, `J = [[0, −1], [1, 0]]`, on the
  unit disk, `B(u, v) − B(v, u) = 2∫ x₁ ∇v · J∇u = −2∫ u ∂₂v`, which for `u = ψ`, `v = x₂ψ` and a
  bump `ψ` equals `−∫ ψ² ≠ 0`: `B` is not symmetric, although `ξ · a(x)ξ = ‖ξ‖²` still.
- `c = 0`, `b = 0`, `Ω = ℝⁿ`: `B(u, u) = ∫ ∇u · a∇u ≥ λ‖∇u‖²` but no Poincaré inequality, so
  `B` is not coercive on `H¹(ℝⁿ)`; the dilation family of §1.5 is the witness.
- The adapter at `a = [[1, −k], [k, 1]]`: inverse-coercive constants `(1, 1 + k²)`, operator
  constants `(1, √(1 + k²))`, and the conversion operator-to-inverse gives `(1, 1 + k²)`,
  which is exact here, while inverse-to-operator gives `(1, 1 + k²) ≥ (1, √(1 + k²))`, which is
  not; so neither conversion is an identity of constants.

*Needs:* for Gårding: Tau Ceti `TauCeti.PDE.energyFormH1`, `energyFormH1L0` and the
inverse-coercive predicate; for the adapter: the Conventions' two ellipticity predicates and
Cauchy–Schwarz; for the coercivity constant: §1.5 Poincaré.

### 4.2 Existence and uniqueness in the coercive case (D17)

Existence and uniqueness of the weak solution `u ∈ H¹₀(Ω)` of `B(u, ·) = ∫ f ·` for `f ∈ L²(Ω)`
and a bounded coercive form, through Lax–Milgram, is the pinned
`TauCeti.PDE.existsUnique_isWeakSolutionDirichlet`, with the Poisson instance
`existsUnique_isWeakSolutionDirichlet_laplacian_of_subset_ball` on every open set inside a
ball and the a priori bound `norm_le_of_isWeakSolutionDirichlet`. For `ℓ ∈ H⁻¹(Ω) = (H¹₀(Ω))*`
the same conclusion is Lax–Milgram applied directly, the pinned
`IsCoercive.solutionOfFunctional`. Prove the Dirichlet problem with boundary data
(`existsUnique_weakSolution_lifting` in `Suggested.lean`; Evans, §6.2.2, Theorem 3 with the
lifting of §6.2.1): for a bounded coercive form, every `g ∈ H¹(Ω)` and every `ℓ ∈ H⁻¹(Ω)` there
is exactly one `u ∈ H¹(Ω)` with `u − g ∈ H¹₀(Ω)` and `B(u, v) = ℓ(v)` for all `v ∈ H¹₀(Ω)`. On
rough open sets this quotient condition defines the Dirichlet data; on bounded Lipschitz
domains prove that `u − g ∈ H¹₀(Ω)` is equivalent to `T u = T g` by §1.6's kernel theorem, so
the boundary condition is the trace condition `u|_{∂Ω} = g|_{∂Ω}`.

- The solution map `(g, ℓ) ↦ u` is linear and bounded with constant depending on the
  coercivity constant and `‖B‖`.
- The solution depends continuously on `a, b, c` in `L^∞` for fixed coercivity constants.
- For symmetric `B` the solution minimizes `½B(u,u) − ℓ(u)` over the affine space `g + H¹₀`.

**Checks.**

- `−u'' = 1` on `(0, 1)` with `u(0) = u(1) = 0`: `u = x(1 − x)/2`; with the lifting `g = x`
  the solution of the same equation with boundary values `0, 1` is `u + x`, and
  `(u + x) − x ∈ H¹₀`.
- With `g = 1` on a bounded `Ω` and `ℓ = 0`, `b = c = 0`: the solution is the constant `1`,
  whose difference from `g` is `0 ∈ H¹₀`; a plausible wrong formulation solving for `u ∈ H¹₀`
  with the forcing `−B(g, ·) = 0` returns `0`, which has the wrong boundary values.
- On `Ω = (0,1) ∪ (2,3)` with `g` equal to `0` on the first and `1` on the second component:
  the solution is `g` itself, componentwise, and no connectedness is needed.
- The Poisson instance on the unit ball of `ℝ³` with `f = 1` is `u = (1 − |x|²)/6` (§3.4), and
  the a priori bound `‖u‖_{H¹} ≤ ‖f‖_{L²}/C` holds with the coercivity constant `C` of the ball.

*Needs:* for the lifting theorem: Mathlib `IsCoercive.continuousLinearEquivOfBilin`, Tau Ceti
`TauCeti.PDE.existsUnique_isWeakSolutionDirichlet` and `IsCoercive.solutionOfFunctional`; for
the trace formulation on Lipschitz domains: §1.6 trace kernel; for the variational
characterization: §4.1 symmetry.

### 4.3 The Fredholm alternative and the compatibility condition (D18)

The mass-shift dichotomy on a bounded open set, with finite-dimensional homogeneous space, is the
pinned `TauCeti.PDE.fredholmAlternative_isWeakSolutionDirichlet_sub_const` and
`finiteDimensional_ker_one_sub_smul_dirichletMassOperator`. Prove the full compatibility
condition (`fredholm_compatibility` in `Suggested.lean`; Evans, §6.2.3, Theorem 4;
Gilbarg–Trudinger, Theorem 8.6): for a bounded form satisfying Gårding's inequality on `H¹₀(Ω)`
of a bounded open `Ω`, and every `ℓ ∈ H⁻¹(Ω)`, the problem `B(u, ·) = ℓ` is solvable in `H¹₀(Ω)`
exactly when `ℓ(w) = 0` for every `w` in the weak adjoint kernel `{w ∈ H¹₀ : ∀ v, B(v, w) = 0}`.
Route: shift by the Gårding constant to the coercive form `B_β = B + β⟨·,·⟩_{L²}`, invert it by
Lax–Milgram to `H¹₀ → H⁻¹`, use §1.6's compact inclusion `H¹₀ → L²` to write `B(u,·) = ℓ` as
`(I − βK)u = B_β⁻¹ℓ` with `K` compact, and consume the pinned Riesz–Schauder theorem
`TauCeti.isFredholm_one_sub` with `ContinuousLinearMap.index_one_sub_eq_zero` (`I − βK` is
Fredholm of index zero: closed range, finite-dimensional kernel and cokernel of equal
dimension) together with the identification of the annihilator of a closed range with the
kernel of the adjoint. Prove that
the solution set is an affine translate of the finite-dimensional kernel `{u : B(u, ·) = 0}`,
uniqueness modulo that kernel and uniqueness when it is zero. For non-symmetric `a` the adjoint
kernel is not the kernel, and the condition is against the adjoint kernel. For nonzero boundary
data first choose an `H¹` lifting `g̃` and apply the condition to `ℓ − B(g̃, ·)`. No unconditional
existence or uniqueness is asserted at resonance.

- The kernel and the adjoint kernel have the same finite dimension.
- The condition is necessary for every bounded form and sufficient under Gårding and
  compactness; on an unbounded domain it can fail to be sufficient.
- For `ℓ` given by `f ∈ L²` the condition reads `∫ f w = 0` for every adjoint-kernel element.

**Checks.**

- The finite-dimensional witness `L = [[1, 1], [0, 0]]` on `ℝ²`: `ker L = span(−1, 1)`,
  `ker Lᵀ = span(0, 1)`, range `L = span(1, 0) = (ker Lᵀ)^⊥`; `f = (1, 0)` annihilates the adjoint
  kernel and `Lu = f` is solvable, `f = (0, 1)` does not and is not solvable, while `f = (1, 1)`
  annihilates `ker L` and is not solvable. A condition against the kernel instead of the adjoint
  kernel is refuted.
- Resonance on `(0, π)`: `−u'' − u = f` with zero boundary values has adjoint kernel
  `span(sin x)` (the form is symmetric); `f = 1` has `∫_0^π sin x = 2 ≠ 0`, so it is not
  solvable, and `f = sin 2x` is, with solution `sin(2x)/3` plus any multiple of `sin x`: for
  `u = A sin 2x`, `−u'' − u = 4A sin 2x − A sin 2x = 3A sin 2x`, so `A = 1/3`.
- Gårding with `a = I`, `c = −2` on `(0, π)` (§4.1): the form is not coercive and the
  compatibility theorem, not Lax–Milgram, applies; its kernel consists of the solutions of
  `−u'' − 2u = 0` vanishing at `0` and `π`, the multiples of `sin(√2 x)`, which vanish at `π`
  only if `√2` is an integer. So the kernel is zero and the problem is uniquely solvable for
  every `ℓ` although the form is not coercive.
- A coercive form has zero adjoint kernel, and the condition is vacuous: §4.2 is the special
  case.

*Needs:* for the compatibility condition: §4.1 Gårding, §4.2 Lax–Milgram, the pinned Rellich
theorem `TauCeti.W1p0.isCompactOperator_valueL`, Tau Ceti `IsCoercive.formPerturbationOperator`,
`TauCeti.isFredholm_one_sub`, `ContinuousLinearMap.index_one_sub_eq_zero` and Mathlib
`ContinuousLinearMap.IsFredholm`; for the affine structure of the solution set and the
dimension count: the same index theorem; for the comparison with the mass-shift alternative:
Mathlib `IsCompactOperator.hasEigenvalue_or_mem_resolventSet`.

### 4.4 The Dirichlet spectrum (D19)

For a symmetric coercive bounded form on a bounded open set the compact self-adjoint solution
operator, the Dirichlet eigenvalues, the first eigenvalue as the least Rayleigh quotient on a
nonempty domain and an orthonormal eigenbasis of `L²(Ω)` with positive eigenvalues are pinned
(`TauCeti.PDE.dirichletSolutionOperator`, `isDirichletEigenvalue_first`,
`firstDirichletEigenvalue_pos`, `exists_hilbertBasis_forall_isDirichletEigenvalue`). The
abstract direct method, shifted forms, successive minima and the represented operator of a
compact form pair are VariationalMethods' and are neither consumed nor rebuilt here. Prove the
`−Δ` instance: on a **nonempty** bounded open `Ω` the Dirichlet eigenvalues of `−Δ` form a
nondecreasing sequence `0 < λ₁ ≤ λ₂ ≤ … → ∞` with eigenfunctions forming an orthonormal basis
of `L²(Ω)`, and `λ₁` equals the reciprocal of the squared optimal Poincaré constant of
`H¹₀(Ω)` (Evans, §6.5.1, Theorem 1). On the empty set `L²(∅) = H¹₀(∅) = {0}`, the eigenbasis
is empty and no first eigenvalue exists; the first-eigenvalue statements carry nonemptiness,
and the eigenbasis statement holds with the empty basis. Prove the separation-of-variables
instances: on `(0, π)` the eigenpairs are `(k², sin kx)`, and on a product of intervals the
eigenfunctions are products of sines. Realize `−Δ` with Dirichlet condition as a self-adjoint
`LinearPMap` on `L²(Ω)` with domain `{u ∈ H¹₀ : Δu ∈ L²}` in OperatorTheory's vocabulary, with
resolvent `(λI − A)⁻¹` for `λ ∉ {−λ_k}`, and identify its spectrum with `{λ_k}`. Eigenfunctions
are smooth inside `Ω` by §5.1's bootstrap; this is a corollary, not a target of this section.

- The eigenvalues are monotone in the domain: `Ω ⊆ Ω'` gives `λ_k(Ω) ≥ λ_k(Ω')`.
- Weyl's law is not a target; only the divergence `λ_k → ∞` from compactness is.
- Every eigenvalue has finite multiplicity (pinned
  `finiteDimensional_eigenspace_dirichletSolutionOperator`).

**Checks.**

- `(0, π)`: `−u'' = λu`, `u(0) = u(π) = 0` has solutions `sin kx` with `λ = k²`; the sharp
  Poincaré constant of an interval of length `L` is `L/π`, equal to `1` here, and the first
  eigenvalue is its reciprocal square, `1`.
- `Ω = ∅`: every candidate eigenvector is `0`, the point spectrum is empty, the Hilbert basis is
  the empty family and `dirichletSolutionOperator = 0`; the first-eigenvalue conclusion is not
  asserted, and a statement asserting a positive first eigenvalue on every bounded open set is
  refuted.
- Domain monotonicity: `(0, π/2) ⊆ (0, π)` has first eigenvalue `4 ≥ 1`.
- The square `(0,π)²`: eigenvalues `k² + l²`, the value `5 = 1 + 4 = 4 + 1` has multiplicity `2`,
  so multiplicity one is not a theorem.

*Needs:* for the `−Δ` instance: Tau Ceti `TauCeti.PDE.exists_hilbertBasis_forall_isDirichletEigenvalue`,
`firstDirichletEigenvalue_pos`, §1.5 Poincaré and §1.6 Rellich; for the separation-of-variables
instances: §1.1 on intervals; for the self-adjoint realization: OperatorTheory's `LinearPMap`
vocabulary and §4.2.

### 4.5 Mixed and Neumann problems (D20)

Let `Ω ⊆ ℝ^{n+1}` be a bounded Lipschitz domain, `Γ ⊆ frontier Ω` any boundary part and `B` the
energy form of §4.1 on `H¹(Ω)` (pinned `TauCeti.PDE.energyFormH1L`). For `g ∈ H¹(Ω)`,
`f ∈ L²(Ω)` and `h ∈ L²(frontier Ω \ Γ, μHE[n])`, a weak solution of the mixed problem is a
`u ∈ H¹(Ω)` with `u − g ∈ H¹_Γ(Ω)` and
`B(u, v) = ∫_Ω f v + ∫_{frontier Ω \ Γ} h · T v dμHE[n]` for every `v ∈ H¹_Γ(Ω)`, with `T` the
trace of §1.6; more generally the right side is any `ℓ ∈ (H¹_Γ(Ω))*`. For admissible `Γ`,
§1.8's trace characterization makes `u − g ∈ H¹_Γ(Ω)` the Dirichlet condition `T u = T g` on
`Γ`; the Neumann datum `h` is the conormal derivative in the weak sense this identity defines,
and no pointwise conormal derivative is constructed. `Γ = frontier Ω` is §4.2's Dirichlet
problem and `Γ = ∅` is the Neumann problem. Prove:

- **Coercive case.** For a bounded form coercive on `H¹_Γ(Ω)`, every `g` and every `ℓ ∈ (H¹_Γ(Ω))*`
  there is exactly one weak solution, by Lax–Milgram on the closed subspace `H¹_Γ(Ω)` after the
  lifting of §4.2 (`existsUnique_weakSolution_mixed` in `Suggested.lean` for `g = 0`, `b = 0`,
  `c = 0`; Brezis, Proposition 9.24, p. 297, for `Γ = ∅` and `−Δu + u = f`, and §8.4, Example 5, p.
  226, for a mixed condition in one dimension). Coercivity holds for inverse-coercive `a`, `b = 0`
  and `c ≥ 0` when `Ω` is connected and `μHE[n] Γ > 0`, with constant `λ/(1 + C²)` for `C` the
  `p = 2` Poincaré–Friedrichs constant of §1.8, and for every `Γ` when `c ≥ c₀ > 0` almost
  everywhere, with constant `min(λ, c₀)`.
- **Fredholm alternative.** §4.1's Gårding inequality holds on all of `H¹(Ω)` with the same
  constants. For a bounded form satisfying it, `B(u, ·) = ℓ` on `H¹_Γ(Ω)` is solvable exactly
  when `ℓ` annihilates the weak adjoint kernel `{w ∈ H¹_Γ(Ω) | ∀ v ∈ H¹_Γ(Ω), B(v, w) = 0}`, and
  the solution set is an affine translate of the finite-dimensional kernel; route as in §4.3,
  with §1.6's compact inclusion `H¹(Ω) → L²(Ω)` in place of the zero-boundary one, as Brezis,
  Theorem 9.23, p. 295, proves for the Dirichlet problem.
- **Pure Neumann problem.** For `Γ = ∅`, inverse-coercive `a`, `b = 0`, `c = 0` and connected
  `Ω`, a weak solution exists if and only if `∫_Ω f + ∫_{frontier Ω} h dμHE[n] = 0`, and it is
  unique up to an additive constant (`neumann_solvable_iff` in `Suggested.lean` for `h = 0`;
  Brezis, Problem 47, part B, pp. 512–513, in one dimension with `h = 0`):
  the adjoint kernel is the constants, since `B(w, w) ≥ λ‖∇w‖²`, and the solution of mean zero
  is the Lax–Milgram solution on the mean-zero subspace, coercive by §1.5's Poincaré–Wirtinger
  inequality.

- The solution map `(g, ℓ) ↦ u` of the coercive case is linear and bounded with constant
  depending on the coercivity constant and `‖B‖`.
- For symmetric `B` the solution minimizes `½B(u, u) − ℓ(u)` over the affine space
  `g + H¹_Γ(Ω)`.

**Checks.**

- `−u'' = 1` on `(0, 1)` with `Γ = {0}`, `u(0) = 0` and `u'(1) = 0`: `u = x − x²/2`, unique.
- `−u'' = 1` on `(0, 1)` with `Γ = ∅`: the outward normal is `−1` at `0` and `+1` at `1`. With
  `h = 0`, `∫ f + ∫ h = 1 ≠ 0` and there is no solution (`u'' = −1` forces
  `u'(1) − u'(0) = −1`). With `h(0) = 0`, `h(1) = −1` the sum is `0` and the solutions are
  `−x²/2 + C`. A condition with the opposite sign of the boundary term, `∫ f = ∫ h`, reads
  `1 = −1` and is refuted.
- `−u'' + u = 1` on `(0, 1)` with `Γ = ∅`, `h = 0`: the mass term makes the form coercive with
  no Poincaré inequality, and `u = 1` is the unique solution.
- `Ω = (0, 1) ∪ (2, 3)`, `Γ = ∅`, `f = 0`, `h = 0`, `c = 0`: the kernel is the locally constant
  functions, of dimension `2`, so uniqueness up to one constant needs connectedness.

*Needs:* for the coercive case: §1.8's `W^{1,p}_Γ`, trace characterization and
Poincaré–Friedrichs, §4.1's adapter, §4.2's lifting, Tau Ceti `TauCeti.PDE.energyFormH1L` and
`IsCoercive.solutionOfFunctional`; for the Fredholm alternative: §4.1 Gårding, §1.6 Rellich, Tau
Ceti `TauCeti.isFredholm_one_sub` and `ContinuousLinearMap.index_one_sub_eq_zero`, as in §4.3;
for the pure Neumann problem: §1.5 Poincaré–Wirtinger, §1.8's empty case, and the constancy
input of §1.5.

### 4.6 Mixed and Neumann spectra (D21)

Let `Ω ⊆ ℝ^{n+1}` be a bounded Lipschitz domain and `Γ ⊆ frontier Ω` any boundary part. A
**mixed eigenvalue** of `−Δ` is a `λ` for which some nonzero `u ∈ H¹_Γ(Ω)` satisfies
`∫ ∇u · ∇v = λ ∫ u v` for every `v ∈ H¹_Γ(Ω)`; define it for the energy form `B` of §4.1 in
place of `∫ ∇u · ∇v` (`IsMixedEigenvalue` in `Suggested.lean`), parallel to the pinned
`TauCeti.PDE.IsDirichletEigenvalue`. For `Γ = frontier Ω` it is §4.4's Dirichlet eigenvalue
(`isMixedEigenvalue_frontier_iff`); for `Γ = ∅` it is the weak Neumann eigenvalue, the test
space `H¹(Ω)` imposing `∂_ν u = 0` as in §4.5. Connectedness of `Ω` is not assumed unless
stated.

The construction is the pinned abstract eigenbasis of a coercive form along a compact map,
`TauCeti.IsCoercive.exists_hilbertBasis_forall_apply_eq_smul_inner`
(`Analysis/InnerProductSpace/Variational/Spectrum.lean:550`), with `V = H¹_Γ(Ω)`,
`H = L²(Ω)`, `J` the value map and the form `∫ ∇u · ∇v + ∫ u v`, which is the `H¹` inner
product and so coercive with constant `1`. `J` is compact by §1.6's Rellich compactness and has
dense range because `C_c^∞(Ω) ⊆ H¹_Γ(Ω)` for `Γ ⊆ frontier Ω` (§1.8). The result is an
orthonormal basis of `L²(Ω)` of values of eigenfunctions with eigenvalues `κ = λ + 1 > 0` of the
shifted form, and the solution operator `(−Δ_Γ + 1)⁻¹` is compact, self-adjoint and positive.
The Dirichlet case is Brezis, Theorem 9.31, p. 311, and the proof carries over with `H¹_Γ(Ω)`.
Prove, on a nonempty bounded Lipschitz `Ω`:

- **Eigenbasis and enumeration.** With multiplicity, the mixed eigenvalues form a nondecreasing
  sequence `0 ≤ λ₁ ≤ λ₂ ≤ ⋯ → ∞` that exhausts them, each of finite multiplicity, with
  eigenfunctions forming an orthonormal basis of `L²(Ω)` (`exists_hilbertBasis_mixedEigenvalue`
  and `mixedEigenvalue_spectrum` in `Suggested.lean`, indexed from `0`, so the README's `λ₁` is
  `mixedEigenvalue mu Ω Γ 0`).
- **Min–max for every `k`.** `λ_k` is the least `C` for which some subspace of `H¹_Γ(Ω)`, whose
  values span a subspace of `L²(Ω)` of dimension at least `k`, satisfies `∫ |∇v|² ≤ C ∫ v²` on
  it (`mixedEigenvalue`, `isLeast_mixedEigenvalue`); in particular `λ₁` is the least Rayleigh
  quotient `∫ |∇u|² / ∫ u²` over nonzero `u ∈ H¹_Γ(Ω)`. Route: from the eigenbasis, by the
  expansion of `∫ |∇v|²` in it.
- **Positive `Γ`.** When `Ω` is connected and `μHE[n] Γ > 0`, `λ₁ > 0`, `λ₁` is the reciprocal of
  the squared optimal `p = 2` Poincaré–Friedrichs constant of §1.8, and `−Δ_Γ` has a compact
  self-adjoint inverse, as in §4.4.
- **The Neumann kernel.** For `Γ = ∅`, `0` is an eigenvalue and its eigenspace is the locally
  constant functions on `Ω` (`neumann_kernel_iff_isLocallyConstant`): `∫ |∇u|² = 0` forces
  `∇u = 0`, so `u` is constant on each component by the constancy input of §1.5. A bounded
  Lipschitz domain has finitely many components (`finite_connectedComponents_of_isLipschitzDomain`:
  every component has a frontier point, and the compact frontier is covered by finitely many
  charts, each shrunk by §1.6's chart restriction to a radius `r' ≤ r` with `(Lip γ) r' < h`, so
  that inside its cylinder `Ω` is the region above the graph, which is connected; each such chart
  meets only one component), so the multiplicity of `0` is the number of components;
  for connected `Ω`, `λ₁ = 0` is simple and `−Δ_∅` has no inverse.
- **The second Neumann eigenvalue.** For `Γ = ∅` and connected `Ω`, `λ₂` is the minimum of
  `∫ |∇u|² / ∫ u²` over nonzero `u ∈ H¹(Ω)` with `∫_Ω u = 0`
  (`isLeast_rayleigh_meanZero_mixedEigenvalue_one`), and the minimizers are exactly the
  eigenfunctions of `λ₂`: mean zero is orthogonality to the eigenspace of `λ₁ = 0`, the
  constants.
- **The realization.** Realize `−Δ_Γ` as a nonnegative self-adjoint `LinearPMap` on `L²(Ω)`
  whose graph is `{(u, f) | u ∈ H¹_Γ(Ω), ∀ v ∈ H¹_Γ(Ω), ∫ ∇u · ∇v = ∫ f v}`, with compact
  resolvent and spectrum `{λₖ}` (`exists_isSelfAdjoint_mixedLaplacian`, in Tau Ceti's
  `LinearPMap.HasCompactResolvent` and `LinearPMap.spectrum`). Build it as the operator of the
  form `Q` along `J`, for every symmetric form coercive after a shift by `c`: the inverse of the
  solution operator `S` of `Q + c⟪J·, J·⟫`, minus `c`, so that `−c` is a resolvent point with
  resolvent `−S`, and its graph does not depend on `c`; `−Δ_Γ` is the case `c = 1`. Give it the
  same interface as the Dirichlet realization of §4.4 (self-adjointness, compact resolvent,
  spectrum, eigenvectors as eigenvectors of `S`), so that the two boundary conditions share one
  interface.

- `Γ ⊆ Γ'` gives `λ_k(Γ) ≤ λ_k(Γ')` for every `k`, from min–max over the smaller space
  `H¹_{Γ'}(Ω) ⊆ H¹_Γ(Ω)`.
- Regularity of the eigenfunctions up to the boundary is not a target; see "Scope and
  ownership".

**Checks.**

- On `(0, 1)` with `Γ = ∅`: `λ = m²π²` with eigenfunctions `cos(mπx)`, `m ≥ 0`; the shifted form
  has eigenvalues `1 + m²π²`, so the resolvent `(−Δ_∅ + 1)⁻¹` has eigenvalues `1/(1 + m²π²)`,
  the first being `1` on the constants.
- On `(0, 1)` with `Γ = ∅`: `λ₂ = π²`, attained by `cos(πx)`, which has mean zero; the mean-zero
  `x − ½` has quotient `1/(1/12) = 12 > π²`, as the second-eigenvalue statement requires.
- On `(0, 1)` with `Γ = {0}`: `λ = (m + ½)²π²` with eigenfunctions `sin((m + ½)πx)`; `λ₁ = π²/4`
  lies between the Neumann value `0` and the Dirichlet value `π²`, as `Γ`-monotonicity requires.
- On the open unit square with `Γ = {0} × (0, 1)`: the eigenfunctions are
  `sin((m + ½)πx) cos(lπy)` with `λ = (m + ½)²π² + l²π²`, so `λ₁ = π²/4`, attained by
  `sin(πx/2)`, and `λ₂ = 5π²/4`, not `9π²/4`.
- On `(0, 1) ∪ (2, 3)` with `Γ = ∅`: `0` is an eigenvalue of multiplicity `2`, with eigenspace
  spanned by the indicators of the two intervals, as the Neumann kernel statement predicts;
  simplicity of `0` needs connectedness, and `λ₂ = 0` here, so the second-eigenvalue statement
  needs it too (the mean-zero `1_{(0,1)} − 1_{(2,3)}` has quotient `0`).

*Needs:* Tau Ceti `TauCeti.IsCoercive.exists_hilbertBasis_forall_apply_eq_smul_inner`,
`TauCeti.PDE.IsDirichletEigenvalue` and `LinearPMap.HasCompactResolvent`; §1.6 Rellich, §1.8's
`W^{1,p}_Γ` and Poincaré–Friedrichs, the constancy input of §1.5, Mathlib's `LinearPMap`
adjoint, and §4.4 for the Dirichlet comparison.

### Examples

The acceptance examples of this layer are the Gårding equality for `sin x` with `c = −2`; the
lifting example `x(1 − x)/2 + x`; the matrix witness `[[1,1],[0,0]]` for the adjoint kernel; the
resonant problem `−u'' − u = f` on `(0, π)`; the spectra of `(0, π)`, `∅` and the square; the
mixed problem `x − x²/2` and the Neumann compatibility condition on `(0, 1)`; and the mixed
spectrum `π²/4` of the square with one Dirichlet side.

### Dependencies

Layer 1 (§1.5, §1.6, §1.8); Mathlib's Lax–Milgram, Fredholm alternative and spectral theorem; Tau
Ceti's energy form, Dirichlet problem, Fredholm alternative and spectrum; OperatorTheory as
cited. Layer 5 is used only for the corollary on eigenfunction
smoothness.

## Layer 5: elliptic regularity

Two tracks whose hypotheses and outputs stay visible: divergence-form weak solutions
(§5.1–§5.4) and non-divergence-form strong and classical solutions (§5.5–§5.7). Every
estimate is interior, for a solution assumed to exist, quantitative in a local norm of the
solution, and stated in rescaling-compatible form. §5.4 and §5.5 are scalar by necessity:
De Giorgi–Nash–Moser fails for general systems with bounded measurable coefficients and
Krylov–Safonov uses the maximum principle. The other sections have systems analogues under
systems ellipticity, and their APIs do not preclude them.

### 5.1 Interior `H²` and `Hᵏ` estimates (E20)

Interior `H²` regularity for bounded `b, c` and `L²` forcing is pinned: for a constant principal
matrix as `TauCeti.PDE.UniformlyEllipticOn.exists_lowerOrder_eq_restrictL`, and for `a` with
`x ↦ a(x)` locally Lipschitz on `Ω`, in particular with entries Lipschitz on `Ω`, as
`TauCeti.PDE.UniformlyEllipticOn.exists_lowerOrder_eq_restrictL_of_locallyLipschitzOn`
(`Analysis/PDE/Regularity/Interior.lean:787`; Evans, §6.3.1, Theorem 1; Gilbarg–Trudinger,
Theorem 8.8). Prove what it does not give: for `a` with entries Lipschitz on `Ω` the
estimate `‖u‖_{H²(V)} ≤ C(‖f‖_{L²(Ω)} + ‖u‖_{L²(Ω)})`, `C` depending on `n, λ, Λ`, `‖∇a‖_∞`,
`‖b‖_∞`, `‖c‖_∞` and `dist(V, ∂Ω)` in the dimensionless combinations of the Conventions. More
generally `a ∈ W^{k,∞}`, `b, c ∈ W^{k−1,∞}` and `f ∈ H^{k−1}` give `u ∈ H^{k+1}_loc` with the
corresponding estimate (Evans, §6.3.1, Theorem 2), and smooth coefficients and data give
`u ∈ C^∞(Ω)` (Theorem 3). State the global versions separately: for `Ω` of class `C^{k+2}` and
`u ∈ H¹₀`, `u ∈ H^{k+2}(Ω)` with the global estimate (Evans, §6.3.2, Theorems 4 and 5). A
divergence datum `F ∈ L²` only puts the right-hand side in `H⁻¹` and gives no `H²`.

- The `H²_loc` conclusion is independent of the sign of `c` and of any smallness of `b`.
- The estimate scales: on `B(x₀,r)` the constant carries `r‖∇a‖_∞`, `r‖b‖_∞`, `r²‖c‖_∞` and
  the norms `r^{−2}‖u‖_{L²}`, `‖f‖_{L²}` appropriately.

**Checks.**

- `−u'' = f` on `(0,1)` with `f = 1_{(0,1/2)}`: `u'' ∈ L²` so `u ∈ H²`, and `u''` jumps, so
  `u ∉ H³`; the `Hᵏ` bootstrap needs `f ∈ H^{k−1}` and stops exactly at `k = 2` here.
- `−(a u')' = 0` on `(−1, 1)` with `a = 1 + 1_{x>0}`: `u' = C/a` jumps at `0`, so `u ∈ H¹ ∖ H²`:
  Lipschitz coefficients are needed, and bounded measurable ones give only §5.4's Hölder
  conclusion.
- `F = 1_{(0,1/2)}` as divergence datum, `−u'' = F'`: `u' = −F + const`, so `u ∈ H¹ ∖ H²`,
  as the remark on divergence data predicts.
- Constant coefficients on a ball with `f ∈ C_c^∞`: the pinned theorem and the variable one
  agree, and `u` is smooth inside by the bootstrap.

*Needs:* for the interior `H²` estimate: Tau Ceti
`TauCeti.PDE.UniformlyEllipticOn.exists_lowerOrder_eq_restrictL_of_locallyLipschitzOn` and
`TauCeti.PDE.UniformlyEllipticOn.exists_lowerOrder_eq_restrictL` (with its whole-space form
`TauCeti.PDE.UniformlyEllipticOn.exists_lowerOrder_eq` as the model), `TauCeti.Wkp`, the pinned
difference-quotient criterion
`TauCeti.exists_norm_le_hasWeakLineDerivOn_of_frequently_eLpNorm_inv_mul_sub_le` and the pinned
local Rellich theorem `TauCeti.W1p.isCompactOperator_value_restrictL`; for the `Hᵏ` bootstrap:
the `H²` estimate applied to difference quotients of the equation; for the global versions
only: §1.6 boundary charts and §1.2 density.

### 5.2 Gradient `W^{1,p}` estimates (E21)

For `−div(a∇u) = div F` with inverse-coercive bounded measurable coefficients prove Meyers'
higher integrability: an `H¹_loc` weak solution with `F ∈ L^p_loc` lies in `W^{1,p}_loc` for
`2 < p < 2 + ε(n, Λ/λ)`, with the estimate on balls
`(⨍_{B_r} |∇u|^p)^{1/p} ≤ C((⨍_{B_{2r}} |∇u|²)^{1/2} + (⨍_{B_{2r}} |F|^p)^{1/p})`, by
Caccioppoli (pinned `TauCeti.PDE.UniformlyEllipticOn.setIntegral_sq_mul_norm_gradient_sq_le`), the
Sobolev–Poincaré inequality of §1.5 and Gehring's lemma of §2.4 (Meyers, *Ann. Scuola Norm.
Sup. Pisa* 17 (1963), Theorem 2, p. 200; Giaquinta–Martinazzi, Theorem 6.38 route). State the
lower range `2 − ε < p < 2` separately as `W^{1,p}` well-posedness of the Dirichlet problem with
`‖∇u‖_p ≤ C‖F‖_p` on a bounded domain on which the Laplace Dirichlet problem is solvable in
`W^{1,q}` (Meyers, Theorem 1, p. 198), in particular on a bounded `C¹` domain, not as
self-improvement of an `H¹` solution. Expose how both ranges degenerate with the ellipticity
ratio and include
Meyers' planar example (Meyers, §5, p. 204) showing that for bounded measurable coefficients no
estimate holds for all `p`. For `a ∈ VMO` and `F ∈ Lᵖ` obtain the full interior range
`1 < p < ∞` by §2.4's commutator theorem (Di Fazio, *Boll. Un. Mat. Ital.* 10-A (1996),
Theorem 2.1; Auscher–Qafsaoui, *Boll. Un. Mat. Ital.* 5-B (2002), Theorem 1.1), carrying the VMO
modulus and the small radius `r₀` explicitly; in every dimension `n ≥ 1` the whole-space
statement with a zero-order shift, `‖u‖_{W^{1,p}(ℝⁿ)} ≤ C(‖F‖_p + ‖g‖_p)` for the unique solution
of `−div(a∇u) + λu = div F + g` with `λ ≥ λ₀(n, p, λ, Λ, η)` and `a` bounded measurable, not
necessarily symmetric, in VMO, is Krylov, *Comm. Partial Differential Equations* 32 (2007),
Theorem 2.8, and localizing it gives the interior estimate with no restriction on `n`. State the
global Dirichlet estimate separately: the full range needs a `C¹` boundary, or a small-BMO
coefficient field on a Reifenberg-flat domain.

- The Meyers exponent `ε(n, Λ/λ)` tends to `0` as `Λ/λ → ∞` and is explicit through Gehring's
  constant.
- The VMO estimate's constant depends on `n, p, λ, Λ`, the VMO modulus of `a` and `r₀`, and
  on nothing else.

**Checks.**

- Meyers' planar example (Meyers, §5, p. 204): a coefficient field on `ℝ²` with ellipticity
  ratio `1/μ²`, `0 < μ < 1`, for which `u = |x|^{μ−1}x₁` solves `div(a∇u) = 0`; `|∇u| ≈ |x|^{μ−1}`
  lies in `Lᵖ` near `0` exactly for `p(1 − μ) < 2`, so the admissible range `p < 2/(1 − μ)`
  shrinks to `p = 2` as `μ → 0`, that is as the ratio tends to infinity.
- `a = I`: the solution operator `F ↦ ∇u` of `−Δu = div F` on `ℝⁿ` is the matrix of Riesz
  transforms `(R_iR_j)`, bounded on every `Lᵖ`, `1 < p < ∞`, by §2.3; the full range at the
  identity coefficient is the Calderón–Zygmund theorem, consistent with `I ∈ VMO`.
- `F = 0`: Meyers gives `∇u ∈ L^{2+ε}_loc` for every weak solution of the homogeneous
  equation with bounded measurable coefficients, and the example above shows `ε` cannot be
  uniform in the ratio.
- A global claim on a domain with a reentrant corner: `u = r^{1/2} sin(θ/2)` on the slit disk is
  harmonic with `∇u ∉ Lᵖ` for `p ≥ 4`, so the global full-range estimate needs the boundary
  hypothesis.

*Needs:* for Meyers' higher integrability: Tau Ceti
`TauCeti.PDE.UniformlyEllipticOn.setIntegral_sq_mul_norm_gradient_sq_le`, §1.5 Sobolev–Poincaré
and §2.4 Gehring; for the lower range: §4.2 and duality; for the VMO range: §2.3
Calderón–Zygmund and §2.4's commutator theorem.

### 5.3 Divergence-form Schauder estimates (E22)

For `−div(a∇u) = f + div F` with `a, F ∈ C^{0,α}` and `f ∈ L^q`, `q > n`, prove the interior
`C^{1,β}` estimate with `β = min(α, 1 − n/q)` (Gilbarg–Trudinger, Theorem 8.32 for the
estimate with a bounded scalar datum, whose right-hand side carries `sup|f|` and whose exponent
is `α`; Giaquinta–Martinazzi, Chapter 5, the Schauder estimates for divergence-form equations
with Hölder continuous coefficients, for the `L^q` datum with the Morrey gain `1 − n/q`;
Gilbarg–Trudinger, Theorem 8.34 for solvability): on `B(x₀, r)` with `B(x₀, 2r) ⊆ Ω`,

    r^{1+β}[∇u]_{β; B_r} + r‖∇u‖_{∞; B_r} ≤ C(‖u‖_{∞; B_{2r}} + r^{2−n/q}‖f‖_{L^q(B_{2r})} + r^{1+α}[F]_{α; B_{2r}} + r‖F‖_{∞; B_{2r}})

with `C` depending on `n, α, q, λ, Λ` and `r^α[a]_α`, by
Campanato's excess-decay method with §1.7's characterization. Insufficient integrability of
`f` removes the conclusion rather than lowering the exponent; Morrey-space data give the
alternative formulation. State the precise local estimate before global solvability, whose
boundary version needs `C^{1,α}` boundary and boundary data. A `C^{2,α}` conclusion needs one
more derivative of the coefficients or belongs to the non-divergence track.

- The estimate is invariant under `a ↦ a/λ` and scales correctly under dilation.
- The `C^{1,β}` solution of the Dirichlet problem on a `C^{1,α}` domain with `C^{1,α}` boundary
  data exists and is unique for `c ≥ 0`.

**Checks.**

- `−(a u')' = 0` on `(−1,1)` with `a = 1 + |x|^α`: `u' = C/a` is `C^{0,α}` and not `C^{0,β}` for
  `β > α`, so `u ∈ C^{1,α}` exactly, matching `β = min(α, ·)`.
- `f = |x|^{−γ}` on the unit ball of `ℝⁿ` with `0 < γ < n/q < 1`: `f ∈ L^q`, and the radial
  solution `u = −|x|^{2−γ}/((2 − γ)(n − γ))` of `−Δu = f` has `|∇u| ≈ |x|^{1−γ}`, Hölder of
  exponent exactly `1 − γ`; as `γ ↑ n/q` this exponent decreases to `1 − n/q`, so the second
  term of the minimum is sharp.
- `q = n` is excluded: `f = |x|^{−1}` on the unit ball of `ℝⁿ`, `n ≥ 2`, lies in `L^{n−δ}` for
  every `δ > 0` and not in `Lⁿ`, and the radial solution `u = −|x|/(n − 1)` has the
  discontinuous gradient `−x/((n − 1)|x|)`, so `u ∉ C¹`: the conclusion is lost, not weakened.
- `F = x₁ e₁` on the unit ball: `div F = 1`, so the datum can be placed in either slot, and
  the estimate's two terms are consistent on the solution `u = (1 − |x|²)/(2n)` of `−Δu = 1`.

*Needs:* §1.7 Campanato; §5.1 for the constant-coefficient comparison; §3.4 potentials.

### 5.4 De Giorgi–Nash–Moser (E23)

Local boundedness, Hölder continuity and the Harnack inequality for weak solutions of
`−div(a∇u) = 0` with inverse-coercive, bounded measurable, not necessarily symmetric
coefficients, in every dimension `n ≥ 1`. The Hölder theorem under the pinned
operator-bound predicate, with `L²` norm and thickening radius, is the pinned
`TauCeti.PDE.exists_holderOnWith_preciseRepresentative`, in every dimension `n ≥ 1`, and so
are its two inputs under that predicate: De Giorgi's local boundedness, `|u| ≤ D R^{−n/2}‖u‖_{L²(B(x₀,R))}`
almost everywhere on `B(x₀, R/2)` for a weak solution and `B(x₀, R) ⊆ Ω`, `D = D(λ, Λ, n)`
(`TauCeti.PDE.exists_ae_abs_value_le_mul_rpow_mul_sqrt_setIntegral`, from the energy
recursion between truncation levels and the one-sided bound above a level), and the interior
oscillation estimate, that on `B(x₀, r)`, `r ≤ R/2`, `u` takes values almost everywhere in an
interval of length `C(r/R)^α R^{−n/2}‖u‖_{L²(B(x₀,R))}` with `0 < α ≤ 1`
(`TauCeti.PDE.exists_ae_value_mem_Icc_add_mul_rpow_mul_rpow_mul_sqrt_setIntegral`, built from
the reduction of the supremum, the oscillation-decay dichotomy and the power law along
`B(x₀, R/4^j)`, with De Giorgi's level-set decay, the isoperimetric inequality on balls and the
Caccioppoli inequality for truncations as ingredients). Prove the ball statement
(Gilbarg–Trudinger, Theorem 8.22;
De Giorgi, Nash, Moser): there are `α ∈ (0, 1]` and `C > 0` depending only on `n` and the ratio
`Λ/λ` such that every weak solution `u ∈ H¹(B(x₀, 2r))` has a representative that is
`α`-Hölder on `B(x₀, r)` with constant `C r^{−α} · r^{−n/2}‖u‖_{L²(B(x₀,2r))}`. The four
features are all required: the estimate is quantitative in `u` (`u ↦ Mu` scales it), the
exponent is a `ℝ≥0` in `(0, 1]`, the conclusion is about a representative, and the estimate is
on a ball with its scaling factor. A version on a compact `K ⊆ Ω` with a constant depending
only on `n, Λ/λ` and not on `dist(K, ∂Ω)` is false: for the Laplacian on `B_r` with
`K = B̄_{r/2}` and `u = x₁`, the Hölder seminorm is of order `r^{1−α}` while `‖u‖_{L²(B_r)}` is of
order `r^{1+n/2}`, so no `r`-free constant survives as `r → 0`; derive the compact-subset
corollary from the ball estimate with its explicit distance dependence. Then prove the
inhomogeneous estimate for `−div(a∇u) = f + div F` with scalar `f ∈ L^q`, `q > n/2`, and
`F ∈ L^s`, `s > n`, with the Hölder exponent restricted by the Morrey gains `2 − n/q` and
`1 − n/s`; no arbitrary `L²` forcing is substituted for these. Then treat `b` and `c`, entering
through `r‖b‖_∞` and `r²‖c‖_∞`, with the sign hypothesis for Harnack (Gilbarg–Trudinger,
Theorem 8.24). Prove the weak Harnack inequality and the Harnack inequality for nonnegative
weak solutions (Gilbarg–Trudinger, Theorems 8.18 and 8.20): for `u ∈ H¹(B(x₀, 4r))`, `u ≥ 0`
almost everywhere, a weak solution of the homogeneous equation,
`u(x) ≤ C(n, Λ/λ) u(y)` for almost every `x, y ∈ B(x₀, r)`, that is
`ess sup_{B(x₀,r)} u ≤ C ess inf_{B(x₀,r)} u`, stated pairwise so that no junk value of a real
essential supremum enters; these give the
strong maximum principle of §3.2 for weak solutions (Theorem 8.19).

*In Tau Ceti:* `TauCeti.PDE.exists_holderOnWith_preciseRepresentative_of_isUniformlyEllipticAE` (the ball statement, for the precise representative), `TauCeti.PDE.exists_ae_setAverage_rpow_rpow_inv_le_mul_value_of_isUniformlyEllipticAE` (the weak Harnack inequality for nonnegative supersolutions, for every `s > 0` with `(n − 2)s < n`, on `B(x₀, r)` when `B(x₀, 8√n r) ⊆ Ω`) and `TauCeti.PDE.exists_ae_ae_value_le_mul_value_of_isUniformlyEllipticAE` (the Harnack inequality), in every dimension `n ≥ 1`.

Their proofs apply the corresponding operator-bound theorems, with constants `1` and a bound for
`Λ/λ`, to `a/λ` changed on a null set (§4.1's adapter); Moser's iteration, as in the Armstrong–Kempe
formalization (arXiv:2604.05984, `holder_Moser` in `DeGiorgi/Holder/PublicEstimate.lean`), and,
for `n = 1, 2`, the one-dimensional absolutely continuous flux argument of §1.1 and the
two-dimensional iteration with the finite-`q` critical Sobolev–Poincaré inequality of §1.4–§1.5
are alternative routes.

- The exponent `α` depends only on `n` and `Λ/λ` and tends to `0` as `Λ/λ → ∞`.
- The Harnack constant depends only on `n` and `Λ/λ` on balls of fixed ratio.
- Weak solutions of the homogeneous equation are locally bounded with
  `sup_{B_r} |u| ≤ C r^{−n/2}‖u‖_{L²(B_{2r})}`, and weak subsolutions satisfy the one-sided form
  above a level `k` with `(u − k)⁺`, in every dimension `n ≥ 1`: pinned under the operator-bound
  predicate as `|u| ≤ D R^{−n/2}‖u‖_{L²(B(x₀,R))}` and
  `u ≤ k + D R^{−n/2}‖(u − k)⁺‖_{L²(B(x₀,R))}` almost everywhere on `B(x₀, R/2)`
  (`TauCeti.PDE.exists_ae_abs_value_le_mul_rpow_mul_sqrt_setIntegral`,
  `TauCeti.PDE.exists_ae_value_le_add_mul_rpow_mul_sqrt_setIntegral`), and under the
  inverse-coercive predicate, with `D` depending on a bound for `Λ/λ`
  (`TauCeti.PDE.exists_ae_abs_value_le_mul_rpow_mul_sqrt_setIntegral_of_isUniformlyEllipticAE`,
  `TauCeti.PDE.exists_ae_value_le_add_mul_rpow_mul_sqrt_setIntegral_of_isUniformlyEllipticAE`).

**Checks.**

- `u = x₁` on `B_r`, Laplacian: `[u]_{α; B_{r/2}} = (r)^{1−α}` up to a dimensional constant and
  `r^{−α} r^{−n/2}‖u‖_{L²(B_r)} = r^{−α} r^{−n/2} c r^{1+n/2} = c r^{1−α}`, so the ball estimate is
  scale-consistent, and a constant without the `r^{−α−n/2}` factor fails as `r → 0` or `r → ∞`.
- `n = 1`: every weak solution of `−(au')' = 0` with `a ∈ L^∞`, `a ≥ λ` has `u' = C/a` and is
  Lipschitz, so `α = 1`; the general theorem's `α < 1` is not sharp there, and the
  one-dimensional producer gives the better exponent.
- The half-disk field `a = e_r ⊗ e_r + s² e_θ ⊗ e_θ` of §3.2 with `0 < s < 1`: the same
  computation gives `div(a∇u) = 0` for `u = r^s sin θ`, which lies in `H¹` of the disk since
  `∫ r^{2(s−1)} r dr < ∞`, is `s`-Hölder at the origin and no better; the constants are
  `λ = s²`, `Λ = 1`, so `α(2, Λ/λ) ≤ (λ/Λ)^{1/2}`: the exponent genuinely degenerates with the
  ratio.
- Non-symmetric witnesses on the unit disk: for the constant field `a = [[1, −k],[k, 1]]` the
  equation `div(a∇u) = 0` is `Δu = 0`, since a constant antisymmetric part is divergence-free,
  and the theorem's conclusion with ratio `1 + k²` is weaker than the truth; for the variable
  field `a = I + x₁J` of §4.1 the equation is `Δu − ∂₂u = 0` (for example `u = exp(x₂)`), a
  drifted equation with a different solution set. In both cases the constants are calibrated
  against the inverse-coercive pair `(1, 1 + k²)` or `(1, 2)`, not the operator bound.

*Needs:* for the Hölder estimate: Tau Ceti `TauCeti.PDE.exists_holderOnWith_preciseRepresentative`
(the operator-bound model, in every dimension `n ≥ 1`),
`TauCeti.PDE.exists_ae_abs_value_le_mul_rpow_mul_sqrt_setIntegral`,
`TauCeti.PDE.exists_ae_value_mem_Icc_add_mul_rpow_mul_rpow_mul_sqrt_setIntegral`,
`TauCeti.PDE.UniformlyEllipticOn.setIntegral_sq_mul_max_sub_sq_le`,
`TauCeti.PDE.exists_setIntegral_ball_norm_gradient_posPartAbove_sq_le`,
`TauCeti.PDE.UniformlyEllipticOn.setIntegral_sq_mul_norm_gradient_sq_le`, the truncation
`TauCeti.W1p.posPartAbove`, §1.5 Sobolev–Poincaré on balls, §4.1's adapter between the
ellipticity predicates, and for the alternative routes in `n = 1, 2` §1.1 and §1.4; for the inhomogeneous and lower-order
versions: the same and §1.4's embeddings for the Morrey gains; for the weak Harnack and Harnack
inequalities: Caccioppoli, the local boundedness estimate above, §1.5 and the John–Nirenberg
inequality of §2.4 for the `log u` step.

### 5.5 Aleksandrov–Bakelman–Pucci and Krylov–Safonov (E24)

Combine §3.2's Aleksandrov–Bakelman–Pucci estimate with the barrier and measure estimate and
the Krylov–Safonov covering lemma to prove the weak Harnack inequality, the Harnack inequality
and the interior Hölder estimate for scalar `W^{2,n}_loc` strong solutions of `−aⁱʲ∂ᵢⱼu = f`
with bounded measurable uniformly elliptic coefficients and `f ∈ Lⁿ_loc`
(`exists_holderOnWith_of_isStrongSolution_ball` in `Suggested.lean`; Gilbarg–Trudinger,
Theorems 9.20 and 9.22, Corollary 9.24): with `α, C` depending only on `n` and `Λ/λ`, on
`B(x₀, r)` the solution has a representative `α`-Hölder with constant
`C r^{−α}(sup_{B_{2r}} |u| + r‖f‖_{Lⁿ(B_{2r})}/λ)`, and a nonnegative strong solution on
`B(x₀, 2r)` satisfies the Harnack inequality `u(x) ≤ C(u(y) + r‖f‖_{Lⁿ(B(x₀,2r))}/λ)` for almost
every `x, y ∈ B(x₀, r)` (`harnack_of_isStrongSolution_ball` in `Suggested.lean`; Corollary 9.25
with no lower-order terms). This regularity does not by itself produce `W^{2,p}` or `C^{1,α}`
estimates. Viscosity solutions are outside the roadmap.

- The constants depend on `n, Λ/λ` only; no continuity of `a` enters.
- Strong solutions in `W^{2,n}` are continuous (§1.4 embeddings after one Sobolev step), so the
  supremum in the estimate is finite.

**Checks.**

- `n = 1`: a `W^{2,1}` strong solution of `−a u'' = f` with `a ≥ λ` has `u'' = −f/a ∈ L¹`, so
  `|u'(x) − u'(y)| ≤ ‖f‖_{L¹}/λ` and `u` is Lipschitz: `α = 1`, and the oscillation of `u'` is
  controlled by the estimate's term `r‖f‖_{L¹}/λ` at `n = 1`.
- `a = I`, `f = 0`: harmonic functions, where the estimate reproduces the interior derivative
  bound of §3.1 with `α = 1`; the theorem's `α < 1` is weaker, as it must be for measurable
  coefficients.
- With `a = 1 + 1_{x > 0}` and `f = 1` on `(−1, 1)`, the strong solution has `u'' = −1/a`, which
  jumps at `0`, so `u ∈ C^{1,1} ∖ C²`: no `C²` or higher `W^{2,p}` conclusion follows from
  measurable coefficients, and the Hölder conclusion is the right strength.
- The estimate is quantitative in `sup|u|`: `u ↦ Mu` scales both sides.

*Needs:* for the weak Harnack inequality: §3.2 Aleksandrov–Bakelman–Pucci, the Krylov–Safonov
covering lemma on cubes and Tau Ceti `TauCeti.Wkp`; for the Harnack inequality and the Hölder
estimate: the weak Harnack inequality and the local maximum principle, Gilbarg–Trudinger
Theorem 9.20; for the continuity of `W^{2,n}` solutions: §1.4 embeddings.

### 5.6 Non-divergence Schauder estimates (E25)

For `a, f ∈ C^{0,α}` prove the interior `C^{2,α}` estimate in scaled form
(`holderOnWith_iteratedFDeriv_two_of_schauder` in `Suggested.lean`; Gilbarg–Trudinger,
Theorem 6.2): with `C` depending only on `n, α, λ, Λ` and a bound `M ≥ r^α[a]_{α; B_{2r}}`, every
`C²` solution of `−aⁱʲ∂ᵢⱼu = f` on `B(x₀, 2r)` with `|u| ≤ M_u`, `|f| ≤ M_f` and `[f]_α ≤ K_f`
there has `[D²u]_{α; B_r} ≤ C(r^{−2−α}M_u + r^{−α}M_f + K_f)`, by freezing the coefficients and
the constant-coefficient estimate from §3.4's Newtonian potential (Gilbarg–Trudinger,
Theorem 4.6). Then prove global classical solvability of the Dirichlet problem on `C^{2,α}`
domains with `C^{2,α}` boundary data and `c ≤ 0` (Gilbarg–Trudinger, Theorem 6.14) by the
method of continuity from the Laplacian, with the global estimate (Theorem 6.6). Expose the
dependence on `λ, Λ, α`, the dimension, the geometry and the rescaled coefficient seminorm.

- The interior estimate scales: `u ↦ u(x₀ + r·)` multiplies `[D²u]_α` by `r^{2+α}`, `M_f` by
  `r²` and `K_f` by `r^{2+α}`, leaving the inequality invariant.
- Lower-order terms `b ∈ C^{0,α}`, `c ∈ C^{0,α}` enter through `r‖b‖`, `r²‖c‖` and the
  corresponding seminorms.

**Checks.**

- `−u'' = f` on `(−2, 2)` with `f = |x|^α`: `u'' = −|x|^α` is exactly `C^{0,α}` and not better,
  so the `C^{2,α}` conclusion is sharp in `α`.
- `α > 0` is load-bearing: on `ℝ²` the function `u = (x₁² − x₂²)(−log|x|)^{1/2}` near `0` has
  `Δu = −2(x₁² − x₂²)(−log|x|)^{−1/2}/|x|² − (x₁² − x₂²)(−log|x|)^{−3/2}/(4|x|²)`, which is
  continuous and tends to `0`, while `∂₁₁u = 2(−log|x|)^{1/2} + …` is unbounded; so continuous
  data do not give `C²` solutions (Gilbarg–Trudinger, Problem 4.9).
- The frozen-coefficient step: for constant `a₀` the linear change of variables
  `x ↦ a₀^{−1/2}x` reduces `aⁱʲ₀∂ᵢⱼ` to `Δ` with `[D²u]_α` changing by a factor depending only on
  `λ, Λ`, consistent with the constant's dependence.
- `u = x₁²` with `a = I`: `f = −2`, `M_u = 4r²` on `B_{2r}`, `M_f = 2`, `K_f = 0`, and
  `[D²u]_α = 0 ≤ C(r^{−2−α} · 4r² + 2 r^{−α})`, consistent and non-vacuous.

*Needs:* §1.7 Hölder spaces; §3.4 Newtonian potential; §3.2 maximum principle for
uniqueness; §1.6 for `C^{2,α}` domains.

### 5.7 Non-divergence Calderón–Zygmund estimates (E26)

First prove the constant-coefficient interior `W^{2,p}` estimate for `Δu = f`, `1 < p < ∞`:
second derivatives are Riesz-transform compositions `R_iR_j f` of the datum through §3.4's
Newtonian potential, bounded by §2.3 (Gilbarg–Trudinger, Theorem 9.9). Then use §2.4's
commutator theorem for `−aⁱʲ∂ᵢⱼu = f` with `a` symmetric, bounded, uniformly elliptic and in
VMO, obtaining the interior `W^{2,p}` estimate
`‖D²u‖_{L^p(B_r)} ≤ C(‖f‖_{L^p(B_{2r})} + r^{−2}‖u‖_{L^p(B_{2r})})` for `1 < p < ∞` and every
`n ≥ 1`, carrying the VMO modulus and the small radius `r₀`. Its sources carry a dimension
hypothesis that the statement here does not: the representation-formula proof is
Chiarenza–Frasca–Longo (*Ricerche Mat.* 40 (1991), Theorem 4.2) for `n ≥ 3`, where the
fundamental solution of the frozen operator is a power; for every `n ≥ 1` the whole-space
estimate `λ‖u‖_p + ‖u‖_{W^{2,p}(ℝⁿ)} ≤ C‖(−aⁱʲ∂ᵢⱼ + λ)u‖_p` for `λ ≥ λ₀(n, p, λ, Λ, η)` and `a`
bounded measurable in VMO, not necessarily symmetric, is Krylov (*Comm. Partial Differential
Equations* 32 (2007), Theorem 2.6), and the interior estimate follows from it by a cutoff.
State the global Dirichlet theorem on bounded `C^{1,1}` domains in every dimension `n ≥ 1`: for
`a` bounded, uniformly elliptic and in VMO, not necessarily symmetric, and `1 < p < ∞`, the
problem `−aⁱʲ∂ᵢⱼu = f`, `u ∈ W^{2,p}(Ω) ∩ W^{1,p}_0(Ω)`, has a unique solution for every
`f ∈ Lᵖ(Ω)` with `‖u‖_{W^{2,p}(Ω)} ≤ C(n, p, Λ/λ, Ω, η)‖f‖_{Lᵖ(Ω)}` (Chiarenza–Frasca–Longo,
*Trans. Amer. Math. Soc.* 336 (1993), Theorem 4.4, whose assumption (A) fixes `n ≥ 3` and `a`
symmetric). Symmetry is no restriction, since only `(a + aᵀ)/2` enters, with the same `λ, Λ`
(Conventions) and a VMO modulus no larger than that of `a`. Krylov's estimate holds on all of
`ℝⁿ` and gives no boundary estimate, so the dimensions below `3` have their own routes: for
`n = 1` the problem on an interval is
`u'' = −f/a` with `1/a ∈ L^∞`, solved by two integrations with the boundary values fixing the
constants, so the estimate holds for every bounded measurable `a ≥ λ` with no VMO hypothesis;
for `n = 2` and continuous `a` the theorem is Gilbarg–Trudinger, Theorem 9.15, whose proof
holds in every dimension `n ≥ 2`; for `n = 2` and VMO `a` prove it by the
Chiarenza–Frasca–Longo route with the pinned planar logarithmic kernel
`TauCeti.planarNewtonianKernel` in place of the power kernel, whose second derivatives are the
same homogeneous kernels of degree `−2`, so that §2.3 and §2.4 apply unchanged, with the
boundary representation formula on the half-plane by reflection. For `p = 2` and Lipschitz
coefficients the interior estimate is §5.1's; for continuous coefficients the VMO modulus is
the modulus of continuity.

- The `L^p` estimate for `Δ` fails at `p = 1` and `p = ∞`, matching §2.3's endpoints.
- `W^{2,p}` solutions for `p > n/2` are continuous and for `p > n` are `C^{1,1−n/p}`, by §1.4.

**Checks.**

- `Δu = f` on `ℝ²` with `f = 1_{B}`: `u ∈ W^{2,p}_loc` for every `p < ∞`, and in fact
  `D²u ∈ L^∞_loc`, but `u` is not `C²` across the circle, where `D²u` jumps. So `1_B` does not
  witness failure of the `p = ∞` endpoint. The indicator of the right-angled sector
  `S = {|x₂| < x₁}` does: no solution of `Δu = 1_S` has a Lipschitz gradient near the vertex.
- `a = I`: the commutator term vanishes and the VMO estimate reduces to the
  constant-coefficient one with `r₀` arbitrary.
- The Riesz transform identity `∂ᵢ∂ⱼ(Φ * f) = R_iR_j f` for `f ∈ C_c^∞`: the multiplier of the
  left side is `(2πiξ_i)(2πiξ_j)/(4π²|ξ|²) = −ξ_iξ_j/|ξ|²`, that of `R_iR_j` is
  `(−iξ_i/|ξ|)(−iξ_j/|ξ|) = −ξ_iξ_j/|ξ|²`. On `ℝ`, `R₁ = H` and `H² = −I`, so `∂²(Φ * f) = −f`,
  matching `Φ = −|x|/2` with `−Φ'' = δ`; a sign error in either convention breaks this.
- The VMO hypothesis is load-bearing exactly in dimension `n ≥ 2`: with `0 < γ < 1` and
  `b = (n + γ − 2)/(1 − γ) > 0`, the field `a = I + b x̂ ⊗ x̂` (`x̂ = x/|x|`) is bounded and
  uniformly elliptic with eigenvalues `1` and `1 + b`, discontinuous at `0` and not in VMO, and
  `u = |x|^γ` satisfies `aⁱʲ∂ᵢⱼu = γ|x|^{γ−2}((n + γ − 2) + b(γ − 1)) = 0` away from `0` (from
  `∂ᵢⱼ|x|^γ = γ|x|^{γ−2}(δᵢⱼ + (γ − 2)x̂ᵢx̂ⱼ)`), while `D²u ≈ |x|^{γ−2}` lies in `Lᵖ_loc` exactly
  for `p < n/(2 − γ)`, and `n/(2 − γ) < n`: `u` is a `W^{2,p}_loc` solution of the homogeneous
  equation for every `p < n/(2 − γ)` and not a `W^{2,n}_loc` strong solution, so no `W^{2,p}`
  regularity theorem for `p ≥ n/(2 − γ)` (a `W^{2,p₀}_loc` solution with `f ∈ Lᵖ_loc` lies in
  `W^{2,p}_loc`) survives without VMO. The a priori estimate itself is not refuted by this
  witness: on the smooth approximants `u_ε = (|x|² + ε²)^{γ/2}` the same identity gives
  `aⁱʲ∂ᵢⱼu_ε = γ(n + b)ε²(|x|² + ε²)^{γ/2−2}`, and for `p > n/(2 − γ)` both
  `‖D²u_ε‖_{Lᵖ(B_r)}` and `‖aⁱʲ∂ᵢⱼu_ε‖_{Lᵖ(B_r)}` scale like `ε^{γ−2+n/p}` as `ε ↓ 0`, so the two
  sides of the estimate degenerate together. In `n = 1` the formula gives `b = −1`, a
  degenerate field, consistent with the one-dimensional estimate holding for every bounded
  measurable `a ≥ λ`.
- `n = 1` and `p = 2` on `(0, 1)` with `a = 1 + 1_{x>1/2}`, `f = 1`, zero boundary values:
  `u'' = −1/a` is `−1` on `(0, 1/2)` and `−1/2` on `(1/2, 1)`, so `‖u''‖₂² = 1/2 + 1/8 = 5/8` and
  the global estimate holds with `C = (5/8)^{1/2} ≤ 1/λ = 1`, although `a ∉ VMO`.

*Needs:* for the constant-coefficient estimate: §2.3 Calderón–Zygmund and §3.4 Newtonian
potential; for the interior VMO estimate: §2.4 commutators and, for the whole-space input in
every dimension, nothing beyond §2.3 and §2.4; for the global theorems: §1.6 `C^{1,1}` domains
and boundary charts, §3.2's Aleksandrov–Bakelman–Pucci estimate for uniqueness, the pinned
`TauCeti.planarNewtonianKernel` at `n = 2`, and §5.1 at `p = 2`.

### Examples

The acceptance examples of this layer are the one-dimensional jump examples for `H²`, `W^{1,p}`
and `W^{2,p}`; Meyers' planar example; the scaling witness `u = x₁` for De Giorgi–Nash–Moser;
the half-disk example's exponent dependence; and the `|x|^α` data for the Schauder exponent.
The two tracks meet at the Laplacian: for smooth `f` the weak solution of §4.2 is smooth by
§5.1, its second derivatives are Riesz transforms by §5.7 and its `C^{2,α}` norm is controlled
by §5.6, each with its own solution concept.

### Dependencies

Layers 1–4 in full; Mathlib's Riesz transforms through §2.3 only. No later layer is used.

## Layer 6: parabolic and evolution equations

The identifiers F24 (Bochner spaces and the Gelfand triple), F25 (Galerkin existence), F26
(heat realization) and F27.1–F27.6 (the classical whole-space Schauder programme) label the
sections below; E24–E26 are the non-divergence elliptic sections of Layer 5.

### 6.1 Bochner spaces and the Gelfand triple (F24)

Define `L²(0,T;V)` and `H¹(0,T;V*)` for a Gelfand triple `V ↪ H ↪ V*` of separable Hilbert
spaces with dense continuous inclusion, as Mathlib `Lp` spaces of Bochner-measurable functions
on `(0,T)` with the weak time derivative of §1.1 taken in `V*`. Prove the embedding
`L²(0,T;V) ∩ H¹(0,T;V*) ↪ C([0,T];H)` with the integration-by-parts identity
`‖u(t)‖²_H − ‖u(s)‖²_H = 2∫_s^t ⟨u'(τ), u(τ)⟩` (Evans, §5.9.2, Theorem 3), the Lions–Magenes
lemma, so that initial traces `u(0) ∈ H` make sense.

- The embedding is continuous with norm depending on `T` and the triple's constants.
- `H¹(0,T;V*)` elements have absolutely continuous representatives into `V*` with the
  fundamental theorem of calculus of §1.1 in Bochner form.
- The triple `H¹₀(Ω) ↪ L²(Ω) ↪ H⁻¹(Ω)` is an instance, with `⟨f, v⟩ = ∫ f v` for `f ∈ L²`.

**Checks.**

- `V = H = V* = ℝ`: the embedding is the absolutely continuous identification of §1.1 and the
  identity reads `u(t)² − u(s)² = 2∫_s^t u'u`; a wrong pairing convention gives a factor other
  than `2`.
- `u(t) = sin(kx)` constant in time on `(0,π)`: `u ∈ L²(0,T;H¹₀)` with `u' = 0`, and the identity
  is `0 = 0`.
- `u(t) = t v` for fixed `v ∈ H¹₀`: `u' = v` as a `V*`-valued function, and the identity gives
  `t²‖v‖²_H = 2∫_0^t τ‖v‖²_H`, correct.
- The target `H` is sharp: `u(t) = Σ_k e^{−k²t} sin(kx)/k` on `(0, π)` lies in `L²(0,T;H¹₀)`
  (since `∫_0^T e^{−2k²t} dt ≤ 1/(2k²)` and `Σ 1/k² · k² · 1/(2k²) < ∞`), its derivative
  `u' = Δu` lies in `L²(0,T;H⁻¹)`, and `u` is continuous into `L²`, but `‖u(t)‖²_{H¹} = (π/2)Σ e^{−2k²t}`
  tends to infinity as `t ↓ 0`, so `u` is not continuous into `V = H¹₀`.

*Needs:* Mathlib's Bochner integral and `Lp` of Banach-valued functions; §1.1 weak derivatives
on an interval in Bochner form; Tau Ceti `TauCeti.HasWeakFDerivOn` for `F`-valued functions.

### 6.2 Galerkin existence for linear parabolic equations (F25)

Prove existence and uniqueness of the weak solution `u ∈ L²(0,T;H¹₀(Ω)) ∩ H¹(0,T;H⁻¹(Ω))` of
`∂ₜu + L(t)u = f`, `u(0) = u₀`, for a bounded open `Ω`, time-dependent bounded measurable
coefficients with a uniform Gårding inequality, `f ∈ L²(0,T;L²(Ω))` and `u₀ ∈ L²(Ω)`, by the
Galerkin method with the eigenbasis of §4.4: finite-dimensional approximation (Mathlib's
Picard–Lindelöf for the linear systems), the energy estimate
`sup_t ‖u_m(t)‖²_{L²} + ∫_0^T ‖u_m‖²_{H¹} ≤ C(‖u₀‖²_{L²} + ‖f‖²_{L²(L²)})` by Grönwall, weak
compactness of the approximants and passage to the limit, and uniqueness by the energy identity
of §6.1 (Evans, §7.1.2, Theorems 3 and 4). Prove the weak parabolic maximum principle for
weak sub- and supersolutions with `c ≥ 0` and the classical parabolic maximum principle on a
bounded cylinder (the latter pinned, `TauCeti.le_of_deriv_sub_laplacian_le_of_le_parabolicBoundary`,
for the heat operator; extend it to variable coefficients). The equation is nonautonomous in
general and is not a one-parameter semigroup without time independence.

- The solution map `(u₀, f) ↦ u` is linear and bounded into the solution space.
- Improved regularity: for `a` Lipschitz in `x` uniformly in `t` and either independent of `t`
  or with `∂ₜa` bounded, `b, c ∈ L^∞`, `u₀ ∈ H¹₀` and `f ∈ L²(L²)`, the solution lies in
  `L^∞(0,T;H¹₀) ∩ L²(0,T;H²_loc)` with `∂ₜu ∈ L²(0,T;L²)` (Evans, §7.1.3, Theorem 5, stated
  there for smooth time-independent coefficients and a smooth boundary, with the global `H²`),
  by the second Galerkin energy estimate, testing against `∂ₜu_m`, in which `∂ₜa` or its
  absence is what controls `d/dt ∫ a∇u_m · ∇u_m`, and then §5.1's interior estimate applied
  at almost every time to `−div(a∇u) = f − ∂ₜu − b·∇u − cu ∈ L²`; with bounded measurable `a`
  the `H²_loc` conclusion is false.
- For time-independent coefficients the solution is `u(t) = S(t)u₀ + ∫_0^t S(t−s)f(s) ds`
  with the semigroup of §6.3's Dirichlet realization.

**Checks.**

- Heat equation on `(0,π)` with `u₀ = sin x`, `f = 0`: the Galerkin approximants are exact for
  `m ≥ 1`, `u = e^{−t} sin x`, and the energy identity reads
  `‖u(t)‖² + 2∫_0^t ‖u_x‖² = ‖u₀‖²`, both sides `π/2`.
- `u₀ = Σ sin(kx)/k`, `f = 0`: `u(t) = Σ e^{−k²t} sin(kx)/k` is in `L²(0,T;H¹₀)` since
  `Σ ∫_0^T e^{−2k²t} dt < ∞`, although `u₀ ∉ H¹₀`; the gain of one derivative in the energy space
  is real.
- The heat equation `∂ₜu − Δu = 0` backward in time is ill-posed: with terminal datum
  `sin(kx)` at `t = T` the solution is `e^{k²(T−t)} sin(kx)`, whose value `e^{k²T} sin(kx)` at
  `t = 0` grows without bound in `k`, so the uniform Gårding inequality's sign is load-bearing (the
  operator `−L` with the wrong sign has no Galerkin energy estimate).
- Parabolic maximum principle: `u = e^{−t} sin x` has its maximum on the parabolic boundary
  (at `t = 0`); `u = t` satisfies `∂ₜu − Δu = 1 ≥ 0`, a supersolution of the homogeneous
  equation, whose minimum `0` lies on the parabolic boundary as the principle requires, while
  its maximum `T` on the top slice is not forbidden, since `u` is not a subsolution.
- Improved regularity needs Lipschitz coefficients: on `(−1, 1)` with `a = 1 + 1_{x>0}`,
  `b = c = 0`, `f = 1` and `u₀ = w` the `H¹₀` solution of `−(aw')' = 1`, the stationary
  `u(x, t) = w(x)` is the weak solution; `aw' = −1/6 − x`, so `w'` jumps from `−1/6` to `−1/12`
  at `0`, `w ∉ H²_loc` and `u ∉ L²(0,T;H²_loc)`, although `u₀ ∈ H¹₀` and `f ∈ L²(L²)`; this is
  §5.1's jump example in the parabolic setting, and a bullet without the coefficient
  hypothesis is refuted by it.

*Needs:* for Galerkin existence and uniqueness: §6.1, §4.1 Gårding, §4.4 eigenbasis, Mathlib's
Picard–Lindelöf and Grönwall; for the weak parabolic maximum principle: §6.1's energy identity
and the truncation `(u − k)⁺`, Tau Ceti `TauCeti.W1p.posPartAbove`,
`TauCeti.W1p.continuous_posPartAbove` and `TauCeti.W1p.posPartAbove_mem_w1p0Submodule`; for the
classical principle with variable coefficients: Tau Ceti
`TauCeti.le_of_deriv_sub_laplacian_le_of_le_parabolicBoundary` as the model; for improved
regularity: the second energy estimate and §5.1 with `a` Lipschitz.

### 6.3 The heat semigroup and its generator (F26)

General `C₀`-semigroups, generators, growth bounds, resolvents, Hille–Yosida and Lumer–Phillips
are OneParameterSemigroups Part A, implemented in Tau Ceti (`TauCeti.Semigroups.StronglyContinuousSemigroup`,
`TauCeti.Semigroups.hilleYosida_generation`), with the shared `LinearPMap` vocabulary and the resolvent
convention `(λI − A)⁻¹` of OperatorTheory; this section constructs an instance. From the
pinned Gaussian kernel (`TauCeti.heatKernel`, with mass one, the semigroup identity
`Γ(t) * Γ(s) = Γ(t+s)` and Fourier transform `exp(−4π²t|ξ|²)`) construct the convolution
operators `S(t)f = Γ(t) * f` as bounded operators on `Lᵖ(ℝⁿ)`, `1 ≤ p < ∞`, and on `BUC(ℝⁿ)`,
the uniformly continuous bounded functions, with `‖S(t)‖ ≤ 1`, and prove strong continuity and
the semigroup law, so that `S` is a contraction `C₀`-semigroup on each of these spaces. On
`BUC` the contraction `‖Γ(t) * g‖_∞ ≤ ‖g‖_∞` and the strong continuity at `t = 0`,
`Γ(t) * g → g` uniformly as `t ↓ 0` for bounded uniformly continuous `g`, are pinned
(`TauCeti.norm_heatKernel_convolution_le`, `TauCeti.tendstoUniformly_heatKernel_convolution`,
through the concentration of the kernel's mass and the two-region estimate
`TauCeti.norm_heatKernel_convolution_sub_le`), as is the pointwise attainment
`(Γ(t) * g)(x) → g(x₀)` as `(t, x) → (0⁺, x₀)` at a point of continuity of a bounded measurable
`g` (`TauCeti.tendsto_heatKernel_convolution`); the targets are the `Lᵖ` contraction by Young's
inequality and the `Lᵖ` strong continuity, the invariance of `BUC` under `Γ(t) *`, the
semigroup law `S(t)S(s) = S(t + s)` as an operator identity from the pinned kernel identity,
continuity at every `t > 0` from the pinned limit at `t = 0` and the semigroup law, and the
generator. Identify
the generator: on `Lᵖ` its domain is `{u ∈ Lᵖ : Δu ∈ Lᵖ}` with `Δ` the distributional Laplacian,
with `C_c^∞` as a core, and the action is `Δ`; on `BUC` the domain is the set of `u` whose
distributional Laplacian has a `BUC` representative, with the core of smooth functions all of
whose derivatives are bounded, constructed by heat smoothing and graph convergence (`C_c^∞` is
not uniformly dense in `BUC` and is not its core). Prove both domain equalities through the
distributional identities and integration of the convolution derivative before applying the
uniqueness of generators; at `p = 1` the domain is not asserted to be `W^{2,1}`. Strong
continuity on all of `L^∞` is false and is not asserted; the positive-time action on bounded
data is proved separately. Prove the Fourier representation on `L²`, Duhamel's formula for
`∂ₜu − Δu = f`, the smoothing estimates `‖D^α S(t)f‖_p ≤ C t^{−|α|/2}‖f‖_p`, and the comparison
with the variational Dirichlet realization of §6.2 on bounded domains for data supported inside
the domain as the domain exhausts `ℝⁿ`. The heat generator is `A = Δ`; the nonnegative elliptic
operator of Layer 4 is `−Δ`.

- `S(t)` is positivity preserving and mass preserving on `L¹`.
- The resolvent `(λI − Δ)⁻¹` for `λ > 0` is convolution with the Bessel-type kernel
  `∫_0^∞ e^{−λt}Γ(t) dt`, bounded on `Lᵖ` with norm `1/λ`.
- The generator is dissipative on every `Lᵖ`, which is the Lumer–Phillips route to the same
  semigroup.

**Checks.**

- `f = Γ(s)`: `S(t)Γ(s) = Γ(t+s)` by the pinned semigroup identity, and `∂ₜΓ = ΔΓ` by the
  pinned heat equation, so the generator acts as `Δ` on the kernel itself.
- Fourier side: `S(t)` has multiplier `exp(−4π²t|ξ|²)`, whose derivative at `t = 0` is
  `−4π²|ξ|²`, the multiplier of `Δ`; a model with `exp(−t|ξ|²)` has generator `(2π)^{−2}Δ`, which
  is the `2π` error the Conventions warn about.
- `f = 1` on `ℝⁿ`: `S(t)1 = 1` (mass one), and `1 ∈ BUC`, so the `BUC` realization is
  non-trivial on constants, while `1 ∉ Lᵖ` for finite `p`; `f = sign x₁ ∈ L^∞ ∖ BUC` has
  `‖S(t)f − f‖_∞ = 1` for every `t > 0`, so strong continuity fails on `L^∞`.
- The domain at `p = 2` is `H²(ℝⁿ)` by §1.3; in `ℝ³`, `u = |x|^{−1}χ` with a cutoff `χ` equal to
  `1` near `0` lies in `L²` (`∫ |x|^{−2} dx < ∞` near `0`) while `Δu = −4πδ₀` plus a smooth function
  is not in `L²`, so `u` is outside the domain: the domain is a proper subspace.

*Needs:* for the semigroup on `Lᵖ` and `BUC`: Tau Ceti `TauCeti.heatKernel` and its API,
`TauCeti.norm_heatKernel_convolution_le`, `TauCeti.tendstoUniformly_heatKernel_convolution`,
`TauCeti.tendsto_heatKernel_convolution`, `TauCeti.Semigroups.StronglyContinuousSemigroup`,
Young's inequality for convolutions; for the generator identification:
`TauCeti.Semigroups.hilleYosida_generation`, OneParameterSemigroups Part A's uniqueness of the
generated semigroup, OperatorTheory's `LinearPMap` vocabulary, and §1.3 at `p = 2`; for
Duhamel's formula: Tau Ceti `TauCeti.Semigroups.IsMildSolution` and `IsMildSolution.unique`;
for the Dirichlet comparison: §6.2.

### 6.4 Parabolic Hölder spaces, calculus and traces (F27.1)

Work with scalar real functions on `Q = ℝⁿ × [0,T]`, `T > 0`, and fix `0 < α < 1`. Use the
parabolic distance `d_par((x,t),(y,s)) = ‖x − y‖ + √|t − s|`, realized by Mathlib's
`Metric.Snowflaking` of `ℝ` with exponent `1/2` for time and the `WithLp 1` product metric with
Euclidean space; transport a function through the coordinate homeomorphism to ordinary
space-time before differentiating. Spatial derivatives are `iteratedFDeriv ℝ` with their
continuous multilinear operator norms. On every nondegenerate closed slab `[a,b]`, time
derivatives are `derivWithin` on `Icc a b`, agreeing with interior derivatives and their
continuous one-sided endpoint extensions; prove this agreement and uniqueness. Supply
restriction to slabs and time reversal on the same carriers. Use `BoundedContinuousFunction`
for bounded continuous derivative maps and, for a map `v` on the slab subtype, Mathlib's
`eHolderNorm α v`, requiring finiteness (`MemHolder α v`) before taking its real value
`[v]_{α,par}`. Prove `[v]_{α,par} = sup_{z ≠ z'} ‖v(z) − v(z')‖/d_par(z,z')^α` and the
equivalence with the sum of the separate spatial `α` and temporal `α/2` seminorms. For time
slices define `[v]_{t,γ}` as the real value of `⨆_x eHolderNorm γ (t ↦ v(x,t))` on `Icc a b`,
again after finiteness, used with `γ = (1+α)/2`. For every integer `k ≥ 0` define
`C_{par,b}^{k+α}(Q)` by continuous mixed derivatives `D_t^r D_x^β u` for `2r + |β| ≤ k`, proving
by Schwarz–Peano induction that every ordering of the factors exists, is continuous on the
closed slab and agrees, including the one-sided endpoint derivatives. Its norm is the sum of
their supremum norms, the parabolic `α` seminorms for `2r + |β| = k`, and the separate temporal
`(1+α)/2` seminorms for `2r + |β| = k − 1` (an empty sum for `k = 0`), the latter required also
for odd `k`; prove equivalence with iterated-Fréchet-derivative operator norms, completeness,
the continuous inclusions between consecutive orders, restriction, product and bounded
multiplication estimates. The `k = 0` and `k = 2` spaces are also written `C_b^{α,α/2}` and
`C_b^{2+α,1+α/2}`. In the order-two norm the temporal `(1+α)/2` seminorm of `D_x u` is
controlled by `C(n,α)([D_x²u]_{α,par} + [u_t]_{α,par})`, proved with spatial centred differences
at scale `√|t − s|`, so the norm omitting that term is equivalent. For any slab `[a,b]`, `a < b`,
and `0 < ε ≤ min(1, √((b−a)/2))` prove the interpolation bounds
`‖D_x u‖_∞ ≤ C(n)(ε‖D_x²u‖_∞ + ε⁻¹‖u‖_∞)`,
`‖D_x²u‖_∞ ≤ C(n,α)(ε^α[D_x²u]_{α,par} + ε⁻²‖u‖_∞)` and
`‖u_t‖_∞ ≤ C(α)(ε^α[u_t]_{α,par} + ε⁻²‖u‖_∞)`, and derive the absorption
`‖u‖_{α,par} + ‖D_x u‖_{α,par} ≤ η‖u‖_{2+α,par} + C(n,α,T,η)‖u‖_∞` for every `η > 0`, with `T`
replaced by `b − a` on `[a,b]` and constants independent of `a`. Prove the bounded initial and
terminal trace maps into §1.7's `C_b^{k,α}(ℝⁿ)`.

- The parabolic metric induces the product topology, and its balls are comparable to, not
  equal to, cylinders: the ball of radius `r` about `(x,t)` is `{‖x − y‖ + √|t − s| < r}`, which
  contains `B(x, r/2) × (t − r²/4, t + r²/4)` and lies inside `B(x, r) × (t − r², t + r²)`.
- Time reversal `(x,s) ↦ (x,T − s)` is a parabolic isometry preserving `Q` and sending the slab
  `[a,b]` to `[T − b, T − a]`.
- Restriction to a slab is norm-nonincreasing and the norms are monotone in the slab.

**Checks.**

- `d_par((x,t),(y,s)) = ‖x−y‖ + √|t−s|` on ordinary coordinates: for `(0,0)` and `(0,1)` the
  distance is `1`, for `(0,0)` and `(0,4)` it is `2`, not `4`, which distinguishes the parabolic
  metric from the Euclidean one.
- `u(x,t) = t`: `[u]_{α,par}` over `|t − s| ≤ 1` is `sup |t−s|^{1−α/2}`, finite on every slab,
  with temporal `α/2` seminorm `sup |t−s|^{1−α/2}` and spatial seminorm `0`; the equivalence
  constant between the two seminorm conventions is at most `2`, since
  `a^α + b^α ≤ 2(a+b)^α` for `0 < α ≤ 1`.
- `u(x,t) = √t`: `u_t` is unbounded near `t = 0`, so `u ∉ C_b^{2+α,1+α/2}(Q)` although
  `u ∈ C_b^{α,α/2}(Q)` for `α ≤ 1`; the one-sided endpoint derivative requirement is
  load-bearing.
- Interpolation at `ε`: for `u = cos(ωx)` on `ℝ`, `‖D_x u‖_∞ = ω`, `‖D_x²u‖_∞ = ω²`, `‖u‖_∞ = 1`,
  and `ω ≤ C(εω² + ε⁻¹)` holds for every `ε` with `C = 1/2` at `ε = 1/ω`; the bound is sharp up
  to `C`.
- The metric: `√|t − s|` satisfies the triangle inequality since `√(a + b) ≤ √a + √b`, while
  `|t − s|^{3/2}` does not (`(1 + 1)^{3/2} = 2√2 > 1 + 1`), which is why a snowflaking exponent
  at most `1` is a metric; the parabolic ball of radius `1` about the origin contains `(0, 1/2)`
  (distance `√(1/2) < 1`) and not `(0, 1)` (distance `1`), while the cylinder `B(0,1) × (−1, 1)`
  contains neither boundary point and the smaller cylinder `B(0,1/2) × (−1/4, 1/4)` lies inside
  the ball, as the comparability bullet states.
- The seminorms: `u(x,t) = sin x₁` has temporal seminorm `0` and spatial `α`-seminorm at most
  `2`, so `[u]_{α,par} ≤ 2` and `u ∈ C_b^{α,α/2}(Q)`; `u(x,t) = t^{(1+α)/2}` on `[0, T]` has
  `[u]_{t,(1+α)/2} ≤ 1`, since `s ↦ s^γ` is `γ`-Hölder with constant `1` for `0 < γ ≤ 1`, while
  its `(1+α)/2`-seminorm computed with the exponent `α/2` in place of `γ` is unbounded near
  `t = 0`; so the two temporal exponents are not interchangeable.
- The spaces of odd order: `u = t^{(1+α)/2}` lies in `C_{par,b}^{1+α}(Q)`, since its only
  derivative of parabolic order at most `1` is `D_x u = 0` and its temporal `(1+α)/2` seminorm
  is finite, although `u_t` is unbounded; `u = √t` does not, since `|√t − √s|/|t − s|^{(1+α)/2}`
  is unbounded as `t, s → 0`. A definition of the order-one space without the temporal
  `(1+α)/2` seminorm would admit `√t` and break the interpolation bounds.
- The traces: the initial trace of `u = e^{−t} cos x₁` is `cos x₁ ∈ C_b^{2,α}(ℝⁿ)` with norm at
  most that of `u`, and its terminal trace at `T` is `e^{−T} cos x₁`; `u = √t sin x₁` lies in
  `C_b^{α,α/2}(Q)` for `α ≤ 1` with initial trace `0` while `u ≠ 0`, so the trace map is not
  injective, and the terminal trace of `u ∘ R` is the initial trace of `u`.

*Needs:* for the metric and the seminorms: Mathlib `Metric.Snowflaking`,
`WithLp.prod_dist_eq_add`, `HolderOnWith`, `eHolderNorm`; for the spaces of every order:
`BoundedContinuousFunction`, `iteratedFDeriv`, `derivWithin` and the Schwarz–Peano theorem; for
the interpolation bounds: Taylor's theorem with the mean-value form of the remainder; for the
traces: §1.7 Hölder spaces.

### 6.5 Classical comparison and heat potentials (F27.2)

Let `Pu = u_t − aⁱʲu_ij − bⁱu_i − cu` with symmetric `a` and `aⁱʲ, bⁱ, c ∈ C_b^{α,α/2}(Q)`, with
explicit `0 < λ ≤ Λ` and `λI ≤ a ≤ ΛI`. Prove comparison for bounded functions continuous on
`Q` and classical `C^{2,1}` for `t > 0`, by a barrier at spatial infinity and a finite-horizon
exponential change for `c` (Lieberman, *Second Order Parabolic Differential Equations*,
Chapter 2, gives the bounded-domain maximum principles; the whole-space form is proved here). For
bounded `f` with `Pu ≤ f` prove `‖u⁺‖_∞ ≤ exp(C₊T)(‖u(·,0)⁺‖_∞ + T‖f⁺‖_∞)` with
`C₊ = max(0, sup_Q c)`, and uniqueness by comparison of differences. This is the classical
whole-space theorem with its own proof, not an inference from §6.2. Construct the Cauchy
potential `Γ(t) * u₀` and the Duhamel potential `∫_0^t Γ(t−s) * f(s) ds` from §6.3's kernel and
prove the pointwise kernel estimates
`‖∂_t^j D_x^m Γ(x,t)‖ ≤ C(n,m,j) t^{−(n+m+2j)/2} exp(−‖x‖²/(8t))` for `t > 0`, positivity,
`∫Γ(t) = 1` and `∫ D_x^m Γ(t) = 0` for `m ≥ 1`, with integrability and differentiation under
the integral. Prove the potentials' full order-two Hölder estimates and trace attainment, using
`∫ D²Γ = 0` for the differentiated Duhamel term and estimates of both spatial and temporal
differences (Lunardi, *Linear and nonlinear diffusion problems*, Cortona lecture notes 2004,
Corollary 4.2.10; Lieberman, Chapter 4, for the constant-coefficient Hölder estimates). Reduce each constant symmetric elliptic
matrix `a₀` to the Laplacian by a linear coordinate change and prove that
`u ↦ (u_t − a₀ⁱʲu_ij, u(·,0))` is a bounded linear isomorphism
`C_b^{2+α,1+α/2}(Q) → C_b^{α,α/2}(Q) × C_b^{2,α}(ℝⁿ)`.

- The comparison constant `exp(C₊T)` is `1` when `c ≤ 0`.
- The kernel estimates are invariant under the parabolic scaling `(x,t) ↦ (rx, r²t)` with the
  factor `r^{−n−m−2j}`.
- The potentials depend continuously on the data in the stated norms.

**Checks.**

- `u = e^{t} cos x` with `a = 1`, `b = c = 0`: `Pu = e^t cos x + e^t cos x = 2e^t cos x`, so
  `f = 2e^t cos x` is bounded by `2e^T`, and the comparison bound `‖u⁺‖_∞ ≤ 1 + T · 2e^T` is
  consistent with `‖u⁺‖_∞ = e^T`.
- `c = 1`, `u = e^t`: `Pu = e^t − e^t = 0 = f`, and the bound `‖u⁺‖_∞ = e^T ≤ exp(T)(1 + 0)`
  is an equality, so `C₊ = sup c` is sharp.
- The kernel estimate at `m = j = 0` is `Γ(x,t) ≤ C t^{−n/2}`, attained at `x = 0` with
  `C = (4π)^{−n/2}`; at `m = 1`, `|∇Γ| = (‖x‖/2t)Γ ≤ C t^{−(n+1)/2} exp(−‖x‖²/(8t))`, using
  `(‖x‖/√t) exp(−‖x‖²/(8t)) ≤ C`.
- `∫ D_x²Γ(t) = 0`: the integral of a derivative of a Schwartz function vanishes, and a
  plausible wrong model that keeps a nonzero mean would break the Duhamel Hölder estimate at
  `t ↓ 0`.

*Needs:* §6.3 kernel; §6.4 spaces; §3.2 maximum principles for the barrier.

### 6.6 Variable coefficients and backward problems (F27.3)

For the coefficients of §6.5 and data `f ∈ C_b^{α,α/2}(Q)`, `u₀ ∈ C_b^{2,α}(ℝⁿ)`, prove existence
and uniqueness in `C_b^{2+α,1+α/2}(Q)` of `Pu = f`, `u(·,0) = u₀`, with
`‖u‖_{2+α,par} ≤ K(‖u₀‖_{2,α} + ‖f‖_{α,par})`, `K` depending only on `n, α, T, λ, Λ` and the
coefficient norms (Lunardi, Corollary 4.2.10 for the Laplacian; Lieberman, Chapter 5, for
the bounded-domain Schauder theory). Prove freezing, interpolation, absorption
and localization with space-time cutoffs and constants independent of the spatial centre, and
obtain the global a priori estimate; cutoffs near the initial slice equal one at `t = 0` on the
smaller patch, so the localized estimate retains the initial trace. Apply the method of
continuity from §6.5's heat operator along a uniformly elliptic coefficient path: the estimate
is uniform on the path, invertibility is open by a Neumann series and closed by the estimate
applied to differences. Export the bounded linear initial-data isomorphism `u ↦ (Pu, u(·,0))`.
With `R(x,s) = (x, T − s)` prove that `R` is a parabolic isometry preserving `Q` and sending
slabs to reversed slabs; for `v = u ∘ R`, `ã = a ∘ R`, `b̃ = b ∘ R`, `c̃ = c ∘ R` and
`P_back u = u_t + aⁱʲu_ij + bⁱu_i + cu`, prove `P_back u = g` exactly when `P̃v = −g ∘ R`, with
`v(·,0) = u(·,T)` and `P̃` the forward operator with reversed coefficients; export the
terminal-data isomorphism for `P_back` including inhomogeneous traces, and continuity of the
forward and backward inverses in operator norm as `a, b, c` vary in `C_b^{α,α/2}`, locally on
sets with fixed ellipticity and coefficient-norm bounds.

- `K` is nondecreasing in `T` and in the coefficient norms.
- The solution operator commutes with spatial translations when the coefficients do.

**Checks.**

- Time reversal: for `u(x,s) = s`, `v = u ∘ R = T − s`, `v_t = −1 = −u_t ∘ R`, and with
  `a = 1`, `b = c = 0`: `P_back u = u_t + u_xx = 1 = g` while `P̃v = v_t − v_xx = −1 = −g ∘ R`.
- Constant coefficients `a = 2`, `u₀ = cos x`, `f = 0`: `u = e^{−2t} cos x`, and the method of
  continuity's path from `a = 1` passes through the exact solutions `e^{−θ t}cos x`,
  `1 ≤ θ ≤ 2`, each with norm bounded uniformly in `θ`.
- The backward problem with forward data is ill-posed, as §6.2's Check shows; the backward
  isomorphism is for terminal data only, and a plausible wrong statement with initial data for
  `P_back` is refuted by `e^{k²t} sin(kx)`.
- `K` cannot be independent of `T`: `u = t` solves `u_t = 1` with `u₀ = 0`, `f = 1`, and
  `‖u‖_{2+α,par} ≥ T`, so `K ≥ T`.

*Needs:* §6.4; §6.5; Mathlib's Neumann series for bounded operators.

### 6.7 Uniformly continuous initial traces (F27.4)

Here `BUC(ℝⁿ)` is the closed subspace of `ℝⁿ →ᵇ ℝ` of uniformly continuous functions. For
`u₀ ∈ BUC` and the coefficients and forcing of §6.6, construct a bounded continuous solution
on `Q`, classical for `t > 0`, with `‖u(·,t) − u₀‖_∞ → 0` as `t ↓ 0` and bounded
`C_b^{2+α,1+α/2}` norm on every `[δ,T]`, `0 < δ < T`. Prove the quantitative interior estimate
`sup_{0<δ<T} δ^{1+α/2}‖u‖_{2+α,par;[δ,T]} ≤ C(‖u(·,0)‖_∞ + ‖f‖_{α,par})` first for solutions in
the closed-slab space, with `C` depending only on `n, α, T`, ellipticity and coefficient
norms, using time cutoffs on `[δ/2,T]`, interpolation at scale `√δ` and absorption of the
weighted supremum; the cutoff forcing `χ'u` needs the interpolation step, since its Hölder norm
is not bounded by `‖u‖_∞` alone, and the weighted supremum is finite for each smooth-data
approximant before absorption, which makes the bound uniform. Then use uniform smooth
approximation, comparison to make solutions uniformly Cauchy, the weighted estimate and
compact-exhaustion derivative convergence; prove uniqueness among bounded functions
continuous on `Q`, classical for `t > 0`, with the given trace. For a uniformly bounded family
`g_i ∈ BUC` that is `UniformEquicontinuous` with modulus `ω`, prove the common-modulus estimate
`‖u_i(·,t) − g_i‖_∞ ≤ C(ω(√t) + t(‖g_i‖_∞ + ‖f‖_∞))` by compactly supported unit-mass
mollification at scale `√t` and comparison, including the derivative bounds of the
mollifications from `ω`; thus `sup_i ‖u_i(·,t) − g_i‖_∞ → 0`. Transport by time reversal.

- The solution map `u₀ ↦ u(·,t)` for fixed `t > 0` is bounded `BUC → C_b^{2,α}`.
- The estimate's exponent `1 + α/2` is the parabolic order of `C^{2+α,1+α/2}`.

**Checks.**

- Heat equation with `u₀ = |x| ∧ 1` (Lipschitz, in `BUC`): `u(·,t)` is smooth for `t > 0` with
  `‖u(·,t) − u₀‖_∞ ≤ C√t`, matching `ω(√t)` for `ω(r) = r`.
- `u₀ = sign x₁` is bounded but not in `BUC`: `‖S(t)u₀ − u₀‖_∞ = 1`, so the trace statement
  fails outside `BUC`, as in §6.3.
- The weighted norm `δ^{1+α/2}‖u‖_{2+α;[δ,T]}` for `u = S(t)u₀`, `u₀ = |x| ∧ 1`: `‖D_x²u(·,t)‖_∞`
  is of order `t^{−1/2}` and `[D_x²u]_{α,par}` of order `t^{−(1+α)/2}` on `[δ,T]`, so the product
  with `δ^{1+α/2}` is bounded: the weight is the right one.
- Equicontinuity: `g_i(x) = sin(x/i)`, `i ≥ 1`, with `ω(r) = r`, and `g_i(x) = sin(ix)` is
  uniformly bounded but not uniformly equicontinuous, and `sup_i ‖S(t)g_i − g_i‖_∞ = 1` for
  every `t > 0`.

*Needs:* §6.6; §6.3 `BUC` realization, with Tau Ceti
`TauCeti.tendstoUniformly_heatKernel_convolution` as the constant-coefficient model of the
trace; Mathlib `UniformEquicontinuous`, `ContDiffBump`.

### 6.8 Every derivative order (F27.5)

For every integer `k ≥ 0`, take `a, b, c, f ∈ C_{par,b}^{k+α}(Q)` in the full norm of §6.4, the
same ellipticity, and `u₀ ∈ C_b^{k+2,α}(ℝⁿ)`. Prove that the initial and terminal operators are
isomorphisms between `C_{par,b}^{k+2+α}(Q)` and `C_{par,b}^{k+α}(Q) × C_b^{k+2,α}(ℝⁿ)`, with
estimates and coefficient dependence in these norms. Start the higher-space method of
continuity from the heat potentials with the corresponding higher estimates; prove the
inductive a priori estimate for functions already in the higher space, absorbing lower terms
by §6.4; spatial differentiation reduces the order by one, and the equation recovers time
derivatives and their temporal Hölder seminorms. Combine with higher-space continuity and
base-space uniqueness, and give the separate regularity proof by spatial difference quotients
with passage to the limit and continuous one-sided endpoint traces. No boundary compatibility
is needed on the whole space. Smooth data and coefficients with bounded Hölder derivatives of
every order give solutions in every finite-order space. Export the positive-time estimates for
§6.7.

- The order-`k` isomorphism restricts to the order-`k+1` one on the smaller spaces.
- Differentiating the equation in `x` gives the equation for `D_x u` with the differentiated
  coefficients as lower-order terms.

**Checks.**

- `k = 0` recovers §6.6 exactly.
- `u₀ = cos x`, `a = 1`: `u = e^{−t} cos x` is in every `C_{par,b}^{k+2+α}(Q)`, since every mixed
  derivative is bounded by `1` and every Hölder seminorm is finite, consistent with smooth
  data giving every order.
- `u₀ = |x|^{3+β}` smoothed at infinity with `0 < β < α`: `u₀ ∈ C_b^{3,β} ∖ C_b^{3,α}`, so the
  order-`1` isomorphism (`k = 1`) does not apply and `u` is not in `C_{par,b}^{3+α}`; the data
  space is sharp.
- Differentiating `u_t − u_xx = f` once gives `(u_x)_t − (u_x)_xx = f_x`, so for `f ∈ C^{1+α}`
  the derivative solves the base problem with datum `f_x ∈ C^{α}`, which is the induction
  step at `k = 1`.

*Needs:* §6.4–§6.7.

### 6.9 Spatial weights (F27.6)

Let `w(x) > 0` be smooth and time-independent with bounded `α`-Hölder derivatives of `log w` of
positive orders `1` through `k + 2`, with no boundedness of `log w` itself. Define the weighted
class by `v = u/w ∈ C_{par,b}^{k+2+α}(Q)`. Prove `(Pu)/w = P_w v` with unchanged `a`,
`b_wⁱ = bⁱ + 2aⁱʲ∂_j log w` and
`c_w = c + aⁱʲ(∂_{ij} log w + ∂_i log w ∂_j log w) + bⁱ∂_i log w`; the forcing and trace become
`f/w` and `u₀/w`. Prove that the transformed coefficients lie in the required Hölder spaces,
then transport the estimates, inverses, the `BUC` trace theorem in the weighted uniform norm
`‖u/w‖_∞` and time reversal.

- The transformation is an isomorphism of the weighted classes with the unweighted ones.
- Ellipticity is unchanged, since `a` is.

**Checks.**

- `w = e^{φ}` with `φ = log w`: `∂_i u = w(∂_i v + v∂_iφ)`,
  `∂_{ij}u = w(∂_{ij}v + ∂_iv ∂_jφ + ∂_jv ∂_iφ + v(∂_{ij}φ + ∂_iφ ∂_jφ))`, and with symmetric `a`
  the drift collects `2aⁱʲ∂_jφ` and the zero-order term `aⁱʲ(∂_{ij}φ + ∂_iφ∂_jφ) + bⁱ∂_iφ`,
  as displayed; a non-symmetric `a` would give `aⁱʲ + aʲⁱ` in place of `2aⁱʲ`.
- `w(x) = 1 + e^{x}` in dimension one: `log w` has derivatives `e^x/(1 + e^x)` and
  `e^x/(1 + e^x)²`, bounded with all higher derivatives bounded, while `log w` itself is
  unbounded; the class is nonempty in every order and contains `u = w`, since `v = 1`.
- `w = e^{x}`: `b_w = b + 2a`, `c_w = c + a + b`, constants, so the weighted heat equation is a
  heat equation with constant drift and potential, solvable by the unweighted theory.
- A weight with unbounded `∂ log w`, such as `w = e^{x²}`, is excluded: `c_w` would contain
  `4ax²`, unbounded, and the transported estimate's constants would be infinite.

*Needs:* §6.6–§6.8.

### Examples

The acceptance examples of this layer are the energy identity for `e^{−t} sin x`; the ill-posed
backward problem `e^{k²t} sin kx`; the heat kernel's generator `Δ` and the `2π` witness
`exp(−4π²t|ξ|²)`; the parabolic distances of `(0,1)` and `(0,4)` from the origin; the time
reversal of `u = s`; the `BUC` trace for `|x| ∧ 1` and its failure for `sign x₁`; and the
weight `1 + e^{x}`.

### Dependencies

Layers 1 (§1.1, §1.3, §1.7), 3 (§3.2) and 4 (§4.1, §4.4), §5.1 for improved regularity;
Mathlib's Bochner integral, ODE theory, snowflaked and `WithLp` metrics, Hölder norms and
Neumann series; Tau Ceti's heat kernel, parabolic maximum principle and semigroup library;
OneParameterSemigroups Part A and OperatorTheory as cited.

## Layer 7: dyadic analysis, Besov spaces and paraproducts (X0)

This layer owns the Euclidean dyadic partition, the Bernstein and Littlewood–Paley estimates,
the Besov spaces and Bony's paraproducts; PseudodifferentialOperators consumes them and owns
their transport to bundles and the real-interpolation identities. Layer 8 consumes them here,
and PDE, Part II consumes them for its stochastic models.

### 7.1 Dyadic partition, Bernstein and Littlewood–Paley (X0.1)

Fix a smooth radial `χ` on `ℝ^d` with `χ = 1` on the ball of radius `1` and `χ = 0` outside the
ball of radius `2`, nonincreasing in `|ξ|`, and put `ψ(ξ) = χ(ξ/2) − χ(ξ)`, supported in the
annulus `1 ≤ |ξ| ≤ 4`. Define the inhomogeneous blocks `P_0 f = 𝓕⁻¹(χ 𝓕f)`,
`P_j f = 𝓕⁻¹(ψ(2^{1−j}·) 𝓕f)` for `j ≥ 1`, and the homogeneous blocks `Ṗ_j f = 𝓕⁻¹(ψ(2^{−j}·)𝓕f)`
for `j ∈ ℤ`, as Fourier multipliers on tempered distributions (Mathlib's `FourierMultiplier`
with the `2π` convention of the Conventions), so that `Σ_{j≥0} P_j = I` on `𝓢'` and
`Σ_{j∈ℤ} Ṗ_j = I` on `𝓢'` modulo polynomials. Prove the Bernstein inequalities: for `𝓕f`
supported in the ball of radius `2^j`, `‖D^α f‖_q ≤ C 2^{j|α| + jd(1/p − 1/q)}‖f‖_p` for
`1 ≤ p ≤ q ≤ ∞`, and for `𝓕f` supported in the annulus, the reverse bound
`‖f‖_p ≤ C 2^{−j|α|}‖D^αf‖_p` (Bahouri–Chemin–Danchin, *Fourier Analysis and Nonlinear Partial
Differential Equations*, Lemma 2.1), with `C` depending on `d, α, p, q` and `χ` only. Prove the
Littlewood–Paley square-function theorem: for `1 < p < ∞`,
`‖f‖_p ≈ ‖(Σ_{j≥0} |P_j f|²)^{1/2}‖_p` with constants depending on `d, p, χ` (Grafakos,
*Classical Fourier Analysis*, Theorem 6.1.2), through §2.3's vector-valued Calderón–Zygmund
theory and §2.1's Fefferman–Stein inequality, as an extension of §2.3. Prove the almost
orthogonality `P_j P_k = 0` for `|j − k| ≥ 2` and the finite-overlap identities, and the
periodic versions on `𝕋^d = ℝ^d/ℤ^d` by Fourier series.

- The blocks are bounded on every `Lᵖ`, `1 ≤ p ≤ ∞`, uniformly in `j`, since their kernels
  are `L¹`-dilates of one Schwartz function.
- `P_j` commutes with translations, derivatives and the heat semigroup of §6.3, with
  `‖e^{tΔ}P_j f‖_p ≤ C exp(−c 4^j t)‖P_j f‖_p` for `j ≥ 1`.
- Two admissible cutoffs give blocks that agree up to finitely many neighbouring blocks, which
  is the cutoff independence of §7.2.

**Checks.**

- `f = exp(2πi ξ₀·x)` with `|ξ₀| = 2^j`, `j ≥ 1`, as a tempered distribution: `P_0 f = χ(ξ₀) f = 0`
  and `P_k f = ψ(2^{1−k}ξ₀) f` for `k ≥ 1` with `|2^{1−k}ξ₀| = 2^{j+1−k}`, and
  `ψ(η) = χ(η/2) − χ(η)` equals `1` at `|η| = 2` and `0` at `|η| ≤ 1` and `|η| ≥ 4`; so
  `P_j f = f` and `P_k f = 0` for every `k ≠ j`: the block carrying a frequency of size `2^j` is
  `P_j` (for the homogeneous blocks the same frequency is carried by `Ṗ_{j−1}`, since
  `Ṗ_k = ψ(2^{−k}D)`, so `P_j = Ṗ_{j−1}` for `j ≥ 1`). `|∇f| = 2π 2^j |f|`, so Bernstein's
  constant for `|α| = 1`, `p = q = ∞` is at least `2π`, and the reverse inequality is an equality
  up to `2π`.
- The constant `1`: `𝓕1 = δ₀`, `P_0 1 = 1` and `P_j 1 = 0` for `j ≥ 1`; in the homogeneous
  decomposition `Ṗ_j 1 = 0` for every `j`, which is why homogeneous spaces are taken modulo
  polynomials.
- Square function on `L²`: `‖(Σ_j |P_j f|²)^{1/2}‖₂² = ∫ (Σ_j ψ_j(ξ)²)|𝓕f(ξ)|² dξ`; at each `ξ`
  at most two consecutive `ψ_j` are nonzero and they sum to `1`, so `1/2 ≤ Σ_j ψ_j(ξ)² ≤ 1` and
  the `L²` constants are `1/√2` and `1`. Equality `‖f‖₂² = Σ_j ‖P_j f‖₂²` would need
  `Σ_j ψ_j² = 1`, which a partition of unity does not satisfy.
- `p = 1` and `p = ∞` are excluded from the square-function theorem: the Hilbert transform is a
  bounded combination of block operators on `L²`, and its unboundedness on `L¹` (§2.3) shows the
  equivalence fails there.

*Needs:* for the blocks and Bernstein: Mathlib `FourierMultiplier`, Schwartz space, Young's
inequality; for the square-function theorem: Plancherel, §2.1 Fefferman–Stein and §2.3's
vector-valued Calderón–Zygmund theory; for the heat-block estimate: §6.3 heat semigroup; for
the periodic versions: Mathlib's Fourier series on the torus.

### 7.2 Besov spaces (X0.2)

Define, for `s ∈ ℝ` and `1 ≤ p, q ≤ ∞`, the inhomogeneous Besov space `B^s_{p,q}(ℝ^d)` as the
tempered distributions with finite norm `‖(2^{js}‖P_j f‖_p)_{j≥0}‖_{ℓ^q}`, and the homogeneous
`Ḃ^s_{p,q}` as distributions modulo polynomials with the norm over `j ∈ ℤ` and the convergent
reconstruction `f = Σ_j Ṗ_j f` in `𝓢'` modulo polynomials when `s < d/p` or `s = d/p`, `q = 1`
(Bahouri–Chemin–Danchin, Definitions 2.15 and 2.68, Proposition 2.71). Prove independence of
the cutoff with equivalent norms, completeness, the embeddings `B^s_{p,1} ⊆ H^{s,p} ⊆ B^s_{p,∞}`
for `1 ≤ p ≤ ∞` (with `H^{s,p}` Mathlib's Bessel scale) and `B^s_{p,q} = H^{s,2}` at `p = q = 2`,
the Bernstein embeddings `B^{s}_{p,q} ⊆ B^{s − d(1/p − 1/r)}_{r,q}` for `p ≤ r`, and the periodic
versions on `𝕋^d`. For noninteger `s > 0` write `𝒞^s = B^s_{∞,∞}` and prove `𝒞^s = C^{⌊s⌋, s − ⌊s⌋}_b`
with equivalent norms (Bahouri–Chemin–Danchin, Proposition 2.76 and the remark after it); the
little space `c^s` is the closure of the Schwartz functions in `𝒞^s`, used wherever strong
continuity at `t = 0` or a separable carrier is needed, since smooth functions are not dense in
`𝒞^s`. PseudodifferentialOperators Layer 5 consumes this carrier and the single-block norm
below for its bundle transport and real interpolation; the interpolation identities are its
targets, not this section's.

- `B^s_{p,q}` is a Banach space, decreasing in `s`, increasing in `q`, with
  `B^{s}_{p,q} ⊆ B^{s'}_{p,q'}` for `s' < s` and every `q, q'`.
- Multiplication by a smooth bounded function with bounded derivatives is bounded on every
  `B^s_{p,q}`, and the heat semigroup satisfies `‖e^{tΔ}f‖_{𝒞^{s+2σ}} ≤ C t^{−σ}‖f‖_{𝒞^s}` for
  `σ ≥ 0`, with the periodic version on `𝕋^d`.
- Duality: for `1 ≤ p, q < ∞`, `(B^s_{p,q})^* = B^{−s}_{p',q'}` through the `L²` pairing.

**Checks.**

- One annular block: if `𝓕f` is supported in `{2^j ≤ |ξ| ≤ 2^{j+1}}`, `j ≥ 1`, then `P_0 f = 0`
  and `ψ(2^{1−k}ξ) ≠ 0` needs `2^{k−1} < |ξ| < 2^{k+1}`, so only `k = j` and `k = j + 1` survive
  and the norm is `(2^{jsq}‖P_j f‖_p^q + 2^{(j+1)sq}‖P_{j+1}f‖_p^q)^{1/q}`; when `𝓕f` is carried
  by the single frequency size `2^j`, where `ψ_j = 1`, this is exactly
  `2^{js}‖P_j f‖_p = 2^{js}‖f‖_p`. Changing `s` from `0` to `1` at `j = 2` multiplies the value by
  `4`. This single-block value is the contribution PseudodifferentialOperators' interface must
  reproduce.
- Dilation: for `λ = 2^m` the homogeneous blocks shift, `Ṗ_j(f(λ·)) = (Ṗ_{j−m}f)(λ·)`, and
  `‖g(λ·)‖_p = λ^{−d/p}‖g‖_p`, so `‖f(λ·)‖_{Ḃ^s_{p,q}} = λ^{s − d/p}‖f‖_{Ḃ^s_{p,q}}` exactly, while
  the inhomogeneous norm is not homogeneous, since `P_0` does not shift: for `f` with `𝓕f`
  carried by `|ξ| = 1/2`, `‖f‖_{B^s_{∞,q}} = ‖P_0 f‖_∞ = ‖f‖_∞` for every `s`, and `f(2·)`,
  carried by `|ξ| = 1` where `χ = 1` and `ψ = 0`, again has
  `‖f(2·)‖_{B^s_{∞,q}} = ‖P_0 f(2·)‖_∞ = ‖f‖_∞`, not `2^s‖f‖_∞`.
- Polynomials: the constant `1` has `Ṗ_j 1 = 0` for every `j` (§7.1), so its homogeneous norm is
  `0` for every `s, p, q`, which is why `Ḃ^s_{p,q}` is a space of distributions modulo
  polynomials; in the inhomogeneous space `‖1‖_{B^s_{∞,q}} = ‖P_0 1‖_∞ = 1` for every `s`.
- `s = 0`, `p = q = 2`: `‖f‖_{B^0_{2,2}} ≈ ‖f‖_{L²}` by §7.1's square function, with the
  constants `1/√2` and `1` of the cutoff.
- `𝒞^{1/2}` on `ℝ` contains `|x|^{1/2}` cut off at infinity, whose block norms
  `2^{j/2}‖P_j f‖_∞` are bounded and do not tend to `0`, so `f ∉ c^{1/2}`; the smooth functions
  are not dense in `𝒞^{1/2}`, and `c^{1/2}` is a proper closed subspace.
- The Dirac mass `δ₀` on `ℝ^d` lies in `B^{−d/p'}_{p,∞}` for every `p` and in `𝒞^{−d}`: its blocks
  are `𝓕⁻¹ψ_j`, with `‖𝓕⁻¹ψ_j‖_p = 2^{(j−1)d/p'}‖𝓕⁻¹ψ‖_p` for `j ≥ 1`; so negative regularity is
  exactly `−d/p'`, and a candidate definition giving `δ₀` regularity `0` is refuted.
- Integer `s` is excluded from `𝒞^s = C_b^{⌊s⌋, s−⌊s⌋}`: `f(x) = x log|x|` cut off at infinity on
  `ℝ` lies in `𝒞^1`, the Zygmund class, since its second differences satisfy
  `f(x+h) − 2f(x) + f(x−h) = h φ(x/h)` with `φ(t) = (t+1)log|t+1| + (t−1)log|t−1| − 2t log|t|`
  bounded (the `log h` terms cancel because `(t+1) + (t−1) − 2t = 0`), but it is not Lipschitz:
  `|f(x) − f(−x)|/(2|x|) = |log|x|| → ∞`. So `𝒞^1 ≠ C_b^{0,1}`, and the noninteger restriction is
  load-bearing.
- Schwartz functions lie in `c^s` and the heat semigroup is strongly continuous there, not on
  `𝒞^s`: for `φ ∈ 𝓢`, `2^{js}‖P_j φ‖_∞ ≤ C_N 2^{j(s−N)} → 0` for every `N`, while for
  `f = |x|^{1/2}` cut off, `e^{tΔ}f` is smooth and `f` is at `𝒞^{1/2}`-distance at least a fixed
  `c > 0` from every smooth function (its block norms do not decay), so
  `‖e^{tΔ}f − f‖_{𝒞^{1/2}} ≥ c` for every `t > 0`.

*Needs:* for the Besov spaces and their embeddings: §7.1 and Mathlib `TemperedDistribution`,
`TemperedDistribution.MemSobolev`; for `𝒞^s = C_b^{⌊s⌋,s−⌊s⌋}`: §1.7 Hölder spaces and §7.1
Bernstein; for the heat-semigroup estimate: §6.3 heat semigroup; for the little space `c^s`:
nothing beyond the Besov carrier.

### 7.3 Paraproducts (X0.3)

Construct Bony's decomposition `fg = T_f g + T_g f + R(f, g)` from the dyadic blocks, with the
low-frequency cut-offs `S_j = Σ_{k≤j−1} P_k` (so `S_{j−1}` sums the blocks of index at most
`j − 2`, the convention of Bahouri–Chemin–Danchin, §2.2, where `S_j u = Σ_{j'≤j−1} Δ_{j'} u`
follows the dyadic partition of unity of Proposition 2.10, and `S_j = 0` for `j ≤ 0`):
`T_f g = Σ_j S_{j−1}f · P_j g`, the symmetric term `T_g f`, and the resonant term
`R(f,g) = Σ_{|j−k|≤1} P_j f · P_k g`. The three terms partition the pairs `(k, j)` of block
indices into `k ≤ j − 2`, `j ≤ k − 2` and `|j − k| ≤ 1`, so their sum is
`Σ_{j,k} P_k f · P_j g = fg`; with `S_j = Σ_{k≤j} P_k` the adjacent pairs `|j − k| = 1` would be
counted twice, in a paraproduct and in `R`. Prove the paraproduct estimates
`‖T_f g‖_{𝒞^{β}} ≤ C‖f‖_∞‖g‖_{𝒞^β}` for every `β ∈ ℝ`,
`‖T_f g‖_{𝒞^{α+β}} ≤ C‖f‖_{𝒞^α}‖g‖_{𝒞^β}` for `α < 0`, and the resonant estimate
`‖R(f,g)‖_{𝒞^{α+β}} ≤ C‖f‖_{𝒞^α}‖g‖_{𝒞^β}` for `α + β > 0` (Bahouri–Chemin–Danchin, Theorems 2.82
and 2.85), hence the product map `𝒞^α × 𝒞^β → 𝒞^α` for `α < 0 < β` with `α + β > 0`, including
the local-in-time weighted versions that PDE, Part II uses. Products of two negative-regularity
fields are not supplied by this theorem; the enhanced Gaussian products of the singular
stochastic models are constructed in PDE, Part II.

- The decomposition is bilinear and the three terms are bounded as stated with constants
  depending on `d, α, β` and the cutoff.
- The commutator `[P_j, f]g` gains one derivative for Lipschitz `f`.

**Checks.**

- `f = g = exp(2πi ξ₀·x)`, `|ξ₀| = 2^j`, `j ≥ 1`: both are carried by the single block `P_j`
  (§7.1's first Check), and `fg = exp(4πi ξ₀·x)` has frequency `2^{j+1}`; the only nonzero term
  of `T_f g = Σ_m S_{m−1}f · P_m g` is `m = j`, and `S_{j−1}f = Σ_{k≤j−2} P_k f = 0`, so
  `T_f g = 0`, likewise `T_g f = 0`, and `R(f, g) = P_j f · P_j g = fg`: the resonant term
  carries the product, as it must for two fields at the same frequency.
- `f = 1`: `P_0 1 = 1` and `P_k 1 = 0` for `k ≥ 1`, so `S_{j−1}1 = 1` for `j ≥ 2` and `0` for
  `j ≤ 1`; hence `T_1 g = Σ_{j≥2} P_j g`, `T_g 1 = S_{−1}g · P_0 1 = 0`, and
  `R(1, g) = P_0 1 · (P_0 g + P_1 g) = P_0 g + P_1 g`; the three sum to `Σ_{j≥0} P_j g = g`. With
  the convention `S_j = Σ_{k≤j} P_k` one would get `T_1 g = Σ_{j≥1} P_j g` and the sum `g + P_1 g`,
  so this Check pins the convention.
- `α + β ≤ 0` is excluded: on `ℝ`, `f = g = |x|^{−1/2}` cut off at infinity lie in `𝒞^{−1/2}`, and
  their product `|x|^{−1}` is not locally integrable, so it is no distribution and the resonant
  series diverges; the theorem makes no claim at `α + β = −1`.
- The product `𝒞^{−1/4} × 𝒞^{1/2} → 𝒞^{−1/4}` on `ℝ`: for `f = |x|^{−1/4}` (cut off) and
  `g = |x|^{1/2}` (cut off), `fg = |x|^{1/4} ∈ 𝒞^{1/4} ⊆ 𝒞^{−1/4}`, consistent.

*Needs:* for the decomposition and the paraproduct bounds: §7.1's blocks and Bernstein, §7.2's
`𝒞^s`; for the resonant bound: §7.2's reconstruction of a sum of blocks with spectra in balls,
the `α + β > 0` summation; for the commutator estimate: §7.1 and the mean-value theorem.

### Examples

The acceptance examples of this layer are the single-frequency exponential for Bernstein and the
blocks; the constant `1` in both decompositions; the single-block Besov value `2^{js}‖P_j f‖_p`;
`δ₀ ∈ 𝒞^{−d}`; and the same-frequency product carried by the resonant term.

### Dependencies

Layer 2 (§2.1, §2.3) and §6.3; §1.7 for the Hölder identification; Mathlib's Fourier
multipliers and tempered distributions. Layer 8 and PDE, Part II consume this layer.

## Layer 8: Strichartz estimates (X1)

### 8.1 Dispersive kernels and the time-pairing engine (X1.1)

On `ℝ^d` with Lebesgue measure construct the unitary Schrödinger propagator `S(t) = exp(itΔ)`
on `L²` through its Fourier multiplier `exp(−4π²it|ξ|²)`, prove its group and strong-continuity
laws and the dispersive estimate `‖S(t)f‖_∞ ≤ (4π|t|)^{−d/2}‖f‖₁` for `t ≠ 0`, first for
Schwartz `f` and then by the bounded-operator extension (Tao, *Nonlinear Dispersive Equations*,
§2.2, the kernel `(4πit)^{−d/2}exp(i|x|²/(4t))`). Set `D = √(−Δ)` with multiplier `2π|ξ|` and
construct `W±(t) = exp(±itD)`; for each annular block `P_j` prove
`‖W±(t)P_j f‖_∞ ≤ C 2^{jd}(1 + 2^j|t|)^{−(d−1)/2}‖f‖₁` for `d ≥ 2`, a stationary-phase estimate
owned here (Tao, §2.2, estimate (2.19), printed p. 71); no unlocalized wave `L¹ → L^∞` bound is
inferred. Construct the
reusable `TT*` time-pairing argument for an `L²`-energy family with decay `|t − s|^{−σ}`: for
`q, r ≥ 2`, `σ`-admissibility is `1/q + σ/r = σ/2`, excluding `(q, r, σ) = (2, ∞, 1)` and
including the energy pair `(∞, 2)`; dual exponents use `1/∞ = 0`. Prove the non-endpoint bounds
by interpolation and fractional time integration (Hardy–Littlewood–Sobolev), and own the
endpoint proof: decompose the retarded bilinear pairing into Whitney rectangles with
`|t − s| ≈ 2^k`, prove the localized bilinear bounds at nearby exponents, and use bilinear real
interpolation and dyadic summation for the endpoint when `σ > 1` (Keel–Tao, *Amer. J. Math.*
120 (1998), Theorem 1.2, p. 956); Christ–Kiselev is not applied at equality of the time
exponents, and the retarded truncation lemma for strict inequalities is proved separately.

- `S(t)` commutes with Fourier multipliers, derivatives and the blocks of §7.1.
- The decay exponent `σ = d/2` for Schrödinger and `σ = (d−1)/2` for the frequency-localized
  wave propagator.

**Checks.**

- The multiplier `exp(−4π²it|ξ|²)`: with `Δ ↔ −4π²|ξ|²`, `exp(itΔ) ↔ exp(−4π²it|ξ|²)`, and
  the kernel `(4πit)^{−d/2}exp(i|x|²/(4t))` has modulus `(4π|t|)^{−d/2}`, which is the
  dispersive constant; a model without the `4π²` gives `(4π t)^{−d/2}` with the wrong kernel.
- Gaussian datum `f = exp(−π|x|²)` in `d = 1`: `S(t)f` is a complex Gaussian with
  `‖S(t)f‖_∞ = (1 + 16π²t²)^{−1/4}`, and `‖f‖₁ = 1`, so the bound `(4π|t|)^{−1/2}` holds with room
  for all `t ≠ 0` and is attained in rate as `t → ∞`.
- The excluded triple `(2, ∞, 1)`: in `d = 2`, Schrödinger has `σ = 1`, and the pair `(2, ∞)`
  is admissible in exponent but the estimate is false; the admissibility predicate excludes it
  and a predicate that admits it is refuted (Tao, §2.3, the remark after Theorem 2.3).
- `TT*` with the trivial family `U(t) = I` (`σ = 0`): the admissibility equation reads
  `1/q = 0`, so every pair `(∞, r)` with `r ≥ 2` is admissible in exponent; the engine's only
  content is the energy pair `(∞, 2)`, where it returns the identity `‖f‖_{L^∞L²} = ‖f‖₂`, because
  the family is `L²`-valued and a bound into `L^∞_t L^r_x` for `r > 2` has no `L²` input to come
  from. A predicate reading `σ = 0` as selecting `(∞, 2)` alone is refuted.

*Needs:* for the propagators and the dispersive estimates: Mathlib's Fourier transform on `L²`
(Plancherel), `FourierMultiplier`, and §7.1's blocks for the wave estimate; for the
non-endpoint `TT*` bounds: §2.2 interpolation and Hardy–Littlewood–Sobolev from §2.1 and §2.2;
for the endpoint: bilinear real interpolation, built here on §2.2's Riesz–Thorin.

### 8.2 Schrödinger Strichartz estimates (X1.2)

For every integer `d ≥ 1` call `(q, r)` admissible when `2 ≤ q, r ≤ ∞`, `2/q + d/r = d/2` and
`(q, r, d) ≠ (2, ∞, 2)`. For any two admissible pairs `(q, r)`, `(q̃, r̃)` and every interval
`I = [0, T]`, `0 < T ≤ ∞`, construct the mild solution of `i∂_t u + Δu = F`, `u(0) = f`, with the
Duhamel convention `u = S(t)f − i∫_0^t S(t − s)F(s) ds`, and prove
`‖u‖_{L^q(I;L^r)} ≤ C(‖f‖₂ + ‖F‖_{L^{q̃'}(I;L^{r̃'})})` with `C` independent of `T` (Tao,
Theorem 2.3, printed pp. 74–75; Keel–Tao, Theorem 1.2). Construct by completion of smooth data
and forcing, prove the distributional equation, `C(I; L²)` when the forcing is in the stated
dual Strichartz space, and uniqueness in the energy and Strichartz class through the Duhamel
identity. Include the `d ≥ 3` endpoint `(2, 2d/(d−2))`, the `d = 1` pair `(4, ∞)` and the energy
pair, and the full-line homogeneous estimate. Commutation with Bessel and Fourier derivatives
gives the regularity-shifted estimates on their exact domains.

- The admissible pairs form the segment of the line `2/q + d/r = d/2` between `(∞, 2)` and the
  endpoint, closed except at `(2, ∞)` in `d = 2`.
- Tao's text uses `Δ/2`; the time rescaling `t ↦ t/2` converts his constants to the convention
  here.

**Checks.**

- `d = 1`, `(q, r) = (4, ∞)`: `2/4 + 1/∞ = 1/2 = d/2`, admissible; `d = 3`, `(2, 6)`:
  `1 + 3/6 = 3/2`, the endpoint; `d = 2`, `(2, ∞)`: `1 + 0 = 1 = d/2` in exponent but excluded.
- The energy pair `(∞, 2)` gives `‖u‖_{L^∞L²} ≤ ‖f‖₂ + ‖F‖_{L¹L²}`, the unitary energy identity
  plus Minkowski, with `C = 1`; a constant below `1` is refuted by `F = 0`.
- Scaling: `u_λ(x,t) = u(λx, λ²t)` solves the same equation; `‖u_λ‖_{L^qL^r} = λ^{−d/r − 2/q}‖u‖`
  and `‖f_λ‖₂ = λ^{−d/2}‖f‖₂`, equal exactly on the admissible line, so no other line of
  exponents admits a `T`-independent estimate.
- `F = 0`, `f` the Gaussian of §8.1 in `d = 1`: `‖S(t)f‖_∞ ≈ (16π²t²)^{−1/4}` is in `L⁴_t`
  exactly, since `∫ (1 + 16π²t²)^{−1} dt < ∞`, matching `(4, ∞)`.

*Needs:* §8.1; §7.2 for the regularity-shifted statements; Mathlib Bochner `Lp` of
Banach-valued functions.

### 8.3 Wave Strichartz estimates (X1.3)

For `d ≥ 2` let `q, r ≥ 2` satisfy `1/q + (d−1)/(2r) ≤ (d−1)/4`, excluding `(q, r, d) = (2, ∞, 3)`,
and put `s(q, r) = d/2 − d/r − 1/q`. For `r < ∞` prove the full-line homogeneous bound
`‖W±(t)f‖_{L^q_t L^r_x} ≤ C‖f‖_{Ḣ^s}` (Tao, Theorem 2.6, printed pp. 77–79; the energy pair has
`s = 0`), constructing the Littlewood–Paley summation with `q, r ≥ 2` rather than interchanging
an `L^∞` norm with a square sum. At `r = ∞` retain the endpoint-space bound with `Ḃ^s_{2,1}` on
the right, including `(∞, ∞)` with `s = d/2`; the false embedding `Ḣ^{d/2} → L^∞` is not
asserted. The endpoint means `q = 2` for `d ≥ 4` and finite `r = 2(d−1)/(d−3)`, handled by §8.1,
not the excluded `d = 3` pair. For `∂_t²u − Δu = F` with data `(f, g)`, use
`u = cos(tD)f + D^{−1}sin(tD)g + ∫_0^t D^{−1}sin((t−s)D)F(s) ds`, and prove, for all admissible
pairs including the spatial-infinity pairs with their Besov summation, the retarded bound

    ‖u‖_{L^q([0,T];L^r)} ≤ C[‖f‖_{Ḃ^s_{2,1}} + ‖g‖_{Ḃ^{s−1}_{2,1}} + Σ_j 2^{j(s+s̃−1)}‖P_j F‖_{L^{q̃'}([0,T];L^{r̃'})}]

with data and forcing in the completed homogeneous classes, convergence of the dyadic series
defining the solution, and `C` independent of `T`: first the frequency-localized estimates,
then the retarded time bounds and reconstruction. Export the finite-`r` square-function
improvements where the mixed norms justify them, without replacing the displayed `ℓ¹` bound by
an endpoint Sobolev assertion. Prove energy uniqueness and agreement with classical solutions
for smooth data. Treat the one-dimensional wave equation separately by d'Alembert's formula
with its energy and finite-time bounds; it has no positive dispersive decay exponent.

- The wave-admissible region is the closed triangle in the `(1/q, 1/r)` plane cut by the
  stated line, minus the one excluded vertex.
- `s(q, r)` is the scaling-critical regularity: `u_λ = u(λx, λt)` fixes the estimate exactly
  when the Sobolev index is `s(q, r)`.

**Checks.**

- The energy pair `(∞, 2)`: `s = d/2 − d/2 − 0 = 0` and the estimate is the energy identity
  `‖W±(t)f‖₂ = ‖f‖₂` with `C = 1`.
- `d = 3`, `(q, r) = (2, ∞)`: `1/2 + 1/∞ = 1/2 = (d−1)/4` lies on the boundary line but is the
  excluded Knapp-type pair; `d = 4`, `(2, 6)`: `1/2 + 3/12 = 3/4 = (d−1)/4`, the admissible
  endpoint with `r = 2(d−1)/(d−3) = 6` and `s = 2 − 4/6 − 1/2 = 5/6`.
- `d = 1`: the dispersive exponent `(d−1)/2` is `0`, `W±(t)f(x) = f(x ∓ t)` has
  `‖W±(t)f‖_∞ = ‖f‖_∞` with no decay, so no Strichartz gain exists and d'Alembert's formula is
  the right statement.
- `Ḣ^{d/2} ⊄ L^∞`: `f = log log(1/|x|)` cut off in `d = 2` lies in `Ḣ^1` and is unbounded, so the
  `(∞, ∞)` bound must use `Ḃ^{d/2}_{2,1}`, which `f` is not in, since its block norms `2^j‖Ṗ_j f‖₂`
  are not summable.

*Needs:* §8.1; §7.2 homogeneous Besov spaces; §7.1 blocks.

### Examples

The acceptance examples of this layer are the Gaussian under the Schrödinger flow, the
admissibility computations in `d = 1, 2, 3, 4`, the scaling check on the admissible line, and
the one-dimensional wave equation without dispersion.

### Dependencies

Layer 7 and §2.1–§2.3; Mathlib's `L²` Fourier theory and Bochner spaces. Layer 9 does not
depend on this layer.

## Layer 9: quasilinear elliptic existence by a compact map (X2)

### 9.1 Global linear input (X2.1)

Let `Ω ⊂ ℝ^d` be a nonempty bounded `C^{1,1}` domain, `d ≥ 1`, defined by the Lipschitz predicate
of §1.6 with `C^{1,1}` graph functions; fix `q > max(1, d/2)`, `s > max(2, d)` and
`0 < β < min(α_DG, 2 − d/q, 1 − d/s, 1)`, where `α_DG` is a boundary De Giorgi exponent proved
uniform over the class. For measurable real matrices `a` with `ξ·a(x)ξ ≥ λ|ξ|²` and `‖a(x)‖ ≤ M`
construct the weak Dirichlet solution of `−div(a∇u) = f + div F` with trace `g`, for
`f ∈ L² ∩ L^q`, `F ∈ L^s` and `g` admitting a `C¹` bounded extension to `Ω̄`, by §4.2's lifting
(Lax–Milgram on `u − g ∈ H¹₀`), and prove the global estimate
`‖u‖_{C^β(Ω̄)} ≤ C(‖g‖_{C¹} + ‖f‖₂ + ‖f‖_q + ‖F‖_s)` with `C` depending on `d, Ω, λ, M, q, s, β`
(Gilbarg–Trudinger, Theorem 8.29): flatten finitely many boundary charts, subtract `g`, prove
the boundary Caccioppoli and level-set decay (or the reflected zero-trace divergence
equation), and combine the forced interior oscillation estimate of §5.4 with a finite covering.
Include the `d = 1` direct energy and interval-embedding argument. Prove continuous dependence
in `H¹` on uniform coefficient changes and data, and identify the continuous representative and
its boundary trace.

- The estimate is uniform over the coefficient class with fixed `λ, M`.
- The solution map is affine in `(f, F, g)` for fixed `a`.

**Checks.**

- `d = 1`, `Ω = (0,1)`, `a = 1`, `f = 1`, `F = 0`, `g = 0`: `u = x(1−x)/2`, `‖u‖_{C^β} ≤ 1`, and
  the `C¹` norm of `g` is `0`.
- The exponent's dependence on `q` in `d = 3`: `f = |x|^{−γ}` on the unit ball lies in `L^q`
  exactly for `γq < 3`, and the radial solution of `−Δu = f` has `|∇u| ≈ |x|^{1−γ}`, so `u` is
  `(2 − γ)`-Hölder at best; as `γ ↑ 3/q` this exponent decreases to `2 − 3/q`, which tends to
  `0` as `q ↓ 3/2`, matching the bound `β < 2 − d/q` and excluding `q ≤ d/2`.
- The boundary estimate needs the boundary: on the slit disk the harmonic function
  `r^{1/2}sin(θ/2)` with boundary values of class `C¹` away from the tip is only `1/2`-Hölder,
  and the `C^{1,1}` hypothesis excludes the slit.
- Continuous dependence: perturbing `a = 1` to `a = 1 + ε` on `(0,1)` changes `u = x(1−x)/2` to
  `u/(1 + ε)`, an `H¹` change of order `ε`.

*Needs:* §1.6 Lipschitz domains and traces; §4.2; §5.4; §1.4 embeddings.

### 9.2 The nonlinear map and the homotopy (X2.2)

Let `A : Ω̄ × ℝ → Mat(d, ℝ)` be continuous, uniformly bounded and coercive with the same `λ, M`,
and uniformly Lipschitz in the second variable. For `v ∈ C(Ω̄)` define `T(v)` as §9.1's solution
with `a(x) = A(x, v(x))` and fixed `f, F, g`; construct `T` as an actual map `C(Ω̄) → C(Ω̄)`.
Uniform convergence of `v` gives uniform convergence of `a`; subtracting the two weak equations
and using coercivity gives `H¹` convergence, and the uniform `C^β` estimate with Arzelà–Ascoli
upgrades it to `C(Ω̄)` convergence, so `T` is continuous and maps every set into one fixed
bounded `C^β` ball, hence a sufficiently large closed convex sup-norm ball into itself.
Consume BanachAlgebras A8 (the real compact-map Schauder theorem, which consumes the
finite-dimensional Brouwer theorem of AlgebraicTopology Stage 2, item 7) to obtain `u ∈ H¹`
with `u − g ∈ H¹₀` and `∫ A(x,u)∇u·∇φ = ∫ fφ − ∫ F·∇φ` for every `φ ∈ H¹₀`, with continuous
representative in `C^β(Ω̄)` and the same bound. Export the Leray–Schauder realization: solutions
of `u = θT(u)`, `θ ∈ [0,1]`, solve the linear equation with right side `θ(f + div F)` and boundary
`θg`, so the estimate is uniform in `θ`; derive the Leray–Schauder adapter from the same
compact-map theorem by choosing `R` larger than every homotopy solution norm and applying
Schauder to the radial truncation `v ↦ min(1, R/‖T(v)‖)T(v)` on the `R`-ball, excluding a
boundary fixed point with truncation factor below `1` by the homotopy bound. No degree theory
is a premise. Compactness is not inferred from an unspecified quasilinear operator and
uniqueness is not claimed for arbitrary `A(x, u)`.

- `T` maps bounded sets to relatively compact sets of `C(Ω̄)`.
- The fixed-point set is closed and nonempty.

**Checks.**

- `A(x, u) = 1 + u²/(1 + u²)` on `(0,1)`, `f = 1`, `F = 0`, `g = 0`: `A` is bounded between `1`
  and `2` and Lipschitz in `u`; for every `v`, the solution of `−(a u')' = 1`, `u(0) = u(1) = 0`,
  with `a = A(·, v) ≥ 1` is `u(x) = ∫_0^x (c − s)/a(s) ds` with `c = ∫_0^1 (s/a) ds / ∫_0^1 (1/a) ds ∈ [0,1]`,
  so `|u| ≤ ∫_0^1 |c − s| ds ≤ 1/2`; hence `T` maps the ball of radius `1/2` of `C[0,1]` into
  itself and Schauder applies.
- In `d = 1` with `A = A(u)` depending on `u` alone, the substitution `w = Φ(u)`, `Φ' = A > 0`,
  turns the problem into the linear `−w'' = f`, so the solution is unique there; the theorem
  claims no uniqueness in general because no such substitution exists for `A(x, u)` in
  `d ≥ 2`.
- The radial truncation at `R`: for `‖T(v)‖ ≤ R` the truncated map equals `T`, and a fixed
  point `v` with `‖v‖ = R` and factor `θ = R/‖T(v)‖ < 1` would solve `v = θT(v)`, which the
  homotopy bound `‖v‖ < R` excludes.
- `θ = 0`: the homotopy equation `u = 0` has the solution `0`, which is the start of the
  Leray–Schauder path.

*Needs:* §9.1; BanachAlgebras Layer 8; AlgebraicTopology Stage 2, item 7; Mathlib Arzelà–Ascoli.

### 9.3 Higher regularity and parameter families (X2.3)

Prove continuity and compactness uniformly for parameter families `A_η, f_η, F_η, g_η` with
the common bounds and uniform data convergence, producing a compact solution set and the
upper-semicontinuity conclusion, not a continuous single-valued solution map absent
uniqueness. For a `C^{2,α}` domain, `A` of class `C^{1,α}` jointly on each bounded `u`-range,
`f ∈ C^α`, `F ∈ C^{1,α}` and `g ∈ C^{2,α}`, bootstrap the constructed weak solutions to `C^{2,α}`:
first `C^β` gives Hölder coefficients, §5.3's divergence-form Schauder theory gives `C^{1,β'}`
for a positive `β'`, the non-divergence rewriting and §5.6 give `C^{2,β'}`, and composition with
further Schauder steps yields the stated `α`; own the global boundary adapters of §5.3 and §5.6,
keeping constants on the bounded `u`-range and proving the composition and chain rules.
Uniqueness is a separate conclusion only in the linear case or under an explicitly proved
strong-monotonicity estimate for the nonlinear weak operator on `H¹₀`; it is not a consequence
of Schauder or Leray–Schauder existence.

- The solution set depends upper-semicontinuously on the parameters.
- Under strong monotonicity the solution is unique and depends Lipschitz-continuously on the
  data in `H¹`.

**Checks.**

- `A` constant in `u`: the family is linear, the solution set is a point and the bootstrap
  recovers the linear `C^{2,α}` theory of §5.6.
- `A(x,u) = 1 + u²` on `(0,1)`, `g = 0`, `f = 1`: the flux `(1 + u²)u'` is monotone in `u'` for
  fixed `u` but the operator is not strongly monotone in `u`; the Check records that the
  uniqueness clause does not apply without the estimate.
- Bootstrap exponent bookkeeping with `A ∈ C^{1,α}`: `u ∈ C^β` gives `a = A(·, u) ∈ C^{β}` (a
  Lipschitz function of a `C^β` function); §5.3 gives `u ∈ C^{1,β}`; then
  `∂a = A_x + A_u u' ∈ C^{min(α,β)}`, so `a ∈ C^{1,min(α,β)}` and §5.6 gives `u ∈ C^{2,min(α,β)}`;
  finally `u' ∈ C^{1,·}` makes `∂a ∈ C^{α}`, so `a ∈ C^{1,α}` and `u ∈ C^{2,α}`.
- A family `A_η → A` uniformly with solutions `u_η`: every limit point of `u_η` is a solution for
  `A`, and the set of such limit points is compact in `C(Ω̄)` by the uniform `C^β` bound.

*Needs:* §9.2; §5.3; §5.6; §1.6 `C^{2,α}` domains.

### Examples

The acceptance examples of this layer are the interval problem with `A = 1 + u²/(1+u²)`, the
radial truncation argument, and the exponent bookkeeping of the bootstrap in `d = 1`.

### Dependencies

Layers 1, 4 and 5 (§5.3, §5.4, §5.6); BanachAlgebras A8 and AlgebraicTopology Stage 2, item 7;
Mathlib Arzelà–Ascoli. Layer 8 is not used.

## Downstream consumers

- **GeometricMeasureTheory** G3–G6 consumes §1.1–§1.3 (weak derivatives, Sobolev spaces, density,
  Fourier comparison), §1.5–§1.6 (Poincaré, the Lipschitz-domain predicate, the graph surface
  measure, trace and extension).
- **PseudodifferentialOperators** Layer 5 consumes §1.3–§1.7 (weak derivatives, trace,
  extension, embeddings, Hölder spaces), §2.1–§2.3 (maximal function, Riesz–Thorin, multiplier
  estimates) and §7.1–§7.2 (the Euclidean dyadic partition and Besov carrier, whose
  single-block value `2^{js}‖P_j f‖_p` its interface reproduces).
- **StochasticCalculus** consumes §2.1 (the maximal function), §3.1 and §3.4 (mean values,
  Dirichlet and Poisson theory), and Layers 3 and 6 for deterministic Dirichlet and parabolic
  inputs.
- **NoncommutativeIntegration** consumes the scalar Riesz–Thorin theorem of §2.2.
- **VariationalMethods** uses Tau Ceti's Dirichlet spectrum as an example and consumes nothing
  stated here.
- **PDE, Part II** consumes Layer 6 (the heat semigroup and the parabolic estimates) and
  Layer 7 (Besov spaces and paraproducts) for the cylindrical stochastic integral, Krylov's
  `Lᵖ` theory and the two-dimensional singular stochastic models.

## References

- L. C. Evans, *Partial Differential Equations*, 2nd ed., Graduate Studies in Mathematics 19,
  AMS, 2010: Sobolev spaces (Chapter 5), second-order elliptic equations (Chapter 6), parabolic
  equations and Galerkin (Chapter 7), harmonic functions (Chapter 2).
- D. Gilbarg, N. S. Trudinger, *Elliptic Partial Differential Equations of Second Order*,
  2nd ed., Springer, 1983: maximum principles (Chapter 3), Poisson's equation and Schauder theory
  (Chapters 4 and 6), Sobolev spaces (Chapter 7), De Giorgi–Nash–Moser (Chapter 8), `Lᵖ` theory,
  Aleksandrov–Bakelman–Pucci and Krylov–Safonov (Chapter 9).
- G. Leoni, *A First Course in Sobolev Spaces*, Graduate Studies in Mathematics 105, AMS,
  2009: Sobolev functions of one variable (Chapter 7).
- S. Axler, P. Bourdon, W. Ramey, *Harmonic Function Theory*, 2nd ed., Graduate Texts in
  Mathematics 137, Springer, 2001, Theorem 3.4: Harnack's inequality on the ball with the sharp
  Poisson-kernel constant.
- J.-P. Demailly, *Complex Analytic and Differential Geometry*, open book, version of 21 June 2012,
  [author's page](https://www-fourier.univ-grenoble-alpes.fr/~demailly/manuscripts/agbook.pdf):
  upper semicontinuous subharmonic functions (Chapter I, §4: Theorem-Definition 4.12, Lemma 4.13,
  the maximum principle 4.14, Theorems 4.17–4.18, Corollary 4.19, Propositions 4.21–4.22).
- L. Hörmander, *The Analysis of Linear Partial Differential Operators I*, 2nd ed., Grundlehren der
  mathematischen Wissenschaften 256, Springer, 1990: Hartogs' lemma for subharmonic functions
  (Theorem 4.1.9).
- P. Grisvard, *Elliptic Problems in Nonsmooth Domains*, Pitman, 1985: Lipschitz domains
  (Definition 1.2.1.1).
- H. Brezis, *Functional Analysis, Sobolev Spaces and Partial Differential Equations*,
  Universitext, Springer, 2011: boundary value problems in one dimension (§8.4), the variational
  Neumann problem and the Fredholm alternative (§9.5), Dirichlet eigenfunctions (§9.8), and the
  Problems.
- S. Bauer, D. Pauly, M. Schomburg, *The Maxwell compactness property in bounded weak Lipschitz
  domains with mixed boundary conditions*, SIAM J. Math. Anal. 48 (2016), 2912–2943,
  arXiv:1511.06697 (page numbers refer to the arXiv version): strong and weak Lipschitz pairs,
  the trace characterization of §1.8 for `p = 2` in dimension three (Lemma 3.1) and
  Poincaré–Friedrichs (Theorem 4.8).
- M. Giaquinta, L. Martinazzi, *An Introduction to the Regularity Theory for Elliptic Systems,
  Harmonic Maps and Minimal Graphs*, 2nd ed., Edizioni della Normale, 2012: Campanato spaces
  (Chapter 5), Gehring's lemma (Chapter 6).
- E. M. Stein, *Singular Integrals and Differentiability Properties of Functions*, Princeton,
  1970: the maximal function (Chapter I), singular integrals (Chapter II), multipliers
  (Chapter IV), Bessel potentials and Sobolev spaces (Chapter V), extension (Chapter VI).
- E. M. Stein, *Harmonic Analysis: Real-Variable Methods, Orthogonality, and Oscillatory
  Integrals*, Princeton, 1993: Calderón–Zygmund operators (Chapter VII).
- L. Grafakos, *Classical Fourier Analysis*, 3rd ed., Graduate Texts in Mathematics 249,
  Springer, 2014: interpolation (§1.3), the maximal function (§2.1), the Calderón–Zygmund
  decomposition and singular integrals (§5.3), vector-valued inequalities (§5.6), multipliers
  and Littlewood–Paley theory (§6.1–§6.2); *Modern Fourier Analysis*, 3rd ed., Graduate Texts in
  Mathematics 250, Springer, 2014: BMO and John–Nirenberg (§3.1).
- F. W. Gehring, *The `Lᵖ`-integrability of the partial derivatives of a quasiconformal
  mapping*, Acta Math. 130 (1973), 265–277, Lemma 3 (the reverse-Hölder lemma).
- R. R. Coifman, R. Rochberg, G. Weiss, *Factorization theorems for Hardy spaces in several
  variables*, Ann. of Math. 103 (1976), 611–635, Theorem I (the commutator theorem).
- D. Sarason, *Functions of vanishing mean oscillation*, Trans. Amer. Math. Soc. 207 (1975),
  391–405, Theorem 1.
- C. Rosales, [*Generalizing Hopf's boundary point lemma*](https://arxiv.org/abs/1806.07003),
  arXiv:1806.07003, Theorem 4.1 (preprint p. 9) and Remark 4.2 (p. 13), with the standing
  `n ≥ 2` of its Section 2 (p. 2).
- S. Armstrong, J. Kempe, [*Formalization of De Giorgi–Nash–Moser theory in
  Lean*](https://arxiv.org/abs/2604.05984), arXiv:2604.05984, with the accompanying
  [`scottnarmstrong/DeGiorgi`](https://github.com/scottnarmstrong/DeGiorgi) repository
  (Apache-2.0): the inverse-coercivity definition `EllipticCoeff`, its derived upper bounds
  `quadratic_upper` and `mixed_bound` with the same `Λ`, and `holder_Moser` in
  `DeGiorgi/Holder/PublicEstimate.lean`, the unit-ball, `λ = 1`, `n ≥ 3` statement that §5.4
  reconciles.
- N. G. Meyers, [*An `Lᵖ`-estimate for the gradient of solutions of second order elliptic
  divergence equations*](https://www.numdam.org/item/ASNSP_1963_3_17_3_189_0/), Ann. Scuola
  Norm. Sup. Pisa (3) 17 (1963), 189–206: Theorem 1 (p. 198), Theorem 2 (p. 200), the planar
  example (§5, p. 204).
- F. Chiarenza, M. Frasca, P. Longo, [*Interior `W^{2,p}` estimates for nondivergence elliptic
  equations with discontinuous coefficients*](https://hdl.handle.net/11568/17627), Ricerche
  Mat. 40 (1991), 149–168, and [*`W^{2,p}`-solvability of the Dirichlet problem for nondivergence
  elliptic equations with VMO coefficients*](https://doi.org/10.2307/2154379), Trans. Amer. Math.
  Soc. 336 (1993), 841–853, Theorem 4.4 under assumption (A) (Section 4, p. 850: bounded
  `Ω ⊆ ℝⁿ` with `n ≥ 3`, `∂Ω ∈ C^{1,1}`, symmetric `a ∈ VMO ∩ L^∞(ℝⁿ)`): the interior estimate
  and the `n ≥ 3` global `C^{1,1}`-boundary theory of §5.7.
- N. V. Krylov, [*Parabolic and elliptic equations with VMO
  coefficients*](https://arxiv.org/abs/math/0511731), Comm. Partial Differential Equations 32
  (2007), 453–475, Theorems 2.6 and 2.8: the whole-space `W^{2,p}` and `W^{1,p}` estimates with
  VMO coefficients in every dimension, the dimension-free inputs of §5.2 and §5.7.
- N. G. Meyers, J. Serrin, *H = W*, Proc. Nat. Acad. Sci. U.S.A. 51 (1964), 1055–1056, and
  R. A. Adams, J. J. F. Fournier, *Sobolev Spaces*, 2nd ed., Academic Press, 2003, Theorem 3.17:
  smooth density in `W^{k,p}(Ω)` on an arbitrary open set for finite `p`.
- G. Di Fazio, [*`Lᵖ` estimates for divergence form elliptic equations with discontinuous
  coefficients*](https://www.iris.unict.it/handle/20.500.11769/2040), Boll. Un. Mat. Ital. (7)
  10-A (1996), 409–420, and P. Auscher, M. Qafsaoui, [*Observations on `W^{1,p}` estimates for
  divergence elliptic equations with VMO coefficients*](https://www.bdim.eu/item?id=BUMI_2002_8_5B_2_487_0),
  Boll. Un. Mat. Ital. (8) 5-B (2002), 487–509: the commutator method and its non-symmetric,
  `C¹`-boundary refinement in §5.2.
- G. M. Lieberman, *Second Order Parabolic Differential Equations*, World Scientific, 1996:
  maximum principles (Chapter 2), constant-coefficient Hölder estimates (Chapter 4), Schauder
  theory (Chapter 5).
- A. Lunardi, [*Linear and nonlinear diffusion problems*](https://people.dmi.unipr.it/alessandra.lunardi/LectureNotes/Cortona2004.pdf),
  Cortona lecture notes (2004), Corollary 4.2.10: the whole-space heat Cauchy problem in
  parabolic Hölder spaces; Chapter 3 supplies the interpolation framework.
- H. Bahouri, J.-Y. Chemin, R. Danchin, *Fourier Analysis and Nonlinear Partial Differential
  Equations*, Grundlehren 343, Springer, 2011: Bernstein's lemma (Lemma 2.1), Besov spaces
  (Definitions 2.15 and 2.68, Propositions 2.71 and 2.76), paraproducts (Theorems 2.82 and
  2.85).
- T. Tao, [*Nonlinear Dispersive Equations: Local and Global Analysis*](https://www.math.ucla.edu/~tao/preprints/chapter.pdf),
  CBMS Regional Conference Series 106, AMS, 2006: the Schrödinger dispersive estimate (§2.2),
  Strichartz estimates for Schrödinger (Theorem 2.3, printed pp. 74–75) and wave (Theorem 2.6,
  printed pp. 77–79).
- M. Keel, T. Tao, *Endpoint Strichartz estimates*, Amer. J. Math. 120 (1998), 955–980,
  Theorem 1.2 (p. 956): the abstract endpoint Strichartz theorem.
- The [Carleson project](https://github.com/fpvandoorn/carleson) (van Doorn–Thiele): the Lean
  formalization of the maximal function, Vitali covering and Calderón–Zygmund machinery to
  follow in Layer 2.

## Acknowledgements

This roadmap builds on discussions on the [Lean Zulip](https://leanprover.zulipchat.com/):

- [#AI authored projects > De Giorgi–Nash–Moser](https://leanprover.zulipchat.com/#narrow/channel/583339-AI%20authored%20projects/topic/De%20Giorgi%E2%80%93Nash%E2%80%93Moser),
  the De Giorgi–Nash–Moser formalization experiment that informed the regularity target, with
  Filippo A. E. Nuccio, Przemek Chojecki, and others.
- [#mathlib4 > PDE Theory](https://leanprover.zulipchat.com/#narrow/channel/287929-mathlib4/topic/PDE%20Theory)
  (Anatole Dedecker, Michael Rothgang, Filippo A. E. Nuccio, Aditya Ramabadran), scoping the
  PDE theory to build on top of Mathlib's analysis stack.
- [#new members > elliptic PDEs](https://leanprover.zulipchat.com/#narrow/channel/113489-new%20members/topic/elliptic%20PDEs),
  discussing prerequisites for formalizing elliptic PDEs.
