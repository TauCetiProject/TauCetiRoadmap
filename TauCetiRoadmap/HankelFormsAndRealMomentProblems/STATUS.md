<!--tauceti-status:v1 {"roadmap":"HankelFormsAndRealMomentProblems","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"uniqueness and atomic representation for singular sections (2.1), then Hamburger's theorem in semidefinite form (2.2)","state":"untouched"},{"id":"Layer 3","remaining":"Stieltjes's theorem, the compact-interval characterization with uniqueness, and Hausdorff's theorem; all wait on 2.2","state":"untouched"},{"id":"Layer 4","remaining":"existence criterion for the truncated problem (4.1) and minimal atomic representing measures (4.2)","state":"untouched"}],"readme_sha":"417cbee4c290b6644488dbae2e41cd27b079fa791fe09f700ca39ef2cd4a4bfa","roadmap":"HankelFormsAndRealMomentProblems","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: HankelFormsAndRealMomentProblems

This file documents the status of the HankelFormsAndRealMomentProblems roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, Hankel forms of sequences and of measures, is done: both the algebraic theory of positive Hankel forms and the rank of a moment section are proved. Hamburger's theorem (Layer 2), the half-line and compact-interval theorems (Layer 3) and the truncated problem (Layer 4) have not begun.

### Named results

- **The rank of a moment section** — if a measure on ℝ represents `m` up to degree `2n`, the Hankel section of size `n + 1` has rank `min (n + 1) |supp μ|`, for an arbitrary measure, not only a finitely atomic one ([`TauCeti.RepresentsUpTo.rank_hankelMatrix_eq_min`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Hankel/RepresentingMeasure.html#TauCeti.RepresentsUpTo.rank_hankelMatrix_eq_min)).
- **The kernel of a moment section** — a coefficient vector lies in the kernel exactly when its polynomial vanishes on the support of the representing measure; this is the step the singular-section arguments of Layers 2 and 4 start from ([`TauCeti.RepresentsUpTo.hankelMatrix_mulVec_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Hankel/RepresentingMeasure.html#TauCeti.RepresentsUpTo.hankelMatrix_mulVec_eq_zero_iff)).
- **Positive Hankel matrices and positive functionals** — the infinite Hankel matrix is positive semidefinite exactly when the Riesz functional is nonnegative on squares, and exactly when every finite section is positive semidefinite ([`TauCeti.posSemidef_hankel_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Hankel/PosSemidef.html#TauCeti.posSemidef_hankel_iff), [`TauCeti.posSemidef_hankel_iff_forall_posSemidef_hankelMatrix`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Hankel/PosSemidef.html#TauCeti.posSemidef_hankel_iff_forall_posSemidef_hankelMatrix)).
- **The kernel of a positive Hankel form is an ideal** — if the infinite Hankel matrix is positive semidefinite and `L_m(p²) = 0`, then `L_m(pq) = 0` for every polynomial `q`; a version for a single positive semidefinite section and a Cauchy–Schwarz inequality come with it ([`TauCeti.rieszFunctional_mul_eq_zero_of_posSemidef_hankel`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Hankel/PosSemidef.html#TauCeti.rieszFunctional_mul_eq_zero_of_posSemidef_hankel)).
- **The rank of a rectangular Vandermonde matrix** — at distinct points, the matrix with rows `1, x, …, x^{n−1}` has rank `min n |α|`; this is the counting fact behind the rank formula ([`Matrix.rank_rectVandermonde_one`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Vandermonde.html#Matrix.rank_rectVandermonde_one)).

### Notable definitions and infrastructure

- **Representing measures.** [`TauCeti.Represents`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Hankel/RepresentingMeasure.html#TauCeti.Represents) and [`TauCeti.RepresentsUpTo`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Hankel/RepresentingMeasure.html#TauCeti.RepresentsUpTo) build integrability of every power into the definition, as the roadmap's conventions require. They are closed under sums and nonnegative scaling, and the Dirac mass at `a` represents the powers of `a`. These are the statements every later layer quantifies over.
- **The Riesz functional.** [`TauCeti.rieszFunctional`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Hankel.html#TauCeti.rieszFunctional) turns Hankel forms into values `L_m(pq)` on polynomials, so positivity questions about matrices become questions about polynomials. Integration against a representing measure agrees with it on polynomials of bounded degree.
- **Agreement on the support.** [`MeasureTheory.Measure.ae_eq_iff_eqOn_support`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/Support.html#MeasureTheory.Measure.ae_eq_iff_eqOn_support) says continuous functions agree almost everywhere exactly when they agree on the support, in a hereditarily Lindelöf space such as ℝ. This is how "`∫ p² dμ = 0`" becomes "`p` vanishes on the support".

### Roadmap coverage

Layer 1 is done: 1.1 (positive semidefiniteness via sections and via `L_m`, and the ideal property of the kernel) and 1.2 (representing measures, positivity of their sections and the rank formula) are both proved. The worked examples the layer lists, such as the ranks for `δ₀ + δ₁` or Lebesgue measure on `[0, 1]`, are not visible in the supplied material. Layers 2, 3 and 4 are untouched: nothing for singular sections, Hamburger's theorem, Stieltjes's or Hausdorff's theorems, compact intervals, or the truncated problem has landed.

## The frontier

- **Uniqueness for singular sections (2.1)** — if a section of size `k + 1` is not positive definite, any two measures representing `m` up to degree `2k` coincide. The kernel description from 1.2 confines both measures to the roots of one polynomial, and an invertible Vandermonde system then fixes the masses.
- **Atomic representation (2.1)** — a positive semidefinite Hankel sequence with a singular section is a finite positive combination of point masses. The route needs the ideal property from 1.1, a proof that the kernel polynomial has real simple roots, and Lagrange interpolation.
- **Hamburger's theorem, semidefinite form (2.2)** — this combines 2.1 with the positive-determinant Hamburger theorem of SpecialFunctionsOrthogonalPolynomialsGeneral 7.3. Whether 7.3 is available yet cannot be established here, and it is the external blocker.
- **The truncated Hamburger problem (4.1, 4.2)** — this needs only Layers 1 and 2: flat extension by the generating-polynomial recursion, plus a Schur-complement step in the positive definite case.
- **Stieltjes, compact intervals and Hausdorff (Layer 3)** — all three wait on 2.2. The compact-interval theorem also needs the support bound of SpecialFunctionsOrthogonalPolynomialsGeneral 7.4.
