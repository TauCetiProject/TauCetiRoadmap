<!--tauceti-status:v1 {"roadmap":"AutomorphicGaloisRepresentations","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"theta maps and analytic Bol identity, analytic quaternionic forms and compact U_P, Fredholm series H_kappa, periods 0.1-0.2 and families 0.3-0.7","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"4741396c9f3d081c004fd9faaf511a69d44e16f8d5b50131b7ca92eda6a8c6a9","roadmap":"AutomorphicGaloisRepresentations","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: AutomorphicGaloisRepresentations

This file documents the status of the AutomorphicGaloisRepresentations roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has started only in Layer 0, on the analytic side of the p-adic families of quaternionic forms. The slash action of §0.2a is largely in place, and §§0.2b, 0.2e and 0.2f each have an opening result. The analytic forms, their compact Hecke operators, the period and geometric interfaces, and Layers 1–7 have not begun. None of the three main theorems (existence, local–global compatibility, and the large-image and density results for weight-two forms) is in reach yet.

### Named results

- **Bol's identity** — for `N = aX + b` and `L = cX + d`, `D^r(N^(j+r) L^-(j+1))` equals `(ad − bc)^r (j+r)⋯(j+1) N^j L^-(j+r+1)`, as formal power series over a field ([`iterate_derivative_pow_add_mul_inv_pow_add_one`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Bol.html#TauCeti.PowerSeries.iterate_derivative_pow_add_mul_inv_pow_add_one)). It also has a [polynomial form](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Bol.html#TauCeti.PowerSeries.iterate_derivative_pow_mul_aeval).
- **The slash action of an automorphy factor** — `f ↦ j(γ) · f(w_γ)` is a right action of the monoid on the unit Tate algebra by bounded operators, with operator norm at most `‖j(γ)‖` ([`RestrictedAutomorphyFactor.slash`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/AutomorphyFactor.html#TauCeti.MvPowerSeries.RestrictedAutomorphyFactor.slash)).
- **Equivariance of restriction to residue discs** — restricting a function on the unit polydisc to the residue discs of radius `|π|` intertwines its slash by `γ` with the slashes by the local matrices of `γ` on the discs ([`toDiscs_slash`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/DiscSlash.html#TauCeti.MvPowerSeries.RestrictedAutomorphyFactor.toDiscs_slash)). This is the first piece of the stage compatibility in §0.2b.
- **The row estimate** — for Möbius substitutions with `‖c‖` and `‖det‖` at most `s` and a geometrically bounded factor, the `t`-th coefficient of `f|γ` is at most `‖f‖ ∏ sᵢ^tᵢ` ([`norm_coeff_slash_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/Moebius/RowBound.html#TauCeti.MvPowerSeries.RestrictedAutomorphyFactor.norm_coeff_slash_le)). This is what will make the controlling operator's matrix decay by rows.
- **Slope counts under block row decay** — for an endomorphism of `C₀(J × ℕ, K)` whose block-`k` rows are bounded by `s^k`, the number of Fredholm slopes at most `σ` is explicitly bounded ([`ncard_setOf_unitSlope_newtonPolygon_charPowerSeries_le_lt`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/Nonarchimedean/Slopes/BlockDecay.html#ContinuousLinearMap.ncard_setOf_unitSlope_newtonPolygon_charPowerSeries_le_lt)). This is the abstract form of §0.2e's counting bound.

### Notable definitions and infrastructure

- **Restricted automorphy factors** ([`RestrictedAutomorphyFactor`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/AutomorphyFactor.html#TauCeti.MvPowerSeries.RestrictedAutomorphyFactor)) state the cocycle law entirely by analytic substitution, with no evaluation at points. As §0.2a asks, this makes the action available over nonreduced and integral coefficients. Twists by a character and pullbacks along monoid maps come with it.
- **Analytic weights** ([`AnalyticWeight`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/WeightCharacter.html#TauCeti.MvPowerSeries.AnalyticWeight)) are a character of `Oˣ` together with a multiplicative restricted expansion. They produce automorphy factors for the monoid [`Σ₀(I)`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Sigma0/Basic.html#TauCeti.Matrix.sigma0Submonoid), and for algebraic weights these recover the polynomial factors.
- **Local matrices on residue discs** ([`sigma0DiscMatrix`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Sigma0/Disc.html#TauCeti.Matrix.sigma0DiscMatrix)) give the action of `Σ₀(I)` on the discs of `O/J` and satisfy a cocycle law. Through them a contracting element can send several discs into one. This is what lets the stages of §0.2b be finite products of Tate algebras rather than a single one.

### Roadmap coverage

Layer 0 is partial:

- **§0.2a (slash action).** This has the slash action, the analytic weights, the comparison with algebraic weights and the row estimate. The weight datum is the single character `n` with its expansion, so the separate determinant character `ν₀` is not yet part of it.
- **§0.2b (stages).** Restriction to residue discs and refinement of the disc cover are equivariant, at one place. The several-place completed tensor and the injectivity of restriction between radii are not established here.
- **§0.2e (Fredholm theory).** Only the abstract slope count has landed.
- **§0.2f (theta classicality).** Only the formal Bol identity has landed.
- **Untouched.** Nothing has landed for §§0.1, 0.2, 0.2c, 0.2d or 0.3–0.7.

Layers 1–7 are untouched.

## The frontier

- **The analytic Bol identity and partial theta maps (§0.2f).** These lift the formal identity to `D_τ^{r_τ}(f|_κγ) = (D_τ^{r_τ}f)|_{κ′_τ}γ` on restricted series, then build `Θ_τ` and its Hecke relations. This needs the derivative of RestrictedPowerSeries §2.3 and the theta target weight, whose determinant character is twisted.
- **Finishing the weights and stages (§§0.2a–0.2b).** Two pieces remain: adding the determinant character to analytic weights, and assembling the completed tensor over several places with injective restriction between radii.
- **Analytic quaternionic forms and the compact controlling operator (§§0.2c–0.2d).** These are the forms `M_D(U, A_{κ,r})`, Hecke certificates and the compactness of `U_P`. They rest on the classical quaternionic forms of GL2AutomorphicRepresentationsAndTransfer §§R17.3.8a–R17.3.8d.
- **The Fredholm series `H_κ` and its slopes (§0.2e).** The row estimate together with the block-decay slope count should give the dimension bound on slope summands once `U_P` exists. Independence of splitting and radius, and the families over affinoid weight domains, remain open.
- **Everything beyond the analytic interfaces.** The rank-one periods of §0.1, the quaternionic families of §0.3 and Layers 1–7 have not started. Most of their milestones rest on supplier roadmaps listed in the README.
