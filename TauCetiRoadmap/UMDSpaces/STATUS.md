<!--tauceti-status:v1 {"roadmap":"UMDSpaces","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175","ts":"2026-12-15T13:40:35Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the binary coefficient 8(3e+1)(p/q + p′/q′) in change of exponent; the proved comparison uses the general-filtration coefficient","state":"partial"},{"id":"Layer 2","remaining":"Haar projections on the line; unconditional decomposition by general scalar martingale differences","state":"partial"},{"id":"Layer 3","remaining":"sharp differential subordination beyond finite-range martingales, including martingales on a cover and integer time","state":"partial"},{"id":"Layer 4","remaining":"complex interpolation; Hilbert Lq formula; logarithmic upper bound for ℓ∞ᴺ; Garling's lower randomized estimate for ℓ¹","state":"partial"},{"id":"Layer 5","remaining":"tangent comparison with a predictable transform; marginal tangency with β²; decoupling on products and trees of atoms","state":"partial"},{"id":"Layer 6","remaining":"Stein's inequality; missing ℓ¹ block and type of UMD spaces; Stein constants and iterated ℓᵖ(ℓᑫ) growth","state":"partial"}],"readme_sha":"76d92beb9166059328d5106f49780019cca40be30831399b885801c782559c02","roadmap":"UMDSpaces","to_sha":"414a5ac22febf8b4613e50bf57ea1d1e7caa7175"}-->
# Status: UMDSpaces

This file documents the status of the UMDSpaces roadmap up until `414a5ac` (2026-12-15T13:40:35Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Several things are proved: the Hilbert-space constant βₚ(H) = p★−1, change of exponent, stability of βₚ under duality, Bochner spaces and finite representability, and the reflexivity of UMD spaces. No layer is complete. The main gaps are differential subordination beyond finite-range martingales, complex interpolation, the decoupling theorems and Stein's inequality. Tangency and martingale type and cotype have now begun.

### Named results

- **The Hilbert-space UMD constant**: every nonzero real or complex inner product space has βₚ exactly p★−1 for all p > 1 ([`beta_hilbert`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Hilbert.html#TauCeti.UMD.beta_hilbert)). The lower bound holds on every space with a nonzero seminorm ([`max_conjExponent_sub_one_le_beta`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Burkholder/LowerBound.html#TauCeti.UMD.max_conjExponent_sub_one_le_beta)).
- **Independence of the exponent**: βₚ is finite at one p in (1,∞) exactly when it is finite at all of them ([`beta_ne_top_iff_exponent`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/ChangeExponent.html#TauCeti.UMD.beta_ne_top_iff_exponent)). The quantitative comparison uses the general-filtration extrapolation coefficient.
- **Burkholder's certificate**: a cube bound C holds exactly when ‖y‖ᵖ−Cᵖ‖x‖ᵖ has a normalized, homogeneous, phase-invariant zigzag-concave majorant, with no loss in the constant ([`burkholder_certificate`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Burkholder/Envelope.html#TauCeti.UMD.burkholder_certificate)).
- **Reflexivity of UMD spaces**: a finite upper randomized bound at one exponent forces reflexivity over ℝ or ℂ ([`RandomBound.surjective_inclusionInDoubleDual`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Randomized/Reflexive.html#TauCeti.UMD.RandomBound.surjective_inclusionInDoubleDual)). The bound passes to finitely representable spaces, so UMD spaces are superreflexive.
- **Duality of the UMD constant**: a Banach space and its dual have equal constants at conjugate exponents, including when both are infinite ([`beta_dual`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Duality.html#TauCeti.UMD.beta_dual)).

### Notable definitions and infrastructure

- [The UMD constant βₚ](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Basic.html#TauCeti.UMD.beta) is the least Paley–Walsh phase bound. It is attained when finite. The same constant controls [predictable scalar contractions on every σ-finite filtration](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Predictable/Martingale.html#TauCeti.UMD.CubeBound.eLpNorm_scalarTransform_predictable_le_of_martingaleOnCover), and this is the input that tangency and decoupling need.
- [The optimal randomized constants](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/Randomized/Constants.html#TauCeti.UMD.betaRandom) β⁺ and β⁻ satisfy max(β⁺, β⁻) ≤ βₚ ≤ β⁻β⁺. Under these bounds, Rademacher type and cotype now turn into martingale type and cotype.
- [The Banach-valued Haar projection family](https://taucetiproject.org/docs/TauCeti/MeasureTheory/Function/Lp/HaarBasis/Projection.html#TauCeti.unitInterval.haarProjectionFamily) on [0,1) has contractive multipliers bounded by exactly the cube constant. Under a cube bound, the whole Haar expansion converges unconditionally.

### Roadmap coverage

All six layers are partial.

- **Layer 1** is done except the binary coefficient 8(3e+1)(p/q + p′/q′) in change of exponent. Finiteness at one exponent implies finiteness at all, with a weaker coefficient.
- **Layer 2** has all of §2.1. On [0,1), βₚ is the Haar multiplier constant and Haar expansions converge unconditionally. Still missing: the Haar system on the line, and unconditional decomposition by general scalar martingale differences.
- **Layer 3** is done except sharp differential subordination beyond finite-range martingales. Sharpness on binary cubes is proved.
- **Layer 4** has:
  - duality, quotients, ℓᵖ sums, Bochner spaces and second-mean interpolation;
  - the failure of UMD for ℓ¹, ℓ∞, c₀ and infinite-dimensional L¹ ([`beta_lp_one_eq_top`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Module/UMD/NonUMD.html#TauCeti.UMD.beta_lp_one_eq_top));
  - reflexivity and superreflexivity.

  Still missing: complex interpolation, the Hilbert Lᑫ formula, the logarithmic upper bound for ℓ∞ᴺ, and Garling's ℓ¹ estimate.
- **Layer 5** has the comparison of terminal norms for two martingales with conditionally exchangeable increment pairs. Its transformed form, marginal tangency and decoupling are missing.
- **Layer 6** has:
  - the K-convexity bound ‖πₙ‖ ≤ β⁺;
  - martingale type and cotype from Rademacher type and cotype;
  - dual type giving cotype;
  - Qiu's projection, with norm above one off the diagonal and 3/2 at the endpoints.

## The frontier

- **General differential subordination**: extend the finite-range Lᵖ theorem to martingales on a cover and to integer time. The initial-value cutoff, the L² theorem on a cover and sharpness on cubes are in place.
- **Tangency beyond exchangeable pairs, then decoupling**:
  - the bound ‖(v⋆g)ₙ‖ₚ ≤ βₚ‖fₙ‖ₚ for predictable contractions v;
  - the β² estimate for marginal tangency;
  - decoupling on products and on trees of atoms.

  Predictable transforms on general filtrations, the main prerequisite, now exist.
- **Stein's inequality and type of UMD spaces**: the randomized conditional-expectation estimate is not in the index. Neither is the missing-ℓ¹-block argument, which would give UMD spaces nontrivial type and finite cotype through the new martingale type and cotype transfer.
- **Remaining Layer 4 estimates**:
  - the complex-method interpolation bound, and with it βₚ(Lᑫ(H)) = p★−1;
  - Garling's lower randomized estimate for ℓ¹;
  - the logarithmic upper bound for ℓ∞ᴺ. Change of exponent, which this bound needs, is now available.
- **Qiu's iterates**: Stein constants of families and their product law, the exact values of c(p,q), and the exponential growth c(p,q)ᵏ ≤ βᵣ⁺ of the iterated ℓᵖ₂(ℓᑫ₂) spaces.
