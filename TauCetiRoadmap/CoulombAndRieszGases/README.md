# Roadmap: Coulomb and Riesz gases

**Summary.** Build the probabilistic and analytic theory of Coulomb and Riesz gases in `ℝ^d` at
leading order: equilibrium problems of potential theory, obstacle problems, large deviations, and
functional inequalities in dimension one. The models come from statistical mechanics.
`N` points `x₁, …, x_N` in `ℝ^d` interact through the kernel `g(x) = |x|^{−s}/s`
(`g(x) = −log|x|` when `s = 0`), with `−1 ≤ s < d` for the
gas, and are confined by an external potential `V`: the energy is
`H_N(X_N) = ½∑_{i≠j} g(x_i − x_j) + N∑_i V(x_i)`, and the Gibbs measure at inverse temperature `β`
is `dP_{N,β} = Z_{N,β}⁻¹ exp(−βN^{−s/d}H_N(X_N)) dX_N`. The Coulomb case is `s = d − 2`; the
one-dimensional log gas (the β-ensembles of random matrix theory) is `d = 1`, `s = 0`, and the
two-dimensional one-component plasma (the β-Ginibre gas) is `d = 2`, `s = 0`. The headline theorems
are: existence, uniqueness and the Frostman (Euler–Lagrange) characterization, necessary and
sufficient, of the **equilibrium measure** `μ_V` minimizing `E(μ) = ½∬ g(x − y) dμ dμ + ∫ V dμ` with
an external field `V` in the whole range `−2 < s < d` of conditional positive definiteness, in every
dimension, after Borodachov, Hardin and Saff, with the upgrade of the Frostman inequalities from
quasi-everywhere to everywhere, the minimality over all probability measures, weakly confining
fields, convexity and the energy gap `½∬ g d(ν − μ_V)^{⊗2} ≤ E(ν) − E(μ_V)`; symmetries and tools
for radial fields (rotation invariance and scaling of equilibria, the disintegration of radial
measures, the potentials and energies of the uniform measures on spheres and balls, the equilibria
of balls, spheres and segments, radial Coulomb equilibria of bounded or unbounded support, Newton's
theorem, the polyharmonic case `s = d − 2n`, and the bound `μ_V ≤ |S^{d−1}|⁻¹(ΔV)₊` in the Coulomb
case); the **thermal equilibrium measure** `μ_θ` minimizing the thermal energy `E_θ` (formally
`E + θ⁻¹∫ μ log μ`); the **electric formulation** of the Coulomb and Riesz energies
(Caffarelli–Silvestre extension, fractional Laplacian, Fourier form); the **obstacle problem**
solved by the potential of `μ_V`, with the coincidence set, the optimal `C^{1,1}` regularity and
the identification `μ_V = |S^{d−1}|⁻¹ΔV1_ω` in the Coulomb case, and the fractional obstacle problem
in the Riesz case; the **thermal
approximation** `μ_θ → μ_V` with its boundary layer of width `θ^{−1/2}` and its expansion in powers
of `θ⁻¹` (Armstrong and Serfaty); the **Γ-convergence** of `N⁻²H_N` to `E`, so that empirical
measures of minimizers converge to `μ_V`; the **large deviation principle** for the empirical
measure at speed `βN^{2−s/d}`, with rate `E − min E` when `θ = βN^{1−s/d} → ∞` and `E_θ − min E_θ`
when `θ` is fixed, with the corresponding limits of `log Z_{N,β}`, the law of large numbers,
exchangeability and the propagation of chaos; and the **exact laws** of the linear statistics
`∑V(x_i)` and `∑x_i` for homogeneous potentials, with the Gaussian factorization of the centre of
mass; and the **Poincaré and logarithmic Sobolev inequalities** of the ordered one-dimensional gases
with convex confinement, with their optimality for quadratic confinement and the resulting
concentration of measure.

The roadmap is the probabilistic companion of RieszPotentialTheory, which owns the macroscopic
potential theory of the Riesz kernels with `s > 0`; it owns the remaining kernels of the family,
including the logarithmic kernel in every dimension, and consumes Tau Ceti's Γ-convergence, large
deviation principles and finite de Finetti theorem, CapacityAndFinePotentialTheory's superharmonic
functions, and PDE's elliptic regularity for the obstacle problem. It contains the one-dimensional
log gas of random matrix theory as the case `d = 1`, `s = 0`.

**Layers.** Layer 1 sets up the kernel family and the macroscopic problems: the equilibrium measure,
the thermal equilibrium measure, the electric formulation, radial fields, the obstacle problem and
the thermal approximation of the equilibrium measure. Layer 2 proves the leading-order results:
Γ-convergence of the energy, the large deviation principle and its consequences, the exact laws of
special linear statistics, and the functional inequalities of the one-dimensional gases.

## Conventions

- **Dimension and exponent.** `d ≥ 1` and `E = EuclideanSpace ℝ (Fin d)` with Lebesgue measure.
  Layer 1 works in the range `−2 < s < d` (`IsRieszExponent`), where the kernel is locally
  integrable and conditionally strictly positive definite ([BHS, Theorems 4.4.5 and 4.4.8], pp. 154
  and 158); the thermal problem (§1.3) and the leading order of the gas (Layer 2) work in
  `−1 ≤ s < d` (`IsLeadingExponent`), where `κ_s = 1`, wider than Serfaty's range `d − 2 ≤ s < d`
  ([S, (1.1.3)], p. 7): the routes of §1.3 and Layer 2 use only §§1.1–1.3 and never `s ≥ d − 2`. The
  hypersingular case `s ≥ d` and the case `s ≤ −2` are excluded. The **Coulomb case** is
  `s = d − 2`, `d ≥ 1` (`IsCoulombExponent`): `g(x) = |x|^{2−d}/(d − 2)` for `d ≥ 3`, `−log|x|` for
  `d = 2` and `−|x|` for `d = 1`.
- **Kernel.** `g(x) = |x|^{−s}/s` for `s ≠ 0` and `g(x) = −log|x|` for `s = 0` ([S, (1.1.2)], p. 7),
  with `g(0) = +∞` when `s ≥ 0` and `g(0) = 0` when `s < 0` (`gasKernel s`). [BHS] uses instead
  `K_s = sign(s)|x|^{−s} = |s|g` for `s ≠ 0` (and `−log|x|` for `s = 0`). For `s > 0`,
  `g = s⁻¹|x|^{α−d}` with `α = d − s`: RieszPotentialTheory's bare kernel of order `α`, so that
  `h^μ = g ∗ μ = s⁻¹U^μ_α`. In the Coulomb case `−Δg = |S^{d−1}|δ₀` for every `d ≥ 1` (`|S⁰| = 2`,
  `|S¹| = 2π`), the constant `c_d` of [S, (1.1.10)–(1.1.11)].
