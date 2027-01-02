<!--tauceti-status:v1 {"roadmap":"GroupActionsOnRiemannSurfaces","to_sha":"70bbc0d8454159067760de92e60a35c90023abea","ts":"2026-12-26T06:26:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"0.6 quotients of an action with Hurwitz sorting; the Belyi-passport reading of 0.7 via Belyi maps 1.5","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"4.1 invariants, 4.2 dimension, 4.6 finiteness; GenVector form of 4.3; geometric forms of 4.3 and 4.5 via 2.5","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"04b254c9bf2df21d8f4d3936564d164cff025db79b35fe60e797e6bcddc4d331","roadmap":"GroupActionsOnRiemannSurfaces","to_sha":"70bbc0d8454159067760de92e60a35c90023abea"}-->
# Status: GroupActionsOnRiemannSurfaces

This file documents the status of the GroupActionsOnRiemannSurfaces roadmap up until `70bbc0d` (2026-12-26T06:26:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebra of signatures and generating vectors is done through the triangle dictionary (§§0.1–0.5, §0.7), but quotients of an action (§0.6) are still missing. Layer 4 has three numerical results: Harvey's criterion, the Hurwitz bound and now the Wiman bound. The invariants, the dimension and finiteness in a given genus are still missing. Nothing geometric (Layers 1–3, 5–8) has begun.

### Named results

- **Wiman's bound, combinatorial form** — a cyclic group of order n with a hyperbolic generating vector of signature σ has n ≤ 4g + 2 for g = 1 + nμ(σ)/2. Equality holds exactly at (0; 2, 2k + 1, 4k + 2), and every cyclic group of order 4g + 2 attains it. See [`wiman`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Wiman.html#TauCeti.wiman), [`wiman_eq_iff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Wiman.html#TauCeti.wiman_eq_iff) and [`nonempty_of_natCard_eq_four_mul_add_two`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Wiman.html#TauCeti.GenVector.nonempty_of_natCard_eq_four_mul_add_two).
- **Hurwitz's bound, combinatorial form** — a group of order n acting with hyperbolic signature σ in rational genus g has n ≤ 84(g − 1), with equality exactly for (0; 2, 3, 7). It rests on the 1/42 minimum of μ. See [`natCast_le_eighty_four_mul_genusOfOrder_sub_one`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Hurwitz.html#TauCeti.Signature.natCast_le_eighty_four_mul_genusOfOrder_sub_one) and [`natCast_eq_eighty_four_mul_genusOfOrder_sub_one_iff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Hurwitz.html#TauCeti.Signature.natCast_eq_eighty_four_mul_genusOfOrder_sub_one_iff).
- **The signatures of large actions** — n > 4(g − 1) holds exactly when μ(σ) < 1/2. These signatures have quotient genus zero and either three periods, or four periods of the form (2, 2, 2, m) or (2, 2, 3, k) with k ≤ 5. There are infinitely many of them. See [`mu_lt_one_half_iff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Hurwitz.html#TauCeti.Signature.mu_lt_one_half_iff).
- **Harvey's criterion for cyclic groups** — a cyclic group of order n has a generating vector of a given signature exactly when the lcm conditions on the periods hold. It is proved without the hyperbolicity hypothesis. See [`harvey_iff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Cyclic.html#TauCeti.harvey_iff) and [`nonempty_zmod_iff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Cyclic.html#TauCeti.GenVector.nonempty_zmod_iff).
- **The surface-kernel correspondence** — generating vectors of signature σ are the surjections from the signature group that send each peripheral generator to an element of exactly the prescribed order. The bijection respects both natural actions. See [`surfaceKernelHom_correspondence`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/SurfaceKernel.html#TauCeti.GenVector.surfaceKernelHom_correspondence).

### Notable definitions and infrastructure

- **Signatures** ([`Signature`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Signature.html#TauCeti.Signature)) carry μ, the rational genus and hyperbolicity. They satisfy the Riemann–Hurwitz equation [2g − 2 = nμ(σ)](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Signature.html#TauCeti.Signature.two_mul_genusOfOrder_sub_two), which turns every bound on μ into a bound on group order.
- **Generating vectors** ([`GenVector`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Basic.html#TauCeti.GenVector)) form a finite type carrying the Aut(G)-action and simultaneous conjugation. Their [class up to conjugation](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Basic.html#TauCeti.GenVector.innClass) is what the LMFDB counts.
- **The triangle dictionary** ([`SignatureGroup.triangleEquiv`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Triangle.html#TauCeti.SignatureGroup.triangleEquiv), with [`toPermutationTriple`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Triangle.html#TauCeti.GenVector.toPermutationTriple)) identifies Γ(0; a, b, c) with the triangle group with its periods reversed. It connects triangle-signature vectors to the dessins and Belyi-map side of Tau Ceti.

### Roadmap coverage

- **Layer 0** is partial. §§0.1–0.5 are done. §0.7 is done except for reading Belyi passports through Belyi maps (§1.5). Quotients of an action with Hurwitz sorting (§0.6) are not in the index.
- **Layer 4** is partial. Harvey's criterion (§4.4) is done. Wiman (§4.5) and Hurwitz (§4.3) are done in numerical form, including the large-action classification. Wiman is already stated for generating vectors, but the index has no `GenVector` restatement of Hurwitz (`card_le_hurwitz`, `card_eq_hurwitz_iff`). Neither bound has its geometric form through §2.5, and the consequence m_j ≤ 4g + 2 is absent. The quotient-genus invariants (§4.1), the dimension of the family (§4.2) and finiteness in a given genus (§4.6) are absent.
- **Layers 1, 2, 3, 5, 6, 7 and 8** are untouched. The index has no group-action carrier on a Riemann surface, quotient surface, surface-kernel torsion-freeness, refined passports of generating vectors or braid classes.

## The frontier

- **Hurwitz for generating vectors (§4.3).** What remains is a one-step restatement of the signature-level bound and its equality case for `GenVector`.
- **Quotients of an action (§0.6).** This is projection along a surjection followed by sorting with Hurwitz moves. Its prerequisite, the [Hurwitz braid action on branch tuples](https://taucetiproject.org/docs/TauCeti/GroupTheory/BranchTuple/Hurwitz/Basic.html#TauCeti.BranchTuple.hurwitzAction), is in the index.
- **Refined passports and braid equivalence (§§3.1, 3.3).** Both are purely combinatorial, and all their prerequisites (§§0.2–0.3, §0.7 and the braid action) are in place.
- **Finiteness in a given genus (§4.6).** Both numerical bounds it needs are now in place. What remains is the period bound m_j ≤ 4g + 2 drawn from Wiman, the bounds h ≤ g and on r, and the finiteness count. The genus-two and genus-three classifications are a further step.
- **Surface kernels and the Layer 1 carriers (§2.2, §1.1).** These are torsion-freeness of surface kernels, and the automorphism group of a compact Riemann surface with its finiteness in genus ≥ 2. They depend on the Fuchsian-orbifolds roadmap.
