<!--tauceti-status:v1 {"roadmap":"ModularCovariantDifferentialEquations","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"shifted cusp coefficient rule and finite-principal-part preservation (§1.3); bundled weak-form map; vector intertwiner and weighted Leibniz adapters","state":"partial"},{"id":"Layer 2","remaining":"the actual value span, restriction of ρ and coordinate independence (§2.2)","state":"partial"},{"id":"Layer 3","remaining":"cusp principal parts of W and cofactor coefficients; meromorphic and holomorphic monic equations (§§3.3–3.4); weakly holomorphic frames (§3.6)","state":"partial"},{"id":"Layer 4","remaining":"regular-point comparison: solutions near a point with W ≠ 0 are unique combinations of the components","state":"partial"}],"readme_sha":"48f733aa0078c56a1b3982f691836fc8be5ee8c91ad3cc83a3072777703dbf4f","roadmap":"ModularCovariantDifferentialEquations","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: ModularCovariantDifferentialEquations

This file documents the status of the ModularCovariantDifferentialEquations roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The scalar determinant core is now complete. The iterated Serre derivatives have their triangular form, the modular Wronskian is shown to be nonzero exactly on independent families, and the cofactor annihilator is in place. The cusp indicial test also holds, in every order. Every layer is still partial. Not yet begun are the cusp coefficient rule (§1.3), the actual value span (§2.2), the meromorphic and holomorphic monic equations (§§3.3–3.4) and the weakly holomorphic frames (§3.6).

### Named results

- **The modular Wronskian criterion**: finitely many holomorphic functions on ℍ are linearly independent exactly when their modular Wronskian, in any weight, is not identically zero ([`linearIndependent_iff_modularWronskian_ne_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Derivative/Serre/NormalizedJet.html#TauCeti.linearIndependent_iff_modularWronskian_ne_zero)).
- **The transformation law of the modular Wronskian**: the Wronskian transforms with weight s(k+s−1) under the slash action, and a constant change of family by P multiplies it by det P ([`modularWronskian_slash`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Derivative/Wronskian.html#TauCeti.modularWronskian_slash)).
- **The cofactor annihilator**: the last-row determinant L_F annihilates every component of F ([`cofactorOperator_component`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Derivative/Cofactor.html#TauCeti.cofactorOperator_component)). Its leading coefficient is the Wronskian, and its coefficients are holomorphic and obey the weight law of §3.2 ([`cofactorCoeff_slash`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Derivative/Cofactor.html#TauCeti.cofactorCoeff_slash)).
- **The cusp indicial theorem**: take a monic Serre equation of any order whose lower coefficients have analytic cusp germs. Every solution with a shifted convergent expansion and nonzero leading term has its actual exponent as a root of the indicial polynomial ([`serreIndicialPolynomialEval_apply_eq_zero_of_monicSerreOperator_eq_zero`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ModularCovariantDifferentialEquations/CuspIndicial.html#TauCeti.ModularCovariantDifferentialEquations.serreIndicialPolynomialEval_apply_eq_zero_of_monicSerreOperator_eq_zero)).
- **Second-order Frobenius transport**: a convergent Frobenius series for the q-coordinate form of a second-order Serre equation gives a solution near the cusp on a slit disc ([`regularSingular_modular_solution`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ModularCovariantDifferentialEquations/SecondOrderFrobenius.html#TauCeti.ModularCovariantDifferentialEquations.regularSingular_modular_solution)). The resonant logarithmic case is covered too, but neither case gives a global S-law.

### Notable definitions and infrastructure

- The [iterated Serre derivative](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Derivative/Serre/Iterate.html#TauCeti.serreIter) ∂_k^[j] changes weight at each step. Its [triangular form](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Derivative/Serre/Iterate.html#TauCeti.serreIter_eq_sum) ∂_k^[j] = D^j + Σ c_{j,t} D^t is the column change that ties the modular Wronskian to the ordinary one.
- The [ordinary equation of a monic covariant operator](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/ModularCovariantDifferentialEquations/OrdinaryEquation.html#TauCeti.covariantOrdinaryEquation) has the same solutions on any open set, and the change from ordinary to covariant jets is invertible. They connect Layer 4 to the linear-ODE supplier.
- The [formal Serre recurrence](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Derivative/IndicialRecurrence.html#TauCeti.FormalSerre.existsUnique_formalSolution) solves the formal ansatz of §3.5 coefficient by coefficient when there is no resonance. At a resonant index it reduces the equation to vanishing of the lower residual.

### Roadmap coverage

- **Layer 1 is partial.** Slash covariance and constant linear combinations come through the iterate API, and the width-one Serre derivative has its Euler-coordinate form. Not found in the tree: the shifted coefficient rule b_j(n), finite-principal-part preservation, the bundled weak-form map, and vector intertwiner and weighted Leibniz adapters.
- **Layer 2 is partial.** §2.1 is done with the triangular identity; the actual value span (§2.2) has not begun.
- **Layer 3 is partial.**
  - §3.1 is done apart from the cusp principal parts of W and the multiplier det(ρ|U), which needs §2.2.
  - §3.2 is done apart from the cusp principal parts.
  - §3.5 is largely done: the leading-exponent test in every order, the formal recurrence, and the second-order regular-singular transport.
  - §§3.3, 3.4 and 3.6 are untouched.
- **Layer 4 is partial.** The ordinary-equation form and the invertible jet change exist. The comparison theorem, that near a point where W ≠ 0 every solution is a unique combination of the components, has not been stated.

## The frontier

- **Meromorphic monic equation (§3.3)**: form b_l = h_l/W and prove their weights 2(s−l) with trivial multiplier. Then show that the monic equation annihilates each component where W ≠ 0. The cofactor operator and the nonvanishing of W are both available.
- **Regular-point comparison (Layer 4)**: on a disc where W ≠ 0, feed the ordinary equation into the existing uniqueness and initial-jet theorems for linear equations. Then use W(τ₀) ≠ 0 to show the components span the solutions. This needs the coefficients h_l/W from §3.3, or the same quotient formed locally.
- **Cusp coefficient rule (§1.3)**: prove the b_j(n) formula for shifted q_h-expansions and the preservation of finite principal parts. This would supply the cusp behaviour of W and of the cofactor coefficients, which §3.6 needs.
- **Actual value span (§2.2)**: closure of span{F(τ)} under ∂_k, restriction of ρ, and independence of coordinates, so that the rank s and det(ρ|U) enter the Wronskian law.
- **Holomorphic refinement and weak frames (§§3.4, 3.6)**: §3.4 waits on §3.3. §3.6 also needs the Knopp–Mason high-weight existence theorem, which the tree index does not show.
