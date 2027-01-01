<!--tauceti-status:v1 {"roadmap":"MultivariateResultantsAndDiscriminants","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359","ts":"2026-12-29T08:33:28Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"generic forms and coeffEval (§1.1); homogeneity, one-variable criterion, primality, Kronecker substitution (§1.2); Koszul syzygies, regularity, Hurwitz (§1.3)","state":"partial"},{"id":"Layer 2","remaining":"existence and uniqueness of the universal resultant and its primality","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"resultant_unique and resultant_fin_two; the binary resultant is already known to be in the resultant ideal","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"6da30a4c2d17a74157f96e2d5d3540d9186b7f5231ca1d761ca6efabcbc21813","roadmap":"MultivariateResultantsAndDiscriminants","to_sha":"400c973755de58fa2b4774520d5ba0c5e58c7359"}-->
# Status: MultivariateResultantsAndDiscriminants

This file documents the status of the MultivariateResultantsAndDiscriminants roadmap up until `400c973` (2026-12-29T08:33:28Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the foundations exist: inertia forms and the resultant ideal are defined, with their membership criterion. The rest of Layer 1 is still open, and nothing of the universal resultant, its formal properties, the Poisson and Macaulay formulas, or the discriminant of a form has begun.

### Named results

- **The membership criterion for inertia forms** — in finitely many variables, a polynomial is an inertia form of a family exactly when a single power of each variable multiplies it into the ideal the family generates. This is §1.2's `mem_inertiaIdeal_iff`, proved as [`MvPolynomial.mem_inertiaIdeal_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Ideal/Inertia.html#MvPolynomial.mem_inertiaIdeal_iff), with its degree-zero form [`MvPolynomial.mem_resultantIdeal_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Ideal/Inertia.html#MvPolynomial.mem_resultantIdeal_iff).
- **The binary resultant is a degree-zero inertia form** — for two homogeneous forms, at least one of positive degree, Tau Ceti's binary resultant lies in their resultant ideal ([`MvPolynomial.IsHomogeneous.binaryResultant_mem_resultantIdeal`](https://taucetiproject.org/docs/TauCeti/RingTheory/Polynomial/Resultant/Inertia.html#MvPolynomial.IsHomogeneous.binaryResultant_mem_resultantIdeal)). It is the first step of the proof route for the two-variable case of §5.2.

### Notable definitions and infrastructure

- **Inertia forms and the resultant ideal.** [`MvPolynomial.inertiaIdeal`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Ideal/Inertia.html#MvPolynomial.inertiaIdeal) is the saturation of the ideal of a family by the ideal of the variables. [`MvPolynomial.resultantIdeal`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Ideal/Inertia.html#MvPolynomial.resultantIdeal) is its contraction to the coefficients. Together they are Jouanolou's `TF_𝔪(I)` and `TF_𝔪(I)₀` of Conventions 4. The universal resultant of Layer 2 is to be defined as the normalized generator of the resultant ideal of the generic forms.
- **Saturation by finitely generated ideals.** Membership in a saturation by a finitely generated ideal is reduced to powers of its generators ([`Ideal.mem_iSup_colon_pow_span_range_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/Colon.html#Ideal.mem_iSup_colon_pow_span_range_iff)). This is what turns the abstract saturation into the concrete variable-by-variable test. It sits beside the existing theory of [irrelevant-saturated ideals](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Ideal/IrrelevantSaturated.html#Ideal.IsIrrelevantSaturated).

### Roadmap coverage

Layer 1 is partial. The inertia ideal, the resultant ideal and their membership criterion (§1.2) are done. Still missing are the generic forms and their specialization map (§1.1), the homogeneity of the inertia ideal, the one-variable criterion for the generic forms, primality, the Kronecker substitution (§1.2), and all of §1.3 (Koszul syzygies, regularity of the generic forms, Hurwitz's theorem). Searches of the current tree for `genericForm`, `coeffEval`, `CoeffIndex`, `universalResultant`, `macaulayMatrix`, `universalDiscriminant` and `discrExponent` find nothing. So Layers 2, 3, 4 and 6 are untouched. Layer 5 is untouched as well, although its §5.2 proof route already has its first step, the binary resultant as an inertia form.

## The frontier

- **Generic forms and specialization (§1.1)** — `CoeffIndex`, `CoeffRing`, `genericForm` and `coeffEval`, with `map_coeffEval_genericForm`. This is pure setup, and every later layer needs it.
- **Homogeneity and the one-variable criterion (§1.2)** — `inertiaIdeal_isHomogeneous`, and `mem_inertiaIdeal_genericForm_iff` through the Kronecker substitution. The latter needs the generic forms and localization at a variable.
- **Primality of the inertia ideal of the generic forms (§1.2)** — `isPrime_inertiaIdeal_genericForm` over a domain for `n ≥ 1`. It follows from the same localization argument, and it is the key input of the existence proof in §2.1.
- **Regular sequences and Hurwitz's theorem (§1.3)** — Koszul syzygies for regular sequences, regularity of the generic forms, Hurwitz's theorem, and inertia forms free of one coefficient, proved together by induction. These supply step 2 of §2.1.
- **The universal resultant (§2.1)** — `exists_universalResultant`, via a Macaulay determinant and a prime factor of least degree. Once it exists, the binary resultant result above should turn §5.2 into a short normalization argument.
