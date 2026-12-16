<!--tauceti-status:v1 {"roadmap":"GroupActionsOnRiemannSurfaces","to_sha":"b8a530d2d3fb062f4c05a3e895534b31f477cb63","ts":"2026-12-12T23:08:36Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"0.6 quotients of an action with Hurwitz sorting; 0.7 triangle-group and permutation-triple dictionary","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"4.3 Hurwitz bound (inputs proved), 4.5 Wiman bound, 4.1 invariants, 4.2 dimension, 4.6 finiteness; Harvey 4.4 is done","state":"partial"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"0f07b7614b5d20a3590b7f38c36d159c9af3dd991f3ee1b36186981ccba69f92","roadmap":"GroupActionsOnRiemannSurfaces","to_sha":"b8a530d2d3fb062f4c05a3e895534b31f477cb63"}-->
# Status: GroupActionsOnRiemannSurfaces

This file documents the status of the GroupActionsOnRiemannSurfaces roadmap up until `b8a530d` (2026-12-12T23:08:36Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The algebra of signatures and generating vectors is in place through the surface-kernel correspondence (§§0.1–0.5). Harvey's cyclic criterion (§4.4) is also proved. Layer 0 still lacks its quotient construction and triangle dictionary. Layer 4 has only Harvey's criterion. Nothing geometric (Layers 1–3, 5–8) has begun.

### Named results

- **Harvey's criterion for cyclic groups**: a cyclic group of order n has a generating vector of signature (h; m₁, …, m_r) exactly when certain lcm conditions on the periods hold. With M the lcm of the periods, M divides n (and equals n in genus zero), dropping any one period leaves the lcm unchanged, and, if M is even, an even number of periods carry the full power of 2 in M. See [`harvey_iff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Cyclic.html#TauCeti.harvey_iff). A [version without hyperbolicity](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Cyclic.html#TauCeti.GenVector.nonempty_zmod_iff) is also proved.
- **The surface-kernel correspondence**: generating vectors of G with signature σ correspond bijectively to surjections from the signature group onto G that send each peripheral generator to an element of the exact prescribed order. The bijection is evaluation on the generators, and it is equivariant for Aut(G) and for conjugation. See [`surfaceKernelHom_correspondence`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/SurfaceKernel.html#TauCeti.GenVector.surfaceKernelHom_correspondence).
- **The 1/42 minimum of the Riemann–Hurwitz quantity**: every hyperbolic signature has μ(σ) ≥ 1/42, with equality exactly for (0; 2, 3, 7). See [`one_div_forty_two_le_mu`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Signature.html#TauCeti.Signature.one_div_forty_two_le_mu) and [`mu_eq_one_div_forty_two_iff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Signature.html#TauCeti.Signature.mu_eq_one_div_forty_two_iff).
- **The Riemann–Hurwitz equation for a signature**: the rational genus g of an action of a group of order n satisfies 2g − 2 = nμ(σ), and g exceeds 1 exactly when σ is hyperbolic. See [`two_mul_genusOfOrder_sub_two`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Signature.html#TauCeti.Signature.two_mul_genusOfOrder_sub_two).
- **The universal property of the signature group**: homomorphisms Γ(σ) → G correspond to tuples satisfying the surface relation and the power relations. In genus zero, Γ(σ) is a quotient of a free group of rank r − 1. See [`homEquiv`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/PresentedGroup.html#TauCeti.SignatureGroup.homEquiv).

### Notable definitions and infrastructure

- **Signatures** ([`Signature`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Signature.html#TauCeti.Signature)) carry the quantity μ, the rational genus and the hyperbolicity predicate. The README's hyperbolicity cases and the triangle trichotomy as the sign of μ are proved.
- **Generating vectors** ([`GenVector`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Basic.html#TauCeti.GenVector)) are the combinatorial carrier. They form a finite type for finite G, and come with transport along isomorphisms, the Aut(G)-action and simultaneous conjugation. Their [class up to conjugation](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/Basic.html#TauCeti.GenVector.innClass) is what the LMFDB counts.
- **Surface-kernel epimorphisms** ([`SurfaceKernelHom`](https://taucetiproject.org/docs/TauCeti/GroupTheory/GeneratingVector/SurfaceKernel.html#TauCeti.SurfaceKernelHom)) are the form of a generating vector that Layer 2 needs: their kernels are meant to uniformize the surface. They come with the same two actions and with finiteness for finite G.

### Roadmap coverage

- **Layer 0** is partial. Signatures, the carrier, the two actions, the signature group and the surface-kernel correspondence (§§0.1–0.5) are done. Still missing: quotients of an action with Hurwitz sorting (§0.6), and the triangle-group and permutation-triple dictionary (§0.7).
- **Layer 4** is partial. Only Harvey's criterion (§4.4) is done. The combinatorial Hurwitz bound (§4.3), the Wiman bound (§4.5), the quotient-genus invariants (§4.1), the dimension of the family (§4.2) and finiteness in a given genus (§4.6) are absent.
- **Layers 1, 2, 3, 5, 6, 7 and 8** are untouched. The index has no automorphism group or quotient surface of a compact Riemann surface, no existence criterion or torsion-free surface kernels, and no braid or topological classes.

## The frontier

- **The Hurwitz bound, combinatorial form (§4.3).** This is |G| ≤ 84(g − 1) for a generating vector of hyperbolic signature, with equality only at (0; 2, 3, 7). Both inputs are proved: the Riemann–Hurwitz equation and the 1/42 minimum. The geometric form needs Layer 2.
- **The Wiman bound, combinatorial form (§4.5).** This is n ≤ 4g + 2 for a cyclic group of order n with a hyperbolic generating vector, with its equality case. Harvey's criterion supplies the deletion-lcm input. What remains is the case analysis giving μ(σ) ≥ 1/2 − 3/n.
- **Triangle dictionary (§0.7).** This is the isomorphism Γ(0; m₁, m₂, m₃) ≃* `TriangleGroup m₃ m₂ m₁` with the reversed assignment, plus the passage to permutation triples. Both target APIs, triangle groups and permutation triples, exist.
- **Quotients of an action (§0.6).** This is projection along a surjection, followed by sorting with Hurwitz moves. Its prerequisite, the [Hurwitz braid action on branch tuples](https://taucetiproject.org/docs/TauCeti/GroupTheory/BranchTuple/Hurwitz/Basic.html#TauCeti.BranchTuple.hurwitzAction), is now in the index.
- **Surface kernels and the Layer 1 carriers (§2.2, §1.1).** These are torsion-freeness of surface kernels, and the automorphism group of a compact Riemann surface with its finiteness in genus ≥ 2. They depend on the Fuchsian-orbifolds roadmap, and finiteness also depends on the modular-forms (10B) and algebraic-curves (Layer 11) roadmaps.
