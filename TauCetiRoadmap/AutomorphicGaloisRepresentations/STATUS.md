<!--tauceti-status:v1 {"roadmap":"AutomorphicGaloisRepresentations","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"several places and ν₀ in the weight datum; analytic forms, compact U_P, H_κ; theta maps, kernel on unions of discs, classicality; §§0.1–0.2, 0.3–0.7","state":"partial"},{"id":"Layer 1","remaining":"integral Betti/de Rham/λ-adic structures of §1.6 (only q-expansion integrality exists); §§1.1–1.5a and 1.7","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"9a1cf02d4826cbabd0de54602c435f04e7e9d3c8aa08e09c2af74926d0f81f2b","roadmap":"AutomorphicGaloisRepresentations","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: AutomorphicGaloisRepresentations

This file documents the status of the AutomorphicGaloisRepresentations roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Nearly all the work is in Layer 0, on the analytic side of p-adic families of quaternionic forms, and all of it at a single place. There, §0.2a's slash action, §0.2b's radius stages, Bol's identity and the one-disc kernel of the derivative are in place. Layer 1 has only the `q`-expansion side of §1.6. The spaces of analytic forms, their compact Hecke operators, the theta maps, the period and geometric interfaces, and Layers 2–7 have not begun.

### Named results

- **Bol's identity for slash actions**: if an automorphy factor has classical shape `n` in a coordinate, then the `(n+1)`-st partial derivative in that coordinate intertwines its slash action with that of the theta target ([`iterate_restrictedPDeriv_slash`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/Moebius/Bol.html#TauCeti.MvPowerSeries.RestrictedAutomorphyFactor.iterate_restrictedPDeriv_slash)). It also holds for analytic weights of classical shape [on residue discs](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/Theta.html#TauCeti.MvPowerSeries.AnalyticWeight.iterate_restrictedPDeriv_automorphyFactor_discSlash).
- **The kernel of an iterated derivative**: over a ring without additive torsion, `∂ᵢᵏ` kills a restricted series exactly when it is a polynomial of degree less than `k` in `Xᵢ` ([`iterate_restrictedPDeriv_eq_zero_iff_exists_sum`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/PDerivKernel.html#TauCeti.MvPowerSeries.iterate_restrictedPDeriv_eq_zero_iff_exists_sum)). Restriction to any one residue disc [preserves this kernel](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/Theta.html#TauCeti.MvPowerSeries.AnalyticWeight.iterate_restrictedPDeriv_automorphyFactor_toDiscs_eq_zero_iff).
- **Stage compatibility at one place**: restricting to the residue discs of radius `|π|` intertwines the slash actions ([`toDiscs_slash`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/DiscSlash.html#TauCeti.MvPowerSeries.RestrictedAutomorphyFactor.toDiscs_slash)). The restriction is injective when no `σᵢ(π)` is a zero divisor ([`automorphyFactor_toDiscs_injective`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/DiscSlash.html#TauCeti.MvPowerSeries.AnalyticWeight.automorphyFactor_toDiscs_injective)), and it is not surjective once there are two discs.
- **Central action of a twisted weight**: for the weight `(n, ν₀)` a scalar matrix `uI` acts by `n(u)ν₀(u)²` ([`twistedAutomorphyFactor_normalizedChar_slash_apply_of_eq_scalar`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/DeterminantTwist.html#TauCeti.MvPowerSeries.AnalyticWeight.twistedAutomorphyFactor_normalizedChar_slash_apply_of_eq_scalar)).
- **Slope counts under block row decay**: for an endomorphism of `C₀(J × ℕ, K)` whose rows in block `k` are bounded by `s^k`, the number of Fredholm slopes at most `σ` is explicitly bounded ([`ncard_setOf_unitSlope_newtonPolygon_charPowerSeries_le_lt`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/Nonarchimedean/Slopes/BlockDecay.html#ContinuousLinearMap.ncard_setOf_unitSlope_newtonPolygon_charPowerSeries_le_lt)).

### Notable definitions and infrastructure

- **Restricted automorphy factors** ([`RestrictedAutomorphyFactor`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/AutomorphyFactor.html#TauCeti.MvPowerSeries.RestrictedAutomorphyFactor)) state the cocycle law through analytic substitution alone. Their [slash action](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/AutomorphyFactor.html#TauCeti.MvPowerSeries.RestrictedAutomorphyFactor.slash) by bounded operators works over integral coefficients.
- **The normalized character** of a discrete valuation ring ([`normalizedChar`](https://taucetiproject.org/docs/TauCeti/RingTheory/DiscreteValuationRing/NormalizedChar.html#IsDiscreteValuationRing.normalizedChar)) extends `ν₀` by `ν(uϖ^e) = ν₀(u)`; the [determinant twist](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/DeterminantTwist.html#TauCeti.MvPowerSeries.AnalyticWeight.twistedAutomorphyFactor) is built from it.
- **Improvement of radius is completely continuous** ([`isCompletelyContinuous_restrictedRadiusCLM`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/RowCompact/RestrictedRadius.html#TauCeti.MvPowerSeries.isCompletelyContinuous_restrictedRadiusCLM)): restriction to strictly smaller polyradii is a uniform limit of finite-rank truncations. §0.2d's compactness of `U_P` goes through it.

### Roadmap coverage

Layer 0 is partial.

- **§0.2a** is done at one place for the slash action, the comparison with algebraic weights, the row estimate and the determinant twist. `ν₀` is still a separate twist rather than part of the [analytic weight](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/WeightCharacter.html#TauCeti.MvPowerSeries.AnalyticWeight). Analyticity of continuous characters is available only for `ℤ_p` ([`exists_eval_eq_addChar`](https://taucetiproject.org/docs/TauCeti/NumberTheory/Padics/Distribution/Amice/Character.html#TauCeti.AnalyticStage.exists_eval_eq_addChar)).
- **§0.2b** works at one place only: change of radius is injective, bounded and equivariant. A search finds no completed tensor over several places.
- **§0.2f** has Bol's identity in its formal, analytic, slash and residue-disc forms, and the kernel of `∂ᵢᵏ` on a single disc. Still missing are the locally-polynomial description on a union of discs, the dense image of `D^r`, the theta maps on forms, their Hecke relations, the determinant identity and classicality.
- **§0.2d and §0.2e** have only abstract inputs: the radius compactness above and the slope count.
- **Untouched:** §§0.1, 0.2, 0.2c and 0.3–0.7.

Layer 1 is partial only in a thin sense. For a newform, integrality of a scalar multiple is [detected by `a₁ = 1`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Newforms/Integral.html#HeckeRing.GL2.Newform.forall_qExpansion_coeff_smul_mem_iff), which is §1.6's check. None of the integral Betti, de Rham or `λ`-adic structures exists, and searches for Scholl's projector and for coefficient Eichler–Shimura at level `n ≥ 3` find nothing. Layers 2–7 are untouched: searches for Carayol's theorems and Wach modules find nothing.

## The frontier

- **The kernel on a union of discs (§0.2f).** What remains is to assemble the one-disc results into "locally polynomial of degree at most `n_τ`" on a stage of several discs, plus the dense-image claim for `D^r`.
- **Several places (§0.2b).** Assemble the completed tensor over the places of `P` from the one-place stages, and check that reordering the factors intertwines the actions. Folding `ν₀` into the weight datum is smaller.
- **Analytic quaternionic forms and the compact controlling operator (§§0.2c–0.2d).** This covers the spaces `M_D(U, A_{κ,r})`, the Hecke certificates and compactness of `U_P`. It needs the classical quaternionic forms of GL2AutomorphicRepresentationsAndTransfer, and the rest of Layer 0 waits on it.
- **Integral newform structures (§1.6).** The integral premotivic structure, the identification of the top de Rham module with integral `q`-expansions, and the duality with the Hecke algebra are not.
- **Everything beyond the analytic interfaces.** Nothing has started on the rank-one periods of §0.1, the quaternionic families of §0.3, or Layers 2–7.
