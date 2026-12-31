<!--tauceti-status:v1 {"roadmap":"AlgebraicTopology","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8","ts":"2026-12-29T08:54:21Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.7: kernel of π₁(X) → π₁ after attaching 2-cells is the normal closure of the loops (Hatcher 1.26), and the wedge presentation","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"compatibility of twisted subdivision and twisted excision with the pair connecting maps","state":"partial"},{"id":"Layer 4","remaining":"n-connected CW models of pairs (Hatcher 4.15, 4.17, 4.19) beyond the delayed stages; chain-level cellular-singular comparison","state":"partial"},{"id":"Layer 5","remaining":"field-coefficient E₂ algebra H*(B;k)⊗H*(F;k) for the cohomological Serre sequence; Cartan-Leray; remaining Serre applications","state":"partial"},{"id":"Layer 6","remaining":"twisted and compact-triad Poincare-Lefschetz duality; RP3 and lens-space linking checks; boundary-degree product-ball form","state":"partial"},{"id":"Layer 7","remaining":"fibre-bundle Euler formula; cellular-stratification additivity","state":"partial"},{"id":"Layer 8","remaining":"realization unit on pi_n; sphere recognition; ordinary representability","state":"partial"}],"readme_sha":"bbf6cbffbcd3b048a57350baaff15ae9d4dfc29e5d46a101216e5522ba17fe2e","roadmap":"AlgebraicTopology","to_sha":"6eb5ff9da9da0e6c1b2f2798046e081b773cecc8"}-->
# Status: AlgebraicTopology

This file documents the status of the AlgebraicTopology roadmap up until `6eb5ff9` (2026-12-29T08:54:21Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 2 is done, and Layer 1 is done except the §1.7 kernel theorem for attached 2-cells. Layers 3–8 are partial: they hold Poincaré duality, relative Hurewicz, Whitehead, and both Serre spectral sequences over any base with their second pages. Still open: the realization unit on πₙ, n-connected CW models, sphere recognition, ordinary representability, twisted duality, Cartan–Leray and the fibre-bundle Euler formula.

### Named results

- **Poincaré duality**: for a homologically oriented manifold without boundary, the duality map Hᵖ_c(M; L) → H_q(M; L) is bijective for p + q = n ([`TauCeti.HomologicalOrientation.bijective_dualityMap`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cohomology/CompactSupport/Duality/Manifold.html#TauCeti.HomologicalOrientation.bijective_dualityMap)).
- **Whitehead's theorem**: a weak homotopy equivalence between spaces of CW type is a homotopy equivalence ([`ContinuousMap.IsWeakHomotopyEquivalence.homotopyEquiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Homotopy/Whitehead.html#ContinuousMap.IsWeakHomotopyEquivalence.homotopyEquiv)).
- **The relative Hurewicz theorem for a simply connected subspace** (Hatcher 4.32): for a highly connected pair whose subspace is simply connected, the relative Hurewicz map is bijective in the first nonvanishing degree ([`TauCeti.RelHomotopyGroup.bijective_hurewicz_of_simplyConnectedSpace`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Homotopy/Hurewicz/ActionQuotient.html#TauCeti.RelHomotopyGroup.bijective_hurewicz_of_simplyConnectedSpace)).
- **The homological Serre second page**: for a Serre fibration over any base, E²_{p,q} is the homology of the base with coefficients in the local system H_q(F) ([`TauCeti.TopCat.arbitraryBaseSerreSpectralSequenceSecondPageXIsoTwistedHomology`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGLocalSystem/Path/BrownModel/SpectralSequence/ArbitraryBase.html#TauCeti.TopCat.arbitraryBaseSerreSpectralSequenceSecondPageXIsoTwistedHomology)).
- **The cohomological Serre second page**: for a Serre fibration over any base, E₂^{s,q} ≅ Hˢ(B; H^q(F; M)) ([`TauCeti.TopCat.dressSpectralSequenceSecondPageXIsoCohomology`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cohomology/Fibration/Dress/SpectralSequence.html#TauCeti.TopCat.dressSpectralSequenceSecondPageXIsoCohomology)). Under it, the product on E₂ is [the cup product with local coefficients](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cohomology/Fibration/Dress/Cup.html#TauCeti.TopCat.simplexLiftsPairing_pageProduct_cohomologyEquivPageTwo).

### Notable definitions and infrastructure

- **Dress's double complex**: [the bicomplex of cochains of the simplicial space of lifts](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cohomology/Fibration/Dress/DoubleComplex.html#TopCat.Hom.simplexLiftsDoubleComplex) of any map p : E → B [computes the cohomology of E](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cohomology/Fibration/Dress/DoubleComplex.html#TopCat.Hom.quasiIso_simplexLiftsTotalι) with its cup product; filtering by simplicial degree gives the cohomological E₂ and its products.
- **Multiplicative spectral sequences of filtered complexes**: a product of filtered cochain complexes induces products on every page satisfying [the Leibniz rule for d_r](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/SpectralSequence/Filtered/Multiplicative/SpectralSequence.html#CochainComplex.SubmoduleFiltration.spectralSequence_d_spectralSequenceProduct). The passage between consecutive pages is described on representatives.
- **Brown's model of a fibration**: [Brown's theorem for a transitive lifting function](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/DGLocalSystem/Path/BrownModel/SpectralSequence/Fibration.html#TauCeti.brownModelLiftingSerreSpectralSequenceIso) compares the Serre spectral sequence with a twisted cellular model, giving the homological second page.

### Roadmap coverage

- **Layer 2** is done.
- **Layer 1** is done through §1.6. For §1.7 the tree has the 2-cell attachment with surjectivity on π₁, and [π₁ of a presentation complex](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/ClassifyingSpace/PresentationComplex.html#TauCeti.PresentationComplex.fundamentalGroupMulEquiv) is the presented group. Not found: the kernel of π₁(X) → π₁(Y) as the normal closure of the attaching loops, for arbitrary X (Hatcher 1.26).
- **Layer 3** has twisted excision and Mayer–Vietoris. Not found: compatibility of twisted subdivision and excision with the connecting maps of pairs.
- **Layer 4** has cofibrations, cellular approximation (of homotopies too), CW approximation, and cellular-singular agreement with twisted coefficients. Remaining: the n-connected CW models of §4.10 (only the delayed stages exist) and the chain-level comparison of §4.3.
- **Layer 5** has Künneth, Wang and transfer, and both Serre sequences over any base, with second pages, convergence, naturality and comparison theorems. Cohomological E₂ products exist through Dress's model. Not found: the field-coefficient E₂ algebra H*(B; k) ⊗ H*(F; k), Cartan–Leray, and Euler multiplicativity from the Serre sequence.
- **Layer 6** has cup, cap and cross products, universal coefficients, constant-coefficient Poincaré and Lefschetz duality, and [the nonsingular linking form](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cohomology/CompactSupport/Duality/LinkingForm.html#TauCeti.HomologicalOrientation.bijective_linkingForm). Missing: twisted and compact-triad duality, the RP³ and lens-space linking checks, and the boundary-degree form of the product-ball intersection.
- **Layer 7** has Euler–Poincaré with local coefficients, the product formula, cover multiplicativity and open-cover additivity. Not found: the fibre-bundle formula and additivity over cellular stratifications.
- **Layer 8** has relative homotopy, absolute and relative Hurewicz, and both forms of Whitehead. The realization unit is [bijective on components](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialSet/Realization/PiZero.html#SSet.bijective_mapπ₀_unit) only. Sphere recognition and ordinary representability were not found.

## The frontier

- **The E₂ algebra over a field (§5.5)**: remaining is the natural graded-algebra identification E₂ ≅ H*(B; k) ⊗ H*(F; k) for a simply connected base with finite-dimensional fibre cohomology.
- **The fibre-bundle Euler formula (§7.2)**: χ(E) = χ(B)·χ(F) needs the second page counted over a field on a finite CW base.
- **The realization-unit theorem (§8.2)**: the simplicial groundwork is in place. Remaining: bijectivity on πₙ for every n ≥ 1.
- **The 2-cell kernel theorem (§1.7)**: the kernel of π₁(X) → π₁(Y) as the normal closure of the attaching loops for arbitrary X, and from it the wedge presentation.
- **Twisted Poincaré duality and n-connected CW models (§§6.4, 4.10)**: twisted and compact-triad duality are not proved; the colimit model of a pair and its uniqueness rel A remain, and sphere recognition (§8.5) waits on them.
