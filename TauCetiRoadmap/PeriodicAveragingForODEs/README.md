# Roadmap: Periodic averaging for ordinary differential equations

**Summary.** This roadmap develops periodic means, periodic primitives, and quantitative
first-order averaging for ordinary differential equations on finite-dimensional real
normed spaces. For a continuous periodic vector field that is continuously differentiable
in the state, with globally bounded field and state derivative, solutions of
`x' = f(t/ε,x)` stay within `C ε` of the averaged equation on each fixed finite time
interval. The constant is independent of positive ε and the initial fast phase.
The comparison theorem also applies to nonperiodic fields with a uniformly bounded
corrector and state derivative. Periodicity supplies these bounds in the main application.
The development constructs the corrector and proves the estimate; it also treats
bounded perturbations and removes large, additive, mean-zero periodic forcing exactly.

Mathlib's interval integrals supply the mean and primitive, and its Grönwall
results supply trajectory comparison. DiracScatteringAndNonlinearFourierTransform
supplies nonlinear Carathéodory existence and uniqueness; Tau Ceti's global
autonomous ODE API supplies the averaged flow. The resulting theorems support
periodically forced mechanics, rapid orientation dynamics and multiscale models.
AsymptoticExpansions shares the order-symbol vocabulary; no asymptotic-series
machinery is required for this first-order nonlinear averaging theorem.

Layer 1 develops means and primitives. Layer 2 establishes the solution and
parameter-integral interfaces. Layer 3 constructs the corrector and proves an
explicit averaging bound. Layer 4 handles perturbations, time rescaling and large
additive forcing. Layer 5 supplies symmetry and harmonic examples.

## Conventions

Use real time, a period `P > 0`, and a finite-dimensional real normed space `E`.
The mean and primitives in Layer 1 work more generally in real Banach spaces.
Integrals are Bochner interval integrals with Lebesgue measure. Use Mathlib's
`MeasureTheory.average` on `volume.restrict (Set.Ioc 0 P)`, written `mean P h`
here; prove the bridge `mean P h = P⁻¹ • ∫ τ in 0..P, h τ`. Require integrability wherever a theorem
uses linearity; the totalized integral's value on a nonintegrable function is
never interpreted as a meaningful average.

For a field `f : ℝ → E → E`, periodicity means `f (τ+P) x = f τ x` for every
τ,x. Its state derivative is `Dₓf τ x : E →L[ℝ] E`. The principal regularity
hypotheses are joint continuity of f and Dₓf, existence of this state derivative
everywhere, and constants `M,L ≥ 0` with `‖f τ x‖ ≤ M` and `‖Dₓf τ x‖ ≤ L`
for all τ,x. No time derivative of f is required. These global hypotheses are
part of the theorem, not tacit conclusions from periodicity in time.

Use `HasDerivAt`, `HasFDerivAt`, `Function.Periodic`, `LipschitzWith`, and
`ContinuousLinearMap`. Use ordinary inequalities for explicit bounds and
`Asymptotics.IsBigO` for the derived order statements. Solutions are curves in
the existing ODE API, with initial value at time zero. Translated starting
times follow by time translation. The fast phase α is arbitrary and real.

## Layer 1: Means and periodic primitives

*Needs (PA1.1):* Mathlib normalized averages and Bochner interval integrals.

**PA1.1 — Mean API.** Specialize the existing normalized average. Reuse its
additivity, scalar and constant lemmas and prove the periodic-interval interface
and continuous-linear-map compatibility on interval-integrable functions, the mean
of a constant, invariance under a shift of the integration interval for periodic
functions, and invariance under positive rescaling of the time variable and
period together. Prove `‖mean P h‖ ≤ P⁻¹ * ∫₀ᴾ ‖h τ‖` and hence the bound M
when `‖h τ‖ ≤ M`. Prove continuity of the mean under uniform convergence on
one period and its Lipschitz dependence on a parameter whenever the integrand
has a uniform parameter Lipschitz bound.

*Needs (PA1.2):* PA1.1; the fundamental theorem of calculus and periodic interval integrals.

