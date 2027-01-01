<!--tauceti-status:v1 {"roadmap":"PrincipalPartsOfVectorValuedModularForms","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"all six §1.2 analytic existence targets (actual full-rank columns Φ = q^η A(q)); §1.1 is done","state":"partial"},{"id":"Layer 2","remaining":"finite kernel/cokernel and index −Trλ + c(ρ,k), a bijective exponent, ℂ[J] basis, reconstruction; only a unitary k ≤ 0 injectivity exists","state":"untouched"},{"id":"Layer 3","remaining":"contragredient constant-term pairing, weight-two constant-term vanishing, complete obstruction","state":"untouched"},{"id":"Layer 4","remaining":"§4.1 exact sequence, lifts and analytic separation; §4.4 original-gauge comparison and transport; §§4.2a, 4.5, 4.6, 4.6a","state":"partial"}],"readme_sha":"f04d02b2bd03344d5be78456a61bd6eb468fea0314308de15687a46c691b74b5","roadmap":"PrincipalPartsOfVectorValuedModularForms","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: PrincipalPartsOfVectorValuedModularForms

This file documents the status of the PrincipalPartsOfVectorValuedModularForms roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1's linear half (§1.1) is done: there is a vector-valued, gauged principal-part map with its kernel, its shift laws and its finite cutoff spaces. Layer 4's congruence specialization is done in its core form, a native Sturm key with a dimension bound and a finite kernel. The analytic existence of §1.2, all of Layer 2's index and reconstruction, and Layer 3's obstruction have not begun.

### Named results

- **The kernel of the principal-part map.** A weak form has zero inclusive principal part in the gauge η exactly when its coefficients in the gauge η + 1 vanish in every negative degree. That is, ker P_η = M^(η+1) ([`ker_gaugePrincipalMap`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/PrincipalParts/Basic.html#TauCeti.PrincipalPartsOfVectorValuedModularForms.ker_gaugePrincipalMap)).
- **The native Sturm key and dimension bound.** Suppose Γ(n) acts trivially. Then the coefficients of the cleared components Δᵐ F_j up to the Sturm bound B determine a form in the bounded space W_N, so dim W_N ≤ d(B + 1) ([`finrank_boundedWeakForms_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/PrincipalParts/BoundedCongruence.html#TauCeti.PrincipalPartsOfVectorValuedModularForms.finrank_boundedWeakForms_le)). Injectivity of the key is [`sturmKey_injective`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/PrincipalParts/BoundedCongruence.html#TauCeti.PrincipalPartsOfVectorValuedModularForms.sturmKey_injective).
- **Finite kernel in the congruence case.** If Γ(n) acts trivially, then ker P_η is finite-dimensional. This holds independently of §2.1's general theory ([`finiteDimensional_ker_gaugePrincipalMap`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/PrincipalParts/BoundedCongruence.html#TauCeti.PrincipalPartsOfVectorValuedModularForms.finiteDimensional_ker_gaugePrincipalMap)).
- **Injectivity for unitary representations in nonpositive weight.** Suppose ρ preserves a positive definite Hermitian form and k ≤ 0. Then the inclusive principal part is injective under the exponent hypotheses stated in [`gaugePrincipalMap_injective`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/PrincipalParts/Unitary.html#TauCeti.PrincipalPartsOfVectorValuedModularForms.gaugePrincipalMap_injective). This is the unitary specialization in the README's conventions, not §2.1a's nonunitary bound.
- **The positive-coefficient cutoff.** Suppose a linear map has a finite-dimensional kernel that is separated by positive-index coefficients. Then a single cutoff gives an injective augmented key ([`exists_positive_coefficient_cutoff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/PrincipalParts/AugmentedCoordinates.html#TauCeti.PrincipalPartsOfVectorValuedModularForms.exists_positive_coefficient_cutoff)). This is pure linear algebra and is not yet applied to actual forms.

### Notable definitions and infrastructure

- **The gauged principal-part map P_η.** [`gaugePrincipalMap`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/PrincipalParts/Basic.html#TauCeti.PrincipalPartsOfVectorValuedModularForms.gaugePrincipalMap) works on the space of [vector-valued weak forms](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/PrincipalParts/Basic.html#TauCeti.PrincipalPartsOfVectorValuedModularForms.vectorWeakForms) for a chosen exponent. It comes with convergent gauge expansions and the integral shift laws, and every later layer is phrased in terms of it.
- **Bounded spaces W_N.** [`boundedWeakForms`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/PrincipalParts/Basic.html#TauCeti.PrincipalPartsOfVectorValuedModularForms.boundedWeakForms) is the preimage of the finite [cutoff space](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/PrincipalParts/Basic.html#TauCeti.PrincipalPartsOfVectorValuedModularForms.cutoffParts), whose dimension is Σ(N_j + 1). These are the carriers of §§4.1–4.6.
- **Clearing poles by Δ in an exponential gauge.** Some power of Δ makes any meromorphic gauge holomorphic at i∞ ([`exists_analyticAt_cuspFunction_exponentGauge_discriminant_pow_mul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/LevelOne/QExpansion.html#TauCeti.ModularForm.exists_analyticAt_cuspFunction_exponentGauge_discriminant_pow_mul)), and cusp orders add under products. This is what turns gauge pole bounds into scalar modular forms.

### Roadmap coverage

**Layer 1** is partial.
- §1.1 is done: the linear map, additivity and homogeneity, integral gauge shifts, the kernel identification, the finite cutoff coordinates, and the constant-form checks P₀(1) = 1 and P₋₁(1) = 0.
- None of the six §1.2 existence targets has been started.

**Layer 4** is partial.
- Done:
  - §4.1's abstract cutoff, and the definitions of Q_N and W_N.
  - §4.4's pole clearing, Sturm key, dimension bound and specialized finite kernel.
- Missing:
  - §4.1's exact sequence 0 → K → W_N → R_N → 0, its parameterization and the analytic separation statement.
  - §4.4's finite comparison in the original gauge and its basis/gauge transport.
  - §§4.2a, 4.5, 4.6 and 4.6a.

**Layers 2 and 3** are untouched. A search of the tree finds no finite index theorem, bijective exponent, index constant c(ρ,k), ℂ[J] basis, constant-term pairing or vanishing of weight-two constant terms.

## The frontier

- **Bounded parameterization in the congruence case (§4.1).** The finite kernel now exists for Γ(n), so the exact sequence 0 → K → W_N → R_N → 0, actual lifts and the unique (z, t) parameterization are finite-dimensional linear algebra.
- **Analytic separation (§4.1).** Prove that P_η F = 0 together with vanishing positive coefficients forces F = 0. With the congruence finite kernel, this lets the positive-coefficient cutoff act on actual forms. The tree has this only in the unitary k ≤ 0 case.
- **Original-gauge comparison and transport (§4.4).** State the Sturm key as a finite convolution of the gauge coefficients a_i(u) with the coefficients of Δᵐ. Add the exact transport under a change of basis and exponent, keeping the positive-index zero conditions.
- **Finite-index kernels (§§4.5–4.6).** Generalize the key from Γ(n) to a normal finite-index H ≤ ker ρ, and add the finite S/T covariance realization. Scalar membership for general H is already available through [`isWeakForm_apply`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/PrincipalParts/BoundedCongruence.html#TauCeti.PrincipalPartsOfVectorValuedModularForms.IsVectorWeakForm.isWeakForm_apply).
- **Nonunitary injectivity (§2.1a).** Prove that P_λ is injective when min Re λ_j ≥ max(0, (k + d − 1)/12). This needs the Wronskian from ModularCovariantDifferentialEquations §§2.2 and 3.1, and it is the entry point to Layer 2.
