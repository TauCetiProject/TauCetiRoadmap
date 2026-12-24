<!--tauceti-status:v1 {"roadmap":"MacdonaldPolynomials","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3","ts":"2026-12-23T07:35:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the stable Hall-orthogonal P_λ and its specialization to N variables (zero for ℓ(λ)\u003eN, the finite P_λ otherwise)","state":"partial"},{"id":"Layer 2","remaining":"Cauchy identity Σ P_λQ_λ, ω_{q,t}P_λ=Q_λ', inversion of P_λ, P_{λ/μ} and branching, Schur/Hall–Littlewood/t=1 specializations","state":"partial"},{"id":"Layer 3","remaining":"Jack functions P_λ^(α) and J_λ, self-adjointness, stability, no poles for α\u003e0, and the coefficientwise comparison with degenerated P_λ","state":"partial"}],"readme_sha":"a12624891cef5b2e57f5abeadbe2c2b30cdd0af1078414b3c2fb31f173202480","roadmap":"MacdonaldPolynomials","to_sha":"acc4df3b149481dc82c441d5709f5221ef8b31c3"}-->
# Status: MacdonaldPolynomials

This file documents the status of the MacdonaldPolynomials roadmap up until `acc4df3` (2026-12-23T07:35:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The finite theory of Layer 1 is done: Macdonald's operators preserve, triangularize and commute on symmetric polynomials, and the finite Macdonald polynomials exist and are unique. The stable basis `P_λ` is not yet constructed, so its orthogonality, the whole of Layer 2 and the Jack comparison remain partial. Layers 2 and 3 have their forms, kernel, skewing and Jack-side operators, but no Jack functions.

### Named results

- **Existence and uniqueness of the finite Macdonald polynomials.** Suppose `q,t` are algebraically independent. Then for each partition `λ` there is a unique symmetric polynomial in `N` variables that is monic in `m_λ`, has only dominance-lower terms, and is an eigenvector of every `D_N^r` ([`existsUnique_macdonald`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/MacdonaldDifference/Eigenpolynomial.html#TauCeti.Macdonald.existsUnique_macdonald)).
- **Commutation of Macdonald's operators.** The `D_N^r` commute on symmetric polynomials of each degree, for all parameter values, over every commutative domain; they are also triangular on `m_λ` with coefficients in ℤ[q,t] ([`differenceEnd_commute`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/MacdonaldDifference/Commute.html#TauCeti.Macdonald.differenceEnd_commute)).
- **The two-sided skew Cauchy identity.** Skewing both factors of Macdonald's kernel by a pair of (q,t)-dual families gives an explicit formula, away from roots of unity ([`sum_macdonaldSkew_tmul_macdonaldSkew`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Stable/WeightedSkew/Cauchy.html#TauCeti.SymmetricFunction.sum_macdonaldSkew_tmul_macdonaldSkew)).
- **The Jack degeneration of the operator and the form.** At `q = e^{αh}, t = e^h`, limits of eigenvectors of `D_N^1` are eigenvectors of Stanley's `D(α)` ([`exists_laplaceBeltrami_map_constantCoeff_eq_smul`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/MacdonaldDifference/JackDegeneration.html#TauCeti.Macdonald.exists_laplaceBeltrami_map_constantCoeff_eq_smul)). The (q,t)-form tends to the α-form ([`exists_map_eq_macdonaldHallInner_exp_and_constantCoeff_eq`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Stable/WeightedHallInner/JackDegeneration.html#TauCeti.SymmetricFunction.exists_map_eq_macdonaldHallInner_exp_and_constantCoeff_eq)).

### Notable definitions and infrastructure

- **The (q,t)-scalar product.** This is the README's deformed Hall form on `Λ_F` ([`macdonaldHallInner`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Stable/WeightedHallInner.html#TauCeti.SymmetricFunction.macdonaldHallInner)). It is nondegenerate away from roots of unity and positive definite for `|q|,|t| < 1`. A dual-basis criterion ties it to the kernel.
- **The stable operator `E`.** It acts on `Λ` as the normalized `E_N = t^{−N}D_N^1 − Σ t^{−i}` in every `N` and is triangular on the stable `m_λ` with an explicit diagonal ([`stableDifference`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/MacdonaldDifference/StableOperator.html#TauCeti.Macdonald.stableDifference)).
- **Sekiguchi's operators.** `S(u)` preserves symmetry and degree and is triangular on `m_λ` with diagonal `∏(u + N−1−i + αλ_i)` ([`sekiguchi`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Sekiguchi.html#TauCeti.Jack.sekiguchi)). Its diagonals [separate partitions](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Sekiguchi.html#TauCeti.Jack.eq_of_forall_prod_add_mul_rowLen_eq) when `a + bα ≠ 0`, as a Jack construction needs.

### Roadmap coverage

- **Layer 1 is partial.**
  - §1.1 is done.
  - In §1.2, the following are done: the kernel identity, commutation, restriction of eigenpolynomials to fewer variables, and the finite existence and uniqueness theorem.
  - §1.2 still lacks the stable `P_λ`, its Hall orthogonality, and the theorem that it specializes to zero for `ℓ(λ) > N` and to the finite `P_λ` otherwise. A search of the index finds none of these.
- **Layer 2 is partial.**
  - The exponential kernel, `ω_{q,t}`, the inversion scaling of the form and the skewing operators are in place, the last with the alphabet-addition formula and skew Cauchy identity for arbitrary dual families.
  - The index has no Cauchy identity `Σ P_λ Q_λ`, no `ω_{q,t}P_λ = Q_{λ'}`, no inversion of `P_λ`, no skew functions of `P`/`Q` and no branching.
  - No specializations have landed. The finite Hall–Littlewood polynomial needed for the q = 0 comparison is now in the tree ([`hallLittlewood`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/HallLittlewood.html#TauCeti.hallLittlewood)).
- **Layer 3 is partial.**
  - §3.1 has the α-form, `D(α)` and Sekiguchi's operators. It lacks the Jack functions, self-adjointness, stability, the `J_λ` normalization and absence of poles.
  - §3.2 has degenerations of the operator and the form, but no comparison of coefficients.

## The frontier

- **The stable basis `P_λ`.** Finite existence and uniqueness, restriction and the stable operator `E` are present. What remains is to construct `P_λ` in `Λ_F`, identify its projections with the finite polynomials (zero when `ℓ(λ) > N`), and prove Hall orthogonality via self-adjointness from the kernel identity.
- **Finite Jack polynomials.** These are the analogue of `existsUnique_macdonald` for Sekiguchi's operators, whose separation of partitions is already proved. Then stability, self-adjointness, the `J_λ` normalization and absence of poles for `α > 0`.
- **The Cauchy identity and the dualities.** Once `P_λ` exists, these should follow from the dual-basis criterion, `ω_{q,t}` and the inversion results already present: `Σ P_λ Q_λ = Π`, then `ω_{q,t}P_λ = Q_{λ'}(t,q)` and `P_λ(q^{-1},t^{-1}) = P_λ(q,t)`.
- **The coefficientwise Jack limit.** The form degenerates and orthogonality passes to the limit. What remains is to show that the coefficients of `P_λ` have finite limits equal to those of `P_λ^(α)`, together with the α = 1 and α = 2 consequences. This needs both of the first two items.
- **Specializations and skew functions.** These are `P_λ(q,q) = s_λ`, `P_λ(q,1) = m_λ`, the q = 0 comparison with the finite Hall–Littlewood polynomial, and `P_{λ/μ}` with branching. The finite P-comparison at q = 0 could start now; the Q-comparison needs `b_λ` from the stable form.