**PA1.2 — Primitive and solvability.** For continuous P-periodic h, define
`Q h τ = ∫ s in 0..τ, h s - mean P h`. Prove differentiability, Q(0)=0,
P-periodicity and `‖Q h τ‖ ≤ 2 P M` for all real τ when `‖h‖ ≤ M`.
For mean-zero h the sharper `P M` bound also holds. Prove that a continuous
periodic h admits a differentiable P-periodic primitive if and only if its
mean is zero. Prove uniqueness of primitives up to a constant. Subtracting the
mean of Q gives the unique zero-mean periodic primitive; prove all of these
claims for vector-valued h as well as real h.

*Needs (PA1.3):* PA1.1–PA1.2; interval changes of variables.

**PA1.3 — Symmetry.** If `h(τ+P/2)=-h(τ)`, prove mean h=0 and that its centered
primitive has the same antiperiodicity. Show that the arbitrary primitive need
not be antiperiodic. Establish mean-zero consequences for continuous functions
odd about a phase, and the half-period integration rules needed to use these
symmetries. These statements concern functions, not hydrodynamic assertions
about which swimmer geometry realizes them.

## Layer 2: Parameter integrals and complete trajectories

*Needs (PA2.1):* PA1.1; parametric integration and TauCeti.flowOfLipschitz.

**PA2.1 — Averaged field.** Set `f̄(x)=mean P (fun τ => f τ x)`. Under the
principal hypotheses prove joint continuity of the state derivative under the
integral, `D f̄(x)=mean P (fun τ => Dₓf τ x)`, `‖f̄ x‖ ≤ M` and global
L-Lipschitz continuity of f̄. Derive the latter both from the derivative bound
and, in a separate version, directly from a uniform Lipschitz bound on f.
Use the existing `TauCeti.flowOfLipschitz` of the averaged field as its native
`Flow ℝ E`. Reuse its joint continuity, derivative, uniqueness, flow laws and
initial-data estimates. PA2.1 owns the averaged field and its bounds and
derivative formula, not a second generic flow or compatibility construction.

*Needs (PA2.2):* DiracScatteringAndNonlinearFourierTransform §1.7; the fundamental theorem of calculus.

**PA2.2 — Time-dependent solutions.** For a jointly continuous time-dependent
field bounded by M and globally L-Lipschitz in its state uniformly in time,
specialize DiracScatteringAndNonlinearFourierTransform §1.7 with `I=ℝ`,
constant modulus L and majorant M to obtain the unique continuous solution of
the integral equation through every initial value. This holds on a real Banach
space; finite dimensionality is not required. Joint continuity makes
`s↦f(s,x(s))` continuous, so the fundamental theorem of calculus gives the
pointwise derivative. Derive the bounded-field displacement estimate
`‖x(t)-x(s)‖ ≤ M |t-s|`. Supply this result for f(α+t/ε,x), ε>0, and for
bounded continuous Lipschitz perturbations. PA2.2 owns this specialization,
the displacement estimate and the derivative-predicate packaging, not the
general existence, uniqueness, step-gluing or endpoint-extension construction.
The existing `TauCeti.timeDependentFlow` covers globally Lipschitz suspended
fields `(t,x)↦(1,f(t,x))`; the theorem here needs only continuity in time.
State the resulting trajectory theorem using Mathlib's `IsIntegralCurve`
and give the pointwise `HasDerivAt` form by its definition. Use
`IsIntegralCurveOn` for interval restrictions, retaining one-sided endpoint
derivatives where needed. No new private solution predicate is introduced.

## Layer 3: Corrector and quantitative averaging

Source: Sanders–Verhulst–Murdock §2.8, Theorem 2.8.1 (pp.31–32) for
first-order averaging and Lemma 2.8.4, equations (2.8.10)–(2.8.11)
(pp.34–35), for the periodic primitive of the zero-mean oscillatory field.
For PA3's zero-at-origin corrector choose κ¹=0, the choice used for the lemma's
2LT Lipschitz bound. The centered primitive in PA1 is the different gauge
discussed after the lemma on p.35. Their weak-field time
variable is rescaled as in PA4.2. PA3 uses a corrected approximate trajectory
without inverting the near-identity map; the explicit constants below are
derived from the stated global M,L bounds, not quoted from the textbook.

