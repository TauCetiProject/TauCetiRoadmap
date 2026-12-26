<!--tauceti-status:v1 {"roadmap":"GeometricSatakeAndFusionPartII","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf","ts":"2026-12-25T13:38:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"local model data, Hodge and abelian-type predicates, tameness and (NE) conditions, scheme-representative specification","state":"untouched"},{"id":"Layer 1","remaining":"polynomial Schubert-bound closures, their normality and comparisons; needs polynomial BD Grassmannian carriers","state":"untouched"},{"id":"Layer 2","remaining":"§§2.1-2.4 and 2.6; reduced special fibres and X_I for GL flatness in all ranks, GSp flatness (§2.5); KP Cor. 2.3.16 composite (§2.7)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"big-cell coordinates (§4.3), FM bounds (§4.6), Cartan curves (§4.8) and the Schubert tangent theorems (§§4.7, 4.9-4.11)","state":"partial"},{"id":"Layer 5","remaining":"split SL2 curve of §5.2, the Frobenius orbit-step adapter (§5.1), flag comparison, lifting and the curve theorem (§§5.3-5.5)","state":"partial"},{"id":"Layer 6","remaining":"naive model generic fibre (§6.3); chains and torsors (§§6.1-6.2), de Rham and Drinfeld comparisons (§§6.4-6.6)","state":"partial"},{"id":"Layer 7","remaining":"tube components (§7.1), S2 of the admissible locus, Wakimoto bounds, connected tubes, normality, §§7.7-7.8 and geometric §7.9","state":"partial"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"b25abaee2b6affe017176bdb064651996916bc7911a2ff75e45487fe797b5ce1","roadmap":"GeometricSatakeAndFusionPartII","to_sha":"a95df791fb4503b05fe4d06415952ec2dc2634cf"}-->
# Status: GeometricSatakeAndFusionPartII

