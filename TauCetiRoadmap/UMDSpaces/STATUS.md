<!--tauceti-status:v1 {"roadmap":"UMDSpaces","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0","ts":"2026-12-24T19:58:16Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"the two-sided randomized Haar estimates with β⁺ and β⁻ on a compatible grid of the line","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"complex interpolation; βₚ(Lᑫ(H)) = p★−1; Garling's lower randomized estimate for ℓ¹ and real L¹(ν)","state":"partial"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"Stein constants of families and the lower growth c(p,q)ᵏ ≤ βᵣ⁺ on Qiu's iterates","state":"partial"}],"readme_sha":"76d92beb9166059328d5106f49780019cca40be30831399b885801c782559c02","roadmap":"UMDSpaces","to_sha":"42c232351753f8efa24db70069ad189c0c6b22a0"}-->
# Status: UMDSpaces

This file documents the status of the UMDSpaces roadmap up until `42c2323` (2026-12-24T19:58:16Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1, 3 and 5 are done: the finite tests, Burkholder's computation βₚ(H) = p★−1, and tangency and decoupling. Layer 2 now lacks only the randomized Haar estimates on the line. Layers 4 and 6 are partial, missing complex interpolation with the Hilbert Lᑫ formula, Garling's ℓ¹ estimate, and Stein constants with the lower bound for Qiu's iterates.

### Named results

- **The Hilbert-space UMD constant** — every nonzero real or complex inner product space has βₚ exactly p★−1 for all p > 1 ([`beta_hilbert`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Hilbert.html#TauCeti.UMD.beta_hilbert)). The constant is sharp even for deterministic rank-one operator contractions on a finite cube.
- **UMD through the Haar system** — for 1 < p < ∞, the Haar projections of any compatible shifted dyadic grid on the line are unconditional in Bochner Lᵖ exactly when βₚ is finite ([`beta_ne_top_iff_gridHaarProjectionFamily_unconditional`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/HaarBasis/Line/Characterization.html#TauCeti.UMD.beta_ne_top_iff_gridHaarProjectionFamily_unconditional)), and the Haar multiplier norm equals βₚ. The same holds on [0,1).
- **Stein's inequality** — on a σ-finite filtration, randomizing the conditional expectations Eⱼfⱼ costs at most the upper randomized constant β⁺ against the randomized fⱼ ([`rademacherELpNorm_le_of_isRelativeCondExp`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Randomized/Stein.html#TauCeti.UMD.RandomBound.rademacherELpNorm_le_of_isRelativeCondExp)). Extrapolation adds the strong maximal, Hardy and weak (1,1) forms.
- **Reflexivity of UMD spaces** — a finite upper randomized bound at one exponent forces reflexivity over ℝ or ℂ, and hence superreflexivity ([`RandomBound.surjective_inclusionInDoubleDual`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Randomized/Reflexive.html#TauCeti.UMD.RandomBound.surjective_inclusionInDoubleDual)).
- **Comparison of tangent martingales** — two martingales that start together and whose increments share conditional laws given the past have terminal Lᵖ norms comparable with constant βₚ² ([`eLpNorm_le_of_tangent_martingaleOnCover`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/MarginalTangency.html#TauCeti.UMD.CubeBound.eLpNorm_le_of_tangent_martingaleOnCover)), improving to βₚ for exchangeable increments.

### Notable definitions and infrastructure

- [The UMD constant βₚ](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Basic.html#TauCeti.UMD.beta) is the least Paley–Walsh phase bound. It controls predictable contractions on every σ-finite filtration with the same constant, and it is the Haar multiplier norm on both [0,1) and the line.
- [The optimal randomized constants](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Randomized/Constants.html#TauCeti.UMD.betaRandom) β⁺ and β⁻ are each at most βₚ, and their product is at least βₚ. They drive Stein's inequality and reflexivity.
- Finite representability now passes from fibres to [their Bochner spaces](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/FinitelyRepresentable/Bochner.html#TauCeti.FinitelyRepresentable.bochner), and every Bochner Lᵖ is [finitely representable in ℓᵖ with the same fibre](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/FiniteRepresentability.html#TauCeti.finitelyRepresentable_Lp_lp). Since βₚ, β⁺ and β⁻ all decrease under (real) finite representability, this moves bounds from sequence spaces to arbitrary Lᵖ.

### Roadmap coverage

- **Layers 1, 3 and 5** are done.
- **Layer 2** is done apart from one item. Projection-family multipliers, the unconditional conditional-difference decomposition of terminal-measurable Lᵖ, and the Haar characterization with least constant βₚ on [0,1) and on every compatible grid of the line are all in. On [0,1), the signed Haar expansion converges unconditionally under finite randomized bounds. The randomized estimates on the line are missing.
- **Layer 4** is partial. It has duality, quotients, ℓᵖ and Bochner sums, second-mean interpolation, the ℓ∞ᴺ and ℓ¹ᴺ growth bounds, failure of UMD for ℓ¹, ℓ∞, c₀ and infinite-dimensional L¹, and reflexivity. Complex interpolation, βₚ(Lᑫ(H)) = p★−1 and Garling's lower randomized estimate for ℓ¹ are missing.
- **Layer 6** is partial. It has Stein's inequality, K-convexity, the transfers between Rademacher and martingale type, the type and cotype of UMD spaces, Qiu's projection norms, the upper bound for the iterates, and the type and cotype of their ℓʳ sum. Stein constants of families and the lower growth c(p,q)ᵏ ≤ βᵣ⁺ are missing.

## The frontier

- **Stein constants and the failure of UMD for Qiu's sum**: define the Stein constant of a family, bound it by β⁺ for 1-unconditional families, prove it is multiplicative over tensor products, and derive c(p,q)ᵏ ≤ βᵣ⁺ on the iterates. The [lexicographic filtration](https://taucetiproject.org/docs/TauCeti/Probability/Process/Filtration/Lexicographic.html#MeasureTheory.Filtration.lexicographic) that the product argument needs, and conditional factorization of bilinear products of independent observables, are now in place. This is the last input for a reflexive space that fails UMD.
- **Randomized Haar estimates on the line**: the two-sided bounds ‖f‖ₚ/β⁻ ≤ randomized norm ≤ β⁺‖f‖ₚ on a compatible grid.
- **Garling's estimate for ℓ¹**: the lower randomized bound for real ℓ¹ on general filtrations. Its transfer to every real L¹(ν) should then follow from the new finite representability of L¹(ν) in ℓ¹.
- **Complex interpolation of βₚ**: the bound on Calderón's space and, from it, βₚ(Lᑫ(H)) = p★−1 for q between 2 and p. The [complex method space](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Interpolation/ComplexMethod/Basic.html#TauCeti.CompatibleCouple.ComplexMethodSpace) is in the index, but no UMD bound on it is.
