<!--tauceti-status:v1 {"roadmap":"SymmetricGroupBlocks","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1","ts":"2026-12-10T22:04:01Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"rim-hook moves on the abacus, core and weight, ordered quotients, and residue counts determining the core","state":"unassessed"},{"id":"Layer 1","remaining":"integral spanning and coefficient change for Specht lattices (§1.1), then the form quotient, simple labels, decomposition and Cartan matrices (§§1.2-1.5)","state":"partial"},{"id":"Layer 2","remaining":"integral central characters, Nakayama's theorem, Brauer images and defect groups, James's regularization theorem","state":"unassessed"}],"readme_sha":"b543e11f8e8faeb532dc5a14827f7369282d532104878b5823f17a066c48ae36","roadmap":"SymmetricGroupBlocks","to_sha":"fd6b18ab4dabd8983d8c8e1adfd7fe974cef65e1"}-->
# Status: SymmetricGroupBlocks

This file documents the status of the SymmetricGroupBlocks roadmap up until `fd6b18a` (2026-12-10T22:04:01Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** This is the roadmap's first report, so the only evidence is one contribution to Layer 1. It proves the linear independence half of the integral standard basis theorem for Specht modules. The supplied material does not establish anything about the abacus and core combinatorics of Layer 0, or about the blocks, defect groups and regularization of Layer 2.

### Named results

- **Linear independence of standard polytabloids** — over any commutative ring, the polytabloids `e_t` of the standard `μ`-tableaux are linearly independent. This is the half of the standard basis theorem that has to survive reduction modulo `p`. ([`linearIndependent_polytabloid`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Specht/StandardBasis.html#TauCeti.linearIndependent_polytabloid))

### Notable definitions and infrastructure

- **The standard polytabloid basis** — the standard polytabloids form a basis of the Specht module `S^μ`, built from the independence above and the spanning theorem. It gives the coordinates that the planned coefficient-change isomorphism, the integral Gram matrix `G^λ` and the form quotient `D^λ` would use. The supplied material does not say whether spanning, and so the basis, holds over every commutative ring or only over a field. ([`standardPolytabloidBasis`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Specht/StandardBasis.html#TauCeti.standardPolytabloidBasis))

### Roadmap coverage

Layer 1 is partial. Of §1.1, only the independence of standard polytabloids over every commutative ring is established. The material does not establish the integral straightening, the isomorphism `T ⊗_R S^λ_R ≅ S^λ_T`, the integral Gram matrix or the sign-isotypic line. It also establishes nothing from §§1.2–1.5: the radical and the simple quotient `D^λ`, the transpose duality, the classification of simples, decomposition and Cartan matrices, and the restricted labels. Layers 0 and 2 are unassessed, because no work on cores, quotients, central characters, block idempotents or regularization appears in the supplied material.

## The frontier

- **Integral standard basis, spanning half** — the basis needs the signed Garnir straightening with integer coefficients. Only then do the basis vectors and the finite free module structure exist over every commutative ring `R`, and `dim S^λ = f^λ` follow over a field.
- **Coefficient change for Specht lattices** — the equivariant isomorphism `T ⊗_R S^λ_R ≅ S^λ_T` taking `1 ⊗ e_t` to `e_t`, with the Gram matrix in the standard basis given as the image of one integral matrix `G^λ`. Both need the integral basis above.
- **The radical and James's submodule theorem over every field** (§1.2) — the radical `S^λ ∩ (S^λ)⊥` and its quotient `D^λ`, and the result that `D^λ` is the simple head when nonzero. The submodule theorem uses the identity `b_t v = ⟨v,e_t⟩ e_t` from §1.1.
- **Layer 0: abacus, cores and quotients** — the roadmap says this layer is independent of Layer 1, so it can be started now. It covers `p`-rim-hook moves on beads, the well-definedness of `core_p(λ)` and the weight, ordered quotients, and the equivalence `c_λ = c_μ ↔ core_p(λ) = core_p(μ)`.
- **Layer 2: Nakayama's theorem and regularization** — this layer depends on the integral central-character identity of §2.1 and on Layers 0 and 1, so it is not yet within reach.
