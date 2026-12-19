<!--tauceti-status:v1 {"roadmap":"UMDSpaces","to_sha":"5eceea9073037a033fd61c84f586d182422eb7f2","ts":"2026-12-16T20:11:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the binary coefficient 8(3e+1)(p/q + p′/q′) in change of exponent; the proved comparison has loss 226 p p′","state":"partial"},{"id":"Layer 2","remaining":"Banach-valued Haar projections on the line and their unconditional constant","state":"partial"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","remaining":"complex interpolation; Hilbert Lᑫ formula; logarithmic upper bound for ℓ∞ᴺ; Garling's lower randomized estimate for ℓ¹","state":"partial"},{"id":"Layer 5","remaining":"β² bound for marginal tangency; decoupling on a tree of atoms","state":"partial"},{"id":"Layer 6","remaining":"Stein's inequality; type constant below √m without ℓ¹ₘ, hence type of UMD spaces; Stein constants, c(∞,q), iterated growth","state":"partial"}],"readme_sha":"76d92beb9166059328d5106f49780019cca40be30831399b885801c782559c02","roadmap":"UMDSpaces","to_sha":"5eceea9073037a033fd61c84f586d182422eb7f2"}-->
# Status: UMDSpaces

This file documents the status of the UMDSpaces roadmap up until `5eceea9` (2026-12-16T20:11:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 3 is done: Burkholder's method gives the Hilbert-space constant βₚ(H) = p★−1, sharp differential subordination and the square-function estimates. The other five layers are partial. The most substantial gaps are marginal tangency and decoupling on trees of atoms, Stein's inequality and the type of UMD spaces, complex interpolation, the Haar system on the line, and Qiu's iterated spaces.

### Named results

- **The Hilbert-space UMD constant** — every nonzero real or complex inner product space has βₚ exactly p★−1 for all p > 1 ([`beta_hilbert`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Hilbert.html#TauCeti.UMD.beta_hilbert)).
- **Hilbert-space differential subordination** — if the initial norm and every jump norm of one Hilbert-valued martingale on a cover are dominated by those of another, its terminal Lᵖ norm is at most p★−1 times the other's ([`eLpNorm_le_of_differential_subordination`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Subordination/Basic.html#TauCeti.MartingaleOnCover.eLpNorm_le_of_differential_subordination)). There is also [an integer-time version](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Subordination/TwoSided.html#TauCeti.MartingaleOnCover.eLpNorm_le_of_differential_subordination_int) through backward limits.
- **Reflexivity of UMD spaces** — a finite upper randomized bound at one exponent forces reflexivity over ℝ or ℂ ([`RandomBound.surjective_inclusionInDoubleDual`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Randomized/Reflexive.html#TauCeti.UMD.RandomBound.surjective_inclusionInDoubleDual)). The bound passes to finitely representable spaces, so UMD spaces are superreflexive.
- **The tangent comparison** — take two martingales with the same start and conditionally exchangeable increment pairs. A predictable scalar contraction of one is bounded by βₚ times the terminal norm of the other ([`eLpNorm_scalarTransform_predictable_le_of_exchangeable_martingaleOnCover`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Tangent.html#TauCeti.UMD.CubeBound.eLpNorm_scalarTransform_predictable_le_of_exchangeable_martingaleOnCover)). Conversely, this comparison [characterizes the real-sign constant](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Exchangeable.html#TauCeti.UMD.cubeBound_iff_exchangeable_martingale_comparison).
- **Decoupling of independent differences** — conditionally independent, conditionally identically distributed martingale differences with predictable operator coefficients can be decoupled when the output space is UMD ([`eLpNorm_sum_clm_apply_le_of_condIndep`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Decoupling.html#TauCeti.UMD.CubeBound.eLpNorm_sum_clm_apply_le_of_condIndep)). Decoupling along one vector [recovers the randomized bounds](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Randomized/Decoupling.html#TauCeti.UMD.cubeRandomBound_of_operator_decoupling).

### Notable definitions and infrastructure

- [The UMD constant βₚ](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Basic.html#TauCeti.UMD.beta) is the least Paley–Walsh phase bound. With the same constant it controls [predictable scalar contractions on every σ-finite filtration](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Predictable/Martingale.html#TauCeti.UMD.CubeBound.eLpNorm_scalarTransform_predictable_le_of_martingaleOnCover) and gives every Bochner Lᵖ function an [unconditional martingale expansion](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Series.html#TauCeti.UMD.CubeBound.exists_martingale_decomposition).
- [The optimal randomized constants](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Randomized/Constants.html#TauCeti.UMD.betaRandom) β⁺ and β⁻ satisfy max(β⁺, β⁻) ≤ βₚ ≤ β⁻β⁺. They turn Rademacher type and cotype into martingale type and cotype, and they control the signed Haar expansion.
- [The Banach-valued Haar projection family](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/HaarBasis/Projection.html#TauCeti.unitInterval.haarProjectionFamily) on [0,1) has multiplier constant exactly βₚ, and its projections are the differences of the dyadic martingale that splits one parent at a time.

### Roadmap coverage

- **Layer 3** is done: zigzag concavity, Burkholder's certificate, the sharp lower bound, differential subordination on a cover and in integer time, and [Burkholder's square-function estimates](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/SquareFunction/Bounds.html#TauCeti.MartingaleOnCover.eLpNorm_jumpNorm_two_le). The corollary for predictable operator contractions is not stated separately.
- **Layer 1** is done except for the binary coefficient 8(3e+1)(p/q + p′/q′). Change of exponent is proved with [loss 226 p p′](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/ChangeExponent/Uniform.html#TauCeti.UMD.beta_le_mul_conjExponent).
- **Layer 2** is done except for the Haar projections on the line. All of §2.1, the Haar theory on [0,1), and the decomposition by general martingale differences are in place.
- **Layer 4** has duality, quotients, ℓᵖ sums, Bochner spaces, second-mean interpolation, the failure of UMD for ℓ¹, ℓ∞, c₀ and infinite-dimensional L¹, and reflexivity. Complex interpolation, the Hilbert Lᑫ formula, the logarithmic upper bound for ℓ∞ᴺ and Garling's ℓ¹ estimate are missing.
- **Layer 5** has the exchangeable-pair comparison and its converse, two-sided transforms, and decoupling on product spaces with its converse. Marginal tangency and the tree of atoms are missing.
- **Layer 6** has the K-convexity bound and its independence of exponent, the type and cotype transfers, dual type giving cotype, finite type constants with submultiplicativity, and Qiu's projection norms on the diagonal and at the endpoints.

## The frontier

- **Type of UMD spaces**: show that a space without almost isometric copies of ℓ¹ₘ has finite type-two constant below √m. Submultiplicativity, power growth giving type, and dual type giving cotype are proved, so this one step gives nontrivial type and finite cotype.
- **Marginal tangency and atom-tree decoupling**: the β² comparison when only the marginal conditional laws agree, and decoupling of a refining partition into cells. The exchangeable-pair comparison they reduce to is proved.
- **Stein's inequality**: the randomized conditional-expectation estimate bounded by β⁺ is not in the index.
- **Remaining Layer 4 estimates**: the complex-method bound and with it βₚ(Lᑫ(H)) = p★−1, Garling's lower randomized estimate for ℓ¹, and the logarithmic upper bound for ℓ∞ᴺ. That real L¹ is [finitely representable in ℓ¹](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/L1Space/FiniteRepresentability.html#TauCeti.finitelyRepresentable_L1_lp) is already available for the Garling step.
- **Haar on the line and Qiu's iterates**: the Banach-valued Haar projections on ℝ, then Stein constants of families, the exact c(∞,q), and exponential growth of βᵣ on iterated ℓᵖ₂(ℓᑫ₂).