- **Extension and fractional Laplacian.** For `d − 2 < s < d` set `k = 1` and `γ = s + 1 − d`, so
  that `−1 < γ < 1`; in the Coulomb case set `k = 0` and `γ = 0` ([S, (2.2.3)–(2.2.4)], pp. 39–40).
  The extension constant is `c_{d,s} = 2π^{d/2}Γ((s + 2 − d)/2)/Γ(s/2 + 1)`, the flux of `|y|^γ∇g`
  through the unit sphere of `ℝ^{d+1}` (`c_{1,0} = 2π`, `c_{2,1} = 4π`), and `c_{d,d−2} =
  |S^{d−1}|`. The Fourier transform is Mathlib's, `𝓕f(ξ) = ∫ e^{−2πi⟨x,ξ⟩} f(x) dx`; then `𝓕g =
  C_{d,s}|ξ|^{s−d}` with `C_{d,s} = π^{s−d/2}Γ((d − s)/2)/(sΓ(s/2))`, continued at `s = 0` by
  `Γ(d/2)/(2π^{d/2})`, and the fractional Laplacian `(−Δ)^σ`, the Fourier multiplier `|2πξ|^{2σ}`,
  satisfies `(−Δ)^{(d−s)/2}g = κ_{d,s}δ₀` with `κ_{d,s} = (2π)^{d−s}C_{d,s} = 2^{d−s}π^{d/2}Γ((d −
  s)/2)/(sΓ(s/2))` (`κ_{1,0} = π`, `κ_{2,0} = 2π`, `κ_{d,d−2} = |S^{d−1}|`). The two constants
  differ outside the Coulomb case: `c_{1,0} = 2π` but `κ_{1,0} = π`. [S] writes `c_{d,s}` for both,
  and the first line of its (1.1.13), for `s > max(0, d − 2)`, is `sκ_{d,s}`, the constant of the
  kernel `|x|^{−s}` rather than of `g`.
- **Energies.** `H_N(X_N) = ½∑_{i≠j} g(x_i − x_j) + N∑_i V(x_i)` for `X_N ∈ (ℝ^d)^N`
  (`gasHamiltonian`), and `E(μ) = ½∬ g(x − y) dμ(x) dμ(y) + ∫ V dμ` on probability measures
  (`gasEnergy`), defined as the integral of the symmetrized kernel `½g(x − y) + ½V(x) + ½V(y)` by
  truncation from below (the infimum over levels `a` of the integrals of the kernel truncated below
  at `a`), on the class `P_s(ℝ^d)` of probability measures with `∫_{|x|>1} |g| dμ < ∞` (all of
  `P(ℝ^d)` when `s > 0`), on which it lies in `(−∞, +∞]` when `V` is bounded below ([S, Remark
  2.3]). The energy of [BHS] is `∬ (K_s(x − y) + V′(x) + V′(y)) dμ dμ`; for `s ≠ 0` it equals
  `2|s|E_V(μ)` with `V = V′/|s|`, so their field `V′` is `|s|V`, their equilibrium measure is `μ_V`
  and their Frostman constant is `|s|c`; for `s = 0` it is `2E_V` with `V = V′`.
- **Hypotheses on `V`** ([S], pp. 31, 33, 49, 50). In §§1.1–1.2 and 1.4–1.5 the field is
  `V : ℝ^d → (−∞, +∞]` (for instance `0` on a closed ball and `+∞` outside); in §1.3, §§1.6–1.7 and
  Layer 2 it is real-valued. (A1) `V` is lower semicontinuous and bounded below; (A2)
  `κ_s g(x) + V(x) → +∞` as `|x| → ∞`, where `κ_s = 1` for `s ≥ −1` and `κ_s = 2^{−s−1}` for
  `−2 < s < −1` (for `s ≥ −1` this is Serfaty's (A2); the factor comes from
  `|x − y|^p ≤ κ(|x|^p + |y|^p)`, `p = −s`, and makes the kernel `g(x − y) + V(x) + V(y)` bounded
  below and coercive); (A3) `{V < ∞}` has positive capacity (for `s < 0`: is nonempty); (A4)
  `∫ exp(−θ(V + g₋)) dx < ∞`; (A5) for some `ε > 0`, `∫ exp(ε|g₋| − θ(V + g₋)) dx < ∞`, where
  `g₋ = min(g, 0)`. (A5) implies (A4).
- **Equilibrium measure.** `μ_V` minimizes `E` over `P_s(ℝ^d)`; under (A1)–(A3), where the
  symmetrized kernel is bounded below and `E` is defined on all of `P(ℝ^d)`, it is also the unique
  minimizer over `P(ℝ^d)` (§1.2); `h^{μ_V} = g ∗ μ_V`; the constant of the Frostman conditions is
  `c = 2E(μ_V) − ∫V dμ_V` ([S, (2.1.11)]); the effective potential is `ζ = h^{μ_V} + V − c`,
  `Σ = supp μ_V`, and the coincidence set is `ω = {ζ = 0}` ([S, Definition 2.8 and Proposition
  2.15]). A set is **polar** (`IsGasPolar`) if no probability measure carried by one of its compact
  subsets has finite interaction `∬ g dν dν`; "quasi-everywhere" (q.e.) means outside a polar set.
  For `s < 0` only the empty set is polar. For `s > 0` polar sets are the sets of inner capacity
  zero of RieszPotentialTheory.
- **Temperature.** `θ = βN^{1−s/d}` ([S, (3.2.4)], p. 64). The thermal energy (`thermalEnergy`) is
  defined by the Kullback–Leibler form [S, (2.5.3)]:
  `E_θ(μ) = ½∬(g(x − y) − g₋(x) − g₋(y)) dμ dμ + θ⁻¹KL(μ‖ρ) − θ⁻¹ log ū`, with
  `ρ = ū⁻¹exp(−θ(V + g₋))`; it is `+∞` unless `μ` has a density. It equals
  `E(μ) + θ⁻¹∫ μ log μ` when `∫V dμ`, `∫|g₋| dμ` and `∫ μ log μ` are finite; in general that split
  form can read `+∞ − ∞` ([S, Remark 2.17], p. 50; Check in §1.3). `μ_θ` is its minimizer.
- **Gibbs measure.** `P_{N,β}` on `(ℝ^d)^N` with density `Z_{N,β}⁻¹ exp(−βN^{−s/d}H_N)` with respect
  to Lebesgue measure ([S, (1.1.5)–(1.1.6)]) (`gasMeasure`). The **empirical measure** is
  `μ̂_N = N⁻¹∑δ_{x_i}`, and `i_N(X_N) = μ̂_N` ([S, (3.1.1)]); `P(ℝ^d)` carries the topology of weak
  convergence, Mathlib's `MeasureTheory.ProbabilityMeasure`, which is metrizable.
- **Random-matrix normalization.** RandomMatrices §9.2 and Tau Ceti's `betaGasWeight n β V` use the
  density `exp(−(βn/2)∑V(x_i)) ∏_{i<j}|x_i − x_j|^β` on `ℝⁿ`, which is `exp(−β H_n)` for `d = 1`,
  `s = 0` and the potential `V/2`: **Serfaty's `(β, V)` is RandomMatrices' `(β, 2V)`**, and its
  energy `E_V = ∫V − ∬log|x − y|` is `2E` with potential `V/2`. Here `Nθ = βN²`;
  RandomMatrices §9.3 uses speed `n²` and carries the factor `β` in its rate (Check in §2.2).
- **Large deviations** are Tau Ceti's `TauCeti.Probability.HasLDP l ε μ I` with **inverse** speed
  `ε N = (Nθ)⁻¹` and rate `I : P(ℝ^d) → ℝ≥0∞`; for `l = atTop` it is LargeDeviations'
  `LargeDeviationPrinciple μ a I` with `a = ε⁻¹`, and the lemmas of LargeDeviations §1.2 are used in
  that reading. Γ-convergence is Tau Ceti's `TauCeti.TendstoGamma`.
- **Norms on `ℝⁿ`.** Functional inequalities and Lipschitz constants are read on
  `EuclideanSpace ℝ (Fin n)`, through `WithLp.toLp 2` (Mathlib `PiLp.volume_preserving_toLp`): on
  `Fin n → ℝ`, whose norm is the sup norm, Tau Ceti's `PoincareInequality`, `LogSobolevInequality`
  and `LipschitzWith` would read the dual `ℓ¹` norm of the gradient and `ℓ^∞` Lipschitz constants,
  which is a different statement.
- **Locators.** `[S]` is Serfaty's lecture notes, arXiv:2407.21194v1 (2024), with its theorem
  numbers and the printed pages of that arXiv version, the main source of §§1.2–1.4, 1.6–1.7 and
  2.1–2.2; `[SZ]` is Serfaty's Zurich lectures (2015); `[BHS]` is Borodachov, Hardin and
  Saff, *Discrete energy on rectifiable sets* (2019); the other keys are those of the References,
  with the numbering of their arXiv versions; `[L]` is Landkof's *Foundations of Modern Potential
  Theory*, as in RieszPotentialTheory.
- **Namespace.** Implementations live in the `TauCeti` namespace; `Suggested.lean` states the
  prototypes in `TauCetiRoadmap.CoulombAndRieszGases`.
- **Names.** A name in code font in parentheses after a target is its proposed Lean name. Only the
  names stated in `Suggested.lean` are declared there; every other one, such as
  `gasEnergy_convexCombination`, is a proposal for a target given in prose only, and the module
  docstring of `Suggested.lean` lists these targets and why they are not stated.

## Layer 1: the macroscopic problems

### 1.1 The kernel family

Let `−2 < s < d`. For finite measures `μ, ν`, the mutual interaction is `∬ g(x − y) dμ(x) dν(y)`
(`gasMutualInteraction`), and for probability measures of finite interaction
`∬ g d(μ − ν)^{⊗2} = ∬ g dμ dμ + ∬ g dν dν − 2∬ g dμ dν` (`gasInteractionDiff`). Prove:

- **Lower bounds** (`kappa_mul_gasKernel_add_le_gasKernel_sub`, `min_gasKernel_sub_log_two_le`):
  `g(x − y) ≥ κ_s(g(x) + g(y))` for `s < 0`, and `g(x − y) ≥ min(g(x), g(y)) − log 2` for `s = 0`
  ([S, Remark 2.3, (2.1.1)], p. 31).
- **Local integrability and regularity** (`locallyIntegrable_gasKernel`,
  `continuous_gasPotential_of_memLp`): `g ∈ L¹_loc(ℝ^d)`; for a compactly supported probability
  measure `μ`, `h^μ ∈ L¹_loc`; if moreover `μ` has a density in `L^p`, `p > d/(d − s)`, then `h^μ`
  is continuous.
- **Conditional strict positive definiteness** (`gasInteractionDiff_nonneg` for `−2 < s < d`;
  `integral_gasKernel_sub_nonneg`, `integral_gasKernel_sub_eq_zero_iff` for `s < 0`, with moments of
  order `−s`): for probability measures `μ₊, μ₋ ∈ P_s(ℝ^d)` with `∬|g| dμ± dμ± < ∞`,
  `∬ g d(μ₊ − μ₋)^{⊗2} ≥ 0`, with equality only if `μ₊ = μ₋` ([BHS, Theorems 4.4.5 and 4.4.8], pp.
  154 and 158, on compact sets; [S, Lemma 2.1], p. 30); hence `E` is strictly convex on measures
  of finite energy. Owned here for `−2 < s ≤ 0` in every dimension, on the whole class `P_s`
  (unbounded supports included); the case `s > 0` is RieszPotentialTheory §2.1 rescaled by `s⁻¹`.
- **Scaling** (`gasPotential_smul`): `h^{cμ} = c h^μ` for a finite measure `μ` and `c ≥ 0`; the
  integrals of the Conventions are taken against finite measures, the truncation offset weighted by
  the total mass (`h^0 = 0`).
- **Annulus means at infinity** (`tendsto_integral_annulus_gasPotential`): for `0 < s < d`, a finite
  measure `μ` and `ν_R` the normalized Lebesgue measure of the annulus `{R < |x| < 2R}`,
  `∫ h^μ dν_R / ∫ g dν_R → μ(ℝ^d)` as `R → ∞` (the averaged form of the decay `h^μ ~ μ(ℝ^d)g` at
  infinity, which replaces the thin-set lemma [DOSW, Lemma 2.8] in §1.2).
- **Coulomb kernel** (`laplacian_gasKernel`, `laplacian_gasPotential`): `−Δg = |S^{d−1}|δ₀` in the
  sense of distributions for `s = d − 2`, `d ≥ 1`, and hence `−Δh^μ = |S^{d−1}|μ` for every
  compactly supported finite measure `μ`.
- **Spatial means** (`tendsto_average_ball_gasPotential`): for a compactly supported probability
  measure `μ`, `h^μ` is lower semicontinuous with values in `(−∞, +∞]`, and
  `h^μ(x) = lim_{r→0} ⨍_{B(x,r)} h^μ` at every `x` (for `s > 0` this is RieszPotentialTheory §1.1,
  [L, Theorem 1.11]).
- **Superharmonicity** (`superharmonicOn_gasPotential`, `subharmonicOn_gasPotential_compl`): let
  `d ≥ 2` and `μ` be a compactly supported probability measure. Off `supp μ`, `h^μ` is smooth with
  `Δh^μ = −(s + 2)(d − 2 − s)g_{s+2} ∗ μ` (with `g_{s+2}` the kernel of exponent `s + 2`, for every
  `−2 < s < d`); if `s ≤ d − 2`, `h^μ` is superharmonic on `ℝ^d` (CapacityAndFinePotentialTheory
  §1.1); if `s ≥ d − 2`, `h^μ` is subharmonic on `ℝ^d ∖ supp μ`, and harmonic there if `s = d − 2`.
  For `d = 1` and `−2 < s ≤ −1`, `h^μ` is concave.
- **Maximum principle off the support** (`gasPotential_le_of_frontier_le`): let `d ≥ 2`,
  `s ≥ d − 2`, `μ` a compactly supported probability measure, `Ω` open (possibly unbounded) with
  `Ω ∩ supp μ = ∅`, and `u = h^μ + V` with `V` continuous and subharmonic on `Ω`. If
  `limsup_{y→ξ} u(y) ≤ M` for `ξ ∈ ∂Ω` and, when `Ω` is unbounded, `limsup_{|y|→∞} u(y) ≤ M`, then
  `u ≤ M` on `Ω` ([L, Theorem 1.4]; for `s > 0` also RieszPotentialTheory §4.1).
- **Laplacian of the kernel** (`laplacian_gasKernel_eq`): for `−2 < s < d − 2`,
  `Δg_s = −(s + 2)(d − 2 − s)g_{s+2}` in the sense of distributions on `ℝ^d` (with `g_{s+2}` the
  kernel of exponent `s + 2`, locally integrable since `s + 2 < d`), and
  `Δ(g_s ∗ μ) = −(s + 2)(d − 2 − s)g_{s+2} ∗ μ` for compactly supported `μ`.

*Proof route.* Positive definiteness by Gaussian subordination, in every dimension: for `0 < p < 2`,
`|x|^p = c_p∫₀^∞ (1 − e^{−t|x|²})t^{−1−p/2} dt` with `c_p = (p/2)/Γ(1 − p/2)`, and
`log|x| = ½∫₀^∞ (e^{−t} − e^{−t|x|²}) dt/t` (Frullani). Against a neutral measure with the moments
of `P_s` the constant terms integrate to `0` (the moments make the double integrals absolutely
convergent, so Tonelli applies without bounded supports) and each Gaussian kernel is positive
definite (Mathlib's Fourier transform of the Gaussian); equality forces `ν̂ = 0`. This is [BHS,
Theorem 4.4.7] for the kernels `−|x|^p` and `−log|x|`, that is `f(r) = −r^{p/2}` and
`f(r) = −½ log r`, whose `−f′` is strictly completely monotone. For `s = −1`, `d = 1`, also
`∬ −|x − y| dν dν = 2∫ (ν((−∞, t]))² dt` for neutral `ν` with a first moment
(`integral_neg_abs_sub_eq_integral_cdf_sub_sq`). The lower bounds are the subadditivity of `t ↦ t^p`
for `p ≤ 1` and the convexity inequality `(a + b)^p ≤ 2^{p−1}(a^p + b^p)` for `p ≥ 1`. The Laplacian
identities are the computation `Δ|x|^a = a(a + d − 2)|x|^{a−2}` away from `0` and Green's formula
outside small balls. Spatial means: lower semicontinuity gives `liminf ≥ h^μ(x)`, and the bound
`⨍_{B(x,r)} g(· − y) ≤ A g(x − y) + B` for `r ≤ 1` and `y` in a compact set (for `s ≤ 0` by direct
computation, `A = 1`; for `s > 0` [L, (1.3.13)]) gives the reverse by dominated convergence when
`h^μ(x) < ∞`. Superharmonicity: `Δg_s ≤ 0` as a distribution when `s ≤ d − 2` (Coulomb identity and
the Laplacian identity), and lower semicontinuity with the means of the previous item. The maximum
principle is CapacityAndFinePotentialTheory §1.1's minimum principle applied to `M − u`,
superharmonic on `Ω`. Annulus means: `∫ h^μ dν_R = ∫ (∫ g(x − y) dν_R(x)) dμ(y)` by Tonelli,
`∫ g(x − y) dν_R(x)/∫ g dν_R → 1` for each `y` (uniformly on compact sets), and
`sup_y ∫ |x − y|^{−s} dν_R(x) ≤ CR^{−s}` (the annulus has volume `≍ R^d` and `g` is integrable on
balls), while `∫ g dν_R ≍ R^{−s}`; dominated convergence concludes.

*Needs:* RieszPotentialTheory §§1.1, 2.1, 4.1; CapacityAndFinePotentialTheory §1.1; Mathlib
`fourier_gaussian_innerProductSpace`, `integral_rpow_mul_exp_neg_mul_rpow`.

**Checks.**

- `d = 1`, `s = −1`, `ν = δ₀ − δ₁`: `∬ −|x − y| dν dν = 2 = 2∫₀¹ 1 dt`.
- `s → 0`: `(|x|^{−s} − 1)/s → −log|x|`, so the log kernel is the limit of the Riesz kernels up to
  the constant `1/s`, which a probability measure does not see in `E` after the neutral subtraction.
- `d = 3`, `s = 1`: `g = |x|⁻¹` and `−Δ|x|⁻¹ = 4πδ₀ = |S²|δ₀`; `d = 1`, `s = −1`: `(−|x|)'' = −2δ₀`.
- `d = 4`, `s = 0`: `Δ(−log|x|) = −2|x|^{−2} = −4g_2`, and `−Δg_2 = |S³|δ₀`, so
  `Δ²(−log|x|) = 4|S³|δ₀ = 8π²δ₀`.
- Positive definiteness for `s = 0`, `d = 2` and `ν = σ_1 − σ_2`, with `σ_r` the uniform probability
  measure on the circle of radius `r`, `∬ −log|x − y| dν dν = −log 1 − log 2 + 2 log 2 = log 2 > 0`.
- `d = 3`, `s = 2`, `μ = δ₀`: off `0`, `Δh^μ = Δ(|x|^{−2}/2) = |x|^{−4} > 0`, matching
  `−(s + 2)(d − 2 − s)g_4 = −4 · (−1) · |x|^{−4}/4`.
- Annulus means with `μ = δ₀`: `h^μ = g`, and the ratio is `1 = μ(ℝ^d)` for every `R`.

### 1.2 The equilibrium measure

Let `−2 < s < d`. Prove, under (A1)–(A3):

- **Coercivity** (`isCompact_sublevel_gasEnergy`): `E` is lower semicontinuous for weak convergence,
  bounded below, with compact sublevel sets ([S, Lemma 2.4], p. 31); `inf E < ∞` ([S, Lemma 2.6]).
- **Existence and uniqueness** (`existsUnique_isGasEquilibrium`,
  `IsGasEquilibrium.isCompact_support`): `E` has a unique minimizer `μ_V` over `P_s(ℝ^d)`, of
  compact support and finite energy ([S, Theorem 2.1], p. 33; [BHS, Theorem 4.4.14], p. 161).
- **Minimality over all probability measures** (`IsGasEquilibrium.le_of_isProbabilityMeasure`): `E`
  is defined on all of `P(ℝ^d)` (its symmetrized kernel is bounded below), and `μ_V` is its unique
  minimizer there ([BHS, Theorem 4.2.19 (i), (iii)], p. 143). A measure of finite energy need not
  lie in `P_s`: for `d = 1`, `s = −1`, `V = |x| + log(1 + |x|)` and `μ` carried by `[1, ∞)` with
  `μ((t, ∞)) = t^{−7/10}`, `E(μ) < ∞` while `∫|x| dμ = ∞`.
- **Energy gap** (`IsGasEquilibrium.gasInteractionDiff_le_two_mul_sub`): for `ν ∈ P_s(ℝ^d)` with
  `E(ν) < ∞`, `E(ν) − E(μ_V) = ½∬ g d(ν − μ_V)^{⊗2} + ∫ζ dν`, hence
  `½∬ g d(ν − μ_V)^{⊗2} ≤ E(ν) − E(μ_V)`, with equality if and only if `∫ζ dν = 0`, in particular
  when `ν(Σ) = 1`.
- **Effective potential** (`IsGasEquilibrium.gasEffectivePotential_nonneg`): `ζ ≥ 0` q.e., `ζ = 0`
  q.e. on `Σ`, and `ζ ≥ κ_s g + V − C` for `|x| ≥ 1` ([S, (2.1.13)–(2.1.14)], p. 34, for `s ≥ −1`,
  where `κ_s = 1`; for `−2 < s < −1` from §1.1's lower bound). The bound cannot hold everywhere when
  `s ≥ 0`: `g(0) = +∞` while `ζ(0)` is finite for the circle law.
- **Support bound** (`IsGasEquilibrium.support_subset`): `m = min_Σ h^{μ_V}` is finite and
  `Σ ⊆ {V ≤ c − m}`.
- **Convexity identity** (`gasEnergy_convexCombination`): for `μ, ν ∈ P_s(ℝ^d)` with `∬|g| dμ dμ`,
  `∬|g| dν dν` finite, `V ∈ L¹(μ) ∩ L¹(ν)` and `0 < λ < 1`,
  `λE(μ) + (1 − λ)E(ν) − E(λμ + (1 − λ)ν) = λ(1 − λ)½∬ g d(μ − ν)^{⊗2} ≥ 0`.

Prove, for `0 < s < d` and `V` with (A1) and (A3) and a finite limit `V(∞) = lim_{|x|→∞} V(x)`, so
that (A2) fails (weakly confining fields):

- **Weak confinement** (`existsUnique_isGasEquilibrium_of_weak`,
  `IsGasEquilibrium.isCompact_support_of_weak`): if `s|x|^s(V(x) − V(∞)) ≤ −1` for all large `|x|`,
  then `E` has a unique minimizer over `P(ℝ^d)` ([DOSW, Theorems 2.1 (ii) and 2.4 (i), (2.9)]); if
  moreover `s|x|^s(V(x) − V(∞)) ≤ −1 − δ` for some `δ > 0` and all large `|x|`, its support is
  compact ([DOSW, Remark 2.3 and Theorem 2.4 (ii)]). The radial fields `V(x) = v(|x|)` with
  `lim_{r→∞} s r^s(v(r) − v(∞)) < −1` are a special case.
- **Non-existence** (`not_exists_isGasEquilibrium_of_weak`): if `d ≥ 2`, `d − 2 ≤ s < d` and there
  is `c < 1` with `s(V(x) − V(∞)) ≥ −c|x|^{−s}` for every `x ≠ 0`, then `E` has no minimizer over
  `P(ℝ^d)` ([DOSW, Theorem 2.4 (iii), (2.12)]).

Prove, with `V` only lower semicontinuous and bounded below (no confinement):

- **Frostman conditions** (`IsGasEquilibrium.frostman`): every minimizer `μ` of `E` over `P_s(ℝ^d)`
  of finite energy satisfies `h^μ + V ≥ c` q.e. on `ℝ^d` and `h^μ + V ≤ c` on `supp μ`, with
  `c = 2E(μ) − ∫V dμ` finite ([S, (2.1.9), (2.1.11)], p. 33; [BHS, Theorems 4.2.14–4.2.15], pp.
  140–141, on compact sets). For `s < 0` the lower inequality holds everywhere and equality holds
  on `supp μ` (`IsGasEquilibrium.frostman_of_neg`).
- **Characterization** (`isGasEquilibrium_of_frostman`): if `μ ∈ P_s(ℝ^d)` has finite energy, and a
  real constant `C` satisfies `h^μ + V ≥ C` q.e. on `ℝ^d` and `h^μ + V ≤ C` `μ`-almost everywhere,
  then `μ` is the unique minimizer of `E` over `P_s(ℝ^d)` and `C = 2E(μ) − ∫V dμ` ([BHS, Theorem
  4.2.16], p. 141, for compact supports; [DOSW, Theorem 2.1 (iv)] for `s > 0` without). No
  compactness of the support is assumed, so equilibria of unbounded support (the boundary case of
  weak confinement) are covered. This is the form in which explicit equilibria are verified.
- **Uniqueness** (`IsGasEquilibrium.unique`): two minimizers of finite energy coincide.
- **Polar sets** (`IsGasPolar.volume_eq_zero`, `not_isGasPolar_of_isOpen`,
  `IsGasPolar.measure_eq_zero`): measurable polar sets are Lebesgue-null, nonempty open sets are not
  polar, and a measure `ν ∈ P_s(ℝ^d)` with `∬ g dν dν < ∞` charges no Borel polar set ([BHS, Lemma
  4.2.13]; for `s > 0` RieszPotentialTheory §3.2).
- **From quasi-everywhere to everywhere** (`le_gasPotential_add_of_continuous`): if `μ` is a
  compactly supported probability measure and `h^μ + V ≥ C` q.e., then `h^μ + V ≥ C` at every point
  where `h^μ + V` is upper semicontinuous (in particular off `supp μ` when `V` is continuous), and
  everywhere when `V` is continuous.
- **Arcsine law** (`isGasEquilibrium_arcsine`): for `s = 0`, `d = 1` and `V = 0` on `[a, b]`, `+∞`
  elsewhere, `μ_V` is the arcsine law of `[a, b]` (Tau Ceti's `arcsineMeasure` on `[0, 1]`, mapped
  by `t ↦ a + (b − a)t`) with `c = log(4/(b − a))`. The planar segment is a Check below.
- **Symmetries** (`gasEnergy_map_isometry`, `gasEnergy_map_smul`, `gasEnergy_zero_map_smul`,
  `IsGasEquilibrium.map_linearIsometryEquiv`): for an isometry `T` of `ℝ^d`, `h^{T#μ}(Tx) = h^μ(x)`
  and `E_{V∘T⁻¹}(T#μ) = E_V(μ)`; for `λ > 0` and `D_λx = λx`, `E_{V_λ}(D_λ#μ) = λ^{−s}E_V(μ)` with
  `V_λ = λ^{−s}V(·/λ)` if `s ≠ 0`, and `E_{V_λ}(D_λ#μ) = E_V(μ) − ½ log λ` with `V_λ = V(·/λ)` if
  `s = 0`. Hence `μ_{V_λ} = D_λ#μ_V`, and if `V` is radial then `μ_V` is invariant under the
  orthogonal group.

This roadmap **owns** the equilibrium problem with an external field in the whole range
`−2 < s < d`; RieszPotentialTheory has no external field. For `s > 0` the polar sets are the sets of
inner capacity zero of RieszPotentialTheory, and the null sets of finite-energy measures are its
§§3.1–3.2; the exceptional sets here, `{h^μ + V < C}`, are Borel, and for Borel sets inner and outer
capacity zero agree by RieszPotentialTheory §3.2.

*Proof route.* [BHS]'s framework for lower semicontinuous kernels applied to
`K_V(x, y) = g(x − y) + V(x) + V(y)` on `ℝ^d`, which is bounded below and tends to `+∞` when `|x|`
or `|y|` does, by §1.1's lower bounds and (A2): the principle of descent and existence on compact
sets ([BHS, Theorem 4.1.2 and Lemma 4.1.3], pp. 130–131), localization to a compact set ([BHS,
Theorem 4.2.19], p. 143), which also shows that every minimizer over `P(ℝ^d)` is carried by that
compact set, hence lies in `P_s` and is `μ_V`; uniqueness from conditional strict positive
definiteness ([BHS, Theorem 4.2.7], p. 136; §1.1); this is also Serfaty's route ([S], pp. 35–38).
Frostman conditions, without confinement: for `ν` of finite energy, `E((1 − t)μ + tν) ≥ E(μ)` gives
`∫(h^μ + V) dν ≥ c`; if `{h^μ + V < c − ε}` were not polar it would contain a compact set carrying
such a `ν` (on which `V` is bounded, since `h^μ` is bounded below on compact sets), a contradiction;
then `h^μ + V = c` `μ`-a.e., because finite-energy measures do not charge polar sets ([BHS, Lemma
4.2.13]: a compact subset of positive `ν`-measure of a polar set would carry the normalized
restriction of `ν`, of finite interaction), and `{h^μ + V ≤ c}` is closed by lower semicontinuity.
For `s < 0` every point carries `δ_x`, of finite energy where `V(x) < ∞`, so "q.e." is "everywhere".
The characterization and the energy gap: for `ν ∈ P_s(ℝ^d)` of finite energy,
`E(ν) − E(μ) = ½∬ g d(ν − μ)^{⊗2} + ∫ (h^μ + V) d(ν − μ)`, the mutual terms being finite by §1.1's
positive definiteness; then `∫(h^μ + V) dμ = C` and `∫(h^μ + V) dν ≥ C`, since neither measure
charges the polar exceptional set, so `E(ν) − E(μ) ≥ 0 + C − C`; for `μ = μ_V` this is the energy
gap with `C = c`. The convexity identity is the same expansion with `ν − μ` replaced by `λ(μ − ν)`.
The support bound: `h^{μ_V}` is lower semicontinuous and `Σ` compact, so `m` is attained, and
`h^{μ_V} + V ≤ c` on `Σ`. The arcsine law: with `x = (a + b)/2 + ((b − a)/2)cos φ`, the potential of
the arcsine law at `x` is the circle average of `−log|w − e^{iθ}|` at a point of the unit circle,
plus `log(4/(b − a))` (Joukowski's map; Mathlib's circle averages), constant on `[a, b]`; the
characterization concludes. Polar sets: a measurable set of positive Lebesgue measure contains a
compact set of positive measure, whose normalized Lebesgue measure has finite energy since
`g ∈ L¹_loc`. From q.e. to everywhere: at a point of upper semicontinuity, approach it by points
outside the exceptional set, which has empty interior; for continuous `V`, §1.1's spatial means and
the nullity of the (Borel) exceptional set. Weak confinement ([DOSW, §§3–5], with §1.1's annulus
means in place of thin sets): on the one-point compactification `ℝ^d ∪ {∞}`, extend `g` by `0` at
`∞` (lower semicontinuous since `s > 0`, `g ≥ 0` and `g → 0`) and `V` by `V(∞)`; [BHS, Theorem 4.1.2
and Lemma 4.1.3] hold on any compact metric space with a lower semicontinuous kernel bounded below,
so `μ̄ = μ + mδ_∞` minimizes there. If `m > 0`, move mass `ε` from `∞` to `ν_R`, the normalized
Lebesgue measure of `{R < |x| < 2R}`: the energy changes by
`ε∫(h^μ + V − V(∞)) dν_R + ½ε²∬ g dν_R dν_R`; the hypothesis gives `V − V(∞) ≤ −g` on the annulus
for large `R`, §1.1's annulus means give `∫h^μ dν_R = ((1 − m) + o(1))∫g dν_R`, and
`∬ g dν_R dν_R ≤ C∫ g dν_R`, so the change is at most `ε∫g dν_R(−m + o(1) + Cε) < 0` for `R` large
and `ε` small, a contradiction; hence `m = 0` and the minimizer is a probability measure on `ℝ^d`,
unique by §1.1. Compact support: if `supp μ_V` is unbounded, the upper Frostman inequality along
support points tending to infinity gives `V(∞) ≤ c`, and averaging the lower one against `ν_R`
(polar sets are Lebesgue-null) gives `V(∞) ≥ c`; so `c = V(∞)`, and then
`h^{μ_V} ≥ V(∞) − V ≥ (1 + δ)g` almost everywhere far out, contradicting the annulus means.
Non-existence (after [DOSW], proof of Theorem 2.4 (iii)): for a minimizer `μ`, averaging the lower
Frostman inequality against `ν_R` gives `c ≤ V(∞)` ([DOSW, Remark 2.3]); the upper one then gives
`h^μ ≤ V(∞) − V ≤ c₀g ≤ c₁g = h^{c₁δ₀}` on `supp μ`, where `c₀ < 1` is the constant of the
hypothesis and `max(c₀, 0) < c₁ < 1` (so that `c₁δ₀` is a positive measure); for
`d − 2 ≤ s` the domination principle (RieszPotentialTheory §4.2 for `s > d − 2`,
CapacityAndFinePotentialTheory §5.1 for `s = d − 2`) extends this to all of `ℝ^d`, which contradicts
the annulus means of §1.1. Symmetries: change of variables, and uniqueness.

*Needs:* §1.1; RieszPotentialTheory §§3.2, 4.2; CapacityAndFinePotentialTheory §5.1; Mathlib
`isCompact_closure_of_isTightMeasureSet`, `MeasureTheory.Measure.map`, `LinearIsometryEquiv`,
`circleAverage_log_norm_sub_const_eq_log_radius_add_posLog`; Tau Ceti
`TauCeti.Probability.arcsineMeasure`.

**Checks** (with the present normalization; the examples printed in [S, Example 2.12] are those of
[SZ, Example 2.16], which has no factor `½` in `E`: the circle law needs `|x|²/2` for the printed
`|x|²`, and the semicircle on `[−2, 2]` needs `x²/4` for the printed `x²`, halving giving instead
the semicircle on `[−√2, √2]`).

- **Circle law.** `d = 2`, `s = 0`, `V = |x|²/2`: `μ_V = π⁻¹1_{B(0,1)}`; with `V = |x|²` the law is
  `(2/π)1_{B(0, 1/√2)}`, its image under `D_{1/√2}` (Symmetries, `s = 0`).
- **Semicircle law.** `d = 1`, `s = 0`, `V = x²/4`: `μ_V = (2π)⁻¹√(4 − x²)1_{|x|≤2}`, which is
  RandomMatrices §9.4's semicircle for its `V = x²/2`; `c = 2E(μ_V) − ∫V dμ_V = ½`.
- **Coulomb, `d ≥ 3`** (`isGasEquilibrium_coulomb_ball`). `s = d − 2`, `V = |x|²/2`:
  `μ_V = |B(0, 1)|⁻¹1_{B(0,1)}`, since `μ_V = |S^{d−1}|⁻¹ΔV = d/|S^{d−1}|` on the droplet ([S,
  (2.1.16)]). By the characterization: `h^μ(x) = (d/2 − (d − 2)|x|²/2)/(d − 2)` for `|x| ≤ 1` and
  `g(x)` outside, so `h^μ + V = d/(2(d − 2)) = c` on the ball and `g(x) + |x|²/2 ≥ c` outside, with
  equality on the unit sphere; for `d = 3`, `c = 3/2`.
- **Riesz, quadratic.** `d − 2 < s < d`, `s > 0`, `V = |x|²/2`: `μ_V` has density proportional to
  `(R² − |x|²)^{(s+2−d)/2}` on `B(0, R)` with `R^{s+2} = 2Γ((d − s)/2)Γ(s/2 + 2)/(dΓ(d/2))`, by the
  characterization and Dyda's formula
  `∫_{B(0,1)} (1 − |y|²)^{(s+2−d)/2}|x − y|^{−s} dy = a(1 − (s/d)|x|²)` for `|x| ≤ 1`, with
  `a = π^{d/2}Γ((d − s)/2)Γ((s + 4 − d)/2)/Γ(d/2)` ([Dyd12]). The density vanishes at the boundary
  like `dist^{(s+2−d)/2}` ([S, Remark 2.13]). For `d = 1`, `s = 1/2` and `V = x²` instead,
  `R^{5/2} = Γ(1/4)Γ(9/4)/√π = 2.3175…`, so `R = 1.3996…`, and `h^{μ_V}(x) + x² = 2R² = 3.9179…` on
  `[−R, R]`.
- **One-dimensional Coulomb.** `d = 1`, `s = −1`, `V = x²/2`: `μ_V = ½1_{[−1,1]}`, since
  `h^μ = −|·| ∗ μ` has `(h^μ)'' = −2μ` and `V'' = 1`.
- **Dirac equilibrium**: for `−2 < s < 0`, `p = −s` and `V = (γ/p)|x|^p` with `γ ≥ 1`, `μ_V = δ₀`:
  `h^{δ₀} + V = (γ − 1)|x|^p/p ≥ 0` with equality at `0`, so the characterization applies with
  `C = 0`, although (A2) fails when `γ ≤ κ_s`.
- **Weak confinement.** `0 < s < d`, `V(x) = v(|x|)` with `v(∞) = 0` and `v(r) = −a r^{−s}` for
  `r ≥ 1` (and `v = −a` on `[0, 1]`): for `|x| ≥ 1`, `s|x|^s(V − V(∞)) = −sa`, so a minimizer exists
  for `a ≥ 1/s` and has compact support for `a > 1/s`; for `d ≥ 2`, `d − 2 ≤ s`,
  `s(V − V(∞)) ≥ −sa|x|^{−s}` everywhere when `0 ≤ a` (for `|x| < 1` it reads `−sa ≥ −sa|x|^{−s}`,
  false for `a < 0`), so for `0 ≤ a < 1/s` there is no minimizer ([DOSW, Corollary 2.6], for the
  untruncated field off `0`). For `V ≡ 0` (`a = 0`) mass escapes to infinity.
- Minimality over `P(ℝ^d)` with `d = 1`, `s = −1`, `V = |x| + log(1 + |x|)` and the measure of the
  item: `E(μ) = ½∬(log(1 + |x|) + log(1 + |y|) + |x| + |y| − |x − y|) dμ dμ`, whose integrand is
  `≤ log(1 + |x|) + log(1 + |y|) + 2min(|x|, |y|)`, integrable since `μ(min > t) = t^{−7/5}`.
- Energy gap with `ν = μ_V`: both sides vanish; with `d = 1`, `s = −1`, `V = x²/2`, `ν = δ₀`: `μ_V`
  is uniform on `[−1, 1]`, `E(μ_V) = ½(−2/3) + 1/6 = −1/6`, so `E(δ₀) − E(μ_V) = 1/6`, and
  `½∬ g d(δ₀ − μ_V)^{⊗2} = ½(0 − 2/3 + 2 · ½) = 1/6`: equality, as `0 ∈ Σ`.
- Arcsine law on `[−1, 1]`: `c = log 2`, so `E(μ_V) = ½ log 2`, the logarithmic capacity `½` of the
  segment; at `x = 0` the potential is `∫_{−1}^1 −log|y| dy/(π√(1 − y²)) = log 2`.
- Support bound for the circle law: `h^{μ_V} = ½(1 − |x|²)` on the disc, `m = 0`, `c = ½`, and
  `{V ≤ ½}` is the disc.
- Agreement in the plane with AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials §§1.2–1.4: for
  `d = 2`, `s = 0`, `V = 0` on a compact `K` of positive transfinite diameter `τ(K)` and `+∞` off
  `K`, `E = ½I` on measures carried by `K`, with `I` that roadmap's energy, so `μ_V` is its
  equilibrium measure `ω_K` and `c = I(ω_K) = −log τ(K)`. For `K = [a, b] × {0}`,
  `τ(K) = (b − a)/4`, and `μ_V` is the image of the arcsine law of `[a, b]` under `x ↦ (x, 0)`,
  with the constant `log(4/(b − a))` of the item.

### 1.3 The thermal equilibrium measure

Let `−1 ≤ s < d` (`IsLeadingExponent`), so that `κ_s = 1` and the kernel `g(x − y) − g₋(x) − g₋(y)`
of [S, (2.5.3)] is bounded below (Serfaty states this layer for `d − 2 ≤ s`, but the proofs of [S,
Proposition 2.16, Lemma 2.18 and Proposition 2.19] use only (2.1.1), §1.1 and the integrability of
`g` near `0`); let `V` be real-valued with (A1)–(A3) and `θ > 0`. Prove:

- **Existence and uniqueness** (`existsUnique_isThermalEquilibrium`): under (A4), `E_θ` is lower
  semicontinuous, has compact sublevel sets and a unique minimizer `μ_θ` ([S, Proposition 2.16], p.
  49).
- **Integrability** (`IsThermalEquilibrium.integrable`): under (A5), `∬|g(x − y)| dμ_θ dμ_θ < ∞` and
  `∫|g₋| dμ_θ < ∞` ([S, Lemma 2.18], p. 51).
- **Euler–Lagrange equation** (`IsThermalEquilibrium.euler_lagrange`): if `V` is locally bounded and
  (A5) holds, `μ_θ` has a density, positive a.e., bounded above and locally bounded below, with
  `h^{μ_θ} ∈ L¹_loc` and `h^{μ_θ} + V + θ⁻¹ log μ_θ = c_θ` a.e. ([S, Proposition 2.19], p. 52).

*Proof route.* Serfaty's: `E_θ` is (2.5.3), a kernel bounded below plus `θ⁻¹` times the
relative entropy of `μ` with respect to the probability density `ρ ∝ exp(−θ(V + g₋))`, which is
lower semicontinuous with compact sublevel sets; Lemma 2.18 uses the Donsker–Varadhan inequality.

*Needs:* §§1.1–1.2; Mathlib `InformationTheory.klDiv`; Tau Ceti
`TauCeti.lowerSemicontinuous_klDiv_probabilityMeasure`, `TauCeti.isTightMeasureSet_setOf_klDiv_le`
and the Donsker–Varadhan inequality `TauCeti.ofReal_integral_sub_log_integral_exp_le_klDiv`.

**Checks.**

- `d = 2`, `s = 0`, `V = |x|²/2`: `μ_θ` is radial, by uniqueness and the rotation invariance of
  `E_θ`.
- `V = |x|²/2`, `s = −1`, `d = 1`: the Euler–Lagrange equation differentiated twice is
  `−2μ_θ + 1 + θ⁻¹(log μ_θ)'' = 0`, a Liouville-type equation.
- The split form is not a definition: `d = 1`, `s = ½`, `θ = 1`,
  `V = log(e + |x|) + 2 log log(e + |x|)`. Then `g₋ = 0`, `ū = ∫e^{−V} = 2`, and `ρ = e^{−V}/2` is a
  bounded probability density with `∬ g ρ ρ < ∞`, but `∫Vρ = ∞` and `∫ρ log ρ = −∞`; `E_θ(ρ)` is
  finite, its relative entropy being `0`.

### 1.4 The electric formulation

View `ℝ^d` as `ℝ^d × {0} ⊂ ℝ^{d+k}`, with `k`, `γ`, `c_{d,s}`, `C_{d,s}` and `κ_{d,s}` as in the
Conventions, and write `h^μ(x, y) = ∫ g((x, y) − (x′, 0)) dμ(x′)` for the extension of the potential
to `ℝ^{d+k}` ([S, §2.2], pp. 39–42). Prove:

- **Caffarelli–Silvestre extension** (`div_weight_grad_gasKernel`): for `d − 2 < s < d`, the
  extension `G(x, y) = |(x, y)|^{−s}/s` (`−log|(x, y)|` for `s = 0`) to `ℝ^{d+1}` satisfies
  `−div(|y|^γ∇G) = c_{d,s}δ₀` in the sense of distributions on `ℝ^{d+1}`, and so
  `−div(|y|^γ∇h^μ) = c_{d,s}μ ⊗ δ₀` for a finite measure `μ` with `h^μ ∈ L¹_loc` ([S,
  (2.2.5)–(2.2.6)]; [CS07]).
- **Fractional Laplacian of the kernel** (`integral_gasKernel_mul_fracLaplacian`): for
  `d − 2 < s < d` and every Schwartz function `φ`, `∫ g(x)(−Δ)^{(d−s)/2}φ(x) dx = κ_{d,s}φ(0)`;
  hence `(−Δ)^{(d−s)/2}h^μ = κ_{d,s}μ` in the sense of distributions for a finite measure `μ` of
  compact support ([S, (1.1.12)], with the constant of the Conventions).
- **Fourier form** (`gasInteractionDiff_eq_integral_fourier`): with
  `μ̂(ξ) = ∫ e^{−2πi⟨x,ξ⟩} dμ(x)`, `∬ g dμ dμ = C_{d,s}∫ |μ̂(ξ)|²|ξ|^{s−d} dξ` for `−2 < s ≤ 0` and
  `μ = μ₊ − μ₋` with `μ±` probability measures of the class `P_s(ℝ^d)` with `∬|g| dμ± dμ± < ∞`
  ([S, (2.2.7)–(2.2.8)]). For `0 < s < d` and every probability measure `μ` of finite energy the
  same formula is RieszPotentialTheory §2.1's `rieszEnergyDiff_eq_integral_fourier` with
  `μ₂ = 0`, rescaled by `s⁻¹` (`A(d, d − s)⁻¹ = sC_{d,s}`), as for positive definiteness in §1.1;
  `gasInteraction_eq_integral_fourier` states it as the comparison with the supplier.
- **Electric energy** (`gasInteractionDiff_eq_integral_grad_sq`,
  `gasInteraction_eq_integral_weight_grad_sq`): for `d − 2 ≤ s < d`, `s > 0` and a finite measure
  `μ` of finite energy, `h^μ ∈ L¹_loc(ℝ^{d+k})` and `∬ g dμ dμ = c_{d,s}⁻¹∫_{ℝ^{d+k}} |y|^γ|∇h^μ|²`;
  for `d − 2 ≤ s ≤ 0` the same holds for `μ = μ₊ − μ₋` with `μ±` probability measures with
  `∬|g| dμ± dμ± < ∞` ([S, Proposition 2.14], p. 40). In the Coulomb case (`k = 0`) this reads
  `∬ g d(μ − ν)^{⊗2} = |S^{d−1}|⁻¹∫ |∇h^{μ−ν}|²`.

*Proof route.* The extension identity: `G` is smooth off `0` and `div(|y|^γ∇G) = 0` there (a direct
computation, using `γ = s + 1 − d`); integrating `|y|^γ⟨∇G, ∇φ⟩` outside the ball `B(0, r)` of
`ℝ^{d+1}` and letting `r → 0` leaves the flux `∫_{S^d}|ω_{d+1}|^γ dω = c_{d,s}`, a Beta integral in
polar coordinates; the weight is locally integrable because `γ > −1` ([CS07]; Molchanov and
Ostrovskii). The fractional Laplacian and the Fourier form: `𝓕g = C_{d,s}|ξ|^{s−d}` is
RieszPotentialTheory §1.2's Fourier transform of the kernel rescaled by `s⁻¹` for `s > 0`; for
`s ≤ 0` integrate the Gaussian subordination
`|x|^{−s} = Γ(s/2)⁻¹π^{s/2}∫₀^∞ t^{s/2−1} (e^{−πt|x|²} − 1) dt`, valid for `−2 < s < 0`, against
neutral measures; for `s = 0` use §1.1's Frullani formula directly (a limit `s → 0` of the case
`s < 0` would need positive moments that `P_0` lacks: the density `2/(x log³x)` on `[e, ∞)` has a
finite log moment and finite `∬|log|x − y||` but no positive moment), or truncate before passing to
the limit; then Plancherel after Gaussian mollification, as in [S], pp.
41–42, with RieszPotentialTheory §2.1 for `s > 0`. The electric energy is Green's formula on large
balls of `ℝ^{d+k}` with the weight `|y|^γ`: for neutral measures of bounded compactly supported
density `h^μ = O(|x|^{−s−1})` and `∇h^μ = O(|x|^{−s−2})`, and the boundary term is `O(R^{−s−2})`
(`s ≥ −1`); for `s > 0` and bounded compactly supported densities the decay is `O(|x|^{−s})` and the
boundary term `O(R^{−s})`; the general case by mollification and truncation, the energies being
Cauchy in `Ḣ^{(s−d)/2}` ([S], pp. 40–42).

