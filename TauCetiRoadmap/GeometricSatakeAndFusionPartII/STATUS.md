<!--tauceti-status:v1 {"roadmap":"GeometricSatakeAndFusionPartII","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189","ts":"2026-12-28T18:21:26Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"local model data, Hodge and abelian-type predicates, tameness and (NE) conditions, scheme-representative specification","state":"untouched"},{"id":"Layer 1","remaining":"§§1.1-1.2 beyond GLₙ, normality of M^pol (§1.3) and §§1.4-1.6","state":"partial"},{"id":"Layer 2","remaining":"reduced special fibres in general ranks and X_I (§2.5); GSp reducedness; §§2.1-2.4, §2.6; the §2.7 composite","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"big-cell coordinates for split G (§4.3), FM bounds (§4.6), Cartan curves (§4.8), §§4.7, 4.9-4.11 beyond GL","state":"partial"},{"id":"Layer 5","remaining":"orbit-step adapter (§5.1), closed immersion in §5.3, §5.4 at very special parahoric level, §5.5 beyond GL","state":"partial"},{"id":"Layer 6","remaining":"smoothness and torsors for the chain group scheme, PEL case (§6.2); naive generic fibre with forms (§6.3); §§6.4-6.6","state":"partial"},{"id":"Layer 7","remaining":"tube components (§7.1), S₂ of the admissible locus, Wakimoto bounds, connected tubes, normality, §§7.7-7.8 and geometric §7.9","state":"partial"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"999e212796c619309de1d31cc52d0c0b5e95d769a9ebe454466822907fbb2709","roadmap":"GeometricSatakeAndFusionPartII","to_sha":"14737300615988e4a23e528695ecfb9b40c5c189"}-->
# Status: GeometricSatakeAndFusionPartII

