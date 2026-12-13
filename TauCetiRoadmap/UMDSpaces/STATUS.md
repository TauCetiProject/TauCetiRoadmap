<!--tauceti-status:v1 {"roadmap":"UMDSpaces","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"change of exponent between p and q; transfer of the cube bound to finite filtrations with arbitrary atom masses","state":"partial"},{"id":"Layer 2","remaining":"Haar projections on the line; βₚ as the Banach-valued Haar unconditional constant; martingale-difference decompositions","state":"partial"},{"id":"Layer 3","remaining":"converse Burkholder certificate and βₚ(H) ≥ p★−1; subordination beyond finite range and integer time; Hilbert square function","state":"partial"},{"id":"Layer 4","remaining":"complex interpolation; Hilbert Lq formula; ℓ∞ᴺ upper bounds and β± lower bounds; Garling's ℓ¹ estimate; reflexivity and superreflexivity","state":"partial"},{"id":"Layer 5","remaining":"predictable scalar transforms; tangent terminal comparison; decoupling on products and trees of atoms","state":"partial"},{"id":"Layer 6","remaining":"Stein's inequality and ‖πₙ‖≤β⁺; martingale type/cotype from UMD; missing ℓ¹ block; Stein constants and iterated ℓᵖ(ℓᑫ) growth","state":"partial"}],"readme_sha":"76d92beb9166059328d5106f49780019cca40be30831399b885801c782559c02","roadmap":"UMDSpaces","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: UMDSpaces

This file documents the status of the UMDSpaces roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The UMD constant βₚ is now defined. Layer 4's stability theory (duality, ℓᵖ sums, Bochner spaces, subspaces, quotients, finite representability) is largely in place, and so is the obstruction showing ℓ¹, ℓ∞ and c₀ are not UMD. On Hilbert spaces only the upper bound βₚ ≤ p★−1 is proved, not the equality. No layer is complete. Tangency, decoupling, Stein's inequality and the iterated mixed-norm example have only preparatory lemmas.

### Named results

- **The Hilbert-space upper bound**: on every real or complex inner product space βₚ ≤ p★−1 for all p > 1 ([`beta_hilbert_le`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Hilbert.html#TauCeti.UMD.beta_hilbert_le)), and β₂ = 1 exactly on nonzero spaces ([`beta_two`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Hilbert.html#TauCeti.UMD.beta_two)).
- **Sharp differential subordination, finite-range case**: if g's initial norm and jumps are dominated by f's, then ‖gₙ‖ₚ ≤ (p★−1)‖fₙ‖ₚ for finite-range Hilbert-valued martingales. The proof comes from the zigzag-concave Burkholder function ([`eLpNorm_le_of_finite_range_differential_subordination`](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/Subordination/Simple.html#MeasureTheory.Martingale.eLpNorm_le_of_finite_range_differential_subordination)).
- **Duality of the UMD constant**: a Banach space and its dual have equal constants at conjugate exponents, including when they are infinite ([`beta_dual`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Duality.html#TauCeti.UMD.beta_dual)).
- **Bochner spaces and ℓᵖ sums**: at the matching exponent, Lᵖ(ν;X) has the same constant as X whenever ν has a set of positive finite mass ([`beta_bochner`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Bochner.html#TauCeti.UMD.beta_bochner)). An ℓᵖ sum has the supremum of its coordinate constants ([`beta_lp`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/DirectSum.html#TauCeti.UMD.beta_lp)).
- **ℓ¹, ℓ∞ and c₀ are not UMD**: the constant of ℓ∞ᴺ is at least half of ⌊log₂ N⌋ ([`log_div_two_le_beta_pi`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/NonUMD.html#TauCeti.UMD.log_div_two_le_beta_pi)), so any space uniformly containing these has infinite constant ([`beta_eq_top_of_linfty_blocks`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/NonUMD.html#TauCeti.UMD.beta_eq_top_of_linfty_blocks)).

### Notable definitions and infrastructure

- [The UMD constant βₚ](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Basic.html#TauCeti.UMD.beta) is the least Paley–Walsh phase bound, valued in the extended reals and attained when finite. Every stability theorem above is stated for it.
- [The optimal randomized constants](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Randomized/Constants.html#TauCeti.UMD.betaRandom) β⁺ and β⁻ are tested on finite probability filtrations, with dyadic counterparts satisfying βₚ ≤ β⁻β⁺. They are kept separate, as the README asks, so that each transfers on its own.
- [Zigzag concavity](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Zigzag.html#TauCeti.ZigzagConcave), characterized by finite Jensen tests, is the language of the Burkholder certificates behind the Hilbert bound.

### Roadmap coverage

All six layers are partial.

- **Layer 1** has βₚ with attainment, isometry invariance and the lower bound 1, plus both randomized constants and their product bound. It also has the comparison βᴿ ≤ βℂ ≤ (π/2)βᴿ. The cube bound reaches dyadic filtrations and binary models, and one-split bounds reach general σ-finite covers. The bridge between these two, approximating arbitrary atom masses by dyadic ones, is not visible in the index. Change of exponent is missing.
- **Layer 2** has §2.1 in full, now including the adjoint randomized criterion. In §2.2 the Banach-valued Haar expansion on [0,1) converges in Lᵖ for 1 ≤ p < ∞ and is the dyadic conditional expectation. The line case and the identification of the Haar unconditional constant with βₚ are absent.
- **Layer 3** has the Burkholder function, the certificate direction, the scalar lower bound from a homogeneous majorant and finite-range subordination. The converse certificate, general subordination and the square function are not there.
- **Layer 4** has duality, quotients, sums, Bochner spaces, the second-mean interpolation bound and the ℓ∞ᴺ lower bound. Complex interpolation, the Hilbert Lᑫ formula, the ℓ∞ᴺ upper bounds and reflexivity are missing.
- **Layers 5 and 6** have only lemmas: conditional exchangeability, Walsh extraction, dual type giving cotype, and Qiu's projection.

## The frontier

- **The exact Hilbert constant βₚ(H) = p★−1**: the upper bound and the final scalar step from a homogeneous zigzag majorant are proved. What remains is the converse certificate, which builds that majorant from a cube bound through the payoff envelope over spliced trees. Duality, now available, should then give the case p < 2.
- **Subordination for general martingales**: extend the finite-range theorem to Lᵖ martingales on a cover and to integer time, using the existing cutoff. Then apply the square-function lift.
- **Reflexivity of UMD spaces**: nonreflexive spaces already carry unit-ball tree martingales with jumps bounded below, and the Rademacher embedding of ℓ∞ᴺ into Bochner space has landed. What is left is to combine these with the ℓ∞ᴺ lower bound for β⁺ (only the deterministic one is proved), then finite representability for superreflexivity.
- **Change of exponent**: finiteness of βₚ at one p implying it at all p, via binary transform extrapolation from BanachValuedMartingales, is not established.
- **βₚ as the Haar constant (§2.2)**: the vector-valued Haar expansion converges. Its unconditional constant still has to be identified with βₚ on [0,1) and the line.
