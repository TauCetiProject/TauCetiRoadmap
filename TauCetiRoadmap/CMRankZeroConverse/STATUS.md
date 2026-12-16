<!--tauceti-status:v1 {"roadmap":"CMRankZeroConverse","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f","ts":"2026-12-13T02:42:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.1 p-converse proposition and finiteness of the central order over ℚ; §0.3 realization dictionary; §0.4 central specialization prime","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"}],"readme_sha":"7fa135748af0c627631d14d8286e033156e4b636b27d1d4d0ede8b12ff510eda","roadmap":"CMRankZeroConverse","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f"}-->
# Status: CMRankZeroConverse

This file documents the status of the CMRankZeroConverse roadmap up until `7b8485a` (2026-12-13T02:42:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only Layer 0, the shared conventions, has begun, and it is about half done. The central sign and the rational eigenprojection of §0.2 are complete in abstract form, and the elliptic L-nonvanishing predicate of §0.1 now exists with most of its API. The p-converse proposition, the realization dictionary and the central specialization prime are still open. Nothing has landed for the newform converse (Layers 1–3), the elliptic converse (Layer 4) or the twist-nonvanishing applications (Layers 5–6).

### Notable definitions and infrastructure

- **Nonvanishing of an elliptic L-function at s = 1** — [`WeierstrassCurve.LNonvanishingAtOne`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/LFunction/Nonvanishing.html#WeierstrassCurve.LNonvanishingAtOne) says that some entire function agrees with the L-series on Re s > 3/2 and is nonzero at 1. This is the endpoint of every headline theorem. Every entire continuation is then nonzero at 1, and the predicate is equivalent to [order of vanishing zero](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/LFunction/Nonvanishing.html#WeierstrassCurve.lNonvanishingAtOne_iff_analyticOrderAt_eq_zero) for any such continuation. It does not depend on the Weierstrass model and is [preserved by isogeny](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EllipticCurve/LFunction/Isogeny.html#TauCeti.Isogeny.lNonvanishingAtOne_iff).
- **The central sign** — [`TauCeti.centralSign`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CentralSign.html#TauCeti.centralSign) assigns (−1)^(k/2−1) to a weight k. This picks out the complex-conjugation eigenline on which the specialized Kato class lives. It has everything §0.2 asks of it, including the relation [ε·(−1)^(k/2) = −1](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CentralSign.html#TauCeti.centralSign_mul_neg_one_pow) for k ≥ 2.
- **The eigenprojection of an involution** — [`Module.End.eigenProjOfInvolutive`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Eigenspace/Involution.html#Module.End.eigenProjOfInvolutive) is ½(1 + μg). It lands in the μ-eigenspace and fixes it, and it kills the opposite eigenspace. Together with the opposite projection it [sums to the identity](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Eigenspace/Involution.html#Module.End.eigenProjOfInvolutive_add_eigenProjOfInvolutive_neg). It is stated for an abstract module endomorphism, not yet on the realization M_f.

### Roadmap coverage

Layer 0 is partial. §0.2 is done, except that the projection is not yet instantiated on the cohomological realization. Most of §0.1's L-nonvanishing API is done. The tree index has no p-converse proposition and no proof that the continuation over ℚ is not identically zero, which would make the central order finite. It also has no λ-adic realization dictionary for newforms (§0.3) and no central specialization prime on the Iwasawa algebra (§0.4). Layers 1–6 are untouched: searches of the tree index find no Kato zeta classes, Bloch–Kato Selmer spaces, congruent-number or cube-sum twists, or descent statements. According to the roadmap's `Suggested.lean`, the Kato basis theorem and the newform and elliptic converses (§§2.3, 3.2–3.3, 4.2, 4.5) cannot yet be stated against the pinned APIs. Only the analytic headlines of Layers 4–6 have target signatures there.

## The frontier

- **The p-converse proposition (§0.1).** Define "Selmer corank r implies analytic rank r" and its transport lemmas, and its r = 0 equivalence with L-nonvanishing. Over ℚ, prove that the continuation is not identically zero, from absolute convergence and first coefficient one, so that the central order is finite. This needs the classical p∞ Selmer corank from SelmerIwasawaCohomology.
- **The central specialization prime (§0.4).** Define the evaluation σ_c ↦ c^(−h) on Λ[1/p]. Show its kernel is maximal of height one with residue field E and a DVR localization, keeping Δ at p = 2. The route goes through PadicMeasuresIwasawaAlgebras §§4.3, 4.6.
- **The realization dictionary and the projection on it (§§0.2–0.3).** Instantiate the eigenprojection on the involutive realization M_f and fix W = M_f(h) and W′. This waits on the λ-adic newform realizations of AutomorphicGaloisRepresentations.
- **The global central line (Layer 1).** The goals are H⁰ vanishing, then Selmer-zero ⇒ H²_global = 0 by rational Poitou–Tate, then dim H¹_global(W) = 1. This is blocked on ArithmeticGaloisDuality's Tate-dual sequences.
- **The headline converses (Layers 2–4).** These need Kato's zeta morphism and reciprocity law from KatoEulerSystems. In the CM case they also need the main-conjecture equality from ModularIwasawaMainConjecturesPartII.
