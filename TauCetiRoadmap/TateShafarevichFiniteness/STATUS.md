<!--tauceti-status:v1 {"roadmap":"TateShafarevichFiniteness","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"restriction to finite extensions (1.1), products (1.3), finiteness iff finite exponent (1.4); forward half of 1.2 needs finite Ш[n]","state":"partial"},{"id":"Layer 2","remaining":"the five predicates, their equivalence, geometric simplicity (2.3) and principally polarised models (2.4)","state":"untouched"},{"id":"Layer 3","remaining":"elliptic comparison (3.1), abelian Selmer change of level and p^∞ descent (3.3–3.5), conditional 3.2","state":"untouched"}],"readme_sha":"4a44ea9db2896057c8e68b841da1467722b044322c83736f24d021ee7007b605","roadmap":"TateShafarevichFiniteness","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: TateShafarevichFiniteness

This file documents the status of the TateShafarevichFiniteness roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The isogeny section of Layer 1 is in place: Tate–Shafarevich groups of abelian varieties push forward along homomorphisms, additively, and an isogeny carries a bound on periods from its target back to its source. The rest of Layer 1 (restriction, products, finiteness against finite exponent) is open, and Layers 2 and 3, the reduction and the descent at prime powers, have not begun.

### Named results

- **Period bounds descend along isogenies.** If φ : A → B is an isogeny of abelian varieties over a number field and Ш(B/K) has finite exponent, so does Ш(A/K). More precisely, if ψ ∘ φ = [n] and e kills Ш(B/K), then n·e kills Ш(A/K) ([`IsIsogeny.exponentExists_sha`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Sha.html#TauCeti.AlgebraicGeometry.AbelianVariety.IsIsogeny.exponentExists_sha), [`nsmul_sha_eq_zero_of_comp_eq_mulBy`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Sha.html#TauCeti.AlgebraicGeometry.AbelianVariety.nsmul_sha_eq_zero_of_comp_eq_mulBy)).
- **The kernel bound for push-forward.** If ψ ∘ φ = [n], the kernel of φ_* on Ш(A/K) lies in Ш(A/K)[n], and for an isogeny it is killed by the degree of φ ([`ker_shaMap_le_torsionBy`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Sha.html#TauCeti.AlgebraicGeometry.AbelianVariety.ker_shaMap_le_torsionBy), [`ker_shaMap_le_torsionBy_deg`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Sha.html#TauCeti.AlgebraicGeometry.AbelianVariety.ker_shaMap_le_torsionBy_deg)).
- **Multiplication by n acts as n on Ш.** The endomorphism [n] induces multiplication by n on Ш(A/K) ([`shaMap_mulBy`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Sha.html#TauCeti.AlgebraicGeometry.AbelianVariety.shaMap_mulBy)). With the additivity of the push-forward ([`shaMap_mul`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Sha.html#TauCeti.AlgebraicGeometry.AbelianVariety.shaMap_mul)), this is what drives the kernel bound.

### Notable definitions and infrastructure

- **The Tate–Shafarevich group of an abelian variety**, [`sha`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Sha.html#TauCeti.AlgebraicGeometry.AbelianVariety.sha): the classes in H¹(K, A(Kˢ)) that vanish at every place. It is identified with Mathlib's Tate–Shafarevich group of the Galois module of points, which is the carrier the roadmap's conventions prescribe.
- **The push-forward on Ш**, [`shaMap`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Sha.html#TauCeti.AlgebraicGeometry.AbelianVariety.shaMap). It is defined for every homomorphism, not only for isogenies, so the projections and inclusions that products need (1.3) are already covered.
- **The map of Tate–Shafarevich groups of a morphism of representations**, [`tateShafarevichMap`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/TateShafarevich.html#TauCeti.ContinuousCohomology.tateShafarevichMap). This is the general continuous-cohomology version, functorial and additive, which the abelian-variety statements specialise.

### Roadmap coverage

Layer 1 is partial. Section 1.2 is done apart from two points: the forward statement that an infinite Ш(A/K) forces Ш(B/K) to be infinite, and the identification of φ_* with the map in the descent sequence of φ. For 1.1, restriction to finite extensions, the tree has the cohomological ingredient ([`index_nsmul_eq_zero_of_res_eq_zero`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/Annihilation.html#TauCeti.ContinuousCohomology.index_nsmul_eq_zero_of_res_eq_zero)) and maps of points along towers of fields, but no restriction map on Ш. Section 1.3 (products) and 1.4 (`finite_sha_iff_exponentExists`) have nothing in the tree. Layer 2 is untouched: none of the predicates `ShaFiniteness` through `NoPersistentInfiniteSha`, no `shaFiniteness_tfae`, and no geometric simplicity. Simplicity itself, including the dimension-one case, does exist. Layer 3 is untouched: neither the elliptic comparison `weierstrass_sha_tfae` nor the abelian p^∞ Selmer group `pSelmer` appears.

## The frontier

- **Finiteness of Ш[n] for abelian varieties, then 1.4.** The equivalence of finiteness with finite exponent, and the forward half of 1.2, both need Ш(A/K)[n] to be finite. The tree proves this only for elliptic curves ([`WeierstrassCurve.finite_torsionBy_sha`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/GaloisCohomology/Selmer/NumberField.html#WeierstrassCurve.finite_torsionBy_sha)). The abelian version is supplied by SelmerIwasawaCohomology §2.12a.
- **Products (1.3).** Show that Ш(A × B/K) ≅ Ш(A/K) × Ш(B/K) through the projections and inclusions, using the existing push-forward. There is no external blocker.
- **Restriction to a finite extension (1.1).** Construct the restriction map on Ш along a base change and show that its kernel is killed by [K : k], by combining the index-annihilation theorem above with the open-subgroup results on absolute Galois groups.
- **The predicates and the easy implications of 2.1.** Once 1.4 is in place, state (i)–(v) and prove (i) ⇔ (ii) ⇒ (iii) ⇒ (iv) and (i) ⇒ (v). The definition of geometric simplicity (SatoTateGroups §8.3) is a prerequisite for (iii)–(v).
- **The full reduction (2.2) and Layer 3.** These wait on 2.3 and 2.4: the splitting into geometrically simple factors over the endomorphism field, and symmetric principal polarisations after a finite extension. The abelian p^∞ descent of 3.3–3.5 also needs Selmer groups and Kummer maps for abelian varieties.
