<!--tauceti-status:v1 {"roadmap":"GeometricSatakeAndFusionPartII","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c","ts":"2026-12-28T10:20:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"local model data, Hodge and abelian-type predicates, tameness and (NE) conditions, scheme-representative specification","state":"untouched"},{"id":"Layer 1","remaining":"§§1.1-1.2 beyond GLₙ, normality of M^pol (§1.3) and §§1.4-1.6","state":"partial"},{"id":"Layer 2","remaining":"reduced special fibres in general ranks and X_I (§2.5); GSp reducedness; §§2.1-2.4, §2.6; the §2.7 composite","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"big-cell coordinates for split G (§4.3), FM bounds (§4.6), Cartan curves (§4.8), §§4.7, 4.9-4.11 beyond GL","state":"partial"},{"id":"Layer 5","remaining":"Frobenius orbit-step adapter (§5.1), closed immersion in §5.3, positive-loop lifts (§5.4), §5.5 beyond GL","state":"partial"},{"id":"Layer 6","remaining":"chain torsors (§6.2), naive model generic fibre with forms (§6.3), de Rham and Drinfeld comparisons (§§6.4-6.6)","state":"partial"},{"id":"Layer 7","remaining":"tube components (§7.1), S₂ of the admissible locus, Wakimoto bounds, connected tubes, normality, §§7.7-7.8 and geometric §7.9","state":"partial"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"eb979340dd9e2492ec5d3015b3d5bea97e436f4566dd40853590223b3e1debcd","roadmap":"GeometricSatakeAndFusionPartII","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c"}-->
# Status: GeometricSatakeAndFusionPartII

