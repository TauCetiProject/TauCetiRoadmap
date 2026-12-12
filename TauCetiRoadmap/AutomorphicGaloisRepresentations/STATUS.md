<!--tauceti-status:v1 {"roadmap":"AutomorphicGaloisRepresentations","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008","ts":"2026-12-07T14:32:33Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"ν₀ in analytic weights, several-place stages, analytic forms and compact U_P, Fredholm series H_κ, theta maps; periods §§0.1–0.2 and families §§0.3–0.7","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"7c626493680b743b57506cff080400a24ac0d1e4473b9b71f824ba5daf578ca4","roadmap":"AutomorphicGaloisRepresentations","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008"}-->
# Status: AutomorphicGaloisRepresentations

This file documents the status of the AutomorphicGaloisRepresentations roadmap up until `f98bd9c` (2026-12-07T14:32:33Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Work has started only in Layer 0, on the analytic side of the p-adic families of quaternionic forms. At one place, the slash action of §0.2a and the radius stages of §0.2b are now largely in place, while §§0.2e and 0.2f each have only an opening result. The analytic forms, their compact Hecke operators, the period and geometric interfaces, and Layers 1–7 have not begun. None of the three main theorems is in reach yet: existence, local–global compatibility, and the large-image and density results for weight-two forms.

### Named results

- **Bol's identity** — for `N = aX + b` and `L = cX + d`, `D^r(N^(j+r) L^-(j+1))` equals `(ad − bc)^r (j+r)⋯(j+1) N^j L^-(j+r+1)`, as formal power series over a field ([`iterate_derivative_pow_add_mul_inv_pow_add_one`](https://taucetiproject.org/docs/TauCeti/RingTheory/PowerSeries/Bol.html#TauCeti.PowerSeries.iterate_derivative_pow_add_mul_inv_pow_add_one)).
- **The slash action of an automorphy factor** — `f ↦ j(γ) · f(w_γ)` is a right action of the monoid on the unit Tate algebra by bounded operators, with operator norm at most `‖j(γ)‖` ([`RestrictedAutomorphyFactor.slash`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/AutomorphyFactor.html#TauCeti.MvPowerSeries.RestrictedAutomorphyFactor.slash)).
- **Stage compatibility at one place** — restricting a function on the unit polydisc to the residue discs of radius `|π|` intertwines the slash actions ([`toDiscs_slash`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/DiscSlash.html#TauCeti.MvPowerSeries.RestrictedAutomorphyFactor.toDiscs_slash)). When no `σᵢ(π)` is a zero divisor it is also injective ([`automorphyFactor_toDiscs_injective`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/DiscSlash.html#TauCeti.MvPowerSeries.AnalyticWeight.automorphyFactor_toDiscs_injective)). Refining the disc cover is likewise injective ([`automorphyFactor_refineDiscs_injective`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/DiscSlash.html#TauCeti.MvPowerSeries.AnalyticWeight.automorphyFactor_refineDiscs_injective)) and does not increase norms. Once there are two discs, restriction is [not surjective](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/DiscSlash.html#TauCeti.MvPowerSeries.AnalyticWeight.single_notMem_range_automorphyFactor_toDiscs).
- **The row estimate** — for Möbius substitutions with `‖c‖` and `‖det‖` at most `s` and a geometrically bounded factor, the `t`-th coefficient of `f|γ` is at most `‖f‖ ∏ sᵢ^tᵢ` ([`norm_coeff_slash_le`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/Moebius/RowBound.html#TauCeti.MvPowerSeries.RestrictedAutomorphyFactor.norm_coeff_slash_le)).
- **Slope counts under block row decay** — for an endomorphism of `C₀(J × ℕ, K)` whose block-`k` rows are bounded by `s^k`, the number of Fredholm slopes at most `σ` is explicitly bounded ([`ncard_setOf_unitSlope_newtonPolygon_charPowerSeries_le_lt`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/Nonarchimedean/Slopes/BlockDecay.html#ContinuousLinearMap.ncard_setOf_unitSlope_newtonPolygon_charPowerSeries_le_lt)). This is the abstract form of §0.2e's counting bound.

### Notable definitions and infrastructure

- **Restricted automorphy factors** ([`RestrictedAutomorphyFactor`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/AutomorphyFactor.html#TauCeti.MvPowerSeries.RestrictedAutomorphyFactor)) state the cocycle law entirely by analytic substitution, with no evaluation at points. As §0.2a asks, this makes the action available over nonreduced and integral coefficients.
- **Analytic weights** ([`AnalyticWeight`](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/WeightCharacter.html#TauCeti.MvPowerSeries.AnalyticWeight)) are a character of `Oˣ` together with a multiplicative restricted expansion. They produce automorphy factors for the monoid [`Σ₀(I)`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Sigma0/Basic.html#TauCeti.Matrix.sigma0Submonoid), and for algebraic weights these recover the polynomial factors.
- **Local matrices on residue discs** ([`sigma0DiscMatrix`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Sigma0/Disc.html#TauCeti.Matrix.sigma0DiscMatrix)) give the action of `Σ₀(I)` on the discs and satisfy a cocycle law, so a contracting element can send several discs into one. Together with [injective affine substitution](https://taucetiproject.org/docs/TauCeti/RingTheory/MvPowerSeries/TateAlgebra/Affine.html#TauCeti.MvPowerSeries.restrictedAffine_injective), which recentres and rescales a disc, they let a stage be a finite product of Tate algebras.

### Roadmap coverage

Layer 0 is partial:

- **§0.2a (slash action).** The slash action, the analytic weights, the comparison with algebraic weights and the row estimate are in place. The weight datum is the single character `n` with its expansion; the separate determinant character `ν₀` is not yet part of it.
- **§0.2b (stages).** At one place, change of radius is injective, bounded and equivariant, assuming no `σᵢ(π)` is a zero divisor. The completed tensor over several places and the algebraic factors at further places are not established here.
- **§0.2e (Fredholm theory)** has only the abstract slope count, and **§0.2f (theta classicality)** only the formal Bol identity.
- **Untouched.** Nothing has landed for §§0.1, 0.2, 0.2c, 0.2d or 0.3–0.7.

Layers 1–7 are untouched.

## The frontier

- **Several places and the determinant character (§§0.2a–0.2b).** Two pieces remain: adding `ν₀` to analytic weights, and assembling the completed tensor over the places of `P` from the one-place stages now available.
- **Analytic quaternionic forms and the compact controlling operator (§§0.2c–0.2d).** These are the forms `M_D(U, A_{κ,r})`, their overconvergent colimit, Hecke certificates and the compactness of `U_P`. Injectivity of restriction between stages, which the colimit needs, now exists at one place. They also need the classical quaternionic forms of GL2AutomorphicRepresentationsAndTransfer.
- **The analytic Bol identity and partial theta maps (§0.2f).** These lift the formal identity to restricted series, then build `Θ_τ` and its Hecke relations. This needs the derivative of RestrictedPowerSeries §2.3 and the theta target weight, whose determinant character is twisted.
- **The Fredholm series `H_κ` and its slopes (§0.2e).** Once `U_P` exists, the row estimate and the block-decay slope count should give the dimension bound on slope summands. Independence of splitting and radius, and the families over affinoid weight domains, remain open.
- **Everything beyond the analytic interfaces.** The rank-one periods of §0.1, the quaternionic families of §0.3 and Layers 1–7 have not started.
