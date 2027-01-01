<!--tauceti-status:v1 {"roadmap":"CertifiedModularFunctionComputation","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c","ts":"2026-12-28T10:20:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the finite collocation matrix, its origin-phase character-sum identity and the uniform residual bound Lu = E with ‖E‖ ≤ ηM₀","state":"untouched"},{"id":"Layer 3","remaining":"injectivity and dimension bound for κ \u003c 1, conditional and affine enclosures, actual-entry enclosures","state":"untouched"},{"id":"Layer 4","remaining":"gauge and vector-valued transport to actual components, natural multiplicity decomposition, ordinary-module graded-dimension specialisation","state":"partial"}],"readme_sha":"10fcb26a8d2f62d43b76ef7eb6150d05b79b053cf1265003b5c2ae0fe846979b","roadmap":"CertifiedModularFunctionComputation","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c"}-->
# Status: CertifiedModularFunctionComputation

This file documents the status of the CertifiedModularFunctionComputation roadmap up until `aa5dd2c` (2026-12-28T10:20:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the horocycle norm bound, is done for functions given with their shifted expansions as hypotheses. Layer 4, the coefficient-certificate consumers, is partial: its formal headline targets, the certified radius for positive quotients, the whole-tail certificate and scalar cusp uniqueness are in place. Its transport to vector-valued components is not. Layers 2 and 3, the collocation residual and the injectivity certificate, have not begun.

### Named results

- **The horocycle bound from retained coefficients**: if F has shifted expansions with cutoffs N_i + r_i ≥ 0, then the supremum of ‖F‖ on the segment x + iy₀, |x| ≤ 1/2, is at most σA‖u‖/(1 − σδ), in terms of the retained coefficients u alone. This is the global bound M₀ ≤ B‖u‖ of Layer 1 ([`iSup_norm_apply_add_mul_I_le_of_eq_smul_mulVec`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CertifiedComputation/HorocycleBound.html#TauCeti.iSup_norm_apply_add_mul_I_le_of_eq_smul_mulVec)).
- **Positive quotients have a certified radius**: if C(1 − B) = A and the weighted sum of the b_n is below 1 at radius ρ, then C's series converges to A(x)/(1 − B(x)) on the closed disc of radius ρ, with an explicit truncation bound ([`hasSum_coeff_smul_pow_of_mul_one_sub_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Geometric/Evaluation.html#PowerSeries.hasSum_coeff_smul_pow_of_mul_one_sub_eq)).
- **Natural coefficients over a positive geometric denominator**: if C(1 − B) = A with A and B natural and B's constant term nilpotent, then C has natural coefficients in every degree ([`hasNaturalCoefficients_of_mul_one_sub_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/NaturalCoefficients.html#PowerSeries.hasNaturalCoefficients_of_mul_one_sub_eq)).
- **Coefficient uniqueness at the cusp**: two power series in the same positive-width q-parameter that sum to the same function eventually at i∞ have equal coefficients ([`coeff_eq_of_hasSum_qParam_atImInfty`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/QExpansion/CoefficientUniqueness.html#TauCeti.UpperHalfPlane.coeff_eq_of_hasSum_qParam_atImInfty)).
- **The colored Euler product characterisation**: a series is the image of the colored-partition series exactly when it inverts every finite Euler denominator through the degrees that prefix can see ([`eq_map_coloredEulerSeries_iff_coeff_mul_finiteEulerDenominator`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/ColoredEuler.html#TauCeti.eq_map_coloredEulerSeries_iff_coeff_mul_finiteEulerDenominator)).

### Notable definitions and infrastructure

- The [coefficient bound from one period of a horizontal line](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/QuasiPeriodic/ShiftedSeries.html#TauCeti.norm_le_mul_exp_of_hasSum_mul_cexp) and the [explicit geometric tail](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/QuasiPeriodic/ShiftedSeries.html#TauCeti.norm_sub_sum_Ico_mul_cexp_le) for shifted exponential series are the estimates Layer 2's residual bound will reuse for both discarded tails.
- The [coefficient tail certificate](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CertifiedComputation/CoefficientAdmissibility.html#TauCeti.ComplexCoefficientTailCertificate) packages a cutoff, prefix witnesses, main terms and errors. It certifies natural coefficients in every degree and transports along exact coefficient equality.
- A [checked decision procedure for integer linear systems](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/RectangularDiagonal/Decision.html#TauCeti.RawIntegerCertificate.checkedIntegerDecision) takes a rectangular diagonal certificate D = UMV. It returns either a solution, with all solutions parametrised by free coordinates, or a congruence obstruction. This is the kind of exact cokernel obstruction and kernel lattice that §4.6 requires for singular matrix recurrences.

### Roadmap coverage

**Layer 1** is done. Its pieces are the finiteness of M₀, coefficient extraction at height y₀, the explicit tails, the two-endpoint retained-part bound and the global bound M₀ ≤ B‖u‖. The function enters as a map ℂ → ℂ^ι with its expansions as hypotheses, not through the vector-valued carrier.

**Layers 2 and 3** are untouched. Searching the tree finds no collocation matrix V, no origin-phase character-sum identity, no residual bound Lu = E, and no injectivity, dimension-bound or enclosure theorem for a coefficient map. Layer 3's matrix input, the [approximate-inverse residual bound](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/ApproximateInverse.html#Matrix.det_ne_zero_and_norm_inv_mulVec_sub_le), exists.

**Layer 4** is partial. Done:
- the positive-denominator and colored-Euler formal targets;
- the certified radius for positive quotients;
- the whole-tail nonnegativity certificate;
- scalar cusp uniqueness.

Not found:
- the gauge and vector-valued transport to actual components;
- the natural multiplicity decomposition over seed families;
- the ordinary-module graded-dimension specialisation.

## The frontier

- **Collocation residual (Layer 2)**: what remains is the finite matrix V at the stated sample points, the exact character sum with its (−1)^(m−n) origin phase, and the uniform bound ‖E‖ ≤ ηM₀ covering both discarded tails. The tail and strip estimates it needs now exist.
- **Injectivity and conditional enclosure (Layer 3)**: combine Layers 1–2 with the existing approximate-inverse theorem to get injectivity of the free-coefficient map when κ < 1, then the conditional and affine enclosures. Enclosing the actual collocation entries is a separate obligation.
- **Connecting Layer 1 to the carrier**: instantiate the horocycle bound for members of an actual vector-valued modular function space, deriving its expansion and S-law hypotheses from the carrier of QSeriesPartitionsAndMockModularForms and VectorValuedModularFunctions.
- **Formal-to-actual coefficient transport**: strip the gauge exp(−2πiατ), keep the finite principal part and integer lower label, and apply the scalar uniqueness bridge componentwise. The certified-radius theorem then still needs the exact identity of the gauged F with A/(1−B).
- **Multiplicity decomposition**: the forward theorem that an exact natural combination of certified seeds on a common exponent grid has natural coefficients in every degree.