*Needs (PA3.0):* Mathlib `hasStrictFDerivAt_uncurry_coprod`, chain rules and
approximate-trajectory Grönwall comparison.

**PA3.0 — Bounded-corrector comparison, without periodicity.** This is the
roadmap's abstraction of the corrected-trajectory argument, with constants derived
below; it is not quoted as a theorem from the textbook. Let f be jointly
continuous and uniformly L-Lipschitz in the state, and let F be an L-Lipschitz
autonomous field with `‖F(x)‖ ≤ M`, where L,M≥0. Suppose U has jointly continuous
time and state derivatives, with

```
∂τU(τ,x) = f(τ,x) - F(x),   U(0,x) = 0,
‖U(τ,x)‖ ≤ K,              ‖DₓU(τ,x)‖ ≤ J,
```

for every real τ and state x, with K,J≥0. These are actual derivative hypotheses,
not a prescribed residual. Given solutions xε of `xε'=f(t/ε,xε)` and z of
`z'=F(z)` with the same initial value, prove, for ε>0 and 0≤t≤H,

```
‖xε(t)-z(t)‖ ≤ ε * (K + (L*K + J*M)*H*exp(L*H)).
```

Construct `yε(t)=z(t)+ε U(t/ε,z(t))`. The chain rule gives residual at most
`ε(L*K+J*M)`; apply the existing approximate-trajectory Grönwall comparison
and `‖yε-z‖≤εK`. This theorem holds in a real Banach space and does not require
periodicity, a period-average definition of F, or finite dimensionality.
For a phase α apply it to `fα(τ,x)=f(α+τ,x)` and a normalized corrector Uα;
phase-uniform conclusions require the same K,J for all α. PA3.1 constructs
exactly these data for the periodic case, making the second bound of PA3.3 a corollary. Its sharper Grönwall bound
and initial-mismatch variant follow from the same residual comparison, retaining
the native `gronwallBound` and initial-distance terms.

This is the interface for almost-periodic applications when bounded corrector
and state-derivative estimates are available. A general theory of uniformly
or weakly almost-periodic means is not assigned here, and almost-periodicity
alone is not substituted for those estimates. Convergence of long-time means
without a bounded corrector requires a separate quantitative averaging statement;
this target does not assert the same O(ε) rate in that setting.

**Check.** The state-independent nonperiodic field
`f(τ,x)=sin τ + sin(√2 τ)` has F=0 and normalized primitive
`U(τ,x)=1-cos τ + (1-cos(√2 τ))/√2`. The phase-shifted normalized primitives
satisfy `K=2+√2`, J=L=M=0, giving `|xε(t)-xε(0)|≤ε(2+√2)`.
This tests that the general theorem has no hidden common-period requirement.

*Needs (PA3.1):* PA1.1–PA1.2, PA2.1; parametric integration and joint differentiability.

**PA3.1 — State-dependent periodic primitive.** Define
`U(τ,x)=∫ s in 0..τ, f(s,x)-f̄(x)`. Prove its time derivative is f-f̄,
its state derivative is the corresponding integral of Dₓf-Df̄, and both
derivatives are jointly continuous. Establish P-periodicity, U(0,x)=0 and
uniform bounds `‖U‖ ≤ 2PM`, `‖DₓU‖ ≤ 2PL`. Discharge the hypotheses of `hasStrictFDerivAt_uncurry_coprod`
to obtain the joint differentiability needed for the chain rule.

For a fast phase α use
`Uα(τ,x)=∫ s in 0..τ, f(α+s,x)-f̄(x)` with the same bounds. This is preferable
to losing a factor of two by subtracting two primitives with different origins.

*Needs (PA3.2):* PA3.0–PA3.1, PA2.1–PA2.2.

**PA3.2 — Corrected trajectory.** Let z solve z'=f̄(z), z(0)=x₀, and let
`yε(t)=z(t)+ε • Uα(t/ε,z(t))`. Prove yε(0)=x₀ and

```
yε'(t) = f(α+t/ε,z(t)) + ε • DₓUα(t/ε,z(t))(f̄(z(t))).
‖yε'(t)-f(α+t/ε,yε(t))‖ ≤ 4 ε P L M.
```

