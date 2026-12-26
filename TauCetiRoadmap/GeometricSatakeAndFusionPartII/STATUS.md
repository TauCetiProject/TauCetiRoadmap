<!--tauceti-status:v1 {"roadmap":"GeometricSatakeAndFusionPartII","to_sha":"70bbc0d8454159067760de92e60a35c90023abea","ts":"2026-12-26T06:26:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"local model data, Hodge and abelian-type predicates, tameness and (NE) conditions, scheme-representative specification","state":"untouched"},{"id":"Layer 1","remaining":"general polynomial torsor modification (§1.1 beyond GLₙ), the closure M^pol, its normality and §§1.2-1.6","state":"partial"},{"id":"Layer 2","remaining":"reduced special fibres and X_I for GL and GSp flatness in all ranks (§2.5); §§2.1-2.4, §2.6; KP Cor. 2.3.16 composite (§2.7)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"big-cell tangent coordinates for split G (§4.3), FM bounds (§4.6), Cartan curves (§4.8), Schubert tangent theorems (§§4.7, 4.9-4.11)","state":"partial"},{"id":"Layer 5","remaining":"Frobenius orbit-step adapter (§5.1), closed immersion in §5.3, lifting to positive loops and the curve theorem (§§5.4-5.5)","state":"partial"},{"id":"Layer 6","remaining":"PEL chains (§6.1), chain torsors (§6.2), naive model generic fibre (§6.3), de Rham and Drinfeld comparisons (§§6.4-6.6)","state":"partial"},{"id":"Layer 7","remaining":"tube components (§7.1), S₂ of the admissible locus, Wakimoto bounds, connected tubes, normality, §§7.7-7.8 and geometric §7.9","state":"partial"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"b25abaee2b6affe017176bdb064651996916bc7911a2ff75e45487fe797b5ce1","roadmap":"GeometricSatakeAndFusionPartII","to_sha":"70bbc0d8454159067760de92e60a35c90023abea"}-->
# Status: GeometricSatakeAndFusionPartII