This file documents the status of the GeometricSatakeAndFusionPartII roadmap up until `aa5dd2c` (2026-12-28T10:20:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1, 2 and 4–7 have content, but none is complete. Layer 2 is the most advanced, and Layer 4 now has the curve-spanning theorem for GLₙ. Layers 0, 3 and 8 are untouched, and so are the three headline theorems: connected tubes, normality of minuscule local models and centrality of the test function.

### Named results

- **The curve-spanning theorem for GLₙ Schubert varieties**: at every point of Gr_≤μ over a field, tangent vectors of formal curves span the tangent space cut out by the bound on minors. This is §4.10 for GL only ([`TauCeti.AffineGrassmannian.span_curveTangentMatrices_eq_span_tangentMatrices`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGrassmannian/Schubert/CurveSpan.html#TauCeti.AffineGrassmannian.span_curveTangentMatrices_eq_span_tangentMatrices)).
- **Flatness of the chain incidence schemes from the special fibre**: over a DVR, the GL incidence scheme of a strictly increasing lattice chain is flat in every rank once its special fibre is reduced ([`TauCeti.AlgebraicGeometry.flat_standardChainScheme_hom_of_isReduced_specialFiber`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LocalModel/StandardChain/Generalizing.html#TauCeti.AlgebraicGeometry.flat_standardChainScheme_hom_of_isReduced_specialFiber)). The same holds for the [symplectic one](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LocalModel/StandardChain/Symplectic/Generalizing.html#TauCeti.AlgebraicGeometry.flat_standardSymplecticChainScheme_hom_of_isReduced_specialFiber).
- **Two maximal translations above a divisor**: in the Iwahori–Weyl group N ⋊ W, exactly two maximal elements of the μ-admissible set lie above any element of codimension one, which is §7.2 ([`RootPairing.Base.encard_setOf_maximal_mem_admissibleSet`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Weyl/IwahoriWeyl/Admissible.html#RootPairing.Base.encard_setOf_maximal_mem_admissibleSet)).
- **Ind-projectivity of the polynomial Beilinson–Drinfeld Grassmannian of GLₙ**: for P monic over any ring, the finite projective lattices in A[X][1/P]ⁿ form an increasing union of projective schemes ([`TauCeti.AffineGrassmannian.isIndProjectiveIndScheme_polynomialLatticeFunctor`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGrassmannian/Polynomial/FunctorOfLattices.html#TauCeti.AffineGrassmannian.isIndProjectiveIndScheme_polynomialLatticeFunctor)).
- **Same-field Schubert curves for GLₙ**: over a field k, a k-point of the cell of λ is joined by a curve over k to the cell of any μ strictly majorizing λ. This is the GL case of §5.5 ([`TauCeti.AffineGrassmannian.exists_curve_of_mem_schubertCellLatticeSubfunctor`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGrassmannian/Schubert/RootCurve.html#TauCeti.AffineGrassmannian.exists_curve_of_mem_schubertCellLatticeSubfunctor)).

### Notable definitions and infrastructure

- **Cyclic matrix families.** The [scheme of families of matrices whose composites around a cycle equal π](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/WeightSupport/Cyclic/CoordinateRing/Basic.html#Matrix.CyclicCoordinateRing) controls the GL chain incidence scheme. Its flatness and reducedness pass to that scheme, reducing §2.5 to commutative algebra.
- **The polynomial Schubert closure.** For GLₙ, the [closure of a jet-group orbit of a diagonal lattice](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGrassmannian/Polynomial/SchubertClosure.html#TauCeti.AffineGrassmannian.polynomialSchubertClosure) in a window Grassmannian is integral and flat over a DVR. It is the schematic closure of its generic fibre, which is the first instance of M^pol.
- **Polarized chains of modules.** [Polarized chains](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LocalModel/ModuleChain/Polarized/Chain.html#TauCeti.PELDatum.PolarizedModuleChain) complete §6.1, and EL chains are [locally isomorphic to the standard chain](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LocalModel/ModuleChain/LocallyStandard.html#TauCeti.ELDatum.PeriodicSystem.isLocallyStandard_iff). The torsors of §6.2 classify them.

### Roadmap coverage

Layers 0, 3 and 8 are untouched. The tree index has no local-model data, tameness predicates, weakly normal or canonical models, nearby cycles or test functions.

The remaining layers are all partial:

- **Layer 1.** §1.1 and §1.2 have their GLₙ cases. General groups, normality (§1.3) and §§1.4–1.6 are missing.
- **Layer 2.** §2.8 is done, and §2.7 lacks only its composite with §2.6. In §2.5, flatness follows from reduced special fibres for GL and GSp. Reducedness is proved for GL in quotient ranks 1 and h − 1, and for two lattices in ranks 2 and h − 2. General ranks, the schemes X_I, §§2.1–2.4 and §2.6 are missing.
- **Layer 4.** §§4.1, 4.2 and 4.4 are done, the root-string combinatorics are in place, and §4.10 has its GL case. For split classical G, the big-cell coordinates (§4.3), the Finkelberg–Mirković bounds (§4.6), Cartan curves (§4.8) and §§4.7, 4.9–4.11 remain.
- **Layer 5.** §5.2 is done. §5.3 has its monomorphism half, and §5.5 has its GL case over a field. §5.1, §5.4 and the general §5.5 are missing.
- **Layer 6.** §6.1 is done. §6.2 has local standardness of EL chains but no torsors. §6.3 has the naive model, its base change and the split generic fibre without forms. §§6.4–6.6 are missing.
- **Layer 7.** §7.2 is done for N ⋊ W, and §7.9 has its combinatorial half. Tubes, S₂, Wakimoto bounds and §§7.5–7.8 are missing.

## The frontier

- **Reduced special fibres in all ranks (§2.5).** Flatness now needs only reducedness of the cyclic matrix schemes beyond pairs of 2×2 matrices. The README's route instead uses X_I and Schubert splitting.
- **Curve-spanning beyond GL (§§4.3, 4.6–4.10).** The GL proof uses the bound on minors. Split classical G needs big-cell tangent coordinates and the Finkelberg–Mirković bounds, which wait on the algebraic-loop-representability and negative-big-cell gaps.
- **Chain torsors (§6.2).** EL chains are locally standard. Smoothness of the automorphism group scheme of the standard chain and the equivalence of chains with torsors remain, for both EL and PEL data.
- **The rank-one closed immersion (§5.3).** The monomorphism is proved. Properness and the identification of the neutral component through the Kottwitz map remain.
- **Closing §2.7 through §2.6.** The tame symplectic lattice-chain embedding has not begun. It waits on the symplectic-toral-factorization and polynomial-lift supplier gaps.
