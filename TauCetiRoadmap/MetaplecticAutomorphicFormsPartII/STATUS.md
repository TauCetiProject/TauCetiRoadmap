<!--tauceti-status:v1 {"roadmap":"MetaplecticAutomorphicFormsPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"the Schrödinger model and its character (§1.2), and the intertwiners between polarized models (§1.5)","state":"partial"},{"id":"Layer 2","remaining":"everything but the even-part projector: projective Weil action, normalized W, generator formulas, Weil–Heisenberg representation","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"}],"readme_sha":"78fb6c8d019907dd054e48349d38a99b2b2712a7ef5c158c81f32cf6cff67809","roadmap":"MetaplecticAutomorphicFormsPartII","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: MetaplecticAutomorphicFormsPartII

This file documents the status of the MetaplecticAutomorphicFormsPartII roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0, the symplectic coordinates, is done in every characteristic. Layer 1 has both uniqueness theorems, finite Stone–von Neumann and the fully ramified theorem, but not the Schrödinger model or the intertwiners between polarized models. Layer 2 has only the even-part projector; Layers 3 and 4 have not begun.

### Named results

- **The finite Stone–von Neumann theorem** — for an alternating form over a field with 2 ≠ 0 and a nontrivial ψ, two irreducible representations of the Heisenberg group on which each (t, 0) acts by ψ(t) are [equivalent](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Heisenberg/StoneVonNeumann.html#LinearMap.BilinForm.IsAlt.heisenberg_nonempty_equiv); over an algebraically closed field of characteristic zero their dimension d satisfies [d² = |V|](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Heisenberg/StoneVonNeumann.html#LinearMap.BilinForm.IsAlt.heisenberg_finrank_sq_eq_card), and the [character vanishes off the centre](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Heisenberg/StoneVonNeumann.html#LinearMap.BilinForm.IsAlt.heisenberg_character_eq_zero). These are the three conclusions of the roadmap's `finite_stoneVonNeumann`, proved as separate theorems.
- **Uniqueness for fully ramified characters** — if θ is a character of a subgroup H ≤ J containing all commutators and its commutator pairing on J/H is nondegenerate, the irreducible representations on which H acts by θ are [unique up to equivalence](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Character/FullyRamified.html#MonoidHom.IsFullyRamified.nonempty_equiv), have [(dim η)² = [J : H]](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Character/FullyRamified.html#MonoidHom.IsFullyRamified.finrank_sq_eq_index), and have characters [vanishing off H](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Character/FullyRamified.html#MonoidHom.IsFullyRamified.character_eq_zero_of_notMem). Existence, for any invariant character of a normal subgroup, is [proved separately](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/LinearCharacter/NormalSubgroup.html#Representation.exists_subrepresentation_isIrreducible_forall_apply_eq_smul).
- **Existence of partial polarizations** — in a finite-dimensional nondegenerate alternating space over any field, every isotropic subspace I is the first summand of a decomposition V = I ⊕ V₀ ⊕ I′ adapted to the form ([`exists_isPartialPolarization`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/PartialPolarization.html#LinearMap.BilinForm.IsAlt.exists_isPartialPolarization)).
- **Classification of symplectic spaces by dimension** — a nondegenerate alternating space of dimension 2 dim X is [isometric to the standard form on X × X*](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/PolarizationForm.html#LinearMap.BilinForm.IsAlt.nonempty_isometryEquiv_polarizationForm).
- **Lagrangian complements** — every Lagrangian has a [Lagrangian complement](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Lagrangian/Complement.html#LinearMap.BilinForm.IsAlt.exists_lagrangianComplement), including in characteristic two.

### Notable definitions and infrastructure

- [The half-form Heisenberg group](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Heisenberg/HalfForm.html#LinearMap.BilinForm.Heisenberg) H(V) of a bilinear form, with the [faithful action](https://taucetiproject.org/docs/TauCeti/GroupTheory/SpecificGroups/Heisenberg/HalfForm.html#LinearMap.BilinForm.heisenbergAction) of the isometry group fixing the centre: the group every later layer represents, and the action the Weil representation will linearize.
- [Partial polarizations](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/PartialPolarization.html#LinearMap.BilinForm.IsPartialPolarization), with adapted isometric coordinates and the middle summand identified with I^⊥/I: the reduction from V to the smaller space that the mixed models of Layer 3 are built on.
- [The standard polarized form](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/PolarizationForm.html#TauCeti.polarizationForm) on X × X*, with its Levi elements and lower shears as isometries: the coordinates in which the Schrödinger model and the Weil generator formulas are written.

### Roadmap coverage

Layer 0 is done: §0.1 (adapted coordinates, dimension count, the quotient I^⊥/I, transport by isometries) and §0.2 (the standard polarized space, its Lagrangians and isometries, the classification). Layer 1 is partial: §1.1 and the uniqueness theorems of §§1.3–1.4 are proved; the Schrödinger model (§1.2), its explicit character and irreducibility, and the intertwiners T_{BA} (§1.5) are missing. Layer 2 is partial only through the even-part projector of §2.2; the projective Weil action, the normalization, the generator formulas and the Weil–Heisenberg representation are untouched. Layers 3 and 4 are untouched.

## The frontier

- **Isotropic invariants for fully ramified characters (§3.4)** — needs only §1.4, now proved: show that the U-invariants of η are an irreducible representation of Q with (dim E^U)² · |HU| = |Q|, and that inducing them back gives η.
- **The Schrödinger model (§1.2)** — define the operators π(t, x, y) on X → ℂ, prove they compose by the Heisenberg law, and identify the model with the induced representation; with the Stone–von Neumann theorem this gives the explicit irreducible model.
- **Intertwiners between polarized models (§1.5)** — the averaging operators T_{BA} and the law T_{AB}T_{BA} = |A| · |A ∩ B| · id.
- **The projective Weil action and its normalization (§§2.1–2.2)** — Egorov-covariant μ(g) and the unique normalized W with the parity-determinant identity; blocked on §1.2, while the uniqueness input and the even-part projector are in place.
- **Mixed models (§3.1)** — the coordinates of Layer 0 are ready; the model itself also needs §1.2.
