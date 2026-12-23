<!--tauceti-status:v1 {"roadmap":"CharacterizationsOfTheNormalLaw","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"2.3 exponential moments from an analytic characteristic function; 2.4 Marcinkiewicz's theorem","state":"partial"},{"id":"Layer 3","remaining":"the Herschel–Maxwell theorem (3.2)","state":"partial"},{"id":"Layer 4","remaining":"the Darmois–Skitovich theorem and the Kac–Bernstein theorem","state":"untouched"},{"id":"Layer 5","state":"done"}],"readme_sha":"10c7a661831500912bddbc13b31a0dcbef7a92c76172d5397c7fbd509674eb03","roadmap":"CharacterizationsOfTheNormalLaw","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: CharacterizationsOfTheNormalLaw

This file documents the status of the CharacterizationsOfTheNormalLaw roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 5 are done: Cramér's decomposition theorem, the sample-mean characterization and Lukacs' gamma characterization are all proved. Layers 2 and 3 are partial. Exponential moments from analyticity, Marcinkiewicz's theorem and the Herschel–Maxwell theorem are missing. Layer 4, independent linear forms, has not begun.

### Named results

- **Cramér's decomposition theorem**: for independent real random variables, the sum is normal if and only if both summands are. There is no moment or nondegeneracy hypothesis ([`IndepFun.hasGaussianLaw_add_iff`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Decomposition.html#ProbabilityTheory.IndepFun.hasGaussianLaw_add_iff)).
- **Pólya's theorem**: suppose the normalized sum `(X₁ + X₂)/√2` of two independent identically distributed variables has their common law. Then that law is centered normal ([`IndepFun.hasLaw_gaussianReal_of_identDistrib_add_div_sqrt_two`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/Polya.html#ProbabilityTheory.IndepFun.hasLaw_gaussianReal_of_identDistrib_add_div_sqrt_two)).
- **Independence of the sample mean and the sum of squared deviations**: for at least two i.i.d. observations, this independence forces the common law to be normal ([`hasGaussianLaw_of_indepFun_sampleMean_sumSq`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/SampleMeanIndependence.html#TauCeti.hasGaussianLaw_of_indepFun_sampleMean_sumSq)).
- **Lukacs' characterization of the gamma law**: take independent, almost surely positive `X` and `Y`, with `X` not almost surely constant. Then `X/(X + Y)` is independent of `X + Y` exactly when `X` and `Y` are gamma laws with a common rate ([`indepFun_div_add_add_iff`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gamma/Lukacs.html#TauCeti.Probability.indepFun_div_add_add_iff)).
- **Even moments from smooth characteristic functions**: a characteristic function that is `C^(2k)` at `0` gives a moment of order `2k` ([`ContDiffAt.memLp_id_of_charFun`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/CharacteristicFunction/Moments.html#ContDiffAt.memLp_id_of_charFun)).

### Notable definitions and infrastructure

- **Zero-free moment generating functions.** Suppose a variable has a square-exponential moment and its complex moment generating function has no zeros. Then that function is the exponential of a polynomial of degree at most two ([`exists_complexMGF_eq_cexp_eval_of_integrable_exp_mul_sq`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/ComplexMGF.html#TauCeti.exists_complexMGF_eq_cexp_eval_of_integrable_exp_mul_sq)). This is the analytic core of Cramér's theorem. It is the shape of argument that Marcinkiewicz's theorem will also need.
- **The Gaussian characteristic-function equation.** Take a law with a second moment whose characteristic function satisfies `φ''φ − φ'² = cφ²` wherever `φ ≠ 0`. Then the law is normal ([`eq_gaussianReal_of_deriv_charFun`](https://taucetiproject.org/docs/TauCeti/Probability/Distributions/Gaussian/CharFun.html#TauCeti.Probability.eq_gaussianReal_of_deriv_charFun)). This reduces moment identities coming from independence to an ODE.
- **Laplace determinacy on the half-line.** A finite measure on `[0, ∞)` is determined by its moment generating function on `(−∞, 0)` ([`Measure.ext_of_mgf_eqOn_Iio`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/LaplaceDeterminacy/Basic.html#TauCeti.Measure.ext_of_mgf_eqOn_Iio)). This identifies the gamma laws in Lukacs' theorem.

### Roadmap coverage

Two layers are done. Layer 1 consists of Cramér's theorem. Layer 5 consists of §5.1 and §5.2, and Lukacs is proved as the full equivalence.

Two layers are partial:

- Layer 2 has §2.1 ([`memLp_of_tail_le_mul`](https://taucetiproject.org/docs/TauCeti/Probability/Moments/Tail/Recursion.html#TauCeti.memLp_of_tail_le_mul)) and §2.2. It lacks §2.3, exponential moments from an analytic characteristic function, and §2.4, Marcinkiewicz's theorem. The tree index has no declaration for either.
- Layer 3 has Pólya's theorem. It lacks the Herschel–Maxwell theorem. The tree has isometry invariance of the standard Gaussian, but nothing characterizing isotropic laws with independent coordinates.

Layer 4 is untouched. The tree index has no Darmois–Skitovich or Kac–Bernstein theorem.

## The frontier

- **The Herschel–Maxwell theorem (§3.2).** Pólya's theorem, its only prerequisite, is now in. The forward direction needs a transposition and the rotation by `π/4` to put `(X₁ + X₂)/√2` in Pólya's form. The backward direction is the isometry invariance of a scaled `stdGaussian` on a product of centered normals.
- **Exponential moments from analyticity (§2.3).** §2.2 now supplies all even moments. What remains is the Cauchy-estimate bound `m₂ₖ ≤ (2k)! M / A^(2k)`, summing it to `E exp(a|X|) < ∞`, and the identity-theorem extension of `f`.
- **Marcinkiewicz's theorem (§2.4).** This depends on §2.3. Then comes the ridge inequality `Re Q(x + iy) ≤ Re Q(iy)` and the polar-angle argument ruling out degree at least three.
- **The Darmois–Skitovich theorem (§4.1).** Cramér's theorem and the tail recursion of §2.1 are in place, so the blocker is Marcinkiewicz's theorem. Also missing are the tail estimate for `maxᵢ |Xᵢ|` and the differential-operator argument that makes each log-characteristic function a polynomial.
- **The Kac–Bernstein theorem (§4.2).** Once §4.1 lands, this is the case `ι = Fin 2` plus a covariance computation. The backward direction needs only Mathlib's jointly Gaussian independence criterion.
