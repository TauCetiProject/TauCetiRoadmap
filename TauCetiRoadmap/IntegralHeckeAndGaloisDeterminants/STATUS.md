<!--tauceti-status:v1 {"roadmap":"IntegralHeckeAndGaloisDeterminants","to_sha":"361a4daea5a01a67273ff123fe71259c58ad4eb4","ts":"2026-12-07T06:26:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"general Amitsur, trace is pseudocharacter, scalar extension, χ law and Cayley–Hamilton, Vaccarino, open-kernel continuity, projective/Azumaya, 0.7","state":"partial"},{"id":"Layer 3a","remaining":"GSp4 dual-spin polynomial, its geometric-Frobenius conversion, and the full similitude multiplier identity","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3b","state":"untouched"},{"id":"Layer 4","remaining":"group-algebra coefficient change, compact and quotient-ideal gluing, compatible quotient data and the interpolation theorem","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"72e0d34a286083fa14c7c9252dd99435de2338f817f3754a2afc5e5a0c775b11","roadmap":"IntegralHeckeAndGaloisDeterminants","to_sha":"361a4daea5a01a67273ff123fe71259c58ad4eb4"}-->
# Status: IntegralHeckeAndGaloisDeterminants

This file documents the status of the IntegralHeckeAndGaloisDeterminants roadmap up until `361a4da` (2026-12-07T06:26:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is well along. It has determinants and their coefficients, reconstruction and trace comparisons, kernels, continuity, duals and the determinant coordinate ring. It does not yet have the general Amitsur formula, scalar extension, Cayley–Hamilton, Vaccarino's theorem, or §0.6's projective and Azumaya determinants and §0.7. Layer 3a has its `GLₙ` half. Layer 4 has only its uniqueness theorem. Layers 1, 2, 3b, 5 and 6 have not begun.

### Named results

- **Uniqueness from Frobenius density** — two continuous determinants on a group, valued in a Hausdorff ring, are equal if their characteristic polynomials agree at every Frobenius element and the conjugates of those elements are dense. It assumes no compactness ([`Determinant.eq_of_charpoly_frobenius`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialLaw/Determinant/Continuous.html#TauCeti.Determinant.eq_of_charpoly_frobenius)).
- **The coordinate ring represents determinants** — algebra maps `Z_A(R, d) → A` are exactly the `d`-dimensional `A`-valued determinants on `R`. More generally, maps to a commutative `B` are the multiplicative degree-`d` laws `R → B` ([`CoordinateRing.algHomEquivDeterminant`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialLaw/Determinant/CoordinateRing.html#TauCeti.Determinant.CoordinateRing.algHomEquivDeterminant)).
- **Coefficient reconstruction from group words** — over any commutative ring, a determinant on a monoid algebra is determined by its characteristic polynomials at the monoid elements. No factorial needs to be invertible ([`Determinant.eq_of_charpoly_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialLaw/Determinant/Reconstruction.html#TauCeti.Determinant.eq_of_charpoly_eq)).
- **A determinant is determined by its trace when `d!` is invertible** — this is derived from the integral Newton identities, and it needs only that multiplication by `d!` is injective ([`Determinant.injective_trace`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialLaw/Determinant/Reconstruction.html#TauCeti.Determinant.injective_trace)).
- **Classical and cohomological `GL₂` Hecke polynomials agree** — for a newform, `X² − T₁X + pT₂` is the classical Hecke polynomial ([`glnHeckePolynomial_glnHeckeEigenvalues`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Newforms/HeckePolynomial.html#HeckeRing.GL2.Newform.glnHeckePolynomial_glnHeckeEigenvalues)).

### Notable definitions and infrastructure

- **Chenevier determinants** ([`Determinant`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialLaw/Determinant.html#TauCeti.Determinant)) are the central object. Their characteristic polynomial is a class function, and they are closed under products, restriction and twists. Their [kernel](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialLaw/Determinant/Kernel.html#TauCeti.Determinant.ker) is a two-sided ideal, characterised by `D(1 + xy) = 1`. Cayley–Hamilton quotients will be built on that kernel.
- **Continuous determinants** ([`Determinant.IsContinuous`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialLaw/Determinant/Continuous.html#TauCeti.Determinant.IsContinuous)) are defined by continuity of the characteristic coefficients. They are stable under the basic constructions and determined on dense subsets, which is the setting for all of Layer 4.
- **The contragredient** ([`Determinant.dual`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialLaw/Determinant/Dual.html#TauCeti.Determinant.dual)) is evaluation at `g⁻¹`. It is an involution and matches the transpose-inverse representation. It has the [reciprocal characteristic polynomial](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialLaw/Determinant/Dual.html#TauCeti.Determinant.charpoly_dual_of_eq_C_mul_reflect) that Layer 3b's dual transport needs.

### Roadmap coverage

Layer 0 is partial, section by section:

- **§0.2** has determinants, characteristic polynomial and trace, matrix representations, direct sums, restriction, `D(1 + rr′) = D(1 + r′r)` and the pseudocharacter definition. It lacks scalar extension and the two-dimensional `(T, D)` classification.
- **§0.3** has the kernel, factorization through it and faithfulness.
- **§0.4** has the coordinate ring, its representability and the degree-one and base-ring computations. It lacks the universal determinant, base change and Vaccarino's theorem.
- **§0.5** has the Newton identities, reconstruction, trace injectivity, the determinant kernel as a proper two-sided ideal, continuity and dense-subset uniqueness. It lacks the general Amitsur formula, trace-is-pseudocharacter, the `ℚ` and `(2d)!` comparisons, maximality of the kernel, the law `χ`, Cayley–Hamilton, coefficient descent and continuity as an open kernel.
- **§0.6** has the contragredient, but not projective or Azumaya determinants. **§0.7** is untouched.

Layer 3a is partial: the `GLₙ` conventions are in, while the `GSp₄` dual-spin polynomial and the similitude identity are untouched. Layer 4 is partial: it has uniqueness from Frobenius density, but coefficient change, gluing, quotient data and interpolation are untouched. Layers 1, 2, 3b, 5 and 6 are untouched.

## The frontier

- **The trace of a determinant is a pseudocharacter** (`Determinant.isPseudocharacter_trace`). This needs the general Amitsur formula with its Lyndon-word product. Only the order-two and truncated forms exist so far, and coefficient descent and Layer 4 gluing also depend on the general formula.
- **Scalar extension of determinants.** `D ⊗ S` on `S ⊗ R` is still missing. It blocks three things: the coordinate ring's correspondence with `B`-valued determinants on `B ⊗ R` and its base change, the group-algebra coefficient change that opens Layer 4.1, and base change of Cayley–Hamilton.
- **The characteristic polynomial law and Cayley–Hamilton.** The kernel ideal is now available. What remains is maximality of the kernel, the law `χ : R → R` and the identity `D(1 + χ_α·r) = 1`, which needs Amitsur and Vaccarino. Together these open Layer 1.
- **Vaccarino's theorem** (`Determinant.exists_vaccarino`). The coordinate ring it concerns is now built. The integral generic-matrix comparison has not been started.
- **Compact coefficient-ring gluing** (`Determinant.existsUnique_isCoefficientChange_of_compact`). This is the next Layer 4 target after uniqueness. It needs the coefficient-change predicate and integral Amitsur descent.
