<!--tauceti-status:v1 {"roadmap":"IntegralHeckeAndGaloisDeterminants","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"general Amitsur, trace is pseudocharacter, scalar extension, χ law and Cayley–Hamilton, Vaccarino, mixed-map continuity, projective/Azumaya, §0.7","state":"partial"},{"id":"Layer 3a","state":"done"},{"id":"Layer 1","remaining":"everything beyond GMA data and reducibility ideals: Cayley–Hamilton ideal and algebras, reconstruction, determinant reducibility, coefficient descent","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3b","state":"untouched"},{"id":"Layer 4","remaining":"group-algebra coefficient change, compact and quotient-ideal gluing, compatible quotient data and the interpolation theorem","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"4ce1c081fca2f7c57b685753408c1c3f5424a7956b5aebbd301a800f3a775833","roadmap":"IntegralHeckeAndGaloisDeterminants","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: IntegralHeckeAndGaloisDeterminants

This file documents the status of the IntegralHeckeAndGaloisDeterminants roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 3a, the Hecke polynomial and multiplier conventions, is done. Layer 0 is well along but still lacks the general Amitsur formula, scalar extension, Cayley–Hamilton, Vaccarino's theorem, the projective and Azumaya determinants of §0.6, and §0.7. Layer 4 has only its uniqueness theorem. Layer 1 has only generalized-matrix-algebra infrastructure. Layers 2, 3b, 5 and 6 have not begun.

### Named results

- **Uniqueness from Frobenius density.** Two continuous determinants on a group, valued in a Hausdorff ring, are equal if their characteristic polynomials agree at every Frobenius element and the conjugates of those elements are dense. No compactness is assumed ([`Determinant.eq_of_charpoly_frobenius`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialLaw/Determinant/Continuous.html#TauCeti.Determinant.eq_of_charpoly_frobenius)).
- **Continuity is openness of the kernel.** Over a discrete ring, a determinant on a compact group is continuous iff it is pulled back from a finite quotient `A[G ⧸ H]` (Chenevier, Lemma 2.33; [`Determinant.isContinuous_iff_exists_openNormalSubgroup_ker_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialLaw/Determinant/Quotient/Group.html#TauCeti.Determinant.isContinuous_iff_exists_openNormalSubgroup_ker_le)).
- **The kernel is the largest ideal a determinant factors through.** `D` comes from `R ⧸ K` exactly when `K ≤ Ker(D)`, and the induced determinant on `R ⧸ Ker(D)` is faithful (Chenevier, Lemma 1.19(ii); [`Determinant.exists_comap_mkₐ_eq_iff_le_ker`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialLaw/Determinant/Quotient/Basic.html#TauCeti.Determinant.exists_comap_mkₐ_eq_iff_le_ker)).
- **Geometric-Frobenius dual-spin conversion.** If a four-dimensional determinant has the monic `GSp₄` spin polynomial at `g`, then its contragredient, suitably twisted, has the dual-spin polynomial there (BCGP, Lemma 1.8.28; [`Determinant.charpoly_twist_dual_eq_gsp4DualSpinPolynomial`](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeRing/GSp4/SpinPolynomial/Determinant.html#TauCeti.Determinant.charpoly_twist_dual_eq_gsp4DualSpinPolynomial)).
- **The full similitude multiplier under duality and twist.** If `rᵀJr = μJ`, then `θr⁻ᵀ` scales `J⁻¹` by `μ⁻¹θ²`, in every size. On `GSp` this says that the twisted contragredient has [multiplier `μ⁻¹θ²`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Similitude/Dual.html#TauCeti.GSp.multiplier_dualTwist) ([`transpose_smul_transpose_inv_mul_inv_mul_eq_smul`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Congruence.html#TauCeti.transpose_smul_transpose_inv_mul_inv_mul_eq_smul)).

### Notable definitions and infrastructure

- **Chenevier determinants** ([`Determinant`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialLaw/Determinant.html#TauCeti.Determinant)) are closed under products, restriction, twists and the contragredient. They push down to quotients through any ideal inside their [kernel](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialLaw/Determinant/Kernel.html#TauCeti.Determinant.ker). This is the mechanism for Cayley–Hamilton quotients in Layer 1 and for finite group quotients in Layer 4.
- **The determinant coordinate ring** ([`CoordinateRing.algHomEquivDeterminant`](https://taucetiproject.org/docs/TauCeti/RingTheory/PolynomialLaw/Determinant/CoordinateRing.html#TauCeti.Determinant.CoordinateRing.algHomEquivDeterminant)) represents `d`-dimensional determinants. It is the starting point for the universal determinant and for Vaccarino's theorem.
- **Generalized matrix algebras** ([`GMAData`](https://taucetiproject.org/docs/TauCeti/RingTheory/GeneralizedMatrixAlgebra/Basic.html#TauCeti.GMAData)) come with entry modules, associative entry pairings and [reducibility ideals](https://taucetiproject.org/docs/TauCeti/RingTheory/GeneralizedMatrixAlgebra/Reducibility.html#TauCeti.GMAData.reducibilityIdeal) `Aᵢⱼ Aⱼᵢ`. They are the trace-side scaffolding that §1.3–1.4 will attach determinants to.

### Roadmap coverage

- **Layer 3a is done.** It has the `GLₙ` Hecke polynomial with its Satake, twist, reciprocal, double-coset-inversion and rank-one and rank-two conventions. It also has the `GSp₄` spin and dual-spin polynomials with the scaled reciprocal identity, the geometric-Frobenius conversion, and the full multiplier identity.
- **Layer 0 is partial.** The following are in:
  - §0.2: products, restriction and twists;
  - §0.3: kernels and factorization;
  - §0.4: the coordinate ring;
  - §0.5: Newton identities, reconstruction, trace injectivity, kernel maximality and open-kernel continuity;
  - §0.6: the contragredient.

  Still missing:
  - §0.2: scalar extension and the two-dimensional classification;
  - §0.3: kernel base change;
  - §0.4: the universal determinant and Vaccarino;
  - §0.5: general Amitsur, trace-is-pseudocharacter, the `ℚ` and `(2d)!` comparisons, the law `χ`, Cayley–Hamilton, coefficient descent and mixed-map continuity;
  - §0.6: projective and Azumaya determinants;
  - §0.7: all of it.
- **Layer 1 is partial only in a thin sense.** The GMA definitions and reducibility ideals exist, but nothing about Cayley–Hamilton ideals, reconstruction or determinant reducibility does.
- **Layer 4 is partial.** It has uniqueness from Frobenius density only.
- **Layers 2, 3b, 5 and 6 are untouched.**

## The frontier

- **The general Amitsur formula and trace-is-pseudocharacter.** Only the order-two and truncated forms exist. Coefficient descent, mixed-map continuity, the GMA prerequisites of Layer 1 and the gluing in Layer 4 all depend on the general formula.
- **Scalar extension of determinants.** `D ⊗ S` on `S ⊗ R` is missing. It blocks base change of the coordinate ring, the group-algebra coefficient change that opens Layer 4.1, and base change of Cayley–Hamilton.
- **The characteristic polynomial law and Cayley–Hamilton.** What remains is the law `χ : R → R` and the identity `D(1 + χ_α·r) = 1`, which needs Amitsur and Vaccarino. Together these open the determinant side of Layer 1.
- **Refining the group quotient** (Layer 4.2). This is the pullback of a law from `(A/J_r)[G/U]` to `(A/J_r)[G/V]` for `V ≤ U`. Restriction, the group-algebra quotient maps and the coset criterion for factoring through `A[G ⧸ H]` are in place, so this looks close.
- **Symplectic coefficient descent with prescribed multiplier** (Layer 1.5). Now that the full multiplier identity exists, its Layer 3a input is ready. It still waits on Cayley–Hamilton algebras and absolutely irreducible descent.
