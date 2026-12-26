<!--tauceti-status:v1 {"roadmap":"SchemeKTheoryOperations","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.2 converse comparison, retracts, Lf*, Tor amplitude; §1.3 Lf*, tensor and bounds; complicial models (1.5); global representatives (1.6); finite descent (1.7)","state":"partial"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","remaining":"only ring-level §3.2 inputs exist; supported categories and spectra, extension, localisation, dévissage and Witt supports remain","state":"partial"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","remaining":"§5.3 Koszul exactness, K₀ relation and top direct image; regularity, Quillen resolution and all K-theoretic statements (5.1–5.9)","state":"partial"},{"id":"Layer 6","remaining":"identity principle (6.2.2); extension-filtration base change (6.2.3); representation rings (6.3); van der Kallen's theorem (6.7); scheme operations (6.4 on)","state":"partial"},{"id":"Layer 7","state":"unassessed"}],"readme_sha":"6eb2a17c57449c84d38d9b32d507bdd30329c12153e03c283a80ea891c35102f","roadmap":"SchemeKTheoryOperations","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: SchemeKTheoryOperations

This file documents the status of the SchemeKTheoryOperations roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Four layers have begun, all below the level of K-theory spectra. Layer 6's λ-ring foundations are well advanced and the first two γ-graded quotients of projective K₀ are computed. Layer 1 has strict models and a thick, idempotent-complete category of perfect objects, but pseudo-coherence is only started and Tor amplitude is absent. Layer 5 has the first projective-bundle cohomology, and Layer 3 has only ring-level inputs. The index holds no scheme K-theory spectrum, so none of the K-theoretic statements of Layers 2–5 and 7 exist yet.

### Named results

