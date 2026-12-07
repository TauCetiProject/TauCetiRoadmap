<!--tauceti-status:v1 {"roadmap":"CountingBundlesAndHallAlgebrasOfCurves","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"universal coefficient ring K_g with Adams operations, native absolute indecomposable count, normalized and differential residues","state":"untouched"},{"id":"Layer 1","remaining":"coherent Krull–Schmidt, radical quotient, nilpotent/automorphism ratio, neutrality, Galois orbits, slope bound, count normalizations (§§1.2–1.3, 1.5–1.10)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"},{"id":"Layer 11","state":"untouched"}],"readme_sha":"657007da1deceb55400f16a627cf4a25a5fa9e4620a7d122c58bfebc5d40e340","roadmap":"CountingBundlesAndHallAlgebrasOfCurves","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: CountingBundlesAndHallAlgebrasOfCurves

This file documents the status of the CountingBundlesAndHallAlgebrasOfCurves roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap's first headline, the finite-field nilpotent matrix count, is proved. That is one milestone (§1.4) of Layer 1. Nothing else is recorded: the coherent-sheaf part of Layer 1 and Layers 0 and 2–11 have not begun, so neither Schiffmann's counting theorem, the Higgs count nor Mellit's degree independence has any of its curve-side machinery yet.

### Named results

- **The Fine–Herstein count** — over a field with q elements there are exactly q^(n(n−1)) nilpotent n×n matrices, for every n ≥ 0 ([`nilpotent_matrix_count`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Nilpotent/Card.html#TauCeti.nilpotent_matrix_count)). This is the statement the roadmap names as its §1.4 headline. A basis-free form counts the nilpotent endomorphisms of an n-dimensional space ([`natCard_isNilpotent_end`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Nilpotent/Card.html#TauCeti.natCard_isNilpotent_end)).
- **Endomorphisms by Fitting dimension** — over a finite field, the endomorphisms of an n-dimensional space whose generalized kernel has dimension k, multiplied by |GLₖ|, number |GLₙ|·|Nilₖ| ([`natCard_finrank_iSup_ker_pow_mul_natCard_GL`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Nilpotent/Card.html#TauCeti.natCard_finrank_iSup_ker_pow_mul_natCard_GL)). This recursion drives the proof of the count, in place of the Jordan-partition summation the roadmap suggests.

### Notable definitions and infrastructure

- **The Fitting decomposition of a conjugated product.** When an endomorphism is conjugate to a nilpotent map times an invertible one, its [generalized kernel](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/Prod.html#LinearEquiv.apply_mem_iSup_ker_pow_conj_prodMap_iff) and [stable range](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/Prod.html#LinearEquiv.apply_mem_iInf_range_pow_conj_prodMap_iff) are exactly the images of the two factors. This is the linear-algebra version of the unit-or-nilpotent split that §§1.2–1.3 need for coherent endomorphism algebras.
- **Counting isomorphisms.** Two n-dimensional spaces over a finite field have exactly |GLₙ| isomorphisms between them ([`natCard_linearEquiv_eq_natCard_GL`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Card.html#TauCeti.natCard_linearEquiv_eq_natCard_GL)). With the recursion for |GLₙ₊₁| ([`natCard_GL_fin_succ`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Card.html#TauCeti.natCard_GL_fin_succ)), this supplies the automorphism denominators that §1.5 divides by.

### Roadmap coverage

Layer 1 is partial: the matrix count of §1.4 is done, while Krull–Schmidt for coherent sheaves, the radical and semisimple quotient, the nilpotent-to-automorphism ratio, finite-field neutrality, Galois orbits of absolute summands, the large-degree slope bound and the count normalizations (§§1.2–1.3, 1.5–1.10) have not started. Layers 0 and 2–11 are untouched: no universal coefficient ring, residue calculus, native absolute count, nilpotent-pair groupoid, curve Hall algebra, Eisenstein series, shuffle residue, Higgs moduli, purity statement or Mellit-side work is recorded.

## The frontier

- **The nilpotent-to-automorphism ratio (§1.5).** The matrix count and the |GLₙ| facts are in hand. What remains is to push nilpotents and units of an endomorphism algebra to its semisimple quotient and cancel the radical fibre. This needs the radical-quotient description of §1.3 first.
- **Krull–Schmidt and the radical quotient for coherent sheaves (§§1.2–1.3).** This is to be supplied by applying RepresentationTheory/ArtinAlgebras §§0.1, 0.3–0.4, 0.6 to Coh(X), with Hom-finiteness from SchemeAndStackFoundations §2.6. Those supplier results are the blocker.
- **The universal coefficient ring and residues (§§0.1, 0.3).** These are self-contained algebra: R_g, its localization K_g, Adams operations, and the normalized and differential residues with their sign conventions. §0.1 depends on the symplectic Weyl-invariant presentation from ClassicalGroupsPartII.
- **The native absolute count (§0.2).** The degree, the absolute-indecomposability predicate and the skeleton count are stated in the roadmap's target file but are not yet in the library. Its interface needs pullback along field extensions and Harder–Narasimhan compatibility from GlobalShtukasAndFunctionFieldLanglands.
- **Mass Fubini for groupoids (§2.1).** This is the first step of Layer 2 that does not need a curve. It needs the finite groupoid mass from WeilConjectures.
