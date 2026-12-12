<!--tauceti-status:v1 {"roadmap":"PeriodicPointsOfHyperbolicToralAutomorphisms","to_sha":"faebe01bee4552a699d4676eca129a782bc73317","ts":"2026-12-07T10:52:47Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the definitions IsHyperbolic (0.2), artinMazurZeta (0.4) and homoclinicSet (0.5)","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"growth of fixed-point counts to the log Mahler measure (2.1) and the 2-dimensional zeta function (2.2)","state":"untouched"},{"id":"Layer 3","remaining":"Möbius formula for points of least period m and its divisibility by m (3.1)","state":"untouched"},{"id":"Layer 4","remaining":"homoclinic group isomorphic to Z^d (4.1) and affineness of topological conjugacies (4.2)","state":"untouched"}],"readme_sha":"08fefb24b4f5eb1f964915329e9e4add300667187888d0956d72595802a268d5","roadmap":"PeriodicPointsOfHyperbolicToralAutomorphisms","to_sha":"faebe01bee4552a699d4676eca129a782bc73317"}-->
# Status: PeriodicPointsOfHyperbolicToralAutomorphisms

This file documents the status of the PeriodicPointsOfHyperbolicToralAutomorphisms roadmap up until `faebe01` (2026-12-07T10:52:47Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: the fixed points of every iterate of a toral endomorphism are counted, and the periodic points of a toral automorphism with no root-of-unity eigenvalue are identified with the rational points. The roadmap's own definitions of hyperbolicity, the dynamical zeta function and the homoclinic set are not yet in evidence, and nothing has landed for growth, the zeta function, least periods or homoclinic points (Layers 2–4).

### Named results

- **Periodic points are the rational points** — for an integer matrix `A` with `det A = ±1` and `det(1 − Aⁿ) ≠ 0` for every `n > 0`, a point of the torus is periodic under `f_A` exactly when it has finite order ([`TauCeti.mem_periodicPts_toralEndomorphism_iff_isOfFinAddOrder`](https://taucetiproject.org/docs/TauCeti/Dynamics/PeriodicPts/ToralEndomorphism.html#TauCeti.mem_periodicPts_toralEndomorphism_iff_isOfFinAddOrder)); this is the roadmap's first headline theorem, target 1.3.
- **The fixed-point count of an iterate** — for every square integer matrix `A` and every `n`, the `n`-th iterate of `f_A` has `|det(1 − Aⁿ)|` fixed points in the `Nat.card` sense, finitely many exactly when that determinant is nonzero ([`TauCeti.natCard_fixedPoints_iterate_toralEndomorphism`](https://taucetiproject.org/docs/TauCeti/Dynamics/PeriodicPts/ToralEndomorphism.html#TauCeti.natCard_fixedPoints_iterate_toralEndomorphism), [`TauCeti.finite_fixedPoints_iterate_toralEndomorphism_iff`](https://taucetiproject.org/docs/TauCeti/Dynamics/PeriodicPts/ToralEndomorphism.html#TauCeti.finite_fixedPoints_iterate_toralEndomorphism_iff)); this packages the supplied counts 1.1 and 1.2 in the form every later layer will use.
- **Orders of periodic points divide the count** — a point of period `n` has additive order dividing `|det(1 − Aⁿ)|` ([`TauCeti.addOrderOf_dvd_natAbs_det_of_isPeriodicPt_toralEndomorphism`](https://taucetiproject.org/docs/TauCeti/Dynamics/PeriodicPts/ToralEndomorphism.html#TauCeti.addOrderOf_dvd_natAbs_det_of_isPeriodicPt_toralEndomorphism)), the "only if" half of 1.3.

### Notable definitions and infrastructure

- **Iterates as powers** — the iterates of `f_A` are the toral endomorphisms of the powers of `A` ([`TauCeti.iterate_toralEndomorphism`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/ToralEndomorphism.html#TauCeti.iterate_toralEndomorphism)), so their fixed sets are kernels of `f_{1 − Aⁿ}` ([`TauCeti.fixedPoints_iterate_toralEndomorphism`](https://taucetiproject.org/docs/TauCeti/Dynamics/PeriodicPts/ToralEndomorphism.html#TauCeti.fixedPoints_iterate_toralEndomorphism)); this is the bridge from determinants to dynamics that Layers 2 and 3 need.
- **Finite permutations are periodic** — a map that is injective on a finite invariant set makes every point of it periodic ([`Set.MapsTo.mem_periodicPts`](https://taucetiproject.org/docs/TauCeti/Dynamics/PeriodicPts/Finite.html#Set.MapsTo.mem_periodicPts)), used with the injectivity of a determinant-`±1` toral map ([`TauCeti.toralEndomorphism_injective`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/ToralEndomorphism.html#TauCeti.toralEndomorphism_injective)).

### Roadmap coverage

Layer 1 is done: 1.1 and 1.2 are stated for iterates of `f_A`, and 1.3 is proved, with the cat map and the doubling map of the circle as checks. Layer 0 is partial: the toral endomorphism and its composition law are in place, but `IsHyperbolic`, the Artin–Mazur zeta function and the homoclinic set (0.2, 0.4, 0.5) have not been seen in the supplied material. Layers 2, 3 and 4 are untouched.

## The frontier

- **Points of least period `m` (3.1)** — Möbius inversion of the counts over divisors of `m` and divisibility of the result by `m`; this needs only Layer 1, now done, and Mathlib's divisor-closed Möbius inversion.
- **Exponential growth (2.1)** — `(1/m) log #Fix(f_A^m)` tends to the logarithmic Mahler measure of the characteristic polynomial; first needs `IsHyperbolic` (0.2) and the factorisation `det(Aᵐ − 1) = Π (λᵢᵐ − 1)` over `ℂ`.
- **The zeta function in dimension two (2.2)** — `artinMazurZeta f_A · (1 − |τ|t + δt²) = (1 − σt)(1 − σδt)`; first needs the definition 0.4, then the power-series identity `tZ' = ZG`.
- **The homoclinic group is `ℤ^d` (4.1)** — needs the definition 0.5 and the stable/unstable splitting of a hyperbolic real matrix with its contraction constants, none of which has landed.
- **Conjugacies are affine (4.2)** — the Adler–Palais rigidity theorem; needs the covering-map lift of a torus homeomorphism to `ℝ^d` and the same hyperbolic splitting as 4.1.
