# Roadmap: market impact from endogenous dynamic hedging

**Summary.** When program traders hedge options by holding their delta, their demand `𝓗(x,t)` for the asset depends on its price x. Market clearing feeds this demand back into the asset's dynamics, so its volatility depends on the options being hedged. In the model of Sircar and Papanicolaou formalized here, program traders and reference traders, whose demand depends on price and income, clear a supply of one. In the basic model the horizon is finite, the short rate constant, and one Brownian motion drives the asset and the income, a geometric Brownian motion with volatility `η₁>0`.

For linear reference demand `d₀y^γ/x` with `d₀,γ>0`, clearing reads `X_t(1−𝓗(X_t,t))=d₀Y_t^γ`. If `x(1−𝓗(x))` has derivative at least some δ>0 for all x>0 and tends to 0 as x↓0, this has exactly one positive solution for each positive income. The asset is then a diffusion with coefficient `σx(1−𝓗)/(1−𝓗−x𝓗_x)`, where `σ=γη₁` is the volatility without feedback. Replicating a claim gives the Black–Scholes equation with this coefficient in place of σx.

Existence needs this denominator, `1−𝓗` and `1−𝓗+x𝓗_x` to stay above a positive constant, and near expiry that can fail. For a Black–Scholes call with volatility σ>0, hedged with `𝓗=ρC_x` where ρ≥0, the denominator's minimum over spot at remaining time τ>0 is `1−ρ(N(s)+φ(s)/s)`, with `s=σ√τ` and N, φ the standard normal distribution function and density. For 0<ρ<1 this minimum is positive when τ exceeds a critical time ε_crit, zero at it and negative below it, and `σ²ε_crit∼ρ²/(2π)` as ρ↓0. The original paper starts its equation where the minimum is zero; existence here needs a strictly positive margin, for instance at a cutoff T−ε with ε>ε_crit.

An implicit-function argument solves the equation for small ρ. Given 0<ε<T, σ>0 and a terminal value at T−ε of the form `k+x·f(log x)`, with f smooth and all its derivatives bounded, there are ρ₀,δ>0 such that for each |ρ|<ρ₀ a solution before T−ε takes this value, is jointly three times continuously differentiable in (ρ,x,t), and keeps the three quantities above δ. For finitely many claims the theorem adds local uniqueness and a remainder of order ρ².

The first-order correction C¹ to the zero-feedback price C⁰ solves the Black–Scholes equation with source `−σ²x³(C⁰_xx)²`; with several claims, each source involves the weighted gammas of all claims. For smooth convex payoffs and nonnegative weights, a comparison principle on the half-line gives C¹≥0. For a call without a cutoff, the correction tends at expiry to K/4 at the strike K and to 0 elsewhere; no nonlinear call price is claimed to exist up to maturity.

To measure the effect, fit a Black–Scholes call to the feedback price at a fixed time before the cutoff, by least squares over spot. Suppose a smooth family of solutions equals the call at ρ=0 and differs from it, with its first two ρ-derivatives, by at most a multiple of `min(x⁴,x⁻²)`. Then the best nearby fit is unique and equals `σ+ργ*+O(ρ²)`, with `γ*=∫C¹𝒱/∫𝒱²` and 𝒱 the vega. At a fixed cutoff, γ* for the call vanishes linearly as time approaches T−ε, with a positive slope.

In the primary model, hedging demand is switched off smoothly by each maturity, so it is specified on the whole horizon. There a conditional theorem shows that a regular price solution, under the full-horizon hypotheses of FinancialMathematics, gives the unique admissible replicating value, with no arbitrage in that class. The original paper's cutoff does not specify demand across it, so it yields only price slices.

The roadmap builds on FinancialMathematics for trading, replication and baseline Black–Scholes theory, and on StochasticCalculus for Itô integration and linear stochastic equations. The PDE roadmap supplies parabolic Hölder spaces, the heat inverse with Schauder estimates, and weight conjugation. Tau Ceti supplies the Black–Scholes call price, Gaussian distribution-function results and the lognormal law.

Layer 1 specifies clearing and feedback pricing. Layer 2 defines finite claim families, strike smoothing and expiry data. Layer 3 proves the thresholds and constructs local solutions and first variations, keeping comparison and the passage to a market separate. Layer 4 derives the fits and the cutoff limit. Layer 5 rewrites the model in log-price and residual-cash coordinates, proves system estimates and gives the asset path exactly. A price-slice theorem is never a substitute for the full-horizon market theorem.

## Conventions



Fix a finite horizon `[0,T]`, a constant short rate `r`, a positive non-dividend-paying asset `X`, a riskless account `β`, one Brownian factor `W`, and a filtered probability space satisfying the conditions required by M0 and StochasticCalculus. Reference income initially follows

`dY_t = μ₁ Y_t dt + η₁ Y_t dW_t`, with `Y₀>0`, `η₁>0`. Here `μ₁` is the source model’s specialization of M0’s income-drift symbol `μ_Y`; it is not the asset drift `μ_S`.

The same Brownian factor drives income and the asset generated by market clearing. A market has reference demand `D(x,y,t)` and program-trader demand `𝓗(x,t)`. Normalize total asset supply to one and impose

`D(X_t,Y_t,t) + 𝓗(X_t,t) = 1`.

For a claim price `C(x,t)`, the single-claim demand is `𝓗=ρ C_x`, with `ρ≥0`. For finitely many claims it is `𝓗(x,t)=Σ_i q_i(t) C_{i,x}(x,t)`, where each deterministic weight is specified and regular. Prices and all derivatives are spot-first in formulas, `C(x,t)`. The native-function abbreviation `Price` uses the same spot-first argument order as M0; write time-to-maturity prices as `f(s,τ)=C(s,T−τ)`. `μ₁` always denotes income drift; asset drift is `μ_S` when using M0, or `b_X` for the clearing-induced coefficient. Use `q_i` only for program-trader supply weights and `ρ` only for the feedback scale. M0 names the market price of risk `κ` and holdings `(a,b)`; retain that convention.

Use `𝓗` exclusively for program-trader demand, `𝓧ᵥ` for the normalized-price Banach space, `𝒱` for Black–Scholes vega, `𝓡^ρ` and `C_{rem}` for the perturbation remainder and its bound, `ℓᵢ` for the discounted cash trace, `d_Γ` for the gamma-direction denominator, with the asset X, bond holding b, demand D and strike K distinct.

This chapter uses the M0.2 self-financing replication route in the declared complete one-factor filtration. The pricing equation contains the short rate and feedback volatility, not the physical asset drift. In the primary delta-only model, the source income drift affects the clearing-induced asset drift and cancels from its replicated pricing PDE. With `σ=γη₁` fixed, `μ₁` and `η₁` are not independent inputs to that scalar pricing equation. For the enlarged observable state in §1.3, additional-state exposures introduce the risk-adjusted drift `b_Ξ−κν_Ξ`; this may depend on income drift, and its observable closure is an explicit hypothesis. A risk-neutral expectation may be used as an expectation identity only after deriving it from M0.2 and the actual feedback coefficient; it is not a second unexplained pricing convention.

For the feedback asset, verify M0.2's variable-coefficient hypotheses on the actual solution region: bounded percentage volatility and reciprocal, bounded market price of risk, true density, the original P-Brownian natural filtration and predictable representation transferred to Q. Own those coefficient bounds from the clearing map, the positive margins, and the higher derivatives proved in §3.2; the baseline bounded parabolic Hölder space of order 2+α,1+α/2 estimate alone does not supply Cₓₓₓ or Cₓₜ. A stopped verification alone does not imply full-horizon completeness or an arbitrage-free market; prove the nonexplosion, density and integrability passage required by M0.2. Deterministic-shift equality of Brownian natural filtrations in the constant-coefficient example is not a proof for this feedback market.

For any jointly C¹ equilibrium map with continuous spatial Hessian `X=ψ(Y,t)`, Itô gives the actual asset coefficients

`b_X(y,t) = ψ_t(y,t) + μ₁ y ψ_y(y,t) + (η₁² y²/2) ψ_{yy}(y,t)`,

`ν_X(y,t) = η₁ y ψ_y(y,t)`.

These are drift and diffusion in `dX_t=b_X(Y_t,t)dt+ν_X(Y_t,t)dW_t`; if expressing percentage coefficients, divide each by `ψ`. The map, strict monotonicity, range, nonexplosion, and regularity needed for this representation are proved, not inferred from a formal implicit derivative.

## Layer 1: Equilibrium map, asset dynamics and pricing

### 1.1 Clearing and implicit solution


For `G(x,y,t)=D(x,y,t)+𝓗(x,t)`, the local clearing theorem starts at a positive root `G(x_*,y_*,t_*)=1` with `G_x(x_*,y_*,t_*)≠0`. Require joint C¹ regularity in `(x,y,t)` on an open neighborhood and a spatial Hessian `D²_(x,y)G` continuous jointly in `(x,y,t)`. The implicit-function theorem gives a unique local branch `x=ψ(y,t)`, its state/time neighborhood, and `ψ_y=−G_y/G_x`, `ψ_t=−G_t/G_x`. Derive the continuous second spatial derivatives needed for Itô. Global uniqueness on the positive price domain is a separate target.

For a global clearing theorem, prove endpoint crossing and strict monotonicity for each state/time. One sufficient case has `G_x<0` throughout the positive-price domain and `lim_{x↓0}G>1>lim_{x→∞}G`. A more flexible sufficient case gives a positive multiplier `m(x,y,t)` with the same joint regularity as G such that `Φ=m(G−1)` is strictly monotone with opposite endpoint limits. Prove `Φ_x≠0` at its root for differentiability; strict monotonicity alone does not imply a simple root. At a root, `Φ_x=mG_x`. A global theorem may instead assume a unique positive simple root for every state/time and patch the local branches. State separately the diffusion existence, preservation of the state domain and nonexplosion hypotheses. These clearing contracts also apply with fixed supply `s>0` replacing one.

In the linear-consistency single-claim model `D(x,y)=d_0 y^γ/x`, `d_0,γ>0`, clearing becomes

`X_t(1−ρ C_x(X_t,t)) = d_0 Y_t^γ`.

For multiple claims replace `ρ C_x` by `𝓗`. Sufficient global clearing conditions on the positive half-line are `1−𝓗−x𝓗_x≥δ>0` and `x(1−𝓗)→0` as `x↓0`. The margin expression is the derivative of `x(1−𝓗)`; with the zero limit it gives `x(1−𝓗)≥δx`, hence `1−𝓗≥δ` and `x(1−𝓗)→+∞`. These conditions prove existence and uniqueness of the positive equilibrium instead of assuming it. Local versions are allowed only when the theorem explicitly restricts to the range of the clearing map.

Define `clearingMap` for fixed demand H by x(1−H(x)); `global_clearing` asserts its unique positive inverse value for each y>0 under differentiability, a uniform strictly positive derivative margin and limit zero at 0. The more general simple-root and multiplier formulations above remain targets (SP97 §2.3, (2.7)–(2.11), pp.7–8, with explicit simple-root regularity).

- The map has source (0,∞) and target (0,∞) under the crossing and monotonicity hypotheses, and its inverse preserves order.
- Local branches agree on overlaps containing the same simple root; the price partial derivative controls inverse derivatives.
- For the linear demand, the root equation agrees with income clearing, and the lower derivative margin gives an inverse Lipschitz bound of 1/δ on its range.

**Checks.**

- D=y/x,H=0 gives root x=y and clearing map x; at y=2 the root is 2 and Gₓ=−1/2.
- D=y/x,H=1 gives G=1+y/x>1 for y>0 and no root; its clearing map is zero.
- For x(1−H)=1+(x−1)³ the endpoint limits are 0 and infinity and the map is strictly increasing, but its derivative at x=1 is zero; it cannot justify the differentiable inverse claim.
- A multiplier m=2 gives Φₓ=2Gₓ at a root; omitting the multiplier changes the derivative but not the zero set.

*Needs:* Mathlib implicit-function APIs in the supplier contract; the intermediate value theorem and derivative monotonicity; StochasticCalculus §5.1 for the subsequent Itô adapter.

