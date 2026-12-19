# Roadmap: Planar harmonic orientation dynamics

**Summary.** This roadmap develops the scalar orientation equation
`θ'=c-a cos(2θ)-b sin(2θ)` for arbitrary real constants a,b,c. It gives its
global flow, phase covariance, explicit projective solution, and complete
classification into rotating, aligning, critical and stationary regimes. It
also constructs averaged coefficients for periodic orientation forcing and
proves amplitude bounds and symmetry consequences. The results apply to
planar alignment models as well as generalized Jeffery dynamics.

Tau Ceti's global ODE API supplies trajectories, Mathlib's angle and additive-circle
APIs supply polar and director orientations, and PeriodicAveragingForODEs supplies
quantitative approximation and periodic means. ExteriorStokesResistance supplies
the spheroid torque law for the physical identification with a Jeffery orbit;
the harmonic ODE theory itself is independent of hydrodynamic solvability.
Layers 1–2 construct the flow and phase conventions. Layer 3 gives explicit
solutions and orbit classification, Layer 4 averages periodic coefficients,
and Layer 5 identifies the spheroid parameters and tests the boundary cases.

## Conventions

Work first with real lifted angles, increasing anticlockwise in an oriented plane.
Define `v(c,a,b,θ)=c-a cos(2θ)-b sin(2θ)` and
`R(a,b)=sqrt(a²+b²)≥0`. For R>0 choose
`δ=Complex.arg(a-b*I)` so that cos δ=a/R, sin δ=-b/R, and
`v=c-R cos(2θ+δ)`. The half-phase is δ/2. Use arg only as a convenient
representative; theorem statements about the phase depend on it modulo 2π.
At R=0 set δ=0 and prove the constant-field case directly.

The polar orientation is `Real.Angle` (modulo 2π). The director orientation is
`AddCircle Real.pi` (modulo π). A polar swimmer need not be invariant under
θ↦θ+π; the π-periodicity of its angular velocity permits both quotient flows
without equating their physical interpretations. State which quotient each
period and convergence theorem uses. Quotient distances are the existing
metric distances; real-lift estimates imply them by the nonexpansive quotient map.

The term “generalized Jeffery equation” means the harmonic ODE above. A physical
spheroid interpretation requires the parameter and hydrodynamic hypotheses of
Layer 5. No division by c, R, shear or a trigonometric function is allowed without
the corresponding nonzero hypothesis or a separate zero case.

## Layer 1: Harmonic fields and global flow

**PO1.1 — Basic field API.** Prove smoothness, π-periodicity, the derivative
`2a sin(2θ)-2b cos(2θ)`, and global Lipschitz bound `2(|a|+|b|)`.
Prove the sharper amplitude and speed bounds
`|a cos(2θ)+b sin(2θ)|≤R` and `|v|≤|c|+R`.
Give parameter-continuity estimates, including a uniform field difference
bound `|Δc|+|Δa|+|Δb|` and the resulting finite-time trajectory estimate from
Mathlib's Grönwall theorem. These bounds remain valid at every degenerate parameter.

**PO1.2 — Global trajectories.** Use `TauCeti.flowOfLipschitz` with PO1.1's
Lipschitz witness. Reuse its witness independence, initial value, derivative,
uniqueness, joint continuity and flow laws. Prove translation
equivariance under integer multiples of π, hence well-defined continuous flows
on both `Real.Angle` and `AddCircle π`. Prove the quotient distance comparison
with real lifts and preserve time and parameter continuity.

## Layer 2: Phase covariance and normalization

**PO2.1 — Choice of angular origin.** Substituting θ=φ+q rotates the coefficient
pair to `(a cos(2q)+b sin(2q), b cos(2q)-a sin(2q))`; prove this transformation
and preservation of R. Establish its composition law, inverse and independence
of adding integer multiples of π to q. Show the corresponding conjugacy of flows.

