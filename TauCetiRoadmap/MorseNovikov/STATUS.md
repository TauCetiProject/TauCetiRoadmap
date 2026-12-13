<!--tauceti-status:v1 {"roadmap":"MorseNovikov","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f","ts":"2026-12-13T02:42:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"universal-abelian identification of the Klein-bottle cover and compactified cutoff trajectory spaces with orientation and gluing","state":"partial"},{"id":"Layer 3","remaining":"the Novikov differential, continuation maps, the completed Morse-cellular comparison and top-degree vanishing","state":"partial"},{"id":"Layer 4","remaining":"determinant-line multiplicativity, period-order topology on total-quotient components with deck torsion, subdivision invariance, Novikov inequalities","state":"partial"},{"id":"Layer 5","remaining":"the local index on transverse sections and finiteness of closed orbits below each cutoff","state":"partial"},{"id":"Layer 6","remaining":"the general signed Lefschetz formula, the dynamical invariant and its bifurcations, cutoff limits, and the mapping-torus, circle and surgery calculations","state":"partial"},{"id":"Layer 7","remaining":"Poincare-Hopf in rational Betti form, Euler chains, determinant volumes and the refined equality","state":"partial"}],"readme_sha":"2fcd52b70e86d6e55bc51a9c3efb6cf9c9336867e8906d86a8619557e047615c","roadmap":"MorseNovikov","to_sha":"7b8485ad8edc8ff2f9cb318fdef0573ad2cc3e0f"}-->
# Status: MorseNovikov

This file documents the status of the MorseNovikov roadmap up until `7b8485a` (2026-12-13T02:42:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1, the period-controlled completion, is done. The torsion and zeta algebra (Layers 4 and 5) and the algebraic side of the mapping-torus example are nearly complete. Poincaré–Hopf is proved in general. Nothing geometric feeds torsion or zeta yet, and the Novikov complex, the dynamical invariant and the main equality have not begun.

### Named results

- **The Poincaré–Hopf theorem** — on a compact boundaryless manifold, orientable or not, the indices of a C¹ vector field with nondegenerate zeros sum to the Euler characteristic, proved through the fixed-point index of the identity ([`finsum_zeroSign_eq_eulerChar`](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/VectorField/PoincareHopf.html#TauCeti.finsum_zeroSign_eq_eulerChar)).
- **Milnor's multiplicativity theorem** — for a short exact sequence of based complexes with homology bases, the middle torsion is the product of the outer torsions and the torsion of the long exact homology sequence, with an explicit sign ([`reidemeisterTorsionWithHomology_eq_mul_of_shortExact`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ReidemeisterTorsion/HomologySequence.html#HomologicalComplex.reidemeisterTorsionWithHomology_eq_mul_of_shortExact)).
- **The product formula and integrality of the orbit zeta function** — when the signs of the iterates of each orbit form a geometric sequence, the zeta function is an Euler product over primitive orbits, so its coefficients are integers ([`orbitZeta_eq_mapRingHom_eulerProduct`](https://taucetiproject.org/docs/TauCeti/RingTheory/NovikovSeries/OrbitZeta/Basic.html#TauCeti.NovikovSeries.orbitZeta_eq_mapRingHom_eulerProduct)).
- **The Hopf trace formula in determinant form** — on a bounded complex, the alternating products of det(1−tφ) on chains and on homology agree ([`finprod_det_one_sub_smul_f_zpow_eq_finprod_homologyMap`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ModuleCat/HopfTrace.html#ChainComplex.finprod_det_one_sub_smul_f_zpow_eq_finprod_homologyMap)).
- **Torsion of the algebraic mapping torus** — over a field, when det(1−tφ) is nonzero in every degree, the torsion of the mapping cone of 1−tφ is computed ([`reidemeisterTorsion_homotopyCofiber_id_sub_smul`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ReidemeisterTorsion/MappingTorus.html#HomologicalComplex.reidemeisterTorsion_homotopyCofiber_id_sub_smul)).

### Notable definitions and infrastructure

- **Componentwise torsion and its ambiguity.** [`componentwiseReidemeisterTorsion`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ReidemeisterTorsion/Componentwise/Basic.html#HomologicalComplex.componentwiseReidemeisterTorsion) is computed one field component at a time and vanishes exactly on the components that are not acyclic. [`TorsionClass`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ReidemeisterTorsion/Ambiguity.html#TauCeti.TorsionClass) is its target modulo signs and deck monomials, where the main equality will live.
- **The period-kernel cover.** For every real class, including one with dense periods, a component of the space of local primitives covers the manifold, and [its deck group is the group of periods](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/DeRham/PrimitiveSpace.html#TauCeti.PrimitiveSpace.componentDeckEquiv).
- **Based cellular chains over the group ring.** The cellular complex of a regular cover is a ℤ-indexed complex over R[G], based by lifted cells. [Its differential matrices are the equivariant incidence matrices](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cellular/GroupRing.html#TauCeti.toMatrix_cellularChainComplexGroupRing_d), the form the completed cellular complex needs.

### Roadmap coverage

Layer 1 is done. Layers 2 through 7 are partial.

- **Layer 2** has Morse one-forms, periods, the period-kernel cover, trajectory energy and length bounds, and the Klein bottle's ℤ × ℤ/2 cover with its exact pulled-back form. It lacks the universal-abelian identification of that cover and the cutoff trajectory spaces.
- **Layer 3** has the based equivariant cellular complex but not the Novikov differential, continuation, the completed comparison or top-degree vanishing.
- **Layer 4** has scalar torsion with its basis-change, mapping-cone and Milnor formulas, total-quotient components, and a [determinant readout](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/ReidemeisterTorsion/DeterminantLine.html#ChainComplex.parityFoldDetLineEquiv) that agrees with torsion up to sign. It lacks determinant-line multiplicativity, the period-order topology on components when the deck group has torsion, subdivision invariance and the Novikov inequalities.
- **Layer 5** has the zeta algebra but no local index on transverse sections and no finiteness of orbits.
- **Layer 6** has the Hopf trace formula, the algebraic mapping-torus torsion and the Lefschetz sign. The [fixed-point index equals the signed fixed-point count](https://taucetiproject.org/docs/TauCeti/Geometry/Manifold/FixedPointIndex/Basic.html#TauCeti.globalFixedPointIndex_eq_finsum_sign_det) when all fixed points are nondegenerate, and the index equals the Lefschetz number for [simplicial maps](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Singular/LefschetzNumber/Hopf.html#PreAbstractSimplicialComplex.SimplicialMap.intCast_globalFixedPointIndex_realizationMap_eq_lefschetzNumber). The general signed formula is still missing.
- **Layer 7** has Poincaré–Hopf, but not Euler chains, determinant volumes or the refined equality.

## The frontier

- **The roadmap's Poincaré–Hopf statement (Layer 7)**: the theorem is proved for the Euler characteristic of a finite CW model. What remains is to restate it with the alternating sum of rational Betti numbers, which [`eulerChar_eq_finsum_finrank_singularHomology`](https://taucetiproject.org/docs/TauCeti/AlgebraicTopology/Cellular/EulerCharacteristic/FiniteCWType.html#TauCeti.eulerChar_eq_finsum_finrank_singularHomology) should bridge.
- **The Lefschetz fixed-point formula (Layer 6)**: the index is already identified with the signed count, and with the Lefschetz number in the simplicial case. What remains is that second identification for an arbitrary self-map of a compact manifold.
- **The completed cellular complex (Layer 3)**: base-change the group-ring complex to the Novikov ring. This makes the cellular cone 1−tφ of an actual mapping torus reachable.
- **The Klein bottle as universal abelian cover (Layer 2)**: identify the cover subgroup with ⟨b²⟩ through π₁, compare it with the smaller period-kernel cover, and connect it to the existing [ℤ[ℤ/2]((t)) zero-divisor example](https://taucetiproject.org/docs/TauCeti/RingTheory/NovikovSeries/Examples/MixedComponents.html#TauCeti.NovikovSeries.MixedComponentsExample.character).
- **Cutoff trajectory spaces (Layer 2)**: compactified lifted moduli with bounded drop. They depend on HeegaardFloer Lane M and block the Novikov complex, the Novikov inequalities and finiteness of closed orbits.
