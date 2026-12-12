<!--tauceti-status:v1 {"roadmap":"EllipticCurveModularity","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83","ts":"2026-12-09T12:27:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer R29.1","state":"unassessed"},{"id":"Layer R29.2","state":"unassessed"},{"id":"Layer R29.3","remaining":"existence of an attached newform, integrality of coefficients (IsNewformOf.coeff_int), and the selected newform F_E","state":"partial"},{"id":"Layer R29.4","state":"unassessed"},{"id":"Layer R29.5","state":"unassessed"},{"id":"Layer R29.6","state":"unassessed"}],"readme_sha":"c660697c8d2f32ffefa2d563b0faa62408187308aef968b2a7fa9ac76576722e","roadmap":"EllipticCurveModularity","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83"}-->
# Status: EllipticCurveModularity

This file documents the status of the EllipticCurveModularity roadmap up until `e84b508` (2026-12-09T12:27:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer R29.3 has the attachment predicate, uniqueness of attached newforms across levels, and the vanishing lemma for algebraic integers. The layer is still partial, because the existence of an attached newform, the integrality of its coefficients and the newform of the curve have not landed. For the other five layers, the supplied material does not show whether anything has landed.

### Named results

- **Uniqueness of the attached newform across levels** — two newforms attached to the same elliptic curve over ℚ have the same level and are the same function on the upper half-plane, so they agree at every Fourier coefficient, including indices dividing the level ([`IsNewformOf.level_eq_and_coe_eq`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Modularity/Newform.html#WeierstrassCurve.IsNewformOf.level_eq_and_coe_eq), [`IsNewformOf.qExpansion_coeff_eq`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Modularity/Newform.html#WeierstrassCurve.IsNewformOf.qExpansion_coeff_eq)).
- **Attachment depends only on almost all coefficients** — if two curves have the same L-function coefficient at all but finitely many primes, a newform is attached to one exactly when it is attached to the other. This is what will make attachment an invariant of the isogeny class ([`isNewformOf_congr`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Modularity/Newform.html#WeierstrassCurve.isNewformOf_congr)).
- **Attachment through Hecke eigenvalues** — a newform is attached exactly when its nebentypus is trivial and its Hecke eigenvalue at ℓ equals a_ℓ(E) for almost all primes ℓ not dividing the level ([`isNewformOf_iff_eventually_eigenvalue_eq`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Modularity/Newform.html#WeierstrassCurve.isNewformOf_iff_eventually_eigenvalue_eq)).
- **Vanishing of an algebraic integer** — an algebraic integer that lies, for infinitely many natural numbers p, in an ideal whose contraction to ℤ is contained in (p), is zero ([`NumberField.RingOfIntegers.eq_zero_of_infinite_ideal_contractions_le_span`](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/RingOfIntegers/InfiniteIdealContractions.html#NumberField.RingOfIntegers.eq_zero_of_infinite_ideal_contractions_le_span)). This covers the roadmap's statement about primes above infinitely many rational primes, and it also holds for elements integral over ℤ in any ring without zero divisors ([`IsIntegral.eq_zero_of_infinite_ideal_contractions_le_span`](https://taucetiproject.org/docs/TauCeti/FieldTheory/Minpoly/IdealContraction.html#IsIntegral.eq_zero_of_infinite_ideal_contractions_le_span)). The integer case is [`Int.eq_zero_of_infinite_dvd`](https://taucetiproject.org/docs/TauCeti/Data/Int/Divisibility.html#Int.eq_zero_of_infinite_dvd).

### Notable definitions and infrastructure

- **The attachment predicate** — [`IsNewformOf`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/Modularity/Newform.html#WeierstrassCurve.IsNewformOf) says that a weight-two newform of any positive level has trivial nebentypus and Fourier coefficients equal to those of the curve's L-function at almost all primes. It assumes neither that the level is the conductor nor that such a form exists. The local comparison, parametrisation and converse layers are meant to start from this hypothesis.

### Roadmap coverage

Layer R29.3 is partial. The following are done: attachment, its uniqueness at a fixed level and across levels, its dependence only on coefficients at almost all primes, and the vanishing lemma in both its integer and number-field forms. Three things remain: existence of an attached newform, integrality of its coefficients (`IsNewformOf.coeff_int`), and the selected newform F_E. Layers R29.1 (rational endomorphisms and the 3-, 5- and 15-isogeny j-relations), R29.2 (residual attachment), R29.4 (Tate modules, conductor and Euler factors), R29.5 (isogenies and modular parametrisations) and R29.6 (converse, modularity and the functional equation) are unassessed. Nothing for them has appeared in the windows seen so far, and no report records their state.

## The frontier

- **Integer coefficients of an attached newform** — prove `IsNewformOf.coeff_int`, which says every coefficient of an attached form is a rational integer. Uniqueness is available. What is missing is the Galois-conjugate newform F^σ, which ModularForms Layer 8G is to supply, and the algebraic integrality of newform coefficients.
- **Existence of an attached newform and the newform of the curve** — obtain a newform of level N_E with trivial character attached to every E/ℚ, then define F_E with its attachment, uniqueness and integrality API. This is blocked on the case K = ℚ of EllipticCurveModularityTotallyReal §4.4 and on the newform dictionary of GL2AutomorphicRepresentationsAndTransfer R16.6.1–R16.6.2.
- **Rational endomorphisms are integers** — prove End_ℚ(E) = ℤ, geometric CM included, via the action on the invariant differential. This does not depend on the newform work. The supplied material does not show its status.
- **Tate-module comparison and exact level** — build an isomorphism V_r(E) ≃ V_r(F) for every r, and use it to show that the level of an attached form is the conductor. This needs the integrality above, Faltings semisimplicity from FaltingsFinitenessAndIsogenyTheorems, and the conductor of NeronModelsAndSemistableAbelianVarieties §5.3a.
- **Residual attachment** — define residual attachment at a prime and derive it from `IsNewformOf`. The derivation uses the exact level and all-coefficient comparison of R29.4.