### 1.2 Feedback volatility and the pricing equation

Under the positive quadrant and consistency assumptions, derive the market-clearing diffusion from `ψ` and prove the linear-demand feedback volatility

`σ_fb(x,t)=σ x (1−𝓗(x,t))/(1−𝓗(x,t)−x𝓗_x(x,t))`,

where `σ=γη₁` is the no-feedback asset volatility. For a single claim `𝓗=ρ C_x`, this is the source's (2.24). The effective variance in the pricing PDE is `σ_fb²`, so the single-claim equation is

`C_t + (σ²x²/2) ((1−ρ C_x)/(1−ρ C_x−ρxC_{xx}))² C_{xx} + r(xC_x−C)=0`.

Prove the `ρ=0` reduction by substitution. For general consistent demand `D=U(y^γ/x)`, require `U′>0` on `(0,∞)` and the regularity used in the clearing/Itô derivatives. Its image J is an interval; define `V:J→(0,∞)` as its inverse and prove its derivative identities. Require `1−𝓗(x,t)∈J` throughout the admitted price-time domain. Clearing is `y^γ=xV(1−𝓗)`. Set `J_t(x)=xV(1−𝓗(x,t))` and prove

`J_t′(x)=[V(1−𝓗)U′(V(1−𝓗))−x𝓗_x]/U′(V(1−𝓗))`.

For the global positive branch require this derivative positive and endpoint limits `J_t(0+)=0`, `J_t(∞)=∞`; state quantitative lower bounds on the regions where estimates are claimed. Derive the unspecialized feedback coefficient and prove that its clearing denominator has this derivative sign. The inverse-profile range and denominator conditions are part of the theorem. For `U(z)=d₀z`, recover the linear-demand formula explicitly.

The parabolic domain is part of each theorem. For linear demand use, on the solution and closed time-space region under consideration,

`1−𝓗 ≥ δ`, `1−𝓗−x𝓗_x ≥ δ`, and `1−𝓗+x𝓗_x ≥ δ` for some `δ>0`.

The first inequality keeps positive income/clearing; the second keeps the equilibrium derivative away from zero; the third is the sign of the derivative of the nonlinear diffusion with respect to gamma. State additional smoothness and bounds needed for uniform parabolic estimates. A nonzero denominator alone is inadequate: a negative or vanishing coefficient can reverse parabolicity or clearing monotonicity.

Use `Price`, `timeDeriv`, `priceDeriv` and `gamma` for real spot-first functions and their calendar-time, first-spot and second-spot derivatives. Define `blackScholesResidual` as the baseline backward operator, `linearFeedbackVolatility` and `linearFeedbackResidual` by the displayed single-claim formulas, and `feedbackParabolicMargins` by δ>0, x>0 and lower bounds δ on the three displayed factors. These simple formulas state the nonlinear existence and first-variation headlines (SP97 (2.23)–(2.24), p.12).

- Price derivatives are linear on differentiable prices; mixed derivatives commute only with the stated smoothness.
- The feedback residual at ρ=0 equals the baseline residual. The volatility agrees with the clearing-induced diffusion under §1.1's hypotheses.
- Each margin is continuous in the relevant normalized derivatives and stays positive on a sufficiently small neighborhood. The profile inverse V has domain U((0,∞)), not all real numbers.

**Checks.**

- For C(x,t)=x²+t at (1,0), time derivative is 1, delta is 2 and gamma is 2; at r=0,σ=1 the baseline residual is 2. For C=x and C=0 the time derivative and gamma are zero, while deltas are 1 and 0.
- For σ=x=1,ρ=1/10,C=x², volatility is 4/3 and the diffusion term is 16/9; the three margins are 4/5,3/5,1, so δ=1/2 succeeds and δ=7/10 fails.
- For ρ=0 the volatility is σx and all three factors equal 1; a zero denominator at ρ=1/4,C=x²,x=1 is excluded even though real division would return zero.
- For U(z)=2z, V(h)=h/2 and J′=(1−H−xHₓ)/2; for U(z)=1−exp(−z), its image is (0,1), and h=2 has no admissible inverse value.
- For affine C=x and ρ=1, both numerator and denominator vanish; a nonzero σ does not restore parabolicity.

*Needs:* §1.1 clearing and derivatives; FinancialMathematics M0.2–M0.3; StochasticCalculus §5.1.

### 1.3 Consistency of reference demand

The analytic characterization is this: for jointly C¹ demand with Dₓ<0 on the connected quadrant `x,y>0`, and fixed `γ>0`, the identity

`D_y/D_x = −γx/y`

for every `(x,y)` is equivalent to `D(x,y)=U(y^γ/x)` for a C¹ profile with U′>0. The corresponding profile satisfies `U'(z)>0` for every `z>0`; conversely `U'>0` gives `D_x<0,D_y>0`. Prove both directions with `U(z)=D(1,z^(1/γ))` and the scaling orbits of `γx∂_x+y∂_y`. A statement of strict monotonicity alone is insufficient for the derivative conclusion.

This global analytic identity is stronger than the source's market proposition as worded. With `ρ=0`, the market only visits the clearing level set `D=1`; matching diffusion on that one level does not determine D away from it. Consistency on every supply level `c` in an interval proves the ratio/profile identity only on `D^{-1}(I)`; it gives a profile on the corresponding invariant-coordinate interval, not automatically on the full quadrant. A global model “if and only if” needs consistency on all attainable levels whose preimages cover the entire claimed domain (or a separate analytic continuation hypothesis). Interpret SP97 Proposition 1, p.11, as a global coefficient condition; its single-level interpretation is insufficient. Do not present the analytic characterization as proved from one observed equilibrium curve or from an interval whose preimage is only a strip.

For the time/state-dependent extension, work only on domains where `η(y,t)` and `λ(x,t)` are nonzero and the primitives

`Q(y,t)=∫^y dv/η(v,t)`, `L(x,t)=∫^x dv/λ(v,t)`

are defined. Prove the fixed-time compatibility `D=Ũ(Q−L,t)` by differentiating and integrating the first-order relation. Because Q and L depend on time, separately compute the `t`-derivatives in the clearing-induced Itô drift; do not claim a drift or pricing identity that drops them. State connectedness, normalization constants, inverse-profile range and regularity. In a generalized state-dependent no-feedback model, eliminate income y using the actual clearing inverse only when `G_y≠0`; then prove the adapter from the source coefficient `−η(y,t)D_y/D_x` to M0’s spot diffusion coefficient `σ_S(x,t)x`. If y cannot be eliminated or affects future coefficients independently of x, enlarge the state and do not assert a one-dimensional Markov PDE.


#### General Itô state, observability and hedge-loading adapter

Let the complete state `Z=(Y,Ξ)∈ℝ^m` have specified dynamics `dZ=b(t,Z)dt+Σ(t,Z)dW`, driven by `d` Brownian coordinates relative to the working filtration. `Y` may be latent; `Ξ` denotes additional state observed by program traders. Their demand is `𝓗(x,ξ,t)` and obeys this observability restriction. State each stochastic weight's dynamics, covariance, filtration and measurability. A pathwise Itô identity also admits progressive coefficients under its local integrability hypotheses; a Markov pricing equation requires a specified complete Markov state. Deterministic weights may be adjoined as ODE coordinates. Random weights without a state/dynamics contract give no closed generator.

For `G(x,z,t)=D(x,z,t)+𝓗(x,ξ,t)` and supply `s>0`, apply §1.1 at a positive simple root; use a unique positive simple root at every state/time, or prove a multiplier monotonicity/crossing criterion, for a global branch. Require joint C¹ regularity in `(x,z,t)` and full spatial Hessian `D²_(x,z)G` continuous jointly in `(x,z,t)`. Prove

`ψ_t=−G_t/G_x`, `D_zψ=−D_zG/G_x`,

`D²_zzψ=−(D²_zzG+G_xz⊗D_zψ+D_zψ⊗G_xz+G_xx D_zψ⊗D_zψ)/G_x`.

A quantitative lower bound for `|G_x|` is needed on the regions used by the estimate, rather than on the entire positive quadrant. Itô gives stock drift `b_X=ψ_t+Dψ b+½ tr(ΣΣᵀD²ψ)` and Brownian loading `ν_X=DψΣ`. Include the full covariance contraction for all state coordinates.

For an observable claim price `C_i(x,ξ,t)`, write `ν_Ξ` for the observed state's Brownian loading. Its exposure is `k_i=C_{i,x}ν_X+D_ξC_i ν_Ξ`. A stock holding `a_i` replicates this exposure exactly when `k_i=a_iν_X`. For one risk and nonzero `ν_X`, this gives `a_i=C_{i,x}+(D_ξC_i ν_Ξ)/ν_X`; with several risks it requires vector parallelism. Define program demand by `𝓗=Σ_i q_i a_i`, with each weight observable. The source's delta-only rule is recovered when the extra exposure vanishes.

Own the coupled clearing/loading/hedge system: `G(x,z,t)=s`, `x=ψ(z,t)`, `ν_X=DψΣ`, and the exposure equations for the `a_i`. For each claimed regular solution, derive the full pricing generator and self-financing drift equation `C_{i,t}+b_X C_{i,x}+b_Ξ·D_ξC_i+½ tr(A D²_{(x,ξ)}C_i)=rC_i+a_i(b_X−rx)`, where A is the covariance of `(X,Ξ)`. State the solution class, local uniqueness/continuation hypotheses, positivity and risk-span conditions. Prove the conditional regular-solution-to-market theorem with nonexplosion, a true equivalent density, martingale representation when completeness is claimed, moment bounds and admissible holdings. Prove the converse from an admissible regular equilibrium to these equations. Existence for a particular coupled system is a separate stated target under its specified coefficient/margin assumptions; arbitrary progressive coefficients do not imply PDE solvability.

Require observable descent on the clearing set. In the one-risk model define `κ(z,t)=(b_X(z,t)−rx)/ν_X(z,t)`, with `x=ψ(z,t)`. For a coefficient-level observable Markov theorem supply functions `R_obs(x,ξ,t)`, `b_obs^Q(x,ξ,t)` and `A_obs(x,ξ,t)` such that, on every admitted clearing state,

`ν_Ξ/ν_X=R_obs`, `b_Ξ−κν_Ξ=b_obs^Q`, and `A=A_obs`.

Weights and the resulting holdings must descend as well: `a_i=C_{i,x}+D_ξC_i R_obs` and `𝓗=Σ_iq_i a_i` are functions of `(x,ξ,t)`. A sufficient scalar-latent-state case proves `G_y≠0` and a unique inverse `y=y(x,ξ,t)` on the admitted domain; substitute this inverse into every coefficient and prove the required joint regularity. If `ν_Ξ=0`, only the remaining drift/covariance coefficients need observable closure. With several risks require the corresponding observable exposure-in-span factorization and a specified risk-premium vector.

Under these closure hypotheses the one-risk observable pricing equation is

`C_{i,t}+b_obs^Q·D_ξC_i+½tr(A_obs D²_(x,ξ)C_i)+r(xC_{i,x}−C_i)=0`.

The drift of Ξ is risk adjusted and need not lose its income-drift dependence. If coefficient-level closure fails, retain the full-state equations and require any price-specific holdings and generator expressions to descend before asserting an observable demand/price. Some particular claims can descend without all coefficients doing so; no general impossibility theorem is inferred from failure of the sufficient closure conditions. A partial-observation/filtering extension must specify and construct its actual observed state and filtration before claiming a closed pricing theorem.

M0.2 and §3.4 give the complete-market conclusion only under their one-risk filtration, true-density, representation and admissibility hypotheses. With `d>1` one stock has rank at most one; replicated claims must have exposure in its traded span. A complete multi-risk extension specifies further traded assets and full-rank volatility/representation. A jump extension must separately supply jump-Itô terms, state preservation and admissibility. State elimination or closure is required for every scalar PDE. The random-weight remark of SP97 §2.6, p.13, does not supply these hypotheses; the state/observability/hedge system here is the precise conditional target.