**PO2.2 — Phase and amplitude.** Prove the arg convention above gives
`a cos(2θ)+b sin(2θ)=R cos(2θ+δ)`. If c≠0, set Γ=2c and B=R/c;
the ODE becomes `Γ/2*(1-B cos(2θ+δ))`. If c=0 retain the pure harmonic equation;
if R=0 retain the constant field; if both vanish every trajectory is constant.
For comparisons with conventions requiring B≥0, prove how a π shift of δ
absorbs the sign of B without changing the field.

## Layer 3: Explicit solution and complete orbit classification

**PO3.1 — Projective linear representation.** Set φ=θ+δ/2 and

```
A = [[0, -(c+R)], [c-R, 0]],       A²=(R²-c²) I.
```

Prove that if a nonzero vector y=(x,z) solves y'=Ay, its line orientation
satisfies φ'=c-R cos(2φ). Construct the orientation through local angle charts
and prove agreement on overlaps; do not differentiate a principal arctangent
across its branch cut. Equivalently, show that multiplying a harmonic-flow unit
vector by the positive radial factor solving the induced scalar radial ODE
gives the linear system. Supply both directions and identify the director flow.

Prove that the fundamental matrices are

```
cos(κt) I + sin(κt)/κ A,     κ=sqrt(c²-R²)>0, if |c|>R;
cosh(λt) I + sinh(λt)/λ A,   λ=sqrt(R²-c²)>0, if |c|<R;
I+tA,                       if |c|=R.
```

Verify derivative, value at zero, multiplication and determinant one directly
or through the existing matrix-exponential API. Invertibility ensures a nonzero
initial vector never becomes zero. Prove that these formulas, projected and
shifted back, give the unique director flow; construct the real lift by ODE
uniqueness to retain winding and polar orientation.

**PO3.2 — Rotation.** If |c|>R, prove v has sign c, no equilibrium exists,
and every director orbit has minimal positive period
`Tdir=π/sqrt(c²-R²)`. The lifted flow advances by sign(c)*π over Tdir.
Polar orientation has minimal positive period 2*Tdir. Include R=0,c≠0.
Prove the period also by separation of variables, with the integral over one
π-interval independent of its starting point. These statements fix the
factor-of-two convention that a bare “Jeffery period” would leave ambiguous.

**PO3.3 — Alignment.** If |c|<R, there are exactly two equilibria modulo π,
one attracting and one repelling. At an equilibrium, the derivative is respectively
`-2 sqrt(R²-c²)` or `+2 sqrt(R²-c²)`. Between consecutive repelling lifts,
every initial angle converges to the unique attracting lift. Prove asymptotic
stability in that interval and exponential convergence: for each such initial
angle there are C,t₀ with `|θ(t)-θstable|≤C exp(-2 sqrt(R²-c²)*t)` for t≥t₀.
The initial attracting equilibrium is constant; the repelling equilibrium is
excluded from its neighbors' basins. State convergence modulo π and the real-lift
basin, so no choice of principal argument introduces a false jump.

**PO3.4 — Critical and zero fields.** If |c|=R>0, there is one equilibrium
modulo π and it is semistable: trajectories approach from one side in positive
time and move away on the other side of each real lift. For a non-equilibrium
initial lift, prove convergence to the downstream equilibrium θ* and
`t*(θ(t)-θ*) → -1/(2c)` as t→+∞. The equilibrium solution is constant.
When c=R=0 every angle is an equilibrium. Exhaust all parameter triples by
PO3.2–PO3.4; a critical algebraic approach must not be reported as exponential
alignment or as a finite-period rotation.

## Layer 4: Averaged orientation coefficients

**PO4.1 — Periodic coefficient transport.** For continuous P-periodic real
ξ,η,χ,g with P>0 and mean g=0, let G be the centered primitive of g. For
θ'=γ[ξ(ωt)-η(ωt)cos(2θ)-χ(ωt)sin(2θ)]+ωg(ωt), ω>0, apply PA4.3 and prove
the averaged equation has

