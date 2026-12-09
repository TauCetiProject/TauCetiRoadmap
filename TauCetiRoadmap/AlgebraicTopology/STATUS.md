<!--tauceti-status:v1 {"roadmap":"AlgebraicTopology","to_sha":"361a4daea5a01a67273ff123fe71259c58ad4eb4","ts":"2026-12-07T06:26:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the reduced reference class of the zero-sphere S0 in section 2.5","state":"partial"},{"id":"Layer 3","remaining":"not established: compatibility of twisted subdivision and excision with pair connecting maps, and the section 3.5 sphere Mayer-Vietoris checks","state":"partial"},{"id":"Layer 4","remaining":"chain-level and local-coefficient cellular-singular comparison; sections 4.9-4.10 not established here","state":"partial"},{"id":"Layer 5","remaining":"Kunneth edge maps and collapse corollaries, Cartan-Leray spectral sequence, and the remaining Serre applications","state":"partial"},{"id":"Layer 6","remaining":"twisted and compact-triad Poincare-Lefschetz duality, nonsingularity and symmetry of linking forms, boundary-degree product-ball intersection","state":"partial"},{"id":"Layer 7","remaining":"fibre-bundle multiplicativity, requiring the Serre spectral sequence","state":"partial"},{"id":"Layer 8","remaining":"general relative Hurewicz, homological and proper Whitehead, free C_p x C_p actions on the circle; sections 8.8-8.16 largely unassessed","state":"partial"}],"readme_sha":"dbbb937c797a9b6db27293dfa10df4d3768aab95744ce073b4fb0022de7da4e9","roadmap":"AlgebraicTopology","to_sha":"361a4daea5a01a67273ff123fe71259c58ad4eb4"}-->
# Status: AlgebraicTopology

