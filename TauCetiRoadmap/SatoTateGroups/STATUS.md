<!--tauceti-status:v1 {"roadmap":"SatoTateGroups","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the orthogonal normal form and characteristic-polynomial conjugacy in O(d) (0.5); Borel instances of 0.1 not established here","state":"partial"},{"id":"Layer 1","remaining":"identity component and component group, finiteness via LieGroups Layer 2, Haar on components, coefficient and trace laws","state":"untouched"},{"id":"Layer 2","remaining":"Hodge circles, the rationality condition, self-duality and the Sato-Tate predicate, first consequences (2.2-2.5)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"Weyl group of USp(2g) and Weyl integration; signed-permutation torus conjugations exist","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"fb4f314c8924eeb78f0334809c757a3e099b748bcc0e8a01249288ccf22cd781","roadmap":"SatoTateGroups","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: SatoTateGroups

This file documents the status of the SatoTateGroups roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0, the ambient groups and the coefficient map, is mostly in place. The symplectic half of torus conjugacy is proved, and the orthogonal half is missing. Layer 2 has its first milestone, the Hodge numbers. The identity component, the axioms proper, moments, Weyl integration, the classifications, the arithmetic layers and equidistribution have not begun.

### Named results

- **Torus conjugacy in USp(2g)**: every unitary symplectic matrix is conjugate, by a unitary symplectic matrix, into the diagonal torus diag(u₁, …, u_g, u₁⁻¹, …, u_g⁻¹). This is the spectral theorem for the compact symplectic group ([`exists_conj_mem_uSpTorus`](https://taucetiproject.org/docs/TauCeti/NumberTheory/SatoTate/Torus.html#TauCeti.SatoTate.exists_conj_mem_uSpTorus)).
- **Conjugacy classes of USp(2g) are determined by characteristic polynomials**: two elements are conjugate in USp(2g) exactly when they have the same det(1 − Tx). This lets class functions on USp(2g) factor through the coefficient vector ([`isConj_USp_iff_charpolyRev_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/SatoTate/Torus.html#TauCeti.SatoTate.isConj_USp_iff_charpolyRev_eq)).
- **Newton's identities over the integers**: for g ∈ U(d), each power sum tr(gᵏ) is an integer polynomial in the coefficients a₁, …, a_d. This is what will make integral coefficient moments imply integral trace moments ([`trace_pow_eq_aeval_coeff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/SatoTate/Coefficients.html#TauCeti.SatoTate.trace_pow_eq_aeval_coeff)).
- **USp(2) is SU(2), Haar measure included**: the identity on matrices is an isomorphism of topological groups that carries Haar measure to Haar measure. This is the transport the degree-2 statements of Layers 4–5 will use ([`map_haarProb_uSpTwoEquivSU2`](https://taucetiproject.org/docs/TauCeti/NumberTheory/SatoTate/Ambient.html#TauCeti.SatoTate.map_haarProb_uSpTwoEquivSU2)).
- **Haar measure on a finite-index subgroup**: for a compact group, normalised Haar measure pulled back to a finite-index compact subgroup is the inverse index times that subgroup's own Haar measure ([`comap_inclusion_haarProb_eq_inv_relIndex_smul`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Compact/Haar.html#TauCeti.comap_inclusion_haarProb_eq_inv_relIndex_smul)).

### Notable definitions and infrastructure

- **The coefficient map**: [`coeff`](https://taucetiproject.org/docs/TauCeti/NumberTheory/SatoTate/Coefficients.html#TauCeti.SatoTate.coeff) gives the coefficients a_i of det(1 − Tg) on U(d). They are continuous class functions, palindromic on USp(d), real on O(d), and satisfy reciprocity on U(d). They are the statistics every later moment and event probability will be computed from.
- **The ambient group of a weight**: [`ambient`](https://taucetiproject.org/docs/TauCeti/NumberTheory/SatoTate/Ambient.html#TauCeti.SatoTate.ambient) is USp(d) in odd weight and O(d) in even weight, both closed subgroups of U(d). O(d) is identified with the real orthogonal group via [`orthogonalGroupEquivOd`](https://taucetiproject.org/docs/TauCeti/NumberTheory/SatoTate/Ambient.html#TauCeti.SatoTate.orthogonalGroupEquivOd).
- **Hodge numbers**: [`HodgeNumbers`](https://taucetiproject.org/docs/TauCeti/NumberTheory/SatoTate/HodgeNumbers.html#TauCeti.SatoTate.HodgeNumbers) carries the weight-one, newform and Artin constructors, with odd weight forcing even degree. These are the data the Hodge-circle axiom will be stated against.

### Roadmap coverage

Layer 0 is partial. Milestones 0.2 (USp), 0.3 (O(d) and the ambient) and 0.4 (the coefficient map with Newton's identities) are proved. From 0.1 the compactness of closed subgroups and the finite-index Haar lemma are in. These records do not establish the Borel-instance bundle that 0.1 asks for. From 0.5 the USp(2g) statements are in, but the orthogonal normal form and conjugacy in O(d) are not. Layer 2 is partial: 2.1 is done, and 2.2–2.5 (Hodge circles, rationality, the Sato–Tate predicate, first consequences) are not started. Layers 1 and 3–10 are untouched. The conjugations that permute and invert torus parameters are a start toward the Weyl group of 4.1, but they are not the milestone itself.

## The frontier

- **The identity component and component group (1.1)**: define G⁰ and G ⧸ G⁰ for closed subgroups of U(d), and prove that the cosets of G⁰ are the connected components. This needs only Mathlib, and Layers 1.4, 2.2 and 3.5 all wait on it.
- **The orthogonal normal form (0.5)**: rotation blocks together with ±1 eigenspaces, and the fact that the characteristic polynomial determines conjugacy in O(d). This closes Layer 0 for even weight.
- **Finiteness of the component group (1.2)**: show that G⁰ is open in G. The roadmap routes this through the closed-subgroup theorem of LieGroups Layer 2, which is the real prerequisite.
- **Hodge circles and the Sato–Tate predicate (2.2–2.4)**: with the Hodge numbers in place, what remains is the Hodge-circle condition, the rationality condition in moment and character form, and self-duality. All of them need G⁰ from 1.1.
- **The Weyl group of USp(2g) (4.1)**: show that the normaliser of the torus modulo the torus is the hyperoctahedral group. The signed-permutation conjugations already exist. The general normaliser statement is expected from LieGroups Layer 6, as is the Weyl integration formula of 4.2.
