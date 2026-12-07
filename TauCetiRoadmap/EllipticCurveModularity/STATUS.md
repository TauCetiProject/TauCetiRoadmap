<!--tauceti-status:v1 {"roadmap":"EllipticCurveModularity","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer R29.1","state":"unassessed"},{"id":"Layer R29.2","state":"unassessed"},{"id":"Layer R29.3","remaining":"number-field vanishing lemma, existence of an attached newform, integrality of coefficients (IsNewformOf.coeff_int), and the selected newform F_E","state":"partial"},{"id":"Layer R29.4","state":"unassessed"},{"id":"Layer R29.5","state":"unassessed"},{"id":"Layer R29.6","state":"unassessed"}],"readme_sha":"e92bf23dc4dc614524a2f1ac9ca91a9f95e2e5ae471fb2dc69a47136f49e1e1a","roadmap":"EllipticCurveModularity","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: EllipticCurveModularity

This file documents the status of the EllipticCurveModularity roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The attachment predicate of Layer R29.3 is in place, together with its cross-level uniqueness. That layer is partial: the existence of an attached newform, integrality of its coefficients and the newform of the curve have not landed. This is the roadmap's first report, so for the other five layers the supplied material does not show whether anything has landed.

### Named results

- **Uniqueness of the attached newform across levels** — two newforms attached to the same elliptic curve over ℚ have the same level and are the same function on the upper half-plane, so they agree at every Fourier coefficient, including indices dividing the level ([`IsNewformOf.level_eq_and_coe_eq`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Modularity/Newform.html#WeierstrassCurve.IsNewformOf.level_eq_and_coe_eq), [`IsNewformOf.qExpansion_coeff_eq`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Modularity/Newform.html#WeierstrassCurve.IsNewformOf.qExpansion_coeff_eq)).
- **Attachment depends only on almost all coefficients** — if two curves have the same L-function coefficient at all but finitely many primes, a newform is attached to one exactly when it is attached to the other. This is what will make attachment an invariant of the isogeny class ([`isNewformOf_congr`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Modularity/Newform.html#WeierstrassCurve.isNewformOf_congr)).
- **Attachment through Hecke eigenvalues** — a newform is attached exactly when its nebentypus is trivial and its Hecke eigenvalue at ℓ equals a_ℓ(E) for almost all primes ℓ not dividing the level ([`isNewformOf_iff_eventually_eigenvalue_eq`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Modularity/Newform.html#WeierstrassCurve.isNewformOf_iff_eventually_eigenvalue_eq)).

### Notable definitions and infrastructure

- **The attachment predicate** — [`IsNewformOf`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Modularity/Newform.html#WeierstrassCurve.IsNewformOf) says that a weight-two newform of any positive level has trivial nebentypus and Fourier coefficients equal to those of the curve's L-function at almost all primes. It assumes neither that the level is the conductor nor that such a form exists. This is the hypothesis that the local comparison, parametrisation and converse layers are meant to start from.
- **Vanishing of an integer with infinitely many divisors** — an integer divisible by every member of an infinite set of natural numbers is zero ([`Int.eq_zero_of_infinite_dvd`](https://taucetiproject.org/docs/TauCeti/Data/Int/Divisibility.html#Int.eq_zero_of_infinite_dvd)). This is the integer form of the roadmap's vanishing lemma and sits next to the existing version for an integer divisible by almost all primes ([`Int.eq_zero_of_eventually_prime_dvd`](https://taucetiproject.org/docs/TauCeti/Data/Int/CongrAllPrimes.html#Int.eq_zero_of_eventually_prime_dvd)).

### Roadmap coverage

Layer R29.3 is partial. Attachment, its uniqueness at a fixed level and across levels, and its dependence only on almost-all-prime coefficients are done, along with the integer case of the vanishing lemma. The number-field case of that lemma, existence of an attached newform, integrality of the coefficient field (`IsNewformOf.coeff_int`) and the selected newform F_E remain. Layers R29.1 (rational endomorphisms and the 3-, 5- and 15-isogeny j-relations), R29.2 (residual attachment), R29.4 (Tate modules, conductor and Euler factors), R29.5 (isogenies and modular parametrisations) and R29.6 (converse, modularity and the functional equation) are unassessed. Nothing for them landed in the window seen here, and no earlier report records their state.

## The frontier

- **Integer coefficients of an attached newform** — prove `IsNewformOf.coeff_int`: every coefficient of an attached form is a rational integer. Uniqueness is now available. What remains is the Galois-conjugate newform F^σ, which ModularForms Layer 8G is to supply, and the algebraic integrality of newform coefficients.
- **Vanishing of an algebraic integer** — prove that an algebraic integer lying in primes above infinitely many distinct rational primes is zero. The plan is to reduce to the integer case through the norm, using `Algebra.norm_eq_zero_iff`. The integer case is done.
- **Existence of an attached newform and the newform of the curve** — obtain a newform of level N_E with trivial character attached to every E/ℚ, then define F_E. This is blocked on the case K = ℚ of EllipticCurveModularityTotallyReal §4.4 and the newform dictionary of GL2AutomorphicRepresentationsAndTransfer R16.6.1–R16.6.2.
- **Tate-module comparison and exact level** — build an isomorphism V_r(E) ≃ V_r(F) for every r, and use it to show that the level of an attached form is the conductor. This needs the integrality above, Faltings semisimplicity from FaltingsFinitenessAndIsogenyTheorems, and the conductor of NeronModelsAndSemistableAbelianVarieties §5.3a.
- **Rational endomorphisms are integers** — End_ℚ(E) = ℤ, geometric CM included, via the action on the invariant differential. This does not depend on the newform work. The supplied material does not show its status.
