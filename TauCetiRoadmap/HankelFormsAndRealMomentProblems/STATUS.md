<!--tauceti-status:v1 {"roadmap":"HankelFormsAndRealMomentProblems","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"Hamburger's theorem in semidefinite form (2.2); the positive definite case needs SpecialFunctionsOrthogonalPolynomialsGeneral 7.3","state":"partial"},{"id":"Layer 3","remaining":"Stieltjes's theorem in both forms (3.1) and the compact-interval characterization with uniqueness (3.2); both wait on 2.2","state":"partial"},{"id":"Layer 4","state":"done"}],"readme_sha":"417cbee4c290b6644488dbae2e41cd27b079fa791fe09f700ca39ef2cd4a4bfa","roadmap":"HankelFormsAndRealMomentProblems","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: HankelFormsAndRealMomentProblems

This file documents the status of the HankelFormsAndRealMomentProblems roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 (Hankel forms) and Layer 4 (the truncated Hamburger problem) are done, and Hausdorff's theorem on `[0, 1]` is proved. Layer 2 has its whole singular-section theory but not Hamburger's theorem in semidefinite form. Layer 3 still lacks Stieltjes's theorem and the compact-interval theorem.

### Named results

- **Hausdorff's moment theorem**: a real sequence is completely monotone if and only if some measure carried by `[0, 1]` represents it. It is proved through Bernstein polynomials, independently of Hamburger's theorem ([`TauCeti.isCompletelyMonotoneSeq_iff_exists_represents`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Hankel/Hausdorff.html#TauCeti.isCompletelyMonotoneSeq_iff_exists_represents)).
- **The truncated Hamburger moment problem**: `m₀, …, m_{2k}` are moments of a measure on ℝ if and only if the section of size `k + 1` is positive semidefinite and either positive definite or flat, meaning it has the same rank as its leading section. The cases `m₀ = 0` and `k = 0` are included ([`TauCeti.exists_representsUpTo_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Hankel/Truncated.html#TauCeti.exists_representsUpTo_iff)).
- **Minimal representing measures**: whenever a truncated moment sequence has a representing measure, an atomic measure with exactly `rank (hankelMatrix m (k + 1))` atoms also represents it ([`TauCeti.RepresentsUpTo.exists_atomic`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Hankel/Truncated.html#TauCeti.RepresentsUpTo.exists_atomic)).
- **Singular Hankel sequences**: if the infinite Hankel matrix is positive semidefinite and some section is singular, `m` is the moment sequence of finitely many positive point masses ([`TauCeti.exists_atomic_of_not_posDef`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Hankel/Atomic.html#TauCeti.exists_atomic_of_not_posDef)). Also, a singular section of size `k + 1` forces any two measures representing `m` up to degree `2k` to coincide ([`TauCeti.eq_of_representsUpTo_of_not_posDef`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Hankel/RepresentingMeasure.html#TauCeti.eq_of_representsUpTo_of_not_posDef)).
- **The rank of a moment section**: for any measure representing `m` up to degree `2n`, the section of size `n + 1` has rank `min (n + 1) |supp μ|`. This holds for every measure, not only for finitely atomic ones ([`TauCeti.RepresentsUpTo.rank_hankelMatrix_eq_min`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Hankel/RepresentingMeasure.html#TauCeti.RepresentsUpTo.rank_hankelMatrix_eq_min)).

### Notable definitions and infrastructure

- **Recursively generated sequences.** A solution of a linear recurrence whose Hankel section is positive semidefinite has a positive semidefinite infinite Hankel matrix ([`TauCeti.posSemidef_hankel_of_isSolution`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Hankel/PosSemidef.html#TauCeti.posSemidef_hankel_of_isSolution)), and a flat section produces such a recurrence. Both the truncated problem and the atomic representation rest on this flat-extension step.
- **The Riesz functional.** [`TauCeti.rieszFunctional`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Hankel.html#TauCeti.rieszFunctional) turns positivity of Hankel matrices into positivity of `L_m` on polynomials. On a positive form its kernel is an ideal, and its values on Bernstein polynomials drive Hausdorff's theorem.
- **Representing measures.** [`TauCeti.Represents`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Hankel/RepresentingMeasure.html#TauCeti.Represents) and [`TauCeti.RepresentsUpTo`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Hankel/RepresentingMeasure.html#TauCeti.RepresentsUpTo) build integrability of every power into the definition, so such measures are automatically finite. Weighted Dirac sums, and finite measures with compact support, are known to represent their moment sequences.

### Roadmap coverage

- **Layers 1 and 4** are done. Layer 1 covers 1.1 and 1.2. Layer 4 covers the existence criterion (4.1) and minimal atomic measures (4.2).
- **Layer 2** is partial. 2.1 is done: uniqueness for singular sections and the atomic representation are both proved. Hamburger's theorem in semidefinite form (2.2) was not found in the tree index. Its easy direction, that a moment sequence has a positive semidefinite Hankel matrix, is [`TauCeti.Represents.posSemidef_hankel`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Hankel/RepresentingMeasure.html#TauCeti.Represents.posSemidef_hankel).
- **Layer 3** is partial. Hausdorff's theorem (3.3) is proved, but its uniqueness sentence is not, because the roadmap derives it from 3.2. Neither Stieltjes's theorem (3.1) nor the compact-interval characterization (3.2) appears in the tree index.

## The frontier

- **Hamburger's theorem, semidefinite form (2.2).** The atomic representation already covers the singular case. What remains is the case where every section is positive definite, which the roadmap takes from the positive-determinant Hamburger theorem of SpecialFunctionsOrthogonalPolynomialsGeneral 7.3. The orthogonal-polynomials library has only the opposite direction: an orthogonality measure has [positive Hankel determinants](https://taucetiproject.org/docs/TauCeti/Analysis/OrthogonalPolynomials/Hankel.html#TauCeti.OrthogonalPolynomials.hankelDet_pos). No existence theorem in the other direction was found, so that supplier is the blocker.
- **Compact intervals (3.2).** This needs three inputs: 2.2 to produce a representing measure, the support bound of SpecialFunctionsOrthogonalPolynomialsGeneral 7.4, and Weierstrass approximation to push the measure into `[a, b]`. Uniqueness would then follow from [compact moment determinacy](https://taucetiproject.org/docs/TauCeti/Probability/Moments/CompactDeterminacy.html#TauCeti.Measure.ext_of_forall_integral_pow_eq_of_support), and so would the missing uniqueness clause of Hausdorff's theorem.
- **Stieltjes's theorem (3.1).** The semidefinite form reduces to 2.2 through the symmetrized sequence `s_{2k} = m_k`, `s_{2k+1} = 0` and the map `x ↦ x²`. The determinant form also needs 7.3 directly.
- **The roadmap's worked Checks.** The supplied material does not show examples such as `(1, 0, 0, 0, 1)` having no representing measure, or the three-point Gauss measure matching Lebesgue moments up to degree `4`.
