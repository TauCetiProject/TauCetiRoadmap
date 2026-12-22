<!--tauceti-status:v1 {"roadmap":"AlgebraicTopology","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"compatibility of twisted subdivision and twisted excision with the pair connecting maps","state":"partial"},{"id":"Layer 4","remaining":"n-connected CW models of pairs (Hatcher 4.15, 4.17, 4.19) beyond the delayed stages; chain-level cellular-singular comparison","state":"partial"},{"id":"Layer 5","remaining":"Serre second page beyond row and column zero for Serre fibrations; Cartan-Leray; remaining Serre applications","state":"partial"},{"id":"Layer 6","remaining":"twisted and compact-triad Poincare-Lefschetz duality, nonsingularity of the linking form, boundary-degree product-ball form","state":"partial"},{"id":"Layer 7","remaining":"fibre-bundle Euler formula; cellular-stratification additivity","state":"partial"},{"id":"Layer 8","remaining":"relative Hurewicz with simply connected subspace, homological Whitehead, realization unit on pi_n, the circle in 8.15, ordinary representability","state":"partial"}],"readme_sha":"11b21f4319238783302555680984d0930b80eb5427966cd7e39dbcc862c2ff76","roadmap":"AlgebraicTopology","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: AlgebraicTopology

This file documents the status of the AlgebraicTopology roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 (van Kampen, and relative and twisted singular homology) are done. Layers 3–8 are partial. Between them they contain Poincaré duality, Hurewicz, Whitehead, cellular approximation, and the Serre and Künneth spectral sequences. Still open: twisted Poincaré duality, nonsingularity of the linking form, relative Hurewicz when the subspace is only simply connected, homological Whitehead, Hatcher's n-connected CW models and the fibre-bundle Euler formula.

### Named results

- **Poincaré duality**: for a homologically oriented manifold without boundary, the duality map Hᵖ_c(M; L) → H_q(M; L) is bijective for p + q = n ([`TauCeti.HomologicalOrientation.bijective_dualityMap`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cohomology/CompactSupport/Duality/Manifold.html#TauCeti.HomologicalOrientation.bijective_dualityMap)).
- **The Hurewicz theorem**: for an (n+1)-connected space in any universe, π_{n+2}(X) → H_{n+2}(X; ℤ) is bijective ([`HomotopyGroup.bijective_hurewicz_ulift`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Homotopy/Hurewicz/Absolute.html#HomotopyGroup.bijective_hurewicz_ulift)).
- **Whitehead's theorem**: a weak homotopy equivalence between spaces of CW type is a homotopy equivalence ([`ContinuousMap.IsWeakHomotopyEquivalence.homotopyEquiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Homotopy/Whitehead.html#ContinuousMap.IsWeakHomotopyEquivalence.homotopyEquiv)).
- **The cellular approximation theorem**: every map of CW complexes is homotopic to a cellular map, relative to the base for relative CW complexes (Hatcher, Theorem 4.8) ([`TauCeti.exists_isCellular_homotopicRel`](https://taucetiproject.org/docs/TauCeti/Topology/CWComplex/Classical/CellularApproximation.html#TauCeti.exists_isCellular_homotopicRel)).
- **The Künneth theorem from its spectral sequence**: the edge map of the singular Künneth spectral sequence is the Künneth map, so over a semisimple ring the spectral sequence collapses to ⊕ Hᵢ(X) ⊗ Hⱼ(Y) ≅ Hₙ(X × Y) ([`TopCat.isIso_singularKunnethEdge`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/Kunneth/Edge.html#TopCat.isIso_singularKunnethEdge)). Over a hereditary ring it collapses to the Tor₁ short exact sequence.

### Notable definitions and infrastructure

- **The linking form**: on a closed oriented manifold of dimension i + j + 1, [the linking form](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cohomology/CompactSupport/Duality/LinkingForm.html#TauCeti.HomologicalOrientation.linkingForm) pairs torsion in Hᵢ and Hⱼ into ℚ/ℤ, and [its symmetry law](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cohomology/CompactSupport/Duality/LinkingForm.html#TauCeti.HomologicalOrientation.linkingForm_symm) is proved. Nonsingularity is what §6.5 still needs.
- **The local homology system and its twisted form**: on a manifold the groups Hₖ(M, M ∖ {x}) form a [functor on the fundamental groupoid](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/LocalHomology/System.html#TauCeti.localHomologySystem). For a local system L, the local top homology [is L ⊗ o](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/Twisted/LocalHomology/CoefficientExtension.html#TauCeti.LocalCoefficientSystem.tensorLocalHomologySystemIso), the identification a twisted duality theorem starts from.
- **Relative homotopy groups and the relative Hurewicz homomorphism**: the [relative Hurewicz homomorphism](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Homotopy/Relative/Hurewicz.html#TauCeti.RelHomotopyGroup.hurewiczHom) extends the absolute one.

### Roadmap coverage

- **Layers 1 and 2** are done.
- **Layer 3** has twisted subdivision, small chains, excision and Mayer–Vietoris. The §3.5 sphere checks are in the tree, including [the Mayer–Vietoris isomorphism of a sphere](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/Sphere.html#TauCeti.isIso_reducedMayerVietorisδ_sphere). Not found: compatibility of twisted subdivision and twisted excision with the pair connecting maps.
- **Layer 4** has cofibrations, cellular approximation, CW approximation of spaces and pairs, cellular homology equal to singular homology, and the product comparison. Remaining: §4.10's n-connected CW models (Hatcher 4.15, 4.17, 4.19), for which only [the delayed approximation stages](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Homotopy/CWApproximation/Delayed.html#TopCat.Hom.bijective_homotopyGroupMap_delayedCWStage_of_lt) exist, and the chain-level comparison of §4.3.
- **Layer 5** has §5.1 in full: the Künneth spectral sequence, its edge map and its collapse corollaries. It also has Serre fibrations with their convergent spectral sequence, transfer, the Wang sequence, Čech descent and finite-cover invariants. Remaining: the Serre second page H_p(B; H_q(F)) beyond row and column zero for Serre fibrations, Cartan–Leray, and the remaining Serre applications.
- **Layer 6** has cup, cap and cross products, universal coefficients, constant-coefficient Poincaré and Lefschetz duality, the linking form with its symmetry, and the Lusternik–Schnirelmann bounds. Missing: twisted and compact-triad duality, nonsingularity of the linking form, and the boundary-degree product-ball form.
- **Layer 7** has Euler–Poincaré with local coefficients, the product formula, multiplicativity under covers, and additivity over open covers. Neither the fibre-bundle formula nor additivity over cellular stratifications was found.
- **Layer 8** has relative homotopy groups, absolute and rational Hurewicz, Whitehead, relative Hurewicz for highly connected pairs, and §8.15 apart from the circle. The realization unit is shown bijective only on components. Ordinary representability was not found.

## The frontier

- **Relative Hurewicz and homological Whitehead (§8.4)**: the relative map is [bijective when A and X are highly connected](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Homotopy/Hurewicz/Relative.html#TauCeti.RelHomotopyGroup.bijective_hurewicz_of_subsingleton_homotopyGroup). The case of an (n−1)-connected pair whose subspace is only simply connected remains. Homological Whitehead would follow from it through the mapping cylinder.
- **Twisted Poincaré duality (§6.4)**: the local top homology of L is now L ⊗ o. Duality with twisted coefficients and its compact-triad form remain.
- **n-connected CW models (§4.10)**: the delayed stages are bijective on πᵢ below n + m. What remains is the colimit model of a pair (X, A), its uniqueness rel A, and the n-connected-pair form.
- **Nonsingularity of the linking form (§6.5)**: the form and its symmetry are in place. Nonsingularity, together with the RP³ and lens-space checks, remains.
- **The fibre-bundle Euler formula (§7.2)**: χ(E) = χ(B)·χ(F) needs the Serre second page identified for Serre fibrations over a field.