This file documents the status of the AlgebraicTopology roadmap up until `361a4da` (2026-12-07T06:26:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, van Kampen through the fundamental groupoid, is done. Layer 2 lacks only the reduced reference class of S⁰. Poincaré duality for every oriented manifold, absolute Hurewicz, Whitehead, the Künneth spectral sequence and the non-freeness of ℤ/p × ℤ/p actions on spheres other than the circle are proved. Layers 3–8 are partial. Still open are twisted and compact-triad duality, relative Hurewicz, the Cartan–Leray package and most of §§8.8–8.16.

### Named results

- **Poincaré duality**: for a homologically oriented manifold without boundary, of any size, capping with fundamental classes gives a bijection Hᵖ_c(M; L) → H_q(M; L) for p + q = n. For compact M this is cap product with [M], and Lefschetz duality for compact spaces with a collared boundary follows (`TauCeti.HomologicalOrientation.bijective_dualityMap`).
- **The Hurewicz theorem**: for an (n+1)-connected space in any universe, π_{n+2}(X) → H_{n+2}(X; ℤ) is bijective ([`HomotopyGroup.bijective_hurewicz_ulift`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Homotopy/Hurewicz/Absolute.html#HomotopyGroup.bijective_hurewicz_ulift)).
- **The Künneth spectral sequence**: over a commutative ring, E²_{p,q} = ⨁_{i+j=q} Tor_p(Hᵢ(X), Hⱼ(Y)) converges to H_{p+q}(X × Y) ([`TopCat.singularKunnethSpectralSequence`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/Kunneth/SpectralSequence.html#TopCat.singularKunnethSpectralSequence)).
- **Free actions on spheres**: for a prime p and n ≠ 1, no continuous action of ℤ/p × ℤ/p on Sⁿ is free. The proof shows that a free action of a finite group G on Sⁿ, n ≥ 2, forces rank H_{n+1}(BG) ≤ 1 ([`TauCeti.exists_ne_one_smul_eq_self_sphere`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Sphere/FreeAction.html#TauCeti.exists_ne_one_smul_eq_self_sphere)).
- **The classification of pointed covers**: over a locally path-connected, semilocally simply connected base, pointed connected covers are equivalent to the poset of subgroups of π₁ ([`TauCeti.exists_pointedConnectedCover_equivalence`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/UniversalCover/Classification/Pointed/Equivalence.html#TauCeti.exists_pointedConnectedCover_equivalence)).

### Notable definitions and infrastructure

- **The manifold duality map**: D_M: Hᵖ_c(M; L) → H_q(M; L) is natural for open inclusions, compatible with both Mayer–Vietoris sequences and continuous along directed unions. ([`TauCeti.HomologicalOrientation.dualityMap`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cohomology/CompactSupport/Duality/Basic.html#TauCeti.HomologicalOrientation.dualityMap)).
- **Constant local systems**: twisted homology with a constant system is ordinary singular homology, naturally in the module and the space. ([`TauCeti.LocalCoefficientSystem.twistedHomologyConstantIso`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/Twisted/Constant/Basic.html#TauCeti.LocalCoefficientSystem.twistedHomologyConstantIso)).
- **CW structure on simplicial realizations**: there is one cell for each nondegenerate simplex, with characteristic maps built from an explicit radial homeomorphism from the cube onto the simplex. ([`SSet.simplicialRealizationCW`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/SimplicialSet/Realization/CWComplex.html#SSet.simplicialRealizationCW)).

### Roadmap coverage

- **Layer 1** is done.
- **Layer 2** is partial. §2.5 lacks the reduced reference class of S⁰. Relative chains are identified with the cokernel naturally in maps of pairs, the twisted triple sequence is natural under maps of triples, and twisted homology with a constant system is ordinary homology.
- **Layer 3** has twisted subdivision in absolute and relative forms, small chains, excision and Mayer–Vietoris. Compatibility with the pair connecting maps and the §3.5 sphere checks are not established here.
- **Layer 4** has cellular homology, cofibrations with the tower homotopy equivalence, the simplicial-realization CW structure and products in compactly generated spaces. It lacks the chain-level and local-coefficient cellular–singular comparison, and §§4.9–4.10 are not established here.
- **Layer 5** has Künneth with its spectral sequence, transfer, torus homology, Čech descent and §5.8. The Künneth edge maps and collapse corollaries and the Cartan–Leray sequence remain.
- **Layer 6** has cup and cap products, the universal coefficient theorem over a field, Poincaré and Lefschetz duality with constant coefficients, a torsion linking pairing and product-ball intersection. It lacks twisted and compact-triad duality, nonsingularity and symmetry of linking, and the boundary-degree form.
- **Layer 7** lacks only bundle multiplicativity.
- **Layer 8** has absolute and rational Hurewicz, Whitehead, highly connected relative Hurewicz, and §8.15 apart from the circle and the X̃ × Bπ₁X comparison. The rest of §§8.8–8.16 is unassessed.

## The frontier

- **Künneth edge maps and collapse**: the Tor₀ ≅ ⊗ identification and the edge maps into the abutment exist. Identifying the edge map with the cross-product Künneth map, and deriving the collapse corollaries under flatness or projectivity, remain.
- **Linking forms on closed manifolds (§6.5)**: Poincaré duality is now available. What remains is to prove that the torsion pairing is nonsingular and satisfies λ_i(x,y) = (−1)^{(i+1)(n−i)} λ_{n−i−1}(y,x).
- **Twisted and compact-triad Poincaré–Lefschetz duality (§6.4)**: duality still has to be extended to local systems twisted by the orientation sheaf and to compact triads. The triad form needs collars from GeometricTopology.
- **The circle and X̃ × Bπ₁X (§8.15)**: free actions on S¹ still need handling through the cyclic deck group. It also remains to show that X and X̃ × Bπ₁X are not homotopy equivalent when π₁ has torsion.
- **Relative Hurewicz and homological Whitehead**: the remaining step is injectivity for an (n−1)-connected pair with a simply connected subspace, which then applies to the mapping cylinder.
