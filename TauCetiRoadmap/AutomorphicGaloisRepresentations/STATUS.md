<!--tauceti-status:v1 {"roadmap":"AutomorphicGaloisRepresentations","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772","ts":"2026-12-13T22:06:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"ν₀ and several places; analytic forms, compact U_P, H_κ; theta maps on forms and classicality; periods §§0.1–0.2 and families §§0.3–0.7","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"3d7d46a19149825ea6a7ddcceee7ac5b6c17c3a97bdd8dbc22f8ed006312bf3a","roadmap":"AutomorphicGaloisRepresentations","to_sha":"ef762a2a2c090713f7a39fecd7d8cf0e5785a772"}-->
# Status: AutomorphicGaloisRepresentations

This file documents the status of the AutomorphicGaloisRepresentations roadmap up until `ef762a2` (2026-12-13T22:06:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has started only in Layer 0, on the analytic side of the p-adic families of quaternionic forms. At one place, the slash action (§0.2a), the radius stages (§0.2b) and Bol's identity at the level of slash actions (§0.2f) are in place. The analytic forms and their compact Hecke operators, the theta maps between them, the period and geometric interfaces, and Layers 1–7 have not begun, so none of the three main theorems is in reach yet.

### Named results

- **Bol's identity for slash actions**: if an automorphy factor has classical shape `n` in a coordinate, the `(n+1)`-st partial derivative in that coordinate intertwines its slash action with that of the theta target ([`iterate_restrictedPDeriv_slash`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/Moebius/Bol.html#TauCeti.MvPowerSeries.RestrictedAutomorphyFactor.iterate_restrictedPDeriv_slash)). The same holds for analytic weights of classical shape, both on the unit polydisc and [on residue discs](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/Theta.html#TauCeti.MvPowerSeries.AnalyticWeight.iterate_restrictedPDeriv_automorphyFactor_discSlash). This lifts the formal identity ([`iterate_derivative_pow_add_mul_inv_pow_add_one`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Bol.html#TauCeti.PowerSeries.iterate_derivative_pow_add_mul_inv_pow_add_one)).
- **The slash action of an automorphy factor**: `f ↦ j(γ) · f(w_γ)` is a right action of the monoid on the unit Tate algebra by bounded operators, with operator norm at most `‖j(γ)‖` ([`RestrictedAutomorphyFactor.slash`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/AutomorphyFactor.html#TauCeti.MvPowerSeries.RestrictedAutomorphyFactor.slash)).
- **Stage compatibility at one place**: restricting to the residue discs of radius `|π|` intertwines the slash actions ([`toDiscs_slash`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/DiscSlash.html#TauCeti.MvPowerSeries.RestrictedAutomorphyFactor.toDiscs_slash)). This restriction is injective when no `σᵢ(π)` is a zero divisor ([`automorphyFactor_toDiscs_injective`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/DiscSlash.html#TauCeti.MvPowerSeries.AnalyticWeight.automorphyFactor_toDiscs_injective)), and it is not surjective once there are two discs.
- **The row estimate**: for Möbius substitutions with `‖c‖` and `‖det‖` at most `s` and a geometrically bounded factor, the `t`-th coefficient of `f|γ` has norm at most `‖f‖ ∏ sᵢ^tᵢ` ([`norm_coeff_slash_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/Moebius/RowBound.html#TauCeti.MvPowerSeries.RestrictedAutomorphyFactor.norm_coeff_slash_le)).
- **Slope counts under block row decay**: for an endomorphism of `C₀(J × ℕ, K)` whose block-`k` rows are bounded by `s^k`, the number of Fredholm slopes at most `σ` is explicitly bounded ([`ncard_setOf_unitSlope_newtonPolygon_charPowerSeries_le_lt`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/Nonarchimedean/Slopes/BlockDecay.html#ContinuousLinearMap.ncard_setOf_unitSlope_newtonPolygon_charPowerSeries_le_lt)). This is the abstract form of the counting bound in §0.2e.

### Notable definitions and infrastructure

- **Restricted automorphy factors** ([`RestrictedAutomorphyFactor`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/AutomorphyFactor.html#TauCeti.MvPowerSeries.RestrictedAutomorphyFactor)) state the cocycle law entirely through analytic substitution, without evaluating at points. This makes the action available over nonreduced and integral coefficients, as §0.2a asks.
- **Analytic weights** ([`AnalyticWeight`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/WeightCharacter.html#TauCeti.MvPowerSeries.AnalyticWeight)) consist of a character of `Oˣ` and a multiplicative restricted expansion. They give automorphy factors for the monoid `Σ₀(I)`, and for algebraic weights they recover the polynomial factors.
- **The theta target** ([`thetaTarget`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/Moebius/Bol.html#TauCeti.MvPowerSeries.RestrictedAutomorphyFactor.thetaTarget)) is the weight that `Θ_τ` maps into. For a Möbius factor `u L^n` it has factor `u det(g)^(n+1) L^(-n-2)`, which builds in the determinant twist of §0.2f, and it does not increase norms. It will be the codomain weight of the partial theta maps once forms exist.

### Roadmap coverage

Layer 0 is partial.

- **§0.2a** has the slash action, analytic weights, the comparison with algebraic weights and the row estimate. The separate determinant character `ν₀` is still missing from the weight datum.
- **§0.2b** works at one place only. There, change of radius is injective, bounded and equivariant, assuming no `σᵢ(π)` is a zero divisor. The completed tensor over several places has not been built.
- **§0.2f** has Bol's identity in its formal, analytic, slash and residue-disc forms. The partial theta maps on forms, their Hecke relations, the partial determinant identity and small-slope classicality are still to come.
- **§0.2e** has only the abstract slope count.
- **Untouched:** §§0.1, 0.2, 0.2c, 0.2d and 0.3–0.7.

Layers 1–7 are untouched.

## The frontier

- **Several places and the determinant character (§§0.2a–0.2b).** Two things remain: adding `ν₀` to analytic weights, and assembling the completed tensor over the places of `P` from the one-place stages.
- **Analytic quaternionic forms and the compact controlling operator (§§0.2c–0.2d).** This means the spaces `M_D(U, A_{κ,r})`, their overconvergent colimit, the Hecke certificates and the compactness of `U_P`. These need the classical quaternionic forms of GL2AutomorphicRepresentationsAndTransfer. Everything downstream in Layer 0 waits on this.
- **Partial theta maps and classicality (§0.2f).** With the slash-level Bol identity in hand, `Θ_τ` on forms and its Hecke relations need only the form spaces above. Separately, the kernel of `D_τ^{r_τ}` has not been identified with the locally polynomial functions. The determinant identity and the strict small-slope criterion come after that.
- **The Fredholm series `H_κ` and its slopes (§0.2e).** Once `U_P` exists, the row estimate and the block-decay count should bound the dimensions of the slope summands. Independence of the splitting and the radius, and families over affinoid weight domains, are still open.
- **Everything beyond the analytic interfaces.** The rank-one periods of §0.1, the quaternionic families of §0.3 and Layers 1–7 have not started.
