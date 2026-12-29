<!--tauceti-status:v1 {"roadmap":"SchemeKTheoryOperations","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5","ts":"2026-12-26T00:27:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 converse comparison, Lf*, Tor amplitude; §1.3 Lf*, tensor and bounds; §1.1 tensor and pullback; complicial models (1.5); global representatives (1.6); finite descent (1.7)","state":"partial"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","remaining":"only ring-level §3.2 inputs exist; supported categories and spectra, extension, localisation, dévissage and Witt supports remain","state":"partial"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","remaining":"§5.3 Koszul exactness, K₀ relation and R^{r−1}π_* formula; regularity, Quillen resolution and all K-theoretic statements (5.1–5.9)","state":"partial"},{"id":"Layer 6","remaining":"van der Kallen's stability theorem (6.7); λ/γ graded actions and weights (6.2.5); extension-filtration base change (6.2.3); representation rings (6.3); 6.4 on","state":"partial"},{"id":"Layer 7","state":"unassessed"}],"readme_sha":"6eb2a17c57449c84d38d9b32d507bdd30329c12153e03c283a80ea891c35102f","roadmap":"SchemeKTheoryOperations","to_sha":"f5dcd9f0769ee52f239c814bed2c5e5ada20dfb5"}-->
# Status: SchemeKTheoryOperations