- **gr¹ of projective K₀ is the Picard group.** The determinant identifies F¹/F² with Pic R, naturally in the ring, with inverse L ↦ [L] − 1 ([gammaFiltrationOneQuotientTwoEquivPic](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/KZero/GammaFiltration/Picard.html#TauCeti.FiniteProjectiveModules.gammaFiltrationOneQuotientTwoEquivPic)). Together with [gr⁰ ≅ H(R)](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/KZero/GammaFiltration/Basic.html#TauCeti.FiniteProjectiveModules.quotientGammaFiltrationOneEquiv), this completes §6.2.4.
- **The finite free local criterion for perfectness** (Stacks 0BCJ): an object of D(𝒪_X) is perfect exactly when it is locally represented by bounded complexes of finite free modules ([isPerfect_iff_exists_free](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Perfect/Basic.html#AlgebraicGeometry.Scheme.Modules.isPerfect_iff_exists_free)).
- **Perf(X) is thick and idempotent complete.** Retracts of perfect objects are perfect, and splitting idempotents in the derived category through countable coproducts makes the perfect subcategory [idempotent complete](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Perfect/Retract.html#AlgebraicGeometry.Scheme.Modules.instIsIdempotentCompleteFullSubcategoryDerivedCategoryIsPerfect).
- **Pushforward of twisting sheaves on a projective bundle.** For a vector bundle E, [Symᵈ E ≅ π_*𝒪(d)](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/ProjectiveBundle/Pushforward.html#TauCeti.AlgebraicGeometry.ProjectiveBundles.projectiveBundle.symmetricPowerIsoPushforwardTwistingSheaf), and Rᵠπ_* [vanishes on quasi-coherent sheaves](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Cohomology/HigherDirectImage/Projective/Bundle.html#TauCeti.AlgebraicGeometry.ProjectiveBundles.projectiveBundle.isZero_higherDirectImage_projection_of_rank_le) once E has rank at most q.
- **The laws of Adams operations.** In a special λ-ring each ψⁿ is [multiplicative](https://taucetiproject.org/docs/TauCeti/RingTheory/LambdaRing/Special.html#TauCeti.PreLambdaStructure.IsSpecial.adams_mul) and ψⁿψᵐ = ψⁿᵐ. Also ψᵖx ≡ xᵖ mod p, and ψⁿ [commutes with every λᵐ](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPolynomial/Symmetric/Stable/Plethysm/Universal.html#TauCeti.PreLambdaStructure.IsSpecial.adams_lambda).

### Notable definitions and infrastructure

- **Strict models, perfect objects and finite-level pseudo-coherence.** [isStrictlyPerfect](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/StrictlyPerfect/Basic.html#AlgebraicGeometry.Scheme.Modules.isStrictlyPerfect), [isPerfect](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/Perfect/Basic.html#AlgebraicGeometry.Scheme.Modules.isPerfect) and [m-pseudo-coherence](https://taucetiproject.org/docs/TauCeti/AlgebraicGeometry/Modules/PseudoCoherent/FiniteLevel.html#AlgebraicGeometry.Scheme.Modules.isPseudoCoherentGE) are all local on X. The local lifting lemmas of Stacks 08C8 connect them.
- **The determinant on projective K₀.** [det : K₀(R) → Pic R](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/FiniteProjective/KZero/Determinant.html#TauCeti.FiniteProjectiveModules.det) obeys the product rule twisted by rank. It cuts out F² as the classes of rank zero and trivial determinant, which is what the later Chern-class layers will need.
- **Group hyperhomology for stability.** It has its [first spectral sequence](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Hyperhomology/Basic.html#HomologicalComplex.groupHyperhomologySpectralSequence), with E¹ = H_q(G, C_p), and the frame complex over a semilocal ring with infinite residue fields is [acyclic in a range](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/FrameComplex/Semilocal.html#TauCeti.frameSystem_chainComplex_exactAt_of_lt).

### Roadmap coverage

**Layer 1 is partial.** §1.1 is done apart from closure under tensor products and degreewise pullback. §1.3 now has thickness and idempotent completion, but not derived pullback beyond open immersions, the tensor rules or the cohomology bounds. §1.4 has the affine tilde comparisons. §1.2 has the finite-level predicate with its shift, triangle and locality rules, and the implication from the supplier's pseudo-coherence. It lacks the converse, retracts, Lf*, the Noetherian comparison and all of scheme-level Tor amplitude. §§1.5–1.7 show no evidence.

**Layer 3 is partial**, through ring-level inputs to §3.2 only: compactness of perfect complexes in D(A), the Koszul detection theorem, and the factorization of maps into power-torsion objects through compact ones.

**Layer 5 is partial**, through §5.3. The cohomological dimension of P(E) and π_*𝒪(n) = Symⁿ E are proved, and a sheaf Koszul complex is built. The Koszul exactness, the K₀ relation and the top direct-image formula are missing, and so is everything K-theoretic.

**Layer 6 is partial.** §6.2.1 and §6.2.4 are done. §6.2.2 lacks the integral identity principle, and §6.2.3 lacks base change of the extension filtration. §6.7 has hyperhomology and frame acyclicity but not the stability theorem. §6.3 and everything from §6.4 on show no evidence.

Layers 2, 4 and 7 are unassessed: their K-theoretic content needs a spectrum the index lacks, and their preliminaries were not surveyed.

## The frontier

- **Finishing §1.2**: the converse comparison with `IsPseudoCoherentComplex`, retract and Lf* rules, then Tor amplitude on schemes. Ring-level finite Tor amplitude exists in D(A), but the search found nothing for D(𝒪_X).
- **The Koszul relation on P(E) (§5.3)**: exactness of the Koszul complex of π*E ⊗ 𝒪(−1) → 𝒪, its alternating K₀ relation, and R^{r−1}π_*𝒪(n). The sheaf Koszul complex and the pushforward computations are ready.
- **Van der Kallen's homology stability (§6.7)**: the frame-system exactness ranges under SR_(s+2) beyond degree 1, then the theorem itself.
- **Specialness of projective K₀ (§6.3)**: the README proves it through integral representation rings, and no representation rings in its sense were found.
- **Global strict representatives (§1.6)**: these depend on a resolution-property predicate from SchemeAndStackFoundations §5.7, and the search found none.