This file documents the status of the GeometricSatakeAndFusionPartII roadmap up until `a95df79` (2026-12-25T13:38:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 2, 4, 5, 6 and 7 have content. Layer 2 is the most advanced: §2.8 is complete, and §2.7 lacks only the tame symplectic embedding of §2.6. Layer 4 has the foundations and combinatorics for the Schubert tangent theorems, but not the theorems. Layers 0, 1, 3 and 8 are untouched, and so are the three headline theorems: connected tubes, normality of minuscule local models and centrality of the test function.

### Named results

- **Two maximal translations above a divisor**: in the Iwahori–Weyl group N ⋊ W, exactly two maximal elements of the μ-admissible set lie above any element of codimension one. This is §7.2 ([`RootPairing.Base.encard_setOf_maximal_mem_admissibleSet`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Weyl/IwahoriWeyl/Admissible.html#RootPairing.Base.encard_setOf_maximal_mem_admissibleSet)).
- **Flatness of the GL chain incidence scheme**: over a DVR, the incidence scheme of a strictly increasing lattice chain is flat in every rank once its special fibre is reduced ([`TauCeti.AlgebraicGeometry.flat_standardChainScheme_hom_of_isReduced_specialFiber`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LocalModel/StandardChain/Generalizing.html#TauCeti.AlgebraicGeometry.flat_standardChainScheme_hom_of_isReduced_specialFiber)). In quotient rank one it is flat unconditionally.
- **The tangent cone obstruction**: at a curve-spanned point, the rational points of the reduced tangent cone span the tangent space. On x² + xyz = 0 they do not, so that surface is not curve-spanned at the origin ([`TauCeti.AlgebraicGeometry.span_tangentConePoints_eq_top`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/TangentSpace/TangentCone/Basic.html#TauCeti.AlgebraicGeometry.span_tangentConePoints_eq_top)).
- **The Lagrangian total-lattice embedding**: the symplectic incidence scheme of a self-dual chain is a closed subscheme of the isotropic Grassmannian of the polarized total lattice of KP §2.3.15 ([`TauCeti.AlgebraicGeometry.isClosedImmersion_standardSymplecticChainTotalHom_segment`](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LocalModel/StandardChain/Symplectic/Total.html#TauCeti.AlgebraicGeometry.isClosedImmersion_standardSymplecticChainTotalHom_segment)).
- **Sharp root bounds from minuscule tests**: for μ of mod-p abelian type, the root bound j_α read off the minuscule test weights equals the string length k_α of §4.5 ([`RootPairing.Base.ModPAbelianLabelling.IsMinusculeTestFamily.rootTangentBound_eq_saturatedStringLength`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/ModPAbelian/TestWeight.html#RootPairing.Base.ModPAbelianLabelling.IsMinusculeTestFamily.rootTangentBound_eq_saturatedStringLength)).

### Notable definitions and infrastructure

- **The formal-curve span and tangent-cone points.** The [curve span](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/TangentSpace/FormalCurve/Basic.html#TauCeti.AlgebraicGeometry.formalCurveSpan), which the Schubert tangent theorems compute, is everything at smooth points and lies inside the span of the [tangent-cone points](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/TangentSpace/TangentCone/Basic.html#TauCeti.AlgebraicGeometry.tangentConePoints).
- **Admissible sets at every level.** The [parahoric admissible set](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Weyl/IwahoriWeyl/Parahoric/Admissible.html#RootPairing.Base.parahoricAdmissibleSet) is the image of the Iwahori [μ-admissible set](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/RootSystem/Weyl/IwahoriWeyl/Admissible.html#RootPairing.Base.admissibleSet) in double cosets of a parahoric Weyl group. At special level it has a unique maximal element, the class of t^μ.
- **The naive local model.** The [naive EL/PEL model](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/LocalModel/Naive/Basic.html#TauCeti.AlgebraicGeometry.NaiveModelDatum.scheme) of §6.3 imposes the determinant condition on all bases and is projective. As the README predicts, it is not flat for a ramified quadratic extension.

### Roadmap coverage

Layers 0, 1, 3 and 8 are untouched. The tree index has no local-model data, polynomial closures, weakly normal models or nearby cycles. Layer 2 is partial:
- §2.8 is done.
- §2.7 is done except the composite with §2.6 (KP Corollary 2.3.16).
- §2.5 lacks reduced special fibres, the refinement schemes X_I and GSp flatness.
- §§2.1–2.4 and §2.6 have nothing.

Layer 4 is partial:
- §§4.1, 4.2 and 4.4 are done.
- §§4.5, 4.7 and 4.9 have their root-string combinatorics, including the Cartan bound as the least root bound, and for GLₙ a test for which affine root curves land in the μ-bound.
- Missing are big-cell coordinates (§4.3), the Finkelberg–Mirković bounds (§4.6), Cartan curves (§4.8) and the tangent theorems (§§4.7, 4.9–4.11).

Layer 5 is partial: §5.2 has the standard and nonstandard unitary curves, but the tree index has no split SL₂ curve, and §§5.1 and 5.3–5.5 have nothing. Layer 6 has only §6.3, without its generic fibre. Layer 7 is partial:
- §7.2 is done for N ⋊ W. Whether it covers the inertia-coinvariant setting of a non-split group is not established here.
- §7.9 has its combinatorial half.
- A DVR criterion gives normality from a normal generic fibre and a reduced special fibre.
- Tubes, S₂, Wakimoto bounds and §§7.5–7.8 are missing.

## The frontier

- **Reduced special fibres of the GL chain schemes (§2.5).** The flatness criterion is in place. Reducedness remains, by the README's route through X_I and compatible Schubert splitting.
- **GSp flatness (§2.5).** What remains is flatness in every residue characteristic and equality with the flat closure of the Lagrangian Grassmannian.
- **Closing §2.7 through §2.6.** The tame symplectic lattice-chain embedding has not begun. It waits on the symplectic-toral-factorization and polynomial-lift supplier gaps.
- **Schubert tangent theorems (§§4.3, 4.6–4.10).** The combinatorics are done. What remains is big-cell coordinates and the Finkelberg–Mirković bounds, blocked on the algebraic-loop-representability and negative-big-cell gaps.
- **The naive model's generic fibre (§6.3).** What remains is to identify the generic fibre with the μ-flag variety.
