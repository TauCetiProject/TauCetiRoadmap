<!--tauceti-status:v1 {"roadmap":"FormalLagrangeInversion","to_sha":"c3634970602cfda496efbee292a0eebe0784534c","ts":"2026-12-15T19:26:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the antiderivative API, the linear equation Dy = a y, and Dy = F(x, y) in general (only the autonomous case y' = g(y) exists)","state":"untouched"},{"id":"Layer 3","remaining":"the implicit function theorem 3.3 with ∂_y a(0,0) a unit; only a normalized F(0, Y) = Y version exists","state":"partial"},{"id":"Layer 4","remaining":"the Laurent substitution substOfIsUnit, Laurent Lagrange inversion (4.5) and Lagrange–Bürmann over a commutative ring (4.6)","state":"partial"},{"id":"Layer 5","remaining":"the plane-tree and forest expansions of [Xⁿ] fᵏ (5.2) and the weighted cycle lemma (5.3)","state":"partial"},{"id":"Layer 6","remaining":"the multivariate solution of fᵢ = xᵢ φᵢ(f) and Good's formula","state":"untouched"},{"id":"Layer 7","remaining":"the Fuss–Catalan series, the tree function T = X e^T, and the count of rooted forests","state":"untouched"}],"readme_sha":"4b14a36f927fee5b046cdff612d7605bfcf5524b180f78a1744ec1d5e61b6068","roadmap":"FormalLagrangeInversion","to_sha":"c3634970602cfda496efbee292a0eebe0784534c"}-->
# Status: FormalLagrangeInversion