*Needs:* §1.1; RieszPotentialTheory §§1.2, 2.1; Mathlib divergence theorem on boxes
(`MeasureTheory.integral_divergence_of_hasFDerivAt_off_countable`), polar coordinates
(`MeasureTheory.integral_fun_norm_addHaar`), `integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable`,
`fourier_gaussian_innerProductSpace`, `FourierTransform.fourierCLM`, `MeasureTheory.charFun`.

**Checks.**

- `d = 3`, `s = 1`: `k = 0`, and `∬ |x − y|⁻¹ dμ dμ = (4π)⁻¹∫_{ℝ³} |∇h^μ|²`; for the uniform
  probability measure on the unit ball, `∇h^μ = −x` inside and `−x/|x|³` outside, and
  `(4π)⁻¹(4π/5 + 4π) = 6/5`.
- `d = 1`, `s = 0`: `k = 1`, `γ = 0`: the one-dimensional log gas is the two-dimensional Coulomb gas
  restricted to a line, `c_{1,0} = 2π`, while `(−Δ)^{1/2}(−log|x|) = πδ₀`, `κ_{1,0} = π`.
- Fourier constants: `C_{1,1/2} = 2`, since `∫ 2|x|^{−1/2}e^{−πx²} dx = 2∫ |ξ|^{−1/2}e^{−πξ²} dξ`;
  `κ_{3,1} = 4π = |S²|`; `c_{2,3/2} = 2πΓ(3/4)/Γ(7/4) = 8π/3`.
