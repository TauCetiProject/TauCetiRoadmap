<!--tauceti-status:v1 {"roadmap":"AlgebraicTopology","to_sha":"017645e1e702a05c75900a92601120c608b8fde3","ts":"2026-12-26T21:52:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"compatibility of twisted subdivision and twisted excision with the pair connecting maps","state":"partial"},{"id":"Layer 4","remaining":"n-connected CW models of pairs (Hatcher 4.15, 4.17, 4.19) beyond the delayed stages; chain-level cellular-singular comparison","state":"partial"},{"id":"Layer 5","remaining":"cohomological Serre E2 beyond row and column zero; multiplicative Serre sequence; Cartan-Leray; remaining Serre applications","state":"partial"},{"id":"Layer 6","remaining":"twisted and compact-triad Poincare-Lefschetz duality; RP3 and lens-space linking checks; boundary-degree product-ball form","state":"partial"},{"id":"Layer 7","remaining":"fibre-bundle Euler formula; cellular-stratification additivity","state":"partial"},{"id":"Layer 8","remaining":"realization unit on pi_n; sphere recognition; ordinary representability","state":"partial"}],"readme_sha":"11b21f4319238783302555680984d0930b80eb5427966cd7e39dbcc862c2ff76","roadmap":"AlgebraicTopology","to_sha":"017645e1e702a05c75900a92601120c608b8fde3"}-->
# Status: AlgebraicTopology

This file documents the status of the AlgebraicTopology roadmap up until `017645e` (2026-12-26T21:52:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 (van Kampen, and relative and twisted singular homology) are done. Layers 3–8 are partial. They include Poincaré duality, relative Hurewicz, both forms of Whitehead and the homological Serre second page. Still open: the general cohomological Serre second page and its products, twisted Poincaré duality, the realization-unit theorem on πₙ, Hatcher's n-connected CW models, ordinary representability and the fibre-bundle Euler formula.

### Named results

- **Poincaré duality**: for a homologically oriented manifold without boundary, the duality map Hᵖ_c(M; L) → H_q(M; L) is bijective for p + q = n ([`TauCeti.HomologicalOrientation.bijective_dualityMap`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cohomology/CompactSupport/Duality/Manifold.html#TauCeti.HomologicalOrientation.bijective_dualityMap)).
- **Nonsingularity of the linking form**: on a closed oriented manifold of dimension i + j + 1 with finitely generated homology, the linking form identifies the torsion of Hᵢ(M; ℤ) with the ℚ/ℤ-characters of the torsion of Hⱼ(M; ℤ) ([`TauCeti.HomologicalOrientation.bijective_linkingForm`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cohomology/CompactSupport/Duality/LinkingForm.html#TauCeti.HomologicalOrientation.bijective_linkingForm)).
- **The relative Hurewicz theorem for a simply connected subspace** (Hatcher 4.32): for a highly connected pair whose subspace is simply connected, the relative Hurewicz map is bijective in the first nonvanishing degree ([`TauCeti.RelHomotopyGroup.bijective_hurewicz_of_simplyConnectedSpace`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Homotopy/Hurewicz/ActionQuotient.html#TauCeti.RelHomotopyGroup.bijective_hurewicz_of_simplyConnectedSpace)).
- **Whitehead's theorem**: a weak homotopy equivalence between spaces of CW type is a homotopy equivalence ([`ContinuousMap.IsWeakHomotopyEquivalence.homotopyEquiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Homotopy/Whitehead.html#ContinuousMap.IsWeakHomotopyEquivalence.homotopyEquiv)). Its homological form holds for abelian spaces of CW type, so in particular for simply connected ones ([`ContinuousMap.exists_homotopyEquiv_toFun_eq_iff_isIso_singularHomologyMap`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Homotopy/Hurewicz/AbelianSpace.html#ContinuousMap.exists_homotopyEquiv_toFun_eq_iff_isIso_singularHomologyMap)).
- **The second page of the Serre spectral sequence**: for a Serre fibration over any base, E²_{p,q} is the homology of the base with coefficients in the local system H_q(F) ([`TauCeti.TopCat.arbitraryBaseSerreSpectralSequenceSecondPageXIsoTwistedHomology`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGLocalSystem/Path/BrownModel/SpectralSequence/ArbitraryBase.html#TauCeti.TopCat.arbitraryBaseSerreSpectralSequenceSecondPageXIsoTwistedHomology)).

### Notable definitions and infrastructure

- **Brown's model of a fibration**: [Brown's theorem for a transitive lifting function](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGLocalSystem/Path/BrownModel/SpectralSequence/Fibration.html#TauCeti.brownModelLiftingSerreSpectralSequenceIso) compares the Serre spectral sequence with a model built from a lifting function, whose classical complex is the twisted cellular chain complex. The second page is computed this way (TauCeti#67521).
- **The local homology system and its twisted form**: on a manifold the groups Hₖ(M, M ∖ {x}) form a [functor on the fundamental groupoid](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/LocalHomology/System.html#TauCeti.localHomologySystem). For a local system L the local top homology [is L ⊗ o](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/Twisted/LocalHomology/CoefficientExtension.html#TauCeti.LocalCoefficientSystem.tensorLocalHomologySystemIso).
- **Fixed-boundary mapping spaces of simplicial sets**: [the mapping space of maps with prescribed restriction](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialSet/InternalHom/FixedRestriction.html#SSet.fixedRestriction) is a Kan complex when the target is one. The realization-unit theorem of §8.2 needs it.

### Roadmap coverage

- **Layers 1 and 2** are done.
- **Layer 3** has twisted excision and Mayer–Vietoris. Not found: compatibility of twisted subdivision and twisted excision with the connecting maps of pairs.
- **Layer 4** has cofibrations, cellular approximation, CW approximation, and the agreement of cellular and singular homology, twisted coefficients included. Remaining: the n-connected CW models of §4.10, of which only the delayed stages exist, and the chain-level comparison of §4.3.
- **Layer 5** has the Künneth spectral sequence and its collapse to the Künneth theorem, the Wang and transfer sequences, and the Serre spectral sequence with convergence, comparison theorems and the homological second page over any base. Cohomologically only row t = 0 and column s = 0 of E₂ are identified. The multiplicative structure and Cartan–Leray were not found.
- **Layer 6** has cup, cap and cross products, universal coefficients, constant-coefficient Poincaré and Lefschetz duality, and the linking form. Missing: twisted and compact-triad duality, the RP³ and lens-space linking checks, and the boundary-degree form of the product-ball intersection.
- **Layer 7** has Euler–Poincaré with local coefficients, the product formula, cover multiplicativity and open-cover additivity. Neither the fibre-bundle formula nor additivity over cellular stratifications was found.
- **Layer 8** has relative homotopy, absolute and relative Hurewicz, and both forms of Whitehead. The realization unit is [bijective on components](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialSet/Realization/PiZero.html#SSet.bijective_mapπ₀_unit) only. Sphere recognition and ordinary representability were not found.

## The frontier

- **The cohomological Serre second page (§5.5)**: rows t > 0 are identified only under supplied skeletal-pair isomorphisms. Remaining: E₂^{p,q} ≅ H^p(B; H^q(F; M)) unconditionally, then the multiplicative pairings and the E₂ algebra over a field.
- **The fibre-bundle Euler formula (§7.2)**: now that the homological second page exists, χ(E) = χ(B)·χ(F) needs the page counted over a field on a finite CW base.
- **The realization-unit theorem (§8.2)**: gluing, properness and fixed-boundary mapping spaces are in place. Remaining: bijectivity on πₙ for every n ≥ 1.
- **Twisted Poincaré duality (§6.4)**: the local top homology of L is L ⊗ o, but duality with twisted coefficients and its compact-triad form are not proved.
- **n-connected CW models and sphere recognition (§§4.10, 8.5)**: the colimit model of a pair and its uniqueness rel A remain. Recognising a simply connected homology sphere as Sⁿ should now follow from Hurewicz and homological Whitehead.
