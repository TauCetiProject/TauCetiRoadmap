<!--tauceti-status:v1 {"roadmap":"GroupActionsOnRiemannSurfaces","to_sha":"065d36b321dbe968ff5cf845f6f55a8cce0ac8b9","ts":"2026-12-17T07:28:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"0.6 quotients of an action with Hurwitz sorting; the Belyi-passport reading of 0.7 via Belyi maps 1.5","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"4.5 Wiman bound, 4.1 invariants, 4.2 dimension, 4.6 finiteness; GenVector form of 4.3 (signature form and 4.4 done)","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"04b254c9bf2df21d8f4d3936564d164cff025db79b35fe60e797e6bcddc4d331","roadmap":"GroupActionsOnRiemannSurfaces","to_sha":"065d36b321dbe968ff5cf845f6f55a8cce0ac8b9"}-->
# Status: GroupActionsOnRiemannSurfaces

This file documents the status of the GroupActionsOnRiemannSurfaces roadmap up until `065d36b` (2026-12-17T07:28:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebra of signatures and generating vectors is done through the triangle dictionary (§§0.1–0.5, §0.7). It lacks quotients of an action (§0.6). Layer 4 has Harvey's criterion and the combinatorial Hurwitz bound, but not the Wiman bound, the invariants, the dimension or finiteness. Nothing geometric (Layers 1–3, 5–8) has begun.

### Named results

- **Hurwitz's bound, combinatorial form** — a group of order n acting with hyperbolic signature σ in rational genus g = 1 + nμ(σ)/2 has n ≤ 84(g − 1), with equality exactly for (0; 2, 3, 7). It rests on the 1/42 minimum of μ. See [`natCast_le_eighty_four_mul_genusOfOrder_sub_one`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Hurwitz.html#TauCeti.Signature.natCast_le_eighty_four_mul_genusOfOrder_sub_one) and [`natCast_eq_eighty_four_mul_genusOfOrder_sub_one_iff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Hurwitz.html#TauCeti.Signature.natCast_eq_eighty_four_mul_genusOfOrder_sub_one_iff).
- **The signatures of large actions** — n > 4(g − 1) holds exactly when μ(σ) < 1/2. Such a signature has quotient genus zero and either three periods with 1/a + 1/b + 1/c > 1/2, or four periods (2, 2, 2, m) with m ≥ 3, or (2, 2, 3, k) with k = 3, 4 or 5. There are infinitely many of them. See [`mu_lt_one_half_iff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Hurwitz.html#TauCeti.Signature.mu_lt_one_half_iff).
- **Harvey's criterion for cyclic groups** — a cyclic group of order n has a generating vector of a given signature exactly when the lcm conditions on the periods hold. The proved version drops the hyperbolicity hypothesis. See [`harvey_iff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Cyclic.html#TauCeti.harvey_iff) and [`nonempty_zmod_iff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Cyclic.html#TauCeti.GenVector.nonempty_zmod_iff).
- **The surface-kernel correspondence** — generating vectors of signature σ are the surjections from the signature group sending each peripheral generator to an element of exactly the prescribed order. The bijection is evaluation on the generators and respects both natural actions. See [`surfaceKernelHom_correspondence`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/SurfaceKernel.html#TauCeti.GenVector.surfaceKernelHom_correspondence).
- **The triangle dictionary** — Γ(0; a, b, c) is the triangle group with the periods reversed, so triangle-signature vectors are generating triples of exact orders with product one. See [`SignatureGroup.triangleEquiv`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Triangle.html#TauCeti.SignatureGroup.triangleEquiv) and [`GenVector.triangleEquiv`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Triangle.html#TauCeti.GenVector.triangleEquiv).

### Notable definitions and infrastructure

- **Signatures** ([`Signature`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Signature.html#TauCeti.Signature)) carry μ, the rational genus and hyperbolicity. They satisfy the Riemann–Hurwitz equation [2g − 2 = nμ(σ)](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Signature.html#TauCeti.Signature.two_mul_genusOfOrder_sub_two), which is what turns every bound on μ into a bound on group order.
- **Generating vectors** ([`GenVector`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Basic.html#TauCeti.GenVector)) form a finite type with the Aut(G)-action and simultaneous conjugation. Their [class up to conjugation](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Basic.html#TauCeti.GenVector.innClass) is what the LMFDB counts.
- **Permutation triples of a vector** ([`toPermutationTriple`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Triangle.html#TauCeti.GenVector.toPermutationTriple), with the converse [`toGenVector`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Triangle.html#TauCeti.PermutationTriple.toGenVector)) connect triangle-signature vectors to the dessins and Belyi-map side of Tau Ceti. A vector's triple is connected exactly when the action is transitive.

### Roadmap coverage

- **Layer 0** is partial. §§0.1–0.5 are done. §0.7 is done except for reading Belyi passports through Belyi maps (§1.5). Quotients of an action with Hurwitz sorting (§0.6) are absent.
- **Layer 4** is partial. Harvey's criterion (§4.4) is done. §4.3 is done in its numerical form, including the large-action classification. The generating-vector restatements `card_le_hurwitz` and `card_eq_hurwitz_iff` are not in the index, and neither is the geometric form through §2.5. The quotient-genus invariants (§4.1), the dimension of the family (§4.2), the Wiman bound (§4.5) and finiteness in a given genus (§4.6) are absent.
- **Layers 1, 2, 3, 5, 6, 7 and 8** are untouched. The index has Riemann-surface infrastructure but no group-action carrier, quotient surface, surface-kernel torsion-freeness, refined passports of generating vectors or braid classes.

## The frontier

- **The Wiman bound, combinatorial form (§4.5).** This is n ≤ 4g + 2 for a cyclic group with a hyperbolic generating vector, with equality only at (0; 2, 2g + 1, 4g + 2). Harvey's criterion supplies the deletion-lcm input. What remains is the case analysis giving μ(σ) ≥ 1/2 − 3/n.
- **Quotients of an action (§0.6).** This means projecting along a surjection and then sorting with Hurwitz moves. Its prerequisite, the [Hurwitz braid action on branch tuples](https://taucetiproject.org/docs/TauCeti/GroupTheory/BranchTuple/Hurwitz/Basic.html#TauCeti.BranchTuple.hurwitzAction), is in the index.
- **Refined passports and braid equivalence (§§3.1, 3.3).** Both are purely combinatorial. Their prerequisites (§§0.2–0.3, §0.7 and the Hurwitz braid action) are now all in place.
- **Hurwitz for generating vectors (§4.3).** What remains is the one-step restatement of the signature-level bound and its equality case for `GenVector`.
- **Surface kernels and the Layer 1 carriers (§2.2, §1.1).** These are torsion-freeness of surface kernels, and the automorphism group of a compact Riemann surface with its finiteness in genus ≥ 2. They depend on the Fuchsian-orbifolds roadmap. Finiteness also depends on the modular-forms (10B) and algebraic-curves roadmaps.
