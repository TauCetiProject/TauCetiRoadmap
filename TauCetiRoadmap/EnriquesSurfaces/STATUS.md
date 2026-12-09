<!--tauceti-status:v1 {"roadmap":"EnriquesSurfaces","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2","ts":"2026-12-06T15:09:54Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"surface Riemann–Roch, general adjunction and trace duality (0.1); lines-in-the-dual comparison (0.2); polarized isomorphism groupoids (0.3)","state":"partial"},{"id":"Layer 1","remaining":"canonical cover and Pic→Num kernel, Witt lift, Picard specialization, integral marking; half-fibres and Φ in 1.6","state":"partial"},{"id":"Layer 2","remaining":"hyperelliptic classification (2.1), double-cover trace/norm/discriminant API, embedded resolution of curves, plane models","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"surjectivity of W onto the radical-fixing group mod 2; both kernel equalities of Cossec-Dolgachev Prop. 1; extra reflection in r; gluing R into M","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"4d00933ca75518af5ae9940716d2e4cb220fdf8c302f31a7bf399ba996a0098f","roadmap":"EnriquesSurfaces","to_sha":"742227b84b65fb35df3f828fd5a8566f4ad4efd2"}-->
# Status: EnriquesSurfaces

This file documents the status of the EnriquesSurfaces roadmap up until `742227b` (2026-12-06T15:09:54Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 5's lattice theory is substantial, and Layer 0's surface adapters are well under way: point blowups, adjunction for rational curves and resolved linear systems are in place. Layers 1 and 2 have their first geometric pieces: positivity and nodal curves, and the branch transform for double planes. None of it is yet applied to an actual Enriques surface; Layers 3, 4, 6 and 7 have not begun.

### Named results

- **The Reye lattice normal form**: the span R of the ten T246 roots of an isotropic 10-sequence is isometric to U ⊕ E₇(−1) ⊕ ⟨−2⟩ ([`reyeLatticeIsometry`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Enriques/ReyeLattice.html#LinearMap.BilinForm.IsotropicTenSequence.reyeLatticeIsometry)).
- **The T246 Coxeter group as the reflection group of R**: the simple generators map isomorphically onto the reflections in the βᵢ, and Tits' theorem gives faithfulness ([`reyeActionEquiv`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Reye/Lattice.html#LinearMap.BilinForm.IsotropicTenSequence.reyeActionEquiv)).
- **The Picard group of a point blowup**: blowing up a regular closed point of local dimension two adds one free generator E to Pic ([`picardPointBlowupEquiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Blowup/Picard.html#AlgebraicGeometry.Scheme.picardPointBlowupEquiv)). The pairing splits orthogonally with E² minus the residue degree ([`classIntersectionNumber_picardPointBlowupEquiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/SurfaceIntersection/Blowup.html#TauCeti.AlgebraicGeometry.Chow.classIntersectionNumber_picardPointBlowupEquiv)).
- **Nodal curves have square −2**: on a smooth projective surface whose canonical class is torsion, such as an Enriques surface, every smooth rational curve has C² = −2 ([`classIntersectionNumber_self_eq_neg_two_of_isOfFinOrder`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/SurfaceIntersection/SmoothRationalCurve.html#AlgebraicGeometry.Scheme.IdealSheafData.IsEffectiveCartier.classIntersectionNumber_self_eq_neg_two_of_isOfFinOrder)). This comes from [adjunction for a smooth rational curve](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/SurfaceIntersection/SmoothRationalCurve.html#AlgebraicGeometry.Scheme.IdealSheafData.IsEffectiveCartier.classIntersectionNumber_self_add_classIntersectionNumber_eq_neg_two), C² + C·K = −2.
- **The branch transform of a double cover**: if B has multiplicity m at a regular closed point, blowing that point up gives a new branch divisor B′ = S + (m mod 2)E and line class A′ satisfying 2A′ = B′ ([`inv_mk_toInvertibleSheaf_branchTransform_eq_lineTransform_sq_of_isClosed`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Blowup/BranchTransform.html#AlgebraicGeometry.Scheme.IdealSheafData.IsEffectiveCartier.inv_mk_toInvertibleSheaf_branchTransform_eq_lineTransform_sq_of_isClosed)).

### Notable definitions and infrastructure

- The [base ideal](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/BaseIdeal/Basic.html#TauCeti.AlgebraicGeometry.InvertibleSheaf.baseIdeal) of a family of sections and its [resolved sections](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/BaseIdeal/Blowup.html#TauCeti.AlgebraicGeometry.InvertibleSheaf.resolvedSections) on the blowup. Divided by the exceptional divisor, the sections generate the resolved line bundle: the §0.2 resolution the square-four plane map will use.
- The [fixed part](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/WeilDivisor/LinearSystem/FixedPart.html#TauCeti.AlgebraicGeometry.WeilDivisor.fixedPart) and [moving part](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/WeilDivisor/LinearSystem/FixedPart.html#TauCeti.AlgebraicGeometry.WeilDivisor.movingPart) of a system of effective Weil divisors. The moving class is [proved nef](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/SurfaceIntersection/LinearSystem.html#TauCeti.AlgebraicGeometry.Chow.isNef_div_fixedPart), as §2.1's statements about fixed components need.
- The [scheme of square roots](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/VectorBundle/TotalSpace/SquareRoot.html#TauCeti.AlgebraicGeometry.squareRootScheme) of a section b of E ⊗ E is a closed subscheme of the total space, affine over the base and carrying the deck involution t ↦ −t. This is the carrier for double covers branched along b.

### Roadmap coverage

**Layer 0 is partial.**
- §0.1 has field-extension laws, point blowups (Picard group, intersection form, smoothness), a ramification formula for the canonical class, and adjunction for smooth rational curves. Surface Riemann–Roch, general adjunction and trace duality are not recorded.
- §0.2 has base ideals, evaluation, resolution on the blowup and the universal property of the projective map.
- §0.3, polarized groupoids, is untouched.

**Layer 1 is partial, and only §1.6 has been started.** Effective classes meet ample ones positively, nodal curves have square −2, and a lattice-level [reduction to the nef chamber](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/ReflectionReduction.html#LinearMap.BilinForm.exists_mem_reflectionSubgroup_forall_apply_nonneg) by reflections is proved. The canonical cover, the Pic → Num kernel, the Witt lift, the marking, half-fibres and Φ remain.

**Layer 2 is partial.**
- In §2.3 the branch transform is proved.
- In §2.2 there is the square-root scheme and [the degree of a finite flat map to the plane](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/SurfaceIntersection/FiniteFlat.html#TauCeti.AlgebraicGeometry.Chow.classIntersectionNumber_pullback_twistingSheaf_one_self). Trace, norm and discriminant are not recorded.
- The §2.1 classification and embedded resolution remain.

**Layer 5 is unchanged and partial.** The lattice R, its normal form, the reflection isomorphism, the longest elements and the [radical-fixing split extension](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Reye/RadicalFixing.html#TauCeti.reyeRadicalFixingExtension) are done. One inclusion of Cossec–Dolgachev Proposition 1(i) is proved.

**Layers 3, 4, 6 and 7 are untouched.**

## The frontier

- **The full image of W modulo two**: show that W maps onto the radical-fixing group of R/2R. The closing step is already [a criterion](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Reye/RadicalFixing.html#TauCeti.eq_top_of_range_reyeShear_le). Surjectivity onto Sp₈(F₂) and generation of every shear remain.
- **Cossec–Dolgachev Proposition 1**: the reverse inclusion identifying W(2) with the normal closure of B and K, and the symplectic-kernel statement with G.
- **The rest of Layer 0**: surface Riemann–Roch and general adjunction in §0.1, the lines-in-the-dual comparison in §0.2, and the polarized isomorphism groupoids of §0.3.
- **The square-four double plane (§§2.1–2.3)**: the hyperelliptic classification, embedded resolution of curves on regular surfaces, and the double-cover algebra's trace and discriminant. The branch transform and the base-ideal resolution are ready for it. The classification needs Φ and half-fibres from §1.6.
- **Layer 1 integral marking**: the kernel {O, K} and Num(S) ≅ U ⊕ E₈(−1) would put the Layer 5 lattice on an actual surface. They need K3Surfaces K0.A and the Witt-vector lift of §1.1.
