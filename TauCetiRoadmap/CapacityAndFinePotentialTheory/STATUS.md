<!--tauceti-status:v1 {"roadmap":"CapacityAndFinePotentialTheory","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31","ts":"2026-12-23T15:06:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"positive scalar multiples, C² criterion, Poisson modification, smoothing; Newtonian potentials of measures; local Riesz decomposition","state":"partial"},{"id":"Layer 2","remaining":"harmonicity of the greatest harmonic minorant, general Green function properties, half-plane case, Green potentials on Greenian sets, Riesz decomposition","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"},{"id":"Layer 12","remaining":"exterior Dirichlet problem for general compacts in all n ≥ 2; Phragmén–Lindelöf for subharmonic and non-divergence operators","state":"untouched"}],"readme_sha":"acb63b53fbeb51321628453847e2213c1132c703ddf4e8ec48c10f37ffc5b4d5","roadmap":"CapacityAndFinePotentialTheory","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31"}-->
# Status: CapacityAndFinePotentialTheory

This file documents the status of the CapacityAndFinePotentialTheory roadmap up until `ab545a0` (2026-12-23T15:06:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are both partial. They are well past their definitions. The superharmonic theory has its minimum principle, its lower envelopes and its Riesz measure. Green functions are identified on balls, discs and half-spaces, and it is settled which of the README's model sets are Greenian. Poisson modification, Newtonian potentials and the Riesz decomposition are still missing. Nothing has landed for Layers 3–12.

### Named results

- **The minimum principle for superharmonic functions** — a superharmonic function whose lower limits at the frontier, and at infinity when the set is unbounded, are all at least some bound is itself at least that bound. A strong form says a superharmonic function attaining its minimum on a preconnected set is constant ([`IsSuperharmonicOn.le_of_le_liminf`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Harmonic/MinimumPrinciple.html#TauCeti.IsSuperharmonicOn.le_of_le_liminf), [`IsSuperharmonicOn.eqOn_const_of_isMinOn`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Harmonic/MinimumPrinciple.html#TauCeti.IsSuperharmonicOn.eqOn_const_of_isMinOn)).
- **The lower envelope theorem** — for a family of superharmonic functions locally uniformly bounded below, the lower semicontinuous regularization of the infimum is superharmonic ([`IsSuperharmonicOn.lscRegularization_iInf`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Harmonic/Superharmonic.html#TauCeti.IsSuperharmonicOn.lscRegularization_iInf)).
- **The Riesz measure of a superharmonic function** — the distributional Laplacian of a superharmonic function is minus a measure, and that measure is unique ([`IsSuperharmonicOn.integral_laplacian_mul_toReal_eq`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Harmonic/Superharmonic/RieszMeasure.html#TauCeti.IsSuperharmonicOn.integral_laplacian_mul_toReal_eq)).
- **Which sets are Greenian** — every open set is Greenian when `n ≥ 3`, and bounded open sets are Greenian in every dimension. In the plane, the whole plane and the punctured plane are not Greenian ([`isGreenian_of_isBounded`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/GreenFunction/Greenian.html#TauCeti.isGreenian_of_isBounded), [`not_isGreenian_compl_singleton`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/GreenFunction/Greenian.html#TauCeti.not_isGreenian_compl_singleton)).
- **Green functions of the model domains** — the general Green function agrees with the classical kernels on balls outside the plane ([`greenFunction_ball`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/GreenFunction/Greenian.html#TauCeti.greenFunction_ball)), on discs ([`greenFunction_ball_two`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/GreenFunction/Greenian/Disk.html#TauCeti.greenFunction_ball_two)) and on half-spaces when `n ≥ 3` ([`greenFunction_halfSpace`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/GreenFunction/HalfSpace/Greenian.html#TauCeti.greenFunction_halfSpace)).

### Notable definitions and infrastructure

- **Extended-real superharmonic functions and ball means.** [`IsSuperharmonicOn`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Harmonic/Superharmonic.html#TauCeti.IsSuperharmonicOn) is stated through the [`ballMean`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Integral/Average/Ball.html#TauCeti.ballMean). It is closed under minima, sums, directed suprema and increasing limits. On continuous functions it agrees with the library's subharmonic theory ([`isSuperharmonicOn_coe_iff_subharmonicOn_neg`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Harmonic/MinimumPrinciple.html#TauCeti.isSuperharmonicOn_coe_iff_subharmonicOn_neg)).
- **Lower semicontinuous regularization.** [`lscRegularization`](https://taucetiproject.org/docs/TauCeti/Topology/Semicontinuity/Regularization.html#TauCeti.lscRegularization) turns infima back into superharmonic functions. Layer 5's reduced functions will need it.
- **Greenian sets and the Green function.** [`greenFunction`](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/GreenFunction/Greenian.html#TauCeti.greenFunction) is the extended-real fundamental solution minus its [greatest harmonic minorant](https://taucetiproject.org/docs/TauCeti/Analysis/PDE/GreenFunction/Greenian.html#TauCeti.greatestHarmonicMinorant). It is monotone in the domain. On balls and discs it is superharmonic, and its Green potentials are superharmonic there.

### Roadmap coverage

- **Layer 1 is partial.** Done in §1.1:
  - the operations, except positive scalar multiples;
  - lower envelopes;
  - agreement with continuous subharmonic functions;
  - the minimum principle.

  The `C²` criterion `−Δs ≥ 0`, Poisson modification and smoothing are not in the tree. Its ingredients, the Poisson inequality and the superharmonicity of the Poisson remainder, are. For §1.2, `Φ` is superharmonic, but there are no Newtonian potentials of measures. For §1.3, the Riesz measure exists and is unique, but there is no local Riesz decomposition and no criterion for harmonicity.
- **Layer 2 is partial.** Done in §2.1:
  - the Greenian classification;
  - monotonicity in the domain;
  - agreement on balls, discs and half-spaces with `n ≥ 3`.

  Still missing from §2.1:
  - harmonicity of the greatest harmonic minorant in general;
  - general symmetry and positivity;
  - limits along increasing domains;
  - lower semicontinuity;
  - boundary vanishing at barrier points;
  - the half-plane case.

  §2.2 exists only for Green potentials of balls and discs.
- **Layers 3–12 are untouched.** Searches for capacity, polar sets, balayage, thinness, Wiener, Keldysh, quasi-continuity, Grüter–Widman and Martin kernels find nothing relevant. Layer 12 has only [the exterior Dirichlet problem for the unit sphere](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Harmonic/Exterior/Dirichlet.html#TauCeti.exteriorDirichlet). The library's Phragmén–Lindelöf theorems are for holomorphic functions, not subharmonic ones.

## The frontier

- **Poisson modification.** Glue the ball Poisson integral of `s` into `s` and show the result is superharmonic, harmonic on the ball and at most `s`. The Poisson inequality and the superharmonic Poisson remainder are already there. Positive scalar multiples and the `C²` criterion are small gaps beside it.
- **Harmonicity of the greatest harmonic minorant.** This is Perron's argument with the Harnack principle. It needs Poisson modification, and every general property of the Green function waits on it.
- **General Green function properties.** Symmetry, superharmonicity and positivity are known only on balls and discs, and need extending to arbitrary Greenian sets. Increasing limits, lower semicontinuity, boundary vanishing and the half-plane kernel for `n = 2` also remain.
- **Newtonian potentials and the local Riesz decomposition.** The Riesz measure is in place. What remains is §1.2's `U^μ`, with `−ΔU^μ = μ`, and the Weyl-lemma step of §1.3.
- **Green potentials and the Riesz decomposition.** Green potentials on general Greenian sets and `s = G_Ω μ_s + h`. These need everything above.
