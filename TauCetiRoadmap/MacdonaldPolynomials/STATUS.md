<!--tauceti-status:v1 {"roadmap":"MacdonaldPolynomials","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"exists_unique_macdonald, the stable Hall-orthogonal P_λ and its finite specialization","state":"partial"},{"id":"Layer 2","remaining":"Cauchy identity Σ P_λQ_λ, ω_{q,t}P_λ=Q_λ', inversion of P_λ, skew functions, Schur/Hall–Littlewood/t=1 specializations","state":"partial"},{"id":"Layer 3","remaining":"Jack functions P_λ^(α) and J_λ, self-adjointness and stability, and the coefficientwise comparison with degenerated P_λ","state":"partial"}],"readme_sha":"a12624891cef5b2e57f5abeadbe2c2b30cdd0af1078414b3c2fb31f173202480","roadmap":"MacdonaldPolynomials","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: MacdonaldPolynomials

This file documents the status of the MacdonaldPolynomials roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** §1.1 is done. Macdonald's operators preserve symmetric polynomials, are dominance-triangular on `m_λ` with the predicted diagonal, and have coefficients in ℤ[q,t]. They also commute. The Macdonald polynomials themselves are not yet constructed, in either the finite or the stable form. Layers 2 and 3 have their scalar products, kernel and operators, but none of their theorems about `P_λ` or Jack functions.

### Named results

- **Commutation of Macdonald's operators.** For symmetric `f`, applying `D_N^r` and `D_N^s` in either order gives the same polynomial ([`difference_commutes`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/MacdonaldDifference/Commute.html#TauCeti.Macdonald.difference_commutes)).
- **Triangularity of `D_N^r`.** `D_N^r m_λ` is a combination of `m_μ` with `μ` dominated by `λ`, and its diagonal entry is `e_r(q^{λ_i} t^{N−1−i})` ([`exists_algebraMap_sum_smul_msymm_eq_difference_msymm`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/MacdonaldDifference/Triangular.html#TauCeti.Macdonald.exists_algebraMap_sum_smul_msymm_eq_difference_msymm)). The coefficients are universal elements of ℤ[q,t] ([`exists_forall_algebraMap_sum_aeval_smul_msymm_eq_difference_msymm`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/MacdonaldDifference/Triangular.html#TauCeti.Macdonald.exists_forall_algebraMap_sum_aeval_smul_msymm_eq_difference_msymm)).
- **Macdonald's kernel identity.** For two alphabets of the same size, `Σ_i A_i(x;t) ∏_j (1−x_i y_j)/(1−t x_i y_j)` is symmetric under swapping `x` and `y`. ([`sum_prod_div_mul_prod_div_comm`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/MacdonaldDifference.html#TauCeti.Macdonald.sum_prod_div_mul_prod_div_comm)).
- **The exponential formula for Macdonald's kernel.** `Π(x,y;q,t) = exp(Σ_r (1−t^r)/(1−q^r) p_r(x)p_r(y)/r)`, as a degree-graded power series over `Λ_F ⊗ Λ_F` ([`mk_map_lof_macdonaldCauchy_eq_subst_exp`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Stable/WeightedCauchy.html#TauCeti.SymmetricFunction.mk_map_lof_macdonaldCauchy_eq_subst_exp)).
- **The Jack degeneration of eigenvectors.** At `q = e^{αh}, t = e^h`, limits as `h → 0` of eigenvectors of `D_N^1` are eigenvectors of the Laplace–Beltrami operator `D(α)` ([`exists_laplaceBeltrami_map_constantCoeff_eq_smul`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/MacdonaldDifference/JackDegeneration.html#TauCeti.Macdonald.exists_laplaceBeltrami_map_constantCoeff_eq_smul)). This is an operator-level statement, not yet a coefficientwise limit of `P_λ`.

### Notable definitions and infrastructure

- **The (q,t)-scalar product.** The README's deformed Hall form on `Λ_F`, nondegenerate when neither `q` nor `t` is a root of unity, [positive definite](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Stable/WeightedHallInner.html#TauCeti.SymmetricFunction.posDef_toQuadraticMap_macdonaldHallInner) for `|q|,|t| < 1` ([`macdonaldHallInner`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Stable/WeightedHallInner.html#TauCeti.SymmetricFunction.macdonaldHallInner)). A dual-basis criterion ties it to the kernel: a family `(u_λ, v_λ)` sums to `Π` exactly when the two families are dual.
- **`ω_{q,t}`.** It is defined as a power-sum scaling, carries the (q,t)-form to the (t,q)-form, and is inverted by `ω_{t,q}` ([`macdonaldOmega`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Stable/MacdonaldOmega.html#TauCeti.SymmetricFunction.macdonaldOmega)).
- **Stanley's Laplace–Beltrami operator `D(α)`.** It preserves symmetry and degree and is [triangular on `m_λ`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/JackLaplaceBeltrami/Triangular.html#TauCeti.Jack.exists_sum_smul_msymm_eq_laplaceBeltrami_msymm) with explicit diagonal ([`laplaceBeltrami`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/JackLaplaceBeltrami/Basic.html#TauCeti.Jack.laplaceBeltrami)). Next to it is the α-scalar product, which is [positive definite for α > 0](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Stable/WeightedHallInner.html#TauCeti.SymmetricFunction.posDef_toQuadraticMap_jackHallInner).

### Roadmap coverage

**Layer 1 is partial.**
- §1.1 is done: preservation of symmetric polynomials ([`difference_preserves`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/MacdonaldDifference.html#TauCeti.Macdonald.difference_preserves)), triangularity with its diagonal, and ℤ[q,t] integrality. Degree is preserved because dominance compares partitions of the same size.
- In §1.2, commutation, the kernel identity, base change and restriction to fewer variables are done. A search of the index finds no `exists_unique_macdonald`, no stable `P_λ` and no proof of Hall orthogonality.

**Layer 2 is partial.** The kernel is defined by its exponential, `ω_{q,t}` and the Hall form are in place, and the `(t/q)^d` scaling under inversion is proved. So is invariance of the finite joint eigenpolynomials under inversion. The index has nothing for the following:
- the Cauchy identity `Σ P_λ Q_λ`;
- `ω_{q,t}P_λ = Q_{λ'}`;
- skew functions;
- the Schur, Hall–Littlewood or `t = 1` specializations.

**Layer 3 is partial.**
- §3.1 has the α-form and the operator `D(α)`. It still lacks the Jack functions, self-adjointness and the `J_λ` normalization. The README asks for the Sekiguchi family, but only the single operator `D(α)` is present.
- §3.2 has the operator-level degeneration but not the comparison of coefficients.

## The frontier

- **Finite Macdonald polynomials (`exists_unique_macdonald`).** Construct the unique monic, dominance-triangular joint eigenpolynomial for `ℓ(λ) ≤ N`. What remains is the distinctness of the diagonal eigenvalues for algebraically independent `q,t` and the construction itself.
- **The stable basis `P_λ` and its orthogonality.** Pass from finite to stable using the restriction theorem. Then prove orthogonality for the (q,t)-form, via self-adjointness from the kernel identity rather than by identifying the finite and stable forms. Everything in Layer 2 waits on this.
- **The Cauchy identity and the dualities.** With `P_λ` in hand, the following should follow largely from tools already present:
  - `Σ P_λ Q_λ = Π`, from the dual-basis criterion;
  - `ω_{q,t}P_λ = Q_{λ'}(t,q)`;
  - `P_λ(q^{-1},t^{-1}) = P_λ(q,t)`, from the eigenpolynomial inversion and the Hall-form scaling.
- **Jack functions.** Construct `P_λ^(α)` from the triangularity of `D(α)`. Prove self-adjointness for the α-form, stability, and absence of poles for α > 0. Then compare coefficients with the degenerated `P_λ`, including the α = 1 Schur and α = 2 cases.
- **Specializations and skew functions.** These are `P_λ(q,q) = s_λ`, `P_λ(q,1) = m_λ`, the q = 0 Hall–Littlewood comparison and the skew functions `P_{λ/μ}`. All of them need `P_λ`. The q = 0 comparison also needs the finite Hall–Littlewood polynomial from SmoothRepresentationsOfLocalGroups, which a search of the index did not find.
