<!--tauceti-status:v1 {"roadmap":"HodgeClassesForJacquetLanglands","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"unassessed"},{"id":"Layer 1","remaining":"§§1.2, 1.5–1.8: similitude groups, skew identities, quaternionic structure, exceptional isogeny and isomorphism; §1.1 discriminant class","state":"partial"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"},{"id":"Layer 7","state":"unassessed"},{"id":"Layer 8","state":"unassessed"},{"id":"Layer 9","state":"unassessed"},{"id":"Layer 10","state":"unassessed"}],"readme_sha":"a43680046ee6a8e370a7dd358f43b5e29c533b40a3acdb26f14cdcdb6be9420e","roadmap":"HodgeClassesForJacquetLanglands","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: HodgeClassesForJacquetLanglands

This file documents the status of the HodgeClassesForJacquetLanglands roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the Hermitian exterior construction, now has three of its eight targets: the Hermitian volume (§1.1, without its discriminant-class reading), the exterior operator (§1.3) and the square of that operator (§1.4). The skew identities, the quaternionic structure, the similitude groups and the exceptional maps (§1.2, §§1.5–1.8) have not landed. The supplied material says nothing about Layers 0 and 2–10, so their state is not established here.

### Named results

- **The square of the exterior operator** — for a Hermitian form, applying the exterior operator twice multiplies by the Hermitian volume (Ichino–Prasanna, Proposition 5.3). It is proved on the middle exterior power over any integral domain, with sign `(-1)^k`, which is the volume itself in rank four: [`LinearMap.IsExteriorStar.comp_self`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/ExteriorStar.html#LinearMap.IsExteriorStar.comp_self). In general complementary degrees, the sign is `(-1)^(kl)`: [`LinearMap.IsSymm.exteriorStar_exteriorStar`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/ExteriorStar.html#LinearMap.IsSymm.exteriorStar_exteriorStar).
- **Existence and uniqueness of the exterior operator** — for any sesquilinear form and any trivialisation of the top exterior power, exactly one semilinear map between complementary exterior powers turns the form's determinant pairing into the wedge pairing (Ichino–Prasanna §5.2). It is proved in every pair of complementary degrees: [`LinearMap.existsUnique_isExteriorStar`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/ExteriorStar.html#LinearMap.existsUnique_isExteriorStar).
- **Comparison with the Hodge star** — when σ is the identity and the bilinear form is perfect, the exterior operator is the inverse of Mathlib's Hodge star: [`LinearMap.BilinForm.exteriorStar_eq_hodgeStar_symm`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/ExteriorStar.html#LinearMap.BilinForm.exteriorStar_eq_hodgeStar_symm).
- **The volume in a basis** — the Hermitian volume is the Gram determinant of any basis divided by the norm of that basis's value under the trivialisation: [`LinearMap.sesqVolume_eq_det_div`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/Volume.html#LinearMap.sesqVolume_eq_det_div).
- **The inverse-norm rescaling law** — scaling the trivialisation by α divides the volume by the norm of α. This is what fixes the quaternion symbol up to isomorphism: [`LinearMap.mul_sesqVolume_of_apply_eq_mul`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/Volume.html#LinearMap.mul_sesqVolume_of_apply_eq_mul).

### Notable definitions and infrastructure

- **The Hermitian volume** [`LinearMap.sesqVolume`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/Volume.html#LinearMap.sesqVolume) — the value of the induced Gram form on the unit vector of a trivialised top exterior power. It becomes the parameter `J` of the quaternion algebra in §1.6. It is [nonzero exactly when the Gram matrix is invertible](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/Volume.html#LinearMap.sesqVolume_ne_zero_iff), and [scales by the determinant](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/Volume.html#LinearMap.sesqVolume_compl₂) when the form is precomposed with an endomorphism.
- **The exterior operator** [`LinearMap.exteriorStar`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/ExteriorStar.html#LinearMap.exteriorStar) — the canonical map characterised by the wedge-pairing identity. It has an explicit [orthogonal-basis formula](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/ExteriorPower/ExteriorStar.html#LinearMap.IsOrthoᵢ.smul_exteriorStar_exteriorPower), Ichino–Prasanna's table with shuffle signs. Because its square is now known, it can serve as right multiplication by `j` in §1.6.
- **Nonzero Hermitian forms force an involution** — [`LinearMap.IsSymm.involutive_of_ne_zero`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/SesquilinearForm/Basic.html#LinearMap.IsSymm.involutive_of_ne_zero). This lets the square of the operator hold over a domain for every σ, as §1.4 asks.

### Roadmap coverage

Layer 1 is partial. §§1.3–1.4 are done, in more generality than asked. §1.1 is done except for identifying a nonzero Hermitian volume's class in `F^×/N(E^×)` with the discriminant class. §1.2 (the unitary similitude groups and the determinant norm identity) and §1.5 (the skew-pairing identities) are missing. So are §1.6 (the quaternionic exterior space), §1.7 (the exceptional isogeny and its point-level similitude identity) and §1.8 (the projective isomorphism). Layer 0 (the realizations and the correspondence target) and Layers 2–10 (block restrictions through rational descent) are unassessed. Nothing for them appears in the supplied material.

## The frontier

- **The skew-pairing identities (§1.5)** — with `b = i·h₂` for a trace-zero `i`, prove `b(Lx, y) = b(Ly, x)` and `σ(b(Lx, Ly)) = −J·b(x, y)`. Its one prerequisite, the square of the operator, is now in place.
- **The quaternionic exterior space (§1.6)** — make the second exterior power a free right module of rank three over the symbol algebra with `j² = vol`, carrying a nondegenerate skew-Hermitian form. This needs §1.5 and the existing quaternion rescaling isomorphisms.
- **The similitude identity (§1.7, point level)** — prove `L ∘ ⋀²g = (ν²/det g)·(⋀²g ∘ L)` for a similitude `g`. The lemmas on precomposing the form with an endomorphism, including the determinant scaling of the volume, are now available; the identity itself is not.
- **The similitude groups and the exceptional maps (§§1.2, 1.7–1.8)** — the group functors, the determinant norm identity, the isogeny with kernel `Res_{E/F}μ₂` and the projective isomorphism. These need ReductiveGroups Layers 3 and 6 and RepresentationTheory/SpinRepresentations Layer 6.
- **The discriminant class (§1.1)** — identify the class of a nonzero Hermitian volume in `F^×/N(E^×)` with the discriminant of the form.
