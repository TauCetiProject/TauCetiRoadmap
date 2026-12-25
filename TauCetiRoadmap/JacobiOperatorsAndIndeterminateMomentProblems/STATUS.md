<!--tauceti-status:v1 {"roadmap":"JacobiOperatorsAndIndeterminateMomentProblems","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3","ts":"2026-12-23T07:35:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Favard: every Jacobi matrix has a solution (General §7.2 composed with the orthonormality characterization)","state":"partial"},{"id":"Layer 2","remaining":"eigensolutions and deficiency indices, the limit-point/limit-circle alternative, essential self-adjointness criterion, bounded coefficients","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"d94a1799b1867c6dfc19827148aa8b85c9b72dd191dd3cdd8910dc359848e6a7","roadmap":"JacobiOperatorsAndIndeterminateMomentProblems","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3"}-->
# Status: JacobiOperatorsAndIndeterminateMomentProblems

This file documents the status of the JacobiOperatorsAndIndeterminateMomentProblems roadmap up until `acc4df3` (2026-12-23T07:35:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done except for Favard's existence of a solution. These are the recurrence polynomials of both kinds, the Wronskian, the finite Nevanlinna polynomials and the orthonormality characterization of the solutions. Layer 2 has its minimal and maximal operators, the adjoint and Green's formula, but not the eigensolutions, the limit-point/limit-circle alternative or bounded coefficients. Nothing has begun in Layers 3 and 4 (determinacy, Carleman, the indeterminate case).

### Named results

- **The orthonormality characterization of the solutions**: when no `aₙ` vanishes, a probability measure solves the moment problem of the Jacobi matrix exactly when the polynomials of the first kind are orthonormal in `L²(μ)` (Schmüdgen 2017, Theorem 5.14); [`mem_jacobiMeasures_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Jacobi/Moment.html#TauCeti.JacobiMatrix.mem_jacobiMeasures_iff).
- **The adjoint of the minimal Jacobi operator**: it is the maximal operator, so the maximal operator is closed (Schmüdgen 2017, Proposition 6.5); [`adjoint_jacobiMin`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Jacobi/Operator.html#TauCeti.JacobiMatrix.adjoint_jacobiMin).
- **Green's formula**: for `u, v` in the maximal domain, the Wronskian `W(ū, v)ₙ` converges to `⟪T_max u, v⟫ − ⟪u, T_max v⟫`; [`tendsto_wronskian`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Jacobi/Operator.html#TauCeti.JacobiMatrix.tendsto_wronskian).
- **The Wronskian of the two kinds**: `aₙ(qₙ₊₁(z)pₙ(z) − qₙ(z)pₙ₊₁(z)) = 1` (Schmüdgen 2017, Corollary 5.25); [`wronskian_secondKindSeq_firstKindSeq`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Jacobi/Recurrence.html#TauCeti.JacobiMatrix.wronskian_secondKindSeq_firstKindSeq).
- **The moment bound**: `(a₀ ⋯ aₙ₋₁)² ≤ s₂ₙ` for all real `a` and `b` (Schmüdgen 2017, (6.11)). It is the input Carleman's condition for moment sequences will need; [`sq_prod_le_jacobiMoment`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Jacobi/Moment.html#TauCeti.JacobiMatrix.sq_prod_le_jacobiMoment).

### Notable definitions and infrastructure

- **The minimal and maximal Jacobi operators**: the [minimal operator](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Jacobi/Operator.html#TauCeti.JacobiMatrix.jacobiMin) on finitely supported sequences and the [maximal operator](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Jacobi/Operator.html#TauCeti.JacobiMatrix.jacobiMax) on `{u ∈ ℓ² : τu ∈ ℓ²}`, both partial linear maps of `ℓ²(ℕ, ℂ)`. Deficiency subspaces, von Neumann's criterion and the extension theory will act on these.
- **The finite Nevanlinna matrix**: the polynomials `Aₙ, Bₙ, Cₙ, Dₙ` in two spectral parameters, with determinant one ([`nevAPoly_mul_nevDPoly_sub_nevBPoly_mul_nevCPoly`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Jacobi/Nevanlinna.html#TauCeti.JacobiMatrix.nevAPoly_mul_nevDPoly_sub_nevBPoly_mul_nevCPoly)). They also give the variation-of-constants identities ([`firstKindSeq_succ_eq_nevDPoly_mul_sub`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Jacobi/Nevanlinna.html#TauCeti.JacobiMatrix.firstKindSeq_succ_eq_nevDPoly_mul_sub)) that the limit-point/limit-circle alternative and the entire Nevanlinna functions of Layer 4 are built from.
- **The moment sequence and its solution set**: [`jacobiMoment`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Jacobi/Moment.html#TauCeti.JacobiMatrix.jacobiMoment) and [`jacobiMeasures`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Jacobi/Moment.html#TauCeti.JacobiMatrix.jacobiMeasures), the objects in which determinacy is stated.

### Roadmap coverage

Layer 1 is done except for one target in prose, Favard's theorem that every Jacobi matrix has a solution. All of these are in: the Jacobi expression, both kinds of polynomial, the monic form ([`firstKind_eq_monicThreeTerm`](https://taucetiproject.org/docs/TauCeti/Analysis/InnerProductSpace/Jacobi/Recurrence.html#TauCeti.JacobiMatrix.firstKind_eq_monicThreeTerm)), the eigen-relations, the Green sum, the Wronskian of the two kinds, the closed forms and determinant of `Aₙ, …, Dₙ`, orthonormality and the moment bound. Layer 2 is partial. §§2.1–2.2 are done: the domains, symmetry, the adjoint and Green's formula. Not yet in the tree are the eigensolutions and deficiency indices (§2.3), the limit-point/limit-circle alternative and the criterion for essential self-adjointness (§2.4), and the bounded-coefficient results (§2.5). Layers 3 and 4 are untouched. The index has no spectral measure at `e₀`, no `PolynomialsDense`, no Carleman criterion for Jacobi matrices and no entire Nevanlinna functions `A, B, C, D`.

## The frontier

- **Eigensolutions and deficiency indices (§2.3)**: the next step is to show that `T_max u = zu` forces `u = u₀ p_z`. With the adjoint already in place, it then remains to identify the deficiency subspaces with the `c p_z ∈ ℓ²`.
- **Favard's existence in orthonormal form (§1.4)**: the orthonormality characterization is proved. This last step needs Favard's theorem of SpecialFunctionsOrthogonalPolynomialsGeneral §7.2, which the tree index does not show under a recognisable name.
- **Bounded coefficients (§2.5)**: the norm bound `‖T_max u‖ ≤ (sup |bₙ| + 2 sup aₙ)‖u‖`, with self-adjointness and the converse. This is independent of §§2.3–2.4.
- **The limit-point/limit-circle alternative and essential self-adjointness (§2.4)**: these need §2.3 and the Weyl inequality of §4.3, which itself needs only Layer 1.
- **Spectral measures of self-adjoint extensions (§3.1)**: this opens Layer 3. It needs `IsSpectralMeasureAt` and the spectral measure of Tau Ceti's `LinearPMap.spectralPVM`, and is the gateway to the determinacy correspondence and Carleman's criteria.
