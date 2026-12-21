<!--tauceti-status:v1 {"roadmap":"AutomorphicGaloisRepresentations","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"several places and ν₀ in the weight datum; analytic forms, compact U_P, H_κ; theta maps on forms and classicality; periods §§0.1–0.2 and families §§0.3–0.7","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"5041847d9039f8d53c0b2db4f83aadcf99efcb307add0a5578c2e8891accf41e","roadmap":"AutomorphicGaloisRepresentations","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: AutomorphicGaloisRepresentations

This file documents the status of the AutomorphicGaloisRepresentations roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All the work so far is in Layer 0, on the analytic side of p-adic families of quaternionic forms. At a single place, §0.2a's slash action is in place for weights twisted by a determinant character, along with §0.2b's radius stages and Bol's identity at the level of slash actions (§0.2f). None of the following has begun: the spaces of analytic forms, their compact Hecke operators, the theta maps between them, the period and geometric interfaces, and Layers 1–7. None of the three main theorems is in reach yet.

### Named results

- **Bol's identity for slash actions**: if an automorphy factor has classical shape `n` in a coordinate, then the `(n+1)`-st partial derivative in that coordinate intertwines its slash action with that of the theta target ([`iterate_restrictedPDeriv_slash`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/Moebius/Bol.html#TauCeti.MvPowerSeries.RestrictedAutomorphyFactor.iterate_restrictedPDeriv_slash)). It also holds for analytic weights of classical shape [on residue discs](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/Theta.html#TauCeti.MvPowerSeries.AnalyticWeight.iterate_restrictedPDeriv_automorphyFactor_discSlash).
- **The slash action of an automorphy factor**: `f ↦ j(γ) · f(w_γ)` is a right action of the monoid on the unit Tate algebra by bounded operators, with operator norm at most `‖j(γ)‖` ([`RestrictedAutomorphyFactor.slash`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/AutomorphyFactor.html#TauCeti.MvPowerSeries.RestrictedAutomorphyFactor.slash)).
- **Central action of a twisted weight**: for the weight `(n, ν₀)` a scalar matrix `uI` acts by `n(u)ν₀(u)²` ([`twistedAutomorphyFactor_normalizedChar_slash_apply_of_eq_scalar`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/DeterminantTwist.html#TauCeti.MvPowerSeries.AnalyticWeight.twistedAutomorphyFactor_normalizedChar_slash_apply_of_eq_scalar)), and `diag(u,1)` sees `ν₀(u)` even though `cz + d = 1`.
- **Stage compatibility at one place**: restricting to the residue discs of radius `|π|` intertwines the slash actions ([`toDiscs_slash`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/DiscSlash.html#TauCeti.MvPowerSeries.RestrictedAutomorphyFactor.toDiscs_slash)). The restriction is injective when no `σᵢ(π)` is a zero divisor ([`automorphyFactor_toDiscs_injective`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/DiscSlash.html#TauCeti.MvPowerSeries.AnalyticWeight.automorphyFactor_toDiscs_injective)), and it is not surjective once there are two discs.
- **Slope counts under block row decay**: for an endomorphism of `C₀(J × ℕ, K)` whose rows in block `k` are bounded by `s^k`, the number of Fredholm slopes at most `σ` is explicitly bounded ([`ncard_setOf_unitSlope_newtonPolygon_charPowerSeries_le_lt`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/Nonarchimedean/Slopes/BlockDecay.html#ContinuousLinearMap.ncard_setOf_unitSlope_newtonPolygon_charPowerSeries_le_lt)). This is the abstract form of the counting bound in §0.2e.

### Notable definitions and infrastructure

- **Restricted automorphy factors** ([`RestrictedAutomorphyFactor`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/AutomorphyFactor.html#TauCeti.MvPowerSeries.RestrictedAutomorphyFactor)) state the cocycle law through analytic substitution alone, so the action is available over nonreduced and integral coefficients.
- **The normalized character** of a discrete valuation ring ([`normalizedChar`](https://taucetiproject.org/docs/TauCeti/RingTheory/DiscreteValuationRing/NormalizedChar.html#IsDiscreteValuationRing.normalizedChar)) extends `ν₀` by `ν(uϖ^e) = ν₀(u)`. It is the roadmap's convention `ν(ϖ) = 1`, and it is what the [determinant twist](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/DeterminantTwist.html#TauCeti.MvPowerSeries.AnalyticWeight.twistedAutomorphyFactor) of an analytic weight's factor is built from.
- **The theta target** ([`thetaTarget`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/Moebius/Bol.html#TauCeti.MvPowerSeries.RestrictedAutomorphyFactor.thetaTarget)) is the weight that `Θ_τ` maps into. For a Möbius factor `u L^n` its factor is `u det(g)^(n+1) L^(-n-2)`. It will be the codomain of the partial theta maps once spaces of forms exist.

### Roadmap coverage

Layer 0 is partial.

- **§0.2a** is done at one place for the slash action, the comparison with algebraic weights, the row estimate and the determinant twist. Two pieces of the weight datum are still missing:
  - `ν₀` is a separate twist rather than part of the [analytic weight](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/WeightCharacter.html#TauCeti.MvPowerSeries.AnalyticWeight).
  - Analyticity of continuous characters is in the library only for `ℤ_p` ([`exists_eval_eq_addChar`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Distribution/Amice/Character.html#TauCeti.AnalyticStage.exists_eval_eq_addChar)). Nothing reduces `𝒪_v` to that case.
- **§0.2b** works at one place only. There, change of radius is injective, bounded and equivariant. The completed tensor over several places has not been built.
- **§0.2f** has Bol's identity in its formal, analytic, slash and residue-disc forms. The theta maps on forms, their Hecke relations, the determinant identity and small-slope classicality are missing.
- **§0.2e** has only the abstract slope count.
- **Untouched:** §§0.1, 0.2, 0.2c, 0.2d and 0.3–0.7.

Layers 1–7 are untouched: searching for Scholl's projector, Carayol's theorems or Wach modules finds nothing.

## The frontier

- **Several places (§0.2b).** The next step is to assemble the completed tensor over the places of `P` from the one-place stages and check that reordering the factors intertwines the actions. Folding `ν₀` into the weight datum is a smaller companion task.
- **Analytic quaternionic forms and the compact controlling operator (§§0.2c–0.2d).** This covers the spaces `M_D(U, A_{κ,r})`, their overconvergent colimit, the Hecke certificates and the compactness of `U_P`. They need the classical quaternionic forms of GL2AutomorphicRepresentationsAndTransfer, and everything downstream in Layer 0 waits on them.
- **Partial theta maps and classicality (§0.2f).** Once the form spaces exist, `Θ_τ` on forms and its Hecke relations need nothing else. Separately, nobody has yet identified the kernel of `D_τ^{r_τ}` with the locally polynomial functions.
- **The Fredholm series `H_κ` and its slopes (§0.2e).** Once `U_P` exists, the row estimate and the block-decay count should bound the dimensions of the slope summands. Families over affinoid weight domains remain open.
- **Everything beyond the analytic interfaces.** Nothing has started on the rank-one periods of §0.1, the quaternionic families of §0.3, or Layers 1–7.