Use `Demand` and `Profile` for real-function carriers, `classicalConsistentDemand` for U(y^γ/x), and `demandRatioCondition` for the positive-quadrant derivative ratio. The two directions are `ratio_condition_characterizes_profile` and `profile_implies_ratio_condition`; the first assumes joint C¹ regularity and Dₓ<0, the second assumes C¹ profile with U′>0 (SP97 Proposition 1, p.11, formulated as a global analytic condition).

- The invariant coordinate is constant on (x,y)↦(a^γ x,ay) for a>0; recover U(z)=D(1,z^(1/γ)).
- Strictly positive U′ gives Dₓ<0 and Dᵧ>0; the ratio is well-defined because Dₓ≠0.
- For generalized Q−L, primitive constants change the profile argument, not the physical demand; time derivatives are retained.
- For an observed state, exposure is a Brownian vector; replication is its equality with a stock multiple, and observable descent is equality on every admitted clearing state.

**Checks.**

- For γ=1,U(z)=z, at (x,y)=(2,3), D=3/2, Dₓ=−3/4 and Dᵧ=1/2, giving ratio −2/3 in both directions.
- U=0 gives both derivatives zero and totalized ratio zero, which is not −γx/y; U(z)=(z−1)³ is increasing but has derivative zero at 1 and fails the strict derivative hypothesis there.
- D=y/x+(y/x−1)² sin x agrees with y/x and its ratio on the level y=x, but at (1,2) the extra derivatives are nonzero; one clearing level does not imply global consistency.
- With η=λ=1, Q=y and L=x, D=exp(y−x) has Dᵧ/Dₓ=−1; adding t to Q requires an additional Dₜ term exp(y−x+t).
- For νₓ=(1,0), extra exposure (0,1) cannot be replicated by stock; exposure (2,0) is replicated by holding 2. In one risk with Cₓ=1 and extra exposure 2νₓ the holding is 3, not 1.

*Needs:* §1.1; Mathlib differentiation and connected-domain calculus; FinancialMathematics M0.2–M0.3 and StochasticCalculus §5.1 for the conditional stochastic adapters. Observable-state closure is proved here, not assumed from a scalar pricing formula.

### Examples

The linear demand, flat-derivative clearing map and two-risk exposure tests above separate existence, differentiability and replication.

### Dependencies

FinancialMathematics M0.1–M0.4; StochasticCalculus §§3.2–3.4 and 5.1; Mathlib implicit-function calculus.

## Layer 2: Multiple claims, smoothing and expiry

### 2.1 Finite smooth claims and deterministic weights

Choose finite claims with smooth convex payoffs. To retain the source's strike-distribution smoothing, a call basket may have

`h_i(x)=∫₀∞ (x−K)_+ ζ_i(K)dK`,

where `ζ_i≥0` is smooth with compact support in `(0,∞)` and finite positive mass. Prove `h_i''=ζ_i` and state any normalization. Set `𝓗=Σ_i q_i(t) C_{i,x}` with named deterministic `C¹` weights. Derive the equilibrium, common feedback coefficient

`σ_fb=σ x(1−𝓗)/(1−𝓗−x𝓗_x)`,

and the coupled nonlinear pricing equations, including every cross-claim gamma term through `𝓗_x=Σ_i q_i C_{i,xx}`. Prove terminal conditions `C_i(x,T_i)=h_i(x)` at each maturity; after maturity the claim has settled, its continuation price and demand contribution are zero. Prove the behavior of the remaining claims when another expires. If weights vary in time, include their time derivatives in `ψ_t` and therefore in asset drift. For stochastic weights or additional observable state, use §1.3’s coupled hedge-loading adapter: the demand is the replicating holding `Σ_i q_i a_i`, and delta-only demand requires vanishing extra-state exposure.

For the source's hard-maturity distributed-strike equations, work backward from the last maturity. On each slab `(T_{j−1},T_j)`, first solve the aggregate equation with its right-hand terminal profile, and use its coefficient `σ_fb` as fixed data in the linear price equation for every call still active on that slab. For a call maturing at `T_i`, its terminal trace is its payoff `(x−K)_+` at `T_i`; at earlier slab interfaces it is the trace obtained from the already-solved later slab. After the time reversal `s=T_j−t`, apply PDE F27's whole-line BUC (bounded uniformly continuous) initial-trace solution after the log/linear-growth weight conjugation, with positive-time regularity and estimates uniform over the compact strike set. This is a per-slab linear price family driven by the aggregate feedback operator, not a family priced in a pre-existing continuous market and not an invocation of M0.2/§3.4. Define `W_i(x,t)=∫ C_i(x,t;K)ζ_i(K)dK`. By linearity, Tonelli, and uniqueness in the weighted BUC class, this aggregate slice has mixture payoff `h_i(x)=∫(x−K)_+ζ_i(K)dK` at `T_i` and equals the solution of the aggregate price equation on each slab. Prove differentiation under the strike integral strictly before each maturity, interface-trace compatibility, and the left terminal recursion and settlement identities below. These are piecewise pricing identities for the hard-cutoff model; they do not assert a continuous asset/demand transition or a complete replication market.

On an interval between consecutive maturities with constant coefficients a_i
in the aggregate `C*=Σ_{active i}a_i C_i` and demand `𝓗=λC*_x`,
prove the closed scalar aggregate PDE
`C*_t+(σ²x²/2)[(1−λC*_x)/(1−λC*_x−λxC*_{xx})]²C*_{xx} +r(xC*_x−C*)=0`.
Pin λ=1/S₀ for the source's (2.27)–(2.28) normalization. For time-dependent
aggregate weights, derive the extra term `Σ a_i'(t)C_i`; no closed homogeneous
scalar PDE is inferred for those weights. In the source's continuous-strike
maturity recursion let `C*=Σ_{T_i≥t}W_i`; prove on `(T_{i−1},T_i)` the same
scalar PDE and the left terminal value
`C*(x,T_i−)=Σ_{p>i}W_p(x,T_i)+∫(x−K)_+ζ_i(K)dK`,
with the expiring term removed after settlement. Prove zero call boundary
and the far-field mass/strike-moment asymptotics. The call boundary is zero and the terminal margin has the plus gamma sign (SP97 §2.7.2, pp.15–16, corrected by differentiation). These piecewise price and settlement identities do not supply
a continuous asset/demand transition for the hard-cutoff model; §2.3 retains
that full-model issue and §2.2 supplies its own specified smooth demand.

The payoff definition is `strikeSmoothedCallPayoff`; `strikeSmoothedCall_gamma` holds at every positive spot for every continuous density, even a signed one. Nonnegativity is additionally required for convexity. Finite demand and the constant-weight aggregate above are sums of those price derivatives (SP97 §2.7.2, pp.15–16).

- Differentiate the payoff: h′(x)=∫₀ˣζ and h″(x)=ζ(x) on x>0; nonnegative ζ gives convexity.
- Beyond its strike support, h(x)=x∫ζ−∫Kζ; at and below zero it is zero.
- Finite aggregation commutes with the common linear pricing operator on a slab. Variable aggregate weights add Σaᵢ′Cᵢ, and settlement subtracts exactly the expiring payoff.

**Checks.**

- With ζ=0 the payoff, delta and gamma are zero; positive mass is needed for the nontrivial primary basket, not the differentiation identity.
- Let ζ=6(K−1)(2−K) on [1,2], zero outside. Its mass is 1, first moment 3/2, payoff at 3 is 3/2, delta there is 1 and gamma at 3/2 is 3/2. The derivative identity needs only continuity; the higher-space model uses smooth densities.
- Negating this density gives gamma −3/2 at 3/2 and a concave payoff, excluding an unconditional convexity claim.
- With weights 1 and 2 and gammas 3 and 5, aggregate gamma is 13; an empty family gives zero demand and baseline volatility σx.
- If a₁(t)=t and C₁=1, then ∂ₜ(a₁C₁)=1 even though ∂ₜC₁=0; constant-weight closure does not extend unchanged.

*Needs:* §1.2; FinancialMathematics M0.4; PDE F27.3–F27.4 for the per-slab linear mixture/trace adapter; differentiation under integrals and Tonelli.

### 2.2 Primary continuous-expiry model

The primary model uses continuous deterministic taper weights, not a discontinuous removal of hedging demand. For each maturity `T_i`, choose `0<ε_i<T_i`, set `θ(s)=0` for `s≤0`, `θ(s)=1` for `s≥1`, and on `0<s<1` set `θ(s)=e^{-1/s}/(e^{-1/s}+e^{-1/(1-s)})`. Define `w_i(t)=1−θ((t−(T_i−ε_i))/ε_i)` and `𝓗=Σ_i ρ_i w_i(t) C_{i,x}` with fixed `ρ_i≥0`. This is a specified smooth taper flat at both joins. Pair this with the smooth strike-density payoffs above. This determines demand on the entire horizon, including the interval before payoff and the interval at/after each maturity; terminal cashflows remain `h_i(X_{T_i})`. Prove the clearing and PDE with this exact time-dependent demand and coefficient domain. The taper is a model choice allowed by the source's time-varying weights, not a claim that it is the original hard-cutoff article model.

For the taper and its induced demand, prove the following API (model choice extending SP97 §2.6, p.13, and §5.2.2, pp.32–33).

- Each weight lies in [0,1], is smooth and nonincreasing, with all derivatives zero at both joins.
- Before Tᵢ−εᵢ the weight is 1 and at or after Tᵢ it is zero; the demand contribution has zero terminal trace when the price derivatives obey §3.2's bounds.
- Differentiate weighted demand with its weight derivative included, and preserve the terminal cashflow hᵢ independently of demand tapering.

**Checks.**

- At t=Tᵢ−εᵢ, the weight is 1; at t=Tᵢ it is 0. Reversing the taper would reverse both values.
- At the midpoint the weight is 1/2 and its derivative is −2/εᵢ; a constant weight has the wrong time drift.
- With ρᵢ=0 the contribution is identically zero even before tapering; with Cᵢ=x it equals ρᵢwᵢ(t), and the payoff at maturity is still X at that maturity.

The local solution theorem for these data is §3.2.

*Needs:* §2.1 finite families; smooth exponential cutoff calculus; §1.1 time derivative of clearing.

### 2.3 Literal article cutoff as a separate price-slice model

For the single-call source model, fix `0<ε<T`. On the closed slab `[0,T−ε]`, prove fixed-`ε` existence by the nonlinear IFT in the normalized log-space `V=C(e^z,t)/e^z`, with terminal datum `C_BS(e^z,T−ε)/e^z`, zero call cash trace, and the source far-field condition. Derive a strictly positive lower bound `δ(ε)` for the terminal denominator from the slab margin `F_call(x,T−ε)≥δ(ε)>0`; choose `ρ₀(ε)` so that this margin persists on the IFT neighborhood throughout the slab. For example, the baseline bound `M_ε=sup_{x>0, t≤T−ε}(C_{BS,x}+xC_{BS,xx})<∞` gives margin at least 1/2 for `0≤ρ≤1/(2M_ε)`; intersect this interval with the IFT radius and shrink its solution neighborhood to preserve a positive margin. This supplies `ε>ε_crit(ρ)` by the strict margin. Here `u` is the source’s transformed single-call unknown, distinct from the log-price coordinate in §5.1. The uniqueness class for the transformed equation in SP97 (3.7), p.17, is specified here: prove the transformed condition `e^{−(k_{BS}−1)y/2}u(y,τ)→0` at both ends for `k_{BS}=2r/σ²` (the source parameters give `k_{BS}=.5`), and uniqueness either in the corresponding Gaussian-growth class or by §3.3’s p=1 weighted comparison class. Establish the Gaussian-tail bounds needed for terminal Hölder regularity in every finite order. This is only a price-PDE slice, not a full market completion; §3.4 proves sufficiency for the full-horizon smooth-taper demand §2.2 once its hypotheses hold; it does not complete the hard-cutoff source model.

