<!--tauceti-status:v1 {"roadmap":"CertifiedModularFunctionComputation","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239","ts":"2026-12-21T15:16:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"horocycle supremum, explicit tail and retained-coefficient bounds, and the global bound M₀ ≤ B‖u‖; needs the vector-valued carrier","state":"untouched"},{"id":"Layer 2","remaining":"the finite collocation matrix, its character-sum identity and the uniform residual bound Lu = E with ‖E‖ ≤ ηM₀","state":"untouched"},{"id":"Layer 3","remaining":"certified minor, injectivity and dimension bound for κ \u003c 1, conditional and affine enclosures, actual-entry enclosures","state":"untouched"},{"id":"Layer 4","remaining":"gauge and vector-valued transport to actual components, certified-radius quotient realisation, multiplicity decomposition, ordinary-module specialisation","state":"partial"}],"readme_sha":"385374d481d74e4b0a761afe88f312217d2327126802be8e65ed0832950712dc","roadmap":"CertifiedModularFunctionComputation","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239"}-->
# Status: CertifiedModularFunctionComputation

This file documents the status of the CertifiedModularFunctionComputation roadmap up until `08f33bc` (2026-12-21T15:16:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** On the formal side of Layer 4 (the coefficient-certificate consumers) the main pieces exist: natural coefficients from positive denominators and colored Euler products, a whole-tail positivity certificate, and scalar coefficient uniqueness at the cusp. Layer 4 stays partial because these are not yet connected to the vector-valued functions they are meant for. The analytic core of the roadmap, Layers 1–3 (the horocycle norm bound, the collocation residual and the injectivity certificate), has not begun.

### Named results

- **Coefficient uniqueness at the cusp**: two power series in the same positive-width q-parameter that sum to the same function eventually at i∞ have equal coefficients at every index. This is the scalar form of Layer 4's same-object bridge from formal to actual coefficients ([`coeff_eq_of_hasSum_qParam_atImInfty`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/QExpansion/CoefficientUniqueness.html#TauCeti.UpperHalfPlane.coeff_eq_of_hasSum_qParam_atImInfty)).
- **Natural coefficients over a positive geometric denominator**: if C(1−B) = A, where A and B have natural coefficients and B has nilpotent constant term, then C has natural coefficients in every degree. This is the roadmap's headline target `natural_coefficients_of_positive_geometric_denominator`, in slightly greater generality ([`hasNaturalCoefficients_of_mul_one_sub_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/NaturalCoefficients.html#PowerSeries.hasNaturalCoefficients_of_mul_one_sub_eq)).
- **The colored Euler product characterisation**: a series is the image of the colored-partition series exactly when it inverts every finite Euler denominator through the degrees that prefix can see. Because that series lives over ℕ, this gives the colored-Euler headline in substance. I found no declaration with exactly the shape of the `Suggested.lean` statement ([`eq_map_coloredEulerSeries_iff_coeff_mul_finiteEulerDenominator`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/ColoredEuler.html#TauCeti.eq_map_coloredEulerSeries_iff_coeff_mul_finiteEulerDenominator)).
- **Natural coefficients from a prefix and a whole-tail bound**: suppose a complex coefficient family vanishes below a cutoff, has natural witnesses on a finite prefix, and has integer tail coefficients dominated by a main term minus an error. Then every coefficient is a natural number ([`ComplexCoefficientTailCertificate.forall_exists_natCast_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CertifiedComputation/CoefficientAdmissibility.html#TauCeti.ComplexCoefficientTailCertificate.forall_exists_natCast_eq)).

### Notable definitions and infrastructure

- The [native colored-partition series](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/ColoredEuler.html#TauCeti.coloredEulerSeries) carries the formal Euler-product route without building a new infinite-product carrier.
- The [coefficient tail certificate](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CertifiedComputation/CoefficientAdmissibility.html#TauCeti.ComplexCoefficientTailCertificate) packages the cutoff, prefix witnesses, main terms and errors of the nonnegativity target. It transports along exact coefficient equality, which is the form the cusp-uniqueness bridge supplies.
- [Convergence of the Laurent q-expansion](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/QExpansion/Laurent.html#TauCeti.UpperHalfPlane.hasSum_laurentQExpansion) gives a complete sum to the function itself for a periodic function that is meromorphic at the cusp. The roadmap names it as the supplier of actual expansions.

### Roadmap coverage

Layers 1, 2 and 3 are untouched. The tree index has no horocycle supremum or retained-coefficient bound, no collocation matrix or residual estimate, and no injectivity, dimension-bound or enclosure theorem for a coefficient map. Layer 3's matrix input, the [approximate-inverse residual bound](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/ApproximateInverse.html#Matrix.det_ne_zero_and_norm_inv_mulVec_sub_le), already exists. Layer 4 is partial. Done: both formal headline targets (positive geometric denominators and colored Euler products), the abstract whole-tail certificate of the nonnegativity section, and scalar coefficient uniqueness. Not found in the tree:
- the gauge and vector-valued transport to actual components;
- the certified-radius realisation of positive quotients;
- the natural multiplicity decomposition over seed families;
- the ordinary-module graded-dimension specialisation.

## The frontier

- **Horocycle norm bound (Layer 1)**: everything remains, from coefficient extraction at height y₀ to the global bound M₀ ≤ B‖u‖. It needs a vector-valued carrier with shifted expansions, which the roadmap takes from QSeriesPartitionsAndMockModularForms and VectorValuedModularFunctions. The tree index shows only a Sturm-bound comparison for vector-valued forms, not that carrier.
- **Formal-to-actual coefficient transport**: the scalar bridge exists. What remains is stripping the gauge exp(−2πiατ), keeping the finite principal part and the integer lower label, and applying the bridge to each component of a fixed-basis vector-valued function.
- **Collocation residual (Layer 2)**: the finite matrix V, the exact character-sum identity at the stated sample origin, and the uniform bound ‖E‖ ≤ ηM₀ that covers both discarded tails.
- **Injectivity and dimension bound (Layer 3)**: once Layers 1–2 exist, combine them with the existing approximate-inverse theorem to get injectivity of the free-coefficient map when κ < 1, then the conditional enclosure. Entry enclosures for the actual collocation matrix are a separate obligation.
- **Positive-quotient realisation and multiplicity decomposition**: the certified radius for C = A/(1−B), and the forward admissibility of an exact natural sum of seeds. Both sit on top of the formal results above.
