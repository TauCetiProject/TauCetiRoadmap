<!--tauceti-status:v1 {"roadmap":"CMRankZeroConverse","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.1 converse and L-nonvanishing propositions, the rest of the §0.2 projection API, the §0.3 realization dictionary, the §0.4 central specialization prime","state":"partial"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"}],"readme_sha":"7e69fea9c3e33ae0e861d1844891bce8613d3e4984493b344503da2ee7a4c499","roadmap":"CMRankZeroConverse","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: CMRankZeroConverse

This file documents the status of the CMRankZeroConverse roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The only established work is the central sign of §0.2 and one eigenprojection identity. The rest of Layer 0 is open. Neither the newform converses (Layers 1–3), the elliptic converse (Layer 4), nor the twist-nonvanishing applications (Layers 5–6) have any landed work in the evidence available here. That evidence covers only the most recent work, so the state of Layers 1–6 is not established by this report.

### Notable definitions and infrastructure

- **The central sign** — [`TauCeti.centralSign`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CentralSign.html#TauCeti.centralSign) assigns (−1)^(k/2−1) to a weight k, using truncated division and subtraction. This is the sign of the conjugation eigenline that the specialized Kato class depends on. Its API covers everything §0.2 asks of the sign: it squares to one for every k, its values are 1 in weight two and −1 in weight four, and for k ≥ 2 it is periodic under k ↦ k+4. It also satisfies [ε·(−1)^(k/2) = −1](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/CentralSign.html#TauCeti.centralSign_mul_neg_one_pow) for k ≥ 2, the relation used at weights two and four throughout the roadmap's checks.
- **The eigenline of an involutive projection** — [`Module.End.apply_eigenProjOfInvolutive`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Eigenspace/Involution.html#Module.End.apply_eigenProjOfInvolutive) shows that an involution g acts by μ on ½(y + μ g y). This is the key property c(P_ε v) = ε P_ε v of the rational projection. It is stated for an abstract module endomorphism, not yet on the realization M_f.

### Roadmap coverage

Layer 0 is partial. The sign part of §0.2 is done. The rational projection has only the eigenline identity above. Nothing has landed for §0.1, the rank-r p-converse proposition and the elliptic L-nonvanishing predicate, or for §0.3, the realization dictionary. The central specialization prime of §0.4 is also open. Layers 1–6 are unassessed: no work for them appears in this window. Also, according to the roadmap's `Suggested.lean`, the Kato basis theorem and the newform and elliptic converses (§§2.3, 3.2–3.3, 4.2, 4.5) cannot yet be stated against the pinned APIs. Only the analytic headlines of Layers 4–6 have target signatures there.

## The frontier

- **Finish the rational projection (§0.2).** What remains: P_ε fixes the ε-eigenspace, the complementary projection vanishes there, and the two sum to the identity, all over characteristic-zero coefficients. After that, the projection needs to be instantiated on the supplied involutive realization from AutomorphicGaloisRepresentations §1.5.
- **The L-nonvanishing and p-converse propositions (§0.1).** `ellipticLNonvanishingAtOne` is already written out in `Suggested.lean`. Its API needs proofs: uniqueness of the value at one by the identity theorem, equivalence with analytic rank zero over ℚ, and invariance under isomorphism. The rank-r p-converse proposition and its transport lemmas also need to be built. The route uses the entire continuation from EllipticCurveModularity §R29.6.
- **The central specialization prime (§0.4).** This needs the evaluation ev_h, with σ_c ↦ c^(−h), on Λ[1/p]. Its kernel must be shown to be a height-one maximal ideal with residue field E and a DVR localization, keeping the finite part Δ at p = 2. The route goes through regularity and character idempotents from PadicMeasuresIwasawaAlgebras §§4.3, 4.6.
- **The global central line (Layer 1).** The goals are H⁰ vanishing, Selmer-zero ⇒ H²_global = 0 by two applications of rational Poitou–Tate, and dim H¹_global(W) = 1. Blockers are ArithmeticGaloisDuality's Tate-dual sequences and gap:kato-rational-duality.
- **The headline converses (Layers 2–4).** These cannot be stated yet. They need modular Galois realizations, the Bloch–Kato and classical p∞ Selmer carriers, and Kato's zeta morphism with its Iwasawa complex. The CM case also needs the main-conjecture equality from ModularIwasawaMainConjecturesPartII.
