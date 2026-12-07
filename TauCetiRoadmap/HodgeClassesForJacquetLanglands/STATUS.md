<!--tauceti-status:v1 {"roadmap":"HodgeClassesForJacquetLanglands","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"unassessed"},{"id":"Layer 1","remaining":"§§1.2, 1.4–1.8: similitude groups, square of the exterior operator, skew identities, quaternionic structure, exceptional isogeny; §1.1 discriminant class","state":"partial"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"},{"id":"Layer 8","state":"unassessed"},{"id":"Layer 9","state":"unassessed"},{"id":"Layer 10","state":"unassessed"}],"readme_sha":"6edfa15a2c90b923a6b94d3e4932d1c23ace8aa26de40b9046a25f24d8965bce","roadmap":"HodgeClassesForJacquetLanglands","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: HodgeClassesForJacquetLanglands

This file documents the status of the HodgeClassesForJacquetLanglands roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of the eight targets in Layer 1, the Hermitian exterior construction, now stand: the Hermitian volume (§1.1) and the exterior operator (§1.3). The rest of Layer 1 has not landed, from the square of the operator through the exceptional isogeny. Nothing in the supplied material speaks to Layers 0 or 2–10. This is the roadmap's first report, so their state is not established here.

### Named results

- **Existence and uniqueness of the exterior operator** — for any sesquilinear form and any trivialisation of the top exterior power, exactly one semilinear map between complementary exterior powers turns the form's determinant pairing into the wedge pairing (Ichino–Prasanna §5.2). It is proved in every pair of complementary degrees, not only the degree (2,2) the roadmap needs: [`LinearMap.existsUnique_isExteriorStar`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/ExteriorStar.html#LinearMap.existsUnique_isExteriorStar) (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/10593).
- **The exterior operator in an orthogonal basis** — on basis wedges the operator is a shuffle sign times the product of the complementary diagonal entries. This is Ichino–Prasanna's explicit table (p. 29) in every degree: [`LinearMap.IsOrthoᵢ.smul_exteriorStar_exteriorPower`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/ExteriorStar.html#LinearMap.IsOrthoᵢ.smul_exteriorStar_exteriorPower).
- **Comparison with the Hodge star** — when σ is the identity and the bilinear form is perfect, the exterior operator is the inverse of Mathlib's Hodge star, so the construction really is a conjugate-linear generalisation of it: [`LinearMap.BilinForm.exteriorStar_eq_hodgeStar_symm`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/ExteriorStar.html#LinearMap.BilinForm.exteriorStar_eq_hodgeStar_symm).
- **The volume in a basis** — the Hermitian volume equals the Gram determinant of any basis divided by the norm of that basis's value under the trivialisation: [`LinearMap.sesqVolume_eq_det_div`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/Volume.html#LinearMap.sesqVolume_eq_det_div).
- **The inverse-norm rescaling law** — scaling the trivialisation by α divides the volume by the norm of α. This law fixes the quaternion symbol up to isomorphism: [`LinearMap.mul_sesqVolume_of_apply_eq_mul`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/Volume.html#LinearMap.mul_sesqVolume_of_apply_eq_mul).

### Notable definitions and infrastructure

- **The Hermitian volume** [`LinearMap.sesqVolume`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/Volume.html#LinearMap.sesqVolume) — the value of the induced Gram form on the unit vector of a trivialised top exterior power. For a Hermitian form it is [fixed by σ](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/Volume.html#LinearMap.IsSymm.apply_sesqVolume), and it [is nonzero exactly when the Gram matrix is invertible](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/Volume.html#LinearMap.sesqVolume_ne_zero_iff). It is the parameter `J` of the quaternion algebra in §1.6.
- **The exterior operator** [`LinearMap.exteriorStar`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/ExteriorStar.html#LinearMap.exteriorStar) — a canonical choice that is characterised by the defining wedge-pairing identity. Its square, the skew identities and the right quaternionic action (§§1.4–1.6) are all statements about this map.
- **The exterior Gram form in an orthogonal basis** — an orthogonal basis induces an orthogonal basis of each exterior power, with products of diagonal entries as self-pairings: [`LinearMap.IsOrthoᵢ.sesqExteriorPower_exteriorPower`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/SesquilinearForm.html#LinearMap.IsOrthoᵢ.sesqExteriorPower_exteriorPower). This is the computational engine behind the diagonal formulas.

### Roadmap coverage

Layer 1 is partial. §1.3 is done, in more generality than asked. §1.1 is done except for the reading of a nonzero Hermitian volume as the discriminant class in `F^×/N(E^×)`, which does not appear. Still missing are §1.2 (the unitary similitude groups and the determinant norm identity), §1.4 (the square of the operator), §1.5 (the skew-pairing identities), §1.6 (the quaternionic exterior space), §1.7 (the exceptional isogeny) and §1.8 (the projective isomorphism). Layer 0 (the realizations and correspondence target) and Layers 2–10 (block restrictions, local models, Schwartz forms, Shimura data, theta transfer, nonvanishing, Hodge type, the Galois calculation and descent) are unassessed. Nothing for them appears in this window, and no earlier report exists to say what came before.

## The frontier

- **The square of the exterior operator (§1.4)** — prove that for a Hermitian form, applying the operator twice is multiplication by the volume. Both ingredients, the operator and the volume with its basis formulas, are now in place.
- **The skew-pairing identities (§1.5)** — the two identities for `b = i·h₂` on the second exterior power. They follow from §1.4 and Hermitian symmetry.
- **The quaternionic exterior space (§1.6)** — make the second exterior power a free right module of rank three over the symbol algebra with `j² = vol`, carrying a nondegenerate skew-Hermitian form. This needs §§1.4–1.5 and the existing Tau Ceti quaternion rescaling isomorphisms.
- **The similitude identity and the similitude groups (§§1.2, 1.7)** — the point-level identity says the operator intertwines `⋀²g` up to the factor `ν²/det g`. It needs only §1.3 and the determinant action on the top power. The group schemes, the isogeny and the projective isomorphism (§1.8) also need ReductiveGroups Layers 3 and 6, and RepresentationTheory/SpinRepresentations Layer 6.
- **The discriminant class (§1.1)** — identify the class of a nonzero Hermitian volume in `F^×/N(E^×)` with the discriminant of the form. This is the one piece of §1.1 still missing.