For each positive finite `n`, also prove fixed-`ε` existence for the source’s n-call system, with `q_i=ρ/n`, strikes `K_1<⋯<K_n`, terminal data `C_i(x,T−ε)=C_{BS}(x,T−ε;K_i)`, and the common zero-feedback operator at `ρ=0`. The derivative of the coupled PDE map at zero feedback is the direct sum of `n` scalar whole-space heat isomorphisms. Establish the nonlinear IFT in the finite product Hölder spaces, a radius `ρ₀(ε,n)>0`, strict persistence of the common aggregate denominator margin used by all call equations, and the higher-order solution regularity needed for the feedback coefficients. Prove source expansion (3.15),

`C_i=C_{BS}(x,t;K_i)+(ρ/n)C̄ᵢ+O(ρ²)`,

where

`L_BS C̄ᵢ=−[x exp(−d₁(K_i)²/2)/(2π(T−t))] Σ_{j=1}^n exp(−d₁(K_j)²/2)`.

For these formulas put yᵢ=log(x/Kᵢ), τ=σ²(T−t)/2, τ₀=εσ²/2, b=log(Kᵢ/Kⱼ), k=2r/σ² and a=k+1. Solve the mixed forcing by heat convolution, using its translation identity fᵢⱼ(y,τ)=exp(−ab/4−b²/(8τ))fₛᵢₙ𝗀ₗₑ(y+b/2,τ). After s=2τv², define the mixed kernel by

    M_ij(y,tau,v) = exp(-a*b/4 - b^2/(16*tau*v^2)
      - (y+b/2+a*tau*v^2)^2/(4*tau*(1-v^2)) - a^2*tau*v^2/4)
      / (pi*sqrt(1-v^2)).

Prove that the correction for claim i is Kᵢ exp(−(k−1)yᵢ/2−a²τ/4) times the sum over j of the integrals of this kernel from √(τ₀/(2τ)) to 1/√2. This is the convolution-derived correction of SP97 (3.15)–(3.16), p.23: the extra exterior factor in (3.16) would multiply a zero-initial convolution U by q(τ)=exp(−abτ/2), changing the required forcing f into qf+q′U. At τ=τ₀, ab≠0 gives qf≠f. The simplified kernel has a finite upper-endpoint value; at b=0 it agrees with the single-call kernel of §3.2. No artificial singularity at v=1/√2 is assigned a totalized division value.

State explicit dependencies of `ρ₀` and the remainder bound on `ε,n`, the strike set and the data norms. For the source’s distinct hard-cutoff multi-maturity model, additionally construct each individual price slice on every interval `(T_{i−1},T_i)` and prove the source aggregation `C*=Σ_{T_i≥t}W_i`, its scalar PDE and left terminal recursion with the expiring mixture payoff, followed by removal after settlement. These piecewise pricing identities are not a continuous full-market demand transition; retain the cutoff ambiguity in the paragraph below. The joint small-parameter target takes `ρ→0`, `ε→0`, `ε>ε_crit(ρ)`, and `ρ²/ε→0`. Derive explicit bounds for `ρ₀(ε)` and `C_{rem}(ε)` and prove the regime additionally satisfies `ρ<ρ₀(ε)` and `ρ C_{rem}(ε)→0`; a fixed-`ε` IFT alone proves no such joint regime.


The article sets `C=C_BS` over `[T−ε,T]` and says soon-expiring hedges cease contributing. Those statements do not specify the full market's demand and asset rule across the cutoff. If demand is switched instantaneously from `ρC_x` to zero, the clearing map generally changes the asset level discontinuously; if a hedge position is instead frozen, that does not by itself replicate a nonlinear option payoff. Treat the article cutoff as a price-slice model and do not claim continuous self-financing replication or an arbitrage-free completion until the actual demand, transition cashflows and asset evolution are specified. The primary taper model above supplies a coherent continuous market without silently repairing the source.

For the cutoff slice and mixed convolution, prove the API with the stated fixed ε and finite family hypotheses (SP97 §2.7.3, p.16; (3.15)–(3.16), p.23).

- The terminal margin is strict and the solution radius depends on ε and the finite strike set.
- Mixed forcing is symmetric after restoring each claim's coordinate/prefactor; coincident strikes give the single-strike term, and the sum retains self and cross terms.
- The slab's left trace adds the expiring payoff; post-settlement continuation removes that term. A price trace alone does not define an asset jump or cash transfer.

**Checks.**

- At ρ=0 the cutoff slice is the baseline and the margin is 1. At ρ=1/(2Mε) with Mε>0 its baseline margin is at least 1/2.
- At τ=τ₀ each convolution integral is zero; for one claim the mixed kernel with b=0 is the scalar kernel.
- With a=b=1,τ₀=1, the extraneous multiplier is exp(−1/2), so the initial forcing becomes exp(−1/2)f rather than f.
- For constant delta a=1/2 and ρ=1, switching demand to zero at fixed income changes clearing spot from 2d₀Y^γ to d₀Y^γ; a continuous-market conclusion would fail.

§3.2 proves the nonlinear existence assertion for this specified slice; §3.3 gives its comparison class.

*Needs:* §2.1 terminal mixture data and §1.2 margins; PDE F27.2–F27.6 Gaussian heat and trace contracts.

### Examples

The compactly supported strike density, midpoint taper and two-strike convolution distinguish payoff smoothing, continuous demand and cutoff price slices.

### Dependencies

Layer 1; FinancialMathematics M0.4; PDE F27.2–F27.6 for the linear slice contracts. Layer 3 constructs the nonlinear solutions for these data.

## Layer 3: Nonlinear pricing, threshold and perturbation

### 3.1 Exact critical smoothing thresholds

For a call with strike K, maturity T, constant `σ>0,r`, and `τ=T−t>0`, let `s_σ=σ√τ` and

`F_call(x,t)=1−ρ C_{BS,x}(x,t)−ρx C_{BS,xx}(x,t)`.

Use `x C_{BS,xx}=φ(d₁)/s_σ`, `C_{BS,x}=N(d₁)`, and minimize over `d₁∈ℝ`. For ρ>0 the unique minimizer is `d₁=s_σ`; for ρ=0 every positive spot is a minimizer. For all ρ≥0 the minimum value is

`min_x F_call = 1−ρ (N(s_σ)+φ(s_σ)/s_σ)`.

For `0<ρ<1`, there is a unique `s_*(ρ)>0` solving `N(s_*)+φ(s_*)/s_*=1/ρ`; define `ε_crit=s_*²/σ²`. Then `min_x F_call>0` iff `T−t>ε_crit`, equals zero at the threshold, and is negative for `0<T−t<ε_crit`. In particular, on the fixed-`ε` terminal slice used in §2.3, strict positivity is equivalent to `ε>ε_crit(ρ)`; quantify its positive margin before applying the IFT. The zero occurs at `x_*=K exp((σ²/2−r)ε_crit)`. As `ρ↓0`, `s_*(ρ)∼ρ/√(2π)` and `σ²ε_crit∼ρ²/(2π)`. For `ρ≥1` there is no positive subcritical interval with strict positive minimum (at `ρ=1` the infimum approaches zero only as `s_σ→∞`).

For puts, `put_critical_threshold` gives a unique positive root for every ρ>0; the corresponding zero equation is `N(s_σ)−1+φ(s_σ)/s_σ=1/ρ`; do not reuse the call equation. These formulas show that the article's choice “minimum equals zero” places the nonlinear denominator exactly at zero on the terminal slice where the PDE is to start. The zero margin cannot be an initial parabolicity hypothesis. Any existence theorem instead starts with a strictly positive denominator, for example at `T−ε` with `ε>ε_crit`, and proves it stays in the parabolic region. This differs from the article's minimum-equals-zero prescription.

The expansion in ρ is not uniform when `ε` is chosen at the source's critical scale: `ρ x Γ_BS` is order one near the critical terminal slice. §3.2 therefore states remainder estimates for each fixed `ε>ε_crit`, or in a separately proved joint regime with `ε>ε_crit(ρ)`, explicit dependence on `ε`, and `ρ²/ε→0`; it does not infer a small perturbation from `ε=O(ρ²)`.


Define `callThresholdFunction` by g(s)=N(s)+φ(s)/s on s>0. Prove g′(s)=−φ(s)/s²<0, g(0+)=∞ and g(∞)=1. The headlines `call_critical_threshold`, `call_denominator_minimum`, `call_threshold_sign` and `call_threshold_asymptotic` give the root, sharp minimum/sign classification and small-feedback asymptotic above (SP97 §2.7.1, pp.14–15; the strict-margin and uniqueness qualifications are derived here).

- The minimum value holds at ρ=0, while uniqueness requires ρ>0. The threshold root exists for 0<ρ<1 and the sign equivalences hold only for σ>0 and positive remaining time.
- The call root is independent of strike and rate; the location of the minimizing spot depends on them.
- The put threshold subtracts 1 from the call g function; no call/put threshold identification is made.

**Checks.**

- With ρ=0,σ=K=τ=1,r=0, F(1)=F(exp(1/2))=1, and all positive spots minimize F.
- At s=1, g(s)=1.0833154706; for ρ=1/2 the minimum is 0.4583422647. At ρ=1 it is −0.0833154706.
- With ρ=.05,σ=.4, s*=.0204628616 and εcrit=.0026170544; at ε=.003 the minimum is about .0643244736, strictly positive.
- At s=0 the totalized Lean expression gives 1/2, whereas the right-hand limit is infinity; all threshold claims exclude s=0.
- For s=1, the put expression is .0833154706, exactly one less than the call expression; squaring the root without dividing by σ² gives the wrong time scale.

*Needs:* FinancialMathematics M0.4 call delta/gamma; native Gaussian CDF and Tau Ceti derivative/tail APIs; intermediate value and derivative monotonicity.

### 3.2 Named local solution theorem and perturbation

For the primary smooth-terminal/taper model and, with separate cutoff hypotheses, each fixed-`ε` price slice described in §2.3, write log spot `z=log x` on each closed interval ending at the next maturity. Fix `0<α<1`. For each claim prescribe its zero-spot cash trace `ℓᵢ(t)=h_i(0) exp(−r(T_i−t))` and write

`C_i(e^z,t)=ℓᵢ(t)+e^z V_i(z,t)`.

Use `𝓧ᵥ=C_b^{2+α,1+α/2}(ℝ×[t₀,t₁])^n` for V, with terminal data in `(C_b^{2+α})^n`; use the bounded parabolic Hölder norm and endpoint traces of PDE F27.1. This baseline space proves the nonlinear IFT and its C² dependence on ρ, but does not by itself yield the asset Itô coefficients. The cash trace is zero for the primary distributed-strike calls. Prove `C_{i,x}=V_i+(V_i)_z` and `x C_{i,xx}=(V_i)_z+(V_i)_{zz}`. Thus the three §1.2 margins define an open subset of `𝓧ᵥ`, since q is bounded. Boundedness of `C/(1+x)` alone does not control these two derivatives and is insufficient for this nonlinear map. The residual-cash space embeds in M0.3's linear-growth class; prove the embedding and boundary traces. For a general smooth payoff with a nonzero cash trace, verify that `(h_i(e^z)−h_i(0))/e^z` has the stated terminal Hölder regularity; the primary compactly supported smooth strike densities satisfy it.

