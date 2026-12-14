<!--tauceti-status:v1 {"roadmap":"AlgebraicTopology","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696","ts":"2026-12-13T16:46:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"compatibility of twisted subdivision and excision with pair connecting maps; the section 3.5 sphere Mayer-Vietoris checks","state":"partial"},{"id":"Layer 4","remaining":"n-connected CW models (Hatcher 4.15, 4.17, 4.19), chain-level cellular-singular comparison, realization of products without local compactness (4.9)","state":"partial"},{"id":"Layer 5","remaining":"Kunneth spectral-sequence edge maps and collapse corollaries, Cartan-Leray spectral sequence, remaining Serre applications","state":"partial"},{"id":"Layer 6","remaining":"twisted and compact-triad Poincare-Lefschetz duality, nonsingularity and symmetry of linking forms, boundary-degree product-ball form","state":"partial"},{"id":"Layer 7","remaining":"fibre-bundle Euler formula via the Serre spectral sequence; cellular-stratification additivity","state":"partial"},{"id":"Layer 8","remaining":"relative Hurewicz with simply connected subspace, homological Whitehead, realization unit on pi_n, the circle in 8.15, ordinary representability","state":"partial"}],"readme_sha":"1a38899e1b9e973bb226319160765a30c40d05ed71ec8330c1790cbdd96ae995","roadmap":"AlgebraicTopology","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696"}-->
# Status: AlgebraicTopology

This file documents the status of the AlgebraicTopology roadmap up until `2e5ce2b` (2026-12-13T16:46:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 (van Kampen, relative and twisted singular homology) are done. Layers 3–8 are partial, with Poincaré duality, absolute Hurewicz and Whitehead's theorem among their results. Still open: twisted duality, relative Hurewicz with only a simply connected subspace, homological Whitehead, the fibre-bundle Euler formula and much of §§8.8–8.16.

### Named results

- **Poincaré duality**: for a homologically oriented manifold without boundary, the duality map Hᵖ_c(M; L) → H_q(M; L) is bijective for p + q = n ([`TauCeti.HomologicalOrientation.bijective_dualityMap`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cohomology/CompactSupport/Duality/Manifold.html#TauCeti.HomologicalOrientation.bijective_dualityMap)).
- **The Hurewicz theorem**: for an (n+1)-connected space in any universe, π_{n+2}(X) → H_{n+2}(X; ℤ) is bijective ([`HomotopyGroup.bijective_hurewicz_ulift`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Homotopy/Hurewicz/Absolute.html#HomotopyGroup.bijective_hurewicz_ulift)).
- **Whitehead's theorem**: a weak homotopy equivalence between spaces of CW type is a homotopy equivalence ([`ContinuousMap.IsWeakHomotopyEquivalence.homotopyEquiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Homotopy/Whitehead.html#ContinuousMap.IsWeakHomotopyEquivalence.homotopyEquiv)).
- **The Künneth spectral sequence**: over a commutative ring, E²_{p,q} = ⨁_{i+j=q} Tor_p(Hᵢ(X), Hⱼ(Y)) converges to H_{p+q}(X × Y) ([`TopCat.singularKunnethSpectralSequence`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/Kunneth/SpectralSequence.html#TopCat.singularKunnethSpectralSequence)).
- **Multiplicativity of the Euler characteristic**: χ(X × Y) = χ(X)·χ(Y) for spaces of finite CW type, so every torus has Euler characteristic zero ([`TauCeti.eulerChar_prod`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cellular/EulerCharacteristic/Product.html#TauCeti.eulerChar_prod), [`TauCeti.eulerChar_torus`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cellular/EulerCharacteristic/Torus.html#TauCeti.eulerChar_torus)).

### Notable definitions and infrastructure

- **Relative homotopy groups**: π_{n+1}(X, A, a₀) is built from relative cubes. It has an exact long sequence, the compression lemma and base-point change. For simply connected A, maps of pairs (I × Iⁿ, ∂) → (X, A) have a [well-defined class](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Homotopy/Relative/Pair/Class.html#TauCeti.RelHomotopyGroup.pairClass) compatible with concatenation ([`TauCeti.RelHomotopyGroup`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Homotopy/Relative/Basic.html#TauCeti.RelHomotopyGroup)).
- **Serre fibrations**: these are defined by homotopy lifting against disks and are stable under base change and products. Covering maps and fibre-bundle projections are examples. Layers 5 and 7 build on them ([`TauCeti.TopCat.serreFibrations`](https://taucetiproject.org/docs/TauCeti/Topology/Homotopy/SerreFibration/Basic.html#TauCeti.TopCat.serreFibrations)).
- **CW approximation of every space**: built from approximations of the path components, with lifts unique up to homotopy, so CW-type hypotheses apply to arbitrary spaces ([`TauCeti.sigmaCWApproximation`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Homotopy/CWApproximation/Sigma.html#TauCeti.sigmaCWApproximation)).

### Roadmap coverage

- **Layers 1 and 2** are done.
- **Layer 3** has twisted subdivision, small chains, excision, and a Mayer–Vietoris sequence whose connecting maps are natural, both absolutely and for pairs. Not found: compatibility of twisted subdivision and excision with the pair connecting maps, and the §3.5 sphere checks.
- **Layer 4** has cofibrations, the simplicial-realization CW structure, CW approximation of spaces and pairs, and [cellular homology equal to singular homology](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cellular/Comparison.html#TauCeti.cellularSingularHomologyIso) in every dimension once sequential colimits are exact, with a local-coefficient version. Three items remain: §4.10's n-connected CW models (Hatcher 4.15, 4.17, 4.19), the chain-level comparison, and a §4.9 realization product without local compactness.
- **Layer 5** has Künneth with its spectral sequence, Serre fibrations, transfer, the torus, the Wang sequence, Čech descent and §5.8. For a finite quotient covering with |G| invertible, the base's homology is the invariants and the coinvariants of the total space's. Three items remain: the spectral-sequence edge maps and collapse corollaries, the Cartan–Leray sequence, and the remaining Serre applications.
- **Layer 6** has cup, cap and cross products, graded commutativity, and the universal coefficient theorem over hereditary rings with its splitting. It also has constant-coefficient Poincaré and Lefschetz duality, a torsion linking pairing and product-ball intersection. It lacks twisted and compact-triad duality, nonsingularity and symmetry of linking, and the boundary-degree form.
- **Layer 7** has Euler–Poincaré with local coefficients, the product formula, the standard values, cover multiplicativity and open-cover additivity. The fibre-bundle formula and cellular-stratification additivity remain.
- **Layer 8** has relative homotopy groups, the Kan comparison of §8.2, absolute and rational Hurewicz, Whitehead's theorem, relative Hurewicz for highly connected spaces, and §8.15 apart from the circle. The realization unit is proved bijective only on components, and ordinary representability was not found.

## The frontier

- **Relative Hurewicz and homological Whitehead (§8.4)**: the relative map is surjective, and it is [bijective when A and X are highly connected](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Homotopy/Hurewicz/Relative.html#TauCeti.RelHomotopyGroup.bijective_hurewicz_of_subsingleton_homotopyGroup). What remains is the isomorphism for an (n−1)-connected pair whose subspace is only simply connected. Applying it to the mapping cylinder gives homological Whitehead.
- **The fibre-bundle Euler formula (§7.2)**: bundle projections are now Serre fibrations. Still needed is χ(E) = χ(B)·χ(F) through the homological Serre sequence over a field.
- **The realization unit on homotopy groups (§8.2)**: the unit K → Sing|K| is bijective on components. The πₙ isomorphisms for Kan K remain.
- **n-connected CW models (§4.10)**: approximation of spaces and pairs is done. Still needed are Hatcher's n-connected models of a pair (X, A) with A a CW complex, their uniqueness rel A, and the n-connected-pair form.
- **Linking forms on closed manifolds (§6.5)**: the torsion pairing exists, and Poincaré duality is available. Still needed are its nonsingularity and the symmetry λ_i(x,y) = (−1)^{(i+1)(n−i)} λ_{n−i−1}(y,x).
