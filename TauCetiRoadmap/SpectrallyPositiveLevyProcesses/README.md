# Roadmap: Spectrally positive Lévy processes: first passage and excursions above the infimum

**Summary.** A Lévy process `X` is spectrally positive when its paths have no negative jumps and
it is not a subordinator. Such a process goes down only continuously, so its running infimum
`I_t = inf_{s≤t} X_s` is continuous, every level `−x` that it passes below is reached exactly (it
passes with probability `e^{−xΦ(0)}`, `Φ` below), and the reflected process `X − I` has a natural
local time at `0`, namely `−I`. This roadmap develops the fluctuation and excursion theory that
follows, from the Laplace exponent to Itô's excursion measure, and in the stable case to the
normalized excursion and Vervaat's theorem.

Headline theorems:

- For `λ ≥ 0`, `E e^{−λX_t} = e^{tψ(λ)}`, with the Laplace exponent `ψ` given by the
  Lévy–Khintchine triplet of `X_1`; `ψ` is convex, tends to `+∞`, and has a right inverse `Φ`.
- The first passage `T_x = inf{t | X_t < −x}` satisfies `X_{T_x} = −x` when finite and
  `E[e^{−qT_x}; T_x < ∞] = e^{−xΦ(q)}`; when `Φ(0) = 0`, `(T_x)_x` is a subordinator.
  **Kendall's identity** `t P(T_x ∈ dt, T_x < ∞) dx = x P(−X_t ∈ dx) dt` holds on `(0, ∞)²`; with
  jointly continuous densities `p_t ≥ 0` of `X_t`, `P(T_x ∈ dt) = (x/t)p_t(−x) dt` for every
  `x > 0`. `0` is regular for `(0, ∞)` iff `X` has unbounded variation.
- `X − I` is strong Markov and `−I` is a local time at `0`: its Stieltjes measure is carried by
  `{X = I}` and its inverse is `T`.
- **Itô's excursion theorem.** If `Φ(0) = 0`, the excursions of `X − I`, indexed by `−I`, form a
  Poisson random measure with intensity `dℓ ⊗ n` for a unique σ-finite `n`; every excursion has a
  positive infimum on each compact subinterval of its lifetime; `Φ(q) = dq + n(1 − e^{−qζ})` with
  `d ≥ 0` zero iff unbounded variation; under `n`, after any time `t > 0`, the excursion is the
  process killed at its first passage below `0`.
- For `ψ(λ) = λ^α`, `1 < α ≤ 2`: `X_1` has Nolan's stable law `S₀(α, 1, s_α, m_α)` with explicit
  `s_α`, `m_α`; `n(ζ > t) = t^{−1/α}/Γ(1 − 1/α)`; `n` scales by `c^{1/α}` under
  `ω ↦ c^{1/α}ω(·/c)` and disintegrates as `∫ N^{(a)} n(ζ ∈ da)`; the normalized excursion `N^{(1)}`
  is positive on `(0, 1)`, vanishes at `0` and `1−`, and has on `[0, t]`, `0 < t < 1`, the density
  `q_{1−t}(X_t)/p_1(0)` with respect to `n`, `q_s(x) = (x/s)p_s(−x)`.
- The stable bridge from `0` to `0` attains its minimum at a unique time, and **Vervaat's theorem**
  holds: its cyclic shift at that time has the law of `N^{(1)}`.

