<!--tauceti-status:v1 {"roadmap":"UMDSpaces","to_sha":"12b68760e4bb6a1b77c50bfda4370eb41e9e4dc6","ts":"2026-12-14T14:53:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"change of exponent: finiteness of βₚ at one p implies finiteness at all p, with the 8(3e+1)(p/q + p′/q′) comparison","state":"partial"},{"id":"Layer 2","remaining":"Haar projections on the line; unconditional decomposition by general scalar martingale differences","state":"partial"},{"id":"Layer 3","remaining":"sharp differential subordination beyond finite-range martingales, including martingales on a cover and integer time","state":"partial"},{"id":"Layer 4","remaining":"complex interpolation; Hilbert Lq formula; logarithmic upper bound for ℓ∞ᴺ; Garling's lower randomized estimate for ℓ¹","state":"partial"},{"id":"Layer 5","remaining":"predictable scalar transforms on general filtrations; tangent terminal comparison; decoupling on products and trees of atoms","state":"partial"},{"id":"Layer 6","remaining":"Stein's inequality; martingale type/cotype from UMD; missing ℓ¹ block; Stein constants and iterated ℓᵖ(ℓᑫ) growth","state":"partial"}],"readme_sha":"76d92beb9166059328d5106f49780019cca40be30831399b885801c782559c02","roadmap":"UMDSpaces","to_sha":"12b68760e4bb6a1b77c50bfda4370eb41e9e4dc6"}-->
# Status: UMDSpaces

This file documents the status of the UMDSpaces roadmap up until `12b6876` (2026-12-14T14:53:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Hilbert-space constant βₚ(H) = p★−1 is proved exactly, and so are the stability of βₚ under duality, Bochner spaces, ℓᵖ sums, subspaces, quotients and finite representability, and the reflexivity and superreflexivity of UMD spaces. No layer is complete. The main gaps are change of exponent, differential subordination beyond finite-range martingales, complex interpolation, and the theorems on tangency, decoupling and Stein's inequality, which so far have only groundwork.

### Named results

- **The Hilbert-space UMD constant**: every nonzero real or complex inner product space has βₚ exactly p★−1 for all p > 1 ([`beta_hilbert`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Hilbert.html#TauCeti.UMD.beta_hilbert)). The lower bound βₚ ≥ p★−1 holds on every space with a nonzero seminorm ([`max_conjExponent_sub_one_le_beta`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Burkholder/LowerBound.html#TauCeti.UMD.max_conjExponent_sub_one_le_beta)).
- **Burkholder's certificate**: a cube bound C holds exactly when ‖y‖ᵖ−Cᵖ‖x‖ᵖ has a normalized, homogeneous, phase-invariant zigzag-concave majorant, with no loss in the constant ([`burkholder_certificate`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Burkholder/Envelope.html#TauCeti.UMD.burkholder_certificate)).
- **Reflexivity of UMD spaces**: a finite upper randomized bound at one exponent forces reflexivity over ℝ or ℂ ([`RandomBound.surjective_inclusionInDoubleDual`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Randomized/Reflexive.html#TauCeti.UMD.RandomBound.surjective_inclusionInDoubleDual)). The bound is at most βₚ, and it reaches every finitely representable space, so UMD spaces are superreflexive ([`surjective_inclusionInDoubleDual_of_finitelyRepresentable`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Randomized/Reflexive.html#TauCeti.UMD.RandomBound.surjective_inclusionInDoubleDual_of_finitelyRepresentable)).
- **Duality of the UMD constant**: a Banach space and its dual have equal constants at conjugate exponents, including when the constants are infinite ([`beta_dual`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Duality.html#TauCeti.UMD.beta_dual)).
- **ℓ¹, ℓ∞, c₀ and infinite-dimensional L¹ are not UMD**: the constant of ℓ∞ᴺ grows at least like ½ log₂ N ([`log_div_two_le_beta_pi`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/NonUMD.html#TauCeti.UMD.log_div_two_le_beta_pi)), which rules out the sequence spaces ([`beta_lp_one_eq_top`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/NonUMD.html#TauCeti.UMD.beta_lp_one_eq_top)) and every infinite-dimensional scalar L¹ ([`beta_bochner_one_eq_top_of_not_finiteDimensional`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/L1.html#TauCeti.UMD.beta_bochner_one_eq_top_of_not_finiteDimensional)).

### Notable definitions and infrastructure

- [The UMD constant βₚ](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Basic.html#TauCeti.UMD.beta) is the least Paley–Walsh phase bound in the extended reals, attained when finite. The same constant now governs predictable contractions, initial-value transforms, and every finite Lᵖ difference sequence on a σ-finite filtration ([`eLpNorm_sum_smul_le_of_lpDifferences`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Martingale.html#TauCeti.UMD.CubeBound.eLpNorm_sum_smul_le_of_lpDifferences)).
- [The optimal randomized constants](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Randomized/Constants.html#TauCeti.UMD.betaRandom) β⁺ and β⁻ are tested on finite probability filtrations and reach σ-finite filtrations. They satisfy max(β⁺, β⁻) ≤ βₚ ≤ β⁻β⁺, so finiteness of βₚ is equivalent to finiteness of both. β⁺ bounds the first-order Rademacher projection, which gives K-convexity.
- [The Banach-valued Haar projection family](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/HaarBasis/Projection.html#TauCeti.unitInterval.haarProjectionFamily) on [0,1) has dense finite spans for 1 ≤ p < ∞. Its contractive multipliers are bounded by exactly the cube constant, and a bound for them gives back the cube bound ([`cubeBound_of_haar_multiplier_bound`](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/HaarBasis/PaleyWalsh.html#TauCeti.UMD.cubeBound_of_haar_multiplier_bound)).

### Roadmap coverage

All six layers are partial.

- **Layer 1** has everything except change of exponent. That includes the randomized constants, predictable and initial-value tests, the same-constant transfer to σ-finite filtrations, and βᴿ ≤ βℂ ≤ (π/2)βᴿ.
- **Layer 2** has all of §2.1. On [0,1), Haar expansions converge and βₚ is the Haar multiplier constant. The Haar system on the line and the unconditional decomposition by general martingale differences are missing.
- **Layer 3** is done except for sharp differential subordination beyond finite-range martingales. Burkholder's square-function inequalities are also proved.
- **Layer 4** has duality, quotients, ℓᵖ sums, Bochner spaces, second-mean interpolation, the ℓ∞ᴺ lower bounds for β, β⁺ and β⁻, the bound βₚ(ℓ∞ᴺ) ≤ N^(1/p)(p★−1), and reflexivity and superreflexivity. Complex interpolation, the Hilbert Lᑫ formula, the logarithmic upper bound for ℓ∞ᴺ and Garling's ℓ¹ estimate are missing.
- **Layers 5 and 6** have groundwork only. Layer 5 has conditional laws and predictable transforms on the cube. Layer 6 has the bound ‖πₙ‖ ≤ β⁺, dual type giving cotype, and Qiu's projection.

## The frontier

- **Change of exponent**: finiteness of βₚ at one p implying it at all p. This also gates the logarithmic upper bound for ℓ∞ᴺ. The binary transform extrapolation from BanachValuedMartingales §6.3 that it uses does not appear in the index.
- **Predictable transforms on general filtrations, then tangency**: deterministic phases now transfer to every σ-finite filtration with the same constant. Predictable coefficients are next, and they gate tangency and decoupling.
- **General differential subordination**: extend the finite-range Lᵖ theorem to martingales on a cover and to integer time. The initial-value cutoff and the L² version on a cover are already in place.
- **Stein's inequality and martingale type and cotype from UMD**: the K-convexity bound and relative conditional expectations exist. The randomized conditional-expectation estimate and the transfer of Rademacher type and cotype to martingale type and cotype remain.
- **Complex interpolation and the Hilbert Lᑫ formula**: the real second-mean case is done. The complex-method estimate, and with it βₚ(Lᑫ(H)) = p★−1 for q between 2 and p, are not established.