This file documents the status of the SchemeKTheoryOperations roadmap up until `f5dcd9f` (2026-12-26T00:27:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Four layers have begun, all below the level of K-theory spectra. Layer 6's abstract λ-ring theory is done through §6.2.4 and well into §6.2.5, and all three inputs to van der Kallen's stability theorem are in place, though the theorem itself is not. Layer 1 has strict models, a thick, idempotent-complete category of perfect objects and finite-level pseudo-coherence, but no Tor amplitude. Layer 5 has projective-bundle cohomology up to the Koszul relation, and Layer 3 has only ring-level inputs. No scheme K-theory spectrum exists yet.

### Named results

- **gr¹ of projective K₀ is the Picard group.** The determinant identifies F¹/F² with Pic R, naturally in the ring, with inverse L ↦ [L] − 1 ([gammaFiltrationOneQuotientTwoEquivPic](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/KZero/GammaFiltration/Picard.html#TauCeti.FiniteProjectiveModules.gammaFiltrationOneQuotientTwoEquivPic)). With [gr⁰ ≅ H(R)](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/KZero/GammaFiltration/Basic.html#TauCeti.FiniteProjectiveModules.quotientGammaFiltrationOneEquiv), this completes §6.2.4.
- **Van der Kallen's acyclicity theorem.** Over a ring of Bass stable range at most r, the augmented complex of unimodular frames of Rᵐ is exact in degrees p with p + r ≤ m ([frameSystem_chainComplex_exactAt](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/FrameComplex/StableRange.html#TauCeti.HasStableRangeLE.frameSystem_chainComplex_exactAt)). The affine-hyperplane and [relative](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/FrameComplex/StableRange.html#TauCeti.HasStableRangeLE.completedFrameSystem_chainComplex_exactAt) forms that §6.7 needs are proved too.
- **The integral identity principle for special λ-rings.** An identity between λ-expressions holds in every special λ-ring once it holds on sums of formal line elements, with no factorial inverted ([eval_eq_eval_of_forall_sum_X](https://taucetiproject.org/docs/TauCeti/RingTheory/LambdaRing/Expression.html#TauCeti.PreLambdaStructure.IsSpecial.eval_eq_eval_of_forall_sum_X)).
- **Adams operations on the γ-graded quotients.** In an augmented special λ-ring, ψᵏ acts on Fⁿ/Fⁿ⁺¹ by kⁿ ([adams_sub_pow_mul_mem_gammaFiltration](https://taucetiproject.org/docs/TauCeti/RingTheory/LambdaRing/Gamma/Adams.html#TauCeti.PreLambdaStructure.IsSpecial.adams_sub_pow_mul_mem_gammaFiltration)).
- **The finite free local criterion for perfectness** (Stacks 0BCJ). An object of D(𝒪_X) is perfect exactly when it is locally represented by bounded complexes of finite free modules ([isPerfect_iff_exists_free](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Perfect/Basic.html#AlgebraicGeometry.Scheme.Modules.isPerfect_iff_exists_free)).

### Notable definitions and infrastructure

- **Strict models, perfect objects and finite-level pseudo-coherence.** [isStrictlyPerfect](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/StrictlyPerfect/Basic.html#AlgebraicGeometry.Scheme.Modules.isStrictlyPerfect), [isPerfect](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Perfect/Basic.html#AlgebraicGeometry.Scheme.Modules.isPerfect) and [m-pseudo-coherence](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/PseudoCoherent/FiniteLevel.html#AlgebraicGeometry.Scheme.Modules.isPseudoCoherentGE) are all local on X.
- **Nonunital λ-algebras.** [IsSpecialOver](https://taucetiproject.org/docs/TauCeti/RingTheory/LambdaRing/NonUnital/Basic.html#TauCeti.NonUnitalPreLambdaStructure.IsSpecialOver) asks that the unitization R ⊕ I be special. Its [induced γ-filtration](https://taucetiproject.org/docs/TauCeti/RingTheory/LambdaRing/NonUnital/Gamma.html#TauCeti.PreLambdaStructure.nonUnitalGammaFiltration) is the setting the supported and higher-degree K-groups of §6.2.5 will use.
- **Twisting sheaves on projective bundles.** [Symᵈ E ≅ π_*𝒪(d)](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ProjectiveBundle/Pushforward.html#TauCeti.AlgebraicGeometry.ProjectiveBundles.projectiveBundle.symmetricPowerIsoPushforwardTwistingSheaf). Twists are [tensor powers of 𝒪(1)](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ProjectiveBundle/TwistingSheaf.html#TauCeti.AlgebraicGeometry.ProjectiveBundles.projectiveBundle.tensorZPowTwistingSheafIso). Their [higher direct images vanish](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/HigherDirectImage/Projective/Bundle.html#TauCeti.AlgebraicGeometry.ProjectiveBundles.projectiveBundle.isZero_higherDirectImage_twistingSheaf) outside the top degree.

### Roadmap coverage

**Layer 1 is partial.** §1.1 is done apart from closure under tensor products and pullback. §1.3 has thickness and idempotent completion, but not derived pullback beyond open immersions, the tensor rules or the cohomology bounds. §1.4 has the affine tilde comparisons. §1.2 has finite-level pseudo-coherence with its shift, triangle, retract and locality rules, and one direction of the comparison with the supplier's pseudo-coherence. It lacks the converse, Lf* and all of scheme-level Tor amplitude. §§1.5–1.7 show no evidence.

**Layer 3 is partial**, through ring-level inputs to §3.2 only. These are compactness of perfect complexes in D(A), Koszul detection and factorization through compact torsion objects.

**Layer 5 is partial**, through §5.3. It has the cohomological dimension of P(E), π_*𝒪(n) = Symⁿ E, vanishing of the lower higher direct images, the rank-one case π*(L^{⊗n}) ≅ 𝒪(n) and a sheaf Koszul complex. Koszul exactness, the K₀ relation and the formula for R^{r−1}π_*𝒪(n) are missing, as is everything K-theoretic.

**Layer 6 is partial.** §§6.2.1 and 6.2.4 are done. §6.2.2 is done except for general inverse limits; only graded completions are there. §6.2.3 lacks base change and the split comparison of the extension filtration. §6.2.5 has the nonunital interface, its filtration and the kⁿ action of ψᵏ. It lacks the graded actions of λᵏ and γⁿ and the weight decomposition. §6.7 has frame acyclicity, the hyperhomology spectral sequence and both halves of the [directed-union identification](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/DirectedUnion.html#groupHomology.exists_map_inclusion_eq_zero), but not the stability theorem. §6.3 and everything from §6.4 on show no evidence.

Layers 2, 4 and 7 are unassessed. Their K-theoretic content needs a spectrum the index lacks, and their preliminaries were not surveyed.

## The frontier

- **Van der Kallen's homology stability (§6.7).** Its three inputs are ready. What remains is the induction over the column- and row-fixing groups G_n^(P,Q) through the frame spectral sequence, then the comparison with GL(R).
- **The Koszul relation on P(E) (§5.3).** This needs exactness of the Koszul complex of π*E ⊗ 𝒪(−1) → 𝒪, its alternating K₀ relation and R^{r−1}π_*𝒪(n).
- **Weights on the γ-graded quotients (§6.2.5).** Still to come: λᵏ acting by (−1)^{k−1}k^{n−1} and γⁿ by (−1)^{n−1}(n−1)!, then the rational Lagrange decomposition into Adams weights.
- **Finishing §1.2.** This means the converse comparison with `IsPseudoCoherentComplex`, the Lf* rule, then Tor amplitude on schemes.
- **Specialness of projective K₀ (§6.3).** The README proves it through integral representation rings, and no representation rings in its sense were found.