```
c = γ mean ξ,
a = γ mean(η cos(2G)+χ sin(2G)),
b = γ mean(χ cos(2G)-η sin(2G)).
```

With a fixed extra drift d, replace c by γ mean ξ+d. This division-free
form includes γ=0. Prove all continuity, periodicity and global derivative
bounds required by PA3.3, matching the initial slow angle θ(0)-G(0).
State the uniform reconstruction estimate for θ(t) versus θbar(t)+G(ωt)
on each fixed finite interval, and its quotient-distance versions. For d=0
and γ≠0 also state the O(|γ|/ω) bound on a fixed shear-time interval through
PA4.2. Constants depend on the coefficient and primitive bounds, not on ω.

**PO4.2 — Amplitude bound.** Encode the rotated pair by
`z(T)=(η(T)+iχ(T))*exp(-2iG(T))`. Prove its real and imaginary parts are exactly
the two coefficients inside the means in PO4.1, and

```
abs(mean z) ≤ mean(abs z) = mean(sqrt(η²+χ²)).
```

For constant η,χ, deduce the averaged amplitude is the original amplitude
times `abs(mean(exp(-2iG)))`, at most the original amplitude. For continuous
real G on a full period, prove this factor equals one iff G is constant.
Supply the equality case of the norm-integral inequality using the real part
against the average's unit direction, with continuity upgrading almost-everywhere
equality. Thus nonconstant yaw gives strict reduction when the original amplitude
is nonzero. No such strict claim is made merely from large ω or from periodicity.

**PO4.3 — Symmetry and gauge.** For antiperiodic G, prove the sine mean vanishes
and the exponential mean is real. Its real part can be negative; represent a
negative factor by the corresponding phase change, without declaring a negative
modulus. Prove invariance of reconstructed dynamics when G is shifted by a
constant and the slow initial angle and coefficient pair are shifted accordingly.

## Layer 5: Spheroid correspondence and checks

**PO5.1 — Aspect ratio.** For r>0 define `B(r)=(r²-1)/(r²+1)`. Prove
`-1<B(r)<1`, strict monotonicity, `B(1)=0`, `B(1/r)=-B(r)`, and the inverse
`r=sqrt((1+B)/(1-B))` for -1<B<1. Prove the normalized field
Γ/2*(1-B cos(2θ)) has the rotation period from PO3.2, with the specified
polar/director convention, when Γ≠0. At Γ=0 it is stationary.

**PO5.2 — Physical interpretation.** Consume ExteriorStokesResistance ES7.2:
an axisymmetric spheroid with semiaxes (rℓ,ℓ,ℓ), ℓ>0, in the background
`u∞=-ΓY eX`, with its symmetry axis in the shear plane, has torque-free
angular velocity Γ/2*(1-B(r)cos(2θ)). Combine this with PO2 and PO5.1 when
|B|<1. The coordinate phase changes the reference heading. Values |B|≥1
remain generalized harmonic dynamics without an assertion of a finite positive
spheroidal aspect ratio.

**Checks.** c=1,a=b=0 rotates a director in time π and a polar heading in time
2π. For c=0,a=1,b=0 the equilibrium θ=-π/4 is attracting and θ=π/4 repelling
modulo π. For c=a=1,b=0 the nonconstant critical trajectories approach a multiple
of π at inverse-linear rate. For constant G the averaged amplitude is unchanged;
for nonconstant continuous G it strictly decreases when the base amplitude is
nonzero. Aspect ratio r=1 has B=0, and r→∞ gives B→1 without producing a
finite spheroid at B=1.

## Scope and ownership

This roadmap owns harmonic angular fields, their real and quotient flows,
phase/amplitude normalization, projective formulas, orbit classification,
coefficient averaging and the algebraic aspect-ratio correspondence. General
periodic averaging and centered primitives remain with PeriodicAveragingForODEs;
general global ODE and circle machinery remain with their existing library owners.
Hydrodynamic torque computation belongs to ExteriorStokesResistance ES7.2.
PlanarDeformingSwimmers consumes these results after deriving its coefficient functions.
This roadmap does not claim that arbitrary planar motion satisfies a harmonic
law, or that every harmonic law is the rotation of a spheroid.