- Electric energy with `d = 1`, `s = −1`: `h^{μ−ν}′ = −2(F_μ − F_ν)` and `|S⁰| = 2`, so the electric
  energy is `2∫(F_μ − F_ν)²`, §1.1's one-dimensional identity.

### 1.5 Radial fields

Let `d ≥ 2` for the first four items and `d ≥ 1` for the others, `σ_R` the uniform probability
measure on the sphere `S_R = {|x| = R}` (`σ_0 = δ₀`), and `τ_{d−1} = Γ(d/2)/(Γ(1/2)Γ((d − 1)/2))`.
The polar-angle formula `∫ f(⟨x, y⟩) dσ_1(y) = τ_{d−1}∫_{−1}^1 f(t)(1 − t²)^{(d−3)/2} dt` for
`|x| = 1` is SpecialFunctionsHigherSpheres §1.2's `integral_inner_sphereMeasure`, whose `c_d` is
`τ_{d−1}`; it is stated there for continuous `f` and extends to nonnegative measurable `f` by
monotone convergence, which covers `g` and its truncations. Prove:

- **Radial measures** (`exists_eq_integral_uniformSphere`,
  `gasPotential_eq_integral_uniformSphere`): a probability measure on `ℝ^d` invariant under the
  orthogonal group is `∫ σ_r dν(r)` with `ν = |·|#μ`, and then `h^μ(x) = ∫ h^{σ_r}(x) dν(r)` and
  `E_V(μ)` is the corresponding mixture.
- **Potentials of spheres** (`gasPotential_uniformSphere`): for `−2 < s < d − 1`, `s ≠ 0`, `R > 0`
  and `ρ = |x|/R`, `h^{σ_R}(x) = (R^{−s}/s)(1 + ρ)^{−s} ₂F₁(s/2, (d − 1)/2; d − 1; 4ρ/(1 + ρ)²)`,
  equal to `(R^{−s}/s) ₂F₁(s/2, (s − d)/2 + 1; d/2; ρ²)` for `ρ ≤ 1` and
  `(R^{−s}/s)ρ^{−s} ₂F₁(s/2, (s − d)/2 + 1; d/2; ρ^{−2})` for `ρ ≥ 1`; for `s = 0` the limit
  `−log R + lim_{s→0}(sh^{σ_1}_s(x/R) − 1)/s` (the first form is [BHS, Proposition A.11.3,
  (A.11.2)], pp. 637–638, on `S^{d−1}`, for `0 < s < d − 1`), with Mathlib's
  `ordinaryHypergeometric`; at `ρ = 1`, where `4ρ/(1 + ρ)² = 1`, by Gauss's sum at unit argument.
- **Energies of spheres** (`gasInteraction_uniformSphere`): for `−2 < s < d − 1`,
  `∬ g dσ_R dσ_R = a_{d,s}R^{−s}/s` with `a_{d,s} = Γ(d/2)Γ(d − 1 − s)/(Γ((d − s)/2)Γ(d − 1 − s/2))`
  for `s ≠ 0`, and `−log R + b_d` with `b_d = ½(ψ(d/2) − ψ(d − 1))`, `ψ = Γ′/Γ` (Mathlib's
  `Complex.digamma`), for `s = 0` ([BHS, Proposition 4.6.4, (4.6.5)], p. 180, whose `W_s(S^{d−1})`
  is `sign(s)a_{d,s}` and, for the logarithmic kernel, `b_d`).
- **Equilibria of spheres and balls** (`isGasEquilibrium_uniformSphere`, `isGasEquilibrium_ball`):
  for `−2 < s < d − 1`, `σ_R` is the equilibrium measure of the field `V = 0` on `S_R`, `+∞`
  elsewhere ([BHS, Proposition 4.6.4], p. 180); for `−2 < s ≤ d − 2` it is also the equilibrium
  measure of `V = 0` on the closed ball `B_R`, `+∞` elsewhere ([BHS, Theorem 4.6.7], p. 183, after
  M. Riesz); for `d = 2`, `s = 0` these are the circle and the disc of
  AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials §1.4 (Check). For `d − 2 < s < d` the
  equilibrium measure of the ball has density
  `Γ(1 + s/2)R^{−s}π^{−d/2}Γ(1 + (s − d)/2)⁻¹(R² − |x|²)^{(s−d)/2}`, which is RieszPotentialTheory
  §3.1's ball item.
- **Polyharmonic case `s = d − 2n`** (`eq_laplacian_pow_of_isGasEquilibrium`): if `s = d − 2n` with
  `n ≥ 1` an integer, `V` is locally integrable and `μ_V` satisfies the Frostman equality on an open
  set `O` contained in `Σ`, then on `O`, in the sense of distributions,
  `μ_V = Δ^nV/(|S^{d−1}|P_{d,n})` with `P_{d,n} = ∏_{j=0}^{n−2} (−(d − 2n + 2j + 2)(2n − 2j − 2))`
  (`P_{d,1} = 1`).
- **Uniform balls, Coulomb case** (`gasPotential_uniformBall`, `gasInteraction_uniformBall`): for
  `s = d − 2` and `λ_R` the uniform probability measure on `B(0, R)`, for `|x| ≤ R`,
  `h^{λ_R}(x) = R^{2−d}(d/2 − (d − 2)|x|²/(2R²))/(d − 2)` (`d ≥ 3`), `−log R + ½(1 − |x|²/R²)`
  (`d = 2`), `−(x² + R²)/(2R)` (`d = 1`), and `h^{λ_R} = g` off `B(0, R)`;
  `∬ g dλ_R dλ_R = 2dR^{2−d}/((d − 2)(d + 2))`, `−log R + ¼`, `−2R/3` respectively.
- **Newton's theorem** (`gasPotential_uniformSphere_coulomb`): for `s = d − 2` and `r > 0`,
  `h^{σ_r}(x) = g(max(|x|, r))` ([S, (4.1.11)–(4.1.13)]).
- **Radial Coulomb equilibria** (`IsGasEquilibrium.measure_closedBall_radial_coulomb`): let
  `s = d − 2`, `0 < ρ ≤ ∞` and `V(x) = v(|x|)` with `v : [0, ∞) → (−∞, +∞]` bounded below and lower
  semicontinuous, continuous on `[0, ρ)` as a map to `(−∞, +∞]` (so `v(0) = lim_{r→0⁺} v(r)`),
  finite and differentiable on `(0, ρ)` and `+∞` on `[ρ, ∞)`, and set `w(r) = r^{d−1}v′(r)` on
  `(0, ρ)`. If `v′ ≤ 0` on `(0, r₀]`, `w` is nondecreasing on `(r₀, ρ)` with `w(r) → 0` as
  `r → r₀⁺`, and either `w(R₀) = 1` for some `R₀ ∈ (r₀, ρ)`, or `ρ = ∞`, `w → 1` at infinity
  (`R₀ = ∞`) and `∫_{|x|>1}|g| dF < ∞`, then `μ_V = ∫σ_r dF(r)` with the distribution function
  `F = w` on `[r₀, R₀)`, `0` before and `1` after, carried by the shell `{r₀ ≤ |x| ≤ R₀}` (unbounded
  when `R₀ = ∞`), and `c = v(r₀) + ∫g(t) dF(t)`. (A2) is not assumed: it fails for the first example
  of unbounded support below.
- **Bounded density, Coulomb case** (`IsGasEquilibrium.density_le_laplacian`): for `s = d − 2`, `V`
  of class `C^{1,1}_loc` (§1.6; `ΔV` is then defined almost everywhere) with (A1)–(A3), `μ_V` is
  absolutely continuous with density at most `|S^{d−1}|⁻¹(ΔV)₊`, and equal to `|S^{d−1}|⁻¹ΔV` on the
  interior of `Σ` ([S, Proposition 2.15 and (2.1.16)], p. 46).

