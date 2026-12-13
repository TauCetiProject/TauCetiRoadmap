<!--tauceti-status:v1 {"roadmap":"AlgebraicTopology","to_sha":"8453fb126bc6f14a5039f4d693dbc5151fc61306","ts":"2026-12-12T13:41:50Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"compatibility of twisted subdivision and excision with pair connecting maps; the section 3.5 sphere Mayer-Vietoris checks","state":"partial"},{"id":"Layer 4","remaining":"chain-level cellular-singular comparison, realization of products (4.9), CW approximation of arbitrary spaces and pairs (4.10)","state":"partial"},{"id":"Layer 5","remaining":"Kunneth spectral-sequence edge maps and collapse corollaries, Cartan-Leray spectral sequence, remaining Serre applications","state":"partial"},{"id":"Layer 6","remaining":"twisted and compact-triad Poincare-Lefschetz duality, nonsingularity and symmetry of linking forms, boundary-degree product-ball form","state":"partial"},{"id":"Layer 7","remaining":"fibre-bundle Euler formula via the Serre spectral sequence; cellular-stratification additivity","state":"partial"},{"id":"Layer 8","remaining":"relative Hurewicz with simply connected subspace, homological Whitehead, the circle in 8.15; most of 8.8-8.16 not established here","state":"partial"}],"readme_sha":"1a38899e1b9e973bb226319160765a30c40d05ed71ec8330c1790cbdd96ae995","roadmap":"AlgebraicTopology","to_sha":"8453fb126bc6f14a5039f4d693dbc5151fc61306"}-->
# Status: AlgebraicTopology

This file documents the status of the AlgebraicTopology roadmap up until `8453fb1` (2026-12-12T13:41:50Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are done: van Kampen through the fundamental groupoid, and relative and twisted singular homology with their coordinate reference classes. Poincaré duality for oriented manifolds, absolute Hurewicz, the Künneth spectral sequence and graded commutativity of the cup product are proved. Layers 3–8 are partial. Still open are twisted and compact-triad duality, relative Hurewicz in its general form, homological Whitehead, the fibre-bundle Euler formula and most of §§8.8–8.16.

### Named results

- **Poincaré duality**: for a homologically oriented manifold without boundary, of any size, the duality map Hᵖ_c(M; L) → H_q(M; L) is bijective for p + q = n. For compact M this is cap product with [M] ([`TauCeti.HomologicalOrientation.bijective_dualityMap`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cohomology/CompactSupport/Duality/Manifold.html#TauCeti.HomologicalOrientation.bijective_dualityMap)).
- **The Hurewicz theorem**: for an (n+1)-connected space in any universe, π_{n+2}(X) → H_{n+2}(X; ℤ) is bijective ([`HomotopyGroup.bijective_hurewicz_ulift`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Homotopy/Hurewicz/Absolute.html#HomotopyGroup.bijective_hurewicz_ulift)).
- **The Künneth spectral sequence**: over a commutative ring, E²_{p,q} = ⨁_{i+j=q} Tor_p(Hᵢ(X), Hⱼ(Y)) converges to H_{p+q}(X × Y) ([`TopCat.singularKunnethSpectralSequence`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/Kunneth/SpectralSequence.html#TopCat.singularKunnethSpectralSequence)).
- **Graded commutativity of the cup product**: b ⌣ a = (−1)^{pq} a ⌣ b on singular cohomology ([`TopCat.singularCup_gradedComm`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cohomology/GradedCommutativity.html#TopCat.singularCup_gradedComm)).
- **Free actions on spheres**: for a prime p and n ≠ 1, no continuous action of ℤ/p × ℤ/p on Sⁿ is free ([`TauCeti.exists_ne_one_smul_eq_self_sphere`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Sphere/FreeAction.html#TauCeti.exists_ne_one_smul_eq_self_sphere)).

### Notable definitions and infrastructure

- **Relative homotopy groups**: π_{n+1}(X, A, a₀) is defined by relative cubes. It is a group for n ≥ 1 and abelian for n ≥ 2, and the long exact sequence of the pair is exact. Relative Hurewicz is built on it ([`TauCeti.RelHomotopyGroup`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Homotopy/Relative/Basic.html#TauCeti.RelHomotopyGroup)).
- **The manifold duality map**: D_M is natural for open inclusions, compatible with both Mayer–Vietoris sequences and continuous along directed unions ([`TauCeti.HomologicalOrientation.dualityMap`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cohomology/CompactSupport/Duality/Basic.html#TauCeti.HomologicalOrientation.dualityMap)).
- **Cellular homology with local coefficients**: it is identified with twisted singular homology naturally in maps and coefficients. It feeds twisted Euler–Poincaré ([`TauCeti.twistedCellularSingularHomologyIso`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cellular/LocalCoefficients/Homology.html#TauCeti.twistedCellularSingularHomologyIso)).

### Roadmap coverage

- **Layers 1 and 2** are done. §2.5 now has the [zero-sphere reference class](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/CoordinateSphere.html#TauCeti.coordinateSphereZeroClass).
- **Layer 3** has twisted subdivision, small chains, excision and Mayer–Vietoris. Compatibility of twisted subdivision and excision with the pair connecting maps, and the §3.5 sphere checks, were not found in the tree.
- **Layer 4** has cellular homology, including its local-coefficient comparison, along with cofibrations, the simplicial-realization CW structure and CW approximation of path-connected spaces. Three items are missing: the chain-level cellular–singular comparison, the §4.9 realization-product homeomorphism, and §4.10's approximation of arbitrary spaces and pairs.
- **Layer 5** has Künneth with its spectral sequence, transfer, torus homology, Čech descent and §5.8. The spectral-sequence edge maps and collapse corollaries remain, as do the Cartan–Leray sequence and the remaining Serre applications.
- **Layer 6** has cup, cap and cross products, graded commutativity, the universal coefficient theorem over a field, Poincaré and Lefschetz duality with constant coefficients, a torsion linking pairing and product-ball intersection. It lacks twisted and compact-triad duality, nonsingularity and symmetry of linking, and the boundary-degree form.
- **Layer 7** has Euler–Poincaré with local coefficients and the Euler values and additivity it relies on. The fibre-bundle formula and cellular-stratification additivity remain.
- **Layer 8** has relative homotopy groups, absolute and rational Hurewicz, Whitehead for weak equivalences, relative Hurewicz for highly connected spaces, and §8.15 apart from the circle. Relative Hurewicz with only a simply connected subspace and homological Whitehead remain. Much of §§8.8–8.16, including representability, is not established here.

## The frontier

- **Relative Hurewicz and homological Whitehead (§8.4)**: surjectivity holds, and so does bijectivity when A and X are both highly connected. Still needed is the isomorphism for an (n−1)-connected pair whose subspace is only simply connected. Applied to the mapping cylinder, it gives homological Whitehead.
- **CW approximation of every space (§4.10)**: path-connected spaces are approximated, with lifts unique up to homotopy. Still needed are `exists_cwApproximation` for spaces that are not path connected, the pair form and the n-connected CW models.
- **Linking forms on closed manifolds (§6.5)**: the torsion pairing exists, and Poincaré duality is available. Still needed are its nonsingularity and the symmetry λ_i(x,y) = (−1)^{(i+1)(n−i)} λ_{n−i−1}(y,x).
- **Twisted and compact-triad Poincaré–Lefschetz duality (§6.4)**: duality has to be extended to local systems twisted by the orientation character, and to compact triads. The triad form needs collars from GeometricTopology.
- **The circle in §8.15**: free ℤ/p × ℤ/p actions on S¹ still have to be excluded, through the cyclic deck group, before the README's statement holds for every n ≥ 0.
