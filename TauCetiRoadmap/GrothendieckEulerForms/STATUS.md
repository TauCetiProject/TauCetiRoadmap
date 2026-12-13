<!--tauceti-status:v1 {"roadmap":"GrothendieckEulerForms","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"an explicit statement that isomorphisms are inflations and deflations (the identity and isomorphism instances it follows from exist)","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"the Betti series 1 + q^2 t of k[x]/(x^2) over k[x] with x in degree one","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"the two-loop non-Noetherian counterexample of 5.8, where graded and ungraded Ext^1 differ","state":"partial"},{"id":"Layer 6","state":"done"},{"id":"Layer 7","state":"done"}],"readme_sha":"3ae4f06855e7d445a175e93a3ec79139697d9ff97562c590bce228f0ff9a419f","roadmap":"GrothendieckEulerForms","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: GrothendieckEulerForms

This file documents the status of the GrothendieckEulerForms roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every main theorem of the roadmap is proved. These are the resolution theorem, Cartan unimodularity, the Ext-Euler pairing and its numerical quotients, the q-Euler form, and the graded Cartan identity in its Ext and Betti forms. Layers 1, 2, 4, 6 and 7 are complete. Layers 0, 3 and 5 each lack one item: a one-line exact-category statement, a worked Betti series, and a non-Noetherian counterexample.

### Named results

- **The resolution theorem** — for a resolving subcategory of an exact category, inclusion induces an isomorphism on exact K₀, whose inverse is the alternating class of any finite resolution. There is also a graded Laurent version ([`TauCeti.ExactStructure.IsResolving.resolutionEquiv`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GrothendieckGroup/Resolving.html#TauCeti.ExactStructure.IsResolving.resolutionEquiv)).
- **Cartan unimodularity** — when modules have finite projective resolutions, the Cartan matrix has determinant ±1, and the graded Cartan matrix has determinant ±qⁿ. The dual numbers, with Cartan matrix `[2]`, show that the hypothesis is needed ([`TauCeti.cartanMatrix_det_eq_one_or_neg_one`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/GrothendieckGroup/UnimodularCartanMatrix.html#TauCeti.cartanMatrix_det_eq_one_or_neg_one)).
- **The Betti form of the graded Cartan identity** — over a finite-dimensional, nonnegatively graded algebra whose simples have minimal resolutions by finitely generated terms, `C(q) · B(q, −1) = I` holds coefficientwise. This holds even when those resolutions are infinite. The dual numbers with `ε` in degree one now check it: there `C(q) = 1 + q`, and the periodic resolution has Betti series `∑ qⁿ tⁿ` ([`TauCeti.gradedCartanMatrix_trunc_mul_eulerPowerSeries_bettiPoincarePowerSeries_eq_one`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/GradedModuleCat/CartanMap/ExtEuler/Betti.html#TauCeti.gradedCartanMatrix_trunc_mul_eulerPowerSeries_bettiPoincarePowerSeries_eq_one)).
- **The graded quiver comparison** — for `kQ` with the path-length grading, the graded Cartan matrix is `(1 − qAᵀ)⁻¹`, and the q-Euler matrix of the vertex simples is `I − q⁻¹A`. At `q = 1` this recovers the Ringel form ([`TauCeti.PathAlgebra.gradedExtEulerForm_gradedVertexSimpleClassBasis_eq_inv`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/PathAlgebra/GradedExtEuler/CartanMatrix.html#TauCeti.PathAlgebra.gradedExtEulerForm_gradedVertexSimpleClassBasis_eq_inv)).
- **Perfectness of the quiver Euler pairing** — for a finite acyclic quiver, the Ext-Euler pairing on `G₀(mod kQ)` is perfect over ℤ. So the left and right numerical Grothendieck groups are both all of `G₀` ([`TauCeti.isPerfPair_extEulerBilinear_pathAlgebra`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/GrothendieckGroup/Quiver/Numerical.html#TauCeti.isPerfPair_extEulerBilinear_pathAlgebra)).

### Notable definitions and infrastructure

- [`TauCeti.GradedProjectiveResolution.bettiPoincarePowerSeries`](https://taucetiproject.org/docs/TauCeti/Algebra/Category/GradedModuleCat/LinearResolution/Betti.html#TauCeti.GradedProjectiveResolution.bettiPoincarePowerSeries) — the two-variable Betti series of a resolution by finitely generated terms. It makes sense for infinite resolutions, which is what lets the dual numbers satisfy the Cartan identity without a finite resolution.
- [`TauCeti.ExactStructure.AugmentedAcyclicData`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Exact/Resolution/AugmentedAcyclic.html#TauCeti.ExactStructure.AugmentedAcyclicData) — an augmented complex spliced from conflations. It turns finite resolutions in any exact category into bounded complexes, which is the setting of the [finite-exact-sequence formula](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GrothendieckGroup/Acyclic.html#TauCeti.ExactK0.sum_negOnePow_of_X_eq_zero_of_acyclic).
- [`TauCeti.PathAlgebra.isExhaustiveGradedSimpleFamily_gradedVertexSimple`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/PathAlgebra/GradedSimple.html#TauCeti.PathAlgebra.isExhaustiveGradedSimpleFamily_gradedVertexSimple) — every simple finite graded `kQ`-module is a shift of a graded vertex simple. Each vertex simple comes with its first-arrow resolution, and the graded quiver comparison and the inverse Cartan matrix `1 − Aᵀ` rest on these.

### Roadmap coverage

Layers 1, 2, 4, 6 and 7 are done.
- **Layer 1.** Its last item, the unique biadditive lift for presented groups, is in the tree as [`TauCeti.PresentedK0.BiadditiveInvariant.bilift`](https://taucetiproject.org/docs/TauCeti/CategoryTheory/GrothendieckGroup/Presentation.html#TauCeti.PresentedK0.BiadditiveInvariant.bilift), although earlier reports had listed it as missing.
- **Layer 4.** It gained its dual-numbers check and the transpose and Hom-dimension statements of §4.3. Algebra-equivalence invariance has no separate algebra-isomorphism statement. It is realised by restricting scalars along a ring isomorphism, with compatibility with the Cartan maps given by [Morita naturality](https://taucetiproject.org/docs/TauCeti/Algebra/Category/ModuleCat/CartanMap/Morita.html#CategoryTheory.Equivalence.cartanMap_comp_finiteProjectiveModulesK0Equiv).
- **Layers 6 and 7.** Their last checks are in: the reindexed source-shift form of graded Ext dimension, and the radicals of `bar(x)(1 − q)y`.

Three layers are partial:
- **Layer 0.** It lacks an explicit statement that isomorphisms are inflations and deflations.
- **Layer 3.** It lacks the series `1 + q² t` for `k[x]/(x²)`. The `1 ⟶ 2` and dual-numbers examples are now done.
- **Layer 5.** The finite-exact-sequence formula is done. It lacks only the two-loop counterexample of §5.8, which is also the non-instance in Layer 6's examples.

## The frontier

- **The `k[x]/(x²)` Betti series** — `1 + q² t`, read off the minimal resolution `0 → A{2} → A → M → 0` over `k[x]`. The low Ext groups computed through that resolution ([`TauCeti.extGradedTruncatedPolynomialOneEquiv`](https://taucetiproject.org/docs/TauCeti/Algebra/Homology/Ext/TruncatedPolynomial.html#TauCeti.extGradedTruncatedPolynomialOneEquiv)) and the absence of a linear resolution are already proved.
- **Isomorphisms as inflations and deflations** — both classes already [contain the identities](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Exact/ExactStructure.html#TauCeti.ExactStructure.instContainsIdentitiesInflations) and respect isomorphisms, so Mathlib's `MorphismProperty.of_isIso` should give the statement directly. Only the stated lemma is missing.
- **The two-loop counterexample of §5.8** — for one vertex with two loops and `X = kQ/Ω`, the sum `⊕ⱼ Ext¹_gr(X, S{j})` is `⊕_ℕ k`, but `Ext¹(X, S)` is `∏_ℕ k`. So no comparison exists in degree one when `kQ` is not Noetherian. This needs the free left ideal `Ω` and a dimension count separating countable from uncountable dimension.
