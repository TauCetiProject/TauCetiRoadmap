<!--tauceti-status:v1 {"roadmap":"UMDSpaces","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772","ts":"2026-12-13T22:06:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"same-constant transfer of the deterministic cube bound to general σ-finite filtrations; change of exponent between p and q","state":"partial"},{"id":"Layer 2","remaining":"Haar projections on the line; βₚ as the Banach-valued Haar unconditional constant; martingale-difference decompositions","state":"partial"},{"id":"Layer 3","remaining":"sharp differential subordination beyond finite-range martingales, including integer time","state":"partial"},{"id":"Layer 4","remaining":"complex interpolation; Hilbert Lq formula; ℓ∞ᴺ upper bounds and β⁻ lower bound; Garling's ℓ¹ estimate; reflexivity and superreflexivity of UMD spaces","state":"partial"},{"id":"Layer 5","remaining":"predictable scalar transforms on general filtrations; tangent terminal comparison; decoupling on products and trees of atoms","state":"partial"},{"id":"Layer 6","remaining":"Stein's inequality and ‖πₙ‖≤β⁺; martingale type/cotype from UMD; missing ℓ¹ block; Stein constants and iterated ℓᵖ(ℓᑫ) growth","state":"partial"}],"readme_sha":"76d92beb9166059328d5106f49780019cca40be30831399b885801c782559c02","roadmap":"UMDSpaces","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772"}-->
# Status: UMDSpaces

This file documents the status of the UMDSpaces roadmap up until `ef762a2` (2026-12-13T22:06:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The two central computations are in place: the exact Hilbert constant βₚ(H) = p★−1, and the stability of βₚ under duality, Bochner spaces, ℓᵖ sums, subspaces, quotients and finite representability. ℓ¹, ℓ∞ and c₀ are shown to fail UMD. No layer is complete. The largest remaining gaps are general differential subordination, change of exponent, the Haar constant, reflexivity of UMD spaces, and everything past preparatory lemmas in tangency, decoupling and Stein's inequality.

### Named results

- **The Hilbert-space UMD constant**: every nonzero real or complex inner product space has βₚ exactly p★−1 for all p > 1 ([`beta_hilbert`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Hilbert.html#TauCeti.UMD.beta_hilbert)). The lower half, βₚ ≥ p★−1, holds on every space with a nonzero seminorm ([`max_conjExponent_sub_one_le_beta`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Burkholder/LowerBound.html#TauCeti.UMD.max_conjExponent_sub_one_le_beta)).
- **Burkholder's certificate**: a cube bound C holds exactly when ‖y‖ᵖ−Cᵖ‖x‖ᵖ has a normalized, homogeneous, phase-invariant zigzag-concave majorant, with no loss in the constant ([`burkholder_certificate`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Burkholder/Envelope.html#TauCeti.UMD.burkholder_certificate)).
- **Burkholder's Hilbert square-function inequalities**: for martingales on a cover and every p > 1, the square function and the terminal value control each other in Lᵖ with constant p★−1 ([`eLpNorm_jumpNorm_two_le`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/SquareFunction/Bounds.html#TauCeti.MartingaleOnCover.eLpNorm_jumpNorm_two_le), [`eLpNorm_le_jumpNorm_two`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/SquareFunction/Bounds.html#TauCeti.MartingaleOnCover.eLpNorm_le_jumpNorm_two)).
- **Duality of the UMD constant**: a Banach space and its dual have equal constants at conjugate exponents, including when the constants are infinite ([`beta_dual`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Duality.html#TauCeti.UMD.beta_dual)).
- **ℓ¹, ℓ∞ and c₀ are not UMD**: the constant of ℓ∞ᴺ grows at least like half of log₂ N ([`log_div_two_le_beta_pi`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/NonUMD.html#TauCeti.UMD.log_div_two_le_beta_pi)), so these sequence spaces have infinite constant ([`beta_lp_one_eq_top`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/NonUMD.html#TauCeti.UMD.beta_lp_one_eq_top)).

### Notable definitions and infrastructure

- [The UMD constant βₚ](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Basic.html#TauCeti.UMD.beta) is the least Paley–Walsh phase bound. It takes values in the extended reals and is attained when finite. Predictable contractions and transforms of the initial value test the same constants.
- [The optimal randomized constants](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Randomized/Constants.html#TauCeti.UMD.betaRandom) β⁺ and β⁻ are tested on finite probability filtrations. Each transfers separately to Lᵖ difference sequences on σ-finite filtrations, and βₚ ≤ β⁻β⁺.
- [The Banach-valued Haar projection family](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/HaarBasis/Projection.html#TauCeti.unitInterval.haarProjectionFamily) on [0,1) has dense finite spans for 1 ≤ p < ∞. This puts the Haar system into the general multiplier theory of §2.1.

### Roadmap coverage

All six layers are partial.

- **Layer 1** has βₚ, both randomized constants with their product bound, predictable and initial-value tests, and βᴿ ≤ βℂ ≤ (π/2)βᴿ. The randomized bounds reach every σ-finite filtration. The deterministic bound reaches only dyadic filtrations and binary models with the same constant. Change of exponent is missing.
- **Layer 2** has §2.1 in full, including closed-span restriction. In §2.2 the Haar expansion on [0,1) converges and its projections form a projection family. The line case and the identification of βₚ with the Haar unconditional constant are absent.
- **Layer 3** is done except for differential subordination beyond finite-range martingales (and beyond L²). The certificate, the scalar lower bound, the exact Hilbert formula and the square function are all proved.
- **Layer 4** has duality, quotients, sums, Bochner spaces, second-mean interpolation and the ℓ∞ᴺ lower bounds for β and β⁺. It also has reflexivity from martingale type or cotype. Complex interpolation, the Hilbert Lᑫ formula, the ℓ∞ᴺ upper bounds, Garling's ℓ¹ estimate, and reflexivity and superreflexivity of UMD spaces are missing.
- **Layers 5 and 6** have only groundwork: conditional laws, predictable transforms on the cube, Walsh extraction, dual type giving cotype, and Qiu's projection.

## The frontier

- **Reflexivity of UMD spaces**: the ingredients are now in place. Nonreflexive spaces carry unit-ball tree martingales with jumps bounded below, the upper randomized constant of ℓ∞ᴺ is at least of order √(log N) ([`sqrt_log_le_betaCubeRandom_sup`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Randomized/Growth.html#TauCeti.UMD.sqrt_log_le_betaCubeRandom_sup)), and β⁺ passes to Bochner spaces. Combining them remains, and finite representability then gives superreflexivity.
- **General differential subordination**: extend the finite-range Lᵖ theorem to martingales on a cover and to integer time, using the existing initial-value cutoff.
- **βₚ on general filtrations, and predictable transforms there**: transfer the deterministic cube bound with the same constant to arbitrary finite Lᵖ difference sequences, as is already done for β⁺ and β⁻. This is the prerequisite for the predictable-transform and tangency results of Layer 5.
- **Change of exponent**: finiteness of βₚ at one p implying it at all p. The binary transform extrapolation it uses from BanachValuedMartingales §6.3 does not appear in the index.
- **βₚ as the Haar constant (§2.2)**: the Haar projection family exists. Its least unconditional multiplier bound still has to be identified with βₚ, on [0,1) and on the line.
