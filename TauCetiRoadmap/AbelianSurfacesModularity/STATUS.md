<!--tauceti-status:v1 {"roadmap":"AbelianSurfacesModularity","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","remaining":"the ten outer classes of PGSp₄(𝔽₃) with sizes and cycle-type separation (§1.1), then §§1.2–1.6","state":"partial"},{"id":"Layer 2","remaining":"S₅(a)/S₅(b) embeddings and outer automorphism (§2.1), the strong-oddness equivalence in §2.3, then §2.2 and §§2.4–2.7","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"Honda–Tate and point-count links in §4.1, the class column of §4.2, the §4.11 curve enumeration, and §§4.3–4.10, 4.12–4.13","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"c34b8ed928c67036ff25d86ce5247e66de6f88f3da933c14e5e0742a2433ab32","roadmap":"AbelianSurfacesModularity","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: AbelianSurfacesModularity

This file documents the status of the AbelianSurfacesModularity roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1, 2 and 4 have started, each with finite computations in its opening sections. Layer 2 has gone furthest: it has S₆ ≅ Sp₄(𝔽₂) and the complete matrix side of the §2.3 involution classification. No conjugacy-class computation in PGSp₄(𝔽₃), image classification, local realization or modularity statement has landed, and Layers 0, 3 and 5–9 have not begun.

### Named results

- **The Weil-quartic criterion** — X⁴ + aX³ + bX² + qaX + q² has all complex roots of absolute value √q exactly when |a| ≤ 4√q and 2|a|√q − 2q ≤ b ≤ a²/4 + 2q. So for each q there are only finitely many ([`isWeilPolynomial_symmetricQuartic_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Quartic/Basic.html#TauCeti.isWeilPolynomial_symmetricQuartic_iff)).
- **The ordinary Weil quartics at 2 and 3** — there are sixteen at 2, listed explicitly. At 3 there are exactly forty, counted but not yet listed ([`setOf_isOrdinaryWeilQuartic_two`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Quartic/Basic.html#TauCeti.setOf_isOrdinaryWeilQuartic_two), [`ncard_setOf_isOrdinaryWeilQuartic_three`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Quartic/Basic.html#TauCeti.ncard_setOf_isOrdinaryWeilQuartic_three)).
- **The sixteen quartics at 2 modulo 3** — their reductions are exactly the nine polynomials X⁴ + aX³ + bX² − aX + 1. These are the characteristic polynomials of the similitudes of multiplier −1 in GSp₄(𝔽₃). Each fibre is listed ([`image_map_setOf_isOrdinaryWeilQuartic_two`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Quartic/ZModThree.html#TauCeti.image_map_setOf_isOrdinaryWeilQuartic_two)).
- **The exceptional isomorphism S₆ ≅ Sp₄(𝔽₂)** — S₆ acts on even subsets of six letters modulo the full set, in the roadmap's basis, with the three generator values proved and image exactly the isometry group of the form ([`permMulEquivSymplecticGroup`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SymplecticGroup/EvenSubset.html#TauCeti.EvenSubset.permMulEquivSymplecticGroup)).
- **The involutions of Sp₄(𝔽₂)** — there are four classes, the identity and the images of (12), (12)(34) and (12)(35)(46). Two involutions are conjugate exactly when rank(A − 1) agrees and the diagonals of A·J vanish together. The diagonal is nonzero exactly for transpositions and double transpositions ([`isConj_iff_rank_sub_one_eq_and_diag_mul_J_eq_zero_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SymplecticGroup/EvenSubset/Involution.html#TauCeti.EvenSubset.isConj_iff_rank_sub_one_eq_and_diag_mul_J_eq_zero_iff), [`diag_mul_J_ne_zero_iff_of_sq_eq_one`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SymplecticGroup/EvenSubset/Involution.html#TauCeti.EvenSubset.diag_mul_J_ne_zero_iff_of_sq_eq_one)).

### Notable definitions and infrastructure

- **The ordinary Weil quartic predicate** — at a prime p, all roots have absolute value √p and p ∤ b. §§4.2 and 4.11 are phrased in it ([`IsOrdinaryWeilQuartic`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Quartic/Basic.html#TauCeti.IsOrdinaryWeilQuartic)).
- **The permutation matrices on W** — the 4×4 matrix over 𝔽₂ by which a permutation acts on W. Every Layer 2 computation goes through it ([`EvenSubset.matrix`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SymplecticGroup/EvenSubset.html#TauCeti.EvenSubset.matrix)).
- **Multiplier reciprocity for similitudes** — for a similitude γ of multiplier c in genus g, c^g·det(1 − Xγ) = χ(cX). This forces the shape of the nine outer polynomials over 𝔽₃ ([`C_multiplier_pow_mul_charpolyRev`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Similitude/Charpoly/Basic.html#TauCeti.GSp.C_multiplier_pow_mul_charpolyRev)).

### Roadmap coverage

Layers 1, 2 and 4 are partial, and Layers 0, 3 and 5–9 are untouched.

- **Layer 1.** §1.1 has its characteristic polynomials. It lacks the ten classes, their sizes, the lift-square tests and the 40- and 27-point cycle types. §§1.2–1.6 are untouched.
- **Layer 2.** §2.1 has the isomorphism, the generator values, the isometry-group characterization and the matching of transpositions, double and triple transpositions with the three nontrivial involution classes. It lacks the S₅(a)/S₅(b) dictionary, the outer automorphism and the Siegel-parabolic comparison. §2.3 has its whole matrix statement, the four classes and the diagonal test. The tie to strong residual oddness is missing, and the library has no such notion. §2.2 and §§2.4–2.7 are untouched.
- **Layer 4.** §4.1 has the polynomial criterion, finiteness and the elliptic-product criterion in terms of traces. It lacks Honda–Tate, the point count Q(1) and the unit roots. §4.2 has the sixteen and their grouping modulo 3, but not the class column. §4.11 has only the count of forty. The other sections are untouched.

## The frontier

- **The ten outer classes of PGSp₄(𝔽₃) (§1.1)** — the polynomial side is done. What remains is the classes, their sizes, and the lift-square and 27-point tests that separate classes sharing a polynomial, such as 6G and 6H. The §4.2 class column then needs only a match against the listed fibres.
- **The S₅ embeddings and outer automorphism (§2.1)** — identify S₅(b) as a point stabilizer and S₅(a) as its transitive outer twist. Then show that the outer automorphism swaps them and exchanges transpositions with triple transpositions.
- **Strong residual oddness (§2.3)** — the matrix criterion and the classification are proved. What remains is their equivalence with strong residual oddness of the polarized pair. This waits on the predicate and diagonal criterion from PotentialAutomorphyInfrastructurePartII (§§5.2, 5.10).
- **A₅ in characteristic 2 and near adequacy (§§2.4–2.5)** — the predicate [`Subgroup.IsNearlyAdequate`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/NearAdequacy.html#Subgroup.IsNearlyAdequate) exists. The simple modules of A₅, W as the defect-zero module V, and the cohomology computations have not begun.
- **Weil quartics as Frobenius polynomials (§4.1)** — link the ordinary Weil quartics to ordinary abelian surfaces over 𝔽_p, together with Q(1) and the unit roots. This waits on the Honda–Tate and point-count suppliers. The §4.11 curve enumeration depends on it.