This file documents the status of the GeometricSatakeAndFusionPartII roadmap up until `1473730` (2026-12-28T18:21:26Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1, 2 and 4–7 have content, but none is complete; Layer 2 is the most advanced. Layers 0, 3 and 8 are untouched, and so are the three headline theorems: connected tubes, normality of minuscule local models and centrality of the test function.

### Named results

- **The curve-spanning theorem for GLₙ Schubert varieties** — at every point of Gr_≤μ over a field, tangent vectors of formal curves span the tangent space cut out by the bound on minors. This is §4.10 for GL only ([`TauCeti.AffineGrassmannian.span_curveTangentMatrices_eq_span_tangentMatrices`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGrassmannian/Schubert/CurveSpan.html#TauCeti.AffineGrassmannian.span_curveTangentMatrices_eq_span_tangentMatrices)).
- **Rational points of a Schubert orbit lift to positive loops** — for a smooth connected affine group G over a finite field k and a cocharacter λ over k, every k-point of L⁺G·t^λ is g·t^λ with g a positive loop over k. This is §5.4 for constant groups ([`TauCeti.HopfAlgebra.mem_positiveLoopOrbit_loopPoint_obj_baseRing_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGrassmannian/Quotient/Orbit.html#TauCeti.HopfAlgebra.mem_positiveLoopOrbit_loopPoint_obj_baseRing_iff)).
- **Flatness of the chain incidence schemes from the special fibre** — over a DVR, the GL incidence scheme of a strictly increasing lattice chain is flat in every rank once its special fibre is reduced ([`TauCeti.AlgebraicGeometry.flat_standardChainScheme_hom_of_isReduced_specialFiber`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LocalModel/StandardChain/Generalizing.html#TauCeti.AlgebraicGeometry.flat_standardChainScheme_hom_of_isReduced_specialFiber)). The symplectic scheme behaves the same way.
- **Two maximal translations above a divisor** — in the Iwahori–Weyl group N ⋊ W, exactly two maximal elements of the μ-admissible set lie above any element of codimension one, which is §7.2 ([`RootPairing.Base.encard_setOf_maximal_mem_admissibleSet`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Weyl/IwahoriWeyl/Admissible.html#RootPairing.Base.encard_setOf_maximal_mem_admissibleSet)).
- **Ind-projectivity of the polynomial Beilinson–Drinfeld Grassmannian of GLₙ** — for P monic, the finite projective lattices in A[X][1/P]ⁿ form an increasing union of projective schemes ([`TauCeti.AffineGrassmannian.isIndProjectiveIndScheme_polynomialLatticeFunctor`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGrassmannian/Polynomial/FunctorOfLattices.html#TauCeti.AffineGrassmannian.isIndProjectiveIndScheme_polynomialLatticeFunctor)).

### Notable definitions and infrastructure

- **Cyclic matrix families.** The [scheme of families of matrices whose composites around a cycle equal π](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/WeightSupport/Cyclic/CoordinateRing/Basic.html#Matrix.CyclicCoordinateRing) controls the GL chain incidence scheme. Its flatness and reducedness pass to that scheme.
- **The polynomial Schubert closure.** For GLₙ, the [closure of a jet-group orbit of a diagonal lattice](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGrassmannian/Polynomial/SchubertClosure.html#TauCeti.AffineGrassmannian.polynomialSchubertClosure) in a window Grassmannian is integral, flat over a DVR and the schematic closure of its generic fibre.
- **The automorphism group scheme of the standard EL chain.** It is the unit group of the [order of lattice-preserving endomorphisms](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LocalModel/ModuleChain/EndOrder.html#TauCeti.ELDatum.endOrder), and [its R-points are the automorphisms of Λ ↦ R ⊗ Λ](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LocalModel/ModuleChain/AutomorphismGroup.html#TauCeti.ELDatum.autPointsEquiv).

### Roadmap coverage

Layers 0, 3 and 8 are untouched: the tree index has no local-model data, tameness predicates, canonical or weakly normal models, nearby cycles or test functions.

The remaining layers are all partial:

- **Layer 1.** §1.1 and §1.2 have their GLₙ cases. General groups, normality (§1.3) and §§1.4–1.6 are missing.
- **Layer 2.** §2.8 is done, and §2.7 lacks only its composite with §2.6. In §2.5, flatness follows from reduced special fibres, which are proved for GL in quotient ranks 1 and h − 1, and for two lattices in ranks 2 and h − 2. General ranks, the schemes X_I, §§2.1–2.4 and §2.6 are missing.
- **Layer 4.** §§4.1, 4.2 and 4.4 are done, and §4.10 has its GL case. For split classical G, the big-cell coordinates (§4.3), the Finkelberg–Mirković bounds (§4.6), Cartan curves (§4.8) and §§4.7, 4.9–4.11 remain.
- **Layer 5.** §5.2 is done. §5.3 has its monomorphism half. §5.4 is proved for a constant smooth connected group over k⟦t⟧. §5.5 has its GL case over a field. §5.1, the very special parahoric case of §5.4 and the general §5.5 are missing.
- **Layer 6.** §6.1 is done, including [polarized chains](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LocalModel/ModuleChain/Polarized/Chain.html#TauCeti.PELDatum.PolarizedModuleChain). §6.2 has local standardness of EL chains and the EL automorphism group scheme, but not its smoothness, the torsors or the PEL case. §6.3 has the naive model and its split generic fibre without forms. §§6.4–6.6 are missing.
- **Layer 7.** §7.2 is done for N ⋊ W, and §7.9 has its combinatorial half. Tubes, S₂, Wakimoto bounds and §§7.5–7.8 are missing.

## The frontier

- **Chain torsors (§6.2).** The EL automorphism group scheme exists. It still needs smoothness, a parahoric identity component and the torsor equivalence, for EL and PEL data. The tree already has [smoothness of unit groups](https://taucetiproject.org/docs/TauCeti/Algebra/AlgebraicGroup/UnitGroup/Geometry.html#TauCeti.UnitGroup.smooth), which looks like the natural input.
- **Positive-loop lifts at parahoric level (§§5.1, 5.4).** The constant-group case is proved. The very special companion parahoric 𝒢 of §5.1 and the Frobenius orbit-step adapter remain.
- **Reduced special fibres in all ranks (§2.5).** Flatness now needs only reducedness of the cyclic matrix schemes beyond pairs of 2×2 matrices.
- **Curve-spanning beyond GL (§§4.3, 4.6–4.10).** Split classical G needs big-cell tangent coordinates and the Finkelberg–Mirković bounds.
- **The rank-one closed immersion (§5.3).** The monomorphism is proved. Properness and the neutral-component identification remain.
