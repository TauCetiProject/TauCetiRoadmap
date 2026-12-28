<!--tauceti-status:v1 {"roadmap":"MetaplecticAutomorphicFormsPartII","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267","ts":"2026-12-25T09:01:30Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"isometry transport of T_{BA} (§1.5), and the §1.2 equivalence of the Schrödinger model with TauCeti.indFDRep","state":"partial"},{"id":"Layer 2","remaining":"generator formulas (§2.3), the Weil–Heisenberg representation (§2.4) and transport along special isomorphisms (§2.5)","state":"partial"},{"id":"Layer 3","remaining":"mixed models, the parabolic fixed space and the corrected Gérardin induction formula (§§3.1–3.3)","state":"partial"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"188806ae24b9b9729c1474f9c61f43d4f912a68d0b2fd19ec7afe97c6fb2a2cb","roadmap":"MetaplecticAutomorphicFormsPartII","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267"}-->
# Status: MetaplecticAutomorphicFormsPartII

This file documents the status of the MetaplecticAutomorphicFormsPartII roadmap up until `faa3720` (2026-12-25T09:01:30Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is done. Layer 1 is done apart from two comparison statements. In Layer 2 the projective Weil action and its normalization to a genuine representation are proved, but the generator formulas, the Weil–Heisenberg representation and transport have not begun. Layer 3 has only isotropic induction for fully ramified characters, and Layer 4 is untouched.

### Named results

- **The normalized finite Weil representation** — over a finite field of characteristic other than two, for a perfect pairing and a nontrivial ψ, [exactly one homomorphism](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Heisenberg/Weil/Normalized.html#LinearMap.existsUnique_isNormalizedWeil) from the symplectic group to the automorphisms of the Schrödinger model has Egorov covariance and satisfies det W(g) = (det W(g)|S⁺)². Through any Egorov lift μ it is [κ·μ with κ = det μ/(det μ|S⁺)²](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Heisenberg/Weil/Normalized.html#LinearMap.IsNormalizedWeil.apply_eq_smul). It refines the [projective Weil action](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Heisenberg/Weil/Projective.html#LinearMap.exists_isProjectiveRep_schroedinger).
- **The finite Stone–von Neumann theorem** — two irreducible representations of the Heisenberg group with the same nontrivial central character are [equivalent](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Heisenberg/StoneVonNeumann.html#LinearMap.BilinForm.IsAlt.heisenberg_nonempty_equiv). They have [dimension d with d² = |V|](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Heisenberg/StoneVonNeumann.html#LinearMap.BilinForm.IsAlt.heisenberg_finrank_sq_eq_card), and the Schrödinger model is [irreducible](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Heisenberg/Schroedinger/Finite.html#LinearMap.isIrreducible_schroedinger), so it is that representation.
- **Uniqueness for fully ramified characters** — when the commutator pairing of θ on J/H is nondegenerate, the irreducible representations on which H acts by θ are [unique up to equivalence](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Character/FullyRamified.html#MonoidHom.IsFullyRamified.nonempty_equiv), with [(dim η)² = [J : H]](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Character/FullyRamified.html#MonoidHom.IsFullyRamified.finrank_sq_eq_index).
- **Isotropic induction for fully ramified characters** — for U with θ trivial on U ∩ H and Q its orthogonal, the invariants E^U are [irreducible under Q](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Character/IsotropicInvariants.html#MonoidHom.IsFullyRamified.isIrreducible_toRepresentation_invariantsSubrepresentation) and [induce back to η](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Character/IsotropicInvariants.html#MonoidHom.IsFullyRamified.nonempty_equiv_ind_invariantsSubrepresentation).
- **The composition law for polarized intertwiners** — for A Lagrangian and B isotropic, the averaging intertwiners satisfy [T_{AB}T_{BA} = |A|·|A ∩ B|·id](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Heisenberg/PolarizedModel.html#LinearMap.BilinForm.IsAlt.heisenbergIntertwiner_comp_heisenbergIntertwiner). So in characteristic zero any two Lagrangian models are [isomorphic through T_{BA}](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Heisenberg/PolarizedModel.html#LinearMap.BilinForm.IsAlt.heisenbergIntertwiner_bijective).

### Notable definitions and infrastructure

- [The half-form Heisenberg group](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Heisenberg/HalfForm.html#LinearMap.BilinForm.Heisenberg) H(V), with the faithful isometry action [`heisenbergAction`](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Heisenberg/HalfForm.html#LinearMap.BilinForm.heisenbergAction). The semidirect products of §§2.4 and 3.3 are to be built from this action.
- [The induced models S_A](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Heisenberg/PolarizedModel.html#LinearMap.BilinForm.heisenbergInducedModel) attached to isotropic subspaces, the setting for the intertwiners and a natural home for the mixed models of §3.1.
- [Linearization of a projective representation by a parity determinant](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ProjectiveRepresentation/DeterminantNormalization.html#TauCeti.IsProjectiveRep.exists_monoidHom_det_eq_sq). It works for any commuting idempotent whose rank r satisfies dim E + 1 = 2r, which makes the normalization argument independent of the Heisenberg setting.

### Roadmap coverage

**Layer 0** is done, including [partial polarizations](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/PartialPolarization.html#LinearMap.BilinForm.IsAlt.exists_isPartialPolarization).

**Layer 1** is partial.
- Proved: §1.1, §§1.3–1.4 and §1.5. §1.5 has the left-average intertwiners, T_{AA} = |A|·id, the composition law and bijectivity.
- Missing from §1.5: the transport of T_{BA} by an isometry.
- Missing from §1.2: the equivalence of the Schrödinger model with `TauCeti.indFDRep`. A covariant-function model, [`inducedSchroedingerEquiv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Heisenberg/Schroedinger/Induced.html#LinearMap.inducedSchroedingerEquiv), exists, but not that comparison.

**Layer 2** is partial. §§2.1–2.2 are proved. The generator formulas (§2.3), the Weil–Heisenberg representation (§2.4) and transport along special isomorphisms (§2.5) are absent.

**Layer 3** is partial. §3.4 is proved, although θ_U is not stated on its own. Mixed models, the parabolic fixed space and the corrected Gérardin formula (§§3.1–3.3) are absent.

**Layer 4** is untouched.

## The frontier

- **Generator formulas (§2.3)**: the formulas W(u(C)) = multiplication by ψ(−zᵀCz/2), W(m(A)) = χ(det A) times the permutation f ↦ f ∘ A⁻¹, and W(J) = κ_J F_ψ. They are now unblocked, since the normalized W exists. The Lagrangian fixed line of §4.1 and the parabolic fixed space of §3.2 both need them.
- **The Weil–Heisenberg representation (§2.4)**: Ω(h, g) = π(h)W(g) on H(V) ⋊ Sp(V). Its inputs, `heisenbergAction`, the Schrödinger operators and the normalized W, are all in place. Transport along equivariant special isomorphisms (§2.5) and tensor compatibility (§4.2) follow it.
- **Mixed models (§3.1)**: S_{ψ,V} realized as induced from H(I^⊥), with the I-invariants identified with S_{ψ,V₀}. Its stated needs are proved. With §§2.3–2.4 it opens §3.2 and the Gérardin formula of §3.3.
- **Closing §1.2**: the equivalence of the Schrödinger model with `TauCeti.indFDRep` of (t, 0, y) ↦ ψ(t), checked on central, translation and modulation elements.
- **Isometry transport of intertwiners (§1.5)**: that an isometry g carries T_{BA} to T_{gB,gA} with no extra factor.
