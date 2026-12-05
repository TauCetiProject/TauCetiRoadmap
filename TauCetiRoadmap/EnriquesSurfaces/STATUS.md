<!--tauceti-status:v1 {"roadmap":"EnriquesSurfaces","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"surface adjunction, RR and blowup adapters; linear systems and base ideals (0.2); polarized isomorphism groupoids (0.3)","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"surjectivity of W onto the radical-fixing group mod 2; both kernel equalities of Cossec-Dolgachev Prop. 1; extra reflection in r; gluing R into M","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"4d00933ca75518af5ae9940716d2e4cb220fdf8c302f31a7bf399ba996a0098f","roadmap":"EnriquesSurfaces","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: EnriquesSurfaces

This file documents the status of the EnriquesSurfaces roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 5, the lattice and reflection-group layer, is the only substantial work so far. The Reye lattice, its normal form and the faithful T246 reflection action are in place, and the mod-two picture is half built. Layer 0 has field-extension laws and nothing else recorded. The geometric layers (canonical cover and integral marking, double planes, presentation groupoids, Reye families, automorphism groups, orbit counts) have not begun.

### Named results

- **The Reye lattice normal form**: the span R of the ten T246 roots of an isotropic 10-sequence is isometric to U ⊕ E₇(−1) ⊕ ⟨−2⟩ ([`reyeLatticeIsometry`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Enriques/ReyeLattice.html#LinearMap.BilinForm.IsotropicTenSequence.reyeLatticeIsometry)). R has [index two](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Enriques/IsotropicTenSequence.html#LinearMap.BilinForm.IsotropicTenSequence.index_reyeLattice) and is [the parity kernel of r = δ − 2f₁₀](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Enriques/IsotropicTenSequence.html#LinearMap.BilinForm.IsotropicTenSequence.mem_reyeLattice_iff).
- **The T246 Coxeter group as the reflection group of R**: sending each simple generator to the reflection in βᵢ is an isomorphism onto W, faithful by Tits' theorem ([`reyeActionEquiv`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Reye/Lattice.html#LinearMap.BilinForm.IsotropicTenSequence.reyeActionEquiv)).
- **The radical-fixing isometry group of R/2R as a split extension**: the q-isometries of H = R/2R fixing the polar radical ⟨u, z⟩ form an extension of the eight-dimensional symplectic group by the shears, with a constructed splitting ([`reyeRadicalFixingExtension`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Reye/RadicalFixing.html#TauCeti.reyeRadicalFixingExtension)).
- **One inclusion of Cossec–Dolgachev Proposition 1(i)**: the normal closure of the E₈ and E₇ longest elements B and K acts trivially on R/2R ([`normalClosure_reyeLongestE8_reyeLongestE7_le_ker_reyeReductionAction`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Reye/ParabolicLongest.html#TauCeti.normalClosure_reyeLongestE8_reyeLongestE7_le_ker_reyeReductionAction)). The reverse inclusion is open.
- **Field-extension invariance of degree**: on a quasi-compact quasi-separated scheme, the degree of a line bundle does not change under extension of the ground field ([`eulerDegree_pullback`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/BaseChange.html#TauCeti.AlgebraicGeometry.InvertibleSheaf.eulerDegree_pullback)). The same holds for [surface intersection numbers](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/SurfaceIntersection/BaseChange.html#TauCeti.AlgebraicGeometry.Chow.intersectionNumber_pullback).

### Notable definitions and infrastructure

- [`IsotropicTenSequence`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Enriques/IsotropicTenSequence.html#LinearMap.BilinForm.IsotropicTenSequence) is ten vectors with fᵢ·fⱼ = 1 − δᵢⱼ and 3δ = Σfᵢ, over any ℤ-valued form. The lattice theory is stated for it, ready for a marking of Num(S).
- [`reyeReductionAction`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Reye/ModTwo.html#TauCeti.reyeReductionAction) is the T246 group acting on F₂¹⁰ by transvections. It is proved to be the reduction of the integral action, and [its image fixes the polar radical](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Reye/ModTwo.html#TauCeti.range_reyeReductionAction_le_reyeRadicalFixingSubgroup). Both kernel statements of Proposition 1 are phrased through this action.
- [The longest-element criterion](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Geometric/ParabolicLongest.html#CoxeterSystem.eq_iff_of_forall_isRightDescent) says that an element having every node of J as a right descent is the unique longest element of W_J. It certifies B, K and K′, defined as powers of Coxeter elements, as longest.

### Roadmap coverage

Layer 5 is partial. In §5.1 the abstract lattice side is done (pairings, r, index two, parity description, normal form), but nothing yet relates it to the numerical lattice M ≅ U ⊕ E₈(−1) of a surface or extends isometries to M. In §5.2 the reflection-group isomorphism and the longest elements B, K and K′ with their −1 action on their node spans are done. The extra reflection in r and its chamber comparison have not landed. In §5.3 the form, its radical, the split extension and the shear action of G = K′s₉ are done. Surjectivity of W onto the radical-fixing group and both kernel equalities of Proposition 1 remain. Layer 0 is partial: of the §0.1 adapters, only field-extension laws are recorded here, and linear systems (§0.2) and polarized groupoids (§0.3) have not begun. Layers 1–4, 6 and 7 are untouched.

## The frontier

- **The full image of W modulo two**: show that W maps onto the radical-fixing group. This needs surjectivity onto the symplectic group, plus the fact that conjugates of the shear G give every shear. The closing step is already in place as [a criterion](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Reye/RadicalFixing.html#TauCeti.eq_top_of_range_reyeShear_le): a subgroup that contains every shear and maps onto the symplectic group is the whole group.
- **Cossec–Dolgachev Proposition 1**: prove that the mod-two kernel W(2) equals the normal closure of B and K, and that the symplectic kernel equals the normal closure of B, K and G. Only the first inclusion of part (i) is proved.
- **Remaining §5.1–5.2 lattice work**: the reflection in the extra root r together with its normal closure and chamber comparison, and the gluing of R into M.
- **Layer 1 integral marking**: the Pic → Num kernel {O, K} and Num(S) ≅ U ⊕ E₈(−1) are what would put the Layer 5 lattice on an actual Enriques surface. They depend on K3Surfaces K0.A and on the Witt-vector lift of §1.1.
- **Layer 0 adapters**: adjunction, Riemann–Roch and blowup formulas for surfaces, base ideals of linear systems, and polarized isomorphism groupoids.
