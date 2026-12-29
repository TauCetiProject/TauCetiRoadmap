<!--tauceti-status:v1 {"roadmap":"ExceptionalThetaCorrespondencesForG2","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac","ts":"2026-12-27T03:40:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Aut(O) as pinned split G2, unitary SU3 stabilizers, the PGSp6 M2 Levi and moduli, G2 to Spin7 inclusions, and sections 0.3, 0.4, 0.7, 0.8","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"86cfbdd85f448798205d8f9f7b3219677cd226bfe34ba69f4a955f1e95b887ba","roadmap":"ExceptionalThetaCorrespondencesForG2","to_sha":"c564c6809e20ce0e993ffd41f1f2b6197a11b1ac"}-->
# Status: ExceptionalThetaCorrespondencesForG2

This file documents the status of the ExceptionalThetaCorrespondencesForG2 roadmap up until `c564c68` (2026-12-27T03:40:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All the work so far is in Layer 0. The null geometry of §0.2, the split stabilizers of §0.5 and the Weyl chamber of §0.10 are done. The Jordan model of §0.9 now has its Siegel and Klingen Levis, and the centralizer computations of §0.6 exist at the level of Aut(𝕆). The algebraic group G₂, the unitary stabilizers, the G₂ parabolics, the dual-group inclusions and the parameter bookkeeping are still open. Layers 1 to 10 have not begun.

### Named results

- **Conjugacy of null subspaces and null flags.** Over every field, two null subspaces of the split octonions with the same dimension are conjugate under Aut(𝕆). Incident null flags of the same type are also conjugate, by one automorphism that moves both members ([`IsNullSubspace.exists_map_eq_and_map_eq_of_le`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/NullSubspace.html#TauCeti.Octonion.IsNullSubspace.exists_map_eq_and_map_eq_of_le)).
- **The setwise stabilizer of F×F is SL₃ ⋊ C₂.** Over every domain, the automorphisms preserving the split quadratic subalgebra are the long-root SL₃ extended by a pinned involution that acts by the graph automorphism. The SL₃ alone is the pointwise stabilizer ([`specialLinearSemidirectEquivStabilizer`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Stabilizer.html#TauCeti.Octonion.specialLinearSemidirectEquivStabilizer)).
- **The Siegel Levi of PGSp₆ is GL₃.** The Levi preserving the standard and opposite Lagrangians, taken modulo the central pairs (z, z²), is identified with GL₃ by its action on ⟨x₁₂, x₁₃, x₂₃⟩ in the Jordan model ([`siegelLeviEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Symplectic/Similitude/PGSp6/Siegel.html#TauCeti.PGSp6.siegelLeviEquiv)).
- **The Klingen Levi of PGSp₆ is GSp₄.** In the same way, the Levi stabilizing ⟨e₁⟩ and ⟨e₆⟩ is identified with GSp₄ through the roadmap's coordinate (t/ν)h on ⟨x₁₂, …, x₁₅⟩ ([`klingenLeviEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Symplectic/Similitude/PGSp6/Klingen.html#TauCeti.PGSp6.klingenLeviEquiv)).
- **Centralizers in G₂.** Over a ring without zero divisors, the centralizer of the long-root SL₃ in Aut(𝕆) is μ₃ ([`centralizerRangeSpecialLinearAutEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Centralizer.html#TauCeti.Octonion.centralizerRangeSpecialLinearAutEquiv)). When 2 ≠ 0, the centralizer of the image of SO₃ is μ₃ ⋊ C₂ ([`centralizerMapSpecialIsometryGroupEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Centralizer.html#TauCeti.Octonion.centralizerMapSpecialIsometryGroupEquiv)).

### Notable definitions and infrastructure

- **The automorphism group of a non-associative algebra.** It carries the F-points of G₂ ([`automorphismGroup`](https://taucetiproject.org/docs/TauCeti/Algebra/Algebra/AutomorphismGroup.html#TauCeti.automorphismGroup)).
- **The Jordan model ∧²F⁶ ⊗ ν⁻¹.** These are the alternating matrices under the twisted action r⁻¹hxhᵀ ([`jordanSubrep`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Symplectic/Similitude/PGSp6/Jordan.html#TauCeti.PGSp6.jordanSubrep)). Its structure group preserves the Pfaffian, and the stabilizer of its unit is the similitude group, so the action factors through PGSp₆.
- **Der 𝕆 is the split Lie algebra of type G₂.** In characteristic zero, the derivation algebra is identified with the Serre-presented G₂ ([`g₂EquivDerivationLieAlgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/G2.html#TauCeti.Octonion.g₂EquivDerivationLieAlgebra)). This is the Lie-algebra shadow of §0.1, not the group comparison it asks for.

### Roadmap coverage

Layer 0 is partial; Layers 1 to 10 are untouched.

- **Done:** §0.2, over every field, and §0.10, as coordinate statements on characters and cocharacters.
- **Partial:**
  - **§0.1:** the points-level automorphism API and base change are done. The represented group scheme and its pinned comparison with split G₂ are missing.
  - **§0.5:** the split case is done. The unitary SU₃(K/F) and SU₃(K/F) ⋊ C₂ are absent.
  - **§0.6:** the SL₃ and SO₃ centralizers are done for Aut(𝕆), as is the branching 1 ⊕ 3 ⊕ 3∨ of the seven-module. The complex inclusions SL₃ → G₂ → Spin₇, the spin restriction 1 ⊕ 7 and the SO₄ kernel are not; Spin₇(ℂ) exists, with [centre ±1](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CliffordAlgebra/Spin/Complex/Seven.html#TauCeti.mem_center_spinGroup_sumSquaresSeven_iff).
  - **§0.9:** the model, the Pfaffian, the unit stabilizer and the M₃ and M₁ Levis are done. The M₂ Levi, the moduli and M₁₃ are missing.
- **Not begun:** a search of the tree finds no G₂ parabolics (§0.3), no binary-cubic Fourier data (§0.4), no complex L-parameters (§0.7) and no raw or split component groups (§0.8).

## The frontier

- **The rest of the PGSp₆ parabolics (§0.9).** Identify the M₂ Levi with (GL₂ × GL₂)/{(z, z⁻¹)}, acting on its matrix module by x ↦ αxβᵗ. Then compute the moduli |det|², |det α det β|⁵ and |ν|³, and the Levi of P₁₃.
- **Unitary stabilizers (§0.5).** For a quadratic field K ⊂ 𝕆, identify the pointwise stabilizer with the quasi-split SU₃(K/F) through the hermitian structure on K⊥. The setwise stabilizer is then SU₃(K/F) ⋊ C₂.
- **Exceptional dual-group inclusions (§0.6).** Build G₂(ℂ) → Spin₇(ℂ) compatibly with the spin eight-module restricting as 1 ⊕ 7, and identify (SL₂ × SL₂)/μ₂ with SO₄.
- **Aut(𝕆) as split G₂ (§0.1).** Represent the automorphism functor by a smooth connected affine group and compare it with the Chevalley pinning on groups. The Lie-algebra identification exists; the group comparison needs pinned Chevalley groups from ReductiveGroups Layer 9.
- **The G₂ parabolics P and Q (§0.3).** These are the stabilizers of a null plane and a null line, with their Heisenberg and three-step radicals. They wait on §0.1; Layer 1 waits on them.
