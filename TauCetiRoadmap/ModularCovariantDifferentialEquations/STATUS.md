<!--tauceti-status:v1 {"roadmap":"ModularCovariantDifferentialEquations","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2","ts":"2026-12-27T11:34:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"bundled weak-form derivative map; unitary-case preservation of holomorphic and cusp conditions (§1.3)","state":"partial"},{"id":"Layer 2","remaining":"restriction of cusp expansions and semisimple translation to the value span (§2.2)","state":"partial"},{"id":"Layer 3","remaining":"weight 2(s−l) of monic coefficients; det(ρ|U) multiplier; holomorphic refinement (§3.4); Knopp–Mason input and exists_weak_frame (§3.6)","state":"partial"},{"id":"Layer 4","remaining":"regular-point comparison: solutions near a point with W ≠ 0 are unique combinations of the components","state":"partial"}],"readme_sha":"48f733aa0078c56a1b3982f691836fc8be5ee8c91ad3cc83a3072777703dbf4f","roadmap":"ModularCovariantDifferentialEquations","to_sha":"28c6021624fd8a34249cc749e8da87bafa2424b2"}-->
# Status: ModularCovariantDifferentialEquations

This file documents the status of the ModularCovariantDifferentialEquations roadmap up until `28c6021` (2026-12-27T11:34:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The scalar determinant core is complete, and it now feeds a Mason-type lower bound on the weight. Each layer has most of its pieces: the Serre coefficient rule at a cusp, the value span, the monic equation at regular points and at the width-one cusp, and the scaling step for weak frames. Every layer is still partial. Not yet started: the holomorphic refinement (§3.4), the Knopp–Mason existence input for weak frames (§3.6) and the regular-point comparison theorem of Layer 4.

### Named results

- **The Mason-type cusp-weight inequality**: s linearly independent functions transforming in weight k under ρ of SL(2, ℤ), with semisimple cusp shifts rᵢ, satisfy 12 Σ Re rᵢ ≤ s(k + s − 1) ([`mason_cusp_weight_inequality`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ModularCovariantDifferentialEquations/MasonInequality.html#TauCeti.ModularForm.mason_cusp_weight_inequality)). Along the way, [det ρ(T) = exp(2πi Σ rᵢ)](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ModularCovariantDifferentialEquations/MasonInequality.html#TauCeti.ModularForm.det_apply_T_eq_exp).
- **The modular Wronskian criterion**: finitely many holomorphic functions on ℍ are linearly independent exactly when their modular Wronskian is not identically zero ([`linearIndependent_iff_modularWronskian_ne_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Derivative/Serre/NormalizedJet.html#TauCeti.linearIndependent_iff_modularWronskian_ne_zero)). Its [transformation law](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Derivative/Wronskian.html#TauCeti.modularWronskian_slash) has weight s(k + s − 1).
- **The cofactor annihilator**: the last-row determinant kills every component of the family ([`cofactorOperator_component`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Derivative/Cofactor.html#TauCeti.cofactorOperator_component)). Its coefficients are holomorphic and transform with the weights of §3.2.
- **The monic equation**: where W ≠ 0, dividing by W gives [exactly the monic Serre operator](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ModularCovariantDifferentialEquations/CofactorExpansion.html#TauCeti.ModularCovariantDifferentialEquations.monicSerreOperator_cofactorCoeff_div_modularWronskian). Its coefficients are [meromorphic at the width-one cusp](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ModularCovariantDifferentialEquations/CofactorExpansion.html#TauCeti.ModularCovariantDifferentialEquations.meromorphicAt_cuspFunction_cofactorCoeff_div_modularWronskian).
- **The cusp indicial theorem**: in a monic Serre equation of any order with cusp-analytic coefficients, a solution's actual leading exponent is a root of the indicial polynomial ([`serreIndicialPolynomialEval_apply_eq_zero_of_monicSerreOperator_eq_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ModularCovariantDifferentialEquations/CuspIndicial.html#TauCeti.ModularCovariantDifferentialEquations.serreIndicialPolynomialEval_apply_eq_zero_of_monicSerreOperator_eq_zero)). In second order, Frobenius solutions transport to the Serre equation on a slit disc.

### Notable definitions and infrastructure

- The [iterated Serre derivative](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Derivative/Serre/Iterate.html#TauCeti.serreIter) changes weight at each step. Its triangular form D^j + lower terms is the column change behind every Wronskian comparison.
- The [actual value span](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Derivative/ValueSpan.html#TauCeti.valueSpan) is closed under derivative chains and carries the [restricted representation](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Derivative/ValueSpan.html#TauCeti.valueSpanRepresentation). This lets the rank s, rather than dim V, enter the Wronskian.
- The shifted Serre coefficient rule ((n + rᵢ)/w − k/12 plus the 2k σ₁ convolution) is [already in the tree](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Derivative/LogarithmicCoefficients.html#TauCeti.LogarithmicSerreCoefficients.serreCoefficient_diagonal_apply), together with its analytic identification and preservation of the lower cutoff. The earlier report listed it as missing.

### Roadmap coverage

- **Layer 1 is partial.** §1.1 is done: componentwise and basis-free Serre derivatives commute with constant maps and obey the weighted Leibniz rule. Slash covariance (§1.2) is done. §1.3 is done except for two pieces not found in the tree: the bundled weak-form derivative map, and preservation of cusp conditions in the unitary case.
- **Layer 2 is partial.** §2.1 is done. §2.2 has the value span, closure under derivatives, the restricted representation and independence of coordinates. Not found: restricting the cusp expansions and semisimple translation to U.
- **Layer 3 is partial.** §§3.1, 3.2 and 3.5 are essentially done. Still missing there are the multiplier det(ρ|U) and the cusp behaviour of W and its cofactors outside the level-one, width-one setting. §3.3 has the regular-point and cusp statements, but not the weight 2(s − l) of the coefficients. §3.4 has only its E₄ negative control. §3.6 has the scaling and determinant step, but not the existence input.
- **Layer 4 is partial.** The covariant operator has its ordinary form with invertible jet change. The comparison theorem is not stated.

## The frontier

- **Weights of the monic coefficients (§3.3)**: show that h_l/W has weight 2(s − l) with trivial multiplier. Both slash laws exist, so the multiplier det ρ cancels.
- **Regular-point comparison (Layer 4)**: the ordinary [spanning criterion](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Complex/Wronskian.html#TauCeti.LinearEquation.existsUnique_eqOn_sum_smul_of_derivWronskian_ne_zero), the covariant ordinary equation and the scaled Wronskian identity are all present. What remains is to combine them on a disc where W ≠ 0.
- **Wronskian on the value span (§§2.2, 3.1)**: apply the Wronskian law to coordinates of U, to get rank s and the multiplier det(ρ|U).
- **Weak frames (§3.6)**: the high-weight Knopp–Mason existence of a component-independent form is not in the tree. Once it is, the scaling step gives `exists_weak_frame`.
- **Holomorphic refinement and bundled cusp map (§§3.4, 1.3)**: §3.4 needs the local divisibility and cusp boundedness hypotheses, plus §3.3's weights. The bundled weak-form map needs a carrier for finite principal parts.
