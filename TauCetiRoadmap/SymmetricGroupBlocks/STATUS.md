<!--tauceti-status:v1 {"roadmap":"SymmetricGroupBlocks","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"block weight, ordered p-quotients with their inverse and size formula, and residue counts c_λ = c_μ ↔ equal cores","state":"partial"},{"id":"Layer 1","remaining":"coefficient change T ⊗ S^λ_R ≅ S^λ_T, integral Gram matrix and b_t identity (§1.1), then the radical, D^λ, simple labels, decomposition and Cartan matrices (§§1.2-1.5)","state":"partial"},{"id":"Layer 2","remaining":"integral central characters, Nakayama's theorem, Brauer images and defect groups, James's regularization theorem","state":"untouched"}],"readme_sha":"b543e11f8e8faeb532dc5a14827f7369282d532104878b5823f17a066c48ae36","roadmap":"SymmetricGroupBlocks","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: SymmetricGroupBlocks

This file documents the status of the SymmetricGroupBlocks roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The integral standard basis theorem of §1.1 is proved and packaged over every commutative ring. The abacus has begun with a well-defined `p`-core that its runner counts determine. Both Layer 0 and Layer 1 are partial: the modular theory proper, meaning the form radical, `D^λ`, the simple labels and the decomposition matrices, has not begun. Layer 2 is untouched.

### Named results

- **The standard basis theorem** — over every commutative ring, the polytabloids of standard tableaux are a basis of the Specht module `S^μ`. It is free even over the zero ring, and of rank `f^μ` over any nontrivial ring. ([`standardPolytabloidBasis`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Specht/StandardBasis.html#TauCeti.standardPolytabloidBasis), [`finrank_spechtModule`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Specht/StandardBasis.html#TauCeti.finrank_spechtModule))
- **The straightening algorithm** — the unscaled Garnir relations express every polytabloid as an integral combination of standard ones of the same shape. This is the spanning half of the basis theorem. ([`polytabloid_mem_span_polytabloid_standard`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Specht/Straightening.html#TauCeti.YoungTableau.polytabloid_mem_span_polytabloid_standard))
- **Uniqueness of the `p`-core** — removing rim hooks of a fixed size in any order ends at one diagram. ([`existsUnique_core`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Abacus.html#YoungDiagram.existsUnique_core))
- **Cores from runner counts** — two diagrams have the same `p`-core exactly when their abacus runners carry the same numbers of beads. ([`core_eq_iff_card_runnerLevels_eq`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/Abacus.html#YoungDiagram.core_eq_iff_card_runnerLevels_eq))
- **James's dominance lemma over every ring** — if the shape of `t` does not dominate `μ`, the column antisymmetrizer of `t` kills `M^μ`. §1.5 uses this to compare the Murphy cell modules with dual Specht modules. ([`asAlgebraHom_columnAntisymmetrizer_eq_zero_of_not_dominates`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Dominance.html#TauCeti.YoungTableau.asAlgebraHom_columnAntisymmetrizer_eq_zero_of_not_dominates))

### Notable definitions and infrastructure

- **Rim hooks as bead moves** — when the bead count covers every row, removing a `p`-rim hook is exactly moving a bead from `x + p` to a gap at `x`. The rest of Layer 0, from weights to quotients to residue counts, is built on this dictionary. ([`removesHook_iff_betaSet`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/RimHook.html#YoungDiagram.removesHook_iff_betaSet))
- **The standard tabloid minor** — the square block of the tabloid expansion indexed by standard tableaux. It is unitriangular for dominance with determinant one, and it gives the integral coordinates that the Gram matrix `G^λ` would be written in. ([`det_standardPolytabloidMatrix`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Specht/StandardBasis.html#TauCeti.det_standardPolytabloidMatrix))

### Roadmap coverage

**Layer 0 is partial.** The rim-hook/bead correspondence holds in both directions. The core is well defined, its runners are packed, and it is determined by the runner bead counts. A search of the tree finds no block weight, no ordered `p`-quotient or its inverse bijection with `|λ| = |core| + p Σ|quotient_i|`, and no residue counts `c_λ(i)` with `c_λ = c_μ ↔ core_p(λ) = core_p(μ)`.

**Layer 1 is partial.** The basis theorem of §1.1 is done: spanning, independence, coordinates, freeness and rank over every commutative ring. Still not found are the map `Ind_{C_t}^G sgn → M^λ_R`, the isomorphism `T ⊗_R S^λ_R ≅ S^λ_T`, the integral Gram matrix and the identity `b_t v = ⟨v,e_t⟩ e_t` over every ring. [James's Lemma 4.6](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Specht/SubmoduleTheorem.html#TauCeti.YoungTableau.exists_eq_smul_polytabloid_single) is still stated with rational multiples. Nothing from §§1.2–1.5 was found: there is no characteristic-`p` radical or `D^λ`, no transpose duality over every ring, no simple labels, no decomposition or Cartan matrices, and no restricted labels. Only the ring-general dominance lemma, an input to §1.5, is in place.

**Layer 2 is untouched.** The tree has no symmetric-group identity `∏(T + X_j) = Σ T^{cycles(σ)} σ`, no core idempotents, Brauer images or defect groups, and no ladders or regularization. Additive Jucys–Murphy elements exist only on the TypeAHeckeAlgebras side.

## The frontier

- **Block weight and ordered quotients** (Layer 0) — define `w = (|λ| − |core_p(λ)|)/p` and the runner quotients with `p ∣ r`, then prove independence under `r ↦ r + p`, the inverse construction from a core and a `p`-tuple, and the size formula. The bead-move dictionary and packed-runner results are in place.
- **Residue counts determine the core** (Layer 0) — prove `a_i − r/p = c_λ(i) − c_λ(i+1)` and conclude `c_λ = c_μ ↔ core_p(λ) = core_p(μ)` at fixed `n`, using the runner-count criterion just proved. Nakayama's theorem in Layer 2 needs it.
- **Coefficient change for Specht lattices** (§1.1) — the equivariant `T ⊗_R S^λ_R ≅ S^λ_T` sending `1 ⊗ e_t` to `e_t`, and the Gram matrix as the image of one integral `G^λ`. The ring-general free basis now makes this a packaging step.
- **The antisymmetrizer identity over every ring** (§1.1) — `b_t v = ⟨v,e_t⟩ e_t` with integral coefficients, and the sign-isotypic line when `|C_t|` is a nonzerodivisor. It replaces the rational Lemma 4.6, and the field-general submodule theorem of §1.2 depends on it.
- **The radical and `D^λ` in characteristic `p`** (§1.2) — `S^λ ∩ (S^λ)⊥`, the form quotient `D^λ` and its simple head. It is blocked on the previous item.
