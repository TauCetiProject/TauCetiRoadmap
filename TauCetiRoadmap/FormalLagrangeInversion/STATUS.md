<!--tauceti-status:v1 {"roadmap":"FormalLagrangeInversion","to_sha":"1bdd5e16ef6a897e8ad9b7de873fcd610f6d9515","ts":"2026-12-22T04:43:58Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the linear equation Dy = a y (2.2) and Dy = F(x, y) in general with its polynomial form (2.3); only the antiderivative and the autonomous case exist","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the plane-tree, forest and word expansions of [Xⁿ] fᵏ (5.2) and the weighted cycle lemma (5.3)","state":"partial"},{"id":"Layer 6","remaining":"Good's formula with lagrangeGoodMatrix (6.2)","state":"partial"},{"id":"Layer 7","remaining":"the rooted-forest counts and generating functions of 7.3–7.6","state":"partial"}],"readme_sha":"6bf4f3e23969ad8621301e1cb9e16882a3d0db15ef3b213592d1154354ae7791","roadmap":"FormalLagrangeInversion","to_sha":"1bdd5e16ef6a897e8ad9b7de873fcd610f6d9515"}-->
# Status: FormalLagrangeInversion

This file documents the status of the FormalLagrangeInversion roadmap up until `1bdd5e1` (2026-12-22T04:43:58Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The core of the roadmap is complete. Lagrange inversion holds over every commutative ring in all the forms Layer 4 asks for, including the Laurent and Lagrange–Bürmann forms, and Layers 1, 3 and 4 are done. Layers 2, 5, 6 and 7 are partial. Still missing are Good's formula, the plane-tree expansions, the rooted-forest counts and the linear and general nonlinear differential equations.

### Named results

- **The Lagrange inversion formula** — over a commutative ring and for every `φ`, the solution of `f = X φ(f)` satisfies `n [Xⁿ] H(f) = [Xⁿ⁻¹] H′ φⁿ` for every `H` and `n ≥ 1`, with no condition on `φ(0)` ([`PowerSeries.natCast_mul_coeff_subst_lagrangeSolution`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Lagrange/Solution.html#PowerSeries.natCast_mul_coeff_subst_lagrangeSolution)).
- **Laurent Lagrange inversion** — when `φ` is a unit, the same identity holds for every Laurent series `H` and every integer `n`. Its case `H = Xᵏ` gives `n [Xⁿ] fᵏ = k [Xⁿ⁻ᵏ] φⁿ` for all integers `k` and `n` ([`Units.zsmul_coeff_substOfIsUnit_lagrangeSolution`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Lagrange/Laurent.html#Units.zsmul_coeff_substOfIsUnit_lagrangeSolution)).
- **Lagrange–Bürmann over a commutative ring** — if `g(0) = 0` and `[X¹] g` is a unit, the compositional inverse `ḡ` satisfies `n [Xⁿ] H(ḡ) = [X⁻¹] H′ g⁻ⁿ` for every Laurent series `H` and every integer `n` ([`PowerSeries.zsmul_coeff_substOfIsUnit_substInvOfIsUnit`](https://taucetiproject.org/docs/TauCeti/RingTheory/LaurentSeries/Substitution/LagrangeBurmann.html#PowerSeries.zsmul_coeff_substOfIsUnit_substInvOfIsUnit)).
- **The formal implicit function theorem** — over a commutative ring, if `a(0, 0) = 0` and `∂_y a(0, 0)` is a unit, exactly one `f` with `f(0) = 0` solves `a(X, f) = 0` ([`PowerSeries.existsUnique_subst_eq_zero`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/ImplicitFunction.html#PowerSeries.existsUnique_subst_eq_zero)).
- **The tree function** — `T = ∑ nⁿ⁻¹ Xⁿ/n!` satisfies `T = X e^T`, and its powers satisfy `n [Xⁿ] Tᵏ = k nⁿ⁻ᵏ/(n − k)!` ([`PowerSeries.treeFunction_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/TreeFunction.html#PowerSeries.treeFunction_eq), [`PowerSeries.natCast_mul_coeff_treeFunction_pow`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/TreeFunction.html#PowerSeries.natCast_mul_coeff_treeFunction_pow)).

### Notable definitions and infrastructure

- **The solution operator** ([`PowerSeries.lagrangeSolution`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Lagrange/Solution.html#PowerSeries.lagrangeSolution)) gives the unique `f = X φ(f)` for arbitrary `φ`. Because it commutes with changes of coefficient ring, every field-case argument can be carried over to commutative rings.
- **The Laurent substitution** ([`TauCeti.LaurentSeries.substOfIsUnit`](https://taucetiproject.org/docs/TauCeti/RingTheory/LaurentSeries/Substitution/OfIsUnit.html#TauCeti.LaurentSeries.substOfIsUnit)) defines `H(f) = f^(ord H) P(f)` for `f` a unit of `R⸨X⸩`. It is a ring endomorphism, natural in the coefficient ring, and that naturality is what carries the Laurent forms of inversion from fields to rings.
- **The multivariate solution operator** ([`MvPowerSeries.lagrangeSolution`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/Lagrange/Solution.html#MvPowerSeries.lagrangeSolution)) solves `fᵢ = Xᵢ φᵢ(f)` for an arbitrary family `φ`, and the result can be substituted even with infinitely many variables. It is the input that Good's formula needs.

### Roadmap coverage

- **Layers 1, 3 and 4 are done.** These cover powers and roots, the Jacobian with the formal inverse ([`MvPowerSeries.existsUnique_subst_inverse_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/InverseFunction.html#MvPowerSeries.existsUnique_subst_inverse_iff)) and implicit function theorems, and the solution operator with Lagrange inversion in all its forms (4.1–4.6).
- **Layer 2 is partial.** The antiderivative of 2.1 is in the tree as [`PowerSeries.primitive`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Primitive.html#PowerSeries.primitive), with its characterisation and both inverse laws. Of 2.3, only the autonomous case `y′ = g(y)` exists ([`PowerSeries.existsUnique_zero_constant_derivative_eq_subst`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/AutonomousODE.html#PowerSeries.existsUnique_zero_constant_derivative_eq_subst)). The linear equation 2.2 has not been stated, and neither has the general `Dy = F(x, y)` with its polynomial variant.
- **Layer 5 is partial.** Raney's cycle lemma (5.1) is done ([`List.card_filter_sum_take_rotate_pos`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/RaneyCycleLemma.html#List.card_filter_sum_take_rotate_pos)). The plane-tree, forest and word expansions (5.2) and the weighted cycle lemma (5.3) are absent.
- **Layer 6 is partial.** The solution of `fᵢ = xᵢ φᵢ(f)` (6.1) is done, but Good's formula (6.2) is absent.
- **Layer 7 is partial.** The Fuss–Catalan numbers and series (7.1) and the tree function (7.2) are done. The forest counts of 7.3–7.6 are absent.

## The frontier

- **Good's formula (6.2)**: what remains is to define `lagrangeGoodMatrix` and prove `[xⁿ] H(f) = [xⁿ] H φⁿ det(δᵢⱼ − (xⱼ/φᵢ) ∂φᵢ/∂xⱼ)` when every `φᵢ(0)` is a unit. Its prerequisites, 6.1 and 3.2, are in place.
- **The linear differential equation (2.2)**: `Dy = a y`, `y(0) = c` if and only if `y = c exp(∫ a)`. Its ingredients, the antiderivative and Layer 1, are in place.
- **Nonlinear equations (2.3)**: what remains is the general `Dy = F(x, y)` for `F ∈ A⟦x, y⟧`, and the polynomial form at any initial value. Only the autonomous case exists so far.
- **Plane-tree expansions and the weighted cycle lemma (5.2, 5.3)**: these expand `[Xⁿ] fᵏ` over plane forests and forest codes, and then recover `n [Xⁿ] fᵏ = k [Xⁿ⁻ᵏ] φⁿ` combinatorially. The forest-code cycle lemma is in the tree. The README also relies on results from BienaymeGaltonWatsonTrees.
- **Rooted-forest counts (7.3–7.6)**: what remains is `n · #forests = k nⁿ⁻ᵏ` on `Fin n`, the parent-function forests with their forest polynomial, and the generating functions `Tᵏ` and `e^T`. Rooted forests of a graph are defined ([`SimpleGraph.rootedForests`](https://taucetiproject.org/docs/TauCeti/Combinatorics/SimpleGraph/RootedForest.html#SimpleGraph.rootedForests)). However, 7.3 depends on LaplacianSpectraAndSpanningTrees, and 7.4–7.5 depend on DirectedMatrixTreeAndBEST.
