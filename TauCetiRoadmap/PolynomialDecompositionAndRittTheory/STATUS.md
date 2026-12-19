<!--tauceti-status:v1 {"roadmap":"PolynomialDecompositionAndRittTheory","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696","ts":"2026-12-13T16:46:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"polynomial generators, membership in F(f), rightComponents and the bijection with intermediate fields","state":"untouched"},{"id":"Layer 3","remaining":"Engstrom's theorem, absolute indecomposability, RittMove and Ritt's first theorem","state":"untouched"},{"id":"Layer 4","remaining":"dicksonCoeff and the explicit formula, the composition law, rigidity, the polynomial Pell equation","state":"untouched"},{"id":"Layer 5","remaining":"IsRittSolution, sufficiency, descent and Ritt's second theorem with its counterexample","state":"untouched"},{"id":"Layer 6","remaining":"commutants of x^n and T_n, chains, and Ritt's classification of commuting polynomials","state":"untouched"},{"id":"Layer 7","remaining":"separated differences, the monodromy group, Schur and Burnside on full cycles, Fried's theorem","state":"untouched"},{"id":"Layer 8","remaining":"normal decompositions, adic digits, uniqueness and the Kozen–Landau procedure","state":"untouched"}],"readme_sha":"c510892546d740eb92e0cd2a806168ad4e6afe78b1ed05afb36173b125c8b97c","roadmap":"PolynomialDecompositionAndRittTheory","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696"}-->
# Status: PolynomialDecompositionAndRittTheory

This file documents the status of the PolynomialDecompositionAndRittTheory roadmap up until `2e5ce2b` (2026-12-13T16:46:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, composition and complete decompositions, is done. Layers 2 to 8 have not begun. The tree has no declarations for Lüroth's theorem for polynomials, Engstrom's theorem, Ritt's first or second theorem, the Dickson-polynomial layer, commuting polynomials, Fried's theorem or the Kozen–Landau procedure.

### Named results

- **Existence of complete decompositions**: over a domain, every polynomial of degree at least 2 is a composite of indecomposable polynomials ([`Polynomial.exists_isCompleteDecomposition`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Indecomposable.html#Polynomial.exists_isCompleteDecomposition)).
- **Linear invariance of indecomposability**: over a field, composing with a degree-one polynomial on either side neither creates nor destroys indecomposability (Schinzel §1.3, Corollary 2; [`Polynomial.indecomposable_comp_iff_left`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Indecomposable.html#Polynomial.indecomposable_comp_iff_left), [`Polynomial.indecomposable_comp_iff_right`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Indecomposable.html#Polynomial.indecomposable_comp_iff_right)).
- **Right cancellation**: over a domain, `p ∘ h = q ∘ h` with `h` nonconstant forces `p = q` ([`Polynomial.comp_right_cancel`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Degree/Comp.html#Polynomial.comp_right_cancel)).
- **The subleading coefficient of a composite**: when the inner polynomial has degree at least 2, the coefficient just below the top of `A ∘ B` is given explicitly by the leading data of `A` and `B` ([`Polynomial.nextCoeff_comp`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Degree/NextCoeff.html#Polynomial.nextCoeff_comp)).
- **Prime degree implies indecomposable**: over a domain, this follows from the degree formula ([`Polynomial.indecomposable_of_natDegree_prime`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Indecomposable.html#Polynomial.indecomposable_of_natDegree_prime)).

### Notable definitions and infrastructure

- **Indecomposable polynomials** ([`Polynomial.Indecomposable`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Indecomposable.html#Polynomial.Indecomposable)) are defined over every commutative ring, so linear and constant polynomials are excluded. Every later layer is stated in these terms.
- **Iterated composites and complete decompositions** ([`Polynomial.compList`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Indecomposable.html#Polynomial.compList), [`Polynomial.IsCompleteDecomposition`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/Indecomposable.html#Polynomial.IsCompleteDecomposition)) come with their degree formula and concatenation. Ritt's first theorem will need exactly these objects to compare decompositions.

### Roadmap coverage

Layer 1 is done: every milestone of §1.1, including the prime-degree corollary, is in the tree. Layers 2 (Lüroth's theorem for polynomials), 3 (Engstrom and Ritt's first theorem), 4 (Dickson polynomials), 5 (Ritt's second theorem), 6 (commuting polynomials), 7 (Fried's theorem) and 8 (the decomposition algorithm) are untouched. Some of the Tau Ceti supplier results the README relies on already exist and are not milestones of this roadmap: the uniqueness of right components in characteristic 0, Dickson evaluation, and the substitution lemmas for rational functions.

## The frontier

- **Lüroth's theorem for polynomials (Layer 2)**: polynomial generators of intermediate fields of `F(x)/F`, membership in `F(f)`, `rightComponents` and its bijection with the fields between `F(f)` and `F(x)`, and indecomposability as maximality. Its Mathlib and Tau Ceti inputs are named in the README.
- **The Dickson explicit formula (Layer 4.1)**: `dicksonCoeff` and its integrality, the explicit sum for `Dₙ(x, a)`, and `Dₙ(2x, 1) = 2Tₙ(x)`. This depends only on Mathlib and can proceed in parallel with Layer 2.
- **Engstrom's theorem and absolute indecomposability (Layer 3.1)**: blocked on Layer 2's correspondence.
- **Ritt's first theorem (Layer 3.2)**: needs `RittMove` and the induction through Engstrom's theorem, and can start only after Layer 3.1.
- **Schur's and Burnside's theorems on permutation groups with a full cycle (Layer 7.3)**: independent of the polynomial layers. The tree has nearby facts, such as double transitivity of a transitive group containing a cycle with one fixed point, but neither theorem as stated.
