<!--tauceti-status:v1 {"roadmap":"RankOneConverse","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092","ts":"2026-12-05T22:39:59Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"irreducibility of the residual representation after restriction to G_K, and the Heegner normalization","state":"untouched"},{"id":"Layer 1","remaining":"arithmetic rank one at every coefficient place (§1.2), the semilocal image (§1.3), strict and one-sided kernels (§1.4)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"Theorem B","state":"untouched"},{"id":"Layer 4","remaining":"the Bump–Friedberg–Hoffstein twist theorem and Theorems A and A′","state":"untouched"},{"id":"Layer 5","remaining":"Theorem C","state":"untouched"},{"id":"Layer 6","remaining":"Theorem E","state":"untouched"}],"readme_sha":"5119c9c2e57187a504b6ab8c00d8404f1671e24e42ffbebf77821227ec70182f","roadmap":"RankOneConverse","to_sha":"2b41f506460301a641a6ce8dd3942d3624351092"}-->
# Status: RankOneConverse

This file documents the status of the RankOneConverse roadmap up until `2b41f50` (2026-12-05T22:39:59Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has just begun. Only §1.1 is complete: the abstract rank-one localization condition behind hypothesis B(e) of Theorem B. Nothing else has landed: no milestone of Layers 0 and 2–6, the arithmetic parts of Layer 1, or Theorems A, A′, B, C and E.

### Notable definitions and infrastructure

- **The rank-one localization condition**: [`IsRankOneLocalization`](https://taucetiproject.org/docs/TauCeti/RankOneConverse/Localization.html#TauCeti.IsRankOneLocalization) says that a linear map has a finite source of dimension one and is injective. It is stated for an arbitrary linear map so that the Selmer hypothesis of Theorem B can be stated and transported before the arithmetic objects exist. It comes with [the zero-kernel reformulation](https://taucetiproject.org/docs/TauCeti/RankOneConverse/Localization.html#TauCeti.isRankOneLocalization_iff_ker_eq_bot) and [transport along source and target linear equivalences](https://taucetiproject.org/docs/TauCeti/RankOneConverse/Localization.html#TauCeti.isRankOneLocalization_congr). Together these cover the API that §1.1 lists.

### Roadmap coverage

Layer 1 is partial. §1.1 is done. The arithmetic rank-one statement (§1.2), the semilocal image of dimension two (§1.3) and the strict and one-sided kernel comparison (§1.4) remain. Layers 0 and 2–6 are untouched. Layer 0 covers irreducibility after restriction to K and the Heegner normalization. Layer 2 covers the reverse divisibility and augmentation control. Layer 3 is Theorem B. Layer 4 covers the Bump–Friedberg–Hoffstein twist theorem with Theorems A and A′. Layer 5 is Theorem C and Layer 6 is Theorem E. The twist theorem's two branches exist only as `sorry` statements in the roadmap's suggested Lean file.

## The frontier

- **Strict and one-sided kernels (§1.4)**: define the strict and one-sided localization kernels on unrestricted rational cohomology. Then prove that they coincide when the finite image has dimension one, and vanish when the finite Selmer group is also a line. The conjugation argument is pure linear algebra once the §1.3 image dimension is available as a hypothesis, so this is the nearest target.
- **The semilocal image (§1.3)**: show that the image of global cohomology in the two local H¹ spaces at p has dimension 2. This needs Poitou–Tate and the imaginary-quadratic Euler characteristic from ArithmeticGaloisDuality and SelmerIwasawaCohomology.
- **Arithmetic rank one (§1.2)**: from rank d of A_f(K) and finite Sha[p^∞], deduce that the Bloch–Kato Selmer group satisfies the rank-one localization condition at every coefficient place. This depends on the rational Kummer comparison and the eigenlogarithm theorem from GrossZagierAndArithmeticHeights.
- **Irreducibility after restriction (§0.1)**: show that residual irreducibility over G_ℚ, together with ramification at an odd prime that does not split in K, survives restriction to G_K. The argument is elementary, but it needs nontrivial residual unipotent inertia from AutomorphicGaloisRepresentations.
- **Theorem B (Layer 3)**: the hub that Theorems A, C and E all depend on. It is blocked on all of Layer 2 and on the anticyclotomic divisibility from AutomorphicCongruences.
