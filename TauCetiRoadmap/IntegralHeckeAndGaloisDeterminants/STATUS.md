<!--tauceti-status:v1 {"roadmap":"IntegralHeckeAndGaloisDeterminants","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30","ts":"2026-12-09T14:54:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"general Amitsur, trace is pseudocharacter, scalar extension, χ law and Cayley–Hamilton, Vaccarino, mixed-map continuity, projective/Azumaya, §0.7","state":"partial"},{"id":"Layer 3a","remaining":"GSp4 dual-spin polynomial, its geometric-Frobenius conversion, and the full similitude multiplier identity","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3b","state":"untouched"},{"id":"Layer 4","remaining":"group-algebra coefficient change, compact and quotient-ideal gluing, compatible quotient data and the interpolation theorem","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"044dcd3a6ecf3228d9b3cd3118cfeaf0b6a49587afb63c0dde5b8bf1a6a49a52","roadmap":"IntegralHeckeAndGaloisDeterminants","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30"}-->
# Status: IntegralHeckeAndGaloisDeterminants

This file documents the status of the IntegralHeckeAndGaloisDeterminants roadmap up until `03c4c88` (2026-12-09T14:54:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is well along. It has determinants and their coefficients, reconstruction and trace comparisons, kernels with their quotient factorization, continuity together with its open-kernel characterisation, duals, and the determinant coordinate ring. It still lacks the general Amitsur formula, scalar extension, Cayley–Hamilton, Vaccarino's theorem, §0.6's projective and Azumaya determinants, and §0.7. Layer 3a has its `GLₙ` half. Layer 4 has only its uniqueness theorem. Layers 1, 2, 3b, 5 and 6 have not begun.

### Named results

- **Uniqueness from Frobenius density** — two continuous determinants on a group, valued in a Hausdorff ring, are equal if their characteristic polynomials agree at every Frobenius element and the conjugates of those elements are dense. No compactness is assumed ([`Determinant.eq_of_charpoly_frobenius`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialLaw/Determinant/Continuous.html#TauCeti.Determinant.eq_of_charpoly_frobenius)).
- **Continuity is openness of the kernel** — over a discrete ring, a determinant on a compact group is continuous iff its kernel contains `ker(A[G] → A[G ⧸ H])` for some open normal subgroup `H`, that is, iff it is pulled back from a finite quotient (Chenevier, Lemma 2.33; [`Determinant.isContinuous_iff_exists_openNormalSubgroup_ker_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialLaw/Determinant/Quotient/Group.html#TauCeti.Determinant.isContinuous_iff_exists_openNormalSubgroup_ker_le)).
- **The kernel is the largest ideal a determinant factors through** — `D` comes from a determinant on `R ⧸ K` exactly when `K ≤ Ker(D)`, and the induced determinant on `R ⧸ Ker(D)` is faithful (Chenevier, Lemma 1.19(ii); [`Determinant.exists_comap_mkₐ_eq_iff_le_ker`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialLaw/Determinant/Quotient/Basic.html#TauCeti.Determinant.exists_comap_mkₐ_eq_iff_le_ker)).
- **The coordinate ring represents determinants** — algebra maps `Z_A(R, d) → A` are exactly the `d`-dimensional `A`-valued determinants on `R` ([`CoordinateRing.algHomEquivDeterminant`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialLaw/Determinant/CoordinateRing.html#TauCeti.Determinant.CoordinateRing.algHomEquivDeterminant)).
- **Coefficient reconstruction from group words** — over any commutative ring, a determinant on a monoid algebra is determined by its characteristic polynomials at the monoid elements, with no factorial inverted ([`Determinant.eq_of_charpoly_eq`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialLaw/Determinant/Reconstruction.html#TauCeti.Determinant.eq_of_charpoly_eq)).

### Notable definitions and infrastructure

- **Chenevier determinants** ([`Determinant`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialLaw/Determinant.html#TauCeti.Determinant)) are the central object. They are closed under products, restriction, twists and the contragredient. Their [kernel](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialLaw/Determinant/Kernel.html#TauCeti.Determinant.ker) is a two-sided ideal characterised by `D(1 + xy) = 1`.
- **Induced determinants on quotients** ([`Determinant.liftQ`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialLaw/Determinant/Quotient/Basic.html#TauCeti.Determinant.liftQ), and [`liftOfSurjective`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialLaw/Determinant/Quotient/Basic.html#TauCeti.Determinant.liftOfSurjective) along any surjection) push a determinant down through any ideal inside its kernel, preserving characteristic polynomials. They are the mechanism for Cayley–Hamilton quotients in Layer 1 and for passing to finite group quotients in Layer 4.2.
- **Continuous determinants** ([`Determinant.IsContinuous`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialLaw/Determinant/Continuous.html#TauCeti.Determinant.IsContinuous)) are defined by continuity of the characteristic coefficients. Over discrete rings this is local constancy of the characteristic polynomial, which is the setting for Layer 4.

### Roadmap coverage

Layer 0 is partial:

- **§0.2** lacks scalar extension and the two-dimensional `(T, D)` classification.
- **§0.3** has the kernel of a polynomial law, factorization through it and faithfulness.
- **§0.4** has the coordinate ring and its representability. It lacks the universal determinant, base change and Vaccarino's theorem.
- **§0.5** now has kernel maximality and the open-kernel form of continuity, alongside the Newton identities, reconstruction and trace injectivity. It lacks the general Amitsur formula, trace-is-pseudocharacter, the `ℚ` and `(2d)!` comparisons, the law `χ`, Cayley–Hamilton, coefficient descent and the mixed-map form of continuity.
- **§0.6** has only the contragredient, and **§0.7** is untouched.

Layer 3a is partial: the `GLₙ` conventions are in, including agreement of the classical and cohomological `GL₂` Hecke polynomials for newforms. The `GSp₄` dual-spin polynomial and the similitude identity are untouched. Layer 4 is partial, with only uniqueness from Frobenius density. Layers 1, 2, 3b, 5 and 6 are untouched.

## The frontier

- **The general Amitsur formula and trace-is-pseudocharacter** (`Determinant.isPseudocharacter_trace`). Only the order-two and truncated forms exist. Coefficient descent, mixed-map continuity and Layer 4 gluing all depend on the general formula.
- **Scalar extension of determinants.** `D ⊗ S` on `S ⊗ R` is missing. It blocks base change of the coordinate ring, the group-algebra coefficient change that opens Layer 4.1, and base change of Cayley–Hamilton.
- **The characteristic polynomial law and Cayley–Hamilton.** Kernel maximality and quotient determinants are now in place. What remains is the law `χ : R → R` and the identity `D(1 + χ_α·r) = 1`, which needs Amitsur and Vaccarino's theorem. Together these open Layer 1.
- **Refining the group quotient** (Layer 4.2). This is the pullback of a law on `(A/J_r)[G/U]` to `(A/J_r)[G/V]` for `V ≤ U`. Restriction, the group-algebra quotient maps and the coset criterion for factoring through `A[G ⧸ H]` now exist, so this looks close.
- **Compact coefficient-ring gluing** (`Determinant.existsUnique_isCoefficientChange_of_compact`). This is the next Layer 4.1 target after uniqueness. It needs the coefficient-change predicate and integral Amitsur descent.
