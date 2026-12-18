<!--tauceti-status:v1 {"roadmap":"GeometryOfNumbersAndQuadraticArithmetic","to_sha":"b31dc62b2a489c8c1f7904e3002eea3556927c88","ts":"2026-12-17T16:45:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"comparison theorems of §§2.1 and 2.3, genus and spinor genus, invariant factors, hermitian theory beyond 2.7.1, quaternionic lattices","state":"partial"},{"id":"Layer 3","remaining":"the finite hermitian isometry formula 3.1.3, local densities and Siegel polynomials, mass, theta coefficients","state":"partial"},{"id":"Layer 4","remaining":"GoodOn API and nondivergence, tempered maximal inequality and averaging API, Ratner's theorems, Oppenheim and Duke, transference, star bodies, Siegel mean value","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"all hermitian K-theory of exact categories; of §6.8 the zero counts over general finite fields, Wall forms and formations","state":"partial"}],"readme_sha":"dd624f7fb0abe79985939238182896128a0d5a896f7e8877f18cbec3f14d368a","roadmap":"GeometryOfNumbersAndQuadraticArithmetic","to_sha":"b31dc62b2a489c8c1f7904e3002eea3556927c88"}-->
# Status: GeometryOfNumbersAndQuadraticArithmetic

This file documents the status of the GeometryOfNumbersAndQuadraticArithmetic roadmap up until `b31dc62` (2026-12-17T16:45:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0, 1 and 5 are done. Layer 2 has its headline results, but several sections are open. Layer 3 has only its finite hermitian counts. Layer 4 has a broad base for measure classification and nondivergence, but none of its theorems on flows, transference or star bodies. Layer 6 has only the finite-field Arf theory; the hermitian K-theory of exact categories has not begun.

### Named results

- **The LLL approximation factor** — the first vector b₀ of an LLL-reduced family satisfies ‖b₀‖² ≤ 2^(n−1)‖x‖² for every nonzero x in its integer span ([`IsLLLReduced.norm_sq_le_two_pow_mul_norm_sq`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/GramSchmidt/LLL.html#InnerProductSpace.IsLLLReduced.norm_sq_le_two_pow_mul_norm_sq)).
- **The primitive orthogonal covolume** — if Δ is unimodular and Δ ∩ W spans W, then Δ ∩ W and Δ ∩ W⊥ have equal covolumes ([`ZLattice.IsUnimodular.covolume_comap_orthogonal`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ZLattice/OrthogonalIntersection.html#ZLattice.IsUnimodular.covolume_comap_orthogonal)).
- **The atomic normal form** — over a discrete valuation ring, in any characteristic, every quadratic form on a finite projective module is an orthogonal sum of scaled unary and dyadic binary blocks and a zero part ([`QuadraticMap.exists_atomic_normal_form`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Atomic.html#QuadraticMap.exists_atomic_normal_form)).
- **Arf's theorem over a finite field** — in characteristic two, two quadratic forms with nondegenerate polar forms are isometric exactly when they have the same dimension and trace-Arf invariant ([`QuadraticMap.equivalent_iff_finrank_eq_and_traceArf_eq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Arf/FiniteField.html#QuadraticMap.equivalent_iff_finrank_eq_and_traceArf_eq)).
- **Ergodicity of the components of an action** — for a measure-preserving action of a countable monoid, almost every component of the ergodic decomposition is ergodic ([`ae_ergodicSMul_actionComponentKernel`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/Action/Decomposition.html#TauCeti.ae_ergodicSMul_actionComponentKernel)).

### Notable definitions and infrastructure

- An [`IntegralQuadraticLattice`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/IntegralLattice/Basic.html#TauCeti.IntegralQuadraticLattice) is a full lattice over a Dedekind domain on which the quadratic map is integral. With localisation, local–global tests and descent from completions, it is the base for the genus.
- The [polynomial sublevel bound](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Polynomial/Sublevel.html#TauCeti.Polynomial.exists_polynomial_sublevel_bound): a bounded-degree polynomial path reaching norm r on an interval is small on only a prescribed fraction of it. This is the analytic content of `polynomial_good`, the input to Kleinbock–Margulis nondivergence.
- [Closed homogeneous orbits](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/Action/HomogeneousMeasure.html#MeasureTheory.Measure.HasClosedHomogeneousOrbit), the conclusion of measure classification, with a [criterion](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/Action/HomogeneousMeasure.html#MeasureTheory.Measure.hasClosedHomogeneousOrbit_iff_measure_setOf_isClosed_orbit_connectedSMulStabilizer_ne_zero): for a connected ergodic subgroup, a measure has one exactly when the identity component of the measure's stabilizer has closed orbits on a set of positive measure.

### Roadmap coverage

- **Done (Layers 0, 1, 5).** Layer 0 ends with reciprocal Gram determinants for biorthogonal families, Layer 1 with the ball bound vol B(r) ≥ (2r/√d)^d. As the roadmap intends, the LLL reduction algorithm is not formalised.
- **Partial (Layer 2).** Present: §2.6, the descent of §2.2, the polar-pairing translation and the bare integral hermitian lattice. Not found: the comparison theorems of §§2.1 and 2.3, genus and spinor genus over a number field, invariant factors over a discrete valuation ring, the rest of the hermitian theory and quaternionic lattices.
- **Partial (Layer 3).** Only 3.1.1–3.1.2 are present. The isometry formula 3.1.3 was not found, nor the roadmap's local densities, Siegel polynomials, number-field mass or theta coefficients.
- **Partial (Layer 4).** Present: entropy, Kac's identity, ergodic components, recurrence and simultaneous-return lemmas, vague limits, a Mautner-type lemma, the polynomial sublevel bound, maximal unipotent subgroups, closed homogeneous orbits, tempered Følner sequences, compactness of thick parts, theta inputs for Duke's theorem and a rank-two dual-minima bound. Not found: the `GoodOn` API, nondivergence, the averaging API, Ratner's theorems, Oppenheim, Duke, general transference, star bodies and Siegel's mean value theorem.
- **Partial (Layer 6).** In §6.8, the Arf theory over finite fields of characteristic two is present, with zero counts over 𝔽₂ only. All of §§6.1–6.7 and 6.9–6.12 is open.

## The frontier

- **Polynomial goodness and quantitative nondivergence (§4.2)**: the sublevel estimate exists. A search found no `GoodOn` predicate, `primitiveExteriorCovolume`, `integralPrimitiveSubgroup` or rank-increasing extension bound; each precedes `quantitative_nondivergence` and Dani–Margulis.
- **Tempered averaging (§4.2)**: [tempered Følner sequences](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Group/Foelner/Tempered.html#TauCeti.MeasureTheory.IsTemperedFoelner) have their API. Still missing are `expanding_unipotent_temperedFolner`, `tempered_action_maximal_inequality`, and the packaging of ergodic components as `ActionErgodicKernel` with its averaging sequences.
- **The finite hermitian isometry formula (3.1.3)**: the [embedding count](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Hermitian/RepresentationCount.html#Matrix.hermitianEmbeddingCount) exists; the product formula q^{n(2m−n)}∏(1−(−q)^{i−m}) does not.
- **Maximal unipotent ergodicity and property D (§4.2)**: maximal unipotent subgroups exist, but neither `maximal_unipotent_ergodicity` nor `unipotentPropertyD` was found. Both need the Howe–Moore theorem from ProbabilisticAndMetricNumberTheory §4.9a, which a search did not find.
- **Arf zero counts over a general finite field (§6.8)**: over 𝔽₂ the count 2^(2m−1) ± 2^(m−1) [is proved](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Arf/Basic.html#QuadraticMap.natCard_subtype_apply_eq_zero_of_arf_eq_zero). The count over a field of size Q was not found, though its main input, the [trace Gauss sum formula](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Arf/Trace.html#QuadraticMap.traceGaussSum_eq_of_finrank_eq), is present.