This file documents the status of the FormalLagrangeInversion roadmap up until `c363497` (2026-12-15T19:26:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Lagrange inversion formula is proved over every commutative ring, in its first and second forms. Layer 1 (powers and roots) is done. Layers 3, 4 and 5 are partial: the inverse function theorem and Raney's cycle lemma are in, but the implicit function theorem, the Laurent forms over a ring and the tree expansions are not. Layers 2, 6 and 7 (differential equations, multivariate inversion, applications) have not begun.

### Named results

- **The Lagrange inversion formula** — over a commutative ring, for every `φ` and `H` and every `n ≥ 1`, the solution of `f = X φ(f)` satisfies `n [Xⁿ] H(f) = [Xⁿ⁻¹] H′ φⁿ`, with no condition on `φ(0)` ([`PowerSeries.natCast_mul_coeff_subst_lagrangeSolution`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Lagrange/Solution.html#PowerSeries.natCast_mul_coeff_subst_lagrangeSolution)).
- **The second form of Lagrange inversion** — `[Xⁿ] H(f)/(1 − X φ′(f)) = [Xⁿ] H φⁿ` for every `n ≥ 0`, again over any commutative ring ([`PowerSeries.coeff_subst_lagrangeSolution_mul_invOfUnit`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Lagrange/Solution.html#PowerSeries.coeff_subst_lagrangeSolution_mul_invOfUnit)).
- **Lagrange–Bürmann over a field** — if `g(0) = 0` and `[X¹] g ≠ 0`, the compositional inverse `ḡ` satisfies `n [Xⁿ] H(ḡ) = [X⁻¹] H′ g⁻ⁿ` for every Laurent series `H` and every integer `n` ([`PowerSeries.zsmul_coeff_substAlgHom_substInvOfIsUnit`](https://taucetiproject.org/docs/TauCeti/RingTheory/LaurentSeries/Substitution/LagrangeBurmann.html#PowerSeries.zsmul_coeff_substAlgHom_substInvOfIsUnit)).
- **The formal inverse function theorem** — over any commutative ring, finitely many series in as many variables, without constant terms, have a unique two-sided compositional inverse exactly when their Jacobian at the origin is invertible ([`MvPowerSeries.existsUnique_subst_inverse_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/InverseFunction.html#MvPowerSeries.existsUnique_subst_inverse_iff)).
- **Raney's cycle lemma** — a list of integers with sum `1` has exactly one cyclic shift whose partial sums are all positive ([`List.card_filter_sum_take_rotate_pos`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/RaneyCycleLemma.html#List.card_filter_sum_take_rotate_pos)).

### Notable definitions and infrastructure

- **The solution operator** ([`PowerSeries.lagrangeSolution`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Lagrange/Solution.html#PowerSeries.lagrangeSolution)) gives the unique `f` with `f(0) = 0` and `f = X φ(f)` for an arbitrary `φ`. It commutes with changes of coefficient ring, which is what lets the field case be carried over to every commutative ring. When `φ` is a unit, it is the compositional inverse of `X/φ`. It is the object that Layers 5 to 7 and the downstream roadmaps consume.
- **Formal powers** `f^a = exp(a log f)` ([`PowerSeries.powOf`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/PowOf.html#PowerSeries.powOf)) come with the exponent laws, [Newton's binomial series](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/PowOf.html#PowerSeries.coeff_powOf_one_add_X) and unique roots. They are what the Fuss–Catalan powers of Layer 7 need.
- **The Jacobian at the origin** ([`MvPowerSeries.jacobianAtZero`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/InverseFunction.html#MvPowerSeries.jacobianAtZero)) comes with its chain rule. It is the input to the inverse function theorem and, through it, to Good's formula.

### Roadmap coverage

- **Layer 1** is done.
- **Layer 3** is partial. 3.1 and 3.2 are done. The implicit function theorem 3.3, which assumes only that `∂_y a(0, 0)` is a unit, is not stated. The tree does hold a normalized multivariate version for `F(0, Y) = Y` ([`MvPowerSeries.existsUnique_subst_sumElim_X_eq_zero_of_killCompl_eq_X`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/ImplicitFunction.html#MvPowerSeries.existsUnique_subst_sumElim_X_eq_zero_of_killCompl_eq_X)).
- **Layer 4** is partial. 4.1 to 4.4 are done. 4.5 and 4.6 are untouched: the Laurent substitution `LaurentSeries.substOfIsUnit`, Laurent Lagrange inversion and Lagrange–Bürmann over a commutative ring.
- **Layer 5** is partial. 5.1 is done, while the plane-tree and forest expansions (5.2) and the weighted cycle lemma (5.3) are absent.
- **Layer 2** is untouched: none of its targets is stated. The tree does hold the autonomous case `y′ = g(y)` of 2.3 ([`PowerSeries.existsUnique_zero_constant_derivative_eq_subst`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/AutonomousODE.html#PowerSeries.existsUnique_zero_constant_derivative_eq_subst)).
- **Layers 6 and 7** are untouched.

## The frontier

- **Laurent Lagrange inversion (4.5)**: define `LaurentSeries.substOfIsUnit` with its API, then prove `n [Xⁿ] H(f) = [Xⁿ⁻¹] H′ φⁿ` for Laurent `H` and integer `n` when `φ` is a unit. The field case 4.2 and the solution operator are in place. This is the prerequisite for 4.6, Lagrange–Bürmann over a commutative ring.
- **Plane-tree expansions and the weighted cycle lemma (5.2, 5.3)**: expand `[Xⁿ] fᵏ` over plane forests, then turn the expansion into `n [Xⁿ] fᵏ = k [Xⁿ⁻ᵏ] φⁿ`. The solution operator is in place, and so is the forest-code cycle lemma ([`List.card_filter_isForestCode_rotate`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Tree/Plane/Lukasiewicz.html#List.card_filter_isForestCode_rotate)).
- **Fuss–Catalan series and the tree function (7.1, 7.2)**: everything these need is now proved, namely Layer 1, the solution operator and the inversion formula. They are applications rather than new theory.
- **Multivariate inversion and Good's formula (6.1, 6.2)**: their stated prerequisite, the inverse function theorem 3.2, is done. Nothing for the multivariate `lagrangeSolution` or `lagrangeGoodMatrix` has landed.
- **The implicit function theorem (3.3)**: the case where `∂_y a(0, 0)` is a unit remains. It should follow from the normalized `F(0, Y) = Y` version already in the tree, after rescaling and composing with an inverse.
