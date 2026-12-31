<!--tauceti-status:v1 {"roadmap":"AutomorphicGaloisRepresentations","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052","ts":"2026-12-28T05:27:52Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"several places and ν₀ in the weight; analytic forms, compact U_P, H_κ; theta maps, kernel on unions of discs, classicality; §§0.1, 0.2, 0.2c, 0.3–0.7","state":"partial"},{"id":"Layer 1","remaining":"integral Betti/de Rham/λ-adic structures of §1.6 (only q-expansion integrality exists); §§1.1–1.5a and 1.7","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"b7a0486d48916b3553f64ab6dc46ce05cfdfcf12a03ee9747ba58eedf3d23041","roadmap":"AutomorphicGaloisRepresentations","to_sha":"889d196cf3a0de6adc10f4af973ade7627be7052"}-->
# Status: AutomorphicGaloisRepresentations

This file documents the status of the AutomorphicGaloisRepresentations roadmap up until `889d196` (2026-12-28T05:27:52Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Nearly all the work is in Layer 0, on the analytic side of p-adic families of quaternionic forms, and all of it at a single place. There, §0.2a's slash action, §0.2b's radius stages and Bol's identity are in place, along with the kernel and image of the derivative on one disc and the matrix-level slope bounds of §0.2e. Layer 1 has only the `q`-expansion side of §1.6. Nothing has begun on the spaces of analytic forms, their compact Hecke operators, the theta maps, the period and geometric interfaces, or Layers 2–7.

### Named results

- **Bol's identity for slash actions** — if an automorphy factor has classical shape `n` in a coordinate, then the `(n+1)`-st partial derivative in that coordinate intertwines its slash action with the slash action of the theta target ([`iterate_restrictedPDeriv_slash`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/Moebius/Bol.html#TauCeti.MvPowerSeries.RestrictedAutomorphyFactor.iterate_restrictedPDeriv_slash)).
- **Kernel and image of an iterated derivative** — over a ring without additive torsion, `∂ᵢᵏ` kills a restricted series [exactly when it is a polynomial of degree less than `k` in `Xᵢ`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/PDeriv/Kernel.html#TauCeti.MvPowerSeries.iterate_restrictedPDeriv_eq_zero_iff_exists_sum). Its image is [dense](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/PDeriv/Range.html#TauCeti.MvPowerSeries.denseRange_iterate_restrictedPDeriv) but, in a unit-radius variable over a `p`-adic-type ring, [not everything](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/PDeriv/Range.html#TauCeti.MvPowerSeries.not_surjective_iterate_restrictedPDeriv).
- **Stage compatibility at one place** — restricting to the residue discs of radius `|π|` intertwines the slash actions ([`toDiscs_slash`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/DiscSlash.html#TauCeti.MvPowerSeries.RestrictedAutomorphyFactor.toDiscs_slash)).
- **Central action of a twisted weight** — for the weight `(n, ν₀)`, a scalar matrix `uI` acts by `n(u)ν₀(u)²` ([`twistedAutomorphyFactor_normalizedChar_slash_apply_of_eq_scalar`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/DeterminantTwist.html#TauCeti.MvPowerSeries.AnalyticWeight.twistedAutomorphyFactor_normalizedChar_slash_apply_of_eq_scalar)).
- **Slope counts under row decay** — an endomorphism of `C₀(J × ℕ, K)` whose rows in block `k` are bounded by `s^k` has an explicitly bounded number of Fredholm slopes at most `σ` ([`ncard_setOf_unitSlope_newtonPolygon_charPowerSeries_le_lt`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/Nonarchimedean/Slopes/BlockDecay.html#ContinuousLinearMap.ncard_setOf_unitSlope_newtonPolygon_charPowerSeries_le_lt)). With rows ordered by total degree in several variables, the Newton polygon [lies above the sorted degree slopes](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/CharPowerSeries/TotalDegree.html#Matrix.sum_neg_logb_add_le_newtonPolygon_charPowerSeries).

### Notable definitions and infrastructure

- **Restricted automorphy factors** ([`RestrictedAutomorphyFactor`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/AutomorphyFactor.html#TauCeti.MvPowerSeries.RestrictedAutomorphyFactor)) state the cocycle law through analytic substitution alone.
- **The normalized character** of a discrete valuation ring ([`normalizedChar`](https://taucetiproject.org/docs/TauCeti/RingTheory/DiscreteValuationRing/NormalizedChar.html#IsDiscreteValuationRing.normalizedChar)) extends `ν₀` by `ν(uϖ^e) = ν₀(u)`. The determinant twist of §0.2a is built from it.
- **Improvement of radius is completely continuous** ([`isCompletelyContinuous_restrictedRadiusCLM`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/RowCompact/RestrictedRadius.html#TauCeti.MvPowerSeries.isCompletelyContinuous_restrictedRadiusCLM)). §0.2d's compactness of `U_P` will go through this.

### Roadmap coverage

Layer 0 is partial.

- **§0.2a** is done at one place for the slash action, the comparison with algebraic weights, the row estimate and the determinant twist. `ν₀` is still a separate twist rather than part of the [analytic weight](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/WeightCharacter.html#TauCeti.MvPowerSeries.AnalyticWeight).
- **§0.2b** works at one place only: change of radius is injective, bounded and equivariant. A search finds no completed tensor over several places.
- **§0.2f** has Bol's identity in its formal, analytic, slash and residue-disc forms. It also has the kernel of `∂ᵢᵏ` on a single disc and both halves of "dense image, not surjective". Still missing are the locally-polynomial kernel on a union of discs, the theta maps on forms with their Hecke relations, the partial determinant identity and classicality.
- **§§0.2d–0.2e** have only abstract inputs: the radius compactness, the slope counts and the total-degree coefficient bound, all at the level of matrices or model operators.
- **Untouched:** §§0.1, 0.2, 0.2c and 0.3–0.7.

Layer 1 is partial only in a thin sense. For a newform, integrality of a scalar multiple is [detected by `a₁ = 1`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ModularForms/Newforms/Integral.html#HeckeRing.GL2.Newform.forall_qExpansion_coeff_smul_mem_iff), which is §1.6's check. None of the integral Betti, de Rham or `λ`-adic structures exists. Searches for Scholl's projector find nothing, and the only Eichler–Shimura material in the tree is at level one. Layers 2–7 are untouched: searches for Carayol's theorems and Wach modules find nothing.

## The frontier

- **The kernel on a union of discs (§0.2f).** The one-disc kernel and the image of `D^r` are done. What remains is to assemble them into "locally polynomial of degree at most `n_τ`" on a stage of several discs.
- **Several places (§0.2b).** The completed tensor over the places of `P` still has to be built from the one-place stages, together with a check that reordering the factors intertwines the actions.
- **Analytic quaternionic forms and the compact controlling operator (§§0.2c–0.2d).** This covers the spaces `M_D(U, A_{κ,r})`, the Hecke certificates and compactness of `U_P`. It needs the classical quaternionic forms of GL2AutomorphicRepresentationsAndTransfer, and `H_κ`, the theta maps and classicality wait on it.
- **Integral newform structures (§1.6).** Still missing are the integral premotivic structure, the identification of the top de Rham module with integral `q`-expansions, and the duality with the Hecke algebra.
- **Everything beyond the analytic interfaces.** The rank-one periods of §0.1, the families of §0.3 and Layers 2–7 have not started.
