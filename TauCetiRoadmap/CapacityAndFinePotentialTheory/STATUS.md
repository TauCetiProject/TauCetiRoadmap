<!--tauceti-status:v1 {"roadmap":"CapacityAndFinePotentialTheory","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"extended-valued superharmonic functions, Newtonian potentials of measures, Riesz measure and local Riesz decomposition","state":"untouched"},{"id":"Layer 2","remaining":"harmonicity of the greatest harmonic minorant, Green function properties, disk/half-space agreement, Green potentials, Riesz decomposition","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","remaining":"exterior Dirichlet problem for general non-polar compacts in all n ≥ 2; Phragmén–Lindelöf for subharmonic and non-divergence operators","state":"untouched"}],"readme_sha":"90e838c103d6645a1a8b465b679602020a0343b4546356f9ebddd865567dc8f2","roadmap":"CapacityAndFinePotentialTheory","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: CapacityAndFinePotentialTheory

This file documents the status of the CapacityAndFinePotentialTheory roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 2 has begun. It now has the definitions of Greenian sets, greatest harmonic minorants and the Green function, along with the Green function of the unit ball outside the plane. Nothing has landed for the other eleven layers: superharmonic functions, capacity, polar sets, balayage, thinness, Wiener's criterion, function-space capacities, divergence-form operators, the Martin boundary and the exterior problem.

### Named results

- **Every open set is Greenian in dimension at least three.** The Newtonian kernel is nonnegative, so `0` is always a harmonic minorant ([`isGreenian_of_three_le`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/GreenFunction/Greenian.html#TauCeti.isGreenian_of_three_le)).
- **The Green function of the unit ball.** Outside dimension two, the general Green function of the ball agrees with the library's reflected-pole ball kernel at distinct points of the ball ([`greenFunction_unitBall`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/GreenFunction/Greenian.html#TauCeti.greenFunction_unitBall)). The key step is that the reflected-pole corrector is the greatest harmonic minorant of the shifted fundamental solution ([`greatestHarmonicMinorant_unitBall`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/GreenFunction/Greenian.html#TauCeti.greatestHarmonicMinorant_unitBall)).

### Notable definitions and infrastructure

- **Greenian sets and the Green function.** [`IsGreenian`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/GreenFunction/Greenian.html#TauCeti.IsGreenian), [`greatestHarmonicMinorant`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/GreenFunction/Greenian.html#TauCeti.greatestHarmonicMinorant) (a pointwise supremum of real harmonic minorants) and [`greenFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/GreenFunction/Greenian.html#TauCeti.greenFunction) (valued in `[0, ∞]`) are the objects that Layers 2–5 state their results about.
- **The extended-real fundamental solution.** [`fundamentalSolution`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/FundamentalSolution/Euclidean/EReal.html#TauCeti.fundamentalSolution) is `+∞` at the origin, so that it can be a genuine superharmonic function once Layer 1 exists.

### Roadmap coverage

- **Layer 2 is partial.** The definitions, the dimension-three-and-up Greenian theorem and the unit-ball agreement for `n ≠ 2` are in place. Not yet proved:
  - that the greatest harmonic minorant is harmonic;
  - that bounded planar sets are Greenian;
  - symmetry, monotonicity, semicontinuity and boundary vanishing of the Green function;
  - agreement with the disk and half-space kernels;
  - all of §2.2, the Green potentials and the Riesz decomposition.
- **Layer 1 is untouched.** The tree index has no extended-valued superharmonic functions, ball means, Newtonian potentials of measures or local Riesz decomposition. The continuous `SubharmonicOn` theory from the PDE side is all that exists.
- **Layers 3–11 are untouched.** A search for capacity, equilibrium measures, polar sets, balayage, harmonic measure, thinness, Wiener's criterion, Keldysh, quasi-continuity, Grüter–Widman and Martin kernels finds nothing relevant. The Bessel kernel exists, but no Bessel or Sobolev capacity is built on it.
- **Layer 12 is untouched.** The library does have [the exterior Dirichlet problem for the unit sphere](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Harmonic/ExteriorDirichlet.html#TauCeti.exteriorDirichlet) in dimension at least three. That is the supplier case that §12.1 cites as a check, not the general compact-set theorem. There are no Phragmén–Lindelöf theorems for subharmonic functions.

## The frontier

- **Harmonicity of the greatest harmonic minorant.** Show that the supremum defining `greatestHarmonicMinorant` is harmonic when a minorant exists, using Perron's argument with Poisson modification and the Harnack principle. Every remaining property of the Green function depends on this.
- **Basic properties of the Green function.** Positivity on the pole's component, symmetry, monotonicity in the domain, lower semicontinuity, and vanishing at barrier points of the boundary.
- **Remaining kernel agreements.** The disk (`n = 2`) and half-space Green functions. The planar disk also needs bounded planar sets to be Greenian, which the `n ≥ 3` argument does not cover.
- **Layer 1 superharmonic functions.** Extended-valued superharmonic functions, ball means and the Riesz measure, together with Newtonian potentials of measures and the local Riesz decomposition. This is a prerequisite for §2.2 and for everything from Layer 3 on.
- **The Riesz decomposition.** Green potentials, and the decomposition of a superharmonic function with a harmonic minorant into a Green potential plus its greatest harmonic minorant. This needs Layer 1 and the items above.
