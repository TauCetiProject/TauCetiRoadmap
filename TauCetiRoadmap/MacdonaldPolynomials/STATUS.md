<!--tauceti-status:v1 {"roadmap":"MacdonaldPolynomials","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the stable Hall-orthogonal P_λ in Λ_F and its specialization to N variables (zero for ℓ(λ)\u003eN, the finite P_λ otherwise)","state":"partial"},{"id":"Layer 2","remaining":"Cauchy identity Σ P_λQ_λ, ω_{q,t}P_λ=Q_λ', inversion of P_λ, P_{λ/μ} and branching, Schur/Hall–Littlewood/t=1 specializations","state":"partial"},{"id":"Layer 3","remaining":"stable Jack functions P_λ^(α) and J_λ, absence of poles for α\u003e0, identification of the degenerated P_λ with P_λ^(α), α=1 and α=2 consequences","state":"partial"}],"readme_sha":"a12624891cef5b2e57f5abeadbe2c2b30cdd0af1078414b3c2fb31f173202480","roadmap":"MacdonaldPolynomials","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: MacdonaldPolynomials

This file documents the status of the MacdonaldPolynomials roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The finite theory is done on both sides: Macdonald's operators commute and are triangular, and the finite Macdonald and Jack polynomials exist and are unique. No stable basis has been constructed, either `P_λ` or `P_λ^(α)`, so every layer is partial.

### Named results

- **Existence and uniqueness of the finite Macdonald polynomials.** Suppose `q, t` are algebraically independent. Then for each partition `λ` with at most `N` parts there is a unique monic, dominance-triangular joint eigenpolynomial of the `D_N^r` ([`existsUnique_macdonald`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/MacdonaldDifference/Eigenpolynomial.html#TauCeti.Macdonald.existsUnique_macdonald)).
- **Existence and uniqueness of the finite Jack polynomials.** Suppose `aα + b ≠ 0` for all positive integers `a, b`. Then exactly one polynomial `m_λ + Σ_{ν ◁ λ} c_ν m_ν` in `N` variables is an eigenvector of Stanley's `D(α)` ([`existsUnique_jack`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/JackLaplaceBeltrami/Eigenpolynomial.html#TauCeti.Jack.existsUnique_jack)).
- **Commutation of Macdonald's operators.** The `D_N^r` commute on symmetric polynomials for all parameter values ([`difference_commutes`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/MacdonaldDifference/Commute.html#TauCeti.Macdonald.difference_commutes)).
- **Self-adjointness for the (q,t)-scalar product.** Away from roots of unity, `⟨D_N^r f, g⟩_{q,t} = ⟨f, D_N^r g⟩_{q,t}` for `f, g` of degree `n ≤ N` ([`macdonaldHallInner_left_eq_right_of_algebraMap_eq_difference`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Stable/Macdonald/SelfAdjoint.html#TauCeti.Macdonald.macdonaldHallInner_left_eq_right_of_algebraMap_eq_difference)). Distinct eigenspaces are therefore orthogonal.
- **The Jack degeneration of eigenvectors.** At `q = e^{αh}, t = e^h`, monic triangular eigenvectors of `D_N^1` are regular at `h = 0`, and their limits are eigenvectors of `D(α)` ([`exists_map_eq_and_laplaceBeltrami_constantCoeff_eq_smul`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/MacdonaldDifference/JackDegeneration.html#TauCeti.Macdonald.exists_map_eq_and_laplaceBeltrami_constantCoeff_eq_smul)).

### Notable definitions and infrastructure

- **The (q,t)-scalar product.** This is the README's deformed Hall form on `Λ_F` ([`macdonaldHallInner`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Stable/WeightedHallInner.html#TauCeti.SymmetricFunction.macdonaldHallInner)). It is nondegenerate away from roots of unity and positive definite for `|q|, |t| < 1`.
- **Macdonald's operator `E` on `Λ`.** It is degree-preserving and acts on members in `N` variables as `t^{−N}D_N^1 − Σ t^{−i}` ([`symmetricFunctionDifference`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/MacdonaldDifference/Stable.html#TauCeti.Macdonald.symmetricFunctionDifference)). It is triangular on the stable `m_λ`, and its eigenbasis should be the stable `P_λ`.
- **The stable Laplace–Beltrami operator `□(α)`.** It is the Jack analogue on `Λ`, given in power sums and their skewing adjoints and self-adjoint for the α-form ([`stableLaplaceBeltrami`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Stable/JackLaplaceBeltrami.html#TauCeti.Jack.stableLaplaceBeltrami)).

### Roadmap coverage

- **Layer 1 is partial.**
  - §1.1 is done.
  - In §1.2, the kernel identity, commutation, finite existence and uniqueness, restriction and self-adjointness are done.
  - The index has no stable `P_λ` and no theorem on its specialization to `N` variables.
- **Layer 2 is partial.**
  - In place: the exponential kernel, `ω_{q,t}`, the inversion scaling of the form, and skewing with the skew Cauchy identity for arbitrary dual families.
  - The index has no Cauchy identity `Σ P_λ Q_λ`, no `ω_{q,t}P_λ = Q_{λ'}`, no inversion of `P_λ` and no `P_{λ/μ}`.
  - None of the §2.3 specializations has landed. The finite Hall–Littlewood polynomial is now dominance-triangular.
- **Layer 3 is partial.**
  - In §3.1, the following are in place: the α-form, `D(α)`, Sekiguchi's operators, the finite Jack polynomials and the self-adjoint stable `□(α)`. Still missing are the stable `P_λ^(α)`, the `J_λ` normalization and absence of poles in the stable ring for `α > 0`.
  - In §3.2, the operator, the form and the eigenvectors all degenerate correctly, and Schur polynomials are eigenfunctions of `D(1)`. No theorem yet states that the limits are the Jack polynomials, nor gives the α = 1 and α = 2 consequences.

## The frontier

- **The stable basis `P_λ`.** `E` on `Λ`, its triangularity and the orthogonality of distinct eigenspaces are present. What remains is to construct the monic triangular eigenbasis of `E` in `Λ_F`, identify its projections with the finite `P_λ` (zero when `ℓ(λ) > N`), and record Hall orthogonality.
- **Stable Jack functions.** This is the same step for `□(α)` using the finite `existsUnique_jack`. Then come the normalization `J_λ = c_λ(α) P_λ^(α)` and absence of poles for `α > 0`.
- **The coefficientwise Jack limit.** Regularity at `h = 0` is proved. Uniqueness of the finite Jack polynomials should identify the limit with `P_λ^(α)`. The stable statement and the α = 1 and α = 2 consequences need the first two items.
- **The Cauchy identity and the dualities.** Once `P_λ` exists, these should follow from the dual-basis criterion, `ω_{q,t}` and the inversion results: `Σ P_λ Q_λ = Π`, then `ω_{q,t}P_λ = Q_{λ'}(t,q)`, `P_λ(q^{-1},t^{-1}) = P_λ(q,t)` and `P_{λ/μ}` with branching.
- **Specializations.** These are `P_λ(q,q) = s_λ`, `P_λ(q,1) = m_λ` and the q = 0 comparison with the Hall–Littlewood polynomial. The finite P-comparison at q = 0 can start now from the triangularity of both sides. The Q-comparison needs `b_λ` from the stable form.
