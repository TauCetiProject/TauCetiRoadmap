<!--tauceti-status:v1 {"roadmap":"CapacityAndFinePotentialTheory","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760","ts":"2026-12-14T02:32:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"linear combinations, agreement with SubharmonicOn and −Δs ≥ 0, Poisson modification, smoothing, minimum principle; Newtonian potentials; Riesz measure","state":"partial"},{"id":"Layer 2","remaining":"harmonicity of the greatest harmonic minorant, Green function properties, disk/half-space agreement, Green potentials, Riesz decomposition","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","remaining":"exterior Dirichlet problem for general non-polar compacts in all n ≥ 2; Phragmén–Lindelöf for subharmonic and non-divergence operators","state":"untouched"}],"readme_sha":"acb63b53fbeb51321628453847e2213c1132c703ddf4e8ec48c10f37ffc5b4d5","roadmap":"CapacityAndFinePotentialTheory","to_sha":"22551463964c5558f34eb05c0bf847b3daa36760"}-->
# Status: CapacityAndFinePotentialTheory

This file documents the status of the CapacityAndFinePotentialTheory roadmap up until `2255146` (2026-12-14T02:32:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 have both begun, and both are partial. Layer 1 has extended-real superharmonic functions with their closure properties and the lower envelope theorem. Layer 2 has the definitions of Greenian sets and the Green function, and the Green function of the unit ball outside the plane. Nothing has landed for Layers 3–12.

### Named results

- **The lower envelope theorem.** For a family of superharmonic functions that is locally uniformly bounded below, the lower semicontinuous regularization of the pointwise infimum is superharmonic ([`IsSuperharmonicOn.lscRegularization_iInf`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Harmonic/Superharmonic.html#TauCeti.IsSuperharmonicOn.lscRegularization_iInf)).
- **Ball means recover a superharmonic function.** As the radius shrinks, the ball means of a superharmonic function tend to its value at every point, including points where it is `+∞` ([`IsSuperharmonicOn.tendsto_ballMean`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Harmonic/Superharmonic.html#TauCeti.IsSuperharmonicOn.tendsto_ballMean)).
- **Every open set is Greenian in dimension at least three.** The Newtonian kernel is nonnegative, so `0` is always a harmonic minorant ([`isGreenian_of_three_le`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/GreenFunction/Greenian.html#TauCeti.isGreenian_of_three_le)).
- **The Green function of the unit ball.** Outside dimension two, the general Green function of the ball agrees with the library's reflected-pole ball kernel ([`greenFunction_unitBall`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/GreenFunction/Greenian.html#TauCeti.greenFunction_unitBall)). The key step is that the reflected-pole corrector is the greatest harmonic minorant ([`greatestHarmonicMinorant_unitBall`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/GreenFunction/Greenian.html#TauCeti.greatestHarmonicMinorant_unitBall)).

### Notable definitions and infrastructure

- **Superharmonic functions and ball means.** [`IsSuperharmonicOn`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Harmonic/Superharmonic.html#TauCeti.IsSuperharmonicOn) takes values in `EReal` and compares a function with its [`ballMean`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Average/Ball.html#TauCeti.ballMean), the supremum of the averages of its continuous minorants. Because the mean commutes with directed suprema, monotone limits stay within the theory. This is the object that every later layer states its results about.
- **Lower semicontinuous regularization.** [`lscRegularization`](https://taucetiproject.org/docs/TauCeti/Topology/Semicontinuity/Regularization.html#TauCeti.lscRegularization) is the greatest lower semicontinuous minorant. It is what turns infima of superharmonic functions back into superharmonic functions, and the reduced functions and balayage of Layer 5 will need it.
- **Greenian sets and the Green function.** [`IsGreenian`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/GreenFunction/Greenian.html#TauCeti.IsGreenian), [`greatestHarmonicMinorant`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/GreenFunction/Greenian.html#TauCeti.greatestHarmonicMinorant) and [`greenFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/GreenFunction/Greenian.html#TauCeti.greenFunction) are built on the extended-real [`fundamentalSolution`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/FundamentalSolution/Euclidean/EReal.html#TauCeti.fundamentalSolution), which is `+∞` at the origin.

### Roadmap coverage

- **Layer 1 is partial.** Of §1.1, the definition, minima, directed suprema, increasing limits, harmonic functions and lower envelopes are in place. Still missing from §1.1:
  - nonnegative linear combinations;
  - agreement with `TauCeti.SubharmonicOn` and with `−Δs ≥ 0` for `C²` functions;
  - Poisson modification;
  - smoothing;
  - the minimum principle.

  The tree index has no Newtonian potentials of measures (§1.2), and no Riesz measure or local Riesz decomposition (§1.3).
- **Layer 2 is partial.** The definitions, the theorem that every open set is Greenian when `n ≥ 3`, and the unit-ball agreement for `n ≠ 2` are in place. Not yet proved:
  - that the greatest harmonic minorant is harmonic;
  - that bounded planar sets are Greenian;
  - the properties of the Green function;
  - agreement with the disk and half-space kernels;
  - all of §2.2.
- **Layers 3–12 are untouched.** Searches for capacity, energy, equilibrium measures, polar sets, balayage, harmonic measure, thinness, Wiener's criterion, Keldysh, quasi-continuity, Grüter–Widman and Martin kernels find nothing relevant. For Layer 12 the library has only [the exterior Dirichlet problem for the unit sphere](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Harmonic/ExteriorDirichlet.html#TauCeti.exteriorDirichlet). That is the supplier case §12.1 uses as a check, not the theorem for general compact sets. There are no Phragmén–Lindelöf theorems for subharmonic functions.

## The frontier

- **Poisson modification and the minimum principle.** These are the two §1.1 items that the rest of the roadmap leans on hardest. Poisson modification needs the ball Poisson integral of a lower semicontinuous boundary function, taken as an increasing limit of continuous ones. Agreement with the continuous theory and nonnegative linear combinations are smaller gaps in the same section.
- **Harmonicity of the greatest harmonic minorant.** This is Perron's argument: the family is closed under maxima and Poisson modification, and the Harnack principle makes the envelope harmonic. It needs Poisson modification first, and every remaining property of the Green function depends on it.
- **Basic properties of the Green function.** Positivity on the component of the pole, symmetry, monotonicity in the domain, lower semicontinuity and boundary vanishing at barrier points. Also the disk and half-space agreements, and the fact that bounded planar sets are Greenian.
- **Potentials of measures and the Riesz measure.** §1.2's Newtonian potential `U^μ` with `−ΔU^μ = μ`, and §1.3's local Riesz decomposition via Weyl's lemma. Both are prerequisites for §2.2.
- **The Riesz decomposition.** Green potentials, and the decomposition of a superharmonic function that has a harmonic minorant. This needs all of the above.
