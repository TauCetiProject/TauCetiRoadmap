<!--tauceti-status:v1 {"roadmap":"AlgebraicTopology","to_sha":"065d36b321dbe968ff5cf845f6f55a8cce0ac8b9","ts":"2026-12-17T07:28:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"compatibility of twisted subdivision and excision with pair connecting maps; the section 3.5 sphere Mayer-Vietoris checks","state":"partial"},{"id":"Layer 4","remaining":"n-connected CW models (Hatcher 4.15, 4.17, 4.19); chain-level cellular-singular comparison","state":"partial"},{"id":"Layer 5","remaining":"Serre second page for Serre fibrations beyond row and column zero, Kunneth edge maps and collapse, Cartan-Leray, remaining Serre applications","state":"partial"},{"id":"Layer 6","remaining":"twisted and compact-triad Poincare-Lefschetz duality, nonsingularity of the linking form, boundary-degree product-ball form","state":"partial"},{"id":"Layer 7","remaining":"fibre-bundle Euler formula; cellular-stratification additivity","state":"partial"},{"id":"Layer 8","remaining":"relative Hurewicz with simply connected subspace, homological Whitehead, realization unit on pi_n, the circle in 8.15, ordinary representability","state":"partial"}],"readme_sha":"11b21f4319238783302555680984d0930b80eb5427966cd7e39dbcc862c2ff76","roadmap":"AlgebraicTopology","to_sha":"065d36b321dbe968ff5cf845f6f55a8cce0ac8b9"}-->
# Status: AlgebraicTopology

This file documents the status of the AlgebraicTopology roadmap up until `065d36b` (2026-12-17T07:28:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 (van Kampen, relative and twisted singular homology) are done. Layers 3–8 are partial. Their results include Poincaré duality, Hurewicz, Whitehead, cellular approximation and the Serre spectral sequence. Still open: twisted duality, nonsingularity of the linking form, relative Hurewicz when the subspace is only simply connected, homological Whitehead, the fibre-bundle Euler formula and much of §§8.8–8.16.

### Named results

- **Poincaré duality**: for a homologically oriented manifold without boundary, the duality map Hᵖ_c(M; L) → H_q(M; L) is bijective for p + q = n ([`TauCeti.HomologicalOrientation.bijective_dualityMap`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cohomology/CompactSupport/Duality/Manifold.html#TauCeti.HomologicalOrientation.bijective_dualityMap)).
- **The Hurewicz theorem**: for an (n+1)-connected space in any universe, π_{n+2}(X) → H_{n+2}(X; ℤ) is bijective ([`HomotopyGroup.bijective_hurewicz_ulift`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Homotopy/Hurewicz/Absolute.html#HomotopyGroup.bijective_hurewicz_ulift)).
- **Whitehead's theorem**: a weak homotopy equivalence between spaces of CW type is a homotopy equivalence ([`ContinuousMap.IsWeakHomotopyEquivalence.homotopyEquiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Homotopy/Whitehead.html#ContinuousMap.IsWeakHomotopyEquivalence.homotopyEquiv)).
- **The cellular approximation theorem**: every map of CW complexes is homotopic to a cellular map, relative to the base for relative CW complexes (Hatcher, Theorem 4.8) ([`TauCeti.exists_isCellular_homotopicRel`](https://taucetiproject.org/docs/TauCeti/Topology/CWComplex/Classical/CellularApproximation.html#TauCeti.exists_isCellular_homotopicRel)).
- **Convergence of the Serre spectral sequence**: for a Serre fibration over a CW complex, the spectral sequence of the skeletal filtration converges strongly to the homology of the total space ([`TauCeti.TopCat.serreSpectralSequencePageXIsoGraded`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/Fibration/Convergence.html#TauCeti.TopCat.serreSpectralSequencePageXIsoGraded)).

### Notable definitions and infrastructure

- **The linking form**: on a closed oriented manifold of dimension i + j + 1, [the linking form](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cohomology/CompactSupport/Duality/LinkingForm.html#TauCeti.HomologicalOrientation.linkingForm) pairs torsion in Hᵢ and Hⱼ into ℚ/ℤ through Poincaré duality on torsion and a Bockstein lift. It obeys [the symmetry law](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cohomology/CompactSupport/Duality/LinkingForm.html#TauCeti.HomologicalOrientation.linkingForm_symm) λ(x, y) = (−1)^((i+1)(j+1)) λ(y, x) required by §6.5.
- **Relative homotopy groups and the relative Hurewicz homomorphism**: The [relative Hurewicz homomorphism](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Homotopy/Relative/Hurewicz.html#TauCeti.RelHomotopyGroup.hurewiczHom) extends the absolute one and is the starting point for the relative Hurewicz isomorphism.
- **The local homology system**: on a manifold the groups Hₖ(M, M ∖ {x}) form a [functor on the fundamental groupoid](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/LocalHomology/System.html#TauCeti.localHomologySystem). Homological orientations and duality are built on it.

### Roadmap coverage

- **Layers 1 and 2** are done.
- **Layer 3** has twisted subdivision, the small-chain theorem with local coefficients, excision, and natural Mayer–Vietoris sequences, absolute and for pairs. Not found: compatibility of twisted subdivision and excision with the pair connecting maps, and the §3.5 sphere checks.
- **Layer 4** has cofibrations, cellular approximation, CW approximation of spaces and pairs, [cellular homology equal to singular homology](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cellular/Comparison.html#TauCeti.cellularSingularHomologyIso) and the §4.9 product comparison. Remaining: §4.10's n-connected CW models (Hatcher 4.15, 4.17, 4.19) and the chain-level comparison of §4.3.
- **Layer 5** has Künneth with its spectral sequence, Serre fibrations and their convergent spectral sequence, transfer, the Wang sequence, Čech descent, and finite-cover invariants and coinvariants. The full second page H_p(B; H_q(F)) was found only for Hurewicz fibrations, and in row and column zero for Serre fibrations. Remaining: Künneth edge maps and collapse corollaries, Cartan–Leray, and the remaining Serre applications.
- **Layer 6** has cup, cap and cross products, universal coefficients, constant-coefficient Poincaré and Lefschetz duality, product orientations, the linking form with its symmetry, product-ball intersection and the Lusternik–Schnirelmann bounds. Missing: twisted and compact-triad duality, nonsingularity of linking, and the boundary-degree form.
- **Layer 7** has Euler–Poincaré with local coefficients, the [product formula](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cellular/EulerCharacteristic/Product.html#TauCeti.eulerChar_prod), cover multiplicativity and open-cover additivity. The fibre-bundle formula and cellular-stratification additivity were not found.
- **Layer 8** has relative homotopy groups, the Kan comparison of §8.2, absolute and rational Hurewicz, Whitehead's theorem, relative Hurewicz for highly connected pairs, and §8.15 apart from the circle. The realization unit is bijective only on components, and ordinary representability was not found.

## The frontier

- **Relative Hurewicz and homological Whitehead (§8.4)**: the relative map is [bijective when A and X are highly connected](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Homotopy/Hurewicz/Relative.html#TauCeti.RelHomotopyGroup.bijective_hurewicz_of_subsingleton_homotopyGroup). The isomorphism for an (n−1)-connected pair with only a simply connected subspace remains, and homological Whitehead would follow through the mapping cylinder.
- **Nonsingularity of the linking form (§6.5)**: the form, its Bockstein formula and its symmetry are in place. Nonsingularity, via universal coefficients and divisibility of ℚ/ℤ, and the RP³ and lens-space checks remain.
- **The fibre-bundle Euler formula (§7.2)**: the Serre spectral sequence now converges over CW bases. χ(E) = χ(B)·χ(F) still needs the second page identified for Serre fibrations over a field and the Euler count through the pages.
- **n-connected CW models (§4.10)**: approximation of spaces and pairs and cellular approximation are done. Hatcher's n-connected models of (X, A), their uniqueness rel A, and the n-connected-pair form remain.
- **The realization unit on homotopy groups (§8.2)**: K → Sing|K| is bijective on components. The πₙ isomorphisms for Kan K remain.