This is an approximate trajectory of the original field. It does not require
the near-identity map x↦x+εUα to be invertible.

*Needs (PA3.3):* PA3.0–PA3.2.

**PA3.3 — Uniform comparison.** For every ε>0, H≥0 and t∈[0,H], the solution
of x'=f(α+t/ε,x), x(0)=x₀, satisfies

```
‖x(t)-z(t)‖ ≤ 2 ε P M + gronwallBound 0 L (4 ε P L M) t
             ≤ ε * (2 P M + 4 P L M H * exp(L*H)).
```

State the first bound with the coercion of the nonnegative Lipschitz constant
required by the library. Prove the second bound also at L=0. Derive a uniform
`O(ε)` statement as ε tends to zero from above, with H,P,M,L fixed, and a
version with initial mismatch δ₀ adding `δ₀ exp(LH)`. Constants are uniform
in α and x₀. Negative-time intervals follow by time reversal.

## Layer 4: Perturbations and fast additive forcing

*Needs (PA4.1):* PA3.3 and Mathlib approximate-trajectory Grönwall comparison.

**PA4.1 — Residual perturbations.** A continuously differentiable curve obeying
`‖x'(t)-f(α+t/ε,x(t))‖ ≤ r` on [0,H], with initial mismatch at most δ₀,
satisfies the PA3.3 bound with comparison term
`gronwallBound δ₀ L (4 ε P L M+r) t`. This theorem does not require a derivative
or a Lipschitz bound on the residual. To assert existence of a perturbed equation,
separately use PA2.2 with its continuity and Lipschitz hypotheses. Derive an
`O(ε)+o(1)` conclusion when both r(ε)→0 and δ₀(ε)→0, and an `O(ε)`
conclusion when both r(ε)=O(ε) and δ₀(ε)=O(ε). These include the special
case of identical initial values. A fixed nonzero mismatch need not vanish.

*Needs (PA4.2):* PA3.3, PA4.1 and chain rules.

**PA4.2 — Time scaling.** Derive averaging for x'=a f(ωt,x), ω>0 and real a.
For a≠0 use s=|a|t, ε=|a|/ω and the field sign(a)f. Give the O(|a|/ω) bound
on `0 ≤ t ≤ H/|a|`, with constants independent of ω and a for fixed f,H.
For a=0 the solution is constant. Also state the equivalent weak-field form
`x'=ε f(t,x)` through times H/ε with its initial condition and rescaling map.

*Needs (PA4.3):* PA1.2, PA2.1–PA2.2, PA3.3 and chain rules.

**PA4.3 — Large periodic additive forcing.** For continuous P-periodic mean-zero
g : ℝ→E with centered primitive G, prove the exact substitution
`theta(t)=phi(t)+G(α+ωt)` transforms

```
theta' = F(α+ωt,theta) + ω • g(α+ωt)
```

into `phi'=F(α+ωt,phi+G(α+ωt))`, with
`phi(0)=theta(0)-G(α)`. The substitution holds for every real ω. For averaging
assume ω>0 and set `F̃(τ,x)=F(τ,x+G(τ))`. Under the principal hypotheses on F,
F̃ has the same M,L bounds and is periodic, so PA3.3 applies with ε=1/ω.
Let z solve `z'=mean P (fun τ => F̃(τ,z))`, with
`z(0)=theta(0)-G(α)`. Prove the reconstruction bound for theta against
z+G(α+ωt), with exactly PA3.3's constant divided by ω. Include addition
of a constant drift d to F, replacing the field bound M by M+‖d‖ while
retaining the derivative bound L. Bounds uniform over a drift family require
a uniform bound on ‖d‖. In particular, the family gω=g+d/ω yields this
constant drift exactly. No division by another physical parameter is needed.

## Layer 5: Worked examples and symmetry checks

1. For h(τ)=sin τ and P=2π, the primitive vanishing at zero is 1-cos τ and
   its centered version is -cos τ. Check the signs and half-period symmetry.
2. For f independent of τ, U is zero and the oscillatory and averaged flows
   coincide exactly; prove this stronger conclusion separately from the estimate.
