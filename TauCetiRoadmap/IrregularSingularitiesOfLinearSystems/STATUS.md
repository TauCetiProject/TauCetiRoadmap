<!--tauceti-status:v1 {"roadmap":"IrregularSingularitiesOfLinearSystems","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.1 block splitting, §1.2 formal normal form, §1.4 formal fundamental solution, §1.5 convergent det T; IsFormalGauge not yet defined","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"}],"readme_sha":"65ea6aaa508150f36cb6cd9d01e007830f6b68648afc9743f50b8e0e7c756108","roadmap":"IrregularSingularitiesOfLinearSystems","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: IrregularSingularitiesOfLinearSystems

This file documents the status of the IrregularSingularitiesOfLinearSystems roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Within Layer 1, §1.3 is done: it covers Laurent solutions, the formal meromorphic classification of normal forms and their isotropy. The rest of the formal theory has not begun, namely block splitting, the formal normal form, the formal fundamental solution and the convergent determinant. Nothing has landed in Layers 2–5 (sectorial solutions, Stokes matrices, Malgrange–Sibuya classification, summability).

### Named results

- **The formal meromorphic classification** — two diagonal normal forms of degree at most `r` are related by an invertible gauge over Laurent series exactly when, up to a permutation, they differ by integer multiples of `X^r`. It is proved over any commutative ring without zero divisors, not only over `ℂ`. ([`formallyEquivalent_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Complex/IrregularSingularity/LaurentClassification.html#TauCeti.formallyEquivalent_iff))
- **Laurent solutions of a scalar equation** — `X^(r+1) t′ = c t` with `deg c ≤ r` has a nonzero Laurent solution exactly when `c = m X^r` with `m` an integer, over any domain. The degree bound is shown to be necessary by `exp X`. ([`exists_ne_zero_laurent_solution_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Complex/IrregularSingularity/LaurentClassification.html#TauCeti.exists_ne_zero_laurent_solution_iff), [`exists_laurent_solution_X_pow_succ`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Complex/IrregularSingularity/LaurentClassification.html#TauCeti.exists_laurent_solution_X_pow_succ))
- **Formal isotropy of a normal form** — this characterises the Laurent-series self-gauges of a normal form when `r ≠ 0`. It assumes only that the ring has no additive torsion and that the differences of constant terms are non-zero-divisors; the roadmap asked for units in a `ℂ`-algebra. ([`laurentNormalForm_isotropy_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Complex/IrregularSingularity/LaurentClassification.html#TauCeti.laurentNormalForm_isotropy_iff))

### Notable definitions and infrastructure

- **The Laurent normal form** `diag(Λ₁, …, Λₙ)` over Laurent series ([`laurentNormalForm`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Complex/IrregularSingularity/LaurentClassification.html#TauCeti.laurentNormalForm)). Its gauge equation splits into scalar equations, one per entry ([`laurentNormalForm_gauge_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Complex/IrregularSingularity/LaurentClassification.html#TauCeti.laurentNormalForm_gauge_iff)). This entrywise reduction is what the classification and the isotropy both rest on.
- **The lowest-order coefficient identity** for `X^(r+1) t′ = c t` ([`coeff_mul_leadingCoeff_of_laurent_solution`](https://taucetiproject.org/docs/TauCeti/Analysis/ODE/Complex/IrregularSingularity/LaurentClassification.html#TauCeti.coeff_mul_leadingCoeff_of_laurent_solution)). It is the same leading-term argument that the uniqueness route of the formal normal form (§1.2) uses.

### Roadmap coverage

Layer 1 is partial: §1.3 is done in full, including its isotropy prose target, while §§1.1, 1.2, 1.4 and 1.5 are untouched. The tree index has no formal gauge predicate on matrices of power series, no block splitting, no normal form over `R⟦X⟧`, and no convergence statement for `det T`. Layers 2, 3, 4 and 5 are untouched: searches for sectorial solutions, sectorial expansions, anti-Stokes directions, generic arcs, Stokes matrices, monodromy factorization and Stokes data find nothing for this roadmap. The rank-one formal solutions now in the same directory (`IrregularSingularity/FormalSolution`) carry DLMF numbering, so they appear to be the AsymptoticExpansions §10.4 material, which this roadmap does not restate.

## The frontier

- **Formal block splitting (§1.1)** — this needs the matrix `formalDeriv` and the predicate `IsFormalGauge` over `R⟦X⟧`, and then the triangular recursion. The Sylvester step is already available as [`Matrix.existsUnique_mul_sub_mul_eq_of_isCoprime`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Charpoly/Sylvester.html#Matrix.existsUnique_mul_sub_mul_eq_of_isCoprime) (unique solution when the characteristic polynomials are coprime). Note that the name `TauCeti.formalDeriv` is already taken by an unrelated notion of partial derivative in `TauCeti/Analysis/Calculus/ACL/Basic`, so the roadmap's name will clash.
- **The formal normal form (§1.2)** — existence and uniqueness of `(T, Λ)` with `T(0) = 1` and `deg Λⱼ ≤ r` over a commutative `ℂ`-algebra. It needs §1.1. Once it lands, the classification of §1.3 applies to arbitrary systems rather than only to given normal forms.
- **Convergent determinant (§1.5)** — this is Liouville's formula for `det T` and its convergence. It needs only the §1.1 definitions and a convergence predicate on power series.
- **Formal fundamental solution (§1.4)** — `T z^L exp Q` and the formal exponential in the logarithmic coordinate. It needs §1.2.
- **Sectors and flatness (§2.1)** — this opens Layer 2. The supplier's [`logSector`](https://taucetiproject.org/docs/TauCeti/Analysis/Asymptotics/Gevrey/Sector.html#TauCeti.logSector) is already in the tree. The uniform-in-parameter expansion `HasSectorialExpansion` and the flatness criterion for exponentials are not.
