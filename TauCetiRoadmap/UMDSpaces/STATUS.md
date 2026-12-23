<!--tauceti-status:v1 {"roadmap":"UMDSpaces","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"unconditional Haar decomposition on the line with least constant βₚ, and the randomized bounds there","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"complex interpolation; βₚ(Lᑫ(H)) = p★−1; Garling's lower randomized estimate for ℓ¹ and real L¹(ν)","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"Stein constants of families and the lower growth c(p,q)ᵏ ≤ βᵣ⁺ on Qiu's iterates","state":"partial"}],"readme_sha":"76d92beb9166059328d5106f49780019cca40be30831399b885801c782559c02","roadmap":"UMDSpaces","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: UMDSpaces

This file documents the status of the UMDSpaces roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1, 3 and 5 are done. They cover the finite tests, Burkholder's computation βₚ(H) = p★−1, and tangency and decoupling. Layers 2, 4 and 6 are partial. Their main gaps are the Haar decomposition on the line, complex interpolation with the Hilbert Lᑫ formula, Garling's ℓ¹ estimate, and Stein constants with the lower bound for Qiu's iterates.

### Named results

- **The Hilbert-space UMD constant**: every nonzero real or complex inner product space has βₚ exactly p★−1 for all p > 1 ([`beta_hilbert`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Hilbert.html#TauCeti.UMD.beta_hilbert)).
- **Stein's inequality**: on a σ-finite filtration, randomizing the conditional expectations Eⱼfⱼ costs at most the upper randomized constant β⁺ against the randomized fⱼ ([`rademacherELpNorm_le_of_isRelativeCondExp`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Randomized/Stein.html#TauCeti.UMD.RandomBound.rademacherELpNorm_le_of_isRelativeCondExp)). Extrapolation also gives the strong maximal and weak (1,1) forms.
- **Type and cotype of UMD spaces**: a real or complex Banach space with finite βₚ has Rademacher type s > 1 and finite cotype ([`exists_nontrivialType_of_beta_ne_top`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/TypeCotype.html#TauCeti.UMD.exists_nontrivialType_of_beta_ne_top), [`exists_hasCotype_of_beta_ne_top`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/TypeCotype.html#TauCeti.UMD.exists_hasCotype_of_beta_ne_top)). It also has the corresponding martingale type and cotype.
- **Reflexivity of UMD spaces**: a finite upper randomized bound at one exponent forces reflexivity over ℝ or ℂ, and hence superreflexivity ([`RandomBound.surjective_inclusionInDoubleDual`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Randomized/Reflexive.html#TauCeti.UMD.RandomBound.surjective_inclusionInDoubleDual)).
- **Comparison of tangent martingales**: suppose two martingales start together and their increments have the same conditional laws given the past. Then their terminal Lᵖ norms, and predictable scalar transforms, compare with constant βₚ² ([`eLpNorm_le_of_tangent_martingaleOnCover`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/MarginalTangency.html#TauCeti.UMD.CubeBound.eLpNorm_le_of_tangent_martingaleOnCover)). For exchangeable increment pairs the constant improves to βₚ.

### Notable definitions and infrastructure

- [The UMD constant βₚ](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Basic.html#TauCeti.UMD.beta) is the least Paley–Walsh phase bound. It controls predictable contractions on every σ-finite filtration with the same constant. On [0,1) it is [exactly the norm of the Haar multiplier map](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/HaarBasis/Characterization.html#TauCeti.unitInterval.enorm_haarProjectionFamily_multiplier).
- [The optimal randomized constants](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Randomized/Constants.html#TauCeti.UMD.betaRandom) β⁺ and β⁻ are each at most βₚ, and their product is at least βₚ. They drive Stein's inequality and the passage from Rademacher to martingale type and cotype.
- [Atom trees](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Measure/AtomTree.html#TauCeti.AtomTree) are integer-indexed refining partitions into cells of positive finite mass, on a possibly infinite base measure. Their resampling filtration makes the original and resampled level sums conditionally exchangeable, which is how decoupling on a tree of atoms is proved.

### Roadmap coverage

- **Layers 1, 3 and 5** are done. Layer 5 now includes the βₚ² bound for tangent martingales and [decoupling on a tree of atoms](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/AtomTree.html#TauCeti.UMD.CubeBound.eLpNorm_sum_indicator_resample_le) in both directions, including for series.
- **Layer 2** is done on [0,1), where finite βₚ is equivalent to unconditionality of the Haar projections. On the line, the index has shifted dyadic grids, Haar approximation, density of the grid ranges for 1 < p < ∞, and the [finite multiplier bound by βₚ](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/HaarBasis/Line/UMD.html#TauCeti.UMD.CubeBound.eLpNorm_sum_smul_gridPiece_le). It does not have an unconditional decomposition on the line, the matching lower bound, or the randomized estimates there.
- **Layer 4** is partial. It has duality, quotients, ℓᵖ and Bochner sums, second-mean interpolation, the ℓ∞ᴺ and ℓ¹ᴺ growth bounds, failure of UMD for ℓ¹, ℓ∞, c₀ and infinite-dimensional L¹, and reflexivity. Complex interpolation, βₚ(Lᑫ(H)) = p★−1 and Garling's lower randomized estimate for ℓ¹ are missing.
- **Layer 6** is partial. It has Stein's inequality, K-convexity, the transfers between Rademacher and martingale type, the type and cotype of UMD spaces, Qiu's projection norms, the upper bound for the iterates, and [the type and cotype of their ℓʳ sum](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Lp/PiLp/QiuIterate/TypeCotype.html#TauCeti.QiuIterate.hasCotype_lp). Stein constants of families and the lower growth c(p,q)ᵏ ≤ βᵣ⁺ are missing.

## The frontier

- **Haar decomposition on the line**: density and the finite multiplier bound are both in place. What remains is to combine them into an unconditional decomposition on each compatible grid, and to embed a binary cube in one interval to show that βₚ is the least constant.
- **Stein constants and the failure of UMD for Qiu's sum**: define the Stein constant of a family, prove that it is at most β⁺ for 1-unconditional families and multiplicative over tensor products, and derive c(p,q)ᵏ ≤ βᵣ⁺ on the iterates. Stein's inequality, Qiu's projection norms and reflexivity of the sum are already in. This lower bound is the one remaining input for a reflexive space that fails UMD.
- **Complex interpolation of βₚ**: the bound on Calderón's space and, from it, βₚ(Lᑫ(H)) = p★−1 for q between 2 and p. The [complex method space](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Interpolation/ComplexMethod/Basic.html#TauCeti.CompatibleCouple.ComplexMethodSpace) itself is in the index, but no UMD bound on it is.
- **Garling's estimate for ℓ¹**: the lower randomized bound for real ℓ¹ on general filtrations, and its transfer to every real L¹(ν).
