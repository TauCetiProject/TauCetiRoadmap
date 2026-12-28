# Roadmap: stochastic differential equations with jumps

**Summary.** A *jump stochastic differential equation* on `ℝ^d` is driven by `m` independent
Brownian motions `W` and a Poisson random measure `N` on `[0, ∞) × E` of intensity `ds ⊗ ν(dz)`,
both relative to one filtration:
`dX_t = b(X_{t−}) dt + σ(X_{t−}) dW_t + ∫_U F(X_{t−}, z) Ñ(dt, dz) + ∫_{Uᶜ} G(X_{t−}, z) N(dt, dz)`,
where `Ñ = N − ds ⊗ ν` compensates the jumps with marks in `U` and `ν(Uᶜ) < ∞`. The roadmap builds
the stochastic integral of predictable integrands against `Ñ` and the calculus of the processes it
produces, then the strong solutions of these equations and their Markov theory.

Headlines. (i) *The compensation formula*: for every nonnegative predictable integrand `H`,
`E ∫ H dN = E ∫ H ds dν`. (ii) *Itô's formula*: for `X` as above with predictable coefficients
and `f` of class `C²`, `f(X)` is again such a process, its jumps entering as an integral against
`N` of `f(X_− + φ) − f(X_−) − Df(X_−)φ`. (iii) *Strong solutions*: if
`|b(x) − b(y)|² + ‖σ(x) − σ(y)‖² + ∫ |F(x, z) − F(y, z)|² ν(dz) ≤ K|x − y|²` and
`∫ |F(0, z)|² ν(dz) < ∞`, the equation without the `G` term has, from every initial value
measurable at time `0`, a solution with càdlàg paths, unique up to indistinguishability, with an
explicit `L²` stability bound. (iv) *Markov
theory*: the solutions are Markov with transition kernels mapping bounded continuous functions to
continuous functions; for `f` of class `C²` with compact support, `f(X_t) − ∫_0^t Lf(X_s) ds` is a
martingale for the Lévy-type operator `L` of the equation; and for `dX = Φ(X_−) dZ` with `Z` a real
Lévy process of exponent `ψ` and `Φ` continuous, the symbol of `X` is `ψ(⟨Φ(x), ξ⟩)`.

