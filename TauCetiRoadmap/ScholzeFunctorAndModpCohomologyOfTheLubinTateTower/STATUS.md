<!--tauceti-status:v1 {"roadmap":"ScholzeFunctorAndModpCohomologyOfTheLubinTateTower","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b","ts":"2026-12-05T16:52:09Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"compactLie_cohomology_finite and the equivariant-site and component interfaces","state":"unassessed"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","remaining":"Moore's H² vanishing for SL₂(ℚ_p), Fust's comparison, noncompact Shapiro, reductive finiteness, full SL₂ vanishing, and §§2.3–2.5","state":"partial"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","state":"unassessed"}],"readme_sha":"44370588d7a1bc24cc03812549c059cab471df1dd29a8c48210af7c994716322","roadmap":"ScholzeFunctorAndModpCohomologyOfTheLubinTateTower","to_sha":"1b93b9e6a15c1cfd5c5d717ba8b86c513806ba1b"}-->
# Status: ScholzeFunctorAndModpCohomologyOfTheLubinTateTower

This file documents the status of the ScholzeFunctorAndModpCohomologyOfTheLubinTateTower roadmap up until `1b93b9e` (2026-12-05T16:52:09Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** This is the roadmap's first report, and everything it can vouch for sits in Layer 2, in the group-cohomological input around SL₂. Continuous H² is now described by extensions of topological groups, degree-one vanishing for SL₂(ℚ_p) is in hand, and admissibility survives restriction to SL_n. None of the three headlines in Suggested.lean is proved yet, and the supplied material records nothing for Layers 0, 1 and 3–6.

### Named results

- **Continuous H² classifies topological extensions**: for a nonarchimedean group G acting continuously on a discrete module M, extensions of topological groups of G by M, up to continuous equivalence, correspond bijectively to H²(G,M) ([`contCohomologyClassEquiv`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/GroupExtension/DiscreteKernel.html#TauCeti.TopologicalGroupExtension.contCohomologyClassEquiv)). This is the comparison step of §2.2 (https://git.taucetiproject.org/taucetiproject/tauceti/pulls/9495).
- **The splitting criterion**: such an extension has a continuous homomorphic section exactly when its class vanishes ([`exists_splitting_continuous_iff_contCohomologyClass_eq_zero`](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/GroupExtension/DiscreteKernel.html#TauCeti.TopologicalGroupExtension.exists_splitting_continuous_iff_contCohomologyClass_eq_zero)).
- **H¹ of a perfect group vanishes**: with trivial coefficients, continuous H¹ of a perfect topological group is zero ([`subsingleton_continuousCohomology_one_of_isPerfect`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/PerfectGroup.html#TauCeti.ContinuousCohomology.subsingleton_continuousCohomology_one_of_isPerfect)). Combined with [the perfection of SL_n over an infinite field](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/SpecialLinearGroup/Perfect.html#Matrix.SpecialLinearGroup.isPerfect_of_infinite), this gives the degree-one half of §2.2.
- **Sah's lemma in every degree**: if a central element acts by a scalar r with r−1 a unit, all continuous cohomology vanishes ([`subsingleton_continuousCohomology_of_smul_eq`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/ContCohomology/CentralElement.html#TauCeti.ContinuousCohomology.subsingleton_continuousCohomology_of_smul_eq)). This is the central-element step of the SL₂(ℚ_p) vanishing theorem in §2.1.
- **Admissibility on SL_n**: an admissible representation of GL_n(K) with a central character stays admissible on SL_n(K) whenever n is nonzero in the local field K ([`comp_toGL_of_forall_scalar_eq_smul`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Smooth/Admissible/SpecialLinear.html#Representation.IsAdmissible.comp_toGL_of_forall_scalar_eq_smul)). For n=2 this is the last assertion of §2.1.

### Notable definitions and infrastructure

- [Extensions of topological groups](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/GroupExtension/DiscreteKernel.html#TauCeti.TopologicalGroupExtension) are group extensions whose inclusion is an embedding and whose projection is continuous and open. This is the carrier on which Moore's covering classification can be read as a statement about continuous cochains.
- [The class in H²(G,𝔽_p)](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/GroupExtension/DiscreteKernel.html#TauCeti.TopologicalGroupExtension.cohomFpClass) of an extension by trivial 𝔽_p is the same comparison, read on the cohomology group that appears in the statement of `moore_sl2_h2_vanishes`.

### Roadmap coverage

Layer 2 is partial. In §2.2 the extension/cocycle comparison is proved for zero classes and for equivalence, but not yet for Baer sum, pullback or pushout. Degree-one vanishing is also in §2.2. Moore's input and the degree-two vanishing are still missing. In §2.1 only restriction of admissibility to SL and the central-element case of the SL₂(ℚ_p) vanishing have landed. Fust's comparison, noncompact Shapiro and reductive finiteness are missing, and nothing has landed for §§2.3–2.5. Layers 0, 1, 3, 4, 5 and 6 are unassessed: nothing for them appears in the material behind this first report, and most of them wait on geometric carriers (the period torsor, equivariant sites, perfectoid quotients) supplied by other roadmaps.

## The frontier

- **Moore's vanishing (`moore_sl2_h2_vanishes`)**: the remaining step is Moore's classification H²_top(SL₂(E),A)≃Hom(μ(E),A), transported through the new comparison, together with the fact that μ(ℚ_p) has order p−1. The prerequisite is KTheoryLowDegrees §11.5, whose state this report cannot see.
- **SL₂(ℚ_p) cohomology of irreducible π (§2.1)**: the case where the centre acts nontrivially is covered by Sah's lemma. What remains is the extension to Z·SL₂ with a fixed central character and blockwise Ext orthogonality, which use PadicLocalLanglandsForGL2Qp.
- **Noncompact Shapiro (`continuousCohomology_coind_iso`)**: the restriction-and-evaluation map Hⁱ(H,Ind_J^H V)→Hⁱ(J,V) still has to be shown an isomorphism, using a continuous quotient section and a cochain homotopy.
- **Finite cohomology of compact p-adic Lie groups (`compactLie_cohomology_finite`, §0.3)**: the Suggested.lean headline for this section has not begun. It needs Iwasawa-algebra noetherianity and the admissibility/finite-generation equivalence.
- **Fust's comparison and reductive finiteness (§2.1)**: identifying continuous cohomology with smooth Ext, and proving finiteness through the Bruhat–Tits building resolution. Both feed §2.4's five-term sequence.