Prove local existence, uniqueness and twice differentiable dependence on ρ. One route applies an implicit-function theorem to the nonlinear PDE map from `𝓧ᵥ` to `(C_b^{α,α/2})^n` together with its terminal trace space. Write `q_i(t)=ρ w_i(t)` when differentiating a common scale, with fixed weights w. The proof must establish differentiability of the solution map: show the nonlinear map is C² on the open margin-positive set; consume PDE F27 for the constant-coefficient whole-space heat equation isomorphism and its Schauder estimates in the required Hölder orders; bound the nonlinear remainder uniformly; and apply the Banach-space implicit-function theorem. §3.2 owns the residual-cash conjugation and nonlinear IFT, not a duplicate linear heat-kernel existence or inverse estimate. In this route, for each finite derivative order m, run the nonlinear IFT in F27’s higher space `C_b^{m+2+α,(m+2+α)/2}` with compatible smooth data. Include the unit-weight single-claim case `w≡1` for arbitrary normalized terminal datum in `C_b^∞` with every spatial derivative bounded, including the prototype datum `c₀+e^z terminal(z)` (the Lean sketch names `c₀` as `k`). For the primary model this includes the smooth strike-density terminal data and taper; for the literal cutoff it includes the fixed-`ε` Black–Scholes terminal data on `[0,T−ε]`, and for n calls the derivative at ρ=0 is the finite direct sum of n scalar F27 isomorphisms. In each case, prove smoothness of the nonlinear map in that space and choose its own radius `ρ₀(m,ε,n)`; do not identify radii for different derivative orders or claim uniformity as `ε↓0`. Prove the nonlinear map is smooth in those Banach spaces, including its trace map, and obtain smooth dependence on ρ in each higher norm on a radius `ρ₀(m,ε,n)>0`. Uniqueness in the baseline space identifies higher-order solutions only on the intersection of their respective IFT neighborhoods; no global uniqueness or equality beyond that local overlap is asserted. Use at least `m=4` and shrink the radius accordingly: six spatial and three time orders, together with smooth parameter dependence, imply the prototype’s joint C³ regularity in (ρ,x,t), the Cₓₓₓ,Cₓₜ bounds needed for Itô, and time-Hölder bounds on the asset coefficients. State all data/coefficient norms, compatibility of one-sided terminal traces and scaled-derivative estimates. The finite product inverse at zero feedback supplies this higher-space IFT directly; prove each nonlinear derivative estimate in that space. Prove global Lipschitz and time-Hölder coefficient bounds for the primary smooth model when used in full-horizon diffusion estimates; under merely local data state the corresponding stopped estimates. After subtracting the cash trace ℓᵢ and dividing by exp z, the operator at ρ=0 is `V_t+(σ²/2)V_{zz}+(r+σ²/2)V_z`; prove this conjugation. Put `b₀=r+σ²/2` and `W(y,t)=V(y+b₀t,t)`. Then `W_t+(σ²/2)W_yy` is the translated forcing. Track the translated terminal data and weights and use F27.2 for this heat inverse and F27.5 for its higher orders. A time-dependent-rate extension must state the F27.3 time-Hölder hypotheses and the corresponding higher-order time regularity in F27.5; M0.1’s continuity alone does not supply them. State constants `C_{rem},ρ₀` as functions of the payoff density, taper, horizon, coefficient bounds and parabolic margin. Extend across finite compatible time slabs by uniqueness. PDE F27 supplies the constant-coefficient inverse and Schauder estimates in these exact spaces. No arbitrary-payoff or arbitrary-feedback global nonlinear existence is inferred.

For the distinct hard-maturity distributed-strike aggregate in §2.1, also prove a slab-by-slab aggregate existence theorem. Set `ζ_i=ρζ̄ᵢ` with fixed `λ=1/S₀` and fixed `ζ̄ᵢ`; the perturbation parameter is the ζ-mass scale `ρ`, not λ. On slab `(T_{j−1},T_j)`, the aggregate terminal datum is `C*(x,T_j−)=Σ_{p>j}W_p(x,T_j)+h_j(x)`. After time reversal, in log-normalized coordinates its cash-trace-subtracted terminal profile is F27 initial data in the BUC/Hölder trace space; prove this from the positive time gaps and the already constructed later-maturity slices, including the required derivative bounds. Prove a strict terminal parabolic margin, with the correctly differentiated call-basket expression `1−λ[∫₀ˣζ_j(K)dK+xζ_j(x)]>δ_j>0` (and the contributions of later active mixtures included in the full aggregate denominator, namely require `1−λ[Σ_{p>j}(W_{p,x}+xW_{p,xx})+∫₀ˣζ_j(K)dK+xζ_j(x)]≥δ_j>0` on the full terminal state domain). For each slab, choose a radius `ρ_j>0` from the aggregate terminal norm, coefficient bounds and margin; state explicitly the smallness in the scaled density norms `ζ_i=ρζ̄ᵢ`, with λ held fixed. The slab IFT yields the aggregate `C*` and hence `σ_fb`; solve each individual call equation linearly with this coefficient and use Tonelli/uniqueness as specified in §2.1. Recursively transfer the `T_j−` terminal profile to the next slab. State compatibility and higher terminal regularity at every interface, the separate radius at each derivative order and slab, and the cumulative admissible smallness `ρ<min_j ρ_j` after shrinking to preserve all margins. This hard-maturity construction is a pricing result only; it does not make discontinuous hard-cutoff demand a continuous complete market. §2.2 remains the full-market model to which §3.4 applies.

For fixed smoothing/taper and such a solution, prove

`V^ρ=V^0+ρ V^1+𝓡ᵥ^ρ`, `‖𝓡ᵥ^ρ‖_{𝓧ᵥ}≤C_{rem}ρ²`, with `C^1(e^z,t)=e^z V^1(z,t)` and `C^ρ−C^0−ρC^1=e^z𝓡ᵥ^ρ`,

on the declared time-space slab. Derive the single-claim forcing

`L_BS C^1=−σ²x³(C^0_{xx})²`,

and for claim i the finite-claim forcing

`L_BS C_i^1=−σ²x³ C^0_{i,xx} Σ_j w_j(t) C^0_{j,xx}`.

This includes the self-square and every cross-claim gamma term; w is held fixed at linearization, while q vanishes at ρ=0. For a single taper use the factor w(t) in the single-claim forcing too; the displayed single-claim formula is w=1. State terminal, zero-spot and far-field conditions through the normalized space `𝓧ᵥ`. For convex smooth payoffs, prove baseline gamma and vega are nonnegative; they are strictly positive at points only under the corresponding non-affine/nondegeneracy hypotheses. Apply §3.3 separately to each scalar first-variation equation to conclude `C_i^1≥0` for nonnegative w. Do not infer a componentwise comparison principle for the full coupled nonlinear system, strict positivity for affine payoffs, or finite-ρ implied-volatility uplift from this first-order theorem.

For the source’s smoothed single call, also prove the evaluated first-order example explicitly.
Put `k_{BS}=2r/σ²`, `a_{BS}=k_{BS}+1`, `x=K exp(y)`, `t=T−2τ/σ²`, and
`C^1(x,t)=K exp(−(k_{BS}−1)y/2−a_{BS}²τ/4)u(y,τ)`. With
`τ₀=εσ²/2`, derive
`u_τ−u_yy=(2πτ)^{−1}exp(−y²/(2τ)−a_{BS}²τ/4−a_{BS}y/2)`,
`u(y,τ₀)=0`, and the transformed zero-spot/far-field conditions. Prove the
heat-kernel convolution and evaluate its spatial Gaussian integral to obtain
`u(y,τ)=(2π)^{−1}∫_{τ₀}^{τ} exp(−(y+a_{BS}s/2)²/[2(2τ−s)]−a_{BS}²s/8)/√(s(2τ−s)) ds`.
Prove algebraic equality to the source’s unsimplified (3.8) for s<τ, and use
this continuous expression at s=τ. For `v=√(s/(2τ))`, prove ds=4τv dv and
the endpoint/Jacobian transformation giving
`u(y,τ)=∫_{σ√ε/(2√τ)}^{1/√2} exp(−(y+a_{BS}τv²)²/[4τ(1−v²)]−a_{BS}²τv²/4)/(π√(1−v²)) dv`.
This is the continuous endpoint interpretation of (3.9), including the apparent
`1−2v²` singularities in its unsimplified exponent. Positive kernel and forcing
give `C^1>0` for x>0 and t<T−ε; the correction is zero on `[T−ε,T]`.
Derive the source’s volatility first variation
`σ_fb=σx[1+ρx C^0_{xx}]+O(ρ²)` in its fixed-ε regime, with the corresponding
uniform bounds rather than a claim of positivity all the way to T.

The acceptance theorem `feedback_implicit_function_solution` states the smooth-terminal scalar headline with terminal normalized datum smooth in every spatial order and every derivative bounded. It gives a positive radius and margin, joint C³ interior regularity, continuous terminal attainment, bounded normalized value and first two log derivatives, and the feedback PDE. The full finite-claim/taper theorem additionally gives local uniqueness and smooth dependence in the specified Hölder norms, with the quadratic remainder; it requires PDE's parabolic Banach carriers.

Define `discountedCash` as k exp(−r(τ−t)), `normalizedLogPrice` by subtracting it and dividing by exp z, and `parameterCylinder` by |ρ|<ρ₀, x>0 and 0<t<T−ε. `feedback_first_variation_on_cylinder` and `finite_feedback_first_variation` differentiate actual smooth nonlinear solutions. `finiteFeedbackResidual` is the coupled residual with demand ρΣwᵢ(t)Cᵢ,ₓ. No positive-margin premise is needed merely to differentiate at ρ=0, where the denominator is 1; margins are needed for the existence neighborhood (SP97 (3.1)–(3.3), p.17, and (3.15), p.23; nonlinear norm estimates are derived from the supplier inverse and Mathlib IFT).

For the evaluated call use Tau Ceti's `TauCeti.BlackScholes.dPlus` and `TauCeti.BlackScholes.callPrice` for the baseline Gaussian coordinate and price, and `callGamma` and `callVega` for the gamma and vega formulas, on K,σ,x,τ>0. Define `callCorrection` by the displayed continuous-endpoint v integral, with ε≥0 and τ≥ε, τ>0. The headline `call_correction_equation` gives its gamma-square PDE and zero positive-cutoff trace (SP97 (3.4)–(3.9), pp.17–18, after cancellation).

- The cash conjugation preserves the price and terminal trace and turns delta and spot-times-gamma into V+V𝓏 and V𝓏+V𝓏𝓏.
- The nonlinear map is smooth on the open margin set; its derivative at zero is the finite direct sum of scalar inverses. Higher norms have their own radii.
- The first variation includes every weighted cross gamma; a zero baseline gamma gives zero forcing.
- The call correction is zero at τ=ε and positive for τ>ε; its PDE, convolution and transformed formulas agree on their domains.

**Checks.**

- For k=r=1,τ−t=1, cash is exp(−1). At r=0 and C=k+ax, normalized price is a, delta is a and gamma is zero; omitting cash subtraction makes the normalized value unbounded as z→−∞ when k≠0.
- With ρ₀=1,T=2,ε=1, (ρ,x,t)=(0,1,1/2) belongs to the cylinder; x=0,|ρ|=1 and t=1 are excluded.
- For terminal datum a and cash k, F=k exp(−r(T−ε−t))+ax has zero residual and all margins 1−ρa; |ρa|≤1/2 gives δ=1/2.
- At σ=x=1 and baseline C=x², scalar forcing is −4. With two gammas 2,3 and weights 1,2, first-claim forcing is −16, not −4; the second is −24.
- With K=σ=τ=x=1,r=0, d₁=1/2, call price=.3829249225 and gamma=vega=.3520653268. At x=K exp(−1/2), d₁=0; gamma=exp(1/2)/√(2π) while vega=exp(−1/2)/√(2π).
- For τ=ε the correction integral has equal endpoints and equals zero; at ε=0,y=0 and τ↓0 its normalized value tends 1/4.
- Under s=2τv², ds=4τv dv; at τ=1,v=1/2 this is 2 dv and the transformed prefactor is 2/(π√3). Losing the Jacobian gives a different constant.

*Needs:* Layers 1–2; PDE F27.1–F27.6 spaces, traces and heat inverse; Mathlib implicit-function API; Gaussian convolution and differentiation under dominated integrals. No generic heat isomorphism is reconstructed here.

### 3.3 Noncompact comparison and convexity

