<!--tauceti-status:v1 {"roadmap":"UMDSpaces","to_sha":"c123f34acee74ef35ea17a0c943b9a69912689fe","ts":"2026-12-15T21:04:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the binary coefficient 8(3e+1)(p/q + p′/q′) in change of exponent; the proved comparison has loss 226 p p′","state":"partial"},{"id":"Layer 2","remaining":"Haar projections on the line; unconditional decomposition by general scalar martingale differences","state":"partial"},{"id":"Layer 3","remaining":"Lᵖ differential subordination beyond finite-range martingales, on a cover and in integer time","state":"partial"},{"id":"Layer 4","remaining":"complex interpolation; Hilbert Lᑫ formula; logarithmic upper bound for ℓ∞ᴺ; Garling's lower randomized estimate for ℓ¹","state":"partial"},{"id":"Layer 5","remaining":"marginal tangency with β²; decoupling on product spaces and on trees of atoms","state":"partial"},{"id":"Layer 6","remaining":"Stein's inequality; missing ℓ¹ block and type of UMD spaces; Stein constants, c(∞,q) and iterated ℓᵖ(ℓᑫ) growth","state":"partial"}],"readme_sha":"76d92beb9166059328d5106f49780019cca40be30831399b885801c782559c02","roadmap":"UMDSpaces","to_sha":"c123f34acee74ef35ea17a0c943b9a69912689fe"}-->
# Status: UMDSpaces