The roadmap builds on LevyProcesses, InfinitelyDivisibleLawsAndTriangularArrays, SkorokhodSpace
(path spaces, running suprema, first passage, Lévy laws on `D`, the deterministic Vervaat
transform), SpatialPointProcessFoundations (Poisson random measures, which carry Itô's theorem) and
StandardDistributions Layer 15 with Tau Ceti's stable laws. It supplies the excursion theory that a
theory of stable Lévy trees (height process, stable tree, invariance principle for conditioned
Bienaymé–Galton–Watson trees) needs.

## Conventions

- **Processes and paths.** Time is `ℝ≥0`. In Layer 1 a process is `X : ℝ≥0 → Ω → ℝ` on `(Ω, P)`, as
  in LevyProcesses. From Layer 2 on it is the coordinate process `coord t x = x t` on
  `D = Cadlag ℝ`, SkorokhodSpace's `D([0,∞);ℝ)` with its Borel σ-algebra, under a law `Q`; every path
  is càdlàg and path functionals are defined on all of `D`. Paths on `[0,1]` are SkorokhodSpace's
  `CadlagUnit ℝ`.
- **Triplets** are InfinitelyDivisibleLawsAndTriangularArrays §3.1's `LevyTriplet` `(b, σ², ν)`, in
  the copy that LevyProcesses' statements use, with truncation `1{|x| ≤ 1}`.
- **Spectrally positive** (`IsSpectrallyPositive X P`): a Lévy process (LevyProcesses 1.1) with
  `X(t−) ≤ X(t)` for all `t` almost surely (Mathlib's `Function.leftLim`) whose paths are not
  almost surely nondecreasing. The drift `X_t = −ct`, `c > 0`, is included; where a source excludes
  it (for `−X`, K14 excludes monotone paths, B96, §VII.1, pure drifts), the route treats it
  explicitly.
- **Laplace exponent.** `ψ_μ(λ) = log ∫ e^{−λx} μ(dx)` (`logLaplace μ λ`, Mathlib's `cgf id μ (−λ)`),
  so `E e^{−λX_t} = e^{tψ(λ)}` with `ψ = ψ_{μ_1}` (DLG, p. 19; K11, (6), p. 546). Kyprianou and
  Bertoin write the same function as `log E e^{λY_1}` for `Y = −X` (K14, (8.1), p. 231; B96, §VII.1).
  LevyProcesses 3.2's `laplaceExponent` is the subordinator exponent `−log E e^{−sS_1}`, of the
  opposite sign; the name `logLaplace` keeps the two apart. Lean writes `s` for `λ`.
- **Right inverse.** `Φ(q) = sup{λ ≥ 0 | ψ(λ) = q}` (`logLaplaceRightInv`), the largest root
  (K14, p. 231; B96, §VII.1). The supremum of an empty or unbounded set is `0` in Lean; 1.3
  excludes both for `q ≥ 0`.
- **No drift to `+∞` in Layers 4–6.** Itô's theorem and 4.3 assume `Φ(0) = 0`, i.e. `X` does not
  drift to `+∞`; the stable processes satisfy it.
- **First passage and infimum.** `T_x = inf{t | X_t < −x} ∈ [0, ∞]` (`firstPassageBelow x`) is
  SkorokhodSpace 3.2's `Cadlag.firstPassage x` of the negated path (`negPath`), and
  `I_t = inf_{s≤t} X_s` (`runningInf`) is minus SkorokhodSpace 3.1's `Cadlag.runningSup` of it.
- **Filtration.** From Layer 2 on, stopping times, `F_τ` and martingales refer to the
  right-continuous hull `F₊` (Mathlib's `Filtration.rightCont`) of the canonical filtration
  `σ(x_u, u ≤ s)` on `D` (2.1).
- **Local time.** The local time of `X − I` at `0` is `L = −I`, with no constant; its inverse is `T`
  (3.3). The excursion measure `n` is the one that goes with this `L`, and the normalizations of
  4.3 and 5.1 follow. This is the choice of DLG (p. 21), K11 (p. 546), and, for `−X`, of M01
  (p. 14), K14 (p. 160) and B96 (Theorem VII.1), and B96's normalization in §VIII.4 for `λ^α`.
- **Excursions.** `ζ(ω) = sup{s | ω(s) ≠ 0} ∈ [0, ∞]` (`lifetime`). The excursion space
  (`excursionSet`) is the Borel set of nonnegative paths with `0 < ζ < ∞`; they vanish from `ζ` on
  (right-continuity), and `ω(0) > 0` is allowed (with bounded variation excursions start by a jump,
  4.3). Positivity inside the lifetime, as a positive infimum on every compact `[s, s'] ⊂ (0, ζ)`, is
  a property of the excursions (4.2). K11 (p. 546) takes the paths with `ω(0) = 0` and
  `0 < sup{s | ω(s) > 0} < ∞`; that lifetime agrees with `ζ` on nonnegative paths only (a positive
  hump followed by a negative tail separates them). The excursion at level `a > 0` (`excursionAt a`)
  is `s ↦ X_{(T_{a−}+s)∧T_a} + a`, `T_{a−} = sup_{b<a} T_b`. Levels are real and the intensity is
  `Leb|_{(0,∞)} ⊗ n` on `ℝ × D`.
- **Stable case.** `ψ(λ) = λ^α`, `1 < α ≤ 2`; `s_α = (−cos(πα/2))^{1/α}` (`stableScale`),
  `m_α = s_α tan(πα/2)` (`stableLocation`); `p_t` (`stableDensity`) is the density of `X_t` and
  `q_t(x) = x p_t(−x)/t` (`firstPassageDensity`). For `α = 2`, `X = √2 B`, `B` standard Brownian.
- **Junk values.** `cgf` without the exponential moment is `0`; `Cadlag.ofFun` returns a constant
  path on non-càdlàg input; statements never use these values on inputs their hypotheses allow.
- **Terminology.** Bienaymé–Galton–Watson is abbreviated BGW; PopulationDynamics' `IsGaltonWatson`
  is the BGW process.
- **Locators.** "Proved here" means the route given is the whole proof; it claims no novelty.
  K14 pages are printed pages; K11, K12, M01 and C94 pages are journal pages; C97 is cited by
  section, theorem and equation numbers, B96 by chapter and statement number (Theorem VII.1 is
  Theorem 1 of chapter VII). Sources are abbreviated as in the References.

## Layer 1: spectrally positive processes and their exponents

### 1.1 Spectrally positive processes

Define `IsSpectrallyPositive`. Prove `isSpectrallyPositive_iff`: a Lévy process whose `X_1` has
triplet `(b, σ², ν)` is spectrally positive iff `ν(−∞, 0) = 0` and the triplet fails one of the four
subordinator conditions of LevyProcesses 3.1.

Route (proved here). Not being a subordinator is LevyProcesses 3.1. For the jumps, follow
LevyProcesses 2.2 with one-sided events, `q_n(ε) = P(X_{1/n} < −ε)`. (`⇒`) Without negative jumps,
`min_{k≤n}(X_{k/n} − X_{(k−1)/n}) ≥ −2ε` for large `n` (a partition of small oscillation,
SkorokhodSpace 1.1), so `n q_n(ε) → 0`, and LevyProcesses 2.1 gives `ν(−∞, −2ε) = 0`. (`⇐`)
LevyProcesses 2.1 gives `n q_n(ε) → 0`; a jump below `−ε` at `s ≤ N` would make the grid increment
across `s` less than `−ε` for all large `n` (LevyProcesses 2.2, step 3); Fatou concludes.

**Checks.**

- `B_t + μt`, `N_t − ct` (`N` Poisson of rate `r`, `c > 0`; `b − ∫_{(0,1]} x dν = −c < 0`) and
  `−ct` are spectrally positive. Negative controls: the Poisson process meets all four subordinator
  conditions; `−N_t + ct` has `ν = rδ_{−1}`.

*Needs:* LevyProcesses 1.1, 2.1, 2.2, 3.1; SkorokhodSpace 1.1.

### 1.2 The Laplace exponent

Define `logLaplace` and `tripletLogLaplace T λ = −bλ + σ²λ²/2 + ∫ (e^{−λx} − 1 + λx1{|x|≤1}) ν(dx)`.
Prove `IsSpectrallyPositive.logLaplace_map_eq`: for `t, λ ≥ 0`, `e^{−λX_t}` is integrable and
`ψ_{μ_t}(λ) = tψ_T(λ)`. Prove `IsSpectrallyPositive.convexOn_logLaplace`: `ψ` is convex on `[0, ∞)`
and tends to `∞`. Prove in prose: `ψ` is real-analytic on `(0, ∞)`, and `ψ(λ)/λ → ∞` iff
unbounded variation, otherwise `ψ(λ)/λ → δ = −b + ∫_{(0,1]} x dν > 0`.

(K14, §8.1, (8.1)–(8.3), pp. 231–232, for `−X`, with truncation `1{|x| < 1}` and strict convexity
once the pure drift is excluded; K14, Lemma 2.12, p. 56, the bounded-variation criterion; B96,
§VII.1, (1) and the definition of `ψ` after it, for `−X`.) Route:

1. For `K ≥ 1`, the law with triplet `T` is the convolution of the law with triplet `T_K` (Lévy
   measure `ν|_{(0,K]}`) and the compound Poisson law of `ν|_{(K,∞)}`, by characteristic functions
   (InfinitelyDivisibleLawsAndTriangularArrays §3.2; Tau Ceti's `charFun_compoundPoissonMeasure`).
2. The `T_K` law has all exponential moments (InfinitelyDivisibleLawsAndTriangularArrays §3.4,
   prose target, `g = e^{c|x|}`), so its `complexMGF` is entire (`analyticOnNhd_complexMGF`), as is
   `z ↦ exp(bz + σ²z²/2 + ∫ (e^{zx} − 1 − zx1{|x|≤1}) dν_K)`; they agree on `iℝ`
   (`complexMGF_id_mul_I`), hence on `ℂ` (`AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq`).
3. As `K → ∞`, the compound Poisson factor `exp(−∫_{(K,∞)} (1 − e^{−λx}) dν) → 1` (Tau Ceti's
   `lintegral_compoundPoissonMeasure`) and `ψ_{T_K}(λ) → ψ_T(λ)` by dominated convergence. Time `t`:
   the triplet `t·T` of `μ_t` (LevyProcesses 1.2).
4. Convexity: Hölder (`integral_mul_le_Lp_mul_Lq_of_nonneg`). Limit: `P(X_1 < 0) > 0`, since
   otherwise InfinitelyDivisibleLawsAndTriangularArrays §3.6 and LevyProcesses 3.1 make `X` a
   subordinator, and `E e^{−λX_1} ≥ e^{λε}P(X_1 < −ε)`.

**Checks.**

- `ψ(0) = 0` (Mathlib's `cgf_zero`). `B_t + μt`: `λ²/2 − μλ`. `√2 B`: `λ²`. `N_t − ct`:
  `−(r − c)λ + r(e^{−λ} − 1 + λ) = cλ + r(e^{−λ} − 1)`. `−ct`: `cλ`, convex but not strictly.
- Negative control for the sign: for `N_t − 2t`, `log E e^{+λX_1} = e^λ − 1 − 2λ` vanishes at
  `λ ≈ 1.2564`; read as `ψ` it would give `P(T_x < ∞) = e^{−1.2564x}` (2.2), although `X → −∞`.
- Negative control for the absence of negative jumps: `t − C_t`, `C` compound Poisson with
  exponential jumps of mean `1`, has `E e^{−λ(1 − C_1)} = ∞` for `λ ≥ 1`, where `logLaplace` returns
  the junk value `0`.

*Needs:* 1.1; LevyProcesses 1.2, 3.1; InfinitelyDivisibleLawsAndTriangularArrays §§3.2, 3.4, 3.6.

### 1.3 The right inverse

Define `logLaplaceRightInv`. Prove `IsSpectrallyPositive.logLaplaceRightInv_spec`: for `q ≥ 0`,
`ψ(Φ(q)) = q`; `Φ` is continuous and strictly increasing on `[0, ∞)`; `Φ(ψ(λ)) = λ` for `λ ≥ Φ(0)`;
`Φ(0) > 0` iff `ψ < 0` somewhere on `(0, ∞)`. In prose: `Φ'(q) = 1/ψ'(Φ(q))` for `q > 0` (`√q`,
for `√2 B`, has no finite derivative at `0`), and `Φ(q)/q → d = 1/δ` as `q → ∞` (`d = 0` with
unbounded variation).

(K14, Theorem 3.12 and (3.16), p. 85, and §8.1, p. 231; B96, §VII.1; both for `−X`.) Proved here:
`ψ` is convex with `ψ(0) = 0` and `ψ → ∞` (1.2), positive beyond its largest zero `Φ(0)`, hence
strictly increasing on `[Φ(0), ∞)`. If `ψ ≥ 0` on `(0, ∞)` and `ψ(λ₀) = 0` for some `λ₀ > 0`,
convexity makes `ψ = 0` on `[0, λ₀]`, and analyticity (1.2) makes `ψ ≡ 0` on `(0, ∞)`, against
`ψ → ∞`: so `Φ(0) > 0` iff `ψ < 0` somewhere.

**Checks.**

- `B`: `Φ(q) = √(2q)`; `√2 B`: `√q`; `−ct`: `q/c`. `N_t − 2t`: `ψ'(0) = 1`, `Φ(0) = 0`.
  `N_t − t/2`: `ψ(λ) = λ/2 + e^{−λ} − 1`, `Φ(0) ≈ 1.5936` (`0.7968 + e^{−1.5936} ≈ 1`).
- Negative control: the smallest root would give `Φ(0) = 0` for `N_t − t/2`, and 2.2 would claim
  `T_x < ∞` almost surely although `X → +∞`.
- Negative control for analyticity: `max(0, λ − 1)` is convex, vanishes at `0` and tends to `∞`;
  its largest zero is `1`, yet it is never negative.

*Needs:* 1.2.

### 1.4 The stable case

Define `stableScale`, `stableLocation`, `IsStableSpectrallyPositive α X P` (`ψ(λ) = λ^α`),
`stableDensity` and `coord`. For `1 < α ≤ 2` prove `isStableSpectrallyPositive_iff` (a Lévy process
is spectrally positive `α`-stable iff `X_1 ∼ S₀(α, 1, s_α, m_α)`, Tau Ceti's `stableMeasure`);
`IsStableSpectrallyPositive.map_scale` (`(c^{−1/α}X_{ct})_t` has the law of `X`);
`IsStableSpectrallyPositive.map_eq_withDensity` (`p_t(y) = t^{−1/α}p_1(t^{−1/α}y)`, `p_1` Tau Ceti's
`stablePDFReal α 1 s_α m_α`); `stableDensity_one_zero` (`p_1(0) = 1/(αΓ(1 − 1/α)) =
Γ(1 + 1/α) sin(π/α)/π`); `existsUnique_isStableSpectrallyPositive` (exactly one such law on `D`).
In prose: `Φ(q) = q^{1/α}`, and for `α < 2`, `σ² = 0` and `ν(dx) = x^{−1−α}/Γ(−α) dx` on `(0, ∞)`.

(K11, (6)–(7), p. 546; StandardDistributions 15.1–15.6 for `S₀`.) Route:

1. StandardDistributions 15.6: for `β = 1`, `t < 0`, `log E e^{tY} = dt − (s|t|)^α/cos(πα/2)` with `d`
   the `S₁` location (Tau Ceti's `stableS1Location`); at `s = s_α`, `m = m_α`, `d = 0` and this is
   `λ^α` at `t = −λ`. For `α = 2`, `N(0, 2)` (`stableMeasure_two`).
2. Laws with `E e^{−λY} < ∞` for `λ ≥ 0` are determined by these values: `complexMGF` is analytic on
   `{Re z < 0}`, so agreement on `(−∞, 0)` extends to the half-plane and, by dominated convergence,
   to `iℝ`; then `Measure.ext_of_charFun`.
3. (`⇐`) For `α < 2` and `ν = stableLevyMeasure α 1`, `S₀(α, 1, 1, 0)` has exponent
   `∫ (e^{itx} − 1 − it sin x) dν`, compensated by `sin x` (`charFun_stableMeasure`;
   `integral_exp_sub_one_sub_sin_stableLevyMeasure`, StandardDistributions 15.2). With the
   truncation `x1{|x|≤1}` its triplet is `(∫ (x1{|x|≤1} − sin x) dν, 0, ν)`: the drift converges, as
   `|x − sin x| ≤ |x|³/6` on `[−1, 1]` and `ν{|x| > 1} < ∞` (`stableLevyMeasure_abs_gt_ne_top`).
   `S₀(α, 1, s_α, m_α)` is its image under `x ↦ m_α + s_α x` (StandardDistributions 15.3), so
   InfinitelyDivisibleLawsAndTriangularArrays §3.3 gives `σ² = 0` and Lévy measure the image of `ν`
   under `x ↦ s_α x`, which is `s_α^α ν` (`x^{−1−α}dx` is homogeneous), null on `(−∞, 0)`; it fails
   `∫ min(1, x) dν < ∞` as `α > 1`. For `α = 2`, `σ² = 2`. Then 1.1 and step 1.
4. Scaling: `c^{−1/α}X_{c·}` has Laplace exponent `cψ(c^{−1/α}λ) = λ^α`; step 2 and LevyProcesses
   1.3. Densities: `X_t ∼ t^{1/α}X_1` and `stableMeasure_eq_withDensity`.
5. `p_1(0)`: Fourier inversion (Tau Ceti's `charFunDensity`) with `E e^{iuX_1} = exp((−iu)^α)`
   gives `π^{−1} Re ∫_0^∞ exp(u^α e^{−iπα/2}) du = Γ(1 + 1/α) sin(π/α)/π` by rotating the contour;
   Euler's reflection (`Real.Gamma_mul_Gamma_one_sub`) gives the other form.
6. `S₀(α, 1, s_α, m_α)` has a triplet, hence is infinitely divisible
   (InfinitelyDivisibleLawsAndTriangularArrays §3.2); SkorokhodSpace 4.4 (`existsUnique_levyLaw`)
   gives the law on `D`, specialized here to this marginal.

**Checks.**

- `α = 2`: `s_2 = 1`, `m_2 = 0`, `S₀(2, 1, 1, 0) = N(0, 2)`, the law of `√2B_1`; `p_1(0) = 1/(2√π)`.
- `α = 3/2`: `s = 2^{−1/3} ≈ 0.7937`, `m ≈ −0.7937`, `S₁` location `m − s tan(3π/4) = 0`, the mean
  (StandardDistributions 15.5), as `E X_1 = −ψ'(0) = 0`. Negative control: location `0` would give
  mean `+0.7937`.
- `α = 3/2`: `1/Γ(−3/2) = 3/(4√π) ≈ 0.4231 = s^α · 2Γ(5/2) sin(3π/4)/π`, so the two descriptions
  of `ν` agree; `p_1(0) = 1/(1.5Γ(1/3)) ≈ 0.2489 ≈ Γ(5/3)(√3/2)/π`.

*Needs:* 1.1–1.3; LevyProcesses 1.3; InfinitelyDivisibleLawsAndTriangularArrays §§3.2, 3.3;
StandardDistributions 15.1–15.4, 15.6; SkorokhodSpace 4.4; Tau Ceti stable laws.

### Dependencies

LevyProcesses 1.1–1.3, 2.1, 2.2, 3.1; InfinitelyDivisibleLawsAndTriangularArrays §§3.2–3.4, 3.6;
StandardDistributions 15.1–15.4, 15.6; SkorokhodSpace 1.1, 4.4. Within the layer, each item uses
the earlier ones.

## Layer 2: first passage below a level

### 2.1 First passage

Define `negPath x = −x`, `firstPassageBelow a x = Cadlag.firstPassage a (negPath x)`,
`runningInf x t = −Cadlag.runningSup (negPath x) t` and `reflected x t = x(t) − I_t(x)`. Their
measurability and continuity properties are those of SkorokhodSpace 3.1–3.2 composed with
`negPath`, which is Borel (its evaluations are those of `x`, negated; SkorokhodSpace 1.4). Prove
`IsSpectrallyPositive.ae_apply_firstPassageBelow`: almost surely, at every finite `T_x`, `x ≥ 0`,
`X_{T_x} = I_{T_x} = −x`. The level is passed, `T_x < ∞`, with probability `e^{−xΦ(0)}` (2.2).
(K14, §8.1, "Creeping", p. 232, and Corollary 3.13, p. 86; B96, §VII.1; both for `−X`.) Proved here:
right-continuity gives `X_{T_x} ≤ −x`, the definition `X_{T_x−} ≥ −x`, and `X_{T_x} ≥ X_{T_x−}`.

Prove `isStoppingTime_firstPassageBelow`, the stopping-time lemma cited in 2.2, 2.3, 3.2 and
4.2–4.4: if `coord` is adapted to a filtration `F` on `D` and `F_s` is independent, under a
probability `Q`, of every increment `x_t − x_s`, `s ≤ t`, the same holds for `F₊`, and every
`T_a`, `a ∈ ℝ`, is an `F₊`-stopping time. LevyProcesses 4.1 and 5.1 accept any such filtration;
the canonical one qualifies when `coord` has independent increments and `x_0 = 0` almost surely
(LevyProcesses 1.1 and a π–λ argument); without the initial condition it can fail: for a Poisson
process `N`, `X_t = N_1 + N_t` has independent increments, but `X_1 − X_0 = N_1 = X_0` is known at
time `0`. Proved here: `{T_a < t} = ⋃_{r∈ℚ, r<t} {x_r < −a} ∈ F_t` by right-continuity, and
Mathlib's `isStoppingTime_of_measurableSet_lt_of_isRightContinuous` gives `{T_a ≤ t} ∈ F₊_t`. For
`s < t`, `A ∈ F₊_s` and `s_j ↓ s` in `(s, t]`, `A ∈ F_{s_j}` is independent of `x_t − x_{s_j}`,
which tends to `x_t − x_s` on every path: `E[1_A g(x_t − x_s)] = Q(A) E g(x_t − x_s)` for bounded
continuous `g`.

**Checks.** `x(t) = −t`: `T_a = max(a, 0)` for every real `a` (so `T_{−1} = 0`). Negative control: `x = −2·1_{[1,∞)}` has `T_1 = 1`, `x(1) = −2`.
Negative control for the hull: `x(s) = −s` and `y(s) = −min(s, 1)` agree on `[0, 1]`, but
`T_1(x) = 1` and `T_1(y) = ∞`, so `{T_1 ≤ 1}` is not in `σ(x_u, u ≤ 1)`.

*Needs:* 1.1; LevyProcesses 1.1; SkorokhodSpace 1.4, 3.1, 3.2; Mathlib `Filtration.rightCont`.

### 2.2 First passage is a subordinator

Prove `IsSpectrallyPositive.lintegral_exp_firstPassageBelow`: for `x, q ≥ 0`,
`E[e^{−qT_x}; T_x < ∞] = e^{−xΦ(q)}`. Prove `IsSpectrallyPositive.isLevyProcess_firstPassageBelow`:
if `Φ(0) = 0`, `(T_x)_{x≥0}` is a Lévy process with almost surely nondecreasing paths, a
subordinator (LevyProcesses 3.1); by LevyProcesses 3.2 the first statement says that its
`laplaceExponent` is `Φ`.

(K14, Theorem 3.12, p. 85, Corollaries 3.13–3.14, p. 86, and §8.1, p. 232; B96, Theorem VII.1;
both for `−X`.) Route, as in the proofs of K14 and B96:

1. `M_t = exp(−λX_t − tψ(λ))` is an `F₊`-martingale (as in LevyProcesses 4.1, item 1, with 1.2 and
   the hypotheses checked in 2.1; K14, §8.1, p. 233).
2. At `λ = Φ(q)`, `q > 0`, `T_x` is an `F₊`-stopping time (2.1), and bounded-time sampling at
   `T_x ∧ t` (StochasticCalculus §2.3) gives `E M_{T_x∧t} = 1`; `M_{T_x∧t} ≤ e^{xΦ(q)}` since
   `X ≥ −x` before `T_x` and `X_{T_x} = −x` (2.1); let `t → ∞` (on `{T_x = ∞}`, `M_t → 0`). The
   case `q = 0` is the limit `q ↓ 0` (1.3).
3. The strong Markov property at `T_x` (LevyProcesses 5.1 for `F₊`, 2.1) makes `T_{x+y} − T_x`
   independent of `F₊_{T_x}` with the law of `T_y`; `T` is nondecreasing, right-continuous, and
   continuous in probability since `E e^{−T_h} = e^{−hΦ(1)} → 1`.

**Checks.**

- `−ct`: `T_x = x/c`, `e^{−qx/c}`. `√2 B`: `e^{−x√q}`, which is StochasticCalculus §6.2's
  `brownian_hitting_laplace` for `B` and level `x/√2`.
- Negative control for `Φ(0) = 0`: `N_t − t/2` has `P(T_x < ∞) = e^{−1.5936x}`.

*Needs:* 1.2, 1.3, 2.1; LevyProcesses 3.1, 3.2, 4.1 (route), 5.1; StochasticCalculus §2.3.

### 2.3 Splitting at an exponential time, and Kendall's identity

Prove `IsSpectrallyPositive.lintegral_exp_runningInf_reflected`: for `q > 0` and an independent
exponential time `e_q`, `−I_{e_q}` is exponential of rate `Φ(q)` and independent of
`X_{e_q} − I_{e_q}` (in Lean `e_q` is integrated out). Prove
`IsSpectrallyPositive.lintegral_lintegral_firstPassageBelow` (Kendall's identity, measure form): for
measurable `f ≥ 0`, `∫_0^∞ dx E[T_x f(T_x, x); T_x < ∞] = ∫_0^∞ dt E[(−X_t) f(t, −X_t); X_t < 0]`,
that is `t P(T_x ∈ dt, T_x < ∞) dx = x P(−X_t ∈ dx) dt` on `(0, ∞)²`; no density is assumed. Prove
`IsSpectrallyPositive.measure_firstPassageBelow_le` (density form): if `X_t` has a density
`p_t ≥ 0` for `t > 0`, with `(t, y) ↦ p_t(y)` continuous on `(0, ∞) × ℝ`, then
`P(T_x ≤ t) = ∫_0^t (x/s)p_s(−x) ds` for every `x > 0`.

(For `−X`: the splitting, K14, Theorem 6.15 (i), p. 171, and (8.4), p. 233, through the duality of
K14, Lemma 3.5, p. 78, and B96, Corollary VII.2 (i), Theorems VI.5 (i) and VII.4 (i); the measure
form, K14, Exercise 6.10 (iii), p. 196, and B96, Corollary VII.3, through the general
factorization, which the route avoids; both forms with unbounded variation and continuous densities,
M01, Lemma 7, (14)–(15), p. 21. K11, Proposition 5, p. 548, the density form, stable case.) Route
(proved here):

1. `{−I_{e_q} > a} = {T_a < e_q}`. Strong Markov at `T_a`, which may be infinite: apply LevyProcesses
   5.1 at the finite `F₊`-stopping time `T_a ∧ N` (2.1), restrict to the `F₊_{T_a∧N}`-event
   `{T_a ≤ N}`, and let `N → ∞`. On `{T_a < ∞}`, after `T_a`, `X − I` and `−I − a` are `Y − I(Y)`
   and `−I(Y)` for the restarted path `Y`, independent of `F₊_{T_a}` with law `Q` (2.1). With
   memorylessness and 2.2,
   `P(−I_{e_q} > a, X_{e_q} − I_{e_q} ∈ B) = e^{−aΦ(q)} P(X_{e_q} − I_{e_q} ∈ B)`.
2. Let `D = X_{e_q} − I_{e_q} ≥ 0`. For `0 ≤ θ < Φ(q)`, `E e^{−θX_{e_q}} = q/(q − ψ(θ))` (1.2) and
   `E e^{−θI_{e_q}} = Φ(q)/(Φ(q) − θ)`, so `(q − ψ(θ)) E e^{−θD} = q(Φ(q) − θ)/Φ(q)`. Both sides are
   real-analytic in `θ > 0` (1.2), so this holds for every `θ ≥ 0`; at the common root `θ = Φ(q)`,
   `E e^{−Φ(q)D} = q/(Φ(q)ψ'(Φ(q))) = qΦ'(q)/Φ(q)` (1.3). Hence, for `y < 0`,
   `P(X_{e_q} ∈ dy) = Φ(q)e^{Φ(q)y} E e^{−Φ(q)D} dy = qΦ'(q)e^{Φ(q)y} dy`.
3. Measure form. Differentiating 2.2 in `q`, `∫ e^{−qt} t P(T_x ∈ dt, T_x < ∞) = xΦ'(q)e^{−xΦ(q)}`;
   by step 2, `∫_0^∞ e^{−qt} P(−X_t ∈ dx) dt = q^{−1}P(−X_{e_q} ∈ dx) = Φ'(q)e^{−xΦ(q)} dx` on
   `x > 0`. So for each Borel `B ⊆ (0, ∞)` the measures `∫_B dx t P(T_x ∈ dt, T_x < ∞)` and
   `∫_B x P(−X_t ∈ dx) dt` on `(0, ∞)` have the same Laplace transform at every `q > 0`, hence are
   equal (uniqueness of Laplace transforms, through `complexMGF` as in 1.4, step 2).
4. Density form. By step 3, `E[g(T_x); T_x < ∞] = ∫ g(s)(x/s)p_s(−x) ds` for almost every `x > 0`,
   for every continuous `g` with compact support in `(0, ∞)`. Both sides are continuous in `x > 0`:
   the left side because the possibly killed passage laws are weakly continuous in `x` (their
   Laplace transforms `e^{−xΦ(q)}` are), the right side because `p` is jointly continuous on
   `supp g × ℝ`, away from `s = 0`. So the identity holds for every `x > 0`, and `T_x > 0` for
   `x > 0` (right-continuity at `0`) gives `P(T_x ≤ t) = ∫_0^t (x/s)p_s(−x) ds`.

**Checks.**

- `√2 B`: `(x/t)p_t(−x) = x(4π)^{−1/2}t^{−3/2}e^{−x²/(4t)}`, StochasticCalculus §6.2's density for `B`
  to hit `x/√2`; in step 2, `D` and `−I_{e_q}` are exponential of rate `√q`.
- `X_t = −ct`, which has no density: `T_x = x/c`, both sides of the measure form equal
  `∫ f(x/c, x)(x/c) dx`; in steps 1–2, `D = 0` and `−I_{e_q} = ce_q` has rate `q/c = Φ(q)`.
  Negative control: the density form needs its hypothesis, since here `P(T_x ∈ dt) = δ_{x/c}`.

*Needs:* 1.2–1.4, 2.1, 2.2; LevyProcesses 5.1; Mathlib `complexMGF`.

### 2.4 Regularity of 0

Define `HasUnboundedVariation T` (`σ² > 0` or `∫_{[−1,1]} |x| dν = ∞`). Prove
`IsSpectrallyPositive.regular`: almost surely `T_0 = 0`; `X` takes positive values at arbitrarily
small times almost surely iff it has unbounded variation; with bounded variation `X ≤ 0` on some
`[0, ε)` almost surely.

(K14, Theorem 6.5, p. 156, and §8.1, "Regularity", p. 232, for `−X`; B96, Theorem VII.1 (`T_0 = 0`)
and Corollary VII.5, (ii)–(iv), for `−X`, whose proof lets `λ → ∞` in (3) of §VII.1 as step 3
does; K14, Lemma 2.12, p. 56, relates the triplet condition to paths of unbounded variation, which
is not a target here.) Route (proved here; it follows K14, Exercises 6.2 (iii) and 6.8,
pp. 193–195, for `−X`, without the general factorization):

1. `T_0 = 0`: 2.2 at `x = 0`.
2. Duality (K14, Lemmas 3.4–3.5, pp. 77–78; B96, Proposition VI.3): `X_s − I_s` has the law of
   `sup_{u≤s} X_u`, so `P(X_s = I_s) = P(τ⁺ ≥ s)`, `τ⁺ = inf{s > 0 | X_s > 0}`.
3. With `D` as in 2.3, step 2, for `θ > Φ(q)`, `E e^{−θD} = q(θ − Φ(q))/(Φ(q)(ψ(θ) − q))`, so
   `P(D = 0) = lim_{θ→∞} E e^{−θD} = qd/Φ(q)`, `d = lim θ/ψ(θ)`; with step 2,
   `E[1 − e^{−qτ⁺}] = ∫ qe^{−qs} P(X_s = I_s) ds = qd/Φ(q)`.
4. `d = 0` iff unbounded variation (1.2). If `d = 0`, `τ⁺ = 0` almost surely. If `d > 0`, letting
   `q → ∞`, `P(τ⁺ > 0) = lim_q qd/Φ(q) = 1` (`Φ(q)/q → d`, 1.3). For `X_t = −ct`, directly:
   `τ⁺ = ∞`, `D = 0`, `d = 1/c`.

**Checks.**

- `−t`: `τ⁺ = ∞`, `d = 1`, `E[1 − e^{−qτ⁺}] = 1 = q/q`. `√2 B` and the stable processes, `α < 2`
  (`∫_{(0,1]} x · x^{−1−α} dx = ∞`), have unbounded variation; `N_t − 2t` stays at `−2t` until its
  first jump.
- Negative control for "infinitely many small jumps imply regularity": `G_t − 2t`, `G` the gamma
  process (`ν(dx) = x^{−1}e^{−x}dx`), has bounded variation, `ψ(λ) = 2λ − log(1 + λ)`, `δ = 2`.

*Needs:* 1.2, 1.3, 2.2, 2.3; LevyProcesses 1.3.

### Examples

- **Comparison with the hitting-time theorem** of BranchingProcessesAndRandomGraphs 1.1: for a walk
  from `k` with independent identically distributed integer steps `≥ −1`,
  `t·P(first hit of 0 at t) = k·P(S_t = 0)`. Steps `≥ −1` are the discrete "no negative jumps", and
  the measure form of Kendall's identity has the same shape. Neither is derived from the other here.

### Dependencies

Layer 1; LevyProcesses 1.1, 1.3, 3.1, 3.2, 4.1, 5.1; StochasticCalculus §2.3 (§6.2 in Checks);
SkorokhodSpace 1.4, 3.1, 3.2; Mathlib's right-continuous hull of a filtration. Within the layer,
2.2 uses 2.1, 2.3 uses 2.1–2.2, 2.4 uses 2.2–2.3.

## Layer 3: the reflected process and its local time

### 3.1 The running infimum

Prove `IsSpectrallyPositive.ae_continuous_runningInf`: almost surely `I` is continuous. Proved
here: `I` is nonincreasing and right-continuous, and a downward jump of `I` would need a negative
jump of `X`.

**Checks.** Negative control: `x = −1_{[1,∞)}` has `I` jumping at `1`.

*Needs:* 1.1, 2.1.

### 3.2 The strong Markov property of `X − I`

Define `restart τ x = x(τ + ·) − x(τ)` and `reflectFrom z y t = z + y(t) − min(0, z + I_t(y))`. Prove
`reflected_add`: for every path, `(x − I)(τ + t) = reflectFrom((x − I)(τ), restart τ x)(t)`. Prove
`IsSpectrallyPositive.reflected_strongMarkov`: under LevyProcesses 5.1's hypotheses on the
filtration (met by `F₊`, 2.1, in every application below) and for an almost surely finite
stopping time `τ`, for `A ∈ F_τ` and measurable `G ≥ 0`,
`E[G((X − I)_{τ+·}); A] = E[∫ G(reflectFrom(X_τ − I_τ, y)) Q(dy); A]`.

(DLG, §1.1.2, p. 20; B96, Proposition VI.1, for `−X`.) Proved here: `reflected_add` splits
`inf_{s≤τ+t} x(s)` at `τ`; then LevyProcesses 5.1 for `restart τ`, read on `D` through
SkorokhodSpace 1.4 (evaluations generate the Borel σ-algebra), and Fubini.

**Checks.** `reflectFrom 0 y = y − I(y)` when `y(0) = 0` (then `I_t(y) ≤ 0`; for `y ≡ 1` the left
side is `1`, the right side `0`); at `τ = T_x`, `X_τ − I_τ = 0` (2.1), so `X − I` starts afresh
from `0`.

*Needs:* 2.1, 3.1; LevyProcesses 5.1; SkorokhodSpace 1.4, 1.5.

### 3.3 The local time `−I`

Prove `IsSpectrallyPositive.runningInf_isLocalTime`: almost surely, (i) if `s ≤ t` and `I_t < I_s`
then `X_u = I_u` for some `u ∈ [s, t]`; (ii) the Stieltjes measure `d(−I)` on `ℝ≥0`, with
`d(−I)(s, t] = I_s − I_t` and `d(−I){0} = 0`, satisfies `d(−I){u | X_u ≠ I_u} = 0`; (iii)
`T_x = inf{t | −I_t > x}`. The interval masses leave the mass at `0` free, and an atom there would
pass the support condition (`X_0 = I_0`), so the statement fixes it. With 3.1, and 3.2 at
`τ = T_x`, `−I` is a local time of `X − I` at `0`: continuous, nondecreasing, carried by the zero
set, and regenerating at its inverse times. The roadmap fixes `L = −I` (Conventions).

(DLG, §1.1.2, p. 21, and K11, p. 546, take `−I` as the local time; K14, §6.1, p. 160, items 2–3, and
§8.1, p. 233, and B96, Theorem VII.1, take the supremum as the local time of a spectrally negative
process.) Proved here, through intermediate levels, without regularity or unbounded variation
(with bounded variation an infimum may be reached only as a left limit at a jump time, as for
`N_t − ct` on `[0, τ_1]`, `τ_1` the first jump):

1. (i): for `−a ∈ (I_t, I_s)`, `T_a ∈ [s, t]` and `X_{T_a} = I_{T_a} = −a` (2.1).
2. (iii): `{t | x(t) < −a}` and `{t | I_t < −a}` have the same infimum.
3. (ii): `−I` is continuous and nondecreasing (3.1) with right-continuous inverse `a ↦ T_a` (iii),
   so `d(−I)` is the image of Lebesgue measure on `{a ≥ 0 | T_a < ∞}` under `a ↦ T_a`; it has no
   atoms (none at `0` in particular), and `d(−I){X ≠ I} = Leb{a | X_{T_a} ≠ I_{T_a}} = 0` by 2.1.

**Checks.**

- `√2 B`: `E[−I_1] = √2 · √(2/π) = 2/√π`. `X_t = −ct`: `−I_t = ct`, `d(−I) = c dt`, carried by
  `{X = I} = ℝ≥0`.
- Negative control for the normalization: for `√2 B`, Tanaka's formula for the nonnegative
  semimartingale `X − I` with `1{X − I > 0}` gives the right local time at `0` as `2(−I)`
  (`⟨X⟩_t = 2t`); the symmetric local time is `−I`, the left one being `0`. Taking `2(−I)` as `L`
  would halve `n`: `n(ζ > 1) = 1/(2√π)` instead of `1/√π` (5.1).

*Needs:* 2.1, 3.1, 3.2.

### Dependencies

Layer 1 (1.1), 2.1; LevyProcesses 5.1; SkorokhodSpace 1.4–1.5.

## Layer 4: Itô's excursion theorem for `X − I`

### 4.1 The excursion space

Define `lifetime` and `excursionSet` (nonnegative paths with `0 < ζ < ∞`). Prove
`measurableSet_excursionSet`: both are Borel. Proved here: `ζ(ω) > s` iff `ω(r) ≠ 0` for some
rational `r > s` (right-continuity); nonnegativity is tested at rational times; evaluations are
Borel (SkorokhodSpace 1.4). Positivity inside the lifetime is not part of the carrier: tested at
rational times it would miss an isolated irrational zero. 4.2 proves for the excursions the stronger
property of a positive infimum on compact subintervals, which is Borel: it suffices on rational
`[r, r'] ⊂ (0, ζ)`, where a càdlàg path has the infimum of its values at the rationals, `r'` included.

**Checks.**

- `max(0, s(1 − s))` and `(1 − s)₊` are in the space, with `ζ = 1`; `(1 − s)₊` is an excursion of
  `N_t − t` that starts with a unit jump and has no further jump before it returns. `1_{[0,1)}` is
  in the carrier, with `ζ = 1`, but is not an excursion of any spectrally positive process: it dies
  by a downward jump, which 4.2, step 1, rules out. `ω(s) = s(1 − s)(s − 1/√2)²` on `[0, 1]`, `0`
  after, is in the space and positive at every rational time of `(0, 1)`, but its infimum over
  `[1/2, 3/4]` is `0`: the property of 4.2 excludes it. Negative controls: the zero path (`ζ = 0`);
  `ω(s) = s` (`ζ = ∞`); `−1_{[0,1)}`.

*Needs:* SkorokhodSpace 1.1, 1.4.

### 4.2 Itô's excursion theorem

Define `excursionStart`, `excursionAt`, `excursionPointMeasure` (`∑ δ_{(a, e_a)}` over the levels
`a > 0` with `T_{a−} < T_a < ∞`) and `IsExcursionMeasure Q n` (`n` σ-finite, carried by
`excursionSet`, and the point measure is SpatialPointProcessFoundations 5.1's
`IsPoissonRandomMeasure` with intensity `Leb|_{(0,∞)} ⊗ n`). Prove
`IsSpectrallyPositive.ae_excursionAt`: almost surely, for every such level `a`, `e_a` is in
`excursionSet`, `ζ(e_a) = T_a − T_{a−}`, and `inf_{[s, s']} e_a > 0` whenever
`0 < s ≤ s' < ζ(e_a)`. Prove `IsSpectrallyPositive.existsUnique_isExcursionMeasure`: if `Φ(0) = 0`,
exactly one `n` qualifies. Prove `IsExcursionMeasure.ae_inf_pos`: `n`-almost every path has a
positive infimum on every `[s, s'] ⊂ (0, ζ)`. Define `stopBefore τ x` (`x` on `[0, τ)`, frozen at
`x(τ−)` from `τ` on) and prove `IsExcursionMeasure.lintegral_excursionPointMeasure`, the
**compensation formula**: if `Φ(0) = 0`, for measurable `H ≥ 0` of a time, a path and a mark,
`E ∑_a H(T_{a−}, stopBefore T_{a−} X, e_a) = E ∫_0^∞ da ∫ H(T_a, stopBefore T_a X, ω) n(dω)`,
summed over the points `(a, e_a)`: the test may depend on the path before the excursion. Through
3.3, step 3 (`∫ g(T_a) da = ∫ g d(−I)`), this is B96's Corollary IV.11 and M01's Master formula
(p. 15) for the local time `−I`.

(K14, Theorem 6.14 (i), p. 168, for `−X`, whose condition `lim sup (−X) = ∞` is `Φ(0) = 0`, with the
excursion space of Definition 6.13, p. 168; B96, Theorem IV.10 (i) and Corollary IV.11, with
Theorem VII.1 for `−X`; DLG, §1.1.2, pp. 20–21; K11, p. 546.) Route:

1. Single excursions, by stopping at deterministic rational times `r` with the `F_r`-measurable
   level `I_r`. On `{X_r = I_r}`, simple Markov at `r` and `T_0 = 0` (2.4) make `X` pass below `I_r`
   at once. On `{X_r > I_r}`, the first time `σ_r ≥ r` with `min(X_{σ_r−}, X_{σ_r}) ≤ I_r` is
   announced by the `F₊`-stopping times `inf{s ≥ r | X_s < I_r + 1/k}` (the rational-time argument
   of 2.1; `X` passes downward levels continuously), so `X` does not jump at `σ_r`
   (quasi-left-continuity, from LevyProcesses 5.1; B96, Proposition I.7), `X_{σ_r} = I_r`, and
   strong Markov at `σ_r`, localized as in 2.3, with `T_0 = 0` makes `X` pass below `I_r` at once.
   Neither step uses unbounded variation. Intersect over rational `r`; in any gap `(T_{a−}, T_a)`
   each rational `r` has `I_r = −a` and `X_r > I_r` (otherwise `T_a = r`), hence `σ_r = T_a`. So
   `X` and its left limits stay above `−a` on the gap, and `X_{T_a−} = X_{T_a} = −a`:
   `ζ(e_a) = T_a − T_{a−}`, and `e_a` has a positive infimum on every compact subinterval of
   `(0, ζ)`, where a càdlàg path reaches its infimum as a value or a left limit.
2. Levels and stationarity. Since `Φ(0) = 0`, every `T_a` is finite (2.2). The excursions at levels
   in `(a, a + b]` are those at levels in `(0, b]` of `restart (T_a) X`, independent of `F₊_{T_a}`
   with law `Q` (2.1, 3.2): the restrictions to strips `(a, a + b] × D` are independent with laws
   depending only on `b`.
3. Measurability of the random measure, which `IsPoissonRandomMeasure` requires. `(a, x) ↦ T_a(x)`
   is jointly Borel (right-continuous in `a`, Borel in `x`), and so are `T_{a−}(x)` and every
   evaluation of `e_a(x)`. Enumerate the positive rationals as `(r_k)` and let `a_k = −I_{r_k}`. For
   every path, a rational in a gap `(T_{a−}, T_a)` has `−I_r = a`, so `r_k` lies in a gap of the
   point measure iff `a_k > 0` and `T_{a_k−} < r_k < T_{a_k} < ∞`, and every such gap contains some
   `r_k`. The guard `a_k > 0` is needed: on the path equal to `0` until time `1` and to `−1` after,
   each rational `r < 1` passes the other tests at level `0`, which the point measure excludes. So
   `excursionPointMeasure x` is the sum over `k` of `δ_{(a_k, e_{a_k})}` restricted to the event that
   `r_k` lies in such a gap containing no `r_j`, `j < k`; each term is Borel in `x` (SkorokhodSpace
   1.4), hence so is `x ↦ excursionPointMeasure x A` for Borel `A`, on all of `D`.
4. Counting and finite mean. For Borel `A ⊆ {ζ > ε}`, finitely many excursions in `A` have levels in
   `(0, a]` (disjoint gaps of length `> ε` before `T_a`); their number `N_A(a)` has unit jumps and
   stationary independent increments (step 2), so `P(N_A(h) = 0) = e^{−λh}` for some `λ ∈ [0, ∞)`
   (`N_A(h) → 0` as `h ↓ 0`). If `λ = 0`, `N_A = 0` almost surely. If `λ > 0`: the `m` cells of
   `(0, 1]` carry independent copies of `N_A(1/m)`, and `1 − (1 − P(N_A(1/m) ≥ 2))^m`, the chance
   that some cell carries two points, tends to `0` (finitely many points, at distinct levels). So
   `m P(N_A(1/m) ≥ 2) → 0`, hence `P(N_A(h) ≥ 2) = o(h)` by monotonicity in `h`, and
   MarkovChainsAndRenewal 7.2 makes `N_A` a Poisson process of rate `λ` (StochasticCalculus §0.6).
   Either way `E N_A(1) = λ < ∞`. Set `n(A) = E N_A(1)`; it is countably additive and finite on each
   `{ζ > ε}`, hence σ-finite. (The bound `N_{ζ>ε}(1) ≤ T_1/ε` gives only almost sure finiteness:
   `E T_1 = ∞` for the stable processes.)
5. For `f ≥ 0` supported in `(0, a] × {ζ > ε}`, steps 2 and 4 over short strips give
   `E exp(−∫ f dN) = exp(−∫ (1 − e^{−f}) d(Leb ⊗ n))`; monotone convergence removes the support
   condition, and SpatialPointProcessFoundations 5.2 (Laplace functionals of this form characterize
   Poisson random measures; [LP, Theorem 3.9, p. 23], for an s-finite intensity) concludes.
   Uniqueness: the intensity is the mean measure (`IsPoissonRandomMeasure.intensity_eq`). By step 1,
   `n` gives no mass to the Borel set of paths outside `excursionSet` or failing the
   rational-endpoint infimum condition, which is `ae_inf_pos`.
6. Compensation formula (proved here). For `0 < c < d`, `B ∈ F₊_{T_c}` and Borel `A ⊆ {ζ > ε}`,
   the number of excursions with levels in `(c, d]` and marks in `A` is independent of `F₊_{T_c}`
   (step 2) with mean `(d − c)n(A)` (step 4): `E ∑ G(a, X, e_a) = E ∫ da ∫ G(a, X, ω) n(dω)` for
   `G = 1_{(c,d]}(a)1_B(x)1_A(ω)`. These generate the product of the predictable σ-algebra of the
   level filtration `(F₊_{T_a})_a` with the Borel sets of marks; a monotone class theorem extends
   the identity to every nonnegative `G` measurable for it, and `ε ↓ 0` removes `{ζ > ε}`.
   `T_{a−}` and each evaluation of `stopBefore T_{a−} x` are adapted and left-continuous in `a`
   (`X_{T_{b−}−} = −b`, step 1), so `H(T_{a−}, stopBefore T_{a−} x, ω)` qualifies (SkorokhodSpace
   1.4). On the right, `T_{a−} = T_a` except at the countably many excursion levels.

**Checks.**

- `−ct`: no excursions, `n = 0`, zero intensity (SpatialPointProcessFoundations 5.1, Check `Λ = 0`);
  in step 4 every `λ` is `0`.
- Negative control for the strict past: with `Cadlag.stop T_{a−} X` instead of `stopBefore`, the
  test `1{w(τ) > inf_{s≤τ} w(s)}` on levels in `(0, 1]` has mean `1/2` on the left for `N_t − 2t`
  (excursions start by a jump at `T_{a−}`; `n` has mass `1/2`, 4.3) and `0` on the right.
- Negative control for `Φ(0) = 0`: for `N_t − t/2`, `T_a = ∞` for `a > −I_∞` and the last excursion
  is infinite; the point measure is not Poisson with intensity `Leb|_{(0,∞)} ⊗ n` (K14,
  Theorem 6.14 (ii), stops the process at the first infinite excursion).

*Needs:* 2.1, 2.2, 2.4, 3.2, 4.1; LevyProcesses 5.1; SpatialPointProcessFoundations 5.1, 5.2;
StochasticCalculus §0.6; MarkovChainsAndRenewal 7.2; SkorokhodSpace 1.4.

### 4.3 The lifetime and the drift

Prove `IsExcursionMeasure.lintegral_one_sub_exp_lifetime`: if `Φ(0) = 0`, there is `d ≥ 0`, zero iff
unbounded variation, with `Φ(q) = dq + n(1 − e^{−qζ})` for `q ≥ 0`. Prove
`IsExcursionMeasure.ae_apply_zero`: with unbounded variation, `ω(0) = 0` for `n`-almost every `ω`.
So `n(ζ > t) < ∞` for `t > 0`.

(K14, (6.12), p. 169, and Theorem 6.7, p. 159, for `−X`; B96, Theorem IV.8 and Corollary IV.6, for a
Markov process; DLG, §3.2.2, p. 81, `N(1 − e^{−λσ}) = ψ^{−1}(λ)` with unbounded variation; DLG,
p. 21, excursions start at `0`.) Route (proved here):

1. `T_a = Z_a + ∑_{b≤a} ζ(e_b)`, `Z_a = Leb{s ≤ T_a | X_s = I_s}`; `a ↦ Z_a` is a continuous
   nondecreasing Lévy process (3.2 at `T_a`), hence `Z_a = da` (LevyProcesses 2.2, 3.1).
2. `E e^{−q∑ζ} = exp(−a n(1 − e^{−qζ}))` (4.2, SpatialPointProcessFoundations 5.2); compare with 2.2.
3. `d = lim Φ(q)/q`, since `n(1 − e^{−qζ})/q → 0`; `d = 0` iff unbounded variation (2.4, step 4).
4. With unbounded variation, an excursion starting by a jump needs a jump of `X` at a time with
   `X(t−) = I_t`, which almost surely does not happen (DLG, p. 20, under unbounded variation).

**Checks.**

- `−ct`: `d = 1/c`, `n = 0`.
- `N_t − 2t` (`r = 1`): `d = 1/2`; excursions start with a unit jump, `n` has mass `1/2`, each lasts
  the first passage below `−1`, so `n(1 − e^{−qζ}) = (1 − e^{−Φ(q)})/2`, and
  `Φ = q/2 + (1 − e^{−Φ})/2` is `q = ψ(Φ)` with `ψ(λ) = 2λ + e^{−λ} − 1`.

*Needs:* 2.2, 2.4, 3.2, 4.2; LevyProcesses 2.2, 3.1; SpatialPointProcessFoundations 5.2.

### 4.4 The Markov property under `n`

Define `killedFrom y x` (`y + x` up to the first passage of `x` below `−y`, then `0`). Prove
`IsExcursionMeasure.lintegral_stop_mul_shift`: for `t > 0` and measurable `F, G ≥ 0`,
`n(F(ω stopped at t) G(ω(t + ·)); ζ > t) = n(F(ω stopped at t) ∫ G(killedFrom(ω(t), x)) Q(dx); ζ > t)`,
with SkorokhodSpace 1.5's `Cadlag.stop` and `Cadlag.shift`.

(K11, Proposition 4, p. 547, in the stable case; DLG, p. 21, for the excursions below the supremum;
B96, §IV.4, the paragraph after Lemma IV.9, for a Markov process.) Route (proved here):

1. If `n(ζ > t) = 0`, both sides vanish. Otherwise `N_{ζ>t}` is a Poisson process of rate
   `n(ζ > t) ∈ (0, ∞)` (4.2, step 4); its first point has a finite level `b` and
   `e_b ∼ n(· | ζ > t)`.
2. `σ = T_{b−} + t` is an `F₊`-stopping time (2.1): it is the first time `u` at which the age
   `u − g_u` of the excursion straddling `u` is `t` **and** `X_u > I_u`, `g_u = inf{v | I_v = I_u}`
   (B96's `g_1(a) + a` in §IV.4 has the same strict test), and `{σ ≤ s}` is the union over rational
   `r ≤ s` of the `F_s`-events `{X_r > I_r, g_r + t ≤ s, I_{g_r+t} = I_r < X_{g_r+t}}` (4.2, step 1).
   Age alone fails for `N_t − 2t`: an excursion whose initial unit jump is followed by no jump for
   half a unit has lifetime `1/2`, and its age is `1/2` at its end, where `X = I`.
3. On `{ζ(e_b) > t}`, `e_b(t + ·) = killedFrom(e_b(t), restart σ X)` and `e_b` stopped at `t` is
   `F₊_σ`-measurable; LevyProcesses 5.1 at `σ`.

**Checks.** `√2 B`: after `t`, `√2` times Brownian motion killed at `0`. `F = G = 1`: both sides are
`n(ζ > t)`.

*Needs:* 3.1, 3.2, 4.2, 4.3; LevyProcesses 5.1; SkorokhodSpace 1.5.

### Dependencies

Layers 2–3; SpatialPointProcessFoundations 5.1–5.2; StochasticCalculus §0.6; MarkovChainsAndRenewal
7.2; LevyProcesses 2.2, 3.1, 5.1; SkorokhodSpace 1.1, 1.4, 1.5. Within the layer, each item uses the
earlier ones.

## Layer 5: the stable case: the normalized excursion

Here `1 < α ≤ 2`, `Q` is the law of 1.4 and `n` its excursion measure (4.2; `Φ(0) = 0`).

### 5.1 Scaling and the lifetime

Define `scale α c ω = (c^{1/α}ω(s/c))_s`. Prove `IsExcursionMeasure.map_scale` (`scale α c` maps `n`
to `c^{1/α}n`) and `IsExcursionMeasure.measure_lt_lifetime` (`n(ζ > t) = t^{−1/α}/Γ(1 − 1/α)`). The
lifetime density under `n` is `lifetimeDensity α a = a^{−1−1/α}/(αΓ(1 − 1/α)) = p_a(0)/a`.

(K11, §2.1, pp. 546–547; M01, Proposition 1, p. 15, and Lemma 7, (13) at `t = 0`, p. 21, the
density `p_a(0)/a` for `−X`, with local time `−I`; C97, §2, (1), the tail `t^{ρ−1}/Γ(ρ)` under
Silverstein's normalization of the local time, which is `n(ζ > t)` at `ρ = P(X_1 ≥ 0) = 1 − 1/α`;
B96, §VIII.4, the same tail when the inverse local time has exponent `λ^{1−ρ} = λ^{1/α} = Φ(λ)`,
that is for `L = −I`, and Lemma VIII.14 for the scaling.) Route (proved here): `c^{1/α}X_{·/c}`
has law `Q` (1.4) and excursion `scale α c (e_b)` at level
`c^{1/α}b`; uniqueness in 4.2 and the image `c^{−1/α}Leb` of `Leb` give the scaling. With `d = 0`
(2.4) and `Φ(q) = q^{1/α}`, `n(1 − e^{−qζ}) = q^{1/α}` (4.3); the stated density has the same
Bernstein exponent (`∫ (1 − e^{−qa})a^{−1−β}da = Γ(1 − β)q^β/β`), and Tau Ceti's
`eq_of_eqOn_bernsteinLevyKhintchineExponent` identifies the two; `p_a(0) = a^{−1/α}p_1(0)` (1.4).

**Checks.**

- `α = 2`: `n(ζ > 1) = 1/√π`, density `a^{−3/2}/(2√π) = p_a(0)/a`. With each process indexed by its
  own `−I`, `n_{√2B} = 2^{−1/2}(ω ↦ √2ω)_* n_B` (`n_B(ζ > t) = √(2/(πt))`, from `Φ_B(q) = √(2q)`);
  for the law at lifetime one the comparison is the plain `√2` scaling (5.2).
- Negative control: without the factor `c^{1/α}`, `n(ζ > ct) = c^{−1/α}n(ζ > t)` would fail.

*Needs:* 1.4, 2.4, 4.2, 4.3; Tau Ceti `eq_of_eqOn_bernsteinLevyKhintchineExponent`.

### 5.2 The disintegration by lifetime and the normalized excursion

Define `lifetimeDensity`, `IsLifetimeDisintegration α n κ` (`κ(a) = 0` for `a ≤ 0`; for `a > 0` a
probability measure carried by `{ζ = a}`, measurable in `a`, with `scale α c (κ(a)) = κ(ca)` and
`n = ∫_0^∞ κ(a) lifetimeDensity α a da`) and `IsNormalizedExcursionLaw α n e` (`e = κ(1)`). Prove
`IsExcursionMeasure.existsUnique_isLifetimeDisintegration`. `N^{(1)} = κ(1)` is the law of the
**normalized excursion** `X^exc`, characterized by scaling.

(K11, §2.1, p. 547, properties (i)–(iii), with a reference there to C97; C97, §3, defines the
normalized excursion as the image of `n(· | ζ > t)` under rescaling to lifetime `1`, which does not
depend on `t`, and so does B96, §VIII.4, with the disintegration (9); M01, Proposition 1, p. 15,
for `−X`.) Route: `D` is Polish (SkorokhodSpace 1.2); `n` on `{ζ ∈ [m, M]}`, finite by 5.1,
disintegrates along `ζ` (Mathlib's
`MeasureTheory.Measure.condKernel` for the image of `n` under `ω ↦ (ζ(ω), ω)`); by 5.1 and
uniqueness of disintegrations, `scale α c (κ'(a)) = κ'(ca)` for almost every `a`, for each `c`;
Fubini in `(a, c)` gives `a_0` with `κ(a) = scale α (a/a_0)(κ'(a_0))` a disintegration. Uniqueness:
two such `κ` agree at almost every `a`, hence at one, hence at all by scaling.

**Checks.**

- `α = 2`: `N^{(1)}` is `√2` times the normalized Brownian excursion (K11, p. 547; stated in 6.3
  as the comparison with ContinuumRandomTrees 4.3 and 5.5).
- Negative control: `κ(a) = δ_{ω_a}` for one fixed excursion of each lifetime is scaling-compatible
  and carried by `{ζ = a}`, but does not integrate to `n`.

*Needs:* 5.1; SkorokhodSpace 1.2; Mathlib `MeasureTheory.Measure.condKernel`.

### 5.3 The prefix density

Define `firstPassageDensity`. Prove `IsNormalizedExcursionLaw.lintegral_stop`: for `0 < t < 1` and
measurable `F ≥ 0`, `N^{(1)}(F(ω stopped at t)) = n(F(ω stopped at t) q_{1−t}(ω(t)); ζ > t)/p_1(0)`.
Equivalently, with K11's `Γ_t(x) = α q_{1−t}(x)/∫_{1−t}^∞ q_s(x) ds`, `N^{(1)}(F) = n(FΓ_t(X_t) | ζ > 1)`.

(K11, Proposition 6 and (8)–(11), pp. 548–549, with `θ` for `α`.) Route, after K11's proof:

1. Fix `t < t' < 1`. For measurable `F ≥ 0` of the path on `[0, t']` and `h ≥ 0`, 4.4 and Kendall
   (2.3, 1.4) give `n(F h(ζ); ζ > t') = ∫ du h(u) n(F q_{u−t'}(ω(t')); ζ > t')`, and 5.2 gives
   `∫ du h(u) lifetimeDensity α u κ(u)(F)`: the integrands agree for almost every `u > t'`.
2. Continuous determining tests: `F(ω) = f(∫ g_1 ω, …, ∫ g_k ω)`, `f` bounded continuous, `g_i`
   continuous with compact support in `(0, t')`. Then `κ(u)(F) = κ(1)(F ∘ scale α u)` (5.2), and
   `u ↦ F(scale α u ω)` is continuous for every path (scaling acts on the `g_i`; dominated
   convergence); `u ↦ n(F q_{u−t'}(ω(t')); ζ > t')` is continuous on `(t', ∞)` (continuity of `p`,
   1.4; `q_s` bounded for `s ≥ ε`, K11, p. 548; `n(ζ > t') < ∞`). So they agree at `u = 1`, where
   `lifetimeDensity α 1 = p_1(0)` (1.4).
3. Monotone class: these `F` form an algebra of bounded functions, containing the constants and
   closed under products, that generates the σ-algebra of `ω` on `[0, t')` (each `ω(s)`, `s < t'`,
   is a limit of averages `∫ g ω`, by right-continuity; SkorokhodSpace 1.4). Both sides of the
   identity at `u = 1` are integrals against finite measures, so the functional monotone class
   theorem extends it to every bounded measurable `F` of the path on `[0, t')`, and monotone
   convergence to every measurable `F ≥ 0` of the path stopped at `t`. Finally, 4.4 at `t` and the
   killed semigroup identity `E_y[q_{1−t'}(X_{t'−t}); T_0 > t' − t] = q_{1−t}(y)` (strong Markov at
   time `t' − t`) replace `q_{1−t'}(ω(t'))` by `q_{1−t}(ω(t))`.

**Checks.** `F = 1`: total mass `lifetimeDensity α 1/p_1(0) = 1`. Negative controls: without the
division the mass would be `p_1(0)`, `≈ 0.2821` for `α = 2`; at `t = 0` the formula fails, since
`ω(0) = 0` (5.4) and `q_1(0) = 0` would give mass `0` for `F = 1`.

*Needs:* 1.4, 2.3, 4.4, 5.2; SkorokhodSpace 1.4.

### 5.4 The shape of the normalized excursion

Prove `IsNormalizedExcursionLaw.ae_shape`: `N^{(1)}`-almost surely `ω(0) = 0`, `ω > 0` on `(0, 1)`,
`ω(1−) = 0` and `ω = 0` on `[1, ∞)`. (DLG, p. 21, for `N`; K11, p. 546, takes `ω(0) = 0` in its
space.) Proved here: the properties hold `n`-almost everywhere (4.3 with unbounded variation; 4.2,
`ae_inf_pos`; 4.1; `X_{T_b−} = −b` by 2.1), are invariant under `scale α c`, and pass to every
`κ(a)` by 5.2.

**Checks.** Negative control: `ω(0) = 0` fails for the excursions of `N_t − 2t`, which start at `1`;
it needs unbounded variation (4.3), which every stable process with `1 < α ≤ 2` has.

*Needs:* 2.1, 4.1–4.3, 5.2.

### Dependencies

Layers 1, 2 (2.1, 2.3, 2.4) and 4; SkorokhodSpace 1.2, 1.4; Tau Ceti's Bernstein uniqueness;
Mathlib's disintegration. Within the layer, each item uses the earlier ones.

## Layer 6: the stable bridge and Vervaat's theorem

### 6.1 The stable bridge

Define `stopUnit t f = f(min(·, t))` and `IsStableBridgeLaw α Q B`: `B` is a probability measure on
`D([0,1];ℝ)` with `f(1) = 0` almost surely and, for `t < 1` and measurable `F ≥ 0`,
`∫ F(stopUnit t f) B(df) = E[F(X stopped at t) p_{1−t}(−X_t)/p_1(0)]`. Prove
`existsUnique_isStableBridgeLaw`. `B` is the law of the bridge `X^br`, and `X^br(1−) = 0`.

(K12, Proposition 6.9 (ii), p. 3163; C97, (9), §4; B96, §VIII.3, (8) and the uniqueness stated
after it, with the definition through (6), Lemma VIII.10 and Proposition VIII.11; CUB, Theorem 1,
pp. 4–5, constructs bridges of Feller processes with continuous transition densities; the route
below builds this one directly.) Route (proved here):

1. Consistency: `p_{1−t}(−X_t)/p_1(0)`, `t < 1`, is a mean-one martingale (Chapman–Kolmogorov
   `p_1(0) = ∫ p_t(y)p_{1−t}(−y) dy`, 1.4), so the reweighted laws of the path stopped at `t` are
   consistent.
2. Existence on `[0, 1)`: along `t_j = 1 − 2^{−j}`, Ionescu-Tulcea's theorem (Mathlib's
   `ProbabilityTheory.Kernel.trajMeasure`), started at the zero path, with the Markov kernels that
   send a path `w` stopped at `t_j` to the law of
   `Cadlag.stop t_{j+1} (Cadlag.concat t_j w (w(t_j) + y))` (SkorokhodSpace 1.5's `concat` takes its
   second path literally) under `Q(dy)` reweighted by
   `p_{1−t_{j+1}}(−w(t_j) − y(t_{j+1} − t_j))/p_{1−t_j}(−w(t_j))`, a probability by
   Chapman–Kolmogorov (arbitrary where the denominator vanishes), gives compatible stopped paths
   with the laws of step 1. Patching them gives a càdlàg path on `[0, 1)`.
3. Left limit at `1`: the finite-dimensional densities at times in `(0, 1)`,
   `∏ p_{t_{i+1}−t_i}(x_{i+1} − x_i)/p_1(0)` with `x_0 = x_{n+1} = 0`, are invariant under
   `t_i ↦ 1 − t_{n+1−i}`, `x_i ↦ −x_{n+1−i}`. So the values `(f(r))` at rational `r ∈ [1/2, 1)` have
   the joint law of `(−f(1 − r))`, which tends to `0` as `r ↑ 1` (`f(0) = 0`, right-continuity,
   absolute continuity on `[0, 1/2]`, no jumps at fixed times). Càdlàg regularity extends this limit
   along rationals to all times: `f(1−) = 0`; set `f(1) = 0`.
4. Uniqueness: laws on `[0, t]`, `t < 1`, and `f(1) = 0` fix the laws at a dense set of times
   containing `1` (SkorokhodSpace 1.4 on `[0, 1]`).

**Checks.** At `t = 0` the density is `1`; `α = 2`: `√2` times the Brownian bridge (6.3,
comparison with ContinuumRandomTrees). Negative control:
the law with `f(1) = 1` instead satisfies the condition on every `[0, t]`, `t < 1`; the clause
`f(1) = 0` excludes it.

*Needs:* 1.4; SkorokhodSpace 1.3, 1.4, 1.5; Mathlib `ProbabilityTheory.Kernel.trajMeasure`.

### 6.2 The minimum of the bridge

Prove `IsStableBridgeLaw.ae_existsUnique_min`: almost surely `f(0) = 0`, `f` is continuous at `1`,
and the infimum is reached, as a value or a left limit, at exactly one time `g ∈ (0, 1)`, where `f`
is continuous. These are the hypotheses of SkorokhodSpace 3.4's `CadlagUnit.continuousAt_vervaat`.

(K12, proof of Proposition 6.9, p. 3163; K14, p. 171, and B96, Proposition VI.4 with the remark
before Theorem VI.5, for the uniqueness of the times of the maxima of a Lévy process that is not
compound Poisson, applied to `−X`; B96, Exercise VIII.6, for the stable bridge; V79, Theorem 1,
p. 143, for the Brownian bridge.) Route (proved here):

1. For `X` and rationals `a < b < c < d`, the infima of `X` (values and left limits) over `[a, b]`
   and `[c, d]` differ almost surely: `X` has no jump at these fixed times, so the first infimum is
   `F_b`-measurable and the second is `X_c` plus a functional of the increments after `c`; the gap
   increment `X_c − X_b` is independent of `F_b` and those increments jointly, and has a density
   (LevyProcesses 5.1 at fixed times, 1.4). Two minimizing times `g < g'` over `[0, t]`, values or
   left limits, lie in such separated blocks (`a < g ≤ b < c < g' ≤ d`, or `g = a = 0`), so the
   minimizing time is unique. It is not `0` (`T_0 = 0`, 2.4), and `X` is continuous there:
   `X_{g−} = I_g` at a jump time does not happen (DLG, p. 20, under unbounded variation, 2.4).
2. Transfer to the bridge on `[0, t]`, `t < 1` rational, by 6.1's density. The infimum over `[0, 1]`
   is below `0 = f(0) = f(1−) = f(1)` (step 1 near `0`), so it is reached in `(0, 1)`, and two
   minimizing times would lie in one `[0, t]`. Continuity at `1` is `f(1−) = 0 = f(1)` (6.1).

**Checks.** The path through `0, −1, 1, −1, 0` of SkorokhodSpace 3.4's Checks has two minimum times;
the bridge gives such paths probability `0`. At `α = 2` the statement is also ContinuumRandomTrees
4.2's unique minimum of the Brownian bridge, carried to `B` (6.3, comparison). Negative control
for the gap: adjacent blocks `[0, r]` and `[r, r']` share the value `X_r`, and both minima equal
`X_r` when it is the minimum, so a density of `X_r` does not separate them.

*Needs:* 1.4, 2.4, 6.1; LevyProcesses 5.1; SkorokhodSpace 3.4.

### 6.3 Vervaat's theorem

Prove `IsStableBridgeLaw.map_vervaat`: the image of `B` under SkorokhodSpace 3.4's
`CadlagUnit.vervaat` is `N^{(1)}` read on `[0, 1]`: `B ∘ vervaat⁻¹ = N^{(1)} ∘ (Cadlag.restrictUnit 1)⁻¹`.

(C97, Théorème 4, part 1, §4: under the bridge (9) the cyclic shift at the minimum has the law
`IP↑,1_{0,0}` of (11), the bridge of the process conditioned to stay positive; C97, Remarque 1, §4,
stated without proof, identifies it with the normalized excursion when there are no negative jumps,
which also follows from C97, Lemme 4, §4, as `h(x) = c_1x^γ` in (5) has `γ = α(1 − ρ) = 1`. K12,
Proposition 6.9 (i), p. 3163, states the identity and refers its proof to C97, Théorème 4. M01,
Proposition 1, p. 15, with proof in §7.1, pp. 25–27, for `−X`: the route below. V79, Theorem 1,
p. 143, for `α = 2`. UB, Theorem 4, p. 4, is another route, through bridges of the process
conditioned to stay positive.) Route, after M01, with `Y = −X`:

1. M01's hypotheses (p. 14) hold for `Y`: no positive jumps; `E Y_1 = ψ'(0) = 0`, so no drift to
   `−∞`; unbounded variation (2.4); densities `y ↦ p_s(−y)` of `Y_s`, jointly continuous (1.4); and
   `p_ℓ(0) = ℓ^{−1/α}p_1(0) > 0` (1.4), needed by M01's bridge (4), defined by conditioning on
   `|Y_ℓ| < ε`. M01's local time `sup Y` is `−I`, its reflected process `sup Y − Y` is `X − I`, its
   excursion at level `x` is `excursionAt x`, its `n` (Master formula, p. 15) is that of 4.2 by
   uniqueness of the intensity, and its death time `D` is `ζ` `n`-almost everywhere (4.2, 4.3).
2. Reversal. M01's bridge `b` of `Y` of length `ℓ` has on `[0, t]`, `t < ℓ`, the density
   `p_{ℓ−t}(Y_t)/p_ℓ(0)` with respect to `Y` (as in B96, Proposition VIII.11). Its càdlàg reversal
   `Rb(s) = b((ℓ − s)−)`, `0 < s < ℓ`, `Rb(0) = Rb(ℓ) = 0`, has the finite-dimensional densities
   `∏ p_{s_{i+1}−s_i}(y_{i+1} − y_i)/p_ℓ(0)` of the bridge of `X`, so it is 6.1's bridge scaled to
   length `ℓ` (1.4; B96, Corollary II.3, for almost every endpoint). There is no extra minus sign:
   `−Rb` is a bridge of `Y` again, with its minimum turned into a maximum.
3. Vervaat. M01's `V` (Definition 1, p. 5) shifts at the right-most minimum; at a unique minimum
   time `g ∈ (0, ℓ)` where `b` is continuous (6.2, for `Rb`) it is SkorokhodSpace 3.4's `vervaat`,
   and `R(Vb) = V(Rb)`: inside `(0, ℓ)` both are `s ↦ b(((g − s) mod ℓ)−) − b(g)`. So M01's `Γ_ℓ`,
   the law of `(Vb(ℓ − x))_x`, whose càdlàg version is `R(Vb)`, is the law of the Vervaat transform
   of the bridge of `X` of length `ℓ`, extended by `0` after `ℓ`.
4. Identification. M01's Proposition 1 reads `n = ∫_0^∞ Γ_ℓ p_ℓ(0)dℓ/ℓ`, with
   `p_ℓ(0)/ℓ = lifetimeDensity α ℓ` (M01, Lemma 7, (13) at `t = 0`, p. 21; 5.1). Each `Γ_ℓ` is
   carried by `{ζ = ℓ}` (6.2), and stable scaling (1.4) gives `scale α c (Γ_ℓ) = Γ_{cℓ}` at every
   length (so `ℓ ↦ Γ_ℓ` is measurable). The uniqueness in 5.2 gives `κ(1) = Γ_1`; restricting to
   `[0, 1]` gives the statement, as `vervaat f (1) = f(1) = 0` (6.2).
5. Proof of M01's Proposition 1 (M01, §7.1, pp. 25–27, which works with `−Y = X` itself):
   1. Decomposition at the minimum, integrated in time (C94, Théorème 4, §5, p. 15, for an
      oscillating spectrally positive process with `0` regular for `(0, ∞)`, as here; M01, p. 25):
      under `∫_0^∞ dt Q^t`, `Q^t` the law of `X` killed at `t`, the path killed at its last minimum
      time `g` and the path `X_{g+·} − X_{g−}` killed at `t − g` have the "law"
      `∫_0^∞ dx Q^{(x)} ⊗ ∫_0^∞ du n_u(·; u < ζ)`, `Q^{(x)}` the law of `X` killed at `T_x`, `n_u` the
      image of `n` under killing at `u`. C94 proves it by Maisonneuve's exit formula; here it is
      4.2's compensation formula `IsExcursionMeasure.lintegral_excursionPointMeasure`: almost every
      `t` lies in an excursion interval, with `g = T_{a−}` (`d = 0`, 4.3), so a test of the two
      pieces, integrated in `t`, sums `H(T_{a−}, stopBefore T_{a−} X, e_a)` over the excursions, with
      `H(τ, w, ω) = ∫_0^{ζ(ω)} du F(τ, K_τ w, ω killed at u)`, where `K_τ w(s) = w(s) 1{s < τ}` applies
      the zero cutoff: `stopBefore T_a X` stays at `X(T_a−) = −a` from `T_a` on, and `K_{T_a}` of it is
      `X` killed at `T_a`, the first piece that 4 tests.
   2. Endpoint conditioning on determining tests (`H, H'` bounded continuous functions of finitely
      many time integrals, 5.3, step 2; `f ≥ 0` continuous with compact support in `(0, ∞)`). On
      `[0, t]` write `X` for the live process and `Y = K_t X` for the path killed at `t`, whose law is
      `Q^t`; almost surely `Y(t−) = X_t` (no fixed jumps), so `Q^t(· | |X_{t−}| < ε)` conditions on
      the live endpoint. The law of `X` given `|X_t| < ε` converges weakly to the bridge `B_t` of
      length `t` on `D([0, t];ℝ)` (CUB, Theorem 1, pp. 4–5, for the stable transition densities of
      1.4, jointly continuous with `p_t(0) > 0`; 6.1). On this event `X` and `Y` coincide before `t`
      and their sup distance on `[0, t]` is `|X_t| < ε`, so the conditional law of `Y` has the same
      limit `B_t`; the pieces at the minimum are continuous at
      `B_t`-almost every path (6.2). So `∫ dt f(t)p_t(0) Q^t(H(pre)H'(post) | |X_{t−}| < ε)` tends to
      the same integral under `B_t`. Rewritten by 1, with minimum `−y`, post-minimum piece `ω` and
      `t = T_y + u`, so the live endpoint is `X_{t−} = ω(u) − y`, conditioning contributes the exact weight
      `1{|ω(u) − y| < ε} p_t(0)/∫_{−ε}^{ε} p_t(z) dz`. For `supp f ⊆ [m, M] ⊂ (0, ∞)`,
      `2ε p_t(0)/∫_{−ε}^{ε} p_t → 1` uniformly in `t ∈ [m, M]` (joint continuity and
      `p_t(0) = t^{−1/α}p_1(0) > 0`, 1.4; for `√2 B` the ratio is not `1` at any `ε > 0`), and
      `u ≤ M` bounds the excursion integral by `∫_0^M n(ζ > u) du < ∞` (5.1); so the weight may be
      replaced by `1{|ω(u) − y| < ε}/(2ε)`, and `1{|ω(u) − y| < ε} dy/(2ε) → δ_{ω(u)}(dy)`;
      `y ↦ Q^{(y)}` is weakly continuous (2.2: `T` has no fixed jumps). The limit is M01's (22),
      `n(∫_0^ζ du H'(ω killed at u) E[H(X killed at T_{ω(u)}) f(u + T_{ω(u)})])`.
   3. Killed Markov property (4.4): `n(f(ζ) ∫_0^ζ du H(ω killed at u) H'(ω(u + ·)))` equals
      `n(∫_0^ζ du H(ω killed at u) E[H'(killedFrom(ω(u), X)) f(u + T_{ω(u)})])`.
   4. Comparison. In (22), `H` sees a path from `0`; `killedFrom(y, X)` starts at `y = ω(u)`. Let
      `H₀(w) = H(s ↦ (w(s) − w(0))1{s < ζ(w)})`; then `H₀(killedFrom(y, X)) = H(X killed at T_y)`
      almost surely (`y + X > 0` on `[0, T_y)`: after touching `−y`, `X` passes below at once, 2.4).
      So 3 with the tests `(H', H₀)` is (22) with `(H, H')`: under `f(ζ) n(dω) du 1{u < ζ}`, the
      post-minimum piece of the bridge is `ω` killed at `u`, the pre-minimum piece raised by its
      depth `y` is `ω(u + ·)`, and `u` is uniform on `(0, ζ)`. Without the translation the exchange
      fails: `min(1, max(0, w(0)))` is `0` on `X` killed at `T_y`, `min(1, y)` on `killedFrom(y, X)`.
      The post-minimum piece followed by the raised pre-minimum piece is the Vervaat transform, so
      with 5.1 that of `B_v` has the law `n(· | ζ = v)` for almost every `v`: M01's Proposition 1.

*Comparison with ContinuumRandomTrees at `α = 2`.* ContinuumRandomTrees states the Brownian case in
`C([0, 1])`, with laws determined by marginals and Vervaat's theorem proved through uniform plane
trees. The names in this paragraph that are not SkorokhodSpace's or this roadmap's are
ContinuumRandomTrees' own, cited and not declared here: its statement abbreviation
`IsBrownianBridge` for a standard Brownian bridge `b : Ω → C(I, ℝ)` (4.2; a centred Gaussian process
with covariance `s ∧ t − st`), its `IsBrownianOnUnit` for standard Brownian motion on `[0, 1]` (4.2),
its continuous Vervaat transform `vervaat`, written `V` (4.1: drift removed, then shifted to the first
minimum), and its `IsNormalizedExcursion`, the marginals `excursionDensity` (4.3). Let `b` be such a
bridge, `Q` the law of 1.4 at `α = 2` (that of `√2` times Brownian motion, on `D`), `N^{(1)}` its
normalized excursion law (5.2), `B` its bridge law (6.1), and `ι = CadlagUnit.ofContinuous`
(SkorokhodSpace 1.3). Prove in prose:

1. `B` is the law of `ι(√2 b)`.
2. `N^{(1)} ∘ (Cadlag.restrictUnit 1)⁻¹`, the normalized excursion read on `[0, 1]`, is the law of
   `ι(√2 V(b))`. With ContinuumRandomTrees 5.5 (`IsBrownianBridge.isNormalizedExcursion_vervaat`)
   and the uniqueness of 4.3 (`IsNormalizedExcursion.map_eq`), it is the image under `ι` of the law
   of `√2 e` for every almost everywhere measurable normalized excursion `e` of ContinuumRandomTrees
   4.3: at `α = 2`, 5.2's `N^{(1)}` is `√2` times that roadmap's excursion.
3. At `α = 2`, 6.2 is ContinuumRandomTrees 4.2's unique minimum
   (`IsBrownianBridge.ae_existsUnique_argmin`), carried to `B` by 1.

Route (proved here):

1. `Q ∘ (Cadlag.restrictUnit 1)⁻¹` is the law of `ι(√2 W)`, `W` standard Brownian motion on
   `[0, 1]`: both start at `0` with independent `N(0, 2(t − s))` increments (1.4), and evaluations
   determine laws on `D([0,1];ℝ)` (SkorokhodSpace 1.4). `ι` commutes with stopping:
   `stopUnit t (ι g) = ι(g(min(·, t)))`, ContinuumRandomTrees' `stopAt t g`. At `α = 2`,
   `p_s(y) = (4πs)^{−1/2}e^{−y²/(4s)}`, so the
   weight of 6.1 at the path `√2 W` is `p_{1−t}(−√2 W_t)/p_1(0) = p^W_{1−t}(W_t, 0)/p^W_1(0, 0)`, with
   ContinuumRandomTrees' Gaussian kernel `p^W` (`heatKernel`): the factors `2^{−1/2}` cancel and the
   kernel is even. So ContinuumRandomTrees 4.2's density of `b` before time `t`
   (`IsBrownianBridge.map_stopAt_eq_withDensity`), tested on `g ↦ F(ι(√2 g))`, is 6.1's identity for
   the law of `ι(√2 b)`, which is a probability measure (`b` is almost everywhere measurable,
   ContinuumRandomTrees 4.2, and `ι` is continuous) with `f(1) = √2 b(1) = 0` almost surely (variance
   `0`). The uniqueness in 6.1 gives `B`.
2. For a continuous `g` with `g(0) = g(1)`, ContinuumRandomTrees' `driftCorrected g` is `g`, and its 4.1
   comparison with SkorokhodSpace 3.4 reads `ι(V g) = CadlagUnit.vervaat (ι g)`. `V(√2 g) = √2 V(g)`:
   scaling by `√2` keeps the minimizing times and commutes with drift removal. With `b(0) = b(1) = 0`,
   the law of `CadlagUnit.vervaat` under `B` (1) is that of `ι(√2 V(b))`, and 6.3 identifies it with
   `N^{(1)} ∘ (Cadlag.restrictUnit 1)⁻¹`. The second sentence of 2 adds ContinuumRandomTrees 5.5 and
   4.3: `V(b)` and every such `e` have the same law on `C(I, ℝ)`.
3. A path `ι(√2 g)` with `g` continuous has left limits equal to its values (at `0`, Mathlib's
   `Function.leftLim` is the value), so 6.2's infimum condition is attainment of the minimum. Almost
   surely `b(0) = b(1) = 0` and the minimizing time is unique (ContinuumRandomTrees 4.2), so it is
   neither `0` nor `1`, which would both be minimizing times; `ι(√2 b)` is continuous there and at
   `1`. These are 6.2's conclusions for `B` (1).

The comparison is stated in this README only, with no declaration in `Suggested.lean`, which does not
import ContinuumRandomTrees. 6.1–6.3 and 5.2 keep their own routes at every `α ∈ (1, 2]`.

**Checks.**

- `α = 2`: `√2` times Vervaat's theorem (V79, Theorem 1, p. 143; LPT, Theorem 1.1, p. 2), stated
  above as the comparison with ContinuumRandomTrees 5.5.
- Comparison, `t = ½`: under `B`, `f(½) ∼ N(0, ½)`: 6.1's weight `p_{½}(−x)/p_1(0)` times the
  density of `X_{½} ∼ N(0, 1)` is `π^{−1/2}e^{−x²}`; and `√2 b(½) ∼ N(0, 2 · ¼)`. Under `N^{(1)}`,
  `E ω(½) = √2 · √(2/π) = 2/√π ≈ 1.1284`, from the density `(8√2/√π) x² e^{−2x²}` of `V(b)(½)`
  (ContinuumRandomTrees 4.3, 5.5, Checks). Negative control for the factor: without `√2`, `b(½)` has
  variance `¼ ≠ ½`, and the law of `ι(b)` fails 6.1's identity at `t = ½`.
- Negative control: at a continuous minimizing time `g ∈ (0, 1)` of a path with `f(0) = 0`,
  SkorokhodSpace 3.4's formula gives `vervaat f (1) = f(g) + f(1) − m − f(0) = f(1)`. For the
  unconditioned `X` on `[0, 1]` that time is unique and not `0` (6.2, step 1), and not `1`: by
  reversal (B96, Lemma II.2) `X_1 − X_{(1−s)−}` has the law of `X` and would stay `≤ 0`, against
  upward regularity (2.4). So `vervaat(X)(1) = X_1 ≠ 0` almost surely (a density), and the image
  is not `N^{(1)}`: the bridge condition is needed.

*Needs:* 1.4, 2.2, 2.4, 3.3, 4.2–4.4, 5.1, 5.2, 6.1, 6.2; SkorokhodSpace 1.3, 1.4, 3.4;
ContinuumRandomTrees 4.1–4.3, 5.5 (the comparison at `α = 2` only).

### Examples

- With SkorokhodSpace 2.1 and 3.4, convergence in law of discrete bridges to `X^br` in `D([0,1];ℝ)`
  passes to their Vervaat transforms (6.2), with limit `N^{(1)}` (6.3).

### Dependencies

Layers 1–5; LevyProcesses 5.1; SkorokhodSpace 1.3, 1.4, 1.5, 3.4; Mathlib's Ionescu-Tulcea theorem;
ContinuumRandomTrees 4.1–4.3, 5.5, for the comparison at `α = 2` in 6.3 only. Within the layer, each
item uses the earlier ones.

## Downstream consumers

- A theory of stable Lévy trees needs: the stable law on `D` and its scaling (1.4); first passage
  and Kendall's density `q_t` (2.2, 2.3); the local time `−I` (3.3); the strong Markov property of
  `X − I`, Itô's measure `n`, positivity of excursions, the compensation formula, lifetime law and
  Markov property under `n` (3.2, 4.2–4.4, 5.1); the normalized excursion, its prefix density and
  shape (5.2–5.4); the bridge and Vervaat's theorem (6.1–6.3).

## Scope and ownership

Owned here: spectrally positive Lévy processes and `IsSpectrallyPositive`; the Laplace exponent of a
law and of a triplet and its right inverse; the stable case `1 < α ≤ 2` with its conversion to
`S₀`, scaling, densities and law on `D`; first passage below a level and its stopping-time
property, the subordinator `T`, the splitting at an exponential time, Kendall's identity and the
regularity of `0`; the running infimum, the reflected process, its strong Markov property and the
local time `−I`; the excursion space and point measure, Itô's theorem for `X − I`, the excursion
measure and its compensation formula, the drift `d` and the
Markov property under `n`; in the stable case, the scaling, lifetime law and disintegration of `n`,
the normalized excursion, its prefix density and shape; the stable bridge, the uniqueness of its
minimum and Vervaat's theorem.

Stated elsewhere and used here, as listed in the supplier contracts: Lévy processes and the strong
Markov property (LevyProcesses); triplets (InfinitelyDivisibleLawsAndTriangularArrays); path spaces,
running suprema, first passage above a level, the deterministic Vervaat map (not redefined here)
and Lévy laws on `D` (SkorokhodSpace); Poisson random measures and their Laplace functional
(SpatialPointProcessFoundations; identifying the excursions as such is owned here); stable laws in
`S₀` (StandardDistributions, Tau Ceti); the Poisson process (StochasticCalculus,
MarkovChainsAndRenewal). Compared here and not used: the hitting-time theorem of
BranchingProcessesAndRandomGraphs 1.1.

At `α = 2`, 5.2 and 6.1–6.3 are `√2` times ContinuumRandomTrees' 4.2, 4.3 and 5.5 (the Brownian bridge
and its unique minimum, the normalized excursion, Vervaat's theorem), which owns them in `C([0, 1])`
through marginals, by a route through uniform plane trees; this roadmap states the comparison (6.3)
and uses ContinuumRandomTrees for it alone.

Not treated here: the Lévy–Itô decomposition; the general Wiener–Hopf factorization and ladder
processes for arbitrary Lévy processes (2.3, step 1, proves the case needed); scale functions
`W^{(q)}`, two-sided exit, and first passage above a level, which a spectrally positive process
can cross by a jump or by creeping, as `√2 B` does (with it the Cramér–Lundberg ruin probability);
excursion theory for processes drifting to `+∞`, whose last excursion is infinite; Lévy processes
conditioned to stay positive, their bridges and meanders (other proofs of Vervaat's theorem use
them, 6.3); the height process, Lévy trees and continuous-state branching processes; spectrally
negative processes, except as `−X`.

## Exact supplier contracts

### From Mathlib

- `ProbabilityTheory.cgf`, `cgf_zero`, `ProbabilityTheory.complexMGF`, `analyticOnNhd_complexMGF`,
  `complexMGF_id_mul_I`; `AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq`;
  `MeasureTheory.Measure.ext_of_charFun`.
- `Function.leftLim`; `IsCadlag`, `IsCadlag.continuous_comp` (`negPath`).
- `MeasureTheory.Filtration`, `Filtration.rightCont`, `Filtration.IsRightContinuous`,
  `isStoppingTime_of_measurableSet_lt_of_isRightContinuous` (2.1), `StronglyAdapted`,
  `IsStoppingTime`, `IsStoppingTime.measurableSpace`, `WithTop.untopA`, `ProbabilityTheory.Indep`.
- `Measure.sum`, `Measure.dirac`, `Measure.prod`, `Measure.withDensity`, `SigmaFinite`,
  `MeasureTheory.Measure.condKernel` (5.2), `ProbabilityTheory.Kernel.trajMeasure` (6.1),
  `integral_mul_le_Lp_mul_Lq_of_nonneg`, `ConvexOn`, `Real.Gamma`, `Real.Gamma_mul_Gamma_one_sub`.

### From Tau Ceti

- `Probability/Distributions/Stable/Basic.lean`: `TauCeti.Probability.stableMeasure`,
  `charFun_stableMeasure`, `stableMeasure_two`. `Stable/Exponent.lean`: `stableS1Location`.
  `Stable/PDF.lean`: `stablePDFReal`, `stableMeasure_eq_withDensity`, `continuous_stablePDFReal`.
  `Stable/LevyMeasure.lean`: `stableLevyMeasure`, `stableLevyMeasure_abs_gt_ne_top`.
  `Stable/LevyKhintchine.lean`: `integral_exp_sub_one_sub_sin_stableLevyMeasure` (1.4, step 3).
  `Stable/Operations.lean`: `stableMeasure_map_affine`.
- `Probability/Distributions/CompoundPoisson/Basic.lean`: `charFun_compoundPoissonMeasure`,
  `lintegral_compoundPoissonMeasure`.
- `Analysis/CompletelyMonotone/Bernstein/LevyKhintchine/Uniqueness.lean`:
  `TauCeti.eq_of_eqOn_bernsteinLevyKhintchineExponent`.
- `MeasureTheory.Measure.charFunDensity` (`Analysis/Bochner/CharFun/`).

### From TauCetiRoadmap.LevyProcesses

- 1.1 `IsLevyProcessInLaw`, `IsLevyProcess`, with its copy of `LevyTriplet`, `HasLevyTriplet`
  (imported from its `Suggested.lean`); 1.2 `charFun_map`; 1.3 `map_path_eq`; 2.1
  `tendsto_integral_div`; 2.2 `ae_continuous_iff` and its route; 3.1 `ae_monotone_iff`; 3.2
  `laplaceExponent`, `integral_exp_neg`; 4.1 (exponential-martingale argument); 5.1
  `IsLevyProcessInLaw.strongMarkov` (paths right-continuous, increments independent of the past,
  `τ < ∞` almost surely; infinite stopping times are localized as in 2.3). 4.1 and 5.1 take any
  filtration with these properties; 2.1 supplies `F₊`.

### From TauCetiRoadmap.InfinitelyDivisibleLawsAndTriangularArrays

- §3.1 triplets; §3.2 `LevyTriplet.exists_hasLevyTriplet`, `HasLevyTriplet.isInfinitelyDivisible`;
  §3.3 `HasLevyTriplet.map_affine`; §3.4 submultiplicative moments (prose); §3.6
  `HasLevyTriplet.measure_Iio_zero_eq_zero_iff`.

### From TauCetiRoadmap.SkorokhodSpace

- 1.1 `Cadlag`, `Cadlag.ofFun`; 1.2 Polishness; 1.3 `CadlagUnit`, `CadlagUnit.ofFun`,
  `Cadlag.restrictUnit`; 1.4 `Cadlag.measurableSpace_eq_iSup_comap_eval`, `Cadlag.measure_ext_of_eval`
  and their forms on `[0, 1]`; 1.5 `Cadlag.stop`, `Cadlag.shift`, `Cadlag.concat` (imported from its
  `Suggested.lean`); 3.1 `Cadlag.runningSup`, `Cadlag.continuous_runningSup`; 3.2
  `Cadlag.firstPassage`, `Cadlag.measurable_firstPassage`; 3.4 `CadlagUnit.vervaat`,
  `continuousAt_vervaat`, `measurable_vervaat`; 4.4 `existsUnique_levyLaw`.

### From TauCetiRoadmap.SpatialPointProcessFoundations

- 5.1 `IsPoissonRandomMeasure` (imported from its `Suggested.lean`, where it copies Tau Ceti's
  definition; it requires a measurable random measure), `IsPoissonRandomMeasure.intensity_eq`.
- 5.2 `IsPoissonRandomMeasure.laplaceFunctional_eq_expNeg` and the converse it records.

### From TauCetiRoadmap.StandardDistributions

- 15.1 `S₀` and the `S₁` location; 15.2 the stable Lévy measure and the `sin x`-compensated
  exponent of `S₀(α, β, 1, 0)`; 15.3 `stableMeasure_map_affine`; 15.4 densities; 15.5 the mean
  (Checks); 15.6 `integrableExpSet_stableMeasure` (cumulant generating function for `β = 1`, `t < 0`).

### From TauCetiRoadmap.StochasticCalculus

- §0.6 the Poisson process; §2.3 bounded-time sampling; §6.2 `brownian_hitting_laplace` and the
  hitting density (Checks).

### From TauCetiRoadmap.MarkovChainsAndRenewal

- 7.2: for `λ > 0`, stationary independent increments with `P(N_h = 1) = λh + o(h)` and
  `P(N_h ≥ 2) = o(h)` characterize the rate-`λ` Poisson process (4.2 treats `λ = 0` separately).

### From TauCetiRoadmap.ContinuumRandomTrees

For the comparison at `α = 2` in 6.3 only, in prose; `Suggested.lean` neither imports these names nor
declares any for the comparison.

- 4.1 `vervaat`, `driftCorrected`, and the comparison with SkorokhodSpace 3.4: the càdlàg path
  `CadlagUnit.ofContinuous (vervaat g)` is `CadlagUnit.vervaat` of
  `CadlagUnit.ofContinuous (driftCorrected g)`.
- 4.2 the statement abbreviations `IsBrownianBridge` and `IsBrownianOnUnit`; `heatKernel`, `stopAt`;
  `IsBrownianBridge.aemeasurable`, `IsBrownianBridge.map_stopAt_eq_withDensity`,
  `IsBrownianBridge.ae_existsUnique_argmin`.
- 4.3 `IsNormalizedExcursion`, `excursionDensity`, `IsNormalizedExcursion.map_eq`.
- 5.5 `IsBrownianBridge.isNormalizedExcursion_vervaat`.

## Prior formalization

This section is secondary: it maps items to existing code and is not the specification.

random-trees-lean (github.com/igor-kortchemski/random-trees-lean, tag `v1.0.1`, commit
`3fe0ebb65a83f140bcdc288df6a00d659476cba3`, Apache-2.0), by the author of this roadmap, formalizes
much of Layers 2–6 for `ψ(λ) = λ^α` on its own path spaces; it has no general spectrally positive
process, triplet form of `ψ`, regularity theorem or bounded-variation case. Names from its
`docs/RESULT_INDEX.md`, all in supported (non-`Aux`) modules under `BGW.StableTrees`:

| Item | Declarations (namespace `BGW.StableTrees`) | Modules |
| --- | --- | --- |
| 1.4 | `stableProcessLaw`, `existsUnique_isStableLevyLaw` | `StableProcessLaw` |
| 2.1–2.3 | `ae_creeping_down_stableLocalLaw`, `lintegral_exp_neg_firstPassageBelow`, `map_passageIncrement`, `kendall` | `StableFirstPassage`, `StablePassageSubordinator`, `StableKendall` |
| 3.2–3.3 | `condExp_reflectedFutureAt`, `localTime`, `firstPassageBelow_eq_inverseLocalTime` | `ExcursionGapsStrongMarkov`, `StablePassageSubordinator` |
| 4.2–4.4 | `excursionMeasure`, `ae_excursionMeasure_support`, `excursionCounts_poisson_independent`, `lintegral_one_sub_exp_lifetime`, `excursion_markov_lintegral` | `ExcursionMeasureBasic`, `ExcursionMeasureSupport`, `ExcursionMeasureCounts`, `ExcursionLifetimeLaplace`, `ExcursionMarkovProof` |
| 5.1–5.4 | `map_excursionScale_excursionMeasure`, `excursionMeasure_eq_lifetime_mixture`, `unitExcursionLaw`, `levyExcLaw_prefix_density`, `ae_unitExcursionLaw_positive` | `ExcursionLifetimeScaling`, `UnitExcursionLawMixture`, `UnitExcursionLawBasic`, `UnitExcursionDensity`, `UnitExcursionLawSupport` |
| 6.1–6.3 | `stableBridgeLaw`, `stableBridgeLaw_ae_continuousAt_vervaatD`, `VervaatIto.map_vervaatD_stableBridgeLaw` | `BridgeProjectiveClose`, `StableBridgeMinimum`, `VervaatIto` |

The library also separates a Borel carrier of excursions from the almost sure support property
(`ae_excursionMeasure_support`). For 6.3 it uses random-walk approximation
(`VervaatIto.exists_discreteWitness`, `VervaatIto.tendsto_walkBridgeLaw`), which needs a stable
local limit theorem; 6.3 here follows M01. Names such as `firstPassageBelow`, `excursionAt` and
`stableDensity` coincide with the library's; the definitions here, for a general spectrally
positive law on `Cadlag ℝ`, do not follow its bodies.

## References

- [K14] A. E. Kyprianou, *Fluctuations of Lévy Processes with Applications. Introductory Lectures*,
  2nd ed., Universitext, Springer, Berlin Heidelberg, 2014; printed pages (Lemma 2.12, p. 56;
  §§3.2–3.3, pp. 77–86; §§6.1–6.4, pp. 156–172; Exercises 6.2, 6.8, 6.10, pp. 193–196; §8.1,
  pp. 231–234). Its results are stated for spectrally negative processes and are applied here to
  `−X`.
- [DLG] T. Duquesne and J.-F. Le Gall, *Random trees, Lévy processes and spatial branching
  processes*, Astérisque 281, Société Mathématique de France, Paris, 2002; revised version,
  https://www.imo.universite-paris-saclay.fr/~jean-francois.le-gall/Mono-revised.pdf, whose pages
  are cited (§1.1, pp. 19–24; §3.2.2, p. 81).
- [K11] I. Kortchemski, A simple proof of Duquesne's theorem on contour processes of conditioned
  Galton–Watson trees, in C. Donati-Martin et al. (eds.), *Séminaire de Probabilités XLV*, Lecture
  Notes in Math. 2078, Springer International Publishing, Switzerland, 2013, pp. 537–558, whose
  pages are cited (pp. 546–549); arXiv:1109.4138 (version 3 numbers the cited items the same way).
- [K12] I. Kortchemski, Invariance principles for Galton–Watson trees conditioned on the number of
  leaves, *Stochastic Process. Appl.* 122 (2012), 3126–3172, whose pages are cited (p. 3163);
  arXiv:1110.2163 (version 4 numbers Proposition 6.9 the same way).
- [B96] J. Bertoin, *Lévy Processes*, Cambridge Tracts in Mathematics 121, Cambridge University
  Press, Cambridge, 1996; cited by chapter and statement number (chapters I, II, IV, VI, VII, VIII).
  Chapter VII is stated for processes with no positive jumps and is applied here to `−X`.
- [M01] G. Miermont, Ordered additive coalescent and fragmentations associated to Lévy processes
  with no positive jumps, *Electron. J. Probab.* 6 (2001), paper no. 14, 1–33 (pp. 5, 14–15, 21,
  25–27). Its results are stated for processes with no positive jumps and are applied here to `−X`.
- [C94] L. Chaumont, Sur certains processus de Lévy conditionnés à rester positifs, *Stochastics
  Stochastics Rep.* 47 (1994), 1–20 (§5, Théorème 4, p. 15).
- [C97] L. Chaumont, Excursion normalisée, méandre et pont pour les processus de Lévy stables,
  *Bull. Sci. Math.* 121 (1997), no. 5, 377–403. Read in a preprint version whose pagination differs
  from the journal's; section, theorem, lemma and equation numbers are cited.
- [UB] G. Uribe Bravo, Bridges of Lévy processes conditioned to stay positive, *Bernoulli* 20 (2014),
  190–206; arXiv:1101.4184, version 3, whose pages are cited (p. 4).
- [CUB] L. Chaumont and G. Uribe Bravo, Markovian bridges: weak continuity and pathwise
  constructions, *Ann. Probab.* 39 (2011), 609–647; arXiv:0905.2155, version 3 (pp. 1–6).
- [LPT] T. Lupu, J. Pitman and W. Tang, The Vervaat transform of Brownian bridges and Brownian
  motion, *Electron. J. Probab.* 20 (2015), no. 51, 1–31; arXiv:1310.3889, version 3 (p. 2).
- [V79] W. Vervaat, A relation between Brownian bridge and Brownian excursion, *Ann. Probab.* 7
  (1979), no. 1, 143–149 (Theorem 1, p. 143).
- [LP] G. Last and M. Penrose, *Lectures on the Poisson Process*, Cambridge University Press,
  Cambridge, 2018 (IMS Textbooks 7; the authors' online version): Theorem 3.9, §3.3, p. 23.
