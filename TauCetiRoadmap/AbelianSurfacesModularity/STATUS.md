<!--tauceti-status:v1 {"roadmap":"AbelianSurfacesModularity","to_sha":"de90b9f049eeed48e9df3e674da3180b10db207b","ts":"2026-12-10T01:28:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","remaining":"the ten outer classes of PGSp₄(𝔽₃) with sizes and cycle-type separation (§1.1), then §§1.2–1.5","state":"partial"},{"id":"Layer 2","remaining":"S₅(a)/S₅(b) embeddings, outer automorphism and involution classes in §2.1, then §§2.2–2.6","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"Honda–Tate and point-count links in §4.1, the class column of §4.2, the §4.11 curve enumeration, and §§4.3–4.10, 4.12–4.13","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"fda373580615dae99e7ca405a1a3fb2564ece1ded77d3c33b9da00e5c6c4ebdd","roadmap":"AbelianSurfacesModularity","to_sha":"de90b9f049eeed48e9df3e674da3180b10db207b"}-->
# Status: AbelianSurfacesModularity

This file documents the status of the AbelianSurfacesModularity roadmap up until `de90b9f` (2026-12-10T01:28:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1, 2 and 4 have started, and each is still at its first section or two. Layer 4 has the integer side of the ordinary Weil quartics in §4.1 and the polynomial half of the §4.2 table. Layer 1 has the characteristic polynomials of the outer elements of GSp₄(𝔽₃) from §1.1. Layer 2 has the explicit isomorphism S₆ ≅ Sp₄(𝔽₂) of §2.1. No conjugacy-class computation, image classification, local realization or modularity statement has landed.

### Named results

- **The Weil-quartic criterion** — X⁴ + aX³ + bX² + qaX + q² has all complex roots of absolute value √q exactly when |a| ≤ 4√q and 2|a|√q − 2q ≤ b ≤ a²/4 + 2q. So for each q there are finitely many ([`isWeilPolynomial_symmetricQuartic_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Quartic/Basic.html#TauCeti.isWeilPolynomial_symmetricQuartic_iff)).
- **The ordinary Weil quartics at 2 and 3** — at 2 there are sixteen, listed explicitly. At 3 there are exactly forty, counted but not yet listed ([`setOf_isOrdinaryWeilQuartic_two`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Quartic/Basic.html#TauCeti.setOf_isOrdinaryWeilQuartic_two), [`ncard_setOf_isOrdinaryWeilQuartic_three`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Quartic/Basic.html#TauCeti.ncard_setOf_isOrdinaryWeilQuartic_three)).
- **The nine outer characteristic polynomials over 𝔽₃** — the similitudes of multiplier −1 in GSp₄(𝔽₃) have exactly the nine characteristic polynomials X⁴ + aX³ + bX² − aX + 1, and each one occurs. This is the polynomial column of the §1.1 table ([`setOf_charpoly_multiplier_eq_neg_one`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Similitude/Charpoly/ZModThree.html#TauCeti.GSp.setOf_charpoly_multiplier_eq_neg_one)).
- **The sixteen quartics at 2 modulo 3** — their reductions modulo 3 are exactly those nine polynomials. The fibre over each is listed, which gives the grouping in §4.2 ([`image_map_setOf_isOrdinaryWeilQuartic_two`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Quartic/ZModThree.html#TauCeti.image_map_setOf_isOrdinaryWeilQuartic_two)).
- **The exceptional isomorphism S₆ ≅ Sp₄(𝔽₂)** — S₆ acts on the even subsets of six letters modulo the full set. The roadmap's three generator values are proved in its chosen basis, and every transposition acts by a symplectic transvection ([`permMulEquivSymplecticGroup`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SymplecticGroup/EvenSubset.html#TauCeti.EvenSubset.permMulEquivSymplecticGroup)).

### Notable definitions and infrastructure

- **The ordinary Weil quartic predicate** — at a prime p, the roots have absolute value √p and p ∤ b. The enumerations of §4.2 and §4.11 are phrased in it ([`IsOrdinaryWeilQuartic`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Quartic/Basic.html#TauCeti.IsOrdinaryWeilQuartic)).
- **The permutation matrices on W** — this is the 4×4 matrix over 𝔽₂ by which a permutation acts in the basis e₁ = r₁ + r₂, e₂ = r₃ + r₄, e₃ = r₃ + r₅, e₄ = r₁ + r₆. The S₅ embeddings and the involution tests of §2.3 will be computed with it ([`EvenSubset.matrix`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SymplecticGroup/EvenSubset.html#TauCeti.EvenSubset.matrix)).
- **Multiplier reciprocity for similitudes** — for a similitude γ of multiplier c in genus g, c^g·det(1 − Xγ) = χ(cX). This forces the shape of the outer polynomials over 𝔽₃ ([`C_multiplier_pow_mul_charpolyRev`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Similitude/Charpoly/Basic.html#TauCeti.GSp.C_multiplier_pow_mul_charpolyRev)).

### Roadmap coverage

Layers 1, 2 and 4 are partial, and Layers 0, 3 and 5–9 are untouched.

- **Layer 1.** §1.1 has its characteristic polynomials. It does not yet have the ten classes, their sizes, the lift-square tests or the 40- and 27-point cycle types. §§1.2–1.5 are untouched.
- **Layer 2.** §2.1 has the isomorphism, the generator values and the transvection description. It lacks the S₅ dictionary, the outer automorphism, the involution classes and the Siegel-parabolic comparison. §§2.2–2.6 are untouched.
- **Layer 4.** §4.1 has the polynomial criterion, finiteness and the elliptic-product criterion, which is stated for integer traces. It lacks Honda–Tate, the point count Q(1) and the unit roots. §4.2 has the list of sixteen and their grouping by reduction modulo 3, but not the class column. §4.11 has only the count of forty. The other sections are untouched.

## The frontier

- **The ten outer classes of PGSp₄(𝔽₃) (§1.1)** — the polynomial side is done. What remains is the classes, their sizes, and the lift-square and 27-point tests that separate classes with the same polynomial, such as 6G and 6H. Once these exist, the class column of §4.2 needs only a matching against the fibres already listed.
- **The S₅ embeddings and involution classes (§§2.1, 2.3)** — with explicit matrices available, identify S₅(b) as a point stabilizer and S₅(a) as its outer twist, and sort the involutions by rank(A − 1). The strong-oddness equivalence of §2.3 also needs the diagonal criterion from PotentialAutomorphyInfrastructurePartII PL.4.
- **Weil quartics as Frobenius polynomials (§4.1)** — link the ordinary Weil quartics to ordinary abelian surfaces over 𝔽_p, together with Q(1) and the unit roots. This waits on the Honda–Tate and point-count suppliers (AbelianSchemesAndArithmeticModuliPartII F3.2, AbelianVarietiesOverFiniteFields §§1.2 and 6.1–6.3).
- **Ordinary genus-two curves over 𝔽₃ (§4.11)** — list the forty ordinary Weil quartics at 3, enumerate the 864 ordinary equations among them and find the ten classes that are not 3-distinguished. This needs the smoothness specialization of §4.4 and the Jacobian–Frobenius comparison.