This file documents the status of the UMDSpaces roadmap up until `c123f34` (2026-12-15T21:04:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The Hilbert-space constant βₚ(H) = p★−1, Burkholder's square-function estimates, independence of the exponent, stability under duality, Bochner spaces and finite representability, reflexivity, and the tangent comparison with a predictable transform are all proved. Every layer is partial, and the main gaps are differential subordination in Lᵖ beyond finite-range martingales, complex interpolation, marginal tangency and decoupling, Stein's inequality, and Qiu's iterated spaces.

### Named results

- **The Hilbert-space UMD constant** — every nonzero real or complex inner product space has βₚ exactly p★−1 for all p > 1 ([`beta_hilbert`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Hilbert.html#TauCeti.UMD.beta_hilbert)).
- **Burkholder's square-function inequalities** — for Hilbert-valued martingales on a cover, at every p > 1, the square function and the terminal value control each other in Lᵖ with constant p★−1, in [both](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/SquareFunction/Bounds.html#TauCeti.MartingaleOnCover.eLpNorm_jumpNorm_two_le) [directions](https://taucetiproject.org/docs/TauCeti/Probability/Martingale/SquareFunction/Bounds.html#TauCeti.MartingaleOnCover.eLpNorm_le_jumpNorm_two). The measure may be infinite.
- **Burkholder's certificate** — a cube bound C holds exactly when ‖y‖ᵖ−Cᵖ‖x‖ᵖ has a normalized, homogeneous, phase-invariant zigzag-concave majorant ([`burkholder_certificate`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Burkholder/Envelope.html#TauCeti.UMD.burkholder_certificate)).
- **Reflexivity of UMD spaces** — a finite upper randomized bound at one exponent forces reflexivity over ℝ or ℂ ([`RandomBound.surjective_inclusionInDoubleDual`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Randomized/Reflexive.html#TauCeti.UMD.RandomBound.surjective_inclusionInDoubleDual)). Since the bound passes to finitely representable spaces, UMD spaces are superreflexive.
- **The tangent comparison** — take two martingales with the same start and conditionally exchangeable increment pairs. A predictable scalar contraction of one is bounded by βₚ times the terminal norm of the other ([`eLpNorm_scalarTransform_predictable_le_of_exchangeable_martingaleOnCover`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Tangent.html#TauCeti.UMD.CubeBound.eLpNorm_scalarTransform_predictable_le_of_exchangeable_martingaleOnCover)). Conversely, this comparison [characterizes the real-sign constant](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Exchangeable.html#TauCeti.UMD.cubeBound_iff_exchangeable_martingale_comparison).

### Notable definitions and infrastructure

- [The UMD constant βₚ](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Basic.html#TauCeti.UMD.beta) is the least Paley–Walsh phase bound. The same constant controls [predictable scalar contractions on every σ-finite filtration](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Predictable/Martingale.html#TauCeti.UMD.CubeBound.eLpNorm_scalarTransform_predictable_le_of_martingaleOnCover), and on two-sided integer time as bounded operators on Bochner Lᵖ. Tangency and decoupling rest on this.
- [The optimal randomized constants](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Randomized/Constants.html#TauCeti.UMD.betaRandom) β⁺ and β⁻ satisfy max(β⁺, β⁻) ≤ βₚ ≤ β⁻β⁺. They turn Rademacher type and cotype into martingale type and cotype.
- [The Banach-valued Haar projection family](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/HaarBasis/Projection.html#TauCeti.unitInterval.haarProjectionFamily) on [0,1) has multiplier constant exactly βₚ. Under a cube bound the Haar expansion converges unconditionally.

### Roadmap coverage

All six layers are partial.
- **Layer 1** is done except the binary coefficient 8(3e+1)(p/q + p′/q′). Change of exponent is proved [with loss 226 p p′, uniformly in q](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/ChangeExponent/Uniform.html#TauCeti.UMD.beta_le_mul_conjExponent).
- **Layer 2** has all of §2.1 and the Haar theory on [0,1). Still missing: Haar projections on the line, and the unconditional decomposition by general scalar martingale differences.
- **Layer 3** has zigzag concavity, the certificate, the sharp lower bound, Hilbert subordination for finite-range martingales and in L², and the square-function estimates. Lᵖ differential subordination for general martingales on a cover or in integer time is not stated.
- **Layer 4** has duality, quotients, ℓᵖ sums, Bochner spaces, second-mean interpolation, the failure of UMD for ℓ¹, ℓ∞, c₀ and infinite-dimensional L¹, and reflexivity. Still missing: complex interpolation, the Hilbert Lᑫ formula, the logarithmic upper bound for ℓ∞ᴺ, and Garling's ℓ¹ estimate.
- **Layer 5** has the exchangeable-pair comparison with predictable transforms, its converse, and two-sided transforms. Marginal tangency and all of §5.2 are missing.
- **Layer 6** has:
  - the K-convexity bound ‖πₙ‖ ≤ β⁺, also for independent fair signs on any space;
  - the transfer between Rademacher and martingale type and cotype, in both directions;
  - dual type giving cotype;
  - Qiu's projection: norm one exactly on the diagonal, 3/2 at the endpoints, at most 2^|1/p−1/q|, and invariant under conjugating both exponents.

## The frontier

- **General differential subordination in Lᵖ**: extend the finite-range theorem to martingales on a cover and to integer time. The L² versions, the initial-value cutoff and Lᵖ bounds on the Burkholder supporting vectors are in place.
- **Marginal tangency, then decoupling**: still needed are the β² estimate when only the marginal conditional laws agree, decoupling on product spaces with operator coefficients, and decoupling on a tree of atoms. The exchangeable-pair comparison they reduce to is proved.
- **Stein's inequality and type of UMD spaces**: the randomized conditional-expectation estimate is not in the index. Neither is the missing-ℓ¹-block argument, which would give UMD spaces nontrivial type and finite cotype through the existing type and cotype transfer.
- **Remaining Layer 4 estimates**: still needed are the complex-method bound, and with it βₚ(Lᑫ(H)) = p★−1; Garling's lower randomized estimate for ℓ¹; and the logarithmic upper bound for ℓ∞ᴺ.
- **Qiu's iterates**: still needed are Stein constants of families and their product law, the exact value of c(∞,q), and the two-sided exponential growth of βᵣ on iterated ℓᵖ₂(ℓᑫ₂). The per-step upper bound 2^|1/p−1/q| is now available.
