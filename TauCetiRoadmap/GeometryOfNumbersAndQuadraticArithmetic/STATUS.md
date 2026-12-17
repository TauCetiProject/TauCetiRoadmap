<!--tauceti-status:v1 {"roadmap":"GeometryOfNumbersAndQuadraticArithmetic","to_sha":"3950d3e65adecfd7c8ff05aa7e8f406370c30566","ts":"2026-12-16T22:36:01Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"comparison theorems of §§2.1 and 2.3, genus and spinor genus, invariant factors, hermitian theory beyond 2.7.1, quaternionic lattices","state":"partial"},{"id":"Layer 3","remaining":"the finite hermitian isometry formula 3.1.3, local densities and Siegel polynomials, mass, theta coefficients","state":"partial"},{"id":"Layer 4","remaining":"GoodOn API and nondivergence, averaging API, Ratner's theorems, Oppenheim and Duke, general transference, star bodies, Siegel mean value","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"all hermitian K-theory of exact categories; of §6.8 the zero counts over general finite fields, Wall forms and formations","state":"partial"}],"readme_sha":"dd624f7fb0abe79985939238182896128a0d5a896f7e8877f18cbec3f14d368a","roadmap":"GeometryOfNumbersAndQuadraticArithmetic","to_sha":"3950d3e65adecfd7c8ff05aa7e8f406370c30566"}-->
# Status: GeometryOfNumbersAndQuadraticArithmetic

This file documents the status of the GeometryOfNumbersAndQuadraticArithmetic roadmap up until `3950d3e` (2026-12-16T22:36:01Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 0, 1 and 5 are done. Layer 2 has its headline results but several sections are still open, and Layer 3 has only its finite hermitian counts. Layer 4 has ergodic decomposition, recurrence and the polynomial sublevel estimate, but none of its theorems on flows, transference or star bodies. In Layer 6 only the finite-field Arf theory is present. The hermitian K-theory of exact categories has not begun.

### Named results

- **The LLL approximation factor**: the first vector b₀ of an LLL-reduced family satisfies ‖b₀‖² ≤ 2^(n−1)‖x‖² for every nonzero x in its integer span ([`IsLLLReduced.norm_sq_le_two_pow_mul_norm_sq`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/GramSchmidt/LLL.html#InnerProductSpace.IsLLLReduced.norm_sq_le_two_pow_mul_norm_sq)).
- **The primitive orthogonal covolume**: let Δ be a unimodular lattice and W a subspace that Δ ∩ W spans. Then Δ ∩ W and Δ ∩ W⊥ have equal covolumes ([`ZLattice.IsUnimodular.covolume_comap_orthogonal`](https://taucetiproject.org/docs/TauCeti/Algebra/Module/ZLattice/OrthogonalIntersection.html#ZLattice.IsUnimodular.covolume_comap_orthogonal)).
- **The atomic normal form**: over a discrete valuation ring, in any characteristic, every quadratic form on a finite projective module is an orthogonal sum of scaled unary and dyadic binary blocks and a zero part ([`QuadraticMap.exists_atomic_normal_form`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Atomic.html#QuadraticMap.exists_atomic_normal_form)).
- **Arf's theorem over a finite field**: in characteristic two, two quadratic forms with nondegenerate polar forms are isometric exactly when they have the same dimension and the same trace-Arf invariant ([`QuadraticMap.equivalent_iff_finrank_eq_and_traceArf_eq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Arf/FiniteField.html#QuadraticMap.equivalent_iff_finrank_eq_and_traceArf_eq)).
- **Ergodicity of the components of an action**: for a measure-preserving action of a countable monoid, almost every component of the ergodic decomposition is ergodic ([`ae_ergodicSMul_actionComponentKernel`](https://taucetiproject.org/docs/TauCeti/Dynamics/Ergodic/Action/Decomposition.html#TauCeti.ae_ergodicSMul_actionComponentKernel)).

### Notable definitions and infrastructure

- [`IntegralQuadraticLattice`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/IntegralLattice/Basic.html#TauCeti.IntegralQuadraticLattice) is a full lattice over a Dedekind domain on which the quadratic map is integral. It comes with localisation, local–global tests and [descent from completions](https://taucetiproject.org/docs/TauCeti/Algebra/Module/Lattice/Completion.html#Submodule.IsFullLattice.comap_span_image_completion), the base for the genus.
- The [hermitian embedding count](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Hermitian/RepresentationCount.html#Matrix.hermitianEmbeddingCount) is the number of injective solutions of XᴴGX = B over a finite star ring. The finite-field isometry formula of §3.1 will be stated in terms of it.
- The [polynomial sublevel bound](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Polynomial/Sublevel.html#TauCeti.Polynomial.exists_polynomial_sublevel_bound) says that a bounded-degree polynomial path reaching norm r on an interval is small on only a prescribed fraction of it. It is proved through Lagrange interpolation at separated nodes. This is the analytic content of `polynomial_good`, the input to Kleinbock–Margulis nondivergence.

### Roadmap coverage

- **Done (Layers 0, 1, 5).** Layer 1 was closed by the [intrinsic ball bound](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Haar/Cube.html#TauCeti.ofReal_two_mul_div_sqrt_finrank_pow_le_volume_closedBall) vol B(r) ≥ (2r/√d)^d on any d-dimensional real inner product space, together with the orthonormal-cube volume. As the roadmap intends, the LLL reduction algorithm is not formalised.
- **Partial (Layer 2).** Present: §2.6, the descent of §2.2, the polar-pairing translation and the bare integral hermitian lattice. Open: the comparison theorems of §§2.1 and 2.3, genus and spinor genus over a number field, invariant factors, the rest of the hermitian theory and quaternionic lattices.
- **Partial (Layer 3).** Only 3.1.1–3.1.2 are present. A search found no isometry formula 3.1.3, and §§3.2–3.4 have not begun.
- **Partial (Layer 4).** Present: entropy, Kac's identity, the component kernel with ergodic components, recurrence lemmas, the polynomial sublevel bound, vague limits of measures, a Mautner-type event lemma, theta inputs for Duke's theorem and a rank-two dual-minima bound. Not proved: the `GoodOn` API, nondivergence, the averaging API, Ratner's theorems, Oppenheim, Duke, general transference, star bodies and Siegel's mean value theorem.
- **Partial (Layer 6).** Of §6.8, the Arf theory over finite fields of characteristic two is present, with zero counts over 𝔽₂ only. All of §§6.1–6.7 and 6.9–6.12 is open.

## The frontier

- **Polynomial goodness and quantitative nondivergence (§4.2)**: the sublevel estimate exists for polynomial paths. Still missing: the `GoodOn` predicate with `polynomial_good`, `primitiveExteriorCovolume`, `integralPrimitiveSubgroup` and the rank-increasing extension bound. Each is needed before `quantitative_nondivergence` and Dani–Margulis.
- **The finite hermitian isometry formula (3.1.3)**: the embedding counts exist. What remains is the count q^{n(2m−n)}∏(1−(−q)^{i−m}) itself, via the norm-fibre count and the order of the finite unitary group.
- **Arf zero counts over a general finite field (§6.8)**: over 𝔽₂ the count 2^(2m−1) ± 2^(m−1) [is proved](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Arf/Basic.html#QuadraticMap.natCard_subtype_apply_eq_zero_of_arf_eq_zero). The count Q^(2m−1) ± (Q−1)Q^(m−1) over a field of size Q was not found. Its main input, the [trace Gauss sum formula](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/QuadraticForm/Arf/Trace.html#QuadraticMap.traceGaussSum_eq_of_finrank_eq), is present.
- **`ActionErgodicKernel` and averaging sequences (§4.2)**: ergodic components are proved. Still to do: package the kernel as the roadmap's structure with restriction to conull invariant sets, then build `normalizedActionAverage`, `AveragingSequence` and the tempered pointwise theorem.
- **The genus (2.4.1)**: the completion descent is in place. The genus also needs the local isometry classification from QuadraticFormInvariants and GlobalQuadraticForms Layer 6.
