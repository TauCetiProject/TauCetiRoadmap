<!--tauceti-status:v1 {"roadmap":"SymmetricGroupBlocks","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175","ts":"2026-12-15T13:40:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"p-rim-hook moves on the abacus, core and weight, ordered quotients, and residue counts determining the core","state":"untouched"},{"id":"Layer 1","remaining":"coefficient change T ⊗ S^λ_R ≅ S^λ_T, integral Gram matrix and b_t identity (§1.1), then the radical, D^λ, simple labels, decomposition and Cartan matrices (§§1.2-1.5)","state":"partial"},{"id":"Layer 2","remaining":"integral central characters, Nakayama's theorem, Brauer images and defect groups, James's regularization theorem","state":"untouched"}],"readme_sha":"b543e11f8e8faeb532dc5a14827f7369282d532104878b5823f17a066c48ae36","roadmap":"SymmetricGroupBlocks","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175"}-->
# Status: SymmetricGroupBlocks

This file documents the status of the SymmetricGroupBlocks roadmap up until `414a5ac` (2026-12-15T13:40:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Both halves of the integral standard basis theorem for Specht modules are now proved over every commutative ring: linear independence and Garnir straightening. That is the core of §1.1 in Layer 1. The rest of Layer 1 is open, from coefficient change through the modular simples, decomposition and Cartan matrices. A search of the tree finds nothing yet for the cores and quotients of Layer 0 or the blocks and regularization of Layer 2.

### Named results

- **The straightening algorithm** — over any commutative ring, every polytabloid is an integral combination of the polytabloids of standard tableaux of the same shape. So [the standard polytabloids span the Specht module](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Specht/Straightening.html#TauCeti.spechtSubrepresentation_eq_span_standard). ([`polytabloid_mem_span_polytabloid_standard`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Specht/Straightening.html#TauCeti.YoungTableau.polytabloid_mem_span_polytabloid_standard))
- **Linear independence of standard polytabloids** — the standard polytabloids are linearly independent over any commutative ring, the half of the basis theorem that survives every change of coefficients. ([`linearIndependent_polytabloid`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Specht/StandardBasis.html#TauCeti.linearIndependent_polytabloid))
- **The unscaled Garnir relation** — the signed sum of polytabloids over the Garnir shuffles vanishes with no factor of a column-group order, so it can be used over `ℤ` and in characteristic `p`. ([`sum_garnirShuffleTerm_eq_zero`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Specht/Garnir.html#TauCeti.YoungTableau.sum_garnirShuffleTerm_eq_zero))

### Notable definitions and infrastructure

- **The standard tabloid minor** — the square block of the tabloid expansion indexed by standard tableaux. It is unitriangular for tabloid dominance and has determinant one, and inverting it recovers the coordinates of a standard combination. This is the integral coordinate system that the planned Gram matrix `G^λ` would be written in. ([`det_standardPolytabloidMatrix`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Specht/StandardBasis.html#TauCeti.det_standardPolytabloidMatrix))
- **The standard polytabloid basis** — the bundled basis of `S^μ`. The supplied material does not show whether this object is itself stated over every commutative ring, though both of its ingredients now are. ([`standardPolytabloidBasis`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Specht/StandardBasis.html#TauCeti.standardPolytabloidBasis))

### Roadmap coverage

**Layer 1 is partial.** In §1.1, independence and straightening hold over every commutative ring, and so does the statement that the standard polytabloids span `S^μ`. The following are not found in the tree:
- the map `Ind_{C_t}^G sgn → M^λ_R`;
- the coefficient-change isomorphism `T ⊗_R S^λ_R ≅ S^λ_T` and the integral Gram matrix `G^λ`;
- the identity `b_t v = ⟨v,e_t⟩ e_t` over every ring, and the sign-isotypic line.

The column-antisymmetrizer collapse exists only with [rational multiples](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Specht/SubmoduleTheorem.html#TauCeti.YoungTableau.exists_eq_smul_polytabloid), and the existing [submodule theorem](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Symmetric/Specht/SubmoduleTheorem.html#TauCeti.spechtSubrepresentation_le_or_le_orthogonal) belongs to the characteristic-zero theory. Nothing from §§1.2–1.5 was found:
- the form radical and `D^λ` over a field of characteristic `p`;
- the duality with the transposed shape over every ring;
- the simple labels, decomposition and Cartan matrices;
- the restricted labels.

**Layers 0 and 2 are untouched.** Searching the tree finds no `p`-cores, abacus moves, weights or ordered quotients. It also finds no central characters, core idempotents, defect groups or regularization. The supplier rim-hook and beta-number correspondence that Layer 0 starts from is present, for example [`IsRimHook.card_add_betaNumber`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Young/RimHook.html#YoungDiagram.IsRimHook.card_add_betaNumber).

## The frontier

- **Coefficient change for Specht lattices** — the equivariant isomorphism `T ⊗_R S^λ_R ≅ S^λ_T` sending `1 ⊗ e_t` to `e_t`, with the Gram matrix in the standard basis given as the image of one integral `G^λ`. Spanning and independence over every ring are now in place, and so is the fact that mapping coefficients sends polytabloids to polytabloids.
- **The column antisymmetrizer identity over every ring** — `b_t v = ⟨v,e_t⟩ e_t` with integral coefficients, and the sign-isotypic line when `|C_t|` is a nonzerodivisor. At present the identity exists only with rational multiples. §1.2's submodule theorem over every field depends on it.
- **The radical and James's submodule theorem in characteristic `p`** (§1.2) — the radical `S^λ ∩ (S^λ)⊥`, the quotient `D^λ` with its nondegenerate form, and `D^λ` as the simple head of `S^λ` when nonzero.
- **Layer 0: cores and ordered quotients** — the roadmap says this layer is independent of Layer 1, so it can start now from the existing rim-hook and beta-number API. It covers `p`-rim-hook moves on the abacus, well-definedness of `core_p(λ)` and the weight, ordered quotients, and `c_λ = c_μ ↔ core_p(λ) = core_p(μ)`.
- **Layer 2: Nakayama's theorem and regularization** — needs the integral central-character identity of §2.1 together with Layers 0 and 1, so it is not yet within reach.
