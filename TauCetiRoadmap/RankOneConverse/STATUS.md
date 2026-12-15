<!--tauceti-status:v1 {"roadmap":"RankOneConverse","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93","ts":"2026-12-14T05:33:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"apply the abstract restriction theorem to the residual representation over G_K (needs nontrivial residual unipotent inertia); the Heegner normalization","state":"partial"},{"id":"Layer 1","remaining":"arithmetic rank one (§1.2), the semilocal image (§1.3), and the §1.4 kernel comparison on actual Galois cohomology","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"Theorem B","state":"untouched"},{"id":"Layer 4","remaining":"the Bump–Friedberg–Hoffstein twist theorem and Theorems A and A′","state":"untouched"},{"id":"Layer 5","remaining":"Theorem C","state":"untouched"},{"id":"Layer 6","remaining":"Theorem E","state":"untouched"}],"readme_sha":"5119c9c2e57187a504b6ab8c00d8404f1671e24e42ffbebf77821227ec70182f","roadmap":"RankOneConverse","to_sha":"b38e00ea26b2f42e0e196c69c8d0c17898deef93"}-->
# Status: RankOneConverse

This file documents the status of the RankOneConverse roadmap up until `b38e00e` (2026-12-14T05:33:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the abstract foundations exist. §1.1 is done, and the linear-algebra and group-theory arguments behind §1.4 and §0.1 are proved for abstract linear maps and representations. Nothing arithmetic has landed: no Selmer group or residual representation instance, and nothing from Layers 2–6, including Theorems A, A′, B, C and E.

### Named results

- **Skinner's Lemma 2.3.2, abstract form** — for two localization maps exchanged by a conjugation that swaps their finite subspaces, a one-dimensional finite image forces [the two one-sided kernels to coincide](https://taucetiproject.org/docs/TauCeti/RankOneConverse/StrictKernel.html#LinearMap.ker_eq_ker_of_finrank_map_comap_prod_eq_one) [with the strict kernel](https://taucetiproject.org/docs/TauCeti/RankOneConverse/StrictKernel.html#LinearMap.ker_prod_eq_ker_left_of_finrank_map_comap_prod_eq_one). If the finite Selmer subspace is also a line, [both maps are injective](https://taucetiproject.org/docs/TauCeti/RankOneConverse/StrictKernel.html#LinearMap.injective_and_injective_of_finrank_comap_prod_eq_one).
- **Irreducibility on a normal subgroup through a unipotent element** — [a two-dimensional irreducible representation stays irreducible on a normal subgroup](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Irreducible/UnipotentRestriction.html#Representation.IsIrreducible.comp_subtype_of_isNilpotent_sub_one) if the subgroup contains an invertible power of an element acting by a nontrivial unipotent. This is the argument of Skinner's Lemma 2.8.1, before any Galois input.

### Notable definitions and infrastructure

- **The rank-one localization condition**: [`IsRankOneLocalization`](https://taucetiproject.org/docs/TauCeti/RankOneConverse/Localization.html#TauCeti.IsRankOneLocalization) says a linear map has a one-dimensional finite source and is injective. It abstracts hypothesis B(e) of Theorem B so that the hypothesis can be stated and transported before the Bloch–Kato Selmer group exists. Its zero-kernel form and transport along linear equivalences complete §1.1.
- **The zero-or-two dimension lemma**: [a plane in a product that contains nonzero vectors on both coordinate axes](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Dimension/Prod.html#Submodule.finrank_inf_prod_eq_zero_or_eq_two) meets a product of matching finite subspaces in dimension 0 or 2. This rules out the axis-aligned image in the kernel argument.

### Roadmap coverage

Layer 0 is partial. The group-theoretic core of §0.1 is proved, but its application to the residual representation of f over G_K is missing. That application needs nontrivial residual unipotent inertia at an odd prime not split in K. The Heegner normalization is also missing. Layer 1 is partial. §1.1 is done, and the abstract kernel comparison of §1.4 is done. The arithmetic rank-one statement (§1.2), the two-dimensional semilocal image (§1.3) and the instance of §1.4 on the actual cohomology H¹(G_(K,S),V) all remain. Layers 2–6 are untouched: a search of the current tree finds no anticyclotomic divisibility, no Heegner-point input to this roadmap, no Bump–Friedberg–Hoffstein twist theorem, and none of Theorems A, A′, B, C or E.

## The frontier

- **Irreducibility after restriction (§0.1)**: apply the abstract restriction theorem to the residual representation, with G_K normal of index two in G_ℚ and an inertia element at the nonsplit prime q. The only real input is the residual carrier and its nontrivial unipotent inertia, from AutomorphicGaloisRepresentations.
- **The semilocal image (§1.3)**: prove that global cohomology has a two-dimensional image in the product of the local H¹ spaces at the two primes above p. This needs Poitou–Tate and the imaginary-quadratic Euler characteristic from ArithmeticGaloisDuality and SelmerIwasawaCohomology.
- **Strict and one-sided kernels on actual cohomology (§1.4)**: define the kernels on H¹(G_(K,S),V) and feed them, with complex conjugation and §1.3, into the abstract lemma that is already proved.
- **Arithmetic rank one (§1.2)**: deduce the rank-one localization condition at every coefficient place from rank d and finite Sha[p^∞]. This depends on the rational Kummer comparison and the eigenlogarithm theorem from GrossZagierAndArithmeticHeights.
- **Theorem B (Layer 3)**: the hub for Theorems A, C and E. It is blocked on all of Layer 2 and on the anticyclotomic divisibility from AutomorphicCongruences.
