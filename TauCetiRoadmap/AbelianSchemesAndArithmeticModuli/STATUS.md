<!--tauceti-status:v1 {"roadmap":"AbelianSchemesAndArithmeticModuli","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer A0","remaining":"the Picard inputs of A0.3, in particular O_S = pi_*O_A universally and the rigidified Picard sheaf","state":"partial"},{"id":"Layer A1","remaining":"A1.2 over any base; the cube theorem of A1.5 (only the multiplication formula given a trivial cube class is proved); A1.3, A1.4, A1.6 to A1.8","state":"partial"},{"id":"Layer A2","remaining":"no milestone complete; only Mumford-class and cube-pairing identities for monoid schemes, with no Picard representability, dual or Poincare bundle","state":"partial"},{"id":"Layer A3","remaining":"A3.1 finite local freeness of kernels and local constancy of rank over a base; A3.2 to A3.13","state":"partial"},{"id":"Layer A4","state":"untouched"},{"id":"Layer A5","remaining":"AbelianLattice, the Appell-Humbert classification, A5.4 parts (2)-(3), A5.5 to A5.7, and the Siegel family itself","state":"partial"},{"id":"Layer A6","remaining":"A6.1 deg [n] and duality; A6.4 division algebra; A6.2, A6.5 to A6.8 and A6.10 onward","state":"partial"}],"readme_sha":"9bdb00216fdcb41d2efe904a635f196410f19d1d7d59a9d021f680a8112a63a2","roadmap":"AbelianSchemesAndArithmeticModuli","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: AbelianSchemesAndArithmeticModuli

This file documents the status of the AbelianSchemesAndArithmeticModuli roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The carrier is in place, and so is the first rigidity milestone (A1.1). Over a field, images of homomorphisms (A6.3) and Milne's two polynomial lemmas (A6.9) are complete, and the degree of a homomorphism (A6.1) is complete except for `deg [n]` and duality. Isogenies over a base, rigidity, the cube theorem and the complex theory are partial. Realizations and deformations (A4) have not begun, and neither has anything that needs a dual abelian scheme.

### Named results

- **Isogenies are torsors under their kernels**: over any base, an isogeny of abelian schemes is an fppf torsor under its scheme-theoretic kernel ([`IsIsogeny.isTorsor_kernel`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianScheme/Isogeny/Torsor.html#TauCeti.AlgebraicGeometry.AbelianScheme.IsIsogeny.isTorsor_kernel)). A homomorphism therefore factors uniquely through it exactly when it kills the kernel ([`IsIsogeny.existsUnique_comp_eq_iff_kernel_ι_comp_eq_zero`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianScheme/Isogeny/Quotient.html#TauCeti.AlgebraicGeometry.AbelianScheme.IsIsogeny.existsUnique_comp_eq_iff_kernel_ι_comp_eq_zero)).
- **The degree of an isogeny**: over a field, the degree equals the rank of the kernel ([`deg_eq_finrank_kernel`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Hom/Degree.html#TauCeti.AlgebraicGeometry.AbelianVariety.deg_eq_finrank_kernel)) and the function-field degree ([`deg_eq_finrank_fieldRange_functionFieldMap`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Hom/Degree.html#TauCeti.AlgebraicGeometry.AbelianVariety.deg_eq_finrank_fieldRange_functionFieldMap)).
- **Surjective homomorphisms of abelian varieties are flat**: this holds over any field, with no equal-dimension hypothesis ([`AbelianVariety.flat_of_surjective`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/FaithfullyFlat.html#TauCeti.AlgebraicGeometry.AbelianVariety.flat_of_surjective)).
- **Images of homomorphisms**: the scheme-theoretic image of a homomorphism is the smallest abelian subvariety that the map factors through, and it commutes with field extension ([`AbelianVariety.existsUnique_image_factor`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Image.html#TauCeti.AlgebraicGeometry.AbelianVariety.existsUnique_image_factor)).
- **Uniformization of commutative complex Lie groups**: a connected commutative complex Lie group is its tangent space modulo the exponential lattice `Λ` ([`mulInvariantExpQuotientKerDiffeomorph`](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/Exponential/CommutativeGroup/ComplexTorus.html#TauCeti.mulInvariantExpQuotientKerDiffeomorph)), and its Tate module is `ℤ_p ⊗ Λ`.

### Notable definitions and infrastructure

- [`AbelianScheme`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianScheme/Basic.html#TauCeti.AlgebraicGeometry.AbelianScheme) is a proper smooth group object over `S` with geometrically connected fibres. Over a field it is equivalent to Tau Ceti's abelian varieties. Every later layer is stated on it.
- The [cube class](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/Cube/Basic.html#TauCeti.AlgebraicGeometry.LineBundleClass.cubeClass) of a line-bundle class on a group scheme measures how far the normalized pairing is from being multiplicative. Its vanishing on abelian schemes is the main missing step of A1.5.
- [`AppellHumbertData`](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/AppellHumbert/Basic.html#TauCeti.AppellHumbertData) packages a form and a semicharacter, together with factors of automorphy and spaces of theta functions. It is the analytic side of A5.3.

### Roadmap coverage

**A0** is done except for the Picard inputs of A0.3.

**A1** has A1.1 complete. A1.2 holds only in special cases. A1.5 has the integer multiplication formula, but only under the hypothesis that the cube class is trivial; the cube theorem itself is not proved. A1.3, A1.4 and A1.6–A1.8 are open.

**A2** has only precursors of A2.3: the normalized [Mumford class](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/GroupScheme/Mumford/Class.html#TauCeti.GroupScheme.mumfordClass) and its pairing identities for monoid schemes. There is no dual abelian scheme.

**A3** is partial at A3.1. The isogeny predicate, the torsor structure and factorization through an isogeny are proved. Over a general base, finite local freeness of the kernel and local constancy of the rank are not. A3.2–A3.13, including quotients by finite subgroups, are open.

**A4** is untouched.

**A5** is partial. A5.2's Riemann-form API and part (1) of A5.4 are in place. A5.3 has its data but not the classification, and A5.8 has the symplectic action but no family.

**A6** has A6.3 and A6.9 done. A6.1 is done over a field, except for `deg [n] = |n|^{2g}`, invariance under duality and the rational extension. A6.4 has only the definition of [simple abelian varieties](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AbelianVariety/Simple.html#TauCeti.AlgebraicGeometry.AbelianVariety.IsSimple) and its basic checks. Everything else in A6 is open.

The README has been revised, and these verdicts have not been re-audited against every milestone.

## The frontier

- **The theorem of the cube (A1.5)**: the multiplication formula already holds once the cube class is trivial. What remains is to prove that the cube class of a zero-rigidified bundle on an abelian scheme vanishes. This needs A0.3, A1.2 and A1.4.
- **Kernels and ranks of isogenies over a base (A3.1)**: the kernel still has to be shown finite locally free, and the rank locally constant and multiplicative. Next comes `[n]` with rank `|n|^{2g}` (A3.2), which also completes A6.1's multiplication formula. A3.2 depends on A2.4.
- **Commutativity and homomorphism rigidity (A1.2)**: this needs `O_S ≅ π_*O_A` universally (A0.3), which is still unproved over a general base.
- **Simple abelian varieties (A6.4)**: what remains is that `End⁰` of a simple variety is a division algebra. This waits on polarizations (A2.5, A2.8) and quotients (A3.3).
- **`AbelianLattice` and Appell–Humbert (A5.1, A5.3)**: the Lie-group uniformization still has to be attached to complex abelian varieties, and line bundles still have to be classified. Both need ComplexComparisonPartII's analytification and GAGA inputs.