The noncompact comparison principle is owned here as a model-specific target. First prove the backward classical bounded-cylinder minimum principle: for constants `β,c`, a classical u with `u_t+(σ²/2)x²u_{xx}+βxu_x+cu≤0` and nonnegative terminal and vertical-boundary values is nonnegative, using a finite-horizon exponential change for c. On `(0,∞)`, fix `p_g≥0` and the class `|u(x,t)|≤C_g(x^{p_g}+x^{−p_g})` uniformly, with nonnegative terminal data. Use `B(x,t)=e^{λ(T−t)}(x^{p_g+1}+x^{−p_g−1})`, with λ larger than both numbers `.5σ²b_g(b_g−1)+βb_g+c` for `b_g=p_g+1` and `b_g=−p_g−1`. Then the backward operator applied to B is strictly negative. For every η>0, u+ηB is positive on both ends of sufficiently large truncations `[1/n,n]`; apply the bounded-cylinder principle and let n→∞, then η↓0. This covers linear-growth prices and the O(1/x) gamma bound by taking `p_g=1`, without imposing an x=0 trace. A barrier growing only as x cannot dominate arbitrary linear growth with arbitrarily small η. Generic PDE clauses cited elsewhere do not supply this model-specific noncompact theorem.

For smooth convex payoff h in the declared weighted class, prove `C_{BS,xx}≥0` from `Γ_t+(σ²/2)x²Γ_{xx}+(2σ²+r)xΓ_x+(σ²+r)Γ=0`; this is not the original Black–Scholes operator. Prove vega `𝒱=∂_σ C_BS` from `L_BS𝒱=−σx²C_{BS,xx}` and apply the same qualified comparison result. For non-affine payoff, identify the additional conditions under which gamma/vega and the first correction are strictly positive. The article's source claim about positivity “for convex payoffs” is otherwise non-strict. Multi-claim correction positivity requires the exact weighted aggregate gamma forcing and is proved separately.


Keep the nonlinear derivative and the wider linear potential as separate targets. For terminal data admitted by §3.2, differentiate its actual local nonlinear family in its solution norm. Prove that `∂_ρC^ρ|₀` is the unique solution of the stated first-variation equation in the normalized class `C¹(e^z,t)=e^zV¹(z,t)`, `V¹∈𝓧ᵥ`, with zero terminal trace and the specified taper/cutoff factors. This identification requires a margin-positive nonlinear neighborhood. Convex payoffs with unbounded delta can fail that neighborhood for every positive ρ.

For the wider source class, take any finite convex h (including nonsmooth convex h with singular distributional curvature) whose baseline Black–Scholes price is finite for every positive spot and pre-maturity time. Its baseline law is `dX_s=rX_s ds+σX_s dW_s^Q`; gamma is the classical derivative of the smoothed price before T. For `0≤ε<T` and `t<T−ε`, define the nonnegative extended linear potential

`P_h(x,t)=E^Q_{t,x}[∫_t^{T−ε}e^{−r(s−t)}σ²X_s³(C^h_{BS,xx}(X_s,s))²ds]`.

State and prove the exact finite-valued subclasses through integrability of this nonnegative source. Build the potential using the explicit discounted lognormal/Gaussian semigroup `S_u f(x)=E_x[e^{−ru}f(X_u)]`. Prove its positivity, composition, measurability, weighted boundedness and Duhamel identities. In log spot let `w_M(z)=e^{Mz}+e^{−Mz}` and `b=r−σ²/2`; the Gaussian moment formula gives `S_u w_M≤e^{c_Mu}w_M` for `c_M=max(0,Mb+σ²M²/2−r,−Mb+σ²M²/2−r)`. Use this bound, Tonelli and semigroup strong continuity on weighted BUC to construct the mild solution for forcing integrable in time in the weighted BUC norm. Define `𝒫_M` to consist of mild solutions whose log-spot value divided by w_M is bounded and continuous on the closed slab and has zero terminal trace; prove uniqueness there. This semigroup construction is owned here. F27.6 supplies classical regularity only on slabs where the weighted forcing has its required parabolic Hölder regularity.

For a classical representation at a positive cutoff ε, use the class `𝒜_{h,ε}` of locally C²/C¹ solutions continuous to the zero cutoff trace, with integrable stopped forcing, true stopped stochastic integrals, and uniformly integrable terminal samples `e^{−r(τ_n−t)}u(X_{τ_n},τ_n)` converging a.s. to zero. Here `τ_n=(T−ε−1/n)∧inf{s≥t:X_s∉(1/n,n)}` for sufficiently large n. Prove the needed local boundedness/regularity and the true-martingale localization. Apply Vitali L¹ convergence to the UI terminal family, and integrable domination or monotone convergence to the forcing, to pass in stopped Itô. This identifies every member with P_h and proves uniqueness. Finiteness of the forcing expectation alone does not supply terminal UI. Identify P_h with a nonlinear derivative only for data in §3.2's actual local nonlinear family.

For finite convex h with two-ended polynomial growth `|h(x)|≤A(1+x^p+x^{−q})`, give lognormal domination and convex-approximation estimates on each positive-cutoff slab. Control the entire distributional curvature measure; an a.e. bound on h″ misses its singular part. Choose M large enough for the gamma-square forcing and required derivatives, prove membership in `𝒫_M` and the classical representation class, and apply F27.6 only with its Hölder hypotheses proved.

Include ε=0 as the full-maturity stochastic-potential target. Its uniqueness class `𝒜_{h,0}` requires local C²/C¹ regularity strictly before T, integrable stopped forcing, true stopped stochastic integrals, and the same UI/a.s.-zero endpoint condition along `τ_n=(T−1/n)∧inf{s≥t:X_s∉(1/n,n)}`. It does not require a continuous zero terminal trace at every fixed spot. Establish these conditions for each finite-potential subclass claimed, using conditional expectations of the integrable total forcing and Vitali for the endpoint passage. The Markov/Duhamel identity holds for intermediate times strictly below T. A closed-slab `𝒫_M` or zero classical terminal trace is asserted at ε=0 only when its stronger time-integrable weighted forcing and trace hypotheses are proved.

The unsmoothed vanilla call gives a required endpoint test: for `h(x)=(x−K)_+`, prove P_h is finite for every `x>0,t<T` and use §3.2's Gaussian convolution with lower endpoint `τ₀=0` to derive `lim_{t↑T}P_h(K,t)=K/4`, while the limit is zero for each fixed `x≠K`. At `y=0`, the rescaled integral tends `∫₀^(1/√2)dv/(π√(1−v²))=1/4`; at nonzero y its Gaussian factor tends zero. Prove the dominating bounds. The weighted supremum of the gamma-square forcing is of order `1/(T−s)` near the strike and is not time-integrable. Consequently this call belongs to the stochastic endpoint formulation, with zero endpoint a.s. since `P(X_T=K)=0`, rather than the continuous closed-slab class. Prove UI and L¹ convergence from the conditional-expectation representation; pointwise off-strike convergence alone is insufficient. Preserve this full-maturity example and its boundary layer without asserting a nonlinear finite-ρ call family exists through maturity. More generally, analyze singular curvature contributions in each claimed convex subclass rather than assuming a universal terminal forcing rate.

Prove `P_h≥0` by the nonnegative potential. Affine payoffs give equality; strict positivity requires positive forcing on a set of positive time-probability measure. This covers the source's convex first-order idea without asserting nonlinear finite-ρ existence for arbitrary convex h. MI owns convex approximation, the integrability/weighted-class bridge, noncompact comparison and nonlinear identification; F27 supplies the linear analytic estimates.

The headline `noncompact_comparison` uses continuous closed-slab prices, first time and first/second spot differentiability in the interior, and the uniform two-ended growth bound. Its conclusion includes the endpoints by continuity. The explicit-call endpoint headline is `call_correction_expiry` (SP97 Theorem 4.1 and Proposition 2, pp.24–25, strengthened by the stated growth class; the expiry boundary layer is derived from (3.9)).

- The discounted potential is monotone in nonnegative forcing and additive whenever finite; the semigroup has the stated discounted composition law.
- Membership in the weighted mild class gives uniqueness by the semigroup identity; membership in the stochastic class gives uniqueness by stopped Itô and UI endpoint passage.
- For the actual nonlinear family, norm differentiation identifies the potential with its first variation. For arbitrary finite convex payoffs, only the potential assertion is made until those nonlinear hypotheses hold.

**Checks.**

- With σ=1,β=c=0,p=1,λ=4, the barrier operator is exp(4(T−t))(−3x²−x⁻²)<0; λ=2 would give a positive x⁻² coefficient and is not an admissible choice.
- A backward solution u=T−t has operator −1, zero terminal value and is nonnegative; u=t−T has operator 1 and violates the operator hypothesis.
- For r=0 and h=x, gamma and potential are zero; for h=x², baseline gamma is 2 exp(σ²(T−t)), so forcing is strictly positive for x>0.
- At σ=1,r=0,M=1 the two lognormal exponents are 0 and 1, giving the bound exp(u)(exp z+exp(−z)); dropping the negative-power term loses control at zero spot.
- For K=1 the unsmoothed call potential tends 1/4 at spot 1 and zero at spot 2; it therefore has no continuous zero terminal trace at every spot.
- A terminal family n times the indicator of [0,1/n] has a.e. limit zero but integral 1; it violates UI and cannot justify dropping the endpoint term.

*Needs:* §3.2 first-variation equation; PDE F27.2 and F27.6 for classical estimates with proved weighted Hölder data; Tau Ceti lognormal moments; StochasticCalculus §§3.2–3.4 and 5.1; Mathlib UI/L¹ convergence.

### 3.4 From a PDE solution to a complete replication market

This is the price-to-market theorem for the primary smooth-taper model §2.2, whose demand is specified continuously on the full horizon. It applies to a hard-cutoff price slice only if a separate full-horizon demand rule, continuous asset transition, and all listed stochastic hypotheses are supplied; the article's cutoff does not supply them. Prove the converse direction that removes the price/asset circularity. Given a §3.2 price solution and its stated higher regularity, set `g_t(x)=x(1−𝓗(x,t))`. Use the positive clearing margins and endpoint limits to show `g_t:(0,∞)→(0,∞)` is a C² bijection with inverse `χ(·,t)` and verify the inverse regularity jointly in time. For the geometric-income model, define `ψ(y,t)=χ(d_0 y^γ,t)` and derive `X_t=χ(d_0Y_t^γ,t)=ψ(Y_t,t)` by Itô, with `b_X,ν_X` exactly as defined in Scope and `ν_X=σ_fb`; prove nonexplosion and the bounds needed on the entire state-time region. Verify every M0.2 hypothesis on the original P-Brownian natural filtration: bounded percentage volatility and reciprocal, bounded market price of risk, true density, and predictable representation under Q. Then invoke the M0.3 price-admissibility criterion with `p=1`: prove `|C_i(x,t)|+|xC_{i,x}(x,t)|≤A(1+x)`, finite Q-moments of X and the required full-horizon maximal bounds, or supply stronger direct true-square-integrable-martingale estimates. This is in addition to M0.2’s coefficient/density hypotheses, not a consequence of a local PDE solution. Then show `C_i(X_t,t)` is the admissible self-financing value replicating `h_i(X_{T_i})`, with stock holding `C_{i,x}(X_t,t)` and bond holding `(C_i(X_t,t)−X_tC_{i,x}(X_t,t))/β_t`, and invoke M0.2 for uniqueness and no-arbitrage in that class. If any condition is available only up to a stopping time, state and prove a stopped theorem only; do not call it full-horizon sufficiency.

