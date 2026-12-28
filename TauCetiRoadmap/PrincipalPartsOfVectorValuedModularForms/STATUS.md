<!--tauceti-status:v1 {"roadmap":"PrincipalPartsOfVectorValuedModularForms","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239","ts":"2026-12-21T15:16:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"vector-valued P_λ with gauge shifts and kernel M^(λ+I); all §1.2 analytic existence targets (only the scalar exponent-zero map exists)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"bounded spaces W_N and their parameterization, the linear key J_N with dim bound, §§4.5–4.6a; only the abstract cutoff and a Sturm comparison exist","state":"partial"}],"readme_sha":"f04d02b2bd03344d5be78456a61bd6eb468fea0314308de15687a46c691b74b5","roadmap":"PrincipalPartsOfVectorValuedModularForms","to_sha":"08f33bc6416fc0dd0d21d5d737bf199d45341239"}-->
# Status: PrincipalPartsOfVectorValuedModularForms

This file documents the status of the PrincipalPartsOfVectorValuedModularForms roadmap up until `08f33bc` (2026-12-21T15:16:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has only begun. There is a scalar version of the principal-part map and an abstract finite-cutoff lemma for augmented coordinates. The vector-valued map P_λ and its analytic existence have not been built. The index and reconstruction of Layer 2 and the obstruction of Layer 3 have not started.

### Named results

- **Kernel and fibres of the scalar principal map.** For integral-weight weak forms on a finite-index subgroup, the principal map vanishes exactly on forms that are analytic at the cusp with value zero there ([`mem_weakFormPrincipalMap_ker_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/WeakForm/PrincipalPart.html#TauCeti.mem_weakFormPrincipalMap_ker_iff)). Every attained fibre is a translate of that kernel ([`weakFormPrincipalMap_fiber`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/WeakForm/PrincipalPart.html#TauCeti.weakFormPrincipalMap_fiber)).
- **The positive-coefficient cutoff.** Suppose a linear map has a finite-dimensional kernel and its positive-index coefficients separate that kernel. Then one cutoff L makes the principal data, together with the coefficients up to L, an injective key ([`exists_positive_coefficient_cutoff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/PrincipalParts/AugmentedCoordinates.html#TauCeti.PrincipalPartsOfVectorValuedModularForms.exists_positive_coefficient_cutoff)). It is pure linear algebra and computes no L.

### Notable definitions and infrastructure

- **The degree-zero-inclusive principal map on scalar weak forms.** [`weakFormPrincipalMap`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/WeakForm/PrincipalPart.html#TauCeti.weakFormPrincipalMap) is the complex-linear map sending a weak form to its Laurent coefficients at exponents −n, n ≥ 0, constant term included. It is built on a [generic principal map](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/QExpansion/PrincipalPart.html#TauCeti.UpperHalfPlane.principalMap) on any space of cusp-meromorphic functions, which is the natural base for the vector-valued, gauged P_λ.
- **A Sturm comparison for vector-valued forms with a congruence kernel.** [`VectorValuedModularForm.eq_of_sturm_bound`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/VectorValued/SturmBound.html#TauCeti.VectorValuedModularForm.eq_of_sturm_bound) already exists in the tree. Suppose (F − G)Δᵐ is bounded at every cusp. Then two such forms that agree on a finite window of q_N-Laurent coefficients are equal. This is the injectivity core of §4.4's native Sturm key.

### Roadmap coverage

Layer 1 is partial. Of §1.1 there is only the scalar, trivial-representation, exponent-zero case. Nothing exists for the vector-valued P_λ with a chosen exponent, the integer gauge-shift laws or the finite cutoff spaces. The six existence targets of §1.2 (three-puncture realization, Levelt frames, pullback and normalization, and the unit-circle and weak-frame alternatives) have not started. Layer 4 is partial. The abstract cutoff of §4.1 is proved, and so is the Sturm comparison behind §4.4, though no roadmap-owned result yet consumes it. Still missing are the bounded spaces W_N, their exact sequence and parameterization, the linear key J_N with its dimension bound, and §§4.5–4.6a. Layers 2 and 3 are untouched. A search of the tree finds no finite-index theorem, bijective exponent, index constant c(ρ,k), ℂ[J] basis, constant-term pairing or weight-two constant-term vanishing.

## The frontier

- **Vector-valued principal map P_λ (§1.1).** Lift the scalar map to the full-group, integral-weight vector-valued carrier in a chosen exponential gauge. This means proving linearity and the integer shift laws, identifying ker P_λ with M^(λ+I)_k(ρ), and building the finite cutoff coordinate spaces.
- **Bounded congruence key (§4.4).** Package the existing vector-valued Sturm comparison as the injective linear key J_N on W_N with dim W_N ≤ d(B+1). This includes deriving the all-cusp boundedness of Δᵐ F from the gauge pole cutoffs. It needs P_λ first.
- **Augmented coordinates on actual forms (§4.1).** Apply the cutoff lemma to a real carrier. This needs a finite kernel, from §2.1 or the §4.4/§4.6 specializations, and the analytic separation statement that P_λ F = 0 with all positive coefficients zero forces F = 0.
- **Weight-two constant-term vanishing (§3.1).** The scalar residue adapter is independent of the index theory. It is the first prerequisite of the obstruction pairing.
- **Analytic existence (§1.2).** No route has started. Finite kernel, bijective exponent and reconstruction in Layer 2 all wait on it or on its unit-circle alternative.