3. For f(τ,x)=sin τ on ℝ, the solution is x₀+ε(cos α-cos(α+t/ε)) and the
   average is x₀. This demonstrates uniform error and why uncorrected pointwise
   derivatives need not be close.
4. For real F(τ,theta)=c(τ)-a(τ)cos(2theta)-b(τ)sin(2theta), continuous periodic
   coefficients are bounded, and a bound on |a|+|b| gives a state Lipschitz
   constant. Under PA4.3, derive the transformed pair
   `(a cos(2G)+b sin(2G), b cos(2G)-a sin(2G))` and its means. Include c≡0,
   a=b=0, and constant drift as tests of a division-free interface.
5. For f≡0, z≡0 and xε≡1, the residual is zero but the error is constantly
   one. This checks that PA4.1's asymptotic conclusions retain their initial-
   mismatch hypotheses.

## Scope and ownership

This roadmap owns the periodic-mean convenience API, centered primitives,
bounded-field specialization of the supplied nonautonomous solution theorem,
bounded-corrector comparison without periodicity, first-order periodic corrector
and quantitative averaging and perturbation theorems stated above. Existing
integral, ODE and asymptotic notions retain their library definitions.
It supplies general averaging to orientation and swimmer models, but does not
own hydrodynamic operators, gait-to-force reduction, orbit classification,
spheroidal resistance or numerical schemes. It does not assert infinite-time
accuracy or higher-order averaging. All hypotheses and time horizons above
remain part of downstream contracts.

## Exact supplier contracts

The illustrative Lean names are `PeriodicAveraging.primitive` for the
zero-at-origin primitive Q, `centeredPrimitive` for its centered version,
`corrector` for Uα, and `averagedField` for f̄. `averagedTrajectory` is the
existing flow applied to that field; `transformedField` names F̃ in PA4.3.
The main theorem interfaces are `primitive_periodic` and
`centeredPrimitive_antiperiodic` for PA1.2–PA1.3, `averagedField_lipschitz`
and `exists_global_timeDependent` for PA2.1–PA2.2, `averaging_bound` for PA3.3,
`bounded_corrector_bound` for PA3.0, and `reconstruction_bound` for PA4.3. The derivative and substitution sanity
checks are `hasDerivAt_centeredPrimitive` and `remove_fast_forcing`.

### From DiracScatteringAndNonlinearFourierTransform