This conditional full-market theorem uses the same clearing inverse and asset coefficients as §1.1; its carrier requirements are distinct from a pointwise price PDE (SP97 §§2.3–2.4, pp.7–10, with FinancialMathematics M0.2–M0.3's full-horizon admissibility hypotheses).

- The inverse clearing process is positive and adapted and its Itô coefficients agree with the feedback equation.
- Stock and bond holdings have the required predictable versions and integrability, and their wealth equals the price before and at settlement.
- Under the true-density and representation hypotheses, the admissible replicating value is unique and the market has no arbitrage in the stated class.

**Checks.**

- At ρ=0,d₀=γ=1, the inverse clearing process is Y itself; volatility is η₁Y, not η₁.
- For C=x, stock holding is 1 and bond holding is 0; for C=Kexp(−r(T−t)), stock holding is 0 and bond holding is Kexp(−rT) when β=exp(rt).
- With two independent risks and stock loading (1,0), claim loading (0,1) has no stock/bond replicating strategy; the one-risk completeness conclusion cannot apply.

*Needs:* §§1.1–1.3, 2.2 and 3.2; FinancialMathematics M0.1–M0.3, including full-horizon maximal moments, true density and original-filtration representation; StochasticCalculus §5.1.

### Examples

The affine solution has zero correction, whereas the call has a nonzero first variation and a K/4 unsmoothed strike boundary layer. The critical threshold and positive-cutoff examples distinguish all three time regimes.

### Dependencies

Layers 1–2; PDE F27.1–F27.6; FinancialMathematics M0.2–M0.4; StochasticCalculus §§3.2–3.4 and 5.1; native Gaussian, lognormal and UI APIs.

## Layer 4: Least-squares implied-volatility fits

### 4.1 Local fitting and the fixed-cutoff limit

At fixed `t<T`, define the objective

`J_t(s)=∫₀∞ |C^ρ(x,t)−C_BS(x,t;s)|² dx`, `s>0`.

For the source fixed-ε call and finite-strike models, strengthen §3.2's local solution theorem to a decay estimate for `R_i=C_i^ρ−C_{BS,i}`, its first variation, and its quadratic remainder. For each fixed ε>0 and finite strike set, choose a smaller common IFT neighborhood and prove that `cosh(3z) e^{−z}R_i(e^z,t)` and the corresponding normalized first variation and remainder have bounded parabolic Hölder norms, uniformly for `t∈[0,T−ε]`, with bounds O(ρ), O(1), and O(ρ²) respectively. Multiplication by `1/cosh(3z)` is continuous on each required parabolic Hölder space: its spatial derivatives through the required order are bounded and Hölder, and it is independent of time. Prove the resulting continuous inclusion from the weighted residual space into the baseline unweighted space, with an explicit norm constant; `cosh(3z)≥1` gives the zeroth-order bound. Shrink the weighted IFT radius so its solution lies in the baseline §3.2 uniqueness neighborhood; local uniqueness then identifies the weighted and baseline solutions on their common slab. Run the IFT on this decaying-residual space: the zero-feedback derivative is the scalar F27 heat operator conjugated by the positive weight `1/cosh(3z)`, whose logarithmic derivatives are bounded; prove the Gaussian baseline forcing lies in this space, and the nonlinear residual map preserves it. Thus `|R_i|≤C|ρ|min(x^4,x^{−2})`, with analogous first-variation and remainder bounds up to constant factors. Extend R_i by zero over the source's Black–Scholes cutoff interval. These estimates supply the source far-field limit and L²-in-spot/time dominators; boundedness in the unweighted normalized space alone does not. Gaussian vega and its first two volatility derivatives, uniformly for volatility in a compact interval in (0,∞), supply the remaining dominators in the three objectives below. Prove the corresponding bounds rather than assume their integrability from the baseline IFT.

Require the price difference and vega to be in the named L² space, with explicit dominating functions locally uniform in ρ and s for both the integrand and its first two s-derivatives. Prove differentiation under the integral by dominated convergence. At ρ=0, `J_t'(σ)=0` and `J_t''(σ)=2∫_0^∞𝒱(x,t;σ)^2 dx>0`; the finite-dimensional implicit-function theorem therefore supplies a unique local critical point, which is a strict local minimizer. Use it with Layer 3’s remainder estimate to prove

`σ*(t)=σ+ρ γ*(t)+O(ρ²)`, `γ*(t)=∫ C^1 𝒱 dx / ∫ 𝒱² dx`.

For fixed x and time-integrated objective, state analogous L²-in-time dominating bounds and treat terminal degeneration of vega. The source (3.17) fits each claim separately with `J_i(σ̂)=∫₀ᵀ∫₀∞|C_i^ρ(x,t)−C_BS(x,t;σ̂,K_i)|² dx dt`; derive its quotient `γ_i*=(∫∫C̄ᵢ𝒱_i)/(∫∫𝒱_i²)` and expansion `σ̂_i*=σ+(ρ/n)γ_i*+O(ρ²)`. Make this the multi-claim fitting target. Any weighted aggregate loss is a separate explicitly defined functional, not a substitute for the source target.

For convex payoffs, nonnegative correction and vega imply `γ*≥0` under the integrability/nondegeneracy conditions. Equality is possible for affine payoffs or vanishing forcing. Do not infer strict uplift in those cases.

For the single-call source model fix `0<ε<T` and put `t_ε=T−ε`,
`Γ_ε(x)=C_{BS,xx}(x,t_ε;σ)`, `𝒱_ε(x)=∂_σC_BS(x,t_ε;σ)`.
Prove the precise one-sided cutoff limit

`lim_(t↑t_ε) γ*(t)/(t_ε−t) = [∫₀∞ σ²x³Γ_ε(x)²𝒱_ε(x) dx]/[∫₀∞ 𝒱_ε(x)² dx] ∈ (0,∞)`.

Derive it from `C¹(·,t)/(t_ε−t)→σ²x³Γ_ε²` in the L²-in-spot
space, using the zero terminal trace, the first-variation equation and Layer 4’s
weighted estimates; prove L² convergence of vega and positivity/finiteness of
both displayed integrals. Thus the fixed-ε correction vanishes linearly at the
cutoff. The asymptotic after SP97 (3.12), p.21, `γ*(t)~D₁(T−ε−t)^{-1/2}` is not this
fixed-ε limit. Any joint `ρ→0`, `ε→0` or remaining-maturity asymptotic must
state its two-parameter regime and derive the needed bounds from §2.3/§3.2;
a fixed-cutoff limit proves no uniform statement near unsmoothed expiry.

Define `callFitObjective` by the squared spot-integrated distance to `TauCeti.BlackScholes.callPrice`. `local_call_fit` states the unique nearby strict minimizer, its C² parameter dependence, quadratic Taylor remainder and derivative at zero for a joint C³ feedback family, equal to the baseline at zero, whose first two parameter derivatives of the residual are uniformly bounded by A min(x⁴,x⁻²) on a parameter neighborhood. Its fixed time lies strictly inside the cutoff slab. The weighted solution construction above supplies those bounds; the full norm remainder estimate gives the O(ρ²) fit expansion. `leastSquaresFirstVariation` is the displayed quotient, and `callFitVariation` specializes it to `callCorrection` and `callVega`. `call_fit_cutoff_limit` states the positive fixed-ε slope (SP97 (3.10)–(3.12), pp.20–21; cutoff limit derived from its forcing and zero trace).

- The decay weight makes residuals and parameter derivatives square integrable, uniformly on the specified neighborhood; objective derivatives follow by dominated convergence.
- The Hessian at the baseline is strictly positive for K,σ,τ>0, giving a local minimizer, not an unrestricted global minimization theorem.
- The quotient is invariant under a common nonzero scaling of correction and vega; it is nonnegative for nonnegative integrable inputs and a positive denominator.
- The cutoff slope is finite and positive, and the one-sided limit uses τ↓ε, equivalently t↑T−ε. Joint limits require separate uniform estimates.

**Checks.**

- For correction=vega=exp(−x), numerator and denominator are each 1/2 and the quotient is 1; zero correction gives zero. Zero vega gives totalized 0/0=0 and is excluded by the fitting hypotheses.
- At zero feedback the objective at σ is 0 and its Hessian is 2∫vega²>0. For affine payoffs vega=0 and this strict-minimum argument does not apply.
- The squared dominator min(x⁴,x⁻²) has integral 1/9+1/3=4/9; merely O(x) growth would give an infinite L² tail.
- With K=σ=ε=1,r=0, the slope numerator is 1/(2π√3), denominator is exp(3/4)/(2√π), and their ratio is exp(−3/4)/√(3π)=.1538663228. The fitted correction tends zero linearly rather than diverging.
- For the weighted residual, cosh(3z)≥1 and 1/cosh(3z)≤1; at z=0 both are 1, and x/cosh(3log x) behaves as 2x⁴ at zero and 2x⁻² at infinity.

*Needs:* §3.2 nonlinear solution and quadratic remainder; §3.3 identification and positivity; PDE F27.6 for the residual weight; Mathlib IFT and differentiation under dominated integrals; FinancialMathematics M0.4 vega.

### Examples

The unit-parameter cutoff slope is .1538663228, while affine payoffs have zero vega and do not satisfy the nondegenerate fit theorem.

### Dependencies

Layer 3 weighted first variations; PDE F27.6; FinancialMathematics M0.4; Mathlib IFT, L² integrals and dominated convergence.

## Layer 5: Coordinate identities and feedback systems

### 5.1 Log-price identities and normal ellipticity

Set vᵢ(z,t)=Cᵢ(exp z,t). Then Cᵢ,ₓ=exp(−z)vᵢ,𝓏 and Cᵢ,ₓₓ=exp(−2z)(vᵢ,𝓏𝓏−vᵢ,𝓏). Define A as the squared ratio with numerator 1−Σqᵢexp(−z)vᵢ,𝓏 and denominator 1−Σqᵢexp(−z)vᵢ,𝓏𝓏. Derive vᵢ,ₜ+(σ²/2)A(vᵢ,𝓏𝓏−vᵢ,𝓏)+r(vᵢ,𝓏−vᵢ)=0. The drift coefficient is r−σ²A/2 (SP97 (2.27), p.13, and (5.1)–(5.2), pp.26–27; coordinate adapter).

Freeze deltas and put c=1−𝓗, Γ=(Cᵢ,ₓₓ), d=c−xq·Γ and A=c²/d². For Γ↦AΓ, prove J=A I+2xc²Γqᵀ/d³. Its eigenvalues are A on the kernel of qᵀ and c²(c+xq·Γ)/d³ in the remaining direction, with algebraic multiplicity understood when the eigenvalues coincide. On a smooth slab with uniform positive margins on c,d,c+xq·Γ and bounded coefficients, prove a uniform sector-resolvent estimate from the rank-one inverse, and the model-specific parabolic system Hölder inverse estimates. Precisely, for a fixed finite family, σ>0, a nondegenerate finite slab and 0<α<1, assume J and the lower-order matrix coefficients B,D have bounded parabolic α-Hölder norms and the stated uniform positive margins; the backward operator vₜ+(σ²/2)Jv𝓏𝓏+Bv𝓏+Dv together with its terminal trace is an isomorphism from the finite product of bounded order-(2+α) parabolic spaces to the finite product of order-α forcing and order-(2+α) spatial terminal spaces, with inverse norm bounded in terms of these margins, norms, dimension and horizon. These are analytic system estimates; positive rank-one entries do not imply componentwise comparison. Derive continuous dependence in the normalized price norm under the local solution and margin hypotheses of §3.2. Convexity preservation requires its own proof and is not inferred from normal ellipticity (derived by differentiating the feedback coefficient; inputs: §3.2 and PDE F27.2–F27.5).

- The coordinate map is invertible by x=exp z; transport the terminal and growth conditions in both directions.
- The rank-one formula retains every cross term and its resolvent bound depends on all three margins and the coefficient bounds.
- The scalar eigenvalue agrees with the scalar nonlinear derivative; the empty family carries no equations.

**Checks.**

- For C=x², v=exp(2z), the formulas give Cₓ=2x and Cₓₓ=2; replacing v𝓏𝓏−v𝓏 by v𝓏𝓏 gives the wrong value 4.
- For c=x=1, q=(1/10,1/10), Γ=(1,1), d=4/5, A=25/16 and the second eigenvalue is 75/32; treating the system as diagonal misses it.
- For Γ=0, J=A I; for one claim, the formula is c²(c+xqΓ)/d³. Positive d alone does not imply c+xqΓ>0: c=1,xqΓ=−2 gives d=3 and a negative scalar eigenvalue −1/27.

*Needs:* §1.2 feedback margins, §2.1 aggregate demand, §3.2 local solution; PDE §§6.5–6.8 (F27.2–F27.5) for scalar inverses.

### 5.2 Residual cash coordinates and weight normalization

For common maturity set Bᵢ(t)=Kᵢexp(−r(T−t)) and Pᵢ=Cᵢ−x+Bᵢ. Derive Cᵢ,ₓ=Pᵢ,ₓ+1, Cᵢ,ₓₓ=Pᵢ,ₓₓ and Cᵢ,ₜ=Pᵢ,ₜ−rBᵢ. For arbitrary fixed weights qᵢ the transformed numerator and denominator are 1−Σqᵢ−ΣqᵢPᵢ,ₓ and 1−Σqᵢ−Σqᵢ(Pᵢ,ₓ+xPᵢ,ₓₓ). Prove each transformed PDE with the same common coefficient and r(xPᵢ,ₓ−Pᵢ), its cutoff trace, Pᵢ(0,t)=Bᵢ(t), and its zero far-field limit for call data (SP97 (5.1)–(5.4), pp.26–30, with total-weight correction to (5.4)).

- Sum the transformed equations for constant weights; time-varying weights introduce their differentiated terms.
- For qᵢ=ρ/n and n>0 the baseline is 1−ρ; for qᵢ=ρ it is 1−nρ.
- This coordinate change preserves residual equations, not the nonlinear call-to-put pricing operator.

**Checks.**

- With r=0,K=1,C=x, P=1 and both residuals vanish: the affine cash shift contributes zero.
- With n=2,ρ=1/10 and qᵢ=ρ/n, the baseline is 9/10; the alternative per-claim weights give 4/5, while 1−ρ/n is 19/20 and agrees with neither.
- With an empty family the numerator and denominator are both 1; no division by its cardinality is defined.

*Needs:* §1.2 pricing equation; §2.1 finite sums and constant-weight aggregation.

### 5.3 Exact positive asset identity

In the static linear-demand single-claim case let gₜ(x)=x(1−ρCₓ(x,t)). Under the global clearing conditions of §1.1, prove on the entire admitted horizon

    X_t = inverse(g_t)(Z_t),
    Z_t = X_0*(1-rho*C_x(X_0,0))*exp(sigma*(mu_1/eta_1-eta_1/2)*t + sigma*W_t).

Here σ=γη₁, η₁>0, and X₀(1−ρCₓ(X₀,0))=d₀Y₀^γ>0. This identifies the initial income and the actual positive path from geometric income; prove the identity by the power of the geometric-income solution, with the inverse regularity and stochastic integrability hypotheses from §§1.1 and 3.4. The corresponding log drift of X is bₓ/X−νₓ²/(2X²) and its log diffusion is νₓ/X (SP97 §5.1, pp.27–28, derived directly from §2.3).

- The inverse has domain (0,∞) and range (0,∞); every realized Z lies in that domain.
- Recover the initial value at t=0 and the no-feedback geometric asset at ρ=0.
- Relate the Itô coefficients of the inverse to §1.1 and require Cₓₓₓ and Cₓₜ when differentiating the price-defined clearing map.

**Checks.**

- With γ=η₁=σ=1 and μ₁=1/2, Zₜ=Z₀exp(Wₜ); its log drift is zero, not 1/2.
- With C=ax, gₜ(x)=(1−ρa)x, so the inverse is z/(1−ρa); at ρa=1 it has no positive-domain inverse.
- For C=x³, Cₓₓₓ=6; a second-order price norm by itself does not provide the third derivative used in the drift bounds.

*Needs:* §1.1 clearing inverse, §3.2 higher regularity, §3.4 full-horizon hypotheses; FinancialMathematics M0.1 and StochasticCalculus §9.4 geometric income.

### Examples

The two-claim eigenvalues and the two weight normalizations above distinguish the scalar and coupled models. The pathwise exponential identity is a mathematical identity, independent of any sampling method.

### Dependencies

Layers 1–3 supply the clearing and solution contracts; FinancialMathematics M0.1 and StochasticCalculus §§3.2–3.4, 5.1, 9.4 supply the stochastic inputs. No consumer supplies an input back to these layers.

## Downstream consumers

Feedback pricing models consume the local solution, margin, first-variation and fitting theorems. Multi-asset or partial-observation applications must supply their state, filtration, traded risk span and observable descent; the one-stock theorem implies no multi-risk completeness. FinancialMathematics and StochasticCalculus supply this roadmap in one direction only.

## Scope and ownership

This roadmap owns feedback clearing, the asset and pricing adapters, model-specific noncompact comparison, gamma-square potentials, finite-claim perturbation and volatility fitting. [FinancialMathematics](../README.md) M0.1–M0.4 owns trading, admissibility, replication and baseline Black–Scholes theory; its scope stops before endogenous feedback. [PDE](../../PDE/README.md) §§6.4–6.9 (F27.1–F27.6) owns generic parabolic Hölder spaces, whole-space heat inversion, Schauder estimates and spatial-weight transport. The finite-product nonlinear map and feedback rank-one system estimates here are model-specific extensions of those scalar contracts. [StochasticCalculus](../../StochasticCalculus/README.md) §§3.2–3.4, 5.1, 9.4 owns Itô integration and linear SDEs. [StandardDistributions](../../StandardDistributions/README.md), Layers 2–3 owns the Gaussian and lognormal analytic theory.

The implemented Gaussian CDF and error-function APIs in Tau Ceti supply normalization, symmetry, derivatives and tails; its lognormal law supplies the exponential Gaussian pushforward and moments. The discounted time-indexed pricing semigroup and its forcing/weight adapters belong here. The baseline call price is Tau Ceti's; the derivative notation and the gamma and vega closed forms in Suggested.lean are simple specializations for stating feedback headlines, not a second Black–Scholes development. Computational search, grid solvers, random simulation and reproduction outputs are outside scope.

## Exact supplier contracts

**From Mathlib.** Use `ContDiffAt.implicitFunction` and `ContDiffAt.contDiffAt_implicitFunction` in Mathlib/Analysis/Calculus/ImplicitContDiff.lean for a nonzero smoothness order and invertible price partial derivative. `HasStrictFDerivAt.implicitFunctionOfProdDomain` in Mathlib/Analysis/Calculus/ImplicitFunction/ProdDomain.lean supplies the local derivative formula. Neither supplies endpoint crossing. Use `ProbabilityTheory.cdf`, `ProbabilityTheory.gaussianReal` and `ProbabilityTheory.gaussianPDFReal` in Mathlib/Probability/CDF.lean and Mathlib/Probability/Distributions/Gaussian/Real.lean with variance one. The variance-zero measure is a Dirac law and its density formula is zero, so none of the density identities here uses zero variance. Use `MeasureTheory.UniformIntegrable` and `MeasureTheory.tendsto_Lp_finite_of_tendsto_ae` in Mathlib/MeasureTheory/Function/UniformIntegrable.lean for finite-measure, measurable, uniformly integrable families and a.e. convergence; use p=1 for the stopped endpoint passage. Use `MeasureTheory.UniformIntegrable.aestronglyMeasurable` for the measurability input and `MeasureTheory.UniformIntegrable.unifIntegrable` for the small-set condition; the bare small-set predicate alone omits the uniform finite Lp bound. `MeasureTheory.eLpNorm_one_eq_lintegral_enorm` and `MeasureTheory.integral_norm_eq_lintegral_enorm` identify the L¹ norm with the norm integral under their measurability hypotheses.

**From Tau Ceti.** Consume `TauCeti.Probability.integral_Iic_gaussianPDFReal`, `TauCeti.Probability.cdf_gaussianReal_eq` and `TauCeti.Probability.cdf_gaussianReal_zero_one` in TauCeti/Probability/Distributions/Gaussian/Cdf.lean, with nonzero variance for the general formulas. Consume `TauCeti.Real.erf_neg`, `TauCeti.Real.hasDerivAt_erf`, `TauCeti.Real.tendsto_erf_atTop` and `TauCeti.Real.tendsto_erf_atBot` in TauCeti/Analysis/SpecialFunctions/Erf/Basic.lean. Consume `TauCeti.Probability.logNormalMeasure`, `TauCeti.Probability.logNormalMeasure_zero_var` and `TauCeti.Probability.integral_pow_logNormalMeasure` in TauCeti/Probability/Distributions/LogNormal/Basic.lean. Its definition is the exp pushforward of the Gaussian measure, not a time-indexed discounted semigroup or an SDE solution. Consume `TauCeti.BlackScholes.dPlus` and `TauCeti.BlackScholes.callPrice` in TauCeti/Probability/Finance/BlackScholes/Basic.lean, the constant-coefficient call formula `sΦ(d₊)−Ke^{−rτ}Φ(d₊−σ√τ)` in spot-first arguments `(s,r,σ,K,τ)`; Suggested.lean imports that module and states the baseline fit with them. `TauCeti.BlackScholes.hasDerivAt_deriv_callPrice_spot` and `TauCeti.BlackScholes.hasDerivAt_callPrice_volatility` in TauCeti/Probability/Finance/BlackScholes/Greeks.lean identify the gamma and vega closed forms used here, for `s,K,τ>0` and `σ≠0`. The other Tau Ceti results above are proof inputs.

**From TauCetiRoadmap.FinancialMathematics.** [M0.1](../README.md#m01-assets-and-trading) supplies positive asset solutions and self-financing trading; M0.2 supplies true equivalent densities and representation in the original Brownian filtration; M0.3 supplies the price/admissibility criterion and its linear-growth/maximal-moment hypotheses; M0.4 supplies baseline calls, puts, gamma and vega. Every feedback coefficient bound and full-horizon hypothesis must be verified here before applying those contracts.

**From TauCetiRoadmap.PDE.** [§§6.4–6.9 (F27.1–F27.6)](../../PDE/README.md) supplies the complete bounded parabolic Hölder spaces and traces, constant-coefficient heat isomorphism, variable-coefficient backward isomorphism, BUC trace attainment, every finite derivative order and positive spatial-weight conjugation. Invoke F27.6 only after proving bounded Hölder logarithmic derivatives of the chosen weight; every higher-order radius may depend on that order. Generic scalar estimates do not assert a comparison theorem for cross diffusion.

**From TauCetiRoadmap.StochasticCalculus.** [§§3.2–3.4, 5.1 and 9.4](../../StochasticCalculus/README.md) supply progressively integrable stochastic integrals with localization, Itô with its spatial Hessian, and the positive geometric-income solution. The full-market adapter consumes FinancialMathematics M0.2's density/representation contract; it does not infer it from a Brownian marginal law.

**From TauCetiRoadmap.StandardDistributions.** [Layers 2–3](../../StandardDistributions/README.md) specify the Gaussian/error-function and lognormal contracts beyond the implemented declarations above. No feedback clearing, potential or fitting construction is imported from them.

## References

- **SP97 / sircar-papanicolaou.** K. Ronnie Sircar and George Papanicolaou, *General Black–Scholes models accounting for increased market volatility from hedging strategies*, June 1996, revised April 1997, [author preprint](https://math.stanford.edu/~papanico/pubftp/feedback.pdf), 35 pages. All page numbers here refer to this version. Clearing: §2.3, (2.7)–(2.11), pp.7–8; profile: Proposition 1, p.11; feedback: (2.23)–(2.24), p.12; multiple claims: (2.27)–(2.28), p.13; smoothing: §2.7.1–§2.7.2, pp.14–16; perturbation: (3.1)–(3.9), pp.17–18; fitting: (3.10)–(3.12), pp.20–21 and (3.17), p.23; comparison and convexity: Theorem 4.1 and Proposition 2, pp.24–25; coordinate changes: (5.1)–(5.4), pp.26–30; expiry demand: §5.2.2, pp.32–33.

The simple-root, spatial-Hessian, observable-state closure, nonlinear Hölder IFT, uniform growth/UI and weighted fitting estimates are the mathematical strengthenings specified here, using the exact supplier contracts. They are not attributed as proved theorems of SP97. In particular its critical-equality prescription is singular, its call-basket zero-spot trace must be zero, and differentiation of that payoff gives a plus sign in the terminal delta-plus-gamma margin. Its mixed-kernel exterior factor and fixed-cutoff negative-half-power fit asymptotic disagree with the forcing and cutoff calculations of §§2.3 and 4.1. The weights in (5.4) must use their total mass as in §5.2. No pagination or edition of unidentified lecture notes is used as a locator.
