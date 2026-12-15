<!--tauceti-status:v1 {"roadmap":"EnriquesSurfaces","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30","ts":"2026-12-09T14:54:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"surface Riemann–Roch, general adjunction and trace duality (0.1); lines-in-the-dual comparison (0.2); polarized isomorphism groupoids (0.3)","state":"partial"},{"id":"Layer 1","remaining":"canonical cover and Pic→Num kernel, Witt lift, Picard specialization, integral marking; half-fibres and Φ in 1.6","state":"partial"},{"id":"Layer 2","remaining":"hyperelliptic classification (2.1), double-cover trace/norm/discriminant API, embedded resolution of curves, plane models","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"reverse inclusions of Cossec-Dolgachev Prop. 1 (normal-closure descriptions of W(2), Wbar(2)); extra reflection in r; gluing R into M; tame-prime arithmetic","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"b11fb7fa93c36651cdf62d75af949d142b4bf3e53c2a73c3f1586f09e3691528","roadmap":"EnriquesSurfaces","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30"}-->
# Status: EnriquesSurfaces

This file documents the status of the EnriquesSurfaces roadmap up until `03c4c88` (2026-12-09T14:54:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 5's lattice and Coxeter theory is nearly complete, and the full image of the T246 group modulo two is now proved. The main gaps are the normal-closure descriptions of Cossec–Dolgachev Proposition 1, the reflection in r, and gluing into M. Layers 0–2 have substantial general surface theory, not yet applied to an actual Enriques surface. Layers 3, 4, 6 and 7 have not begun.

### Named results

- **The Reye lattice normal form**: the span R of the ten T246 roots of an isotropic 10-sequence is isometric to U ⊕ E₇(−1) ⊕ ⟨−2⟩ ([`reyeLatticeIsometry`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Enriques/ReyeLattice.html#LinearMap.BilinForm.IsotropicTenSequence.reyeLatticeIsometry)).
- **The T246 Coxeter group as the reflection group of R**: the simple generators map isomorphically onto the reflections in the βᵢ, and Tits' theorem gives faithfulness ([`reyeActionEquiv`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Reye/Lattice.html#LinearMap.BilinForm.IsotropicTenSequence.reyeActionEquiv)).
- **The image of W modulo two**: W maps onto the isometries of q on R/2R that fix the polar radical pointwise, a split extension of Sp₈(F₂) by 2⁸ shears ([`range_reyeReductionAction`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Reye/ReductionImage.html#TauCeti.range_reyeReductionAction)). Surjectivity onto Sp₈(F₂) comes from [transvection generation of the symplectic group](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/BilinearForm/Isometry/SymplecticGeneration.html#LinearMap.BilinForm.IsAlt.eq_top_of_symplecticTransvection_mem). The kernels satisfy [Wbar(2)/W(2) ≅ V*](https://taucetiproject.org/docs/TauCeti/GroupTheory/Coxeter/Reye/ReductionImage.html#TauCeti.reyeSymplecticKerQuotientEquiv).
- **The Picard group of a point blowup**: blowing up a regular closed point of local dimension two adds one free generator E to Pic ([`picardPointBlowupEquiv`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Blowup/Picard.html#AlgebraicGeometry.Scheme.picardPointBlowupEquiv)).
- **Nodal curves have square −2**: on a smooth projective surface with torsion canonical class, every smooth rational curve has C² = −2 ([`classIntersectionNumber_self_eq_neg_two_of_isOfFinOrder`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Chow/SurfaceIntersection/SmoothRationalCurve.html#AlgebraicGeometry.Scheme.IdealSheafData.IsEffectiveCartier.classIntersectionNumber_self_eq_neg_two_of_isOfFinOrder)).

### Notable definitions and infrastructure

- The [base ideal](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/BaseIdeal/Basic.html#TauCeti.AlgebraicGeometry.InvertibleSheaf.baseIdeal) of a family of sections and its [resolved sections](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/BaseIdeal/Blowup.html#TauCeti.AlgebraicGeometry.InvertibleSheaf.resolvedSections) on the blowup, which resolve a linear system (§0.2).
- The [zero scheme of a section](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LineBundle/BaseIdeal/Basic.html#TauCeti.AlgebraicGeometry.InvertibleSheaf.zeroIdealSheaf). On an integral scheme, [the nonzero sections of L, up to units, give exactly the effective Cartier divisors of class L](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/EffectiveCartierDivisor/ZeroLocus.html#TauCeti.AlgebraicGeometry.InvertibleSheaf.exists_ne_zero_zeroIdealSheaf_eq_iff).
- The [scheme of square roots](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/VectorBundle/TotalSpace/SquareRoot.html#TauCeti.AlgebraicGeometry.squareRootScheme) of a section of E ⊗ E carries double covers branched along it.

### Roadmap coverage

**Layer 0 is partial.** §0.1 has point blowups, field-extension laws, the canonical ramification formula and rational-curve adjunction. §0.2 has base ideals, zero schemes, resolution and the projective map. Missing are surface Riemann–Roch, general adjunction, trace duality, the lines-in-the-dual comparison and all of §0.3.

**Layer 1 is partial**, with only §1.6 started: positivity of effective classes, nodal curves and the lattice-level reduction to the nef chamber.

**Layer 2 is partial.** It has the [branch transform](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Blowup/BranchTransform.html#AlgebraicGeometry.Scheme.IdealSheafData.IsEffectiveCartier.inv_mk_toInvertibleSheaf_branchTransform_eq_lineTransform_sq_of_isClosed) 2A′ = B′, the square-root scheme and the degree of a finite flat map to the plane. The classification, embedded resolution and the trace/norm/discriminant API are absent.

**Layer 5 is partial but close.** §5.1 is done; §5.2 lacks only the extra reflection in r. §5.3 has the full reduction image, both quotient identifications and W(2) < Wbar(2), but not the reverse inclusions of Proposition 1, gluing into M or the tame-prime arithmetic.

**Layers 3, 4, 6 and 7 are untouched.**

## The frontier

- **Cossec–Dolgachev Proposition 1**: W(2) is defined as a kernel, and we know it contains the normal closure of B and K. The remaining step is the reverse containment, that the kernel lies in that normal closure. Part (ii) should then follow from the full image, the shear G and transitivity of Sp(V) on V* ∖ 0.
- **The rest of Layer 5**: the extra reflection in r and its chamber comparison, extending R-isometries to M by discriminant gluing, and matching the tame primes with |Sp₈(F₂)|.
- **The rest of Layer 0**: surface Riemann–Roch, general adjunction and the polarized groupoids.
- **The square-four double plane (§§2.1–2.3)**: this needs the hyperelliptic classification (which in turn needs Φ and half-fibres from §1.6), embedded resolution of curves, and the double-cover trace and discriminant.
- **Layer 1 integral marking**: the kernel {O, K} and Num(S) ≅ U ⊕ E₈(−1) would put the Layer 5 lattice on an actual surface. They need K3Surfaces K0.A and the Witt-vector lift of §1.1.
