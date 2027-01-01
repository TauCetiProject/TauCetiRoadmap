<!--tauceti-status:v1 {"roadmap":"MacdonaldPolynomials","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109","ts":"2026-12-31T11:10:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Q_λ, Cauchy identity Σ P_λQ_λ, ω_{q,t}P_λ=Q_λ', stable inversion, P_{λ/μ} and branching, q=0 Hall–Littlewood comparisons, stable t=q and t=1","state":"partial"},{"id":"Layer 3","remaining":"stable Jack P_λ^(α) and J_λ^(α), absence of poles for α\u003e0, identification of the degenerated P_λ with P_λ^(α), α=1 and α=2 consequences","state":"partial"}],"readme_sha":"a12624891cef5b2e57f5abeadbe2c2b30cdd0af1078414b3c2fb31f173202480","roadmap":"MacdonaldPolynomials","to_sha":"fedcf53fffc4d0a598a06ef65d394cff01247109"}-->
# Status: MacdonaldPolynomials

This file documents the status of the MacdonaldPolynomials roadmap up until `fedcf53` (2026-12-31T11:10:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done: the finite Macdonald polynomials and the stable orthogonal, dominance-triangular basis `P_λ` of `Λ` are in place and related by specialization. Layers 2 and 3 are partial. There is no `Q_λ` or Cauchy identity yet, and no stable Jack functions.

### Named results

- **The stable Macdonald basis.** In each degree the Macdonald functions `P_λ(q,t) = m_λ + Σ_{μ ◁ λ} c_{λμ} m_μ`, the eigenvectors of Macdonald's operator `E`, form a basis of the symmetric functions ([`stableMacdonaldPBasis`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Stable/Macdonald/Basis.html#TauCeti.Macdonald.stableMacdonaldPBasis)). This needs the eigenvalues of `D_n^1` to separate partitions, which they do when `q` and `t` are algebraically independent ([`eigenvalue_one_injective`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/MacdonaldDifference/Eigenvalue.html#TauCeti.Macdonald.eigenvalue_one_injective)).
- **Characterization by triangularity and orthogonality.** Take a field of characteristic zero in which neither `q` nor `t` is a root of unity. There, any family of monic dominance-triangular symmetric functions that are pairwise orthogonal for the (q,t)-scalar product is the family `P_λ` ([`eq_stableMacdonaldP_of_macdonaldHallInner_eq_zero`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Stable/Macdonald/Basis.html#TauCeti.Macdonald.eq_stableMacdonaldP_of_macdonaldHallInner_eq_zero)). The `P_λ` are orthogonal with nonzero norms.
- **Specialization to N variables.** In `N` variables, `P_λ` vanishes exactly when `ℓ(λ) > N`. Otherwise it is the unique monic triangular joint eigenpolynomial of the `D_N^r` ([`eq_stableSymmetricProj_stableMacdonaldP_iff`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Stable/Macdonald/Basis.html#TauCeti.Macdonald.eq_stableSymmetricProj_stableMacdonaldP_iff)), whose existence and uniqueness is [`existsUnique_macdonald`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/MacdonaldDifference/Eigenpolynomial.html#TauCeti.Macdonald.existsUnique_macdonald).
- **The Schur specialization in N variables.** The Macdonald polynomials are regular at `t = q`, and there they become the Schur polynomials ([`exists_map_eq_and_map_eq_schurPoly`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/MacdonaldDifference/Specialization.html#TauCeti.Macdonald.exists_map_eq_and_map_eq_schurPoly)). At `t = 1` they become the `m_λ`.
- **Existence and uniqueness of the finite Jack polynomials.** Suppose `aα + b ≠ 0` for all positive integers `a, b`. Then exactly one polynomial `m_λ + Σ_{ν ◁ λ} c_ν m_ν` in `N` variables is an eigenvector of Stanley's `D(α)` ([`existsUnique_jack`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/JackLaplaceBeltrami/Eigenpolynomial.html#TauCeti.Jack.existsUnique_jack)).

### Notable definitions and infrastructure

- **The (q,t)-scalar product.** This is the README's deformed Hall form on `Λ_F` ([`macdonaldHallInner`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Stable/WeightedHallInner.html#TauCeti.SymmetricFunction.macdonaldHallInner)). It is nondegenerate away from roots of unity.
- **Sekiguchi's operators.** The operators `S(u)` ([`sekiguchi`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Sekiguchi.html#TauCeti.Jack.sekiguchi)) are triangular with separating diagonals, self-adjoint for the α-form, compatible with restriction, and limits of Macdonald's operators at `q ≈ 1 + αh, t ≈ 1 + h`. They are the family the README's Jack construction calls for.
- **Macdonald's integral form.** [`stableMacdonaldJ`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Stable/Macdonald/IntegralForm.html#TauCeti.Macdonald.stableMacdonaldJ) rescales the `P_λ` basis by a hook product. It is not a README target.

### Roadmap coverage

- **Layer 1 is done.** This includes §1.2's kernel identity, [commutation](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/MacdonaldDifference/Commute.html#TauCeti.Macdonald.difference_commutes), self-adjointness and the stable `P_λ`.
- **Layer 2 is partial.**
  - §2.1: the exponential kernel, `ω_{q,t}`, the `(t/q)^d` scaling of the form, and finite invariance of the eigenpolynomials under inverting `q` and `t` are in place. The index has no `Q_λ`, no Cauchy identity `Σ P_λ Q_λ`, no `ω_{q,t}P_λ = Q_{λ'}` and no stable inversion of `P_λ`.
  - §2.2: skewing operators and the skew Cauchy identity exist for arbitrary dual families, but `P_{λ/μ}` and branching do not.
  - §2.3: `t = q` and `t = 1` are done in `N` variables, but not in the stable ring. Neither q = 0 comparison with the Hall–Littlewood polynomials has landed.
- **Layer 3 is partial.**
  - §3.1 has the α-form, `D(α)`, `□(α)`, Sekiguchi's operators and the finite Jack polynomials. It lacks the stable `P_λ^(α)`, `J_λ^(α)` and absence of poles for `α > 0`.
  - §3.2 has the degenerations of the operators, the form and the eigenvectors, but no identification of the limit with `P_λ^(α)` and no α = 1 or α = 2 consequences.

## The frontier

- **`Q_λ` and the Cauchy identity.** The basis `P_λ`, its nonzero norms and the [dual-basis criterion](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Stable/WeightedCauchy.html#TauCeti.SymmetricFunction.sum_tmul_eq_macdonaldCauchy_iff_macdonaldHallInner) are all present. What remains is to define `Q_λ = b_λ P_λ` and to read off `Σ P_λ Q_λ = Π`.
- **The dualities.** The remaining §2.1 targets are `ω_{q,t}P_λ(q,t) = Q_{λ'}(t,q)` and the stable inversion `P_λ(q^{-1},t^{-1}) = P_λ(q,t)`. The first needs `Q_λ`. The second should follow from the characterization together with the form's inversion scaling.
- **Stable Jack functions.** The proof that built `P_λ` can be repeated with Sekiguchi's family, using its self-adjointness and its compatibility with restriction. Then come `J_λ^(α) = c_λ(α) P_λ^(α)` and absence of poles for `α > 0`.
- **The coefficientwise Jack limit.** The degenerations are proved. What remains is to identify the limit of `P_λ` with `P_λ^(α)`, which waits on the stable Jack functions, and then to derive the α = 1 and α = 2 consequences.
- **Skew functions and the remaining specializations.** `P_{λ/μ}` and branching wait on `Q_λ`. The `t = q` and `t = 1` results need stable statements. The q = 0 comparison for `P` needs only finite triangularity, but for `Q` it needs `b_λ(0,t)`.