This file documents the status of the GeometricSatakeAndFusionPartII roadmap up until `70bbc0d` (2026-12-26T06:26:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1, 2 and 4–7 have content; none is complete. Layer 2 is the most advanced: §2.8 is complete, and the GL and GSp chain schemes are flat whenever their special fibres are reduced. Layers 0, 3 and 8 are untouched. So are the three headline theorems: connected tubes, normality of minuscule local models and centrality of the test function.

### Named results

- **Ind-projectivity of the polynomial Beilinson–Drinfeld Grassmannian of GLₙ**: for P monic over any ring, finite projective lattices in A[X][1/P]ⁿ form an increasing union of projective schemes ([`TauCeti.AffineGrassmannian.isIndProjectiveIndScheme_polynomialLatticeFunctor`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGrassmannian/Polynomial/FunctorOfLattices.html#TauCeti.AffineGrassmannian.isIndProjectiveIndScheme_polynomialLatticeFunctor)).
- **The SLₙ → PGLₙ monomorphism criterion**: the induced map of loop Grassmannians is a monomorphism exactly when n is invertible in the base ring, the sharp form of the prime-to-p condition of §5.3 ([`TauCeti.SpecialLinear.mono_loopGrassmannianMap_conjugationMap_iff`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/AffineGrassmannian/Quotient/SpecialLinear.html#TauCeti.SpecialLinear.mono_loopGrassmannianMap_conjugationMap_iff)).
- **Two maximal translations above a divisor**: in the Iwahori–Weyl group N ⋊ W, exactly two maximal elements of the μ-admissible set lie above any element of codimension one, which is §7.2 ([`RootPairing.Base.encard_setOf_maximal_mem_admissibleSet`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Weyl/IwahoriWeyl/Admissible.html#RootPairing.Base.encard_setOf_maximal_mem_admissibleSet)).
- **Flatness of the chain incidence schemes from the special fibre**: over a DVR, the GL incidence scheme of a strictly increasing lattice chain is flat in every rank once its special fibre is reduced ([`TauCeti.AlgebraicGeometry.flat_standardChainScheme_hom_of_isReduced_specialFiber`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LocalModel/StandardChain/Generalizing.html#TauCeti.AlgebraicGeometry.flat_standardChainScheme_hom_of_isReduced_specialFiber)), and so is the [symplectic one](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LocalModel/StandardChain/Symplectic/Generalizing.html#TauCeti.AlgebraicGeometry.flat_standardSymplecticChainScheme_hom_of_isReduced_specialFiber).
- **The tangent cone obstruction**: at a curve-spanned point the rational points of the reduced tangent cone span the tangent space. On x² + xyz = 0 they do not ([`TauCeti.AlgebraicGeometry.span_tangentConePoints_eq_top`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/TangentSpace/TangentCone/Basic.html#TauCeti.AlgebraicGeometry.span_tangentConePoints_eq_top)).

### Notable definitions and infrastructure

- **The formal-curve span.** The [curve span](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/TangentSpace/FormalCurve/Basic.html#TauCeti.AlgebraicGeometry.formalCurveSpan) is the space that the Schubert tangent theorems compute. It is everything at smooth points and lies inside the span of the tangent-cone points.
- **EL chains of modules.** [Chains of modules of type 𝓛](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LocalModel/ModuleChain/Chain.html#TauCeti.ELDatum.ModuleChain) for an EL datum have transition maps, periodicity isomorphisms θ_b and local standardness conditions, all stable under base change. They are what the torsors of §6.2 classify.
- **The GL big cell.** [The lattices complementary to X⁻¹A[X⁻¹]ⁿ are exactly the negative-loop translates](https://taucetiproject.org/docs/TauCeti/RingTheory/AffineGrassmannian/Lattice/BigCell.html#TauCeti.ProjectiveLattice.mem_bigCell_iff_exists) of the standard lattice. This is the chart that §4.3 needs, so far for GL only.

### Roadmap coverage

Layers 0, 3 and 8 are untouched. The tree index has no local-model data, tameness predicates, canonical or weakly normal models, or nearby cycles.

Layer 1 is partial. §1.1 has its GLₙ case: the polynomial lattice functor, its ind-projectivity and the P = 1 check. The general torsor modification, the closure M^pol and §§1.2–1.6 are missing.

Layer 2 is partial:
- §2.8 is done.
- §2.7 lacks only its composite with §2.6.
- §2.5 has flatness from reduced special fibres for GL and GSp. Unconditional flatness is proved for GL only in quotient ranks 1 and h − 1 (rank 1 being also regular and normal), and for GSp only in rank two and at a single lattice.
- Reducedness of special fibres, the schemes X_I, §§2.1–2.4 and §2.6 are missing.

Layer 4 is partial. §§4.1, 4.2 and 4.4 are done, and the root-string combinatorics of §§4.5, 4.7 and 4.9 are in place. §4.3 has only the GL big cell. The Finkelberg–Mirković bounds (§4.6), Cartan curves (§4.8) and the tangent theorems (§§4.7, 4.9–4.11) are missing.

Layer 5 is partial. §5.2 has all three curves: split SL₂, standard unitary and nonstandard unitary. §5.3 has its monomorphism half. §5.1, §5.4 and §5.5 are missing.

Layer 6 is partial. §6.1 is done for EL data but lacks the PEL polarization. §6.3 has the naive model without its generic fibre, and §6.2 and §§6.4–6.6 are missing.

Layer 7 is partial. §7.2 is done for N ⋊ W, and §7.9 has its combinatorial half. Tubes, S₂, Wakimoto bounds and §§7.5–7.8 are missing.

## The frontier

- **Reduced special fibres of the chain schemes (§2.5).** Both flatness criteria are in place; reducedness remains, by the README's route through X_I and compatible Schubert splitting.
- **The rank-one closed immersion (§5.3).** The monomorphism of loop Grassmannians under prime-to-p central isogenies is proved. Properness and the neutral-component identification through the Kottwitz map remain.
- **Big-cell tangent coordinates (§4.3).** Beyond the GL big cell, the chart at t^λ for split G and its root and torus tangent decomposition remain, waiting on the algebraic-loop-representability and negative-big-cell gaps. The Finkelberg–Mirković bounds follow.
- **Chain torsors (§6.2).** The EL chains of modules exist. The PEL polarization and the equivalence of chains with torsors under the integral stabilizer remain.
- **Closing §2.7 through §2.6.** The tame symplectic lattice-chain embedding has not begun. It waits on the symplectic-toral-factorization and polynomial-lift supplier gaps.
