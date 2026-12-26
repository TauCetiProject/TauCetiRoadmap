<!--tauceti-status:v1 {"roadmap":"AlgebraicTopology","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6","ts":"2026-12-25T02:19:43Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"compatibility of twisted subdivision and twisted excision with the pair connecting maps","state":"partial"},{"id":"Layer 4","remaining":"n-connected CW models of pairs (Hatcher 4.15, 4.17, 4.19) beyond the delayed stages; chain-level cellular-singular comparison","state":"partial"},{"id":"Layer 5","remaining":"Serre second page beyond row and column zero for Serre fibrations; Cartan-Leray; remaining Serre applications","state":"partial"},{"id":"Layer 6","remaining":"twisted and compact-triad Poincare-Lefschetz duality; RP3 and lens-space linking checks; boundary-degree product-ball form","state":"partial"},{"id":"Layer 7","remaining":"fibre-bundle Euler formula; cellular-stratification additivity","state":"partial"},{"id":"Layer 8","remaining":"realization unit on pi_n, relative Hurewicz with simply connected subspace, homological Whitehead, the circle in 8.15, ordinary representability","state":"partial"}],"readme_sha":"11b21f4319238783302555680984d0930b80eb5427966cd7e39dbcc862c2ff76","roadmap":"AlgebraicTopology","to_sha":"5d07c806703200990c3b7c9d464524d2cb4528f6"}-->
# Status: AlgebraicTopology

This file documents the status of the AlgebraicTopology roadmap up until `5d07c80` (2026-12-25T02:19:43Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 (van Kampen, and relative and twisted singular homology) are done. Layers 3–8 are partial. They contain Poincaré duality with a nonsingular linking form, Hurewicz, Whitehead, cellular approximation, and the Serre and Künneth spectral sequences. Open: twisted Poincaré duality, relative Hurewicz when the subspace is only simply connected, homological Whitehead, the realization-unit theorem on πₙ, Hatcher's n-connected CW models and the fibre-bundle Euler formula.

### Named results

- **Poincaré duality**: for a homologically oriented manifold without boundary, the duality map Hᵖ_c(M; L) → H_q(M; L) is bijective for p + q = n ([`TauCeti.HomologicalOrientation.bijective_dualityMap`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cohomology/CompactSupport/Duality/Manifold.html#TauCeti.HomologicalOrientation.bijective_dualityMap)).
- **Nonsingularity of the linking form**: on a closed oriented manifold of dimension i + j + 1 with finitely generated homology, the linking form identifies the torsion of Hᵢ(M; ℤ) with the ℚ/ℤ-characters of the torsion of Hⱼ(M; ℤ) ([`TauCeti.HomologicalOrientation.bijective_linkingForm`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cohomology/CompactSupport/Duality/LinkingForm.html#TauCeti.HomologicalOrientation.bijective_linkingForm)).
- **The Hurewicz theorem**: for an (n+1)-connected space in any universe, π_{n+2}(X) → H_{n+2}(X; ℤ) is bijective ([`HomotopyGroup.bijective_hurewicz_ulift`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Homotopy/Hurewicz/Absolute.html#HomotopyGroup.bijective_hurewicz_ulift)).
- **Whitehead's theorem**: a weak homotopy equivalence between spaces of CW type is a homotopy equivalence ([`ContinuousMap.IsWeakHomotopyEquivalence.homotopyEquiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Homotopy/Whitehead.html#ContinuousMap.IsWeakHomotopyEquivalence.homotopyEquiv)).
- **The Künneth theorem from its spectral sequence**: the edge map is the Künneth map, so over a semisimple ring ⊕ Hᵢ(X) ⊗ Hⱼ(Y) ≅ Hₙ(X × Y) ([`TopCat.isIso_singularKunnethEdge`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/Kunneth/Edge.html#TopCat.isIso_singularKunnethEdge)).

### Notable definitions and infrastructure

- **The local homology system and its twisted form**: on a manifold the groups Hₖ(M, M ∖ {x}) form a [functor on the fundamental groupoid](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/LocalHomology/System.html#TauCeti.localHomologySystem). For a local system L the local top homology [is L ⊗ o](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/Twisted/LocalHomology/CoefficientExtension.html#TauCeti.LocalCoefficientSystem.tensorLocalHomologySystemIso).
- **Fixed-boundary mapping spaces of simplicial sets**: [the mapping space of maps with prescribed restriction](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialSet/InternalHom/FixedRestriction.html#SSet.fixedRestriction) is a Kan complex when the target is, and is invariant under weak equivalences of pairs. It is the relative homotopy theory the realization-unit theorem of §8.2 needs.
- **The relative Hurewicz homomorphism**: [it](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Homotopy/Relative/Hurewicz.html#TauCeti.RelHomotopyGroup.hurewiczHom) extends the absolute one to relative homotopy groups in degrees at least two.

### Roadmap coverage

- **Layers 1 and 2** are done.
- **Layer 3** has twisted subdivision, small chains, excision and Mayer–Vietoris, and the §3.5 sphere checks. Not found: compatibility of twisted subdivision and twisted excision with the connecting maps of pairs.
- **Layer 4** has cofibrations, [cellular approximation](https://taucetiproject.org/docs/TauCeti/Topology/CWComplex/Classical/CellularApproximation.html#TauCeti.exists_isCellular_homotopicRel), CW approximation of spaces and pairs, the agreement of cellular and singular homology, and the product comparison. Remaining: the n-connected CW models of §4.10 (Hatcher 4.15, 4.17, 4.19), for which only the delayed approximation stages exist, and the chain-level comparison of §4.3.
- **Layer 5** has the Künneth spectral sequence with its collapse corollaries, plus Serre fibrations with their convergent spectral sequence, transfer, the Wang sequence, Čech descent and finite-cover invariants. Remaining: the Serre second page H_p(B; H_q(F)) beyond row and column zero, Cartan–Leray (nothing found), and the remaining Serre applications.
- **Layer 6** has cup, cap and cross products, universal coefficients, constant-coefficient Poincaré and Lefschetz duality, the linking form with symmetry and nonsingularity, and the Lusternik–Schnirelmann bounds. Missing: twisted and compact-triad duality, the RP³ and lens-space linking checks, and the boundary-degree form of the product-ball intersection.
- **Layer 7** has Euler–Poincaré with local coefficients, the product formula, multiplicativity under covers and additivity over open covers. Neither the fibre-bundle formula nor additivity over cellular stratifications was found.
- **Layer 8** has relative homotopy groups, absolute and rational Hurewicz, Whitehead, relative Hurewicz for highly connected pairs, and §8.15 apart from the circle. The realization unit is [bijective on components](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialSet/Realization/PiZero.html#SSet.bijective_mapπ₀_unit) only. Ordinary representability was not found.

## The frontier

- **The realization-unit theorem (§8.2)**: the simplicial gluing lemma, properness, fixed-boundary mapping spaces and relative subdivision bijections are in place. Remaining: the bijection on πₙ in every positive degree, through relative simplicial approximation.
- **Relative Hurewicz and homological Whitehead (§8.4)**: the relative map is [bijective when A and X are highly connected](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Homotopy/Hurewicz/Relative.html#TauCeti.RelHomotopyGroup.bijective_hurewicz_of_subsingleton_homotopyGroup). The case of an (n−1)-connected pair whose subspace is only simply connected remains, and homological Whitehead would follow from it.
- **Twisted Poincaré duality (§6.4)**: the local top homology of L is L ⊗ o, but duality with twisted coefficients and its compact-triad form are not proved.
- **n-connected CW models (§4.10)**: the delayed stages are bijective on πᵢ below n + m. The colimit model of a pair, its uniqueness rel A and the n-connected-pair form remain.
- **Linking-form checks and the fibre-bundle Euler formula**: the RP³ and lens-space values of §6.5 remain. χ(E) = χ(B)·χ(F) still needs the Serre second page identified over a field.