[§1.7](../DiracScatteringAndNonlinearFourierTransform/README.md#17-the-nonlinear-carathéodory-theorem)
owns nonlinear Carathéodory existence and uniqueness on an arbitrary interval I
in a Banach space, with a measurable time dependence, a globally Lipschitz state
dependence with locally integrable modulus L(t), and a locally integrable bound
m(t) at the initial state. Apply it on ℝ with constants L and M; continuity
supplies time measurability and the uniform field bound supplies the required
majorant. PA2.2 derives the everywhere derivative and sharp bounded-field
displacement estimate from its continuous integral-equation solution. This is
an explicitly cited roadmap supplier, not a claim that the general theorem is
already implemented at the pin.

[FlowMatching §1.1](../FlowMatching/README.md#11-flows) owns the corresponding
continuous-time, uniformly state-Lipschitz finite-interval flow construction.
Restrictions of PA2.2's solution agree with those flows by uniqueness; no
second finite-interval gluing construction is assigned here.

### From Mathlib interval integration and calculus

`Mathlib/MeasureTheory/Integral/Average.lean` supplies `MeasureTheory.average`,
`setAverage_eq`, `setAverage_add`, `average_const_smul`, `setAverage_const` and
`integral_sub_average`. PA1 specializes this API rather than creating an
independent averaging notion.

`Mathlib/MeasureTheory/Integral/IntervalIntegral/Periodic.lean` supplies
`Function.Periodic.intervalIntegral_add_eq`, `intervalIntegral_add_eq_add` and
`intervalIntegral_add_zsmul_eq`. They identify translated-period integrals and
primitive increments. `Continuous.integral_hasStrictDerivAt` in
`IntervalIntegral/FundThmCalculus.lean` gives the primitive derivative.
`hasFDerivAt_integral_of_continuousOn_fderiv` and its variants in
`Mathlib/Analysis/Calculus/ParametricIntegral.lean` supply parameter differentiation
once the compact-interval integrability and domination hypotheses are proved.
PA2.1 and PA3.1 own the specialization, including continuous dependence of the
state derivative. `hasStrictFDerivAt_uncurry_coprod` in
`Mathlib/Analysis/Calculus/FDeriv/Partial.lean` supplies the joint derivative
from continuous partial derivatives. PA3.0 uses it for the general corrector;
PA3.1 verifies its hypotheses for the periodic primitive. These targets must
not merely assume the resulting derivative formula.

### From Mathlib ODEs

Existence is supplied by the nonlinear Carathéodory roadmap contract above.
`ODE_solution_unique_univ` and interval variants in
`Mathlib/Analysis/ODE/ExistUnique.lean` supply uniqueness comparisons.
`dist_le_of_approx_trajectories_ODE` and its `_of_mem` variant in
`Mathlib/Analysis/ODE/Gronwall.lean` compare approximate curves. Their continuity,
one-sided derivative and residual hypotheses are discharged by PA3.2; they
do not themselves average the field. The same module defines `gronwallBound`.

`Mathlib/Analysis/ODE/Basic.lean` already supplies `IsIntegralCurve` and
`IsIntegralCurveOn`. PA2.2 uses these native predicates. Related proposed
Mathlib developments are [globally Lipschitz flows](https://github.com/leanprover-community/mathlib4/pull/44680),
the [integral-curve API refactor](https://github.com/leanprover-community/mathlib4/pull/40062)
and [maximal solutions](https://github.com/leanprover-community/mathlib4/pull/26413).
These are design references, not declarations supplied by the pin. Follow the resulting Mathlib interfaces as these proposals evolve. The nonlinear Carathéodory supplier above
owns global continuation; PA2.2's specialization does not wait for a proposal.

### From Tau Ceti ODEs and flows

`TauCeti/Analysis/ODE/GlobalSolution.lean` supplies `ODE.globalSolution`,
`ODE.globalSolution_zero`, `ODE.hasDerivAt_globalSolution` and
`ODE.eq_globalSolution` for globally Lipschitz fields.
`TauCeti/Dynamics/Flow/OfLipschitz.lean` supplies `TauCeti.flowOfLipschitz`,
`hasDerivAt_flowOfLipschitz`, `eq_flowOfLipschitz`, `flowOfLipschitz_congr` and
`lipschitzWith_flowOfLipschitz`. Joint continuity is already part of that Flow,
provided by `ODE.continuous_globalSolution`. Use these implementations directly.
`TauCeti/Dynamics/Flow/TimeDependent.lean` supplies `TauCeti.timeDependentFlow`
and `eq_timeDependentFlow` when `timeDependentSuspension f` is globally Lipschitz.
That demands time regularity not assumed by PA2.2. The nonlinear Carathéodory
supplier covers the weaker setting; PA2.2 specializes it to joint continuity,
a uniform state Lipschitz bound and bounded-field displacement estimates.

## References

- J. A. Sanders, F. Verhulst and J. Murdock, *Averaging Methods in Nonlinear
  Dynamical Systems*, second edition, Springer, 2007, §2.8, pp.30–37;
  Theorem 2.8.1 and Lemma 2.8.4. [Author-hosted text](https://www.cs.vu.nl/~jansa/ftp/BK0/bookfullindex.pdf).
  The explicit statements and constants above are the specification.
- E. A. Gaffney, M. P. Dalwadi, C. Moreau, K. Ishimoto and B. J. Walker,
  *Canonical orbits for rapidly deforming planar microswimmers in shear flow*,
  Physical Review Fluids 7, L022101 (2022), including Supplemental Material.
  DOI: https://doi.org/10.1103/PhysRevFluids.7.L022101.
- B. J. Walker, K. Ishimoto, E. A. Gaffney, C. Moreau and M. P. Dalwadi,
  *Effects of rapid yawing on simple swimmer models and planar Jeffery's orbits*,
  Physical Review Fluids 7, 023101 (2022). DOI: https://doi.org/10.1103/PhysRevFluids.7.023101.
