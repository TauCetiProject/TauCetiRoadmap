<!--tauceti-status:v1 {"roadmap":"ExceptionalThetaCorrespondencesForG2","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d","ts":"2026-12-31T04:24:51Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Aut(O) as pinned split G2, unitary SU3 stabilizers, PGSp6 moduli and M13, G2 to Spin7 inclusions, and sections 0.3, 0.4, 0.7, 0.8","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"},{"id":"Layer 10","state":"untouched"}],"readme_sha":"97aeb31a1408116bf8617a9d02642f20946703a9b696e234fa74546942761bae","roadmap":"ExceptionalThetaCorrespondencesForG2","to_sha":"27ba1c4f01c2a84d4bc04dd21a7fd3d6e0176c4d"}-->
# Status: ExceptionalThetaCorrespondencesForG2

This file documents the status of the ExceptionalThetaCorrespondencesForG2 roadmap up until `27ba1c4` (2026-12-31T04:24:51Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The null geometry of §0.2 and the Weyl chamber of §0.10 are done, as are the split stabilizers of §0.5 and all three maximal-parabolic Levis of the PGSp₆ Jordan model in §0.9. Still open are the algebraic group G₂ itself, the unitary stabilizers, the G₂ parabolics, the dual-group inclusions, the parabolic moduli and the parameter bookkeeping. Layers 1 to 10 have not begun.

### Named results

- **Conjugacy of null subspaces and null flags.** Over every field, two null subspaces of the split octonions with the same dimension are conjugate under Aut(𝕆). So are two incident null flags of the same type, by one automorphism that moves both members ([`IsNullSubspace.exists_map_eq_and_map_eq_of_le`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/NullSubspace.html#TauCeti.Octonion.IsNullSubspace.exists_map_eq_and_map_eq_of_le)).
- **The setwise stabilizer of F×F is SL₃ ⋊ C₂.** Over every domain, the automorphisms preserving the split quadratic subalgebra are the long-root SL₃ extended by a pinned involution acting by the graph automorphism. The SL₃ alone is the pointwise stabilizer ([`specialLinearSemidirectEquivStabilizer`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Stabilizer.html#TauCeti.Octonion.specialLinearSemidirectEquivStabilizer)).
- **The maximal-parabolic Levis of PGSp₆.** Modulo the central pairs (z, z²), each Levi is identified through its action on the Jordan model, in the roadmap's coordinates. The Siegel Levi is GL₃ ([`siegelLeviEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Symplectic/Similitude/PGSp6/Siegel.html#TauCeti.PGSp6.siegelLeviEquiv)) and the Klingen Levi is GSp₄ ([`klingenLeviEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Symplectic/Similitude/PGSp6/Klingen.html#TauCeti.PGSp6.klingenLeviEquiv)). The middle Levi is (GL₂ × GL₂)/{(z, z⁻¹)}, acting on its matrix module by X ↦ αXβᵀ ([`planeLeviEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Symplectic/Similitude/PGSp6/Plane.html#TauCeti.PGSp6.planeLeviEquiv)).
- **Short root groups generate G₂.** Over a local ring in which 3 is a unit, the six short root groups of the Zorn model generate all of Aut(𝕆) ([`eq_top_of_upperRootHom_of_lowerRootHom`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/ShortRoot.html#TauCeti.Octonion.eq_top_of_upperRootHom_of_lowerRootHom)).
- **Centralizers in G₂.** Over a ring without zero divisors, the centralizer of the long-root SL₃ in Aut(𝕆) is μ₃ ([`centralizerRangeSpecialLinearAutEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Centralizer.html#TauCeti.Octonion.centralizerRangeSpecialLinearAutEquiv)). When 2 ≠ 0, the centralizer of the image of SO₃ is μ₃ ⋊ C₂ ([`centralizerMapSpecialIsometryGroupEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/Centralizer.html#TauCeti.Octonion.centralizerMapSpecialIsometryGroupEquiv)).

### Notable definitions and infrastructure

- **The automorphism group of a non-associative algebra**, which carries the F-points of G₂ ([`automorphismGroup`](https://taucetiproject.org/docs/TauCeti/Algebra/Algebra/AutomorphismGroup.html#TauCeti.automorphismGroup)).
- **The Jordan model ∧²F⁶ ⊗ ν⁻¹.** This is the space of alternating matrices under the twisted action r⁻¹hxhᵀ ([`jordanSubrep`](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/Symplectic/Similitude/PGSp6/Jordan.html#TauCeti.PGSp6.jordanSubrep)). Its structure group preserves the Pfaffian, and the stabilizer of the unit is the similitude group, so the action factors through PGSp₆.
- **Der 𝕆 is the split Lie algebra of type G₂.** In characteristic zero, the derivation algebra is identified with the Serre-presented G₂ ([`g₂EquivDerivationLieAlgebra`](https://taucetiproject.org/docs/TauCeti/Algebra/Octonion/G2.html#TauCeti.Octonion.g₂EquivDerivationLieAlgebra)). This is the Lie-algebra shadow of §0.1, not its group comparison.

### Roadmap coverage

Layer 0 is partial and Layers 1 to 10 are untouched. Within Layer 0:

- **Done:** §0.2 over every field, and §0.10 as coordinate statements on characters.
- **Partial:**
  - **§0.1:** done are the points-level automorphism API, base change, the Lie algebra, and the short root groups with their generation theorem. Missing are the represented group scheme and its pinned comparison with split G₂.
  - **§0.5:** the split case is done. The unitary SU₃(K/F) and SU₃(K/F) ⋊ C₂ are absent.
  - **§0.6:** done for Aut(𝕆) are the SL₃ and SO₃ centralizers and the branching 1 ⊕ 3 ⊕ 3∨. Missing are the complex inclusions SL₃ → G₂ → Spin₇, the spin restriction 1 ⊕ 7 and the SO₄ kernel.
  - **§0.9:** done are the model, the Pfaffian, the unit stabilizer and the M₃, M₂ and M₁ Levis. Missing are the moduli and M₁₃.
- **Not begun:** a search of the tree finds no G₂ parabolics (§0.3), no binary-cubic Fourier data (§0.4) and no raw or split component groups (§0.8). For §0.7, the tree has general [tempered admissible parameters](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/AdmissibleParameter/Tempered.html#TauCeti.Langlands.AdmissibleParameter.IsTempered) from elsewhere, but no discreteness and no LP-normalized Weil–Deligne conversion.

## The frontier

- **PGSp₆ moduli and P₁₃ (§0.9).** Compute the moduli |det|², |det α det β|⁵ and |ν|³ of P₃, P₂ and P₁, and identify the Levi of P₁₃ with GL₂ × GL₁.
- **Unitary stabilizers (§0.5).** For a quadratic field K ⊂ 𝕆, identify the pointwise stabilizer with the quasi-split SU₃(K/F). The setwise stabilizer is then SU₃(K/F) ⋊ C₂.
- **Aut(𝕆) as split G₂ (§0.1).** The torus, the root groups and generation by root groups are available. What remains is to represent the automorphism functor by a smooth connected affine group and compare it on groups with the Chevalley pinning. This needs pinned Chevalley groups from ReductiveGroups Layer 9.
- **Exceptional dual-group inclusions (§0.6).** Build G₂(ℂ) → Spin₇(ℂ) so that the spin eight-module restricts as 1 ⊕ 7, and identify (SL₂ × SL₂)/μ₂ with SO₄. Spin₇(ℂ) exists, with [centre ±1](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/CliffordAlgebra/Spin/Complex/Seven.html#TauCeti.mem_center_spinGroup_sumSquaresSeven_iff).
- **The G₂ parabolics P and Q (§0.3).** These are the stabilizers of a null plane and a null line. They wait on §0.1, and Layer 1 waits on them.