## Exact supplier contracts

### From Mathlib

`Real.lipschitzWith_sin` and `Real.lipschitzWith_cos` in
`Analysis/SpecialFunctions/Trigonometric/Bounds.lean` give the field's global
Lipschitz bound. Trigonometric addition and double-angle identities supply PO2.
`Complex.sin_arg` and `Complex.cos_arg` in
`Analysis/SpecialFunctions/Complex/Arg.lean` supply the phase representative;
the latter requires a nonzero complex input. Handle R=0 before using it.

`Real.Angle` in `Analysis/SpecialFunctions/Trigonometric/Angle.lean` and
`AddCircle` with the normed structure in `Analysis/Normed/Group/AddCircle.lean`
are the orientation quotients. PO1.2 owns the flow descent, quotient-distance
specialization and the comparison between the two quotients. PO3.1 owns the
local angle-chart argument for the nonzero linear-system trajectory and its
compatibility with the lifted scalar flow.

`Analysis/Normed/Algebra/MatrixExponential.lean` provides matrix exponential
addition and inverse identities, including `Matrix.exp_add_of_commute` and
`Matrix.exp_neg`. PO3.1 proves the specific two-by-two formulas and projects
them. `Analysis/ODE/Gronwall.lean` supplies approximate-trajectory comparison
for PO1.1's parameter estimates. No general nonlinear-stability theorem is
needed to replace the explicit scalar classification.

### From Tau Ceti

`TauCeti/Analysis/ODE/GlobalSolution.lean`: `ODE.globalSolution`,
`hasDerivAt_globalSolution`, `eq_globalSolution`, `globalSolution_congr` and
`globalSolution_add`. The prototype's real orbit uses this API.
`TauCeti/Dynamics/Flow/OfLipschitz.lean` supplies the native `Flow ℝ ℝ` as
`TauCeti.flowOfLipschitz`, with `flowOfLipschitz_congr`,
`hasDerivAt_flowOfLipschitz`, `eq_flowOfLipschitz` and
`lipschitzWith_flowOfLipschitz`. PO owns the harmonic specialization and circle
descent, not a second generic flow or a compatibility layer owned by PA.

### From PeriodicAveragingForODEs

PA1.1–PA1.3 supply means, centered primitives and antiperiodic symmetry. PA3.3
and PA4.1 supply uniform trajectory error and perturbation bounds; PA4.2 supplies
shear-time rescaling; PA4.3 supplies the exact fast-forcing substitution.
PO4 proves their hypotheses for the actual scalar trigonometric fields.

### From ExteriorStokesResistance

ES7.2 supplies the spheroid torque law and positivity of transverse rotational
resistance. Only PO5.2 depends on it; PO1–PO4 and the aspect-ratio algebra do not.

## References

- G. B. Jeffery, *The motion of ellipsoidal particles immersed in a viscous fluid*,
  Proceedings of the Royal Society A 102 (1922), 161–179.
  https://doi.org/10.1098/rspa.1922.0078.
- E. A. Gaffney, M. P. Dalwadi, C. Moreau, K. Ishimoto and B. J. Walker,
  *Canonical orbits for rapidly deforming planar microswimmers in shear flow*,
  Physical Review Fluids 7, L022101 (2022), and Supplemental Material.
  https://doi.org/10.1103/PhysRevFluids.7.L022101.
- B. J. Walker, K. Ishimoto, E. A. Gaffney, C. Moreau and M. P. Dalwadi,
  *Effects of rapid yawing on simple swimmer models and planar Jeffery's orbits*,
  Physical Review Fluids 7, 023101 (2022).
  https://doi.org/10.1103/PhysRevFluids.7.023101.