*Proof route.* Radial measures: disintegrate `μ` along `|·|` and average over the orthogonal group,
whose Haar probability maps to `σ_1` (SpecialFunctionsHigherSpheres §1.2); the potential formula is
Tonelli after the truncation of `g` from below. Potentials of spheres: the polar-angle formula, then
Euler's integral representation of `₂F₁` (SpecialFunctionsHypergeometric §§1.1, 6.1) and Gauss's
quadratic transformation (SpecialFunctionsHypergeometric §7.1), with Gauss's sum and Abel's limit at
unit argument (SpecialFunctionsHypergeometric §4.2, `ordinaryHypergeometric_one`,
`tendsto_gaussHypergeometric_one`); the energies by integrating the potential at `ρ = 1` against
`σ_R`. Equilibria: §1.2's characterization. On the sphere the potential of `σ_R` is constant by
rotation invariance. For the ball with `s ≤ d − 2`, the potential of `σ_R` is radial and
superharmonic (§1.1), so by the minimum principle (CapacityAndFinePotentialTheory §1.1) it is at
least its constant value on `S_R` inside `B_R` ([BHS, Theorem 4.6.7]); it is not constant there
unless `s = d − 2` (for `d = 4`, `s = 1` it is `0.96768751…` at `ρ = ½` and `0.84882636…` at
`ρ = 1`). The ball for `s > d − 2` is RieszPotentialTheory §3.1's ball item. Polyharmonic case:
apply `Δ^n` to `h^{μ_V} + V = c` on `O`, using §1.1's Laplacian identities `n − 1` times and the
Coulomb identity once. Uniform balls: Newton's theorem (`g ∗ σ_r(x) = g(max(|x|, r))`,
NewtonianPotentialAndKelvinTransform §4.1 for `d ≥ 3`, Mathlib's circle averages for `d = 2`, direct
for `d = 1`) integrated against the radial law `d t^{d−1}R^{−d} dt` of `|·|#λ_R`. Newton's theorem
itself is the shell theorem of NewtonianPotentialAndKelvinTransform §4.1 for `d ≥ 3`, Mathlib's
circle averages of `log|w − ·|` for `d = 2`, and a direct computation for `d = 1`. Radial Coulomb
equilibria: by Newton's theorem `h^μ(x) = ∫g(max(|x|, t)) dF(t)`, so
`(h^μ + V)′(r) = r^{1−d}(w(r) − F(r))`, which vanishes on `[r₀, R₀)`, is `≤ 0` before and `≥ 0`
after (and `V = +∞` beyond `ρ`); the value at `r₀` is `v(r₀) + ∫g dF`, and §1.2's characterization
concludes, without confinement. Bounded density (not Serfaty's route, which goes through the
obstacle problem and Frehse's regularity): with `k_r(y) = (g(y) − g(r))₊`, the sphere means `M_r`
satisfy `u(x) − M_r u(x) = ∫k_r(x − y) dμ(y)` for `u = h^μ` (Newton's theorem) and
`M_r V(x) − V(x) = |S^{d−1}|⁻¹∫k_r(x − y)ΔV(y) dy` (Green's formula on balls); at `x ∈ Σ` the
Frostman conditions give `ζ(x) ≤ 0 ≤ M_r ζ(x)` (sphere measures charge no polar set), so
`∫k_r(x − ·) dμ ≤ |S^{d−1}|⁻¹∫k_r(x − y)ΔV(y) dy`. Since `k_r ≥ g(r/2) − g(r)` on `B(0, r/2)` and
`∫k_r = |S^{d−1}|r²/(2d)`, `μ(B(x, r/2)) ≤ Cr^d` for `x ∈ Σ` and `r ≤ 1`, so `μ_V ≪ dx`; then the
normalized kernels `k_r/∫k_r` form a radial decreasing approximate identity, and at Lebesgue points
of the density in `Σ` the inequality passes to the limit; Green's formula holds for `C^{1,1}`
functions, with `ΔV` in `L^∞_loc`. On the interior of `Σ`, `h^{μ_V} = c − V` almost everywhere and
`−Δh^{μ_V} = |S^{d−1}|μ_V` (§1.1), so `μ_V = |S^{d−1}|⁻¹ΔV` there (for `V ∈ C²`, `h^{μ_V}` is then
`C²` by Weyl's lemma, Tau Ceti `harmonicOnNhd_iff_weaklyHarmonicOn`).

*Needs:* §§1.1–1.2; RieszPotentialTheory §3.1; CapacityAndFinePotentialTheory §1.1;
NewtonianPotentialAndKelvinTransform §4.1; Tau Ceti `harmonicOnNhd_iff_weaklyHarmonicOn`; Mathlib
`InnerProductSpace.instLaplacian`, `Besicovitch.ae_tendsto_rnDeriv`,
`circleAverage_log_norm_sub_const_eq_log_radius_add_posLog`; SpecialFunctionsHigherSpheres §1.2;
SpecialFunctionsHypergeometric §§1.1, 4.2, 6.1, 7.1; Mathlib `ordinaryHypergeometric`,
`MeasureTheory.Measure.toSphere`, `Complex.digamma`.

**Checks.**

- `d = 3`, `s = −1`: `∬ −|x − y| dσ_1 dσ_1 = −4/3 = a_{3,−1}/(−1)`, and `d = 4`, `s = 1`:
  `∬ |x − y|⁻¹ dσ_1 dσ_1 = a_{4,1} = 0.84882636…`, both also by Funk–Hecke.
- `d = 3`, `s = 0`: `b_3 = ½ − log 2`, the logarithmic energy of the unit sphere of `ℝ³`.
- `d = 4`, `s = 1`, `ρ = ½`: the three expressions of the potential of `σ_1` agree, `0.96768751…`.
- Polyharmonic case `d = 4`, `s = 0`, `n = 2`: `P_{4,2} = −4`, so `μ_V = −Δ²V/(8π²)` on `O`.
- Uniform balls: `d = 3`, `R = 1`: `h^{λ_1}(0) = 3/2` and `∬ g dλ_1 dλ_1 = 6/5`, so for `N = 1` the
  interaction of the point `0` with the background `−λ_1` is `½ · 6/5 − 3/2 = −9/10`; `d = 1`: the
  energy of `½1_{[−1,1]}` is `−2/3`, as in §1.2's energy-gap Check.
- Radial Coulomb with `v(r) = r²/2`: `w(r) = r^d`, `F(r) = r^d` on `[0, 1]`, the uniform ball of
  §1.2's Check `isGasEquilibrium_coulomb_ball`; with `d = 3` and `v(r) = r²/2 + 1/r` (`v(0) = +∞`):
  `w(r) = r³ − 1`, `r₀ = 1`, `R₀ = 2^{1/3}`, and `μ_V` is the shell `{1 ≤ |x| ≤ 2^{1/3}}` with
  `dF = 3r²dr`.
- Unbounded support: `d = 2`, `v(r) = ½log(1 + r²)`: `w(r) = r²/(1 + r²)`, `R₀ = ∞`, density
  `π⁻¹(1 + |x|²)^{−2}` on `ℝ²` and `c = 0` (by `t ↦ 1/t`, `∫₀^∞ log t · 2t(1 + t²)^{−2} dt = 0`).
- A field infinite beyond a radius: `d = 2`, `0 < α < 1`, `v(r) = ((1 − α)/(2α))log(1/(1 − r²))` on
  `[0, 1)`, `+∞` beyond (`ρ = 1`): `w(r) = ((1 − α)/α)r²/(1 − r²)`, `R₀ = √α`, density
  `(1 − α)/(πα(1 − |x|²)²)` on `{|x| ≤ √α}` and `c = −½ log α + ((1 − α)/(2α))log(1/(1 − α))`
  (`0.84126458…` at `α = 0.4`).
- Power fields: `d = 2`, `m ≥ 1`, `v(r) = (m/2)r^{2/m}`: `w(r) = r^{2/m}`, `R₀ = 1`, density
  `|x|^{2/m−2}/(mπ)` on the unit disc and `c = m/2`.
- Newton's theorem with `d = 3`: `|x|⁻¹ ∗ σ_η = min(|x|⁻¹, η⁻¹)`.
- Uniform disc and circles, `d = 2`: `∬ g dλ_R dλ_R = −log R + ¼`, so `E(λ_R) = ⅛ − ½ log R` with
  `V = 0`, and `E(σ_r) = −½ log r` (`b_2 = 0`).
- Circle and disc, `d = 2`, `s = 0`: `h^{σ_R}(x) = −log max(|x|, R)` (Newton's theorem) and
  `c = −log R`, which is AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials §1.4's
  `isEquilibriumMeasure_circleMeasure` for the circle and the closed disc of centre `0` and radius
  `R`, with `E = ½I`.
- Coulomb, `d = 3`, `V = |x|²`: `μ_V = |S²|⁻¹ΔV = 6/(4π)` on the ball of radius `(1/2)^{1/3}`, with
  Frostman constant `c = h^{μ_V}(0) = 3 · 2^{−2/3}`.
- Bounded density with `V = |x|²/2`: `ΔV = d`, `|S^{d−1}|⁻¹d = |B(0, 1)|⁻¹`, the uniform ball, so
  the bound is attained; with `d = 1`, `V = x²/2`: `½`, matching `½1_{[−1,1]}`.

### 1.6 The obstacle problem and the coincidence set

Let `V` be real-valued and continuous with (A1)–(A3), `μ_V` its equilibrium measure, `c` its
Frostman constant, `ψ = c − V` the **obstacle** and `ω = {ζ = 0} = {h^{μ_V} = ψ}` the coincidence
set ([S, §§2.3–2.4], pp. 42–49). A function `h ∈ H¹_loc(ℝ^d)` **solves the whole-space obstacle
problem** with obstacle `ψ` (`IsWholeSpaceObstacleSolution`) if `h ≥ ψ` q.e. and
`∫⟨∇h, ∇(v − h)⟩ ≥ 0` for every `v ∈ H¹_loc(ℝ^d)` with `v − h` of bounded support and `v ≥ ψ` q.e.
([S, (2.3.4)], p. 45); equivalently, for every `R > 0`, `h` minimizes `∫_{B_R}|∇v|²` among `v ≥ ψ`
with `v − h ∈ H¹₀(B_R)`. `V` is `C^{1,1}_loc` if it is `C¹` with locally Lipschitz gradient. Prove:

- **Coincidence set** (`IsGasEquilibrium.isCompact_coincidenceSet`): for `−2 < s < d`,
  `h^{μ_V} + V ≥ c` everywhere, `ω` is compact and `Σ ⊆ ω` ([S], pp. 46–47; the inclusion can be
  strict, at "shallow points").
- **The obstacle problem** (`IsGasEquilibrium.isWholeSpaceObstacleSolution`; for `V` of class
  `C^{1,1}_loc`, `IsGasEquilibrium.integral_inner_gradient_nonneg`): in the Coulomb case,
  `∇h^{μ_V} ∈ L²_loc` and `h^{μ_V}` solves the whole-space obstacle problem with obstacle `ψ` ([S,
  Proposition 2.15], p. 46, and p. 45). Solutions are not unique in this class (a constant
  `M ≥ sup ψ` is one); on each ball `B_R`, `h^{μ_V}` is the unique minimizer of the localized
  problem with its own boundary values, by strict convexity.
- **Optimal regularity** (`IsGasEquilibrium.isC11Loc_gasPotential`): in the Coulomb case, if `V` is
  `C^{1,1}_loc`, then `h^{μ_V}` is `C^{1,1}_loc`, and `h^{μ_V} + V = c` on `ω` ([S], p. 47, after
  Frehse [Fre72]).
- **Identification** (`IsGasEquilibrium.eq_withDensity_laplacian`): in the Coulomb case, if `V` is
  `C^{1,1}_loc`, then `ΔV ≥ 0` almost everywhere on `ω` and `μ_V = |S^{d−1}|⁻¹ΔV1_ω`, so that
  `|S^{d−1}|⁻¹∫_ω ΔV = 1` and `Σ` is the support of `ΔV1_ω` ([S, Proposition 2.15]).
- **Nondegeneracy and quadratic growth** (`IsGasEquilibrium.exists_effectivePotential_ge`,
  `IsGasEquilibrium.effectivePotential_le_sq_infDist`): in the Coulomb case, if `V` is `C^{1,1}_loc`
  and `ΔV ≥ λ > 0` almost everywhere on an open set `U`, then `sup_{B(x, r)} ζ ≥ λr²/(2d)` for every
  `x` in the closure of `{ζ > 0}` with `B(x, r) ⊆ U`; and for every compact `K` there is `C` with
  `ζ(x) ≤ C dist(x, ω)²` on `K` ([S, (2.5.21)] and the surrounding text, after [Caf98]).
- **The fractional obstacle problem** (`IsGasEquilibrium.fracObstacle`): for `d − 2 < s < d`,
  `h^{μ_V}` solves `min((−Δ)^{(d−s)/2}h, h − ψ) = 0` on `ℝ^d` in the following sense: `h^{μ_V} ≥ ψ`
  everywhere, `(−Δ)^{(d−s)/2}h^{μ_V} = κ_{d,s}μ_V ≥ 0` in the sense of distributions, `μ_V` is
  carried by `ω`, and `h^{μ_V}/g → 1` at infinity when `s > 0` ([S, (2.4.1)–(2.4.2)], p. 48).
  Equivalently (**thin obstacle problem**), the extension `H = h^{μ_V}` to `ℝ^{d+1}` satisfies
  `div(|y|^γ∇H) = 0` off `ω × {0}`, `H(·, 0) ≥ ψ`, and `−div(|y|^γ∇H) = c_{d,s}μ_V ⊗ δ₀ ≥ 0` is
  carried by `ω × {0}` ([S, §2.4.2], p. 48).

*Proof route.* Serfaty's ([S], pp. 46–47). Coincidence set: since `V` is continuous, §1.2's passage
from quasi-everywhere to everywhere gives `ζ ≥ 0` everywhere, so `ω = {ζ ≤ 0}` is closed by lower
semicontinuity of `h^{μ_V}`; the upper Frostman inequality and lower semicontinuity give `Σ ⊆ ω`;
§1.1's lower bounds on `g(x − y)` give `h^{μ_V} ≥ κ_s g − C` (`μ_V` has compact support), so (A2)
makes `ζ → +∞` and `ω` is bounded. The obstacle problem: `∇h^{μ_V} ∈ L²_loc` by §1.4's electric
energy, applied to `μ_V` if `s > 0` and to `μ_V − λ` with `λ` the uniform probability measure on a
ball if `s ≤ 0` (`∇h^λ` is explicit and locally bounded); for `v − h^{μ_V} = φ` smooth with compact
support, `∫⟨∇h^{μ_V}, ∇φ⟩ = |S^{d−1}|∫φ dμ_V ≥ 0`, since `h^{μ_V} = ψ` on `Σ` and `v ≥ ψ` q.e., and
`μ_V` charges no polar set (§1.2); the general `v` by density, with
`v_{ε,δ} = h + (v − h) ∗ η_ε + δχ_R`, which lies above `ψ` for `ε` small relative to `δ` ([S], p.
47). Optimal regularity, after [Fre72] and [PSU, Chapter 2]: `|S^{d−1}|μ_V ≤ (ΔV)₊` (§1.5's bounded
density, whose route applies to `V ∈ C^{1,1}_loc` with `ΔV` defined almost everywhere), so
`Δh^{μ_V} ∈ L^∞_loc` and `h^{μ_V} ∈ W^{2,p}_loc` for every `p < ∞` (PDE §5.7), hence `C^{1,α}_loc`;
then `u = h^{μ_V} − ψ ≥ 0` has `|Δu| ≤ M` near `ω` and `u = |∇u| = 0` on `ω`; at `x₀ ∈ ω` split
`u = u₁ + u₂` on `B(x₀, 2r)` with `u₁` harmonic, `u₁ = u` on the boundary, and `|u₂| ≤ CMr²`
(comparison with `M(4r² − |x − x₀|²)/(2d)`), so Harnack's inequality for the nonnegative harmonic
function `u₁ + CMr²` (PDE §3.3), with `u₁(x₀) ≤ CMr²`, gives `sup_{B(x₀, r)} u ≤ Cr²`, and
interior estimates for the harmonic function `h^{μ_V}` on `B(x, dist(x, ω))` bound `D²h^{μ_V}`
there. Identification: on `ω`, `h^{μ_V} = c − V` with both sides `C^{1,1}`, so `Δh^{μ_V} = −ΔV`
almost everywhere on `ω` (second derivatives of `W^{2,p}` functions agree almost everywhere on the
set where they coincide); off `ω`, `h^{μ_V}` is harmonic (`Σ ⊆ ω`); and `−Δh^{μ_V} = |S^{d−1}|μ_V`
(§1.1). Nondegeneracy (Caffarelli's lemma): for `x₁ ∈ {ζ > 0}`, `w = ζ − ζ(x₁) − λ|· − x₁|²/(2d)` is
subharmonic on `{ζ > 0} ∩ B(x₁, r)` (`Δζ = ΔV` there), `w(x₁) = 0`, and `w < 0` on `∂{ζ > 0}`, so by
the maximum principle `w ≥ 0` somewhere on `∂B(x₁, r)`; let `x₁ → x`. Quadratic growth: Taylor at
the nearest point of `ω`, where `ζ` and `∇ζ` vanish, with the `C^{1,1}` bound. The fractional
obstacle problem: `h^{μ_V} ≥ ψ` and `μ_V(ωᶜ) = 0` are the Frostman conditions upgraded as above
(§1.2, `V` continuous), and `(−Δ)^{(d−s)/2}h^{μ_V} = κ_{d,s}μ_V` is §1.4's fractional Laplacian of
the kernel; the thin form is §1.4's extension identity.

*Needs:* §§1.1, 1.2, 1.4, 1.5; CapacityAndFinePotentialTheory §1.1; PDE §§3.2, 3.3, 5.7; Mathlib
`LipschitzOnWith`, `ContDiff`, `InnerProductSpace.instLaplacian`,
`LipschitzWith.ae_differentiableAt`.

**Checks.**

- Circle law (`d = 2`, `V = |x|²/2`): `c = ½`, `ψ = ½ − |x|²/2`, `h^{μ_V} = ψ` on the unit disc and
  `−log|x|` outside, so `ω = Σ = B̄(0, 1)`, `ΔV = 2` and `|S¹|⁻¹ΔV1_ω = π⁻¹1_{B(0,1)}`; off the disc
  `ζ = −log|x| + |x|²/2 − ½ = (|x| − 1)² + O((|x| − 1)³)`, quadratic growth with constant `1`, and
  nondegeneracy holds with `λ = 2`.
- Shallow points: `d = 1`, `s = −1`, `V(x) = x²/2` for `|x| ≤ 1` and
  `V(x) = |x| − ½ + (|x| − 1)²(|x| − 2)²` for `|x| ≥ 1`, which is `C^{1,1}` and satisfies (A2): by
  the characterization `μ_V = ½1_{[−1,1]}`, with `h^{μ_V} = −(x² + 1)/2` on `[−1, 1]` and `−|x|`
  outside, `c = −½` and `ζ = (|x| − 1)²(|x| − 2)²` off `[−1, 1]`, so `ω = [−1, 1] ∪ {−2, 2}`
  strictly contains `Σ = [−1, 1]`, and `|S⁰|⁻¹ΔV1_ω = ½1_{[−1,1]}` almost everywhere. Without (A2),
  `V = x²/2` on `[−1, 1]` and `|x| − ½` outside gives the same `μ_V` and `ω = ℝ`, not compact.
- Fractional obstacle, `d = 1`, `s = 0` (`κ_{1,0} = π`): for the semicircle law of §1.2 (`V = x²/4`,
  `c = ½`), `(−Δ)^{1/2}h^{μ_V} = πμ_V = ½√(4 − x²)1_{|x|≤2}`, and `h^{μ_V} = ½ − x²/4` on `[−2, 2]`.

### 1.7 Thermal approximation of the equilibrium measure

Let `d ≥ 2`, `s = d − 2`, and `V` real-valued with (A1)–(A3), (A4) for every `θ > 2`, `V ∈ C²` ([S,
(2.5.18)]), the tail integrability of [S, (2.5.19)] at `θ = 2` (`∫_{|x|≥1} e^{−V} < ∞` for `d ≥ 3`;
`∫_{|x|≥1} (e^{−(V − log|x|)} + e^{−2(V − log|x|)}|x|log²|x|) < ∞` for `d = 2`), which gives it for
every `θ ≥ 2` since `V`, respectively `V − log|x|` near infinity, is bounded below, `ΔV ≥ α > 0` on
a neighbourhood of `Σ` ([S, (2.5.20)]), `∂Σ ∈ C^{1,1}`, in the form of the uniform interior and
exterior ball condition (there is `r > 0` such that every `x ∈ ∂Σ` lies on the boundary of a ball of
radius `r` contained in `Σ` and of one contained in the closure of `Σᶜ`), and
`ζ(x) ≥ α min(dist(x, Σ)², 1)` ([S, (2.5.22)]). Let `μ_θ` be the thermal equilibrium measure (§1.3),
identified with its density, and `c_θ` its constant. Prove ([S, Theorem 2.2], p. 55; [AS22, Theorem
1 and Remark 1.1]): there is `C` depending only on `V` and `d` such that for every `θ > 2` and
`x ∈ ℝ^d` (except in the expansion, whose constants also depend on `m`):

- **Tails** (`IsThermalEquilibrium.density_le_exp`): `0 < μ_θ(x) ≤ min(C, Ce^{−θ(V(x) − C)})` for
  `d ≥ 3`, and `≤ min(C, Ce^{−θ(V(x) − log max(1, |x|) − C)})` for `d = 2` ([S, (2.5.23)]; the
  logarithm only matters in the tail, as in [AS22, (3.9)]: with `log|x|` the bound would tend to `0`
  at the origin for `V = |x|²/2`, against the lower bound on the droplet).
- **Lower bound on the droplet** (`IsThermalEquilibrium.density_ge_of_mem_support`): `μ_θ(x) > C⁻¹`
  for `x ∈ Σ` ([S, (2.5.24)]).
- **Boundary layer** (`IsThermalEquilibrium.density_boundary_layer`): on a `θ`-independent
  neighbourhood of `Σ`, `exp(−Cθdist(x, Σ)² − C) ≤ μ_θ(x) ≤ exp(−θdist(x, Σ)²/C + C)` ([S,
  (2.5.25)]), with distinct coefficients of `θdist²`: one coefficient on both sides would force,
  through `−θ⁻¹log μ_θ` and the potential bound below, `ζ = dist(·, Σ)²/C` near `Σ`, which fails for
  the circle law (`ζ(x) = t + t²/2 − log(1 + t)` at `|x| = 1 + t`).
- **Potentials** (`IsThermalEquilibrium.abs_gasPotential_sub_le`):
  `|h^{μ_θ} − c_θ − h^{μ_V} + c| ≤ C/θ` on `ℝ^d`, hence `|c − c_θ| ≤ C/θ`, and
  `|∇h^{μ_V} − ∇h^{μ_θ}| ≤ C/√θ` ([S, (2.5.26)–(2.5.27)]; [AS22, Remark 1.1]).
- **Mass and entropy outside the droplet** (`IsThermalEquilibrium.measure_compl_support_le`):
  `μ_θ(Σᶜ) ≤ C/√θ` and `|∫_{Σᶜ} μ_θ log μ_θ| ≤ C/√θ` ([S, (2.5.28)–(2.5.29)]).
- **Expansion inside the droplet** (`IsThermalEquilibrium.abs_density_sub_le`): if moreover
  `V ∈ C^{2m,γ}` with `m ≥ 2`, `0 < γ ≤ 1`, let `f₀ = |S^{d−1}|⁻¹ΔV` and
  `f_{k+1} = |S^{d−1}|⁻¹ΔV + (θ|S^{d−1}|)⁻¹Δ log f_k`; then `f_k ∈ C^{2(m−k−1),γ}(Σ)`, and for every
  even `n ≤ 2m − 4`, every `0 ≤ γ′ ≤ γ`, every `θ` large enough depending on `m`, and every `x ∈ Σ`,
  with `dist(x, ∂Σ) ≥ Kθ^{−1/2}`, where `K ≥ 2` depends only on `V`, `d` and `m`, the derivatives of
  order at most `n` of `μ_θ − f_{m−2−n/2}` at `x` and the `γ′`-Hölder seminorm of its derivatives of
  order `n` on `B(x, θ^{−1/2})` are bounded by
  `C_mθ^{(n+γ′)/2}exp(−c_m log²(θdist(x, ∂Σ)²)) + C_mθ^{1+n−m+γ′/2}`, with positive constants
  `C_m, c_m` depending only on `V`, `d` and `m`, and not uniform in `m` ([S, (2.5.30)–(2.5.31)];
  [AS22, (6.11) and Proposition 6.1], whose printed form (2.5.31), (1.29), (6.4) puts this
  `x`-dependent bound on a norm over `Σ`: it is read at `x`, the form in which [AS22, §6] proves it
  by local Schauder estimates, iterating down to the scale `θ^{−1/2}` inside the droplet ([AS22,
  (6.7)–(6.11)]), and gives back the uniform bounds (2.5.33) on
  `{x ∈ Σ | dist(x, ∂Σ) ≥ θ^{ε−1/2}}`). The restriction is needed: for `d = 2`, `V = |x|²/2` and
  `|x| = 1 − 1/θ`, `θdist² = 1/θ` and the bound tends to `0`, while `μ_θ(x) ≤ e^{−a²/16}/π` for some
  `a > 0` and large `θ` (Newton's formula for the radial `log μ_θ` and the mass `≳ θ^{−1/2}` that
  the potential bound leaves in `{1 ≤ |x| ≤ 1 + θ^{−1/2}}`); in particular, for `m ≥ 3` (take
  `m = 3`, `n = γ′ = 0`), `μ_θ = |S^{d−1}|⁻¹ΔV + (θ|S^{d−1}|)⁻¹Δ log(|S^{d−1}|⁻¹ΔV) + O(θ⁻²)` well
  inside `Σ` ([S, (2.5.32)]). For `m = 2` the estimate controls only `μ_θ − f₀`, at order `θ⁻¹`.

*Proof route.* [AS22]'s, by maximum principles and elliptic regularity, without energy estimates.
The Euler–Lagrange equation of §1.3 gives `Δ log μ_θ = θ(|S^{d−1}|μ_θ − ΔV)`. A comparison principle
for the obstacle problem in the whole space ([AS22, Lemma 3.1]: continuous `v ≤ w` when
`min(−Δv, v − ψ) ≤ 0 ≤ min(−Δw, w − ψ)` and `v` grows more slowly than `w` relative to `g` at
infinity) compares `h^{μ_θ} − c_θ` with `h^{μ_V} − c` (§1.6) and bounds `m_θ = sup μ_θ` ([AS22,
Lemmas 3.2–3.3, Proposition 3.4]; [AS22, Lemma 3.1] is stated in `ℝ²`, and for `d ≥ 3` the
comparison is made inside the proofs of Lemma 3.2 and Proposition 3.4: first
`−C/θ ≤ h^{μ_θ} − c_θ − h^{μ_V} + c ≤ C log θ/θ`); radial barriers give `μ_θ ≥ η` inside `Σ` at
distance `≳ θ^{−1/2}` from `∂Σ`, using the interior balls ([AS22, §4, Lemma 4.1 and Proposition
4.2]); iterating with the exterior balls and (2.5.22) gives the optimal estimates ([AS22,
Proposition 5.1]). The expansion: `u = μ_θ/f_k − 1` solves the divergence-form equation
`div(∇u/(1 + u)) = θ|S^{d−1}|f_k u − ε_k`, with `ε_k = Δ log f_k − θ(|S^{d−1}|f_k − ΔV)` ([AS22,
(6.2), (6.5)]), uniformly elliptic where `u` is small; De Giorgi–Nash–Moser and Schauder estimates
(PDE §§5.3–5.4) on balls of radius `≍ θ^{−1/2}` give [AS22, Proposition 6.1].

*Needs:* §§1.3, 1.6; PDE §§3.2, 5.3, 5.4; Mathlib `Metric.infDist`, `HolderOnWith`.

**Checks.**

- `V = |x|²/2`: `ΔV = d`, `f_k = |B(0, 1)|⁻¹` for every `k` (`Δ log` of a constant vanishes), the
  uniform ball of §1.2; `V` is strictly convex, so (2.5.22) holds, and `∂Σ` is the unit sphere, with
  the ball condition for `r = 1`.
- Scaling of the boundary layer: with `θ = βN^{2/d}` (`s = d − 2`) the layer
  `θ^{−1/2} = β^{−1/2}N^{−1/d}` is the interparticle distance, the macroscopic rigidity scale of
  [S], p. 55.

### Dependencies

§1.1 uses RieszPotentialTheory §§1.1, 2.1, 4.1 and CapacityAndFinePotentialTheory §1.1. §1.2 uses
§1.1, RieszPotentialTheory §§3.2, 4.2, CapacityAndFinePotentialTheory §5.1 and Tau Ceti's arcsine
law. §1.3 uses §§1.1–1.2 and Tau Ceti's Kullback–Leibler lemmas. §1.4 uses §1.1 and
RieszPotentialTheory §§1.2, 2.1. §1.5 uses §§1.1–1.2, RieszPotentialTheory §3.1,
CapacityAndFinePotentialTheory §1.1, NewtonianPotentialAndKelvinTransform §4.1, Tau Ceti's Weyl
lemma, SpecialFunctionsHigherSpheres §1.2 and SpecialFunctionsHypergeometric §§1.1, 4.2, 6.1, 7.1.
§1.6 uses §§1.1, 1.2, 1.4, 1.5, CapacityAndFinePotentialTheory §1.1 and PDE §§3.2, 3.3, 5.7. §1.7
uses §§1.3, 1.6 and PDE §§3.2, 5.3, 5.4.

## Layer 2: leading order

### 2.1 Γ-convergence and minimizers

Let `−1 ≤ s < d` (`IsLeadingExponent`; the routes below use only §§1.1–1.3, never `s ≥ d − 2`) and
`V` real-valued. Extend `N⁻²H_N` to `P(ℝ^d)` by `F_N(μ) = N⁻²H_N(X_N)` if `μ = i_N(X_N)` (the value
does not depend on the ordering) and `+∞` otherwise ([S, (3.1.2)], p. 59). Prove, under (A1)–(A2):

- **Γ-convergence** (`tendstoGamma_gasHamiltonian`): `F_N` Γ-converges to `E` on `P(ℝ^d)` with the
  weak topology, in the sense of Tau Ceti's `TendstoGamma` ([S, Proposition 3.5], p. 59; [SZ,
  Proposition 2.8]).
- **Equicoercivity** (`equicoercive_gasHamiltonian`): `N⁻²H_N(X_N) ≤ C` implies tightness of the
  empirical measures ([S, Lemma 3.7], p. 61).
- **Minimizers** (`tendsto_empiricalMeasure_of_isMinOn`): under (A1)–(A3), empirical measures of
  minimizers of `H_N` converge weakly to `μ_V`, and `N⁻² min H_N → E(μ_V)` ([S, Theorem 3.1], p.
  62), by Tau Ceti's `TendstoGamma.tendsto_iInf` and uniqueness of `μ_V`.

*Proof route.* Write `H_N(X_N) = ∑_{i≠j}k(x_i, x_j) + ∑_i V(x_i)` with the symmetrized kernel
`k(x, y) = ½(g(x − y) + V(x) + V(y))`, bounded below by `−C` (§1.1's lower bounds for `s ≤ 0`, with
`κ_s = 1`, and (A2)), so `N⁻²H_N ≥ −C` and `E(μ) = ∬ k dμ dμ`. The liminf inequality:
`F_N(μ_N) ≥ ∬(k ∧ M) dμ_N dμ_N − (M + C)/N`, the diagonal carrying mass `1/N`, then weak convergence
of `μ_N ⊗ μ_N` (the truncated kernel `k ∧ M` is lower semicontinuous and bounded) and `M → ∞`. The
recovery sequence, by random sampling, in three steps. (i) Compactly supported `μ` with `E(μ) < ∞`:
then `∫V dμ < ∞` (`g` is bounded below on compact sets), `μ ⊗ μ` does not charge the diagonal when
`s ≥ 0`, and for `X_N` of law `μ^{⊗N}`, `E[N⁻²H_N(X_N)] = ((N − 1)/N)∬ k dμ dμ + N⁻¹∫V dμ → E(μ)`;
`μ̂_N → μ` weakly almost surely (the strong law of large numbers applied to a countable
convergence-determining family of bounded continuous functions), so for every `ε > 0`,
`P(μ̂_N ∈ B(μ, ε)) → 1`, and by Markov's inequality applied to `N⁻²H_N + C ≥ 0` some configuration
with `μ̂_N ∈ B(μ, ε)` has `N⁻²H_N ≤ (E[N⁻²H_N] + C)/P(μ̂_N ∈ B(μ, ε)) − C`. (ii) General `μ` with
`E(μ) < ∞`: `μ_R = μ(· | B(0, R))` tends weakly to `μ` and
`E(μ_R) = μ(B(0, R))^{−2}∬_{B(0,R)²} k dμ dμ → E(μ)` by monotone convergence applied to `k + C ≥ 0`.
(iii) A diagonal choice of `R → ∞` and `ε → 0` gives the recovery sequence. This needs neither the
continuity of `V` (which [SZ, Proposition 2.8, Step 2] uses) nor the large deviation lower bound
(from which [S], p. 59, extracts it), and step (ii) is needed because `∫V dμ` may be infinite when
`E(μ)` is finite (§1.2's minimality item).

*Needs:* §§1.1–1.2; Tau Ceti `TauCeti.TendstoGamma`, `TendstoGamma.tendsto_iInf`,
`TendstoGamma.isMinOn_of_tendsto`, `Equicoercive`; Mathlib `MeasureTheory.ProbabilityMeasure`,
`isCompact_closure_of_isTightMeasureSet`, `MeasureTheory.ProbabilityMeasure.continuous_prod`,
`MeasureTheory.Measure.pi`, `ProbabilityTheory.strong_law_ae`.

**Checks.**

- `d = 1`, `s = 0`, `V = x²/4`: `H_N = −∑_{i<j}log|x_i − x_j| + (N/4)∑x_i²`, whose unique minimizer
  (up to order) is `N^{−1/2}` times the zeros of the probabilists' Hermite polynomial `He_N`
  (Stieltjes' electrostatics, ZerosOfOrthogonalPolynomials §2.2,
  `Polynomial.hermite_equilibrium_iff`, after the scaling `x = N^{−1/2}y`), and their empirical
  measures tend to the semicircle law on `[−2, 2]`.
- `d = 1`, `s = −1`, `V = x²/2`: minimizers are equally spaced with gap `2/N` on
  `[−1 + 1/N, 1 − 1/N]`, whose empirical measures tend to `½1_{[−1,1]}`.

### 2.2 The large deviation principle

Assume `V` real-valued with (A1), (A2), and (A5) at `θ = βN^{1−s/d}` for all large `N` (eventually
along the sequence, not for every `θ ≥ 1`: for `d = 1`, `s = 0`, `V = 2 log(1 + |x|)`, `β = 2`, the
integrand of (A5) is comparable to `|x|^{ε−θ}` at infinity, so `ε = ½` works along `θ = 2N` while no
`ε > 0` works at `θ = 1`). Both principles state that the rate is good. Prove:

- **Low temperature** (`hasLDP_gasMeasure_of_tendsto_top`): if moreover `V` is continuous and
  `θ = βN^{1−s/d} → ∞`, the laws `i_N # P_{N,β}` on `P(ℝ^d)` satisfy a large deviation principle at
  speed `Nθ` with good rate `E − min E`, and `(Nθ)⁻¹ log Z_{N,β} → −min E` ([S, Theorem 3.3,
  (3.2.5)], p. 65; [SZ, Theorem 2.3]).
- **Fixed temperature** (`hasLDP_gasMeasure_of_fixed`): if `θ` is fixed, the same holds with good
  rate `E_θ − min E_θ`, and `(Nθ)⁻¹ log Z_{N,β} → −min E_θ` ([S, (3.2.6)]), without continuity.
- **Exchangeability** (`gasMeasure_map_perm`): `P_{N,β}` is invariant under every permutation of the
  coordinates.
- **Exponential deviations** (`exists_empiricalLaw_le_exp`): under the hypotheses of either
  principle, for every closed `F ⊆ P(ℝ^d)` not containing `μ_V`, respectively `μ_θ`, there is
  `c > 0` with `P_{N,β}(μ̂_N ∈ F) ≤ e^{−cNθ}` for all large `N`.
- **Law of large numbers** (`tendsto_empiricalMeasure_gasMeasure`): under the hypotheses of the
  corresponding principle, the empirical measure converges almost surely, along any coupling of the
  `P_{N,β}`, to `μ_V`, respectively `μ_θ`, when `∑_N e^{−δNθ} < ∞` for every `δ > 0`; and in
  probability in all cases.
- **Propagation of chaos** (`tendsto_marginal_gasMeasure`, `tendsto_marginal_of_exchangeable`): for
  exchangeable laws `P_N` on `E^N`, `E` Polish, whose empirical measures converge in probability to
  a deterministic `μ`, the `k`-dimensional marginals converge weakly to `μ^{⊗k}` for every fixed
  `k`; hence, under the hypotheses of the law of large numbers, the `k`-point marginals of `P_{N,β}`
  converge weakly to `μ_V^{⊗k}`, respectively `μ_θ^{⊗k}`.
- **The Ginibre gas** (`gasMeasure_eq_ginibreEigenvalueLaw`): for `d = 2`, `s = 0`, `β = 2` and
  `V = |x|²/2`, `P_{N,2}` is the law of the eigenvalues of the `N × N` complex Ginibre matrix scaled
  by `N^{−1/2}`, in uniformly random order (RandomMatrices §5.4's eigenvalue density); with the law
  of large numbers and the circle law of §1.2 this gives the almost sure convergence of the scaled
  spectral measure to `π⁻¹1_{B(0,1)}` along any coupling.
- **Partition function** (`gasPartitionFunction_lt_top`, `log_gasPartitionFunction_ge`): under (A4)
  with `θ`, `Z_{N,β} < ∞` once `βN^{1−s/d} ≥ θ` (so in both regimes), and for every probability
  density `ρ` with `E(ρ) < ∞` and finite differential entropy `S(ρ) = −∫ρ log ρ`,
  `log Z_{N,β} ≥ −NθE(ρ) + (θ/2)∬ g ρ ρ + NS(ρ)` ([S, (3.2.9)–(3.2.10)], the Jensen step of the
  lower bound).
- **Agreement with the β-ensembles** (`gasMeasure_eq_betaGasMeasure`): for `d = 1`, `s = 0`, the
  Gibbs measure of `N` points with potential `V` is Tau Ceti's `betaGasMeasure N β (2V)`, whenever
  `betaGasPartitionFunction N β (2V)` is positive, and `Z_{N,β}` is that partition function
  (Conventions, random-matrix normalization).

The continuity of `V` cannot be dropped at low temperature: `P_{N,β}` and `Z_{N,β}` see `V` only
Lebesgue-almost everywhere, while `E` sees it on singular measures. For `d = 2`, `s = 0`, `β = 1`,
`V = 0` on the segment `[−1, 1] × {0}` and `V = M + |x|²` elsewhere, `(Nθ)⁻¹ log Z_{N,β}` tends to
`−min E_{M+|·|²} ≤ −M + C` while `min E_V ≤ E_V(arcsine law on the segment) = ½ log 2` (§1.2's
arcsine law). Serfaty's proof uses `E_θ(μ_V) = E(μ_V) + O(θ⁻¹)` ([S, (3.2.14)]), which needs `μ_V`
of finite entropy.

*Proof route.* Serfaty's, after García-Zelada and Dupuis ([S], pp. 66–71): the lower bound by
Jensen's inequality against `μ^{⊗N}` for `μ` with a regular density, then, at low temperature,
approximation of any `μ` of finite energy by such densities with convergence of `E`, which uses the
continuity of `V` for `∫V dμ_k → ∫V dμ` (as in [SZ, Proposition 2.8, Step 2]); the upper bound from
the liminf inequality of §2.1, and at fixed `θ`, for the local bound at an arbitrary centre, by
tilting the reference `ρ` with bounded continuous functions and optimizing through the variational
formula of the relative entropy; exponential tightness from (A5) at low temperature, and at fixed
`θ` from that of the empirical laws of i.i.d. samples of `ρ` (LargeDeviations §6.2,
`isExponentiallyTight_empiricalLaw`, at speed `N`, hence `Nθ`), transferred to the gas by the
density bound [S, (3.2.19)] (Serfaty's appeal to Sanov's theorem on the complement of an entropy
sublevel, [S], p. 70, gives no decay: every empirical measure is singular to `ρ`, so that complement
has probability one); the conclusion by the weak principle from balls and exponential tightness.
The rates of LargeDeviations §1.2 are nonnegative, while the unnormalized measures
`exp(−βN^{−s/d}H_N) dX_N` can have mass `e^{cNθ}`, `c > 0` (for `d = 1`, `s = −1`,
`V = x²/2 − 1`, `H_N ≤ −N²/2` on the unit cube, so `Z ≥ e^{Nθ/2}` in either regime): with a
constant `C ≥ −min E` (respectively `−min E_θ`, finite by §§1.2–1.3), the measures
`e^{−CNθ}exp(−βN^{−s/d}H_N) dX_N` satisfy the principle with the nonnegative rate `E + C`
(respectively `E_θ + C`); `LargeDeviationPrinciple.normalize` passes from them to `P_{N,β}`, and
`LargeDeviationPrinciple.tendsto_log_measure_univ` gives `(Nθ)⁻¹ log Z_{N,β} − C → −min E − C`
(respectively `−min E_θ − C`), from which the shift is undone. The law of large numbers is
`LargeDeviationPrinciple.ae_tendsto_infEDist_zero` with the unique zero of the rate, and the
exponential deviations are the upper bound of the principle with `inf_F I > 0` (a good rate function
attains its infimum on a closed set, and vanishes only at `μ_V`, respectively `μ_θ`).
Exchangeability is the invariance of `H_N` and of Lebesgue measure under permutations. Propagation
of chaos: by Tau Ceti's finite de Finetti theorem
(`ExchangeableAt.tvDist_prefixLaw_sampleWithReplacement_le`) the total variation distance between
the `k`-point marginal and `E[μ̂_N^{⊗k}]` is at most `2·C(k, 2)/N = k(k − 1)/N` in Mathlib's
`tvDist` convention, and `E[μ̂_N^{⊗k}] → μ^{⊗k}` weakly by the continuity of `ν ↦ ν^{⊗k}` (iterating
`MeasureTheory.ProbabilityMeasure.continuous_prod`) and bounded convergence. The Ginibre gas: the
identification of densities, `exp(−2H_N) = ∏_{i<j}|x_i − x_j|² exp(−N∑|x_i|²)`, after the scaling
`z = N^{1/2}x` of RandomMatrices §5.4's density `∏_{i<j}|z_i − z_j|² exp(−∑|z_i|²)`. The partition
function: by (2.1.1) with `κ_s = 1`, `g(x − y) ≥ g₋(x) + g₋(y) − log 2`, so
`H_N ≥ N∑_i(V + g₋)(x_i) − ∑_i g₋(x_i) − N² log 2 ≥ N∑_i(V + g₋)(x_i) − N² log 2`, and `Z < ∞`
follows from (A4) at every `βN^{1−s/d} ≥ θ` since `V + g₋` is bounded below (a product of
one-variable integrals); the lower bound is
Jensen's inequality for `log ∫ e^{−F}ρ^{⊗N}` with `F = βN^{−s/d}H_N + ∑ log ρ(x_i)`, since
`E_{ρ^{⊗N}}[H_N] = N²E(ρ) − (N/2)∬ g ρ ρ`. Sanov's theorem is not used. The agreement is the
identification of the densities, `exp(−βH_N) = ∏_{i<j}|x_i − x_j|^β exp(−βN∑V(x_i))`.

*Needs:* §§1.2–1.3, 2.1; RandomMatrices §5.4; Tau Ceti `TauCeti.Probability.HasLDP`,
`IsGoodRateFunction`, `IsExponentiallyTight`, `TauCeti.Probability.betaGasMeasure`,
`betaGasPartitionFunction`, `TauCeti.differentialEntropy`,
`TauCeti.Probability.ExchangeableAt.tvDist_prefixLaw_sampleWithReplacement_le`; LargeDeviations §1.2
(`LargeDeviationPrinciple.normalize`, `LargeDeviationPrinciple.tendsto_log_measure_univ`,
`LargeDeviationPrinciple.ae_tendsto_infEDist_zero`), §§1.4–1.5 (weak principle from balls,
exponential tightness) and §6.2 (`isExponentiallyTight_empiricalLaw`); Mathlib
`ConvexOn.map_integral_le`.

**Checks.**

- `d = 1`, `s = 0`, `β = 1, 2`, Serfaty's `V = x²/4`: the principle is RandomMatrices §9.3's
  `gaussianEnsemble_spectralMeasure_ldp` for its `V = x²/2`: speed `βN²` with rate `E − min E` here,
  speed `n²` with rate `(β/2)(E_V − 3/4) = β(E − min E)` there, the same principle since `E_V = 2E`
  and `min E = 3/8` (Conventions); translating the semicircle by `1` costs `¼` in `E`, so the
  local rate at speed `N²` is `β/4`, hence `1/2` for `β = 2`: for neighbourhoods `U` of the
  translate, `N⁻² log P(μ̂_N ∈ U)` has `liminf` and `limsup` in `N` that tend to `−β/4` as `U`
  shrinks. A fixed `U` contains a translate by some `0 < t < 1`, of cost `t²/4`, so the
  neighbourhood must shrink after the limit in `N`.
- The Ginibre gas: the empirical measure concentrates on `π⁻¹1_{B(0,1)}`, in agreement with
  RandomMatrices §10.3's circular law.
- Propagation of chaos with `k = 1`: the one-point marginal is `E[μ̂_N]`, and the bound of the
  finite de Finetti theorem is `0`; for the Ginibre gas it tends to `π⁻¹1_{B(0,1)}`, by the law of
  large numbers and bounded convergence.
- For fixed `β`, `θ = βN^{1−s/d} → ∞` since `s < d`; the fixed-`θ` regime is `β = θN^{s/d−1} → 0`.
- Jensen bound for `d = 1`, `s = 0`, `V = x²/4`, `β = 2`, `ρ` the semicircle on `[−2, 2]`: with
  `E(ρ) = 3/8`, `∬ g ρ ρ = −∬ log|x − y| ρ ρ = 1/4` and `S(ρ) = log(2π) − ½`, the bound reads
  `log Z_{N,2} ≥ −(3/4)N² + N/4 + N(log(2π) − ½)`.

### 2.3 Exact laws of special linear statistics

Prove first, on a finite-dimensional real inner product space `F`:

- **Gaussian factor** (`gaussianFactor_of_invariant`): let `ρ > 0`, `u ∈ F` a unit vector and
  `Φ : F → [0, +∞]` measurable with `Φ(x + tu) = Φ(x)` for all `x` and `t ∈ ℝ`, and let `P` be the
  probability measure of density `Z⁻¹e^{−ρ|x|²/2}Φ(x)`, `0 < Z < ∞`. Then `⟨X, u⟩` has law
  `N(0, 1/ρ)` under `P` and is independent of `X − ⟨X, u⟩u`, which has, on `u^⊥`, the density
  proportional to `e^{−ρ|y|²/2}Φ(y)`; equivalently `P` is the image of `N(0, 1/ρ) ⊗ ν` under
  `(t, y) ↦ tu + y`.

Then let `n, d ≥ 1`, `V, W : ℝ^d → [0, +∞]` measurable and `P` the probability measure on `(ℝ^d)^n`
with density `Z⁻¹exp(−∑V(x_i))∏_{i<j}W(x_i − x_j)`, where `0 < Z < ∞`. Prove:

- **Gamma law** (`map_sum_eq_gammaMeasure`): if `V(λx) = λ^aV(x)` and `W(λx) = λ^bW(x)` for all
  `λ > 0` with `a > 0` and `b ≥ 0`, then `∑V(X_i)` has law `Gamma(nd/a + n(n − 1)b/(2a), 1)` under
  `P`.
- **Gaussian law and factorization** (`map_sum_eq_stdGaussian`, `indepFun_centreOfMass`): if
  `V = γ|·|²` with `γ > 0`, then `∑X_i` has law `N(0, (n/(2γ))I_d)`, and the projection
  `π(X) = n⁻¹(∑X_i)(1, …, 1)` on the diagonal is independent of `π^⊥(X) = X − π(X)`. This is the
  Gaussian factor along the unit vectors of the diagonal, one coordinate of `ℝ^d` at a time; it
  holds for any interaction invariant under the common translations, and for the ordered gases of
  §2.4 as well, since the chamber is invariant under these translations.
- **Gases** (`gasMeasure_map_sum_eq_gammaMeasure`, `gasMeasure_map_sum_eq_stdGaussian`): for `s = 0`
  and `n = N` points, `P_{N,β}` is `P` with `W = |·|^β` and `βNV` in place of `V`; so if `V ≥ 0` is
  homogeneous of degree `a > 0`, `βN∑V(x_i)` has law `Gamma(Nd/a + βN(N − 1)/(2a), 1)`, and if
  `V = γ|·|²`, `∑x_i` has law `N(0, (2βγ)⁻¹I_d)`, whatever `N`. In particular, for the β-Ginibre gas
  (`d = 2`, `V = |x|²/2`), `∑x_i ~ N(0, β⁻¹I₂)` and `∑|x_i|² ~ Gamma(N + βN(N − 1)/4, βN/2)` (shape,
  rate); for the real β-Hermite gas (`d = 1`, `V = x²/4`, Tau Ceti's `betaGasMeasure N β (x²/2)`),
  `∑x_i ~ N(0, 2/β)` and `∑x_i² ~ Gamma(N/2 + βN(N − 1)/4, βN/4)`. For general `s` and `V = γ|x|²`,
  the same factor gives `∑x_i ~ N(0, (n^{s/d}/(2βγ))I_d)` for the gas of `n` points.

*Proof route.* Gaussian factor: `|x|² = ⟨x, u⟩² + |x − ⟨x, u⟩u|²` and `Φ(x) = Φ(x − ⟨x, u⟩u)`, so
the density is a product in the orthogonal decomposition `F = ℝu ⊕ u^⊥` (Mathlib `OrthonormalBasis`,
`MeasureTheory.Measure.prod`). Gamma law: for `t > −1`, the substitution `x_i = (1 + t)^{−1/a}y_i`
(Mathlib `MeasureTheory.Measure.map_addHaar_smul`) gives
`∫e^{−t∑V}dP = (1 + t)^{−(nd/a + n(n−1)b/(2a))}`, the moment generating function of the Gamma law at
`−t` (Tau Ceti `mgf_id_gammaMeasure`), on an open interval around `0`, which determines the law
(Mathlib `MeasureTheory.Measure.ext_of_complexMGF_eq`, after analytic continuation of the moment
generating functions to a strip). Gaussian law: the translation `y_i = x_i + θ/(2γ)` leaves `W`
invariant and gives `∫e^{⟨θ, ∑x_i⟩}dP = e^{n|θ|²/(4γ)}`. Factorization: Pythagoras,
`|x|² = |π(x)|² + |π^⊥(x)|²`, and `x_i − x_j = π^⊥(x)_i − π^⊥(x)_j`, so the density is a product in
the orthogonal decomposition of `(ℝ^d)^n` into the diagonal and its complement. Gases: §2.2's
definitions, with `exp(−βH_N) = ∏_{i<j}|x_i − x_j|^β exp(−βN∑V(x_i))` for `s = 0`, and the scaling
of the Gamma law.

*Needs:* §2.2; Mathlib `ProbabilityTheory.gammaMeasure`, `ProbabilityTheory.stdGaussian`,
`MeasureTheory.Measure.map_addHaar_smul`, `MeasureTheory.Measure.ext_of_complexMGF_eq`,
`ProbabilityTheory.IndepFun`, `OrthonormalBasis`, `MeasureTheory.Measure.prod`; Tau Ceti
`TauCeti.Probability.mgf_id_gammaMeasure`, `TauCeti.Probability.betaGasMeasure`.

**Checks.**

- `β = 2`, `d = 2`, `V = |x|²/2`: `N∑|x_i|² ~ Gamma(N(N + 1)/2, 1)`.
- `n = 1`: `X ~ N(0, (2γ)⁻¹I_d)` and `γ|X|² ~ Gamma(d/2, 1)`, both by the formulas with `a = 2`.
- Means: `E∑|x_i|² = 2/β + (N − 1)/2` for the β-Ginibre gas and `E∑x_i² = 2/β + N − 1` for the real
  β-Hermite gas.
- The hypotheses `a > 0` and `0 < Z < ∞` of the Gamma law are needed. For `a = 0` there is no such
  `P`: the unnormalized density `D` satisfies `D(λx) ≥ D(x)` for `λ > 1` (as `b ≥ 0`), so
  `Z = λ^{nd}∫D(λy) dy ≥ λ^{nd}Z` forces `Z ∈ {0, ∞}`; the shape only diverges as `a ↓ 0` (in Lean,
  where `x/0 = 0`, `ha : 0 < a` is what excludes this case). For `V = 0` and `W = 1`, `Z = ∞`.

### 2.4 Functional inequalities for one-dimensional gases

Let `d = 1`, `−1 ≤ s < 1`, so that `g` is convex on `(0, +∞)` (`g″(u) = (s + 1)u^{−s−2}`), `n ≥ 1`
points, `β > 0`, and `V : ℝ → ℝ` `κ`-convex, `κ > 0` (`V − κx²/2` convex: Mathlib
`StrongConvexOn univ κ V`). The **ordered gas** `P^↓_{n,β}` (`orderedGasMeasure`) is the image of
`P_{n,β}` under the decreasing sort `x ↦ x ∘ Tuple.sortDesc x`, read on `EuclideanSpace ℝ (Fin n)`
(Conventions). Prove:

- **Ordered gas** (`orderedGasMeasure_eq`): `P^↓_{n,β}` has density `n!Z⁻¹e^{−U}` on the closed
  chamber `D = {x₁ ≥ ⋯ ≥ xₙ}` and `0` outside, with `U = βn^{−s}(∑_{i<j}g(x_i − x_j) + n∑V(x_i))`
  convex on `D` and `U − βn^{1−s}κ|x|²/2` convex on `D`; for `s = 0` it is the image under the
  decreasing sort of Tau Ceti's `betaGasMeasure n β (2V)` (§2.2's agreement).
- **Poincaré and logarithmic Sobolev inequalities** (`orderedGasMeasure_poincare`,
  `orderedGasMeasure_logSobolev`): `P^↓_{n,β}` satisfies Tau Ceti's `PoincareInequality C` and
  `LogSobolevInequality C` with `C = (βn^{1−s}κ)⁻¹`, by MarkovDiffusionOperators §9.2 (the
  Bakry–Émery criterion of [BGL], Chapters 4–5, for a strongly log-concave density on a convex
  domain, vanishing on its boundary or not).
- **Optimality for quadratic confinement**: if `V = κx²/2`, the linear functions `f(x) = λ∑x_i + c`
  attain equality in the Poincaré inequality and the functions `e^{λ∑x_i + c}` in the logarithmic
  Sobolev inequality.
- **Concentration**: for `F : EuclideanSpace ℝ (Fin n) → ℝ` `K`-Lipschitz and `r ≥ 0`,
  `P^↓_{n,β}(|F − ∫F| ≥ r) ≤ 2exp(−βn^{1−s}κr²/(2K²))`; in particular, for `f : ℝ → ℝ`
  `K`-Lipschitz, the linear statistic `L_n(f) = n⁻¹∑f(x_i)`, which is `K/√n`-Lipschitz and symmetric
  (so the bound holds for `P_{n,β}` too), satisfies
  `P(|L_n(f) − EL_n(f)| ≥ r) ≤ 2exp(−βn^{2−s}κr²/(2K²))`, and `x₁ = max_i x_i` satisfies the bound
  with `K = 1`.

*Proof route.* The density of `P^↓_{n,β}` is `n!` times the restriction of that of `P_{n,β}` to `D`,
since the diagonals are null and `P_{n,β}` is exchangeable (§2.2). On `D`, `x_i − x_j ≥ 0` for
`i < j` and `x ↦ g(x_i − x_j)` is convex as a convex function of a linear form, and `βn^{−s}·n∑V` is
`βn^{1−s}κ`-convex; so the density is `h · γ_ρ` with `h` log-concave and `ρ = βn^{1−s}κ`, and
MarkovDiffusionOperators §9.2's `logConcave_mul_gaussian_poincare` and
`logConcave_mul_gaussian_logSobolev` apply. Optimality: by §2.3's Gaussian factor along
`u = n^{−1/2}(1, …, 1)` (the chamber and `U − ρ|x|²/2` are invariant along `u`),
`⟨X, u⟩ ~ N(0, 1/ρ)`, and the tests depend on `⟨x, u⟩` only, with `|∇f| = |λ|√n` constant along the
fibres; the equality cases are those of `N(0, 1/ρ)`, Tau Ceti's
`poincareInequality_gaussianReal_zero_one` and `entropy_exp_half_sq_eq_two_energy_gaussianReal`
after scaling. Concentration: Tau Ceti's
`LogSobolevInequality.measureReal_abs_sub_integral_ge_le_of_lipschitzWith` with `C = 1/ρ`, and the
Cauchy–Schwarz bound `|L_n(f)(x) − L_n(f)(y)| ≤ Kn^{−1/2}|x − y|` in the Euclidean norm.

*Needs:* §§2.2–2.3; MarkovDiffusionOperators §9.2; Mathlib `Tuple.sortDesc`,
`Tuple.antitone_sortDesc`, `PiLp.volume_preserving_toLp`, `StrongConvexOn`,
`ProbabilityTheory.gaussianReal`; Tau Ceti `MeasureTheory.Measure.PoincareInequality`,
`MeasureTheory.Measure.LogSobolevInequality`,
`MeasureTheory.Measure.LogSobolevInequality.measureReal_abs_sub_integral_ge_le_of_lipschitzWith`,
`TauCeti.Probability.poincareInequality_gaussianReal_zero_one`,
`TauCeti.Probability.entropy_exp_half_sq_eq_two_energy_gaussianReal`.

**Checks.**

- `s = 0`, `V = x²/4`, `κ = 1/2`, so `ρ = βn/2` and `C = 2/(βn)`; with `f(x) = ∑x_i`, `Var f = 2/β`
  (§2.3) and `∫|∇f|² = n`, equality.
- `n = 1`: the gas is `∝ e^{−βV}` on `ℝ` with `ρ = βκ`; for `V = κx²/2` it is `N(0, 1/(βκ))`, whose
  optimal Poincaré and logarithmic Sobolev constants are `1/(βκ)`.
- The ordering cannot be dropped: for `s = 0`, `β ≥ 1` and `n ≥ 2` the unordered gas satisfies no
  Poincaré inequality, since smoothings of `sign ∏_{i<j}(x_i − x_j)` have variance near `1` and
  energy tending to `0` (the density vanishes like `dist^β` on the diagonals), while its symmetric
  functions satisfy the inequalities of the ordered gas.

### Dependencies

§2.1 uses §§1.1–1.2 and Tau Ceti's Γ-convergence. §2.2 uses §§1.2–1.3 and 2.1, RandomMatrices §5.4,
Tau Ceti's large deviation principles, β-gas, differential entropy and finite de Finetti theorem,
and LargeDeviations §§1.2, 1.4–1.5, 6.2. §2.3 uses §2.2's definitions and Tau Ceti's Gamma laws.
§2.4 uses §§2.2–2.3, MarkovDiffusionOperators §9.2 and Tau Ceti's Poincaré and logarithmic
Sobolev inequalities.

## Downstream consumers

- RandomMatrices §9.3 owns the one-dimensional β-ensemble large deviation principle; §2.2's case
  `d = 1`, `s = 0` agrees with it (Check), through the identification of the two Gibbs measures,
  §2.2's `gasMeasure_eq_betaGasMeasure`.
- DeterminantalPointProcesses and the Ginibre material of RandomMatrices are the determinantal case
  `β = 2` of the gas (`d = 1` and `d = 2`, `s = 0`); §2.2's `gasMeasure_eq_ginibreEigenvalueLaw` is
  the bridge for the Ginibre ensemble.

## Scope and ownership

This roadmap owns: the kernel family `g` for `−2 < s < d`, its conditional positive definiteness for
`−2 < s ≤ 0` in every dimension, its Laplacian identities, the spatial means, superharmonicity and
maximum principle of its potentials, mutual interactions and annulus means; the equilibrium problem
with an external field in the normalization of this roadmap for all `−2 < s < d`, after [BHS,
Chapter 4]: existence, uniqueness, weak confinement, the Frostman conditions with and without
confinement, the characterization by them, minimality over `P(ℝ^d)`, the energy gap, convexity, the
support bound, the passage from quasi-everywhere to everywhere, the symmetries and the arcsine law;
radial tools (radial measures, spheres, balls, Newton's theorem, radial Coulomb equilibria, the
polyharmonic case) and the bounded density of Coulomb equilibria; the thermal equilibrium measure;
the electric formulation of the Coulomb and Riesz energies (the Caffarelli–Silvestre extension, the
fractional Laplacian of the kernel and the Fourier form); the whole-space obstacle problem and the
fractional obstacle problem of the equilibrium measure, the coincidence set, the optimal regularity
of the potential, the identification `μ_V = |S^{d−1}|⁻¹ΔV1_ω`, nondegeneracy and quadratic growth;
the thermal approximation of the equilibrium measure; the Coulomb and Riesz gas Hamiltonian and
Gibbs measure in `ℝ^d`; the Γ-convergence of `N⁻²H_N`; the leading-order large deviation principle,
its exponential deviations and law of large numbers, exchangeability and propagation of chaos, the
free energy and Jensen bound for the partition function and the bridge to the Ginibre ensemble; the
exact laws of special linear statistics and the Gaussian factor; and the ordered one-dimensional
gases with their Poincaré and logarithmic Sobolev inequalities.

- **RieszPotentialTheory** owns the Riesz kernels with `s > 0` without external field: the energy
  principle, capacity, equilibrium measures and quasi-everywhere statements. The planar logarithmic
  theory of Saff and Totik (logarithmic capacity of general sets, weighted polynomials, problems on
  closed subsets of `ℂ` with fields other than those of §1.2) is outside this roadmap.
- **AsymptoticsAndPotentialTheoryOfOrthogonalPolynomials** owns, in its §§1.2–1.4, the logarithmic
  equilibrium measures of compact subsets of the plane without external field (existence, minimal
  energy, uniqueness, Fekete points, Frostman's theorem and the characterization) and those of the
  segment, the circle and the disc. The case `d = 2`, `s = 0`, `V = 0` on `K` and `+∞` off `K` of
  §1.2 is the same problem, with `E = ½I`; the planar segment of §1.2 and the circle and disc of
  §1.5 are stated here only as Checks agreeing with its §1.4. A consumer of the planar logarithmic
  problem without field cites that roadmap; one with a field or in another dimension cites this
  one, and field-free Riesz problems with `s > 0` are RieszPotentialTheory's. Neither roadmap
  supplies the other.
- **RandomMatrices** owns the β-ensembles in the matrix normalization (§§9.2–9.4), the Gaussian
  ensembles through their matrix models, the Ginibre eigenvalue density (§5.4) and the circular law,
  and the one-dimensional β-ensemble large deviation principle (§9.3); this roadmap proves the
  identification of the Gibbs measures and states the agreements, among them §2.2's case `d = 1`,
  `s = 0`, as Checks.
- **SpecialFunctionsHigherSpheres** and **SpecialFunctionsHypergeometric** own the polar-angle
  formula on spheres and the hypergeometric identities used in §1.5.
- **Tau Ceti** owns Γ-convergence (`TendstoGamma`, with the fundamental theorem), large deviation
  principles (`HasLDP`), exchangeability with the finite de Finetti theorem, and the arcsine and
  Gamma laws; **LargeDeviations** owns the general theory, including Sanov's theorem, which is not
  used.
- **MarkovDiffusionOperators** owns the Poincaré and logarithmic Sobolev inequalities of log-concave
  perturbations of Gaussian measures (§9.2), which §2.4 applies.
- **CapacityAndFinePotentialTheory** owns the classical minimum principle and superharmonic
  functions; **PDE** owns the Calderón–Zygmund, Harnack, maximum principle, De Giorgi–Nash–Moser and
  Schauder theory used in §§1.6–1.7; **NewtonianPotentialAndKelvinTransform** owns Newton's shell
  theorem.
- Outside this roadmap: the regularity of the free boundary `∂ω` (Caffarelli's `C^{1,α}` regularity
  near regular points, the structure of singular points and their genericity, which [S], pp. 43–44,
  cites from [Caf98] and Figalli, Ros-Oton and Serra), the growth rates at regular points of the
  fractional obstacle problem ([S, (2.4.3)], cited from [CSS08] and Ros-Oton), and Sakai's planar
  regularity theory; general interactions `W`; the case `θ → 0`; the modulated energy, its electric
  representation, monotonicity, lower bound and control of fluctuations, smeared charges and the
  discrepancy estimates ([S, Chapter 4]); the splitting formulas, the modulated Gibbs measure, the
  free energy bounds, concentration and localization, and the separation of minimizers ([S, Chapter
  5]: Lemmas 5.1–5.2 and 5.12, Theorems 5.1–5.4, Corollaries 5.5–5.6, 5.17 and 5.22); the commutator
  estimates and mean-field dynamics ([S, Chapter 6]); screening, local laws, the existence of the
  jellium free energy `f_d(β)`, next-order expansions and central limit theorems ([S, Chapters 7–10,
  Appendix A]); the jellium renormalized energy `W`, periodic configurations and the minimality of
  lattices, including `ℤ` in dimension one ([S, Chapter 11]); the lower bound by `W` and next-order
  asymptotics of minimizers ([S, Chapter 12]); the large deviation principle for empirical fields
  ([S, Chapter 13]); the hypersingular case `s ≥ d` ([BHS, Chapters 5–14]: discrete minimal energy,
  best packing, polarization), the case `s ≤ −2` ([BHS, Theorems 4.6.5–4.6.6], Björck);
  Ginzburg–Landau vortices ([SZ, Chapters 7–10]); and the dynamics and spectral theory of the
  diffusions associated with the gases.

## Exact supplier contracts

### From Mathlib

- `MeasureTheory.ProbabilityMeasure` and its weak topology,
  `MeasureTheory.ProbabilityMeasure.continuous_prod`, `isCompact_closure_of_isTightMeasureSet`,
  `MeasureTheory.Measure.map`.
- `InformationTheory.klDiv`; `fourier_gaussian_innerProductSpace`,
  `integral_rpow_mul_exp_neg_mul_rpow`; the divergence theorem
  `MeasureTheory.integral_divergence_of_hasFDerivAt_off_countable`.
- `ordinaryHypergeometric`, `MeasureTheory.Measure.toSphere`, `Complex.digamma`, for §1.5;
  `LinearIsometryEquiv`, for §1.2.
- `MeasureTheory.Measure.pi`, `ProbabilityTheory.strong_law_ae`, for §2.1.
- `circleAverage_log_norm_sub_const_eq_log_radius_add_posLog` (Newton's theorem for the logarithmic
  kernel in the plane), for §§1.1, 1.2 and 1.5.
- `InnerProductSpace.instLaplacian`, `Besicovitch.ae_tendsto_rnDeriv`, for §1.5;
  `FourierTransform.fourierCLM`, `MeasureTheory.charFun`, for §1.4;
  `LipschitzWith.ae_differentiableAt`, `LipschitzOnWith`, `Metric.infDist`, `HolderOnWith`, for
  §§1.6–1.7; `integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable`,
  `MeasureTheory.integral_fun_norm_addHaar`, for §1.4; `ConvexOn.map_integral_le`, for §2.2.
- `ProbabilityTheory.gammaMeasure`, `ProbabilityTheory.stdGaussian`,
  `MeasureTheory.Measure.map_addHaar_smul`, `MeasureTheory.Measure.ext_of_complexMGF_eq`,
  `ProbabilityTheory.IndepFun`, `OrthonormalBasis`, `MeasureTheory.Measure.prod`, for §2.3.
- `Tuple.sortDesc`, `Tuple.antitone_sortDesc`, `PiLp.volume_preserving_toLp`, `StrongConvexOn`,
  `ProbabilityTheory.gaussianReal`, for §2.4.

### From Tau Ceti

At the pinned revision:

- `TauCeti.TendstoGamma`, `TauCeti.Equicoercive`, `TendstoGamma.tendsto_iInf`,
  `TendstoGamma.isMinOn_of_tendsto` (`TauCeti/Topology/Semicontinuity/GammaConvergence.lean`).
- `TauCeti.Probability.HasLDP`, `IsGoodRateFunction`
  (`TauCeti/Probability/LargeDeviations/Basic.lean`), `IsExponentiallyTight`
  (`TauCeti/Probability/LargeDeviations/Weak.lean`).
- `TauCeti.Probability.betaGasWeight`, `betaGasPartitionFunction`, `betaGasMeasure`
  (`TauCeti/Probability/Distributions/BetaGas/Basic.lean`), for §2.2's agreement with the
  β-ensembles.
- `TauCeti.lowerSemicontinuous_klDiv_probabilityMeasure`,
  `TauCeti.isTightMeasureSet_setOf_klDiv_le`,
  `TauCeti.ofReal_integral_sub_log_integral_exp_le_klDiv`
  (`TauCeti/InformationTheory/KullbackLeibler/Variational.lean`), for §1.3.
- `TauCeti.differentialEntropy` (`TauCeti/InformationTheory/DifferentialEntropy/Basic.lean`), for
  §2.2's Jensen bound.
- `TauCeti.Probability.ExchangeableAt`, `ExchangeableAt.tvDist_prefixLaw_sampleWithReplacement_le`
  (`TauCeti/Probability/Exchangeability/Basic.lean`, `FiniteDeFinetti.lean`), for §2.2's propagation
  of chaos.
- `TauCeti.Probability.arcsineMeasure` (`TauCeti/Probability/Distributions/Arcsine/Basic.lean`), for
  §1.2's arcsine law; `TauCeti.Probability.mgf_id_gammaMeasure`
  (`TauCeti/Probability/Distributions/Gamma/Basic.lean`), for §2.3.
- `harmonicOnNhd_iff_weaklyHarmonicOn` (`TauCeti/Analysis/InnerProductSpace/Harmonic/Weyl.lean`),
  Weyl's lemma, for §1.5.
- `MeasureTheory.Measure.PoincareInequality`, `MeasureTheory.Measure.LogSobolevInequality`
  (`TauCeti/Probability/Concentration/Poincare/LogSobolev.lean`),
  `MeasureTheory.Measure.LogSobolevInequality.measureReal_abs_sub_integral_ge_le_of_lipschitzWith`
  (`TauCeti/Probability/Concentration/Poincare/Herbst.lean`),
  `TauCeti.Probability.poincareInequality_gaussianReal_zero_one`
  (`TauCeti/Probability/Concentration/Poincare/Gaussian/Basic.lean`),
  `TauCeti.Probability.entropy_exp_half_sq_eq_two_energy_gaussianReal`
  (`TauCeti/Probability/Concentration/Poincare/Gaussian/LogSobolevSharpness.lean`), for §2.4.

### From TauCetiRoadmap.RieszPotentialTheory

- §1.1: the spatial means of potentials ([L, Theorem 1.11]); §1.2: the Fourier transform of the
  kernel (§1.4); §2.1: `rieszEnergyDiff_nonneg`, `rieszEnergyDiff_eq_zero_iff`; §3.1: the
  equilibrium measure of a ball; §3.2: capacitability and the null sets of finite-energy measures
  (`capacity_eq_zero_iff_forall_measure`, `capacity_iUnion_eq_zero`); §4.1: subharmonicity of
  potentials and the first maximum principle (for the maximum principle of §1.1 with `s > 0`); §4.2:
  the domination principle (for §1.2's non-existence with `d − 2 < s`).

### From TauCetiRoadmap.RandomMatrices

- §5.4: the complex Ginibre eigenvalue density (§2.2's Ginibre gas); §9.3:
  `gaussianEnsemble_spectralMeasure_ldp`; §9.4: the semicircle law; §10.3: the circular law
  (Checks).

### From TauCetiRoadmap.MarkovDiffusionOperators

- §9.2: `logConcave_mul_gaussian_poincare`, `logConcave_mul_gaussian_logSobolev` (§2.4).

### From TauCetiRoadmap.ZerosOfOrthogonalPolynomials

- §2.2: `Polynomial.hermite_equilibrium_iff` (Check of §2.1).

### From TauCetiRoadmap.LargeDeviations

- §1.2: `LargeDeviationPrinciple.normalize`, `LargeDeviationPrinciple.tendsto_log_measure_univ`,
  `LargeDeviationPrinciple.ae_tendsto_infEDist_zero` (§2.2).
- §§1.4–1.5: the weak principle from balls and exponential tightness.
- §6.2: `isExponentiallyTight_empiricalLaw`, the exponential tightness of i.i.d. empirical laws on a
  Polish space (§2.2, fixed temperature).

### From TauCetiRoadmap.CapacityAndFinePotentialTheory

- §1.1: `IsSuperharmonicOn` and the minimum principle (on unbounded open sets as well).
- §5.1: the domination principle (§1.2's non-existence with `s = d − 2`).

### From TauCetiRoadmap.PDE

- §5.7: Calderón–Zygmund `W^{2,p}` estimates (§1.6's optimal regularity); §§3.2–3.3: maximum
  principles and Harnack inequalities (§§1.6–1.7); §§5.3–5.4: divergence-form Schauder estimates and
  De Giorgi–Nash–Moser (§1.7's expansion).

### From TauCetiRoadmap.SpecialFunctionsHigherSpheres

- §1.2: `sphereMeasure`, `integral_inner_sphereMeasure` (the polar-angle formula).

### From TauCetiRoadmap.SpecialFunctionsHypergeometric

- §§1.1, 6.1: Euler's integral; §4.2: `ordinaryHypergeometric_one`,
  `tendsto_gaussHypergeometric_one`; §7.1: the quadratic transformations.

### From TauCetiRoadmap.NewtonianPotentialAndKelvinTransform

- §4.1: `integral_newtonianKernel_sub_smul_sphere` (§1.5).

## References

- [S] S. Serfaty, *Lectures on Coulomb and Riesz gases*, 2024, arXiv:2407.21194.
- [L] N. S. Landkof, *Foundations of Modern Potential Theory*, Grundlehren der mathematischen
  Wissenschaften 180, Springer, 1972, [zbMATH 0253.31001](https://zbmath.org/?q=an:0253.31001).
- [SZ] S. Serfaty, *Coulomb Gases and Ginzburg–Landau Vortices*, Zurich Lectures in Advanced
  Mathematics, EMS, 2015, [zbMATH 1335.82002](https://zbmath.org/?q=an:1335.82002).
- [BHS] S. V. Borodachov, D. P. Hardin and E. B. Saff, *Discrete Energy on Rectifiable Sets*,
  Springer Monographs in Mathematics, Springer, 2019, [zbMATH
  1437.41002](https://zbmath.org/?q=an:1437.41002).
- [Dyd12] B. Dyda, *Fractional calculus for power functions and eigenvalues of the fractional
  Laplacian*, Fract. Calc. Appl. Anal. 15 (2012), 536–555, arXiv:1103.3387, [zbMATH
  1312.35176](https://zbmath.org/?q=an:1312.35176).
- [DOSW] P. D. Dragnev, R. Orive, E. B. Saff and F. Wielonsky, *Riesz energy problems with external
  fields and related theory*, Constr. Approx. 57 (2023), 1–43, arXiv:2104.03733, [zbMATH
  1516.31014](https://zbmath.org/?q=an:1516.31014).
- [BGL] D. Bakry, I. Gentil and M. Ledoux, *Analysis and Geometry of Markov Diffusion Operators*,
  Grundlehren der mathematischen Wissenschaften 348, Springer, 2014, [zbMATH
  1376.60002](https://zbmath.org/?q=an:1376.60002).
- [AS22] S. Armstrong and S. Serfaty, *Thermal approximation of the equilibrium measure and obstacle
  problem*, Ann. Fac. Sci. Toulouse Math. (6) 31 (2022), 1085–1110, arXiv:1912.13018, [zbMATH
  1528.82005](https://zbmath.org/?q=an:1528.82005).
- [CS07] L. Caffarelli and L. Silvestre, *An extension problem related to the fractional Laplacian*,
  Comm. Partial Differential Equations 32 (2007), 1245–1260, [zbMATH
  1143.26002](https://zbmath.org/?q=an:1143.26002).
- [Fre72] J. Frehse, *On the regularity of the solution of a second order variational inequality*,
  Boll. Un. Mat. Ital. (4) 6 (1972), 312–315, [zbMATH
  0261.49021](https://zbmath.org/?q=an:0261.49021).
- [Caf98] L. A. Caffarelli, *The obstacle problem revisited*, J. Fourier Anal. Appl. 4 (1998),
  383–402, [zbMATH 0928.49030](https://zbmath.org/?q=an:0928.49030).
- [PSU] A. Petrosyan, H. Shahgholian and N. Uraltseva, *Regularity of free boundaries in
  obstacle-type problems*, Graduate Studies in Mathematics 136, AMS, 2012, [zbMATH
  1254.35001](https://zbmath.org/?q=an:1254.35001).
- [CSS08] L. A. Caffarelli, S. Salsa and L. Silvestre, *Regularity estimates for the solution and
  the free boundary of the obstacle problem for the fractional Laplacian*, Invent. Math. 171 (2008),
  425–461, [zbMATH 1148.35097](https://zbmath.org/?q=an:1148.35097).
- D. García-Zelada, *A large deviation principle for empirical measures on Polish spaces:
  application to singular Gibbs measures on manifolds*, Ann. Inst. Henri Poincaré Probab. Stat. 55
  (2019), 1377–1401, [zbMATH 1466.60059](https://zbmath.org/?q=an:1466.60059).
