<!--tauceti-status:v1 {"roadmap":"AbelianSurfacesModularity","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83","ts":"2026-12-09T12:27:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"untouched"},{"id":"Layer 1","remaining":"the ten outer classes of PGSp₄(𝔽₃) with sizes and cycle-type separation (§1.1), then §§1.2–1.5","state":"partial"},{"id":"Layer 2","remaining":"S₅(a)/S₅(b) embeddings, outer automorphism and involution classes in §2.1, then §§2.2–2.6","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"Honda–Tate and point-count links in §4.1, mod-3 classes in §4.2, the §4.11 curve enumeration, and §§4.3–4.10, 4.12–4.13","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"96726ee9d3dd89fc171f8ceef77a4dc8eeeafb3cb7cab1b14b36920277a1b4d0","roadmap":"AbelianSurfacesModularity","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83"}-->
# Status: AbelianSurfacesModularity

This file documents the status of the AbelianSurfacesModularity roadmap up until `e84b508` (2026-12-09T12:27:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Three layers have opened, and only at their first section. Layer 4 has the integer-polynomial side of the ordinary Weil quartics in §4.1. Layer 1 has the characteristic polynomials of the outer elements of GSp₄(𝔽₃) from §1.1. Layer 2 has the explicit even-subset isomorphism S₆ ≅ Sp₄(𝔽₂) of §2.1. No modularity statement, image classification or local realization has landed.

### Named results

- **The Weil-quartic criterion** — X⁴ + aX³ + bX² + qaX + q² has all complex roots of absolute value √q exactly when |a| ≤ 4√q and 2|a|√q − 2q ≤ b ≤ a²/4 + 2q, so for each q there are finitely many ([`isWeilPolynomial_symmetricQuartic_iff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Quartic.html#TauCeti.isWeilPolynomial_symmetricQuartic_iff)).
- **The ordinary Weil quartics at 2 and 3** — at 2 they are sixteen explicitly listed coefficient pairs, and at 3 there are exactly forty, not yet listed ([`setOf_isOrdinaryWeilQuartic_two`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Quartic.html#TauCeti.setOf_isOrdinaryWeilQuartic_two), [`ncard_setOf_isOrdinaryWeilQuartic_three`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Quartic.html#TauCeti.ncard_setOf_isOrdinaryWeilQuartic_three)).
- **The exceptional isomorphism S₆ ≅ Sp₄(𝔽₂)** — the action of S₆ on even subsets of six letters modulo the full set, with the roadmap's three generator values proved in its basis ([`permMulEquivSymplecticGroup`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SymplecticGroup/EvenSubset.html#TauCeti.EvenSubset.permMulEquivSymplecticGroup)).
- **Transpositions act by transvections** — the transposition (i j) acts on W by u ↦ u + ω(v, u)v, where v is the class of {i, j}. The fifteen pairs of letters are exactly the fifteen nonzero vectors of W ([`matrix_swap`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SymplecticGroup/EvenSubset.html#TauCeti.EvenSubset.matrix_swap)).
- **The nine outer characteristic polynomials over 𝔽₃** — the similitudes of multiplier −1 in GSp₄(𝔽₃) have exactly the nine characteristic polynomials X⁴ + aX³ + bX² − aX + 1, and each occurs. This is the polynomial column of the §1.1 table ([`setOf_charpoly_multiplier_eq_neg_one`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Similitude/Charpoly/ZModThree.html#TauCeti.GSp.setOf_charpoly_multiplier_eq_neg_one)).

### Notable definitions and infrastructure

- **The ordinary Weil quartic predicate** — at a prime p, the roots have absolute value √p and p ∤ b. The enumerations of §4.2 and §4.11 are phrased in it ([`IsOrdinaryWeilQuartic`](https://taucetiproject.org/docs/TauCeti/NumberTheory/WeilPolynomial/Quartic.html#TauCeti.IsOrdinaryWeilQuartic)).
- **The permutation matrices on W** — the 4×4 matrix over 𝔽₂ by which a permutation acts on W in the basis e₁ = r₁ + r₂, e₂ = r₃ + r₄, e₃ = r₃ + r₅, e₄ = r₁ + r₆. The S₅ embeddings and the involution tests of §2.3 will be computed with it ([`EvenSubset.matrix`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SymplecticGroup/EvenSubset.html#TauCeti.EvenSubset.matrix)).
- **Multiplier reciprocity for similitudes** — c^g·det(1 − Xγ) = χ(cX) for a similitude of multiplier c in genus g. It forces the shape of the outer polynomials over 𝔽₃ ([`C_multiplier_pow_mul_charpolyRev`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Symplectic/Similitude/Charpoly/Basic.html#TauCeti.GSp.C_multiplier_pow_mul_charpolyRev)).

### Roadmap coverage

Layers 1, 2 and 4 are partial. In Layer 1, §1.1 has its characteristic polynomials but not the ten classes, their sizes, the lift-square tests or the 40- and 27-point cycle types. §§1.2–1.5 are untouched. In Layer 2, §2.1 has the isomorphism, the three generator values and the transvection description. It lacks the S₅ dictionary, the outer automorphism, the involution classes and the Siegel-parabolic comparison; §§2.2–2.6 are untouched. In Layer 4, §4.1 has the polynomial criterion, finiteness and the elliptic-product criterion stated for integer traces. It lacks Honda–Tate, the point count Q(1) and the unit roots. §4.2 has only the list of sixteen and §4.11 only the count of forty, and the other sections of Layer 4 are untouched. Layers 0, 3 and 5–9 are untouched.

## The frontier

- **The ten outer classes of PGSp₄(𝔽₃) (§1.1)** — the polynomial side is done. What remains are the classes, their sizes, and the lift-square and 27-point tests that separate classes sharing a polynomial, such as 2C, 6G and 6H.
- **Classes modulo 3 of the sixteen quartics (§4.2)** — X⁴ + aX³ + bX² + 2aX + 4 reduces modulo 3 to X⁴ + aX³ + bX² − aX + 1, one of the nine polynomials now characterized. Matching each reduction to a projective class still needs the classes of §1.1.
- **The S₅ embeddings and involution classes (§§2.1, 2.3)** — with explicit matrices in hand, identify S₅(b) as a point stabilizer and S₅(a) as its outer twist, and sort the involutions by rank(A − 1). The strong-oddness equivalence of §2.3 also needs the diagonal criterion from PotentialAutomorphyInfrastructurePartII PL.4.
- **Weil quartics as Frobenius polynomials (§4.1)** — link ordinary Weil quartics to ordinary abelian surfaces over 𝔽_p, with Q(1) and the unit roots. This waits on the Honda–Tate and point-count suppliers (AbelianSchemesAndArithmeticModuliPartII F3.2, AbelianVarietiesOverFiniteFields §§1.2, 6.1–6.3).
- **Ordinary genus-two curves over 𝔽₃ (§4.11)** — enumerate the 864 ordinary equations among the forty classes and find the ten that are not 3-distinguished. This needs the smoothness specialization of §4.4 and the Jacobian–Frobenius comparison.
