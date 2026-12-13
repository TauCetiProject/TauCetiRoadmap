<!--tauceti-status:v1 {"roadmap":"MetaplecticAutomorphicFormsPartII","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83","ts":"2026-12-09T12:27:14Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"the intertwiners T_{BA} of §1.5, and the §1.2 identification of the Schrödinger model with indFDRep on the §1.1 group H(V)","state":"partial"},{"id":"Layer 2","remaining":"everything but the even-part projector: projective Weil action, normalized W, generator formulas, Weil–Heisenberg representation","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"188806ae24b9b9729c1474f9c61f43d4f912a68d0b2fd19ec7afe97c6fb2a2cb","roadmap":"MetaplecticAutomorphicFormsPartII","to_sha":"e84b508324fd0391cea732ce74fb4c3d597edc83"}-->
# Status: MetaplecticAutomorphicFormsPartII

This file documents the status of the MetaplecticAutomorphicFormsPartII roadmap up until `e84b508` (2026-12-09T12:27:14Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0, the symplectic coordinates, is done in every characteristic. Layer 1 now has both uniqueness theorems and the character and irreducibility of the Schrödinger model, but not the intertwiners between polarized models (§1.5). From Layer 2 only the even-part projector has landed, and Layers 3 and 4 have not begun.

### Named results

- **The finite Stone–von Neumann theorem** — for an alternating form over a field with 2 ≠ 0 and a nontrivial ψ, two irreducible representations of the Heisenberg group on which each (t, 0) acts by ψ(t) are [equivalent](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Heisenberg/StoneVonNeumann.html#LinearMap.BilinForm.IsAlt.heisenberg_nonempty_equiv). Over an algebraically closed field of characteristic zero their dimension d satisfies [d² = |V|](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Heisenberg/StoneVonNeumann.html#LinearMap.BilinForm.IsAlt.heisenberg_finrank_sq_eq_card), and their [character vanishes off the centre](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Heisenberg/StoneVonNeumann.html#LinearMap.BilinForm.IsAlt.heisenberg_character_eq_zero).
- **The character and irreducibility of the Schrödinger model** — for a nontrivial ψ the Schrödinger character is [|X|·ψ(t) on the centre and zero elsewhere](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Heisenberg/Schroedinger/Finite.html#LinearMap.character_schroedinger_eq_ite). For a perfect pairing over a finite field with 2 invertible, the model is [irreducible](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Heisenberg/Schroedinger/Finite.html#LinearMap.isIrreducible_schroedinger) over any coefficient field of characteristic zero, and so it is the representation that the uniqueness theorem describes.
- **Uniqueness for fully ramified characters** — let θ be a character of a subgroup H ≤ J that contains all commutators, and suppose its commutator pairing on J/H is nondegenerate. Then the irreducible representations on which H acts by θ are [unique up to equivalence](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Character/FullyRamified.html#MonoidHom.IsFullyRamified.nonempty_equiv), satisfy [(dim η)² = [J : H]](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Character/FullyRamified.html#MonoidHom.IsFullyRamified.finrank_sq_eq_index), and have characters [vanishing off H](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Character/FullyRamified.html#MonoidHom.IsFullyRamified.character_eq_zero_of_notMem). [Existence](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LinearCharacter/NormalSubgroup.html#Representation.exists_subrepresentation_isIrreducible_forall_apply_eq_smul) is proved separately.
- **Existence of partial polarizations** — in a finite-dimensional nondegenerate alternating space over any field, every isotropic subspace I is the first summand of a decomposition V = I ⊕ V₀ ⊕ I′ adapted to the form ([`exists_isPartialPolarization`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/PartialPolarization.html#LinearMap.BilinForm.IsAlt.exists_isPartialPolarization)).
- **Classification of symplectic spaces by dimension** — a nondegenerate alternating space of dimension 2 dim X is [isometric to the standard form on X × X*](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/PolarizationForm.html#LinearMap.BilinForm.IsAlt.nonempty_isometryEquiv_polarizationForm), and every Lagrangian has a [Lagrangian complement](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Lagrangian/Complement.html#LinearMap.BilinForm.IsAlt.exists_lagrangianComplement), including in characteristic two.

### Notable definitions and infrastructure

- [The half-form Heisenberg group](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Heisenberg/HalfForm.html#LinearMap.BilinForm.Heisenberg) H(V) of a bilinear form, together with the [faithful action](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Heisenberg/HalfForm.html#LinearMap.BilinForm.heisenbergAction) of the isometry group fixing the centre. Every later layer represents this group.
- [The Schrödinger representation](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Heisenberg/Schroedinger/Basic.html#LinearMap.schroedinger) of a pairing on X × Y, acting on functions on X by translation and modulation. Tau Ceti built it for general pairings, and the roadmap uses it as its explicit model. It comes with a [covariant-function induced model](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Heisenberg/Schroedinger/Induced.html#LinearMap.inducedSchroedingerEquiv), which is what the intertwiners of §1.5 and the mixed models of §3.1 work with.
- [Partial polarizations](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/PartialPolarization.html#LinearMap.BilinForm.IsPartialPolarization), with the middle summand identified with I^⊥/I. Layer 3 is built on this reduction.

### Roadmap coverage

Layer 0 (§§0.1–0.2) is done. Layer 1 is partial:

- **Proved:** §1.1, the character and irreducibility half of §1.3, the uniqueness theorems of §§1.3–1.4, and the [order of a factor-set extension](https://taucetiproject.org/docs/TauCeti/GroupTheory/GroupExtension/Of/FactorSet.html#TauCeti.FactorSet.Extension.natCard).
- **Present only in another form:** for §1.2, the Schrödinger operators and an induced model exist for a general pairing. The specified equivalence with `TauCeti.indFDRep` has not been established, and neither has an explicit bridge from the Heisenberg group of §1.1 to the group these operators act on.
- **Missing:** the intertwiners T_{BA} of §1.5.

Layer 2 is partial only through the even-part projector of §2.2. Layers 3 and 4 are untouched.

## The frontier

- **Intertwiners between polarized models (§1.5)** — the averaging operators T_{BA} between induced models and the law T_{AB}T_{BA} = |A| · |A ∩ B| · id.
- **Isotropic invariants for fully ramified characters (§3.4)** — show that the U-invariants of η form an irreducible representation of Q with (dim E^U)² · |HU| = |Q|, and that inducing them back gives η. This needs only §1.4, which is proved.
- **Closing §1.2** — the equivalence of the Schrödinger model with `TauCeti.indFDRep` of the character (t, 0, y) ↦ ψ(t), checked on central, translation and modulation elements. It also needs the comparison between the §1.1 group H(V) and the group the Schrödinger operators act on.
- **The projective Weil action and its normalization (§§2.1–2.2)** — the Egorov-covariant μ(g), and the unique normalized W satisfying the parity-determinant identity. The required irreducibility and uniqueness are now proved. What remains is to make Sp(V) act compatibly on the group the Schrödinger model represents, which is the same bridge as in the previous entry.
- **Mixed models (§3.1)** — the Layer 0 coordinates are ready. The mixed model itself waits on the polarized models from §1.5.
