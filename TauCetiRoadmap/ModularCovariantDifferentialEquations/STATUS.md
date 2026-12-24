<!--tauceti-status:v1 {"roadmap":"ModularCovariantDifferentialEquations","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"cusp coefficient rule and finite-principal-part preservation (§1.3); vector intertwiner and weighted Leibniz adapters","state":"partial"},{"id":"Layer 2","remaining":"triangular identity relating serreIter to D^j; the actual value span and its rank (§2.2)","state":"partial"},{"id":"Layer 3","remaining":"modular Wronskian nonvanishing and cusp parts; cofactor operator, monic equations, indicial polynomial, weak frames (§§3.2–3.6)","state":"partial"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"48f733aa0078c56a1b3982f691836fc8be5ee8c91ad3cc83a3072777703dbf4f","roadmap":"ModularCovariantDifferentialEquations","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: ModularCovariantDifferentialEquations

This file documents the status of the ModularCovariantDifferentialEquations roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The scalar core of Layers 2 and 3 is in place: iterated Serre derivatives with changing weights, the modular Wronskian with its transformation law, and the analytic Wronskian criterion. No layer is complete. The cusp coefficient rule, the actual value span, the cofactor annihilator, the meromorphic and holomorphic monic equations, the indicial polynomial, weakly holomorphic frames and the regular-point comparison (Layer 4) have not begun.

### Named results

- **The Wronskian criterion**: a finite family of analytic functions on a connected open set is linearly independent if and only if its Wronskian is nonzero at some point ([`linearIndependent_domRestrict_iff_exists_derivWronskian_ne_zero`](https://taucetiproject.org/docs/TauCeti/Analysis/Analytic/Wronskian.html#TauCeti.linearIndependent_domRestrict_iff_exists_derivWronskian_ne_zero)). This is the local analytic lemma §3.1 asks for, proved by dividing by the first function ([`derivWronskian_eq_pow_mul_derivWronskian_deriv_div`](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/IteratedDeriv/Wronskian.html#TauCeti.derivWronskian_eq_pow_mul_derivWronskian_deriv_div)).
- **The Wronskian criterion on the upper half-plane**: holomorphic functions on ℍ are linearly independent exactly when the determinant of their iterated normalized derivatives D = (2πi)⁻¹ d/dτ is not identically zero ([`linearIndependent_iff_det_iterate_normalizedDerivOfComplex_ne_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Derivative/NormalizedWronskian.html#TauCeti.linearIndependent_iff_det_iterate_normalizedDerivOfComplex_ne_zero)).
- **Equivariance of iterated Serre derivatives**: the j-th iterate carries the slash action of SL(2, ℤ) in weight k to weight k + 2j ([`serreIter_slash`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Derivative/SerreIterate.html#TauCeti.serreIter_slash)). A componentwise version for families transforming by a matrix is also in place ([`serreIter_slash_eq_sum`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Derivative/SerreIterate.html#TauCeti.serreIter_slash_eq_sum)).
- **The transformation law of the modular Wronskian** ([`modularWronskian_slash`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Derivative/Wronskian.html#TauCeti.modularWronskian_slash)). It comes with holomorphy and the rule that a constant change of family by a matrix P multiplies the Wronskian by det P ([`modularWronskian_sum_smul`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Derivative/Wronskian.html#TauCeti.modularWronskian_sum_smul)).

### Notable definitions and infrastructure

- The [iterated Serre derivative](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Derivative/SerreIterate.html#TauCeti.serreIter) ∂_k^[j] is the roadmap's acceptance definition from §2.1. It comes with the composition law ∂_(k+2a)^[b] ∂_k^[a] = ∂_k^[a+b], so later determinant and cofactor constructions can work column by column with the correct weights.
- The [modular Wronskian](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Derivative/Wronskian.html#TauCeti.modularWronskian) is the §3.1 determinant of iterated Serre derivatives. The cofactor operator will be built on top of it.
- The general [Wronskian of a family of functions](https://taucetiproject.org/docs/TauCeti/Analysis/Calculus/IteratedDeriv/Wronskian.html#TauCeti.derivWronskian) over a field 𝕜 comes with the germ, product and quotient rules needed for nonvanishing arguments.

### Roadmap coverage

Layer 1 is partial. Constant linear combinations and componentwise slash covariance are available through the iterate API (the first iterate is ∂_k itself). The shifted coefficient rule at cusps, finite-principal-part preservation and the bundled weak-form map (§1.3) have not been found in the tree, and neither has a vector-valued intertwiner or Leibniz adapter. Layer 2 is partial. The iterates of §2.1 are done except for the triangular identity ∂_k^[j] = D^j + lower terms, and the actual value span of §2.2 has not begun. Layer 3 is partial. In §3.1 the Wronskian is defined, holomorphic and has a transformation law, but its comparison with the normalized-derivative determinant, its nonvanishing and its cusp principal parts are absent. §§3.2–3.6 are untouched. Layer 4 is untouched.

## The frontier

- **Modular Wronskian is not identically zero**: prove the unit-triangular comparison ∂_k^[j] = D^j + Σ p_{j,t} D^t, deduce that the modular Wronskian equals the normalized-derivative determinant, and combine this with the upper-half-plane Wronskian criterion. Every ingredient except the triangular identity is now present.
- **Cofactor operator (§3.2)**: define the last-row determinant L_F, expand it as Σ h_l ∂_k^[l] with h_s = W, and prove that duplicate rows annihilate each component. The weight law for h_l can follow the pattern of the determinant slash law already proved for iterated Serre derivatives ([`det_serreIter_slash`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Derivative/Wronskian.html#TauCeti.det_serreIter_slash)).
- **Cusp coefficient rule (§1.3)**: the formula for b_j(n) under ∂_k on shifted q_h-expansions, and preservation of finite principal parts. This is needed for the Wronskian's cusp behaviour and for §3.6.
- **Actual value span (§2.2)**: closure of span{F(τ)} under ∂, restriction of ρ, and independence of the coordinates. This step lets the rank s, rather than dim V, enter the Wronskian.
- **Meromorphic monic equation (§3.3)** and the **regular-point comparison (Layer 4)**: both wait on the cofactor operator and the nonvanishing theorem.