It treats the equations driven by Poisson random measures that MarkovProcesses leaves aside. It
builds on SemimartingaleIntegration (Itô's formula with jumps, purely discontinuous martingales),
GeneralTheoryOfProcesses (optional sampling, Doob's inequality), StochasticCalculus,
LevyItoDecomposition and the library's Poisson random measures and Itô integral; a last short
layer, alone in using MarkovProcesses, identifies the generator with its Lévy-type operators and
the law of a solution with a solution of its martingale problem. Upstreamed from outside Lean
libraries: the compensation formula for finite `ν`, the square-integrable integral, and existence
for square-integrable initial values; the rest is new.

## Conventions

- Time is `ℝ≥0` with Lebesgue measure (the library's `TauCeti.nnvolume`). `(Ω, ℱ, P)` is a
  filtered probability space; existence theorems assume `ℱ` complete (every `P`-null set lies in
  `ℱ_0`), and the theorems that use SemimartingaleIntegration (§§1.5, 1.6, 3.3, 3.4, 4.1) assume
  also that `ℱ` is right-continuous.
- `E` is a measurable space, `ν` a σ-finite measure on it, `Λ = ds ⊗ ν` on `ℝ≥0 × E`. A *filtered
  Poisson random measure* (`IsFilteredPoissonRandomMeasure`) is a Poisson random measure `N` of
  intensity `Λ` in the library's sense whose counts of measurable subsets of `[0, t] × E` are
  `ℱ_t`-measurable and whose counts of measurable subsets of `(s, ∞) × E` together generate a
  σ-algebra independent of `ℱ_s`. `Ñ = N − Λ`.
- The *predictable* σ-algebra is Mathlib's `MeasureTheory.Filtration.predictable` on `ℝ≥0 × Ω`; an
  integrand `W(s, ω, z)` is predictable (`IsPoissonPredictable`) when it is measurable for the
  product of that σ-algebra with the σ-algebra of `E`. Its *energy* on `(0, t]` is
  `∫_{(0,t] × E} |W|² dΛ` (`poissonEnergy`), possibly infinite.
- An *elementary integrand* (`PoissonElementaryIntegrand`) is `∑_j ξ_j 1_{(s_j, u_j]} 1_{A_j}` with
  `ξ_j` bounded and `ℱ_{s_j}`-measurable and `ν(A_j) < ∞`; its compensated integral on `(0, t]` is
  `∑_j ξ_j (N((s_j ∧ t, u_j ∧ t] × A_j) − (u_j ∧ t − s_j ∧ t) ν(A_j))`, the count read as a real
  number (an infinite count, which has probability `0`, reads as `0`).
- `I` is a *compensated integral* of `W` (`IsCompensatedPoissonIntegral`) when `W` is
  predictable, almost every path of `I` is càdlàg, and for every `t` some elementary integrands
  approach `W` on `(0, t] × E` in energy, in probability, while their compensated integrals at `t`
  converge in probability to `I_t`. This mirrors the library's `IsItoIntegral`, which is the
  meaning of every Brownian integral here.
- States lie in `V = ℝ^d` with the Euclidean norm (`EuclideanSpace ℝ (Fin d)`), `d, m ≥ 0`;
  matrices `σ` are `d × m` with the Hilbert–Schmidt norm `‖σ‖² = ∑_{i,j} σ_{ij}²`. The Brownian
  motions `W^1, …, W^m` are each a filtered pre-Brownian motion for `ℱ`, and where a statement says
  so, an independent family with almost surely continuous paths (the library's
  `IsBrownianVector`).
- `X_{s−}` is the left limit (Mathlib's `Function.leftLim`), with `X_{0−} = X_0`. Vector integrals
  are integrals of coordinates.
- A *jump Itô process* (`IsJumpItoProcess`) with drift `β`, diffusion `σ`, compensated jumps `φ`
  on a measurable `U ⊆ E` and uncompensated jumps `γ` on `Uᶜ` is an adapted process with every
  path càdlàg such that, almost surely, for all `t` and every coordinate,
  `X_t = X_0 + ∫_{(0,t]} β ds + ∑_j ∫ σ_{·j} dW^j + ∫_{(0,t] × U} φ dÑ + ∫_{(0,t] × Uᶜ} γ dN`.
  A *solution* of the equation (`IsJumpSDESolution`) is a jump Itô process with
  `β_s = b(X_{s−})`, `σ_s = σ(X_{s−})`, `φ(s, z) = F(X_{s−}, z)`, `γ(s, z) = G(X_{s−}, z)`. Layers
  2–4 (except §3.4) take `U = E`: there is no `G` term.
- `(L_K)`, the Lipschitz condition with constant `K` (`IsJumpLipschitz`):
  `|b(x) − b(y)|² + ‖σ(x) − σ(y)‖² + ∫_U |F(x, z) − F(y, z)|² ν(dz) ≤ K|x − y|²` for all `x, y`,
  both sides read in `[0, ∞]`; so a negative `K` acts as `K = 0` and forces constant coefficients.
- Lean's integrals of non-integrable functions are `0`; every identity between integrals below
  states or implies the integrability it needs.

## Layer 1: Poisson stochastic integrals

### 1.1 Filtered Poisson random measures and the compensation formula

**Theorem** (`lintegral_lintegral_eq_of_measurable_predictable`). Let `N` be a filtered Poisson
random measure of intensity `Λ`, `ν` σ-finite, and `H : ℝ≥0 × Ω × E → [0, ∞]` predictable. Then
`E ∫ H dN = E ∫ H dΛ`. (Upstreamed for finite `ν` on `(0, T] × E`, see Scope; the σ-finite
case is proved here.)

- For predictable real `h` with `E ∫_{(0,t] × E} |h| dΛ < ∞` the identity holds for `h` on
  `(0, t] × E`, both sides finite, by splitting `h` into positive and negative parts.

*Needs:* Tau Ceti `TauCeti.Probability.IsPoissonRandomMeasure`; Mathlib
`MeasureTheory.Filtration.predictable`, `MeasureTheory.Measure.ext_of_generateFrom_of_iUnion`.

**Checks.**

- `H = 1_{(0,t] × A}` with `ν(A) < ∞`: both sides are `t ν(A)`.
- Predictability is needed. Let `ν(A) = 1`, `T_1` the time of the first point of `N` in
  `ℝ≥0 × A` (almost surely finite) and `H(s, ω, z) = 1_{s = T_1(ω)} 1_A(z)`, which is optional and
  not predictable. Then `∫ H dN = 1` almost surely, while `∫ H dΛ = 0`.

Route. For a set `C` of the product σ-algebra let `μ_1(C) = E N(C_ω)` and `μ_2(C) = E Λ(C_ω)`,
`C_ω` the section at `ω`; both are measures by monotone convergence. On the π-system of the sets
`{0} × F × A` (`F ∈ ℱ_0`) and `(s, t] × F × A` (`F ∈ ℱ_s`, `ν(A) < ∞`), which generates the
product σ-algebra because `ν` is σ-finite, they agree: `{0} × A` has intensity `0`, so its count
vanishes almost surely, and `E[1_F N((s, t] × A)] = P(F)(t − s)ν(A)` because the count of a subset
of `(s, ∞) × E` is independent of `ℱ_s`. The sets `[0, n] × Ω × A_k` with `A_k ↑ E`,
`ν(A_k) < ∞`, exhaust the space with finite `μ_2`-measure, so `μ_1 = μ_2`. Simple functions and
monotone convergence give the theorem.

### 1.2 The compensated integral of square-integrable integrands

**Theorem** (`exists_isCompensatedPoissonIntegral_of_lintegral_lt_top`). Let `ℱ` be complete and
`W` predictable with `E ∫_{(0,t] × E} |W|² dΛ < ∞` for every `t`. Then `W` has a compensated
integral `I` which is a martingale, with `E I_t² = E ∫_{(0,t] × E} |W|² dΛ`. (Poisat, §5.1,
Propositions 5.1–5.2 and Exercise 25; upstreamed, see Scope.)

*Needs:* §1.1; GeneralTheoryOfProcesses §2.1.

**Checks.**

- `W = 1_{(0, u] × A}` with `ν(A) < ∞`: `I_t = N((0, t ∧ u] × A) − (t ∧ u) ν(A)` and
  `E I_t² = (t ∧ u) ν(A)`, the variance of a Poisson count.

Route. For an elementary integrand the compensated integral is a càdlàg martingale and
`E I_t² = E ∫_{(0,t]} |K|² dΛ`: refine to one time grid with disjoint mark sets; the cross terms
vanish because future counts are independent of the present and centred, the diagonal terms are
Poisson variances. Elementary integrands are dense in the predictable `L²((0, t] × Ω × E)`: the
predictable rectangles generate the σ-algebra and have finite measure on `(0, t] × Ω × A_k`, so a
monotone class argument applies. The isometry extends the integral at each `t`, and Doob's
inequality (GeneralTheoryOfProcesses §2.1) along a subsequence with summable errors gives almost
sure uniform convergence on `[0, t]`, hence a càdlàg version, adapted because `ℱ` is complete. The
approximants converge in energy in `L¹`, hence in probability, as the definition asks.

### 1.3 Localization and uniqueness

**Theorem** (`exists_isCompensatedPoissonIntegral_of_ae_lt_top`). Let `ℱ` be complete and `W`
predictable with `∫_{(0,t] × E} |W|² dΛ < ∞` almost surely for every `t`. Then `W` has an adapted
compensated integral, and it is a local martingale. (Poisat, Remark 5.1, which cites Applebaum,
Theorem 4.2.12; proved here.)

**Theorem** (`IsCompensatedPoissonIntegral.ae_eq_of_isCompensatedPoissonIntegral`). Two
compensated integrals of the same integrand are indistinguishable. (Proved here.)

- *Lenglart bound*: a compensated integral `I` of `W` with energy `A_t` satisfies
  `P(|I_t| ≥ δ) ≤ ε/δ² + P(A_t ≥ ε)` for all `δ, ε > 0`.
- If `E ∫_{(0,t] × E} |W|² dΛ < ∞`, every compensated integral `J` of `W` satisfies
  `E J_t² = E ∫_{(0,t] × E} |W|² dΛ`, whether or not `ℱ` is complete.
- Compensated integrals are linear in `W`; a bounded `ℱ_s`-measurable factor of an integrand
  vanishing on `[0, s] × E` comes out of the integral; and for a stopping time `τ`, `I` stopped at
  `τ` is a compensated integral of `W 1_{(0, τ]}`.

*Needs:* §§1.1–1.2; GeneralTheoryOfProcesses §2.1; Mathlib `ProbabilityTheory.Locally`.

**Checks.**

- A local martingale that is not a martingale: `ν(A) = 1`, `Y` an `ℱ_0`-measurable standard
  Cauchy variable and `W = Y 1_{(0,1] × A}`. The energy is `Y²(t ∧ 1)`, finite, and
  `I_t = Y Ñ((0, t ∧ 1] × A)`; for `t > 0`, `E|I_t| = E|Y| · E|Ñ((0, t ∧ 1] × A)| = ∞`, since
  `Y` is independent of the counts after time `0`.

Route. *Lenglart bound.* For an elementary `K` with integral `M` and energy `A_t`, the process
`M² − A` is a martingale (same computation as in §1.2) and `A` is continuous, adapted and
increasing. With `τ = inf {s : A_s ≥ ε}`, optional sampling at `t ∧ τ` (GeneralTheoryOfProcesses
§2.1) gives `E M_{t∧τ}² = E A_{t∧τ} ≤ ε`, and `{τ ≤ t} = {A_t ≥ ε}`; hence
`P(|M_t| ≥ δ) ≤ ε/δ² + P(A_t ≥ ε)`. *Uniqueness.* Two approximating sequences of `W` differ by
elementary integrands whose energies tend to `0` in probability, so by the bound their integrals
at `t` differ by a quantity tending to `0` in probability: `I_t = J_t` almost surely for each `t`;
almost surely càdlàg paths that agree on the nonnegative rationals agree everywhere.
The Lenglart bound passes from the approximants to `I`. *Bullets.* Without completeness, the
construction of §1.2 still gives a compensated integral, possibly not adapted, with the isometry;
uniqueness transfers the isometry to `J`. Linearity and the factor rule hold for elementary
integrands and pass to the limit with uniqueness; the stopping rule is proved below.
*Existence.* The energy `E_t` is continuous and adapted; `τ_n = inf {t : E_t ≥ n}` increase to
`∞` almost surely, and `W 1_{(0, τ_n]}` has energy at most `n`, so §1.2 gives integrals `I^n`. For
`n ≤ n'`, `I^{n'}` stopped at `τ_n` is an integral of `W 1_{(0, τ_n]}` (for elementary integrands
and stopping times with finitely many values by computation; in general by approximating `τ_n`
from above and right continuity), hence indistinguishable from `I^n`. Set `I = I^n` on `[0, τ_n]`.
The approximants of `W 1_{(0, τ_n]}` with `n` large approximate `W` at `t` since
`P(τ_n ≤ t) → 0`, and the bound transfers the convergence of the integrals. The stopped processes
are the martingales `I^n`, so `(τ_n)` localizes `I`.

### 1.4 Compensated sums of integrable integrands

**Theorem** (`martingale_compensatedSum_and_ae_eq`). Let `W` be predictable with
`E ∫_{(0,t] × E} |W| dΛ < ∞` for every `t`. Then
`t ↦ ∫_{(0,t] × E} W dN − ∫_{(0,t] × E} W dΛ` is a martingale, and every compensated integral of
`W` is indistinguishable from it. (Proved here.)

*Needs:* §1.1, §1.3.

**Checks.**

- `ν` finite and `W = 1`: the compensated sum is `N((0, t] × E) − t ν(E)`.
- Integrability is needed. Let `E = (0, 1]`, `ν(dz) = z^{−2} dz` and `W(s, ω, z) = z`. The energy
  is `t`, so `W` has a compensated integral `I`, with `E I_t² = t`; but `∫ z dΛ = ∞` on
  `(0, t] × E` and `∫ z dN = ∞` almost surely, so both integrals of the formula are `0` and the
  identity `I_t = 0` fails for `t > 0`.

Route. *Martingale.* Both terms are integrable by §1.1 applied to `|W|`; adapted because counts of
the past are; for `F ∈ ℱ_s` apply §1.1 to the positive and negative parts of `1_F 1_{(s,t]} W`,
which are predictable. *Identification.* If `W` is bounded and vanishes off `(0, T] × A` with
`ν(A) < ∞`, elementary `K_k → W` in `L²` and so in `L¹` of the finite measure `Λ ⊗ P` there; the
identity holds for `K_k`, `E|∫ (K_k − W) dN| ≤ E ∫ |K_k − W| dΛ → 0` by §1.1, and the integrals
converge in `L²`. In general let `W_n = W 1_{|W| ≤ n} 1_{A_n}` with `A_n ↑ E`, `ν(A_n) < ∞`: the
compensated sums converge in `L¹` by §1.1 and dominated convergence, the energy of `W − W_n`
tends to `0` almost surely (the energy of `W` is almost surely finite because `I` exists), so the
integrals converge in probability by the Lenglart bound of §1.3. Both sides are càdlàg.

### 1.5 The compensated integral in semimartingale integration

Let `ℱ` satisfy the usual conditions. For `W` with finite mean energy, the compensated integral
`I` stopped at any fixed time `T` is a purely discontinuous square-integrable martingale
(SemimartingaleIntegration §2.4); for
`W` with almost surely finite energy, `I` is a semimartingale (SemimartingaleIntegration §3.1)
whose continuous martingale part is `0`. Almost surely, for all `t`, the jump of `I` at `t` is
`∫_{{t} × E} W dN`, the value of `W` at the point of `N` at time `t` if there is one and `0`
otherwise. For a locally bounded predictable real process `H`, the semimartingale integral of `H`
against `I` is indistinguishable from the compensated integral of `H W`. (Proved here.)

Not stated in `Suggested.lean`: its objects are SemimartingaleIntegration's.

*Needs:* §§1.1–1.3; SemimartingaleIntegration §2.4, §3.1, §4.4, §4.7, §8.3.

Route. The compensated integral of an elementary integrand is a square-integrable martingale of
finite variation, null at `0` (on each `(s_j, u_j] × A_j` there are finitely many points), so it
is purely discontinuous (SemimartingaleIntegration §8.3, target 3). Purely discontinuous
martingales form a closed subspace (§2.4 there), which contains the `L²` limit; stops of the
localized integral are purely discontinuous, so its continuous part vanishes (§8.3, targets 3 and
10).
*Jumps.* They are as stated for elementary integrands. For finite mean energy, along a subsequence
the integrals converge uniformly almost surely (Doob, §4.7 target 1 there), and by §1.1 applied to
`|K_k − W|²` the sum over the points of `N` in `(0, t] × E` of `|K_k − W|²` tends to `0` in `L¹`,
so along a further subsequence the jumps converge at every point. `N` has almost surely at most
one point at each time: on `ℝ≥0 × A_k` the points are finitely many on bounded intervals and have
distinct times, since `Λ({s} × A_k) = 0`. Localize for the general case. *Associativity.* For
elementary `H` and `W` both sides are the same finite sum; the semimartingale integral agrees with
the isometric integral for bounded `H` (§4.7, target 2), which is continuous in `H` for the
measure `ds ⊗ ν(W² dz) ⊗ P`, the predictable quadratic variation of `I` being the energy; extend
by the monotone class argument of §4.4 there and localize.

### 1.6 Itô's formula

**Theorem** (`IsJumpItoProcess.ito_formula`). Let `ℱ` satisfy the usual conditions, `W` be
independent Brownian motions with almost surely continuous paths, `U` measurable with
`ν(Uᶜ) < ∞`, `X` a jump Itô process with coefficients `β, σ, φ, γ`, `γ` predictable, and `f` of
class `C²`. Then there are an Itô integral `M^j` of `∑_i ∂_i f(X_{s−}) σ_{ij}(s)` against `W^j` for
each `j` and a compensated integral `K` of `1_U Df(X_{s−}) φ` such that, almost surely, for all `t`,
`f(X_t) = f(X_0) + ∫_{(0,t]} (Df(X_s) β_s + ½ ∑_{i,k} (σ_s σ_sᵀ)_{ik} ∂_{ik} f(X_s)) ds`
`+ ∑_j M^j_t + K_t + ∫_{(0,t] × U} (f(X_{s−} + φ) − f(X_{s−}) − Df(X_{s−}) φ) dN`
`+ ∫_{(0,t] × Uᶜ} (f(X_{s−} + γ) − f(X_{s−})) dN`,
both integrals against `N` converging absolutely. (Poisat, Theorem 5.1, in dimension one and with
the third term compensated; proved here through SemimartingaleIntegration.)

*Needs:* §1.1, §§1.3–1.5; SemimartingaleIntegration §3.1, §4.7, §8.2, §8.3, §9.2;
StochasticCalculus §3.3.

**Checks.**

- `d = 1`, no Brownian part, `E = U = {1}`, `ν = δ_1`, `φ = 1`, `β = 0`, `X_0 = 0`: `X_t = N_t − t`
  with `N_t` a Poisson process of rate `1`. For `f(x) = x²` the formula reads
  `X_t² = 2 ∫ X_{s−} dÑ_s + N_t`. On a path with a single point at time `1`, at `t = 2`:
  `X_2 = −1`, `∫ X_{s−} dÑ = X_{1−} − ∫_0^2 X_s ds = −1 − (−1) = 0`, and `0 + 1 = 1 = X_2²`.
- `f` affine: the jump terms vanish and the formula is the equation of `X` multiplied by `Df`.

Route. `X` is a semimartingale (SemimartingaleIntegration §3.1): the drift and the large-jump sum
(finitely many points on bounded intervals, `ν(Uᶜ) < ∞`) have finite variation, the other terms
are local martingales (§1.3, the library's Brownian integral). Apply SemimartingaleIntegration
§9.2 in the standard basis. *Brackets:* by §8.3, target 9, and polarization,
`[X^i, X^k] = ⟨X^{c,i}, X^{c,k}⟩ + ∑_{s ≤ ·} ΔX^i_s ΔX^k_s`; by §8.3, target 10, and §1.5 the
continuous part of `X` is its Brownian part, and `⟨∫ σ_{i·} dW, ∫ σ_{k·} dW⟩ = ∫ (σσᵀ)_{ik} ds`
(StochasticCalculus §3.3, with `⟨W^j, W^l⟩ = δ_{jl} t` by independence). The jump half of the
bracket term cancels the term `½ D²f(ΔX, ΔX)` of the jump correction of §9.2. *First order:* the
integral of `Df(X_−)` against `X` splits into the Stieltjes integral against the drift
(`X_s = X_{s−}` off a countable set), the Brownian integrals (the library's integral is
SemimartingaleIntegration's, by §4.7 target 2 for bounded integrands and localization), the
compensated integral of `Df(X_−)φ` (§1.5, associativity, `Df(X_−)` being locally bounded and
predictable) and the Stieltjes integral against the large-jump sum. *Jumps:* `ΔX_s` is `φ(s, z)`
or `γ(s, z)` at a point `(s, z)` of `N` (§1.5) and `0` at other times. The points of `(0, t] × U`
with `|φ| > 1` are almost surely finitely many (their mean number, after localizing the energy, is
finite by §1.1), and for `|φ| ≤ 1` the integrand is at most
`½ sup_{|y − X_{s−}| ≤ 1} ‖D²f(y)‖ |φ|²`, whose integral against `N` is finite (§1.1 again). The
term `−Df(X_−)γ` cancels the Stieltjes integral against the large-jump sum.

### Dependencies

§1.1 uses the library only. §1.2 uses §1.1 and GeneralTheoryOfProcesses §2.1; §1.3 uses §§1.1–1.2
and GeneralTheoryOfProcesses §2.1; §1.4 uses §1.1 and §1.3. §1.5 uses §§1.1–1.3 and
SemimartingaleIntegration §2.4, §3.1, §4.4, §4.7, §8.3. §1.6 uses §1.1, §§1.3–1.5,
SemimartingaleIntegration §3.1, §4.7, §8.2, §8.3, §9.2 and StochasticCalculus §3.3.

## Layer 2: strong solutions

In this layer `U = E`, there is no `G` term, and `ℱ` is complete where existence is claimed.

### 2.1 Existence for square-integrable initial values

**Theorem** (`exists_isJumpSDESolution_of_memLp`). Let `W^1, …, W^m` be filtered pre-Brownian
motions with almost surely continuous paths, `(L_K)` hold, `F` be jointly measurable and
`∫ |F(0, z)|² ν(dz) < ∞`. For every square-integrable `ℱ_0`-measurable `ξ` there is a solution
`X` with `X_0 = ξ`. (Poisat, Theorem 6.1 with the proof of §6.2 and the appendix, for `d = 1` and
the jump terms; upstreamed, see Scope.)

*Needs:* §§1.2–1.3; GeneralTheoryOfProcesses §2.1; Tau Ceti
`TauCeti.BrownianIntegrable.exists_isItoIntegral`, `TauCeti.Probability.IsItoIntegral.eLpNorm_eq`.

**Checks.**

- `b = σ = F = 0`: `X_t = ξ`.
- `d = 1`, `σ = 0`, `b = 0`, `E = {1}`, `ν = δ_1`, `F(x, 1) = x`: the solution is
  `X_t = ξ 2^{N_t} e^{−t}`, which doubles at each point of the Poisson process `N_t` and solves
  `dX = −X dt` between them.
- The hypothesis `∫ |F(0, z)|² ν(dz) < ∞` is needed: for `E = (0, 1]`, `ν(dz) = z^{−3} dz` and
  `F(x, z) = z`, `(L_K)` holds with `K = 0`, but the integrand `z` has infinite energy on every
  `(0, t] × E`, `t > 0`, so it has no compensated integral and there is no solution.

Route. Growth (replacing `K` by `max(K, 0)`):
`|b(x)|² + ‖σ(x)‖² + ∫ |F(x, ·)|² dν ≤ 2K|x|² + 2c_0`, with
`c_0 = |b(0)|² + ‖σ(0)‖² + ∫ |F(0, ·)|² dν`. Picard iterates `Y^0 = ξ`,
`Y^{n+1} = ξ + ∫ b(Y^n_−) ds + ∫ σ(Y^n_−) dW + ∫ F(Y^n_−, z) Ñ(ds, dz)` are adapted and càdlàg with
`E sup_{s ≤ t} |Y^n_s|² < ∞` (the integrands are predictable, `Y^n_−` being left-continuous and
adapted, with finite mean energy by growth; §1.2 and the library's integral). With
`y_n(t) = E sup_{s ≤ t} |Y^n_s − Y^{n−1}_s|²`, Cauchy–Schwarz for the drift, Doob's inequality
(GeneralTheoryOfProcesses §2.1) and the isometries give
`y_{n+1}(t) ≤ 3(t + 4m + 4)K ∫_0^t y_n(s) ds` (with `K ≥ 0`, as above):
`t` from the drift, `4m` from the Brownian
integrals (the square of a sum of `m` of them is at most `m` times the sum of their squares, and
Doob's inequality contributes `4`), `4` from the jumps. So, with `c = 3(T + 4m + 4)K`,
`y_n(T) ≤ C (c T)^{n−1}/(n − 1)!`. Chebyshev and Borel–Cantelli give almost sure uniform
convergence on `[0, T]` to a càdlàg limit, adapted since `ℱ` is complete; the same
estimates pass the equation to the limit (Poisat, (A.53)–(A.65)).

### 2.2 Stability and pathwise uniqueness

**Theorem** (`lintegral_iSup_sq_sub_le`). Let `W` be independent filtered pre-Brownian motions
with almost surely continuous paths, `(L_K)` hold with `K ≥ 0`, and `X`, `Y` be solutions with
`X_0 − Y_0` square integrable. Then
`E sup_{s ≤ T} |X_s − Y_s|² ≤ 4 exp(4(T + 4)KT) E|X_0 − Y_0|²` for every `T`. In particular two
solutions with the same initial value are indistinguishable, whatever the initial value. (Proved
here; Poisat, (A.68)–(A.69), argues without localization.)

- If `X_0` is square integrable, `E sup_{s ≤ T} |X_s|² < ∞`.

*Needs:* §§1.2–1.3; GeneralTheoryOfProcesses §2.1; Tau Ceti
`TauCeti.Probability.IsItoIntegral.eLpNorm_eq`, `TauCeti.Probability.IsItoIntegral.stoppedProcess`.

**Checks.**

- `K = 0`: the coefficients are constant, `X − Y` is constant in time, and the bound reads
  `E|X_0 − Y_0|² ≤ 4 E|X_0 − Y_0|²`.
- `K ≥ 0` is needed: with `K = −1` the condition forces constant coefficients, `X − Y` is constant,
  and for `T = 1` the bound `4e^{−20} E|X_0 − Y_0|²` is smaller than `E|X_0 − Y_0|² > 0`.
- The Lipschitz condition is needed for uniqueness: `d = 1`, `σ = F = 0`, `b(x) = 2|x|^{1/2}`,
  `X_0 = 0`; both `X = 0` and `X_t = t²` solve the equation.

Route. Let `D = X − Y` and `τ_R = inf {t : |X_t| ∨ |Y_t| > R}`, so `|X_{s−}|, |Y_{s−}| ≤ R` for
`0 < s ≤ τ_R`. The stopped difference `D_{t ∧ τ_R}` is `D_0` plus the integrals of the coefficient
differences times `1_{(0, τ_R]}` (stopping identities of §1.3 and of the library's integral), whose
energies are at most `4KR²t`; so `φ_R(t) = E sup_{s ≤ t} |D_{s ∧ τ_R}|²` is finite (if `τ_R = 0`
the integrals vanish). From `|a_1 + ⋯ + a_4|² ≤ 4 ∑ |a_i|²`, Cauchy–Schwarz for the drift, Doob's
inequality and the isometries (independence of the `W^j` makes the Brownian isometry use
`‖σ‖²`), and `(L_K)` applied once to the three coefficient differences,
`φ_R(t) ≤ 4E|D_0|² + 4(T + 4)K ∫_0^t φ_R(s) ds` for `t ≤ T`. Gronwall's inequality gives
`φ_R(T) ≤ 4 e^{4(T + 4)KT} E|D_0|²`; as `R → ∞`, `τ_R → ∞` (càdlàg paths are bounded on bounded
intervals) and monotone convergence concludes. The moment bound: the same argument for `X` with the
growth bound of §2.1.

### 2.3 Arbitrary initial values

**Theorem** (`existsUnique_isJumpSDESolution`). Under the hypotheses of §2.1, for every
`ℱ_0`-measurable `ξ` there is a solution with `X_0 = ξ`, and two solutions with initial value `ξ`
are indistinguishable. No moment of `ξ` is assumed. (Proved here, by the truncation of
StochasticCalculus §9.1 for Brownian equations.)

*Needs:* §1.3, §§2.1–2.2; Tau Ceti `TauCeti.Probability.IsItoIntegral.indicator_Ioi_bdd_mul`,
`TauCeti.LocallyBrownianIntegrable.exists_isItoIntegral`.

**Checks.**

- `b = σ = F = 0` and `ξ` standard Cauchy: `X_t = ξ` is the solution, although `ξ` is not
  integrable.

Route. Bounded `ℱ_0`-measurable factors commute with the integrals (§1.3 and the library). For
`A_k = {|ξ| ≤ k}`, `1_{A_k}(X − Y)` satisfies the stopped estimate of §2.2 with initial value
`0`, so `X = Y` on `A_k`; let `k → ∞`. (The `W^j` need not be independent here: bound the square
of a sum of `m` Brownian integrals by `m` times the sum of their squares, as in §2.1; only the
constant changes.) For existence let `X^k` solve from `ξ 1_{A_k}` (§2.1). On
`A_k`, `X^k` and `X^{k'}` (`k ≤ k'`) agree, so `X = lim X^k` exists, is eventually equal to `X^k`
on `A_k`, and is adapted and càdlàg after modification on a null set. The integrands
`F(X_−, ·)` and `σ(X_−)` have almost surely finite energy (on `A_k` they are those of `X^k`), so
their integrals exist (§1.3 and the library's localized Brownian integral). These agree with the
integrals of `X^k` on `A_k`, because the integrands agree there and the factor `1_{A_k}` comes
out; the exceptional sets form a countable union.

### Dependencies

§2.1 uses §§1.2–1.3 and GeneralTheoryOfProcesses §2.1; §2.2 uses §§1.2–1.3 and
GeneralTheoryOfProcesses §2.1; §2.3 uses §1.3 and §§2.1–2.2.

## Layer 3: Markov theory

In §§3.1–3.3, `U = E` and there is no `G` term.

### 3.1 The Markov property

**Theorem** (`exists_markovKernels`). Let `ℱ` be complete, `W` independent Brownian motions with
almost surely continuous paths, `N` a filtered Poisson random measure, and suppose that the noise
has independent future (`HasIndepFuture`): for every `s`, the increments of `W` after `s` and the
counts of `N` in `(s, ∞) × E` together generate a σ-algebra independent of `ℱ_s`. Let `(L_K)`
hold, `F` be jointly measurable and `∫ |F(0, z)|² ν(dz) < ∞`. Then there are Markov kernels
`κ_{s,u}` on `ℝ^d` (`s ≤ u`) with `κ_{s,s}` the identity and
`κ_{s,u} = κ_{s,r} κ_{r,u}` (first `κ_{s,r}`) for `s ≤ r ≤ u`, such that
`x ↦ ∫ f dκ_{s,u}(x, ·)` is continuous for bounded continuous `f`, and every solution `X`
satisfies `E[f(X_u) | ℱ_s] = ∫ f dκ_{s,u}(X_s, ·)` almost surely for bounded Borel `f`. (Proved
here.)

*Needs:* §1.3, §§2.1–2.3; Tau Ceti `TauCeti.Probability.IsItoIntegral.mono_filtration`.

**Checks.**

- `σ = F = 0`, `b = c` constant: `κ_{s,u}(x, ·) = δ_{x + (u − s)c}`.
- The equation of the second Check of §2.1: `κ_{0,t}(x, ·)` is the law of `x 2^{N_t} e^{−t}`, of
  mean `x e^{−t} E 2^{N_t} = x`.

Route. *Start at time `s`.* The shifted noise `W_{s+·} − W_s` and `N` restricted to
`(s, ∞) × E` and shifted by `s`, with the completed filtration `𝒢` it generates, is again a noise
of the same kind (its future after `u` is part of the original future after `s + u`, independent of
`ℱ_{s+u} ⊇ 𝒢_u`). §2.3 gives a solution `Y^{s,x}` for `𝒢` from each `x`; shifting the grids of the
approximating integrands by `s` shows that `Y^{s,x}_{· − s}` solves the equation on `[s, ∞)` for
`ℱ` (for the Brownian integrals, with the library's `mono_filtration`). It is a function of the
future noise, so independent of `ℱ_s`. *Substitution.* For `ℱ_s`-measurable `η` with countably many
values `x_k`, `∑_k 1_{η = x_k} Y^{s,x_k}` solves from time `s` with value `η` (factors `1_{η = x_k}`
come out of integrals after `s`), so `E[f(Y^{s,η}_u) | ℱ_s] = g(η)` with `g(x) = E f(Y^{s,x}_u)`.
By §2.2 for the shifted noise and `𝒢`, `Y^{s,y}_u → Y^{s,x}_u` in `L²` as `y → x`, so `g` is
continuous for bounded continuous `f`; approximating an arbitrary `ℱ_s`-measurable `η` uniformly
by countably-valued ones and using §2.2 again gives `E[f(Y^{s,η}_u) | ℱ_s] = g(η)`. *Conclusion.*
The shifted noise is also a noise for the complete filtration `ℱ'_t = ℱ_{s+t}`, for which
`X_{s+·}` and the shift of `Y^{s,X_s}` are solutions from the same initial value; by §2.3 for
`ℱ'`, `X` equals `Y^{s,X_s}` on `[s, ∞)`. Let `κ_{s,u}(x, ·)` be the law of `Y^{s,x}_u`,
weakly continuous in `x`, hence a Markov kernel; a monotone class argument passes from bounded
continuous to bounded Borel `f`. Chapman–Kolmogorov follows from the Markov property of
`Y^{s,x}` at time `r`.

### 3.2 Vanishing at infinity

**Theorem** (`tendsto_cocompact_integral_comp_isJumpSDESolution`). Let `b` and `σ` be bounded and
`∫ |F(x, z)|² ν(dz) ≤ C < ∞` for all `x`, and let `X^x` be a solution with `X^x_0 = x` for each `x`.
Then for every `u` and every continuous `f` vanishing at infinity, `E f(X^x_u) → 0` as
`|x| → ∞`. (Proved here; compare Schilling–Schnurr, Corollary 3.3, stated there for bounded
coefficients of equations driven by a Lévy process.)

*Needs:* §§1.2–1.3; Tau Ceti `TauCeti.Probability.IsItoIntegral.eLpNorm_eq`.

**Checks.**

- Boundedness is needed (Schilling–Schnurr, Remark 3.4). `d = 1`, `σ = 0`, `E = {1}`, `ν = δ_1`,
  `b(x) = −x`, `F(x, 1) = −x`: the equation is `X = x − ∫ X_{s−} dN_s`, and `X^x` stays at `x`
  until the first point of the Poisson process, then jumps to `0` and stays there. So
  `E f(X^x_t) = e^{−t} f(x) + (1 − e^{−t}) f(0)`, which tends to `(1 − e^{−t}) f(0) ≠ 0` when
  `f(0) ≠ 0`. Here `b` is unbounded and `∫ |F(x, ·)|² dν = x²`.

Route. `X^x_u − x` is the sum of a drift integral bounded by `u sup |b|`, the Brownian integrals
and a compensated integral (§§1.2–1.3) of energies at most `u sup ‖σ‖²` and `uC`, so
`E|X^x_u − x|² ≤ c` with `c` independent of `x`. Hence
`|E f(X^x_u)| ≤ sup_{|y| ≥ |x|/2} |f(y)| + sup |f| · 4c/|x|²`.

### 3.3 The generator

**Theorem** (`martingale_sub_integral_jumpGenerator`). Let `ℱ` satisfy the usual conditions, `W`
be independent Brownian motions with almost surely continuous paths, `(L_K)` hold, `F` be jointly
measurable, `∫ |F(0, z)|² ν(dz) < ∞`, and `X` be a solution. For `f` of class `C²` with compact
support, `f(X_t) − f(X_0) − ∫_{(0,t]} Lf(X_s) ds` is a martingale, where (`jumpGenerator`)
`Lf(x) = Df(x) b(x) + ½ ∑_{i,k} (σσᵀ)_{ik}(x) ∂_{ik} f(x)`
`+ ∫ (f(x + F(x, z)) − f(x) − Df(x) F(x, z)) ν(dz)`. (Proved here.)

- (`measurable_and_isBounded_jumpGenerator`) Under `(L_K)`, with `F` jointly measurable and
  `∫ |F(0, z)|² ν(dz) < ∞`, `Lf` is bounded and Borel for every `f` of class `C²` with compact
  support. No hypothesis on `ℱ`, `W`, `N` or a solution is needed.

*Needs:* §§1.2–1.4, §1.6; Tau Ceti `TauCeti.Probability.IsItoIntegral.martingale`.

**Checks.**

- `d = 1`, `σ = 0`, `b = 0`, `E = {1}`, `ν = δ_1`, `F = 1`: `X_t = X_0 + N_t − t` and
  `Lf(x) = f(x + 1) − f(x) − f'(x)`.

Route. Let `supp f` lie in the ball of radius `R ≥ 1`. *Bounds.* For `|x| ≤ 2R` the integrand of the
jump term is at most `½ sup ‖D²f‖ |F(x, z)|²`, of integral at most
`½ sup ‖D²f‖ (2K|x|² + 2c_0)` (growth of §2.1). For `|x| > 2R`, `f` and `Df` vanish at `x`, and
`f(x + F(x, z)) ≠ 0` forces `|F(x, z)| ≥ |x|/2`, so the jump term is at most
`sup |f| · 4(2K|x|² + 2c_0)/|x|²`. So `Lf` is bounded, and Borel by Fubini's theorem. *Martingale.*
§1.6 with `U = E` gives `f(X_t) − f(X_0) − ∫_0^t Lf(X_s) ds = ∑_j M^j_t + K_t + Z_t`, where `Z` is
the compensated sum of `r(s, z) = f(X_{s−} + F) − f(X_{s−}) − Df(X_{s−}) F`. The integrands of `M^j`
are bounded (`Df = 0` off the ball, `σ` continuous), so `M^j` are martingales (the library's
`IsItoIntegral.martingale`); `K` has energy at most `t sup |Df|² (2KR² + 2c_0)`, so it is a
martingale (§§1.2–1.3); `E ∫_{(0,t] × E} |r| dΛ` is finite by the bounds, so `Z` is a martingale
(§1.4).

### 3.4 The symbol of an equation driven by a Lévy process

**Theorem** (`tendsto_symbol_levySDE`). Let `T = (b_0, s², ν_0)` be a triplet of the library,
`ℱ` satisfy the usual conditions, `W` a filtered pre-Brownian motion with almost surely continuous
paths, and `N` a filtered Poisson random measure on `ℝ≥0 × ℝ` of intensity `ds ⊗ ν_0`, so that
`Z_t = b_0 t + s W_t + ∫_{(0,t] × [−1,1]} r Ñ(ds, dr) + ∫_{(0,t] × [−1,1]ᶜ} r N(ds, dr)` is a
Lévy process of triplet `T` when `W` is independent of `N` (LevyItoDecomposition §4.2), and every
Lévy process has this form for its jump measure and Gaussian part (LevyItoDecomposition §4.1).
Let `Φ : ℝ^d → ℝ^d` be continuous and `X` a solution of `dX = Φ(X_−) dZ` with `X_0 = x`, that
is, of the equation with `U = [−1, 1]`, `b = b_0 Φ`, `σ = sΦ`, `F(y, r) = G(y, r) = rΦ(y)`. For
`R > 0` let `σ_R` be the exit time `inf {t : |X_t − x| > R}` of `X` from the closed ball of
radius `R` about `x` (Mathlib's `MeasureTheory.hittingAfter` from time `0`, `∞` if `X` never
leaves it). Then for every `ξ`,
`(E exp(i⟨X_{t ∧ σ_R} − x, ξ⟩) − 1)/t → ψ(⟨Φ(x), ξ⟩)` as `t ↓ 0`, where `ψ` is the exponent of
`T` (`E e^{iuZ_1} = e^{ψ(u)}`). (Proved here, following Schilling–Schnurr, Theorem 3.1, stated
there for locally Lipschitz `Φ` of linear growth and proved for `d = 1`, with the sign convention
`p = −ψ`.)

*Needs:* §1.1, §1.3, §1.6; LevyItoDecomposition §4.1, §4.2; Tau Ceti `TauCeti.LevyTriplet.exponent`,
`TauCeti.Probability.IsItoIntegral.stoppedProcess`, `TauCeti.Probability.IsItoIntegral.martingale`;
Mathlib `MeasureTheory.hittingAfter`, `MeasureTheory.stoppedProcess`.

**Checks.**

- `Z` a Poisson process of rate `1` (triplet `(1, 0, δ_1)`), `d = 1`, `Φ = 1`: `X_t = x + Z_t` and
  `E e^{iξZ_t} = exp(t(e^{iξ} − 1))`, so the limit is `e^{iξ} − 1`, which is the exponent
  `iξ + (e^{iξ} − 1 − iξ)` at `ξ`.
- `Z` a standard Brownian motion (triplet `(0, 1, 0)`), `Φ = 1`: the limit is `−|ξ|²/2`.

Route. Apply §1.6 to the real and imaginary parts of `e(y) = exp(i⟨y − x, ξ⟩)`, which are `C²` with
bounded derivatives, and stop at `σ_R`; up to `σ_R`, `|X_{s−}| ≤ |x| + R`, so `Φ(X_{s−})` is
bounded.
The stopped Brownian integrals have bounded integrands and mean `0`; the stopped compensated
integral has energy at most `t |ξ|² sup |Φ|² ∫_{[−1,1]} r² dν_0` and mean `0` (§1.3); the two
integrals against `N` have the means of the same integrals against `ds ⊗ ν_0` (§1.1: the first
integrand is at most `½ |ξ|² sup |Φ|² r²`, the second at most `2` and `ν_0([−1,1]ᶜ) < ∞`). So
`E e(X_{t ∧ σ_R}) − 1 = E ∫_0^{t ∧ σ_R} Le(X_s) ds` with
`Le(y) = e(y) (i b_0 ⟨Φ(y), ξ⟩ − ½ s² ⟨Φ(y), ξ⟩²`
`+ ∫ (e^{ir⟨Φ(y), ξ⟩} − 1 − ir⟨Φ(y), ξ⟩ 1_{|r| ≤ 1}) ν_0(dr))`
`= e(y) ψ(⟨Φ(y), ξ⟩)`. `Le` is bounded on the ball and continuous at `x`; `X_s → x` as `s ↓ 0` and
`σ_R > 0` by right continuity, so dominated convergence gives the limit `Le(x) = ψ(⟨Φ(x), ξ⟩)`.

### Dependencies

§3.1 uses §1.3 and §§2.1–2.3. §3.2 uses §§1.2–1.3. §3.3 uses §§1.2–1.4 and §1.6. §3.4 uses §1.1,
§1.3, §1.6 and LevyItoDecomposition §4.1, §4.2.

## Layer 4: bridge to MarkovProcesses

### 4.1 Bridge to MarkovProcesses

Under the hypotheses of §3.3, with `L` the operator `jumpGenerator` of §3.3:

- `L` is the Lévy-type operator of MarkovProcesses §7.1 with diffusion matrix `σσᵀ`, drift
  `b(x) − ∫ F(x, z) 1_{|F(x, z)| > 1} ν(dz)` and Lévy kernel the image of `ν` restricted to
  `{F(x, ·) ≠ 0}` under `F(x, ·)`;
- consequently the law of `X` on càdlàg paths solves the martingale problem of MarkovProcesses
  §6.1 for the pairs `(f, Lf)`, `f` of class `C²` with compact support, with initial law that of
  `X_0`.

(Proved here.) Not stated in `Suggested.lean`: the operator, the path space and the martingale
problem are definitions of MarkovProcesses.

*Needs:* §3.3; MarkovProcesses §6.1, §7.1.

**Checks.**

- The data of the Check of §3.3 (`d = 1`, `σ = 0`, `b = 0`, `E = {1}`, `ν = δ_1`, `F = 1`): the
  kernel is `δ_1`, the drift in the form of MarkovProcesses §7.1 is `0 − ∫ 1_{|1| > 1} dν = 0`, and
  that roadmap's operator with `a = 0`, drift `0` and kernel `δ_1` is
  `f(x + 1) − f(x) − f'(x)`, the operator of §3.3.
- The mass function of the kernel can be unbounded: `d = 1`, `b = σ = 0`, `E = (0, 1]`,
  `ν(dz) = z^{−2} dz`, `F(x, z) = xz`. Then `(L_K)` holds with `K = 1`, `F(0, ·) = 0`, and
  `n(x) = ∫ min(1, x²z²) z^{−2} dz = x + (x − 1) = 2x − 1` for `x > 1`.

Route. *Operator.* The two truncations differ by `Df(x) ∫ F 1_{|F| > 1} dν`, absolutely
convergent since `|F| 1_{|F| > 1} ≤ |F|²`; the integrand of the jump term vanishes where
`F(x, z) = 0`. The kernel is admissible: it does not charge `0`, its mass function
`n(x) = ∫ min(1, |F(x, ·)|²) dν` is at most `2K|x|² + 2c_0` (the growth bound of the route of
§2.1, with `K` replaced by `max(K, 0)`), and it is measurable in `x` because `F` is jointly
measurable and `ν` σ-finite; `σσᵀ` is continuous, symmetric and nonnegative, and the drift is Borel
by Fubini's theorem. Since `n` is only locally bounded (second Check), the statements of
MarkovProcesses §7.1 that assume `n` bounded do not apply; the boundedness of `Lf` is that of §3.3.
*Martingale problem.* `X` is adapted, so the martingale of §3.3 is one for the natural filtration
of `X`; adding `f(X_0)`, bounded and measurable at time `0` for that filtration, gives the Dynkin
process `f(X_t) − ∫_0^t Lf(X_s) ds`, and `f`, `Lf` are bounded Borel (§3.3).

### Dependencies

§4.1 uses §3.3 and MarkovProcesses §6.1, §7.1.

## Scope and ownership

Owned here: filtered Poisson random measures, the compensation formula for predictable
integrands, the compensated integral and its localization, compensated sums, Itô's formula for jump
Itô processes, strong solutions of Lipschitz jump equations without large jumps (existence,
stability, uniqueness, arbitrary initial values), their Markov property, the vanishing-at-infinity
property for bounded coefficients, the martingale form of their generator and its identification
with the Lévy-type operators and martingale problems of MarkovProcesses, and the symbol of
Lévy-driven equations.

Upstreamed and new. §1.1 (the compensation formula, outside for finite `ν`), §1.2 (the integral
of square-integrable integrands) and §2.1 (existence for square-integrable initial values) are
proved in outside Lean libraries in nearby generality and are restated here in our own shape;
everything else is new. Stated elsewhere and used here:
semimartingales, the purely discontinuous martingales, brackets, the continuous martingale part and
Itô's formula for semimartingales (SemimartingaleIntegration); optional sampling and Doob's
inequality (GeneralTheoryOfProcesses §2.1); brackets of Brownian integrals (StochasticCalculus
§3.3); the martingale problem and Lévy-type operators (MarkovProcesses §§6.1, 7.1); the Lévy–Itô
decomposition and synthesis (LevyItoDecomposition §§4.1, 4.2); Poisson random measures, the
Brownian Itô integral and triplets (Tau Ceti). Brownian equations stay with StochasticCalculus §9.

Not treated here: equations with a `G` term whose coefficient is only measurable (the interlacing
of large jumps, Poisat §6.3), except as hypotheses of §3.4; local Lipschitz coefficients and
explosion; time homogeneity of the kernels `κ_{s,u}`, the strong Markov property and the Feller
semigroup of the solutions; stochastic flows; weak solutions and uniqueness in law; compensators of
general random measures, semimartingale characteristics and Girsanov's theorem for them, which
belong to a general theory of random measures that no roadmap on main states (PointProcessLikelihood
treats point processes on a time-simple history only).

Relation to MarkovProcesses. Its Scope leaves "stochastic differential equations driven by Poisson
random measures" to this roadmap. Layer 1 supplies the stochastic integrals against compensated
Poisson random measures, Layer 2 the equations, and §4.1 identifies their generators with the
Lévy-type operators of MarkovProcesses §7.1 and their laws with solutions of the martingale problem
of MarkovProcesses §6.1; only §4.1 depends on MarkovProcesses.

Prior formalization (outside Lean libraries; none is a dependency of Tau Ceti, so the statements
are made here).

- google-deepmind/formal-papers (PaperLib, Apache-2.0, commit
  `6fbdced1be1cb1154052f19f5ca64052e32dc819`),
  `PaperLib/Probability/StochasticIntegration/PoissonIntegral/{Measure,L2Isometry,Process}.lean`:
  `ProbabilityTheory.IsFilteredPoissonRandomMeasure` and
  `ProbabilityTheory.compensatedPoissonIntegral`,
  the integral of predictable square-integrable integrands with the martingale property,
  right-continuity, the isometry and Doob's inequality (§1.2); no integral under almost surely
  finite energy. `PaperLib/Probability/StochasticDifferentialEquation/PoissonJump*.lean`: equations
  driven by finitely many independent Poisson counting processes, with an ODE flow between jumps,
  their generator and Dynkin's formula; no Brownian part and finite jump activity.
- google-deepmind/formal-papers-2020 (Apache-2.0, commit
  `fd59c33d2d81bbcb52241791c1cda550048191c8`), `arxiv/2009.06449`, `MainTheorem.lean`,
  `Papers.arxiv_2009_06449.remark_3_5_lipschitz_special_case`: Lipschitz Volterra equations with
  jumps in `ℝⁿ` driven by one Brownian motion and a compensated Poisson random measure, from a
  progressive square-integrable initial process: a progressive solution with bounded second
  moments, unique almost surely at each fixed time (§2.1 for `m = 1`, without càdlàg paths or
  indistinguishability).
- LevyStochCalc (author Christian Garry, Apache-2.0), as vendored in HongruZhao/KLS15 at commit
  `a83ea1f7d04dbddd881b853b43f5b6a18258b059`, `lean_15/LevyStochCalc`: the compensated Poisson
  integral with its isometry (`Poisson/`), and `LevyStochCalc.Ito.Picard.exists_globalSolution`
  (`Ito/PicardGlobal.lean`): from a deterministic initial point, time-dependent Lipschitz
  coefficients, `d`-dimensional Brownian motion and a compensated Poisson random measure, a càdlàg
  progressive solution with `E sup_{[0,T]} |X|² < ∞` (§2.1 for deterministic initial values),
  unique among such solutions (`LevyStochCalc.Ito.Picard.ae_all_windows_agree`; a special case of
  the uniqueness in §2.2). Its Itô formula is for Brownian processes only.
- google-deepmind/formal-papers-2025 (Apache-2.0, commit
  `c35046c6f54f42487dcdc813a46d326f771723eb`), `arxiv/2503.16039`, `PredictableCampbell.lean`:
  `Papers.arxiv_2503_16039.lintegral_poisson_predictable_eq`, the compensation formula on
  `(0, T] × E` for finite `ν` and nonnegative integrands measurable for the predictable σ-algebra
  times that of `E`, and `Papers.arxiv_2503_16039.integrable_integral_poisson_predictable`, its
  signed form (§1.1 for finite `ν`).
- Also looked at, and different: google-deepmind/formal-papers-2021 (Apache-2.0, commit
  `44d59df0aa601f2129f6a1eab8d44caedfddbccc`), `arxiv/2112.14876`, `JumpSIRSFlow.lean`: a
  stochastic SIRS model whose jump equation is solved path by path between the points of a jump
  measure with finitely many points on bounded intervals.

No public Lean development found states the compensation formula for σ-finite `ν`, the localized
integral, Itô's formula with Poisson random measures, the stability estimate for
solutions without moments, the Markov property, the generator of jump equations or the symbol.

## Exact supplier contracts

### From Mathlib

- `MeasureTheory.Filtration.predictable` (`Mathlib/Probability/Process/Predictable.lean`): the
  predictable σ-algebra, generated by `{0} × F`, `F ∈ ℱ_0`, and `(s, t] × F`, `F ∈ ℱ_s`.
- `ProbabilityTheory.Locally` (`Mathlib/Probability/Process/LocalProperty.lean`): a property holding
  for the stopped processes along a localizing sequence.
- `MeasureTheory.hittingAfter` (`Mathlib/Probability/Process/HittingTime.lean`): the first time
  after `n` at which a process lies in a set, `⊤` if there is none; `MeasureTheory.stoppedProcess`
  (`Mathlib/Probability/Process/Stopping.lean`).
- `MeasureTheory.Measure.ext_of_generateFrom_of_iUnion`
  (`Mathlib/MeasureTheory/Measure/Restrict.lean`): measures agreeing on a generating π-system with
  a countable exhausting family of finite measure are equal.
- `MeasureTheory.Martingale`, `MeasureTheory.Filtration.IsComplete`,
  `MeasureTheory.Filtration.IsRightContinuous`, `IsCadlag`, `Function.leftLim`.

### From Tau Ceti

- `TauCeti.Probability.IsPoissonRandomMeasure`
  (`TauCeti/Probability/PointProcess/Poisson/Basic.lean`): measurable, independent Poisson counts
  on disjoint sets of finite intensity, almost surely infinite counts on sets of infinite intensity.
- `TauCeti.Probability.IsFilteredPreBrownianReal`
  (`TauCeti/Probability/BrownianMotion/Filtered.lean`),
  `TauCeti.Probability.IsBrownianVector` (`TauCeti/Probability/BrownianMotion/Vector/Basic.lean`).
- `TauCeti.Probability.IsItoIntegral` (`TauCeti/Probability/BrownianMotion/Integral/Ito/Basic.lean`)
  with `TauCeti.Probability.IsItoIntegral.mono_filtration` (an integral for `ℱ` is one for a larger
  filtration) and `TauCeti.Probability.IsItoIntegral.indicator_Ioi_bdd_mul` (bounded
  `ℱ_u`-measurable factors after `u`); `TauCeti.Probability.IsItoIntegral.stoppedProcess`
  (`…/Ito/Stopping.lean`); `TauCeti.BrownianIntegrable.exists_isItoIntegral`,
  `TauCeti.Probability.IsItoIntegral.martingale` and `TauCeti.Probability.IsItoIntegral.eLpNorm_eq`
  (`…/Ito/Isometry.lean`): existence for predictable square-integrable integrands against a
  filtered pre-Brownian motion with almost surely continuous paths, the martingale property of an
  adapted integral, and the isometry; `TauCeti.LocallyBrownianIntegrable.exists_isItoIntegral`
  (`…/Ito/Local.lean`): existence for predictable integrands of almost surely finite energy.
- `TauCeti.nnvolume` (`TauCeti/MeasureTheory/Measure/NNReal.lean`); `TauCeti.LevyTriplet`,
  `TauCeti.LevyTriplet.exponent` (`TauCeti/Probability/InfinitelyDivisible/Exponent.lean`):
  `ψ(u) = ibu − σ²u²/2 + ∫ (e^{iux} − 1 − iux 1_{|x| ≤ 1}) ν(dx)`.

### From TauCetiRoadmap.SemimartingaleIntegration

- §2.4: the closed subspace of purely discontinuous square-integrable martingales.
- §3.1: semimartingales; local martingales and adapted càdlàg processes of finite variation are
  semimartingales.
- §4.4: monotone class extension of identities of the integral; §4.7, targets 1–2: Doob's
  inequality in `ℳ²` and agreement with the isometric integral for bounded integrands.
- §8.2: `[X, Y]` by integration by parts; §8.3, target 3: "A square-integrable martingale `K` of
  finite variation with `K_⊥ = 0` is purely discontinuous"; target 9:
  "`[X]_t = ⟨Xᶜ⟩_t + Σ_{s ≤ t} ‖ΔX_s‖²`"; target 10: additivity
  of `Xᶜ` and the continuous part of a locally square-integrable martingale without jumps.
- §9.2, target 1: Itô's formula in finite dimension, with the brackets `[X^i, X^j]` and the jump
  correction `f(X_s) − f(X_{s−}) − Df(X_{s−})ΔX_s − ½D²f(X_{s−})(ΔX_s, ΔX_s)`.

### From TauCetiRoadmap.GeneralTheoryOfProcesses

- §2.1: optional sampling for right-continuous martingales at bounded stopping times and Doob's
  maximal inequalities.

### From TauCetiRoadmap.StochasticCalculus

- §3.3: the integral against a Brownian motion of a square-integrable predictable integrand is a
  mean-zero square-integrable martingale, with `⟨∫X dM⟩ = ∫X² d⟨M⟩`.

### From TauCetiRoadmap.MarkovProcesses

- §6.1: `IsMartingaleSolution`: a law on càdlàg paths with the given initial law under which every
  Dynkin process `f(X_t) − ∫_0^t g(X_s) ds`, `(f, g)` a pair of bounded Borel functions, is a
  martingale for the natural filtration.
- §7.1: `levyTypeOperator`, with truncation `1_{|y| ≤ 1}`, diffusion matrix `a`, drift `b` and a
  kernel of Lévy measures.

### From TauCetiRoadmap.LevyItoDecomposition

- §4.1 (`levyIto`): a Lévy process is its Gaussian part plus the compensated small-jump sum and the
  large-jump sum of its jump measure, a Poisson random measure of intensity `ds ⊗ ν` (§3.1 there).
- §4.2 (`isLevyProcess_drift_add_brownian_add_jumps`): `bt + σB_t + M_t + L_t` built from a
  Brownian motion and an independent Poisson random measure is a Lévy process with triplet
  `(b, σ², ν)`.

## References

- [Po] J. Poisat, *Lecture notes on jump processes*, Université Paris-Dauphine, version of
  13 November 2023, https://www.ceremade.dauphine.fr/~poisat/files/M2/jump-processes.pdf: §5.1
  (Propositions 5.1–5.2, Exercise 25, Remark 5.1), §5.2 (Theorem 5.1 and its proof, (A.43)–(A.52)),
  §6 (Theorem 6.1, Assumption 6.1, §§6.2–6.3 and the proof (A.53)–(A.69)).
- [SS] R. L. Schilling and A. Schnurr, *The symbol associated with the solution of a stochastic
  differential equation*, Electron. J. Probab. 15 (2010), no. 43, 1369–1393,
  https://arxiv.org/abs/0912.1458v3: Definition 2.1, Theorem 3.1, Corollary 3.3, Remark 3.4.
- D. Applebaum, *Lévy Processes and Stochastic Calculus*, 2nd ed., Cambridge University Press,
  2009, Theorem 4.2.12 (cited by [Po], Remark 5.1).
