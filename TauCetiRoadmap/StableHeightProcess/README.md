# Roadmap: The height process of a spectrally positive stable process

**Summary.** Let `1 < α < 2` and let `X` be the spectrally positive `α`-stable Lévy process,
`E e^{−λX_t} = e^{tλ^α}`, with running supremum `S` and running infimum `I`. The height process
`H` measures, at time `t`, the set of `s ≤ t` at which `X_{s−}` lies below `inf_{[s,t]} X`: `H_t`
is the local time at `0` of `Ŝ − X̂` for the path reversed at `t`, and the limit in probability of
`ε⁻¹ Leb{s ≤ t | X_s < inf_{[s,t]} X + ε}`. It codes the genealogy of the stable continuous-state
branching process. Starting from the local time at the supremum and the ladder process, this
roadmap builds `H`, the exploration process, the height of the excursion, the local times of `H`
at each level with the Ray–Knight theorem, and the ancestral line of a marked time.

Headline theorems:

- **The height process.** `H` has a continuous version, unique up to indistinguishability, a
  measurable function of the path before `t`; `(X, H)` is self-similar with exponents `1/α` and
  `1 − 1/α`; `H` is locally Hölder of every exponent `γ < 1 − 1/α` and of none above; almost surely,
  for all `t`, `H_t = 0` iff `X_t = I_t`. `H_t` is the top of the exploration measure `ρ_t`, of mass
  `X_t − I_t`, which satisfies Duquesne and Le Gall's strong Markov concatenation identity.
- **The height of the excursion.** Under Itô's measure `N` of the excursions of `X − I`, and under
  the law of the excursion of lifetime one, the same approximation defines a continuous height,
  positive inside the lifetime, Hölder below `1 − 1/α`, scaling with the lifetime at every lifetime;
  the excursions of `H` are the heights of the excursions of `X − I`.
- **Local times and the Ray–Knight theorem.** `H` has jointly measurable local times `L^a_t`,
  continuous in `t`, carried by `{H = a}`, with the occupation density formula under `P` and `N`.
  For `r > 0`, `a ↦ L^a_{T_r}` (`T_r` the first passage below `−r`) has the finite-dimensional laws
  of the stable continuous-state branching process started at `r`:
  `E[e^{−λL^b_{T_r}} | L^c_{T_r}, c ≤ a] = e^{−u_{b−a}(λ)L^a_{T_r}}`,
  `u_b(λ) = (λ^{1−α} + (α − 1)b)^{−1/(α−1)}`; under `N` its entrance law is `u_a(λ)`.
- **The ancestral line on paths.** Under `N(dω) L^a(ds)`, the pair of height paths before and after
  `s` is a mixture: two independent heights started from `μ` and `ν` and killed when these are used
  up, with `(μ, ν)` drawn as `(dU¹, dU²)` on `[0, a]`, `(U¹, U²)` a bivariate subordinator of exponent
  `(u^α − v^α)/(u − v)`. The mixing pair is not identified with the ancestral measures `(ρ_s, η_s)`
  at the mark.

StableSupremumLadder supplies the time reversal, the local time `L` of `S − X`, the ladder process
`(A_z, J_z = S_{A_z})`, the excursions below the supremum and the duality between `N` and the ladder
process; SpectrallyPositiveLevyProcesses the stable process on Skorokhod space, first passage, `−I`,
Itô's measure `N` and the normalized excursion; LevyProcesses, SkorokhodSpace,
SpatialPointProcessFoundations and StochasticCalculus the strong Markov property, the path space,
Poisson random measures and the Kolmogorov–Chentsov theorem. A theory of stable trees takes from this
roadmap the heights, the level local times and the marked ancestral line.

Layer 1 builds the height at fixed times, the exploration process and its Markov property, then
the continuous height and its regularity. Layer 2 is the height under `N` and at every lifetime.
Layer 3 gives the exploration above a level, the local times at a level, the Markov property at
their marks and the Ray–Knight theorem. Layer 4 gives the dual exploration, the time reversal, and
the law of the two height paths around a uniform time and around a mark of the level local time.

## How to read the build

Each numbered item ends with a *Needs:* line naming the items and suppliers its statement and route
use; every claim carries a locator or says that it is proved here, with a route. Sections are cited
as `§k.n`, other roadmaps' sections as `FolderName §k.n`. `Suggested.lean` states every headline and
declares every Lean name the README gives as this roadmap's; the names taken from
StableSupremumLadder (`reverseAt`, `map_reverseAt`, `supApprox`, `IsSupLocalTime`, `IsGoodSequence`
and the targets cited with them) are declared there. Sources (References): `DLG` in the authors'
revised version, by theorem and equation numbers (the printed monograph's) and that version's
pages; `DLG05` by the pages of arXiv version 1; `LGLJ`, `K`, `D03` by published pages, with the
pages of arXiv version 3 of `K` in its reference.

## Conventions

- **The index and the process.** Throughout, `1 < α < 2`; `α = 2` appears in Checks only. The
  process is SpectrallyPositiveLevyProcesses' coordinate process `coord` on SkorokhodSpace's
  `Cadlag ℝ = D([0, ∞); ℝ)` under a law `Q` with `IsStableSpectrallyPositive α coord Q`
  (SpectrallyPositiveLevyProcesses §1.4): `ψ(λ) = λ^α`, `Φ(q) = q^{1/α}`, Lévy measure
  `π(dr) = r^{−1−α}/Γ(−α) dr` on `(0, ∞)`, `Γ(−α) > 0`. `Q` is a probability measure (the supplier's
  predicate implies it); no statement takes it as a hypothesis. DLG write
  `ψ(λ) = (drift)λ + βλ² + ∫(e^{−λr} − 1 + λr)π(dr)`, with a drift coefficient that they also call
  `α`; below it is always written "DLG's drift coefficient". Here it and `β` are `0`: every
  exponential factor of DLG and DLG05 in that coefficient is `1`, and no measure below has a
  Lebesgue part.
- **Supremum, infimum, first passage.** `S = Cadlag.runningSup x` (SkorokhodSpace §3.1),
  `I = runningInf x` and `T_r = firstPassageBelow r x`, the first time `X < −r`
  (SpectrallyPositiveLevyProcesses §2.1); DLG's `T_r = inf{t | X_t = −r}` is the same time almost
  surely for each fixed `r`, not for all `r` at once: at an excursion level `b` the hit is at
  `T_{b−} < T_b` (continuous passage, its §2.1, and `T_0 = 0`, its §2.4). At random levels
  (`T_{μ(ℝ)}` in §§3.4, 3.5, 4.3) the statements keep the strict passage `firstPassageBelow`.
- **Two reflections, two local times.** The local time of `X − I` at `0` is `−I`, with excursion
  measure `N` (SpectrallyPositiveLevyProcesses §§3.3, 4.2, `IsExcursionMeasure Q N`),
  `N(1 − e^{−qζ}) = q^{1/α}`, `ζ` the lifetime. The local time `L` of `S − X` at `0`, its inverse
  `A_z`, the ladder height `J_z = S_{A_z}` and the excursion measure `N*` of the excursions below the
  supremum are StableSupremumLadder's (its §§2.3, 3.2, 3.3): `L` is normalized by its occupation
  approximation, equivalently by the ladder-height exponent `λ^{α−1}`. StableSupremumLadder §4.3
  relates `N` and `L`. `L` is determined only almost surely, so wherever it is read on a reversed
  path the statements use its prefix functionals (StableSupremumLadder §3.2; §1.2 here). Its §§2.2–2.3
  (independent ladder increments, the Poisson measure of the excursions below the supremum) need a
  Markov local time, Borel and monotone on every path, which bare `IsSupLocalTime` does not give:
  there `L` is replaced by the witness of `exists_isSupLocalTime` (its §3.2), equal to `L` almost
  surely (`IsSupLocalTime.ae_eq`) and Markov by `IsSupLocalTime.isSupMarkovLocalTime`.
- **Time reversal.** `reverseAt t x` (StableSupremumLadder §1.1) is `s ↦ x_t − x_{(t−s)−}` for
  `s < t`, frozen at `x_t` from `t` on; left limits are Mathlib's `Function.leftLim`.
- **Measures.** Measures on heights are `Measure ℝ` carried by `[0, ∞)`: `ρ_t`, `η_t`, the erasure
  `k_a μ` (`killTop`), the concatenation `[μ, ν]` (`concatMeasure`), the top `H(μ)` (`topHeight`).
  Laws of measures use Mathlib's σ-algebra on `Measure ℝ` (`Measure.instMeasurableSpace`). Local
  times at a level are measures on time, `Measure ℝ≥0`, with `L^a_s = ℓ(a)[0, s]`.
- **Heights.** Continuous heights are elements of `C(ℝ≥0, ℝ)`; `heightScale α c g = c^{1−1/α} g(·/c)`
  goes with SpectrallyPositiveLevyProcesses' `scale α c`. In Layer 4 the paths before and after `s`
  are `r ↦ h(s − r)` (truncated subtraction in `ℝ≥0`: `h((s − r)⁺)`) and `r ↦ h(s + r)`, in
  `ℝ≥0 → ℝ` with the product σ-algebra. Integrals over the life of an excursion run over
  `Ioo 0 ζ.toReal`; `ζ < ∞` `N`-almost everywhere (SpectrallyPositiveLevyProcesses §4.2).
- **The case `α = 2` (Checks only).** `ψ(λ) = λ²` gives `X = √2 B` with `B` standard Brownian motion;
  then `L = S` (D03, Remark 3.1, p. 1003), `H = X − I` (DLG, (1.7), with `β = 1`), and DLG's `ρ_t`
  is Lebesgue measure on `[0, H_t]` (DLG, (3.1)): the atomic exploration of §1.3, which assumes
  `β = 0`, gives the zero measure there.
- **Junk values.** Real division by `0` is `0`; `heightApprox 0 x t = 0`; `sInf ∅ = 0` (so
  `topHeight` of a measure charging arbitrarily high levels is `0`; §1.6 uses the extended top
  until supports are known to be bounded); `ENNReal.toReal ⊤ = 0`; `csbpExponent α b 0` is
  `((α − 1)b)^{−1/(α−1)}`, not `0`, because Lean's `0^{1−α}` is `0`, so the Ray–Knight statements
  take `λ > 0`; `∫⁻` of a function that is not a.e.-measurable is a lower integral, so
  `IsLevelLocalTime` asks its errors to be a.e.-measurable. The statements use none of these values
  on the inputs their hypotheses allow.

## Layer 1: the height process and the exploration process

### 1.1 The occupation approximation

Define `pathInf x s t = inf_{[s,t]} x` and
`heightApprox ε x t = ε⁻¹ Leb{s ∈ [0, t] | x(s) < pathInf x s t + ε}` on every path (DLG, (1.8);
K, p. 547; DLG05, p. 12, uses `≤`, with the same limit). Prove:

- `heightApprox_stop`: it reads the path on `[0, t]` only;
- `x ↦ heightApprox ε x t` is Borel on `Cadlag ℝ`;
- **exact scaling** (`heightApprox_scale`), for every `α`, `c > 0` and `ε`:
  `heightApprox ε (scale α c x) (ct) = c^{1−1/α} heightApprox (εc^{−1/α}) x t`.

(Proved here.) Route: the first statement is the definition; measurability holds because the
infimum over `[s, t]` is one over rational times and `t`. For the scaling,
`scale α c x (s) = c^{1/α} x(s/c)` (SpectrallyPositiveLevyProcesses §5.1) turns the condition at `s`
into `x(s/c) < inf_{[s/c, t]} x + εc^{−1/α}`, and `u = s/c` multiplies Lebesgue measure by `c`.
`pathInf x 0 t` is SpectrallyPositiveLevyProcesses' `runningInf x t`; `pathInf` is kept because the
identities here read it on every interval.

**Checks.**

- `x(s) = −s`: `heightApprox ε x t = min(t, ε)/ε`, which tends to `1` for every `t > 0`. A path of
  bounded variation can give a discontinuous limit; continuity in §1.6 is a property of the law.
- At `α = 3/2`, `c = 8`: `c^{1/α} = 4`, `c^{1−1/α} = 2`; for `x(s) = −s` both sides equal
  `min(8t/ε, 2)`. With `c^{1/α}` in place of `c^{1−1/α}` the right side would be `min(16t/ε, 4)`.
- At `α = 0` (Lean's `1/0 = 0`) the identity reads `heightApprox ε (x(·/c)) (ct) = c heightApprox ε x t`,
  pure time scaling, and holds: no hypothesis on `α` is needed.

*Needs:* SkorokhodSpace §1.1, §1.4, §1.5 (`Cadlag.stop`); SpectrallyPositiveLevyProcesses §2.1
(`runningInf`), §5.1 (`scale`).

### 1.2 The height at a fixed time

Define the raw height `rawHeight ε x t = liminf_k heightApprox ε_k x t ∈ [0, ∞]` along a sequence
(DLG, (1.8), p. 26). Prove `tendstoInMeasure_heightApprox`: for each `t` and every Borel prefix
functional `G` of `L` at `t` (`L_t = G(Cadlag.stop t x)` almost surely; one exists by
StableSupremumLadder §3.2, `IsSupLocalTime.exists_measurable_stop`),
`heightApprox ε · t → G(reverseAt t ·)` in `Q`-measure, and, along a good sequence,
`rawHeight ε x t = G(reverseAt t x)` almost surely. `G` is determined almost everywhere for the
law of `Cadlag.stop t`, which is that of `reverseAt t` (StableSupremumLadder §1.1,
`map_reverseAt`); `L(reverseAt t ·)_t` is not (Checks).

(DLG, Definition 1.2.1, p. 25, and (1.8), where `H_t = Φ_t(X̂^{(t)})` for the pathwise `Φ_t` of DLG,
p. 24; LGLJ, §4.3, p. 236, with the record count (4.5).) Proved here: for every path without
negative jumps (almost every path, SpectrallyPositiveLevyProcesses §1.1),
`heightApprox ε x t = supApprox ε (reverseAt t x) t`. Indeed, for `x̂ = reverseAt t x` and
`0 < s < t` (endpoints do not affect occupation),
`S^{x̂}_{t−s} − x̂_{t−s} = x_{s−} − inf_{w∈[s,t]} x_{w−}`, and the condition
`x_{s−} < inf_{w∈[s,t]} x_{w−} + ε` reads `x_{s−} < inf_{[s,t)} x + ε`. Without negative jumps
`inf_{[s,t]} x = inf_{[s,t)} x`, so the two sets of `s` differ at jump times only, a countable set.
`supApprox ε y t` reads `Cadlag.stop t y`, so `supApprox ε (Cadlag.stop t ·) t → G` in measure for
the law of `Cadlag.stop t`, and almost surely along a good sequence (`IsSupLocalTime`,
`IsGoodSequence`, StableSupremumLadder §3.2); `map_reverseAt` transports both to `reverseAt t`.

**Checks.**

- `α = 2`: `L = S`, so the height at `t` is the supremum of the reversed path, `X_t − I_t`
  (DLG, (1.7)).
- Negative control for the prefix functional: let `L'` be `L` off the eventually constant paths and
  `0` on them. `L'` is Borel, keeps `IsSupLocalTime`, monotonicity and every good sequence, and has
  the same prefix functionals, yet `L'(reverseAt t x)_t = 0` for every `x`, while `heightApprox ε · t`
  tends to a limit with the law of `L_t`, positive for `t > 0`.

*Needs:* §1.1; StableSupremumLadder §1.1 (`reverseAt`, `map_reverseAt`), §3.2 (`supApprox`,
`IsSupLocalTime`, `IsGoodSequence`, `IsSupLocalTime.exists_measurable_stop`);
SpectrallyPositiveLevyProcesses §1.1.

### 1.3 The exploration process

Define the ancestral times `ancestorSet x t = {s ∈ (0, t] | x(s−) < pathInf x s t}`, the
exploration measure at heights `g`,
`exploration g x t = ∑_{s ∈ ancestorSet x t} (pathInf x s t − x(s−)) δ_{g(s)}`, and
`topHeight μ = inf{h ≥ 0 | μ(h, ∞) = 0}`. DLG's exploration process is
`ρ_t = explorationProcess ε x t`, the exploration measure at the raw heights `rawHeight ε x s` of a
good sequence. Prove `ae_explorationProcess`:

- almost surely, for every `t`: `ρ_t` has mass `X_t − I_t`; every ancestral time has a finite raw
  height; for `t > 0`, `ρ_t` gives no mass to `(−∞, 0]` (no atom at the root) and every open
  interval inside `[0, H(ρ_t)]` has positive mass, so its support is `[0, H(ρ_t)]` when `ρ_t ≠ 0`
  (DLG, Lemma 1.2.2 (ii));
- for each `t`, almost surely `H(ρ_t) = H°_t`, the raw height.

(DLG, Definition 1.2.2 and (1.9), p. 26: `⟨ρ_t, f⟩ = ∫_{[0,t]} d_s I^s_t f(H°_s)`, with
`I^s_t = inf_{[s,t]} X`, total mass `X_t − I_t`; DLG, (3.1), p. 71, rewrites it as
`β1_{[0,H_t]}(r)dr + ∑ (I^s_t − X_{s−}) δ_{H_s}` over the `s ≤ t` with `X_{s−} < I^s_t`, which is the
definition here since `β = 0`; Lemma 1.2.1, p. 26, for finiteness; Lemma 1.2.2, p. 27, for the
rest; LGLJ, Proposition 4.3, p. 238.) Route:

1. *The atomic form.* (1.10) writes `ρ_t` as `∫ dŜ_s f(L̂_t − L̂_s)` for the reversed path
   `x̂ = reverseAt t x`, with `L̂_s = lim_k supApprox ε_k x̂ s`, which exists for all `s ≤ t` almost
   surely (`map_reverseAt` and the good sequence; `L(x̂)` itself is not determined); `J` is the
   sum of its jumps, `J_z = ∑_{y ≤ z} ΔJ_y` almost surely, so `Ŝ` moves by jumps only and `ρ_t` is
   the sum above at each fixed `t`. The exponent of `J` alone does not give this (that is Lévy–Itô,
   which no supplier states); instead: the jumps of `J` on `(0, z]` are the positive overshoots
   `ω_σ` of the excursions below the supremum, a Poisson measure for the Markov witness of `L`
   (StableSupremumLadder §2.3, §3.2), of intensity `dz ⊗ π((o, ∞)) do` by (1.3) (its §4.1,
   `IsSupExcursionMeasure.lintegral_terminalJump`). Hence `E e^{−λ∑ΔJ} = exp(−z ∫ π(dr)(r − (1 −
   e^{−λr})/λ)) = exp(−zλ^{α−1}) = E e^{−λJ_z}` (its §3.3), and `∑ ΔJ ≤ J_z` gives equality almost
   surely. §§1.5, 3.3 and 4.1 use this step. At all `t`, by DLG's truncation by
   infimum values (proof of Lemma 1.2.2, case (b)): on `{s | I^s_t < X_t − ε}` the measures
   `d_s I^s_t` and `d_s I^s_r` agree for a rational `r > t` with `I^t_r > X_t − ε`; let `ε ↓ 0`
   (on `{s | I^s_t = X_t}`, `d_s I^s_t` is at most an atom). Its mass is
   `∑ (I^s_t − X_{s−}) = X_t − I_t`.
2. *Finite heights* (DLG, Lemma 1.2.1): an ancestral time `s` of `t` is one of a rational `u > s`,
   and the good sequence converges for `reverseAt u x` at `u − s`.
3. *Support.* At fixed `t > 0`, `dŜ` and `dL̂` have the same support (StableSupremumLadder §4.1,
   `IsSupLocalTime.ae_lt_iff`, transported by `map_reverseAt`), so `supp ρ_t = [0, H°_t]`. Height
   `0` carries `dŜ{s ≤ t | L̂_s = L̂_t}`, the jump of `Ŝ` at the start `g` of the terminal plateau of
   `L̂`, which equal supports alone allow (`dL = Leb|_{[0,1]}`, `dS = dL + δ_1`, `t = 2`). A jump at
   `g > 0` starts below the supremum, `X̂_{g−} < Ŝ_{g−}` (StableSupremumLadder §1.3, `ae_supZeroSet`,
   transported likewise), so `Ŝ` is constant on some `[g − η, g)` and `L̂_{g−η} = L̂_t` by
   `IsSupLocalTime.ae_lt_iff`, against the choice of `g`: `ρ_t({0}) = 0`. For all `t`: an atom at `0` of `ρ_t`
   persists in `ρ_r` for rational `r > t` close to `t` (right-continuity; DLG, proof of
   Lemma 1.2.2 (i)); the support follows as in that proof, cases (a)–(b).

**Checks.**

- `x(s) = −s + 2·1_{[1,∞)}(s)`, `t = 2`: `x(1−) = −1`, `x(1) = 1`, `inf_{[1,2]} x = x(2) = 0`; the only
  ancestral time is `1`, with weight `0 − (−1) = 1 = X_2 − I_2`. At `t = 3`,
  `inf_{[1,3]} x = −1 = x(1−)`, no ancestral time, and `X_3 = I_3`. Negative control: the full jump
  `x(1) − x(1−) = 2` as weight would give mass `2 ≠ X_2 − I_2`.
- `α = 2`: `X` has no jumps, the atomic form gives `0`, while DLG's `ρ_t` is Lebesgue measure on
  `[0, H_t]`: the definition assumes `β = 0`.
- At `t = T_1`, `ρ_t = 0`, `topHeight 0 = 0` and the Lean clause is empty; an unguarded
  `supp ρ_t = [0, H(ρ_t)]` would claim `supp 0 = {0}`.

*Needs:* §1.2; StableSupremumLadder §1.1, §1.3 (`ae_supZeroSet`), §2.2
(`IsSupMarkovLocalTime.lintegral_stop_mul_restart`), §2.3 (`IsSupExcursionMeasure`), §3.2, §3.3
(`IsSupLocalTime.ladder`), §4.1 (`IsSupLocalTime.ae_lt_iff`,
`IsSupExcursionMeasure.lintegral_terminalJump`); SpectrallyPositiveLevyProcesses §2.1 (`runningInf`).

### 1.4 The Markov property of the exploration

Define `killTop a μ = k_a μ`, the measure with `k_a μ[0, r] = μ[0, r] ∧ (μ(ℝ) − a)` (`μ` if
`a ≤ 0`, `0` if `a ≥ μ(ℝ)`), and `concatMeasure μ ν = [μ, ν] = μ + ν(· − H(μ))`. Prove:

- `explorationProcess_strongMarkov` (DLG, (1.13)): for a stopping time `τ`, finite almost surely,
  of a filtration to which `coord` is adapted with independent increments (as in
  SpectrallyPositiveLevyProcesses §3.2), almost surely, for every `t > 0`,
  `ρ_{τ+t} = [k_{−I'_t} ρ_τ, ρ'_t]`, the primes for the path `restart τ x`;
- `ae_explorationProcess_restart`, the same identity under `N` at a fixed time `s > 0`,
  `N`-almost everywhere on `{s < ζ}`;
- `ae_explorationProcess_cadlag` (DLG, (1.12)): almost surely, for every `t`, `ρ_s → ρ_t` in total
  variation as `s ↓ t`, and `ρ_s → ρ_t − ΔX_t δ_{H°_t}` as `s ↑ t`: `ρ` is càdlàg in variation and
  jumps exactly with `X`.

(DLG, Proposition 1.2.3 and its proof, pp. 27–29, (1.11)–(1.15); LGLJ, Proposition 4.4, p. 240;
DLG05, p. 17, property (ii), under `N`.) Route, DLG's proof. *Càdlàg in variation*: as `t' ↓ t` the
weights `I^s_{t'} − X_{s−}` increase to `I^s_t − X_{s−}` and the new ancestral times carry at most
`X_{t'} − I^t_{t'} → 0`; as `t' ↑ t` they decrease to `inf_{[s,t)} X − X_{s−} = I^s_t − X_{s−}` (no
negative jumps), and `t` is ancestral, with weight `ΔX_t`, exactly when `X` jumps there. *(1.13)*:
split the ancestral times of `τ + t` at `τ`; those before `τ` give `k_{−I'_t} ρ_τ` (1.14), those after
give the restarted exploration shifted by the height of the last ancestral time before `τ` (1.15),
by reversing at a rational time beyond `τ + t`. Under `N`, the raw heights of the excursion are
those of `X` on its interval (DLG, p. 29; SpectrallyPositiveLevyProcesses §4.2), and after `ζ` both
sides vanish. With LevyProcesses §5.1, resp. SpectrallyPositiveLevyProcesses §4.4, these make `ρ`
strong Markov under `Q`, resp. Markov under `N`.

**Checks.**

- `μ = δ_0 + δ_1`: `k_{1/2} μ = δ_0 + ½δ_1`, `k_1 μ = δ_0`, `k_2 μ = 0`; `[δ_0 + ½δ_1, δ_0] = δ_0 + (3/2)δ_1`.
- Negative control for the branch `a ≤ 0`: for the exponential law the quantile set
  `{r | μ(ℝ) ≤ μ(−∞, r]}` is empty, and `sInf ∅ = 0` would give `k_0 μ = δ_0` instead of `μ`.
- Total masses in (1.13): `(X_τ − I_τ + I'_t)⁺ + X'_t − I'_t = X_{τ+t} − I_{τ+t}`, in both cases
  `I_{τ+t} = I_τ` and `I_{τ+t} = X_τ + I'_t`.

*Needs:* §1.3; LevyProcesses §5.1; SpectrallyPositiveLevyProcesses §2.1
(`isStoppingTime_firstPassageBelow`), §3.2 (`restart`), §4.2, §4.4 (`killedFrom`,
`IsExcursionMeasure.lintegral_stop_mul_shift`).

### 1.5 The occupation law under `N`

Define `ancestralExponent α u v = (u^α − v^α)/(u − v)`, `αu^{α−1}` on the diagonal, and
`IsAncestralPairLaw α a M` for `M` a measure on `Measure ℝ × Measure ℝ`: `M` is carried by pairs
of finite measures, and for bounded measurable `f, g ≥ 0`,
`∫ exp(−⟨μ, f⟩ − ⟨ν, g⟩) M(dμ dν) = exp(−∫_0^a ancestralExponent α (f(r), g(r)) dr)`. Finiteness
pins `M_0 = δ_{(0,0)}`: without it `δ_{(⊤·Leb, 0)}` would qualify at `a = 0`, every Bochner integral
against `⊤·Leb` being `0`. `M_a` is the law of `(1_{[0,a]} dU¹, 1_{[0,a]} dU²)` for the bivariate
subordinator `(U¹, U²)` with exponent `ancestralExponent α`. Prove `exists_isAncestralPairLaw`
(`a ≥ 0`) and `lintegral_explorationProcess`: for measurable `Φ ≥ 0`,
`N(∫_0^ζ Φ(ρ_t) dt) = ∫_0^∞ da ∫ Φ(μ) M_a(dμ dν)`.

(DLG, Proposition 1.2.5, p. 30, for `ρ`, with `J_a = 1_{[0,a]} dU`, `U` of exponent `ψ(λ)/λ` minus
DLG's drift coefficient, `0` here, so `λ^{α−1}`; DLG, p. 75, defines `M_a` from the Poisson measure
with intensity `ds π(dℓ) 1_{[0,ℓ]}(x) dx` and states its symmetry; DLG05, p. 17, its Laplace exponent
`(ψ(λ) − ψ(λ'))/(λ − λ')`.) Route: existence from a Poisson measure on `[0, ∞) × (0, ∞)²` with that
intensity (SpatialPointProcessFoundations §§5.1–5.2), `μ_a = ∑_{s_i ≤ a} x_i δ_{s_i}`,
`ν_a = ∑_{s_i ≤ a} (ℓ_i − x_i) δ_{s_i}`, since `∫ π(dℓ) ∫_0^ℓ (1 − e^{−xu−(ℓ−x)v}) dx = (ψ(u) − ψ(v))/(u − v)`;
one Poisson measure serves every `a`, and `U¹`, `U²` are strictly increasing (infinite Lévy measure)
without fixed jumps. Laplace functionals determine laws of finite random measures. The occupation
law, as DLG's proof: `ρ_t` is a pathwise functional of `reverseAt t ω` (§1.3, through (1.10), with
the liminfs of the good sequence in place of `L̂`), with `t` read as `freezeTime` of the reversed path
(StableSupremumLadder §2.3), since `supApprox` keeps growing after `t` (as in §3.3 step 2); StableSupremumLadder §4.3
(`lintegral_reverseAt_excursion`) turns `N(∫_0^ζ …)` into `E ∫_0^∞ dz`, and at `A_z` the functional is
`∑ ΔJ δ_{z − L}` over the jumps of `J` before `z`, whose Laplace functional (the subordinator `J`
of StableSupremumLadder §2.2 with §3.3, reversed on `[0, z]`) is that of the first marginal of
`M_z`.

**Checks.**

- `Φ(μ) = e^{−λμ(ℝ)}`: since `ρ_t(ℝ) = ω_t`, the left side is `N(∫_0^ζ e^{−λω_t} dt)`; by excursion
  theory and the law of `X_{e_q} − I_{e_q}` (SpectrallyPositiveLevyProcesses §2.3),
  `N(∫_0^ζ e^{−qt−λω_t} dt) = (Φ(q) − λ)/(q − λ^α)` for `q ≠ λ^α` (on the diagonal, `0/0`, its
  value is the limit `1/(αλ^{α−1})`), which tends to `λ^{1−α}` as `q ↓ 0`; the right
  side is `∫_0^∞ e^{−aλ^{α−1}} da = λ^{1−α}`. At `α = 3/2`, `λ = 4`: `1/2`.
- Marginals: `ancestralExponent α u 0 = u^{α−1}` and `ancestralExponent α 0 v = v^{α−1}`; the
  diagonal `αu^{α−1} = ψ'(u)` is the exponent of `U¹ + U²` (DLG05, p. 17).
- `Φ(μ) = g(H(μ))`: `H(J_a) = a`, so the occupation measure of `H(ρ)` under `N` is Lebesgue measure
  on `(0, ∞)` (DLG, proof of Lemma 1.3.2).

*Needs:* §1.3; StableSupremumLadder §2.2, §2.3 (`freezeTime`), §3.2, §3.3, §4.3
(`lintegral_reverseAt_excursion`);
SpatialPointProcessFoundations §5.1, §5.2; SpectrallyPositiveLevyProcesses §2.3, §4.2; Mathlib
`Measure.instMeasurableSpace`, `intervalIntegral`.

### 1.6 The continuous height process

Define `IsHeightProcess Q H` for `H : Cadlag ℝ → C(ℝ≥0, ℝ)`: for every `t`,
`heightApprox ε · t → H · t` in `Q`-measure. Prove:

- **existence** (`exists_isHeightProcess`): a Borel `H` with `IsHeightProcess Q H`;
- **uniqueness** (`IsHeightProcess.ae_eq`): two such `H` are indistinguishable, for any measure;
- **the top of the exploration** (`IsHeightProcess.ae_exploration`): almost surely, for every `t`,
  `ρ_t` is carried by `[0, H_t]` and `H_t = H(ρ_t)`, and `ρ_t` is also the exploration measure at
  the heights `H` (DLG, p. 29).

(DLG, Theorem 1.4.3, p. 41, and Theorem 1.4.4, p. 42; LGLJ, Theorem 4.7, p. 243; K, p. 547.) The
route uses DLG's increment estimates, Lemmas 1.4.5–1.4.6, pp. 42–43, whose proofs use only (1.13)
(§1.4), the reversal of §1.2 and the ladder laws (StableSupremumLadder §3.3,
SpectrallyPositiveLevyProcesses §2.2), and not the Ray–Knight theorem: DLG's proof of continuity
uses its Corollary 1.4.2 only for `lim_{t↓0} H(ρ_t) = 0` and local boundedness, which step 3 gives.
Until step 3, `H(μ)` is the extended top `sup supp μ ∈ [0, ∞]`: `topHeight` is `0` on a measure of
unbounded support. Route:

1. *Lower semicontinuity* of `t ↦ H(ρ_t)`, from the continuity of `ρ` in variation and the form of
   its jumps, `ρ_t = ρ_{t−} + ΔX_t δ_{H°_t}` (`ae_explorationProcess_cadlag`, §1.4; DLG, (1.12),
   p. 28, and p. 29).
2. *Increments* (DLG, Lemma 1.4.6, from Lemma 1.4.5, `P(L_s > x) ≤ e·exp(−xφ(1/s))` and
   `P(−I_s > b) ≤ e·exp(−bψ^{−1}(1/s))`): for `s, q > 0`, with `φ(λ) = λ^{1−1/α}` and
   `C_q = eΓ(q + 1)`, `E|H(ρ_{t+s}) − m|^q` and `E|H(ρ_t) − m|^q` are at most `C_q φ(1/s)^{−q}`, where
   `m = inf_{[t,t+s]} H(ρ)`; as `φ(1/s)^{−q} = s^{q(1−1/α)}`,
   `E|H(ρ_{t+s}) − H(ρ_t)|^q ≤ 2^q C_q s^{q(1−1/α)}` for `q ≥ 1`.
3. *A continuous modification.* For `q > α/(α − 1)`, StochasticCalculus §1.1 gives a continuous `H̃`
   equal to `H(ρ)` at each time almost surely, Borel into `C(ℝ≥0, ℝ)`
   (`ContinuousMap.measurableSpace`). By step 1 and the equality at rational times, `H(ρ) ≤ H̃`
   everywhere almost surely: every `ρ_t` has bounded support, its extended top is `topHeight ρ_t`,
   `H(ρ_t) → 0` as `t ↓ 0`, and `H(ρ)` is locally bounded.
4. *`H(ρ)` is continuous* by the second half of DLG's proof of Theorem 1.4.3: the intermediate value
   property (DLG, Lemma 1.2.4, p. 29, from (1.13) and the strict increase of `J`) and finitely many
   upcrossings of each interval on compacts (from (1.13) and the strong Markov property). Trap: DLG's
   times `δ_n` (first `H ≥ a + h` after `γ_{n−1}`) and `γ_n` (first `H ≤ a` after `δ_n`) are not
   `F₊`-stopping times by countable tests, since `H(ρ)` is only lower semicontinuous here. Define
   `δ_n` through `H̃` of step 3, adapted to `F₊` augmented by the Borel `Q`-null sets (still a
   filtration below the Borel σ-algebra, as §1.4's binder requires, with independent increments, so
   LevyProcesses §5.1 applies), and `γ_n = δ_n + inf{s | H(k_{−I'_s} ρ_{δ_n}) ≤ a}`,
   with `I'` the running infimum of the path restarted at `δ_n`: by (1.13),
   `inf_{[δ, δ+s]} H(ρ) = H(k_{−I'_s} ρ_δ)`, a first-passage functional of the restarted path.
   Equality of `H̃` and `H(ρ)` at fixed times does not give it at `δ_n`, which is defined through
   `H̃`; at a stopping time `τ` (localized at `τ ∧ n`), (1.13) bounds `H(ρ_{τ+s})` by `H(ρ_τ)` plus
   the top of the restarted exploration, which tends to `0` as `s ↓ 0` (step 3 for the restarted
   path), so taking rational `τ + s ↓ τ`, where `H̃ = H(ρ)`, gives `H̃_τ ≤ H(ρ_τ)`, and step 3 gives
   the reverse inequality. So `H(ρ) = H̃`; `IsHeightProcess` holds by §§1.2–1.3, and DLG, p. 29, gives `ρ` at the heights `H`.
5. *Uniqueness.* Limits in measure are unique almost everywhere; continuity.

**Checks.**

- `α = 2`: `H = X − I = √2(B − I^B)`, continuous.
- The sign in step 2: `φ(1/s)^{−q} = s^{q(1−1/α)} → 0` as `s ↓ 0`; the positive power would give no
  continuity. Kolmogorov–Chentsov needs `q(1 − 1/α) > 1`: `q > 3` at `α = 3/2`.

*Needs:* §1.2, §1.3, §1.4; StableSupremumLadder §2.2, §3.3; SpectrallyPositiveLevyProcesses §2.2
(`IsSpectrallyPositive.lintegral_exp_firstPassageBelow`); LevyProcesses §5.1; StochasticCalculus §1.1;
Mathlib `TendstoInMeasure`, `ContinuousMap.measurableSpace`.

### 1.7 Prefix measurability and scaling

For `IsHeightProcess Q H` prove:

- `IsHeightProcess.exists_measurable_stop`: for every `t`, `H_t = G(Cadlag.stop t x)` almost surely
  for a Borel `G`; with continuity, `(H_s)_{s≤t}` is almost surely a measurable function of
  `(X_s)_{s≤t}`;
- `IsHeightProcess.ae_scale`: for `c > 0`, `H(scale α c x) = heightScale α c (H x)` almost surely,
  so `(X, H)` has the law of `(c^{−1/α}X_{c·}, c^{−(1−1/α)}H_{c·})`.

(K, p. 547, uses the first; D03, p. 1003, states the scaling of `H` with index `α/(α − 1)`.) Route
(proved here): along a sequence with almost sure convergence, `G = limsup_k heightApprox ε_k · t`
works by `heightApprox_stop`. For the scaling, `scale α c` preserves `Q`
(SpectrallyPositiveLevyProcesses §1.4, `IsStableSpectrallyPositive.map_scale`, read on `Cadlag ℝ`
through SkorokhodSpace §1.4), so by `heightApprox_scale` the map `x ↦ heightScale α c⁻¹ (H(scale α c x))`
is again a height process, and §1.6's uniqueness applies.

**Checks.**

- At `α = 3/2`, `c = 8`, the path is multiplied by `4` and the height by `2`; at `α = 2` both
  exponents are `1/2`, as for `H = X − I`. Negative control: the exponent `1/α` for `H` would
  multiply the height by `4`, against the exact identity of §1.1.

*Needs:* §1.1, §1.6; SpectrallyPositiveLevyProcesses §1.4, §5.1; SkorokhodSpace §1.4, §1.5.

### 1.8 Hölder regularity

Prove `IsHeightProcess.ae_holder`: almost surely `H` is Hölder on every `[0, T]` with every exponent
`γ < 1 − 1/α`, and Hölder on `[0, 1]` with no exponent `γ > 1 − 1/α`. (DLG, Theorem 1.4.4, p. 42,
with `γ = sup{r | λ^{−r}ψ(λ) → ∞} = α` there, and its proof, p. 44.) Route: DLG's increment bound
`E|H_{t+s} − H_t|^q ≤ 2^q eΓ(q + 1) s^{q(1−1/α)}`, `q ≥ 1` (Lemma 1.4.6), and the Hölder exponents
`(q(1 − 1/α) − 1)/q → 1 − 1/α` of StochasticCalculus §1.1; for the second part, with
`L_s = G_s(Cadlag.stop s x)` (StableSupremumLadder §3.2), `H_s = G_s(reverseAt s x)` almost surely
(§1.2), which has the law of `L_s` (`map_reverseAt`), and, by the ladder law of
StableSupremumLadder §3.3 (`κ(q, 0) = q^{1−1/α}`),
`P(L_s < Cs^γ) ≤ P(A_{Cs^γ} > s) ≤ (e/(e − 1))(1 − exp(−Cs^γ φ(1/s)))`, which tends to `0` as
`s ↓ 0` when `γ > 1 − 1/α`; so `limsup_{s↓0} s^{−γ} H_s = ∞` almost surely.

**Checks.**

- `α = 3/2`: exponents below `1/3`; `α = 2`: below `1/2`, those of Brownian motion. Negative
  control: the exponent `1/α = 2/3` of `X`'s scaling is excluded by the second part.

*Needs:* §1.2, §1.6, §1.7; StableSupremumLadder §1.1, §3.2, §3.3; StochasticCalculus §1.1; Mathlib
`HolderOnWith`.

### 1.9 The zero set

Prove `IsHeightProcess.ae_eq_zero_iff`: almost surely, for every `t`, `H_t = 0` exactly when
`X_t = I_t`. (DLG05, p. 13, `{X − I > 0} = {H > 0}`, without proof; DLG, p. 26, `ρ_t = 0` iff
`X_t = I_t`, and Lemma 1.2.2.) Proved here: by §1.6, for all `t`, `ρ_t` is carried by `[0, H_t]`
and `H_t = H(ρ_t)`; by §1.3, `ρ_t` has mass `X_t − I_t` and, for `t > 0`, charges no point of
`(−∞, 0]`. So `H_t > 0` iff `ρ_t ≠ 0` iff `X_t > I_t`; at `t = 0` both sides hold. The bounded
support matters: on a measure of unbounded support `topHeight` is `0`.

**Checks.**

- `α = 2`: `H = X − I`, immediate. Negative control: the statement for each fixed `t` says nothing,
  since `P(X_t = I_t) = 0` at a fixed `t > 0`; Layer 2 needs it at the ends of all excursion
  intervals at once.

*Needs:* §1.3, §1.6; SpectrallyPositiveLevyProcesses §2.1.

### Dependencies

Layer 1 uses StableSupremumLadder §§1.1, 1.3, 2.2, 3.2, 3.3, 4.1, 4.3, LevyProcesses §5.1,
SkorokhodSpace §§1.1, 1.4, 1.5, SpatialPointProcessFoundations §§5.1–5.2, StochasticCalculus §1.1 and
SpectrallyPositiveLevyProcesses §§1.1, 1.4, 2.1–2.3, 3.2, 4.2, 4.4, 5.1. Inside the layer each item
uses the earlier ones.

## Layer 2: the height of the excursion

### 2.1 The height under the excursion measure

Define `IsExcursionHeight N h` for a measure `N` on `Cadlag ℝ` and `h : Cadlag ℝ → C(ℝ≥0, ℝ)`: for
every `t`, `heightApprox ε · t → h · t` in measure for `N` restricted to `{t < ζ}`; and every path
has `h ω t = 0` for `t ≥ ζ(ω)`. Prove `exists_isExcursionHeight` (a Borel such `h` for the excursion
measure `N`) and `IsExcursionHeight.ae_eq` (two such `h` agree almost everywhere, for any measure).

(K, p. 547: the limit exists in `N`-measure on `{t < ζ}`, with a continuous modification under `N`;
DLG, p. 29, `H_t` and `ρ_t` as functions of the excursion straddling `t`, and p. 42, continuity
`N`-almost everywhere; DLG05, §3.1, p. 13; D03, p. 1004.) Layer 1 gives convergence at
deterministic times; the excursions start at the random times `T_{b−}`, so the route avoids
evaluating Layer 1 there. Write `H_ε(x, t)` for `heightApprox ε x t`, `g_b = T_{b−}` and
`ζ_b = T_b − T_{b−}` for the excursion `e_b` at level `b`. Route (proved here):

1. *Occupation identity at excursion starts.* Almost surely, for every excursion and
   `0 ≤ s ≤ ζ_b`, `H_ε(X, g_b + s) = H_ε(X, g_b) + H_ε(e_b, s)`, because `X ≥ X_{g_b} = −b` on the
   excursion interval (SpectrallyPositiveLevyProcesses §4.2, `IsSpectrallyPositive.ae_excursionAt`).
   Not on every path: its §4.2 allows an excursion starting by a jump, `X_{g_b} > −b`; unbounded
   variation (its §1.2), `IsExcursionMeasure.ae_apply_zero` (its §4.3) and the compensation formula
   exclude this for all excursions at once.
2. *Pre-start occupation.* For `u ≤ g_b`, `inf_{[u, g_b]} X = −b`, so
   `0 ≤ H_ε(X, T_{b−}) ≤ (T_{b−} − T_{(b−ε)⁺})/ε`. At a fixed level `T_b − T_{(b−ε)⁺}` has the law
   of `T_{b∧ε}` (for `b < ε`, `T_0 = 0`, its §2.4), stochastically dominated by `T_ε`, and
   `E[1 ∧ T_ε/ε] ≤ (e/(e − 1))(1 − exp(−ε^{1−1/α})) → 0` (SpectrallyPositiveLevyProcesses §2.2);
   the bound reads the path before `T_{b−}`, so the compensation formula (its §4.2,
   `IsExcursionMeasure.lintegral_excursionPointMeasure`) gives
   `E ∑_{b≤M} 1{ζ_b > s₀}(1 ∧ H_ε(X, T_{b−})) ≤ M N(ζ > s₀) E[1 ∧ T_ε/ε] → 0`.
3. *Integration over ages, on bounded windows.* Fixed-time convergence in probability (§1.6) and
   dominated convergence give convergence in `(Leb|_{[0,T]} ⊗ Q)`-measure for each `T`, not on all of
   `[0, ∞)` (compare `1_{[n,n+1]}`). *Almost surely `{X = I}` is Lebesgue-null.* For `a, q > 0`, the
   Laplace functional of the Poisson excursions (SpectrallyPositiveLevyProcesses §4.2;
   SpatialPointProcessFoundations §5.2) and SpectrallyPositiveLevyProcesses §§4.3, 2.2, with `d = 0`
   (its §4.3, since `X` has unbounded variation, its §1.2), give
   `E e^{−q∑_{b≤a} ζ_b} = exp(−aN(1 − e^{−qζ})) = e^{−aΦ(q)} = E e^{−qT_a}`. The excursion intervals
   at levels `b ≤ a` are disjoint, of lengths `ζ_b`, inside `[0, T_a]`, so `∑_{b≤a} ζ_b ≤ T_a`, and
   equality holds almost surely, as `e^{−q∑ζ_b} − e^{−qT_a} ≥ 0` has mean `0`; `X > I` inside them
   (`IsSpectrallyPositive.ae_excursionAt`), so `{X = I} ∩ [0, T_a]` is null. Integer `a ↑ ∞` gives
   `T_a ↑ ∞`, a càdlàg path being bounded on compacts. So time is `∑_b ∫_0^{ζ_b} ds`. Fix `M`, `s₁`
   and the window measure
   `μ_M = ∑_{b≤M} ∫_0^{ζ_b ∧ s₁} ds ⊗ Q`, of mass `M∫_0^{s₁} N(ζ > s) ds` (compensation formula), and
   truncate physical time by `{T_M ≤ T}`, `T → ∞`. Pairs of age `s ≤ s₀` have `μ_M`-mass at most
   `M∫_0^{s₀} N(ζ > s) ds`; on the others `ζ_b > s₀` and step 2 applies. With step 1,
   `H_ε(e_b, s) − H_{g_b+s} → 0` in `μ_M`-measure, so `H_ε(e_b, s)` is Cauchy there, a property of the
   excursion alone, which the compensation formula transfers to `Leb ⊗ N` on `{s < ζ, s ≤ s₁}`
   (SpectrallyPositiveLevyProcesses §5.1). Call `Ĥ(ω, s)` the limit.
4. *Continuous version.* Almost surely, for every excursion, `Ĥ(e_b, s) = H_{g_b+s}` for almost every
   `s`, and `H` is continuous and vanishes at `g_b` and `g_b + ζ_b` (§1.9); by the compensation
   formula, `N`-almost every `ω` has a continuous `h(ω)` on `[0, ζ]`, equal to `Ĥ(ω, ·)` almost
   everywhere and vanishing at `0` and `ζ`; extend it by `0`, and by `0` on the null set left. `h` is
   Borel (its values are limits of averages of `Ĥ`).
5. *Scaling.* `(s, ω) ↦ (cs, scale α c ω)` maps `Leb ⊗ N` to `c^{1/α−1} Leb ⊗ N`: time contributes
   `c^{−1}` and `N` contributes `c^{1/α}` (SpectrallyPositiveLevyProcesses §5.1,
   `IsExcursionMeasure.map_scale`). By `heightApprox_scale`, uniqueness of limits in measure and
   continuity, `h(scale α c ω) = heightScale α c (h ω)` for `N`-almost every `ω`. This step uses
   steps 3–4 only.
6. *Each fixed positive age.* Convergence in `Leb ⊗ N`-measure says nothing at a prescribed age.
   Fix `t > 0` and work on the finite measure `N(· ; t < ζ)`.
   - *Away from the start.* For `0 < a ≤ t/2`, under `N(· ; a < ζ)` the centred path
     `restart a ω = ω(a + ·) − ω(a)` is `X'` killed at its first passage below `−ω(a)`, `X'` of law `Q`
     independent of `ω` up to `a` (SpectrallyPositiveLevyProcesses §4.4,
     `IsExcursionMeasure.lintegral_stop_mul_shift`); on `{t < ζ}` its prefix up to `t − a` is that of
     `X'`, so §1.6 makes `H_ε(restart a ω, t − a)` converge in measure. It equals
     `H_ε(ω(a + ·), t − a)` (`heightApprox` ignores constants); the uncentred prefix is singular to the
     law of `X`, so the centring is needed.
   - *Near the start.* The difference `ε⁻¹Leb{s < a | ω_s < inf_{[s,t]} ω + ε}` is tested at each
     `s < a` by the Markov property at `s`: the path killed from `ω_s` must keep its infimum over time
     `t − s ≥ t/2` above `ω_s − ε`, of probability at most `P(T_ε > t/2) ≤ Cε(t/2)^{−1/α}`
     (SpectrallyPositiveLevyProcesses §2.2). So its `N(· ; t < ζ)`-mean is at most
     `C(t/2)^{−1/α} ∫_0^a N(ζ > s) ds` for every `ε`, which tends to `0` with `a` (its §5.1).
   - *The limit exists.* Hence `H_ε(·, t)` is Cauchy in `N(· ; t < ζ)`-measure; call `ℓ_t` its limit.
     By steps 3–4, `ℓ_t = h(·)(t)` `N`-almost everywhere for every `t` outside a Lebesgue-null set `E`.
   - *Identification at every age, by dilation.* Given `t₀ > 0`, choose `c > 0` with `ct₀ ∉ E`. By
     `heightApprox_scale`, `H_ε(scale α c ω, ct₀) = c^{1−1/α} H_{εc^{−1/α}}(ω, t₀)`, and `scale α c` maps
     `N(· ; t₀ < ζ)` to `c^{1/α} N(· ; ct₀ < ζ)`, preserving null sets and convergence in measure; so
     `ℓ_{ct₀}(scale α c ω) = c^{1−1/α} ℓ_{t₀}(ω)`, and with `ℓ_{ct₀} = h(·)(ct₀)` and step 5,
     `ℓ_{t₀} = h(·)(t₀)` `N`-almost everywhere.
7. *Age `0`.* `H_ε(ω, 0) = 0` and `h(ω)(0) = 0` for every `ω`; this case is direct, and must be,
   since `N(ζ > 0) = ∞` gives no finite window to dilate.
8. *Uniqueness*: limits in measure are unique almost everywhere; continuity, as in §1.6.

**Checks.**

- For `t > ζ(ω)`, `heightApprox ε ω t ≥ (t − ζ)/ε → ∞`: the approximation cannot be asked for beyond
  the lifetime, and the second clause supplies the value there.
- Negative control for step 2: `H_{T_{b−}} = 0` (§1.9) does not by itself give
  `H_ε(X, T_{b−}) → 0`, since `T_{b−}` is not a deterministic time; the pre-start bound does.
- Negative control for step 6: the set `E` may contain any prescribed `t₀`; convergence at almost
  every age says nothing at `t₀`, and the dilation to a good age `ct₀` is what reaches it.
- `α = 2`: `h ω = ω` on `[0, ζ]`, since `H = X − I`.

*Needs:* §1.1, §1.6, §1.9; SpectrallyPositiveLevyProcesses §1.4, §2.2
(`IsSpectrallyPositive.lintegral_exp_firstPassageBelow`), §2.4, §4.1 (`lifetime`), §4.2
(`IsExcursionMeasure`, `excursionStart`, `excursionAt`, `IsSpectrallyPositive.ae_excursionAt`,
`IsExcursionMeasure.lintegral_excursionPointMeasure`), §4.3
(`IsExcursionMeasure.lintegral_one_sub_exp_lifetime`, `IsExcursionMeasure.ae_apply_zero`), §4.4
(`IsExcursionMeasure.lintegral_stop_mul_shift`), §5.1 (`scale`, `IsExcursionMeasure.map_scale`,
`IsExcursionMeasure.measure_lt_lifetime`); SpatialPointProcessFoundations §5.2.

### 2.2 The excursions of the height process

Prove:

- `IsHeightProcess.ae_eq_excursionHeight`: for `IsHeightProcess Q H` and `IsExcursionHeight N h`,
  almost surely, for every level `a > 0` with an excursion (`T_{a−} < T_a < ∞`),
  `H_{T_{a−}+s} = h(e_a)(s)` for `T_{a−} + s ≤ T_a`, where `e_a` is SpectrallyPositiveLevyProcesses'
  `excursionAt a`; by §1.9, `H` vanishes off these intervals;
- `IsExcursionHeight.ae_exploration`: `N`-almost everywhere, for every `t`, the exploration measure
  at the raw heights of the excursion is the one at the heights `h(ω)`, and its top is `h(ω)(t)`.

(DLG05, §3.1, p. 13: the excursions of `H` are the `H(ωⁱ)`, a Poisson measure with intensity `dℓ`
times the law of `H` under `N`, (11); D03, p. 1004; DLG, p. 29.) Route, with `H_ε`, `g_b`, `ζ_b`
as in §2.1 and the finite window measure `μ_M = ∑_{b≤M} ∫_0^{ζ_b ∧ s₁} ds ⊗ Q`: `s ↦ H_{g_b+s}` and
`h(e_b)` are continuous on
`[0, ζ_b]`, so agreement at almost every age suffices. Almost surely, for all excursions,
`H_ε(X, g_b + s) = H_ε(X, g_b) + H_ε(e_b, s)` (`X ≥ X_{g_b} = −b` on the excursion interval,
SpectrallyPositiveLevyProcesses §4.2, with `IsExcursionMeasure.ae_apply_zero`, its §4.3, and the
compensation formula). The pre-start term `H_ε(X, g_b) ≤ (T_{b−} − T_{(b−ε)⁺})/ε` tends
to `0` in measure for `∑_{b≤M} 1{ζ_b > s₀} δ_b ⊗ Q`, of mass `MN(ζ > s₀)` (its §2.2 and the
compensation formula); the guard `ζ_b > s₀` is needed, the counting measure over all excursions
being infinite, and the pairs of age `s ≤ s₀` have `μ_M`-mass at most `M∫_0^{s₀} N(ζ > s) ds`. On
`{T_M ≤ T}`, `H_ε(X, g_b + s) → H_{g_b+s}` in `μ_M`-measure (§1.6 on `[0, T]`), and
`H_ε(e_b, s) → h(e_b)(s)` in `μ_M`-measure, which the compensation formula reduces to convergence in
`Leb ⊗ N`-measure on `{s < ζ, s ≤ s₁}`, given by §2.1 at each age and dominated convergence. So,
almost surely, `H_{g_b+s} = h(e_b)(s)` for almost every `s`, for all excursions at once. For the
second statement, the ancestral times of `g_b + s` all lie after `g_b`, the raw heights of the
excursion are those of `X` on its interval (DLG, p. 29), and §1.6 holds on the interval; the
compensation formula carries the identity to `N`.

**Checks.**

- `α = 2`: the first statement is `X − I = e_a(· − T_{a−})` on the excursion interval, the definition
  of `excursionAt`.

*Needs:* §1.3, §1.6, §1.9, §2.1; SpectrallyPositiveLevyProcesses §2.1 (`firstPassageBelow`), §2.2,
§4.2, §4.3.

### 2.3 Scaling and the height at every lifetime

A height specified almost everywhere under `N` leaves its values on `{ζ = a}` undetermined for each
prescribed `a`, since that set is `N`-null while it carries `N^{(a)}`. This item defines the height
at every lifetime by scaling the normalized one, and relates it to `h` through the lifetime
disintegration `a ↦ N^{(a)}` of SpectrallyPositiveLevyProcesses §5.2
(`IsLifetimeDisintegration α N Nlife`, `N^{(a)} = Nlife a`, `e = N^{(1)}`). Prove:

- **scaling under `N`** (`IsExcursionHeight.ae_heightScale`): for `c > 0`,
  `h(scale α c ω) = heightScale α c (h ω)` for `N`-almost every `ω`;
- **lifetime one** (`exists_isExcursionHeight_normalized`): for `IsNormalizedExcursionLaw α N e`
  there is a Borel `hexc` with `IsExcursionHeight e hexc`, unique `e`-almost surely by §2.1;
- **every lifetime** (`isExcursionHeight_excursionHeightAt`): for every `a > 0`, the height at
  lifetime `a`, `h_a = heightScale α a ∘ hexc ∘ scale α a⁻¹` (`excursionHeightAt α hexc a`), is an
  excursion height for `N^{(a)}`;
- **agreement at almost every lifetime** (`IsExcursionHeight.ae_ae_eq_excursionHeightAt`): for
  Lebesgue-almost every `a > 0`, `h = h_a` `N^{(a)}`-almost surely;
- **the joint law disintegrates** (`IsExcursionHeight.lintegral_eq`): for measurable `F ≥ 0`,
  `∫ F(ω, h ω) dN = ∫_0^∞ (∫ F(scale α a ω, heightScale α a (hexc ω)) de(ω)) lifetimeDensity α a da`.
  This determines `h` at almost every lifetime only; at a prescribed lifetime the height is `h_a`.

(K, p. 547, defines `H` under `N(· | ζ = 1)` by scaling; D03, (7)–(8), p. 1005, through Chaumont's
construction of the normalized excursion from the excursion straddling `1`.) Route (proved here):

1. *Scaling under `N`.* `scale α c` maps `N` to `c^{1/α}N` (SpectrallyPositiveLevyProcesses §5.1) and
   `ζ` to `cζ`; by `heightApprox_scale`, `heightScale α c⁻¹ ∘ h ∘ scale α c` satisfies §2.1, whose
   uniqueness applies.
2. *The approximation under `e`.* At `t = 0` there is nothing to prove: `heightApprox ε ω 0 = 0`
   for every path (the set `{s ∈ [0, 0] | …}` is Lebesgue-null). For `0 < t < 1`, `G_t = limsup_k heightApprox ε_k · t` along a
   sequence converging `N`-almost everywhere on `{t < ζ}` (§2.1) is a function of the path stopped at
   `t` (`heightApprox_stop`); §1.7 is a statement under `Q`. Under `e` the stopped path has density
   `q_{1−t}(ω(t))/p₁(0)` with respect to `N` on `{ζ > t}` (SpectrallyPositiveLevyProcesses §5.3,
   `IsNormalizedExcursionLaw.lintegral_stop`), with `q_{1−t}` bounded (K, §2.2, after
   Proposition 5, p. 548), so
   `e(|heightApprox ε · t − G_t| ≥ δ) ≤ C N(|heightApprox ε · t − h · t| ≥ δ; ζ > t) → 0`. The same
   density gives a version `ĥ(ω, ·)` continuous on every `[0, t']`, `t' < 1`.
3. *Agreement before lifetime `a`, for almost every `a`.* `N^{(a)} = scale α a (e)` (field
   `map_scale`), and `heightApprox_scale` turns the approximation at `t < a` into `a^{1−1/α}` times
   that of `ω'` at `t/a` with `εa^{−1/α}`, which converges to `ĥ_a(ω, t) = a^{1−1/α}ĥ(ω', t/a)`. By
   §2.1, `IsLifetimeDisintegration.measure_eq` and dominated convergence, `h · t = ĥ_a(·, t)`
   `N^{(a)}`-almost surely for almost every `a > t`, for all rational `t`, hence on `[0, a)`.
4. *Continuity at lifetime one.* `h` is continuous with `h(ζ) = 0` `N`-almost everywhere (§2.1), so
   by step 3 and scaling `ĥ(ω, t) → 0` as `t ↑ 1`, `e`-almost surely. On the Borel set of paths with
   `ζ = 1` where `ĥ` is continuous on `[0, 1)` with limit `0`, set `hexc = ĥ` on `[0, 1)` and `0` from
   `1` on; elsewhere, an `e`-null set (SpectrallyPositiveLevyProcesses §5.4), set `hexc = 0`. This is a
   Borel map into `C(ℝ≥0, ℝ)` vanishing from `ζ` on for every path, and `IsExcursionHeight e hexc`
   holds by step 2.
5. *Every lifetime.* `h_a` equals `ĥ_a` on `[0, a)` and `0` from `ζ = a` on, so step 3 makes it an
   excursion height for `N^{(a)}` and gives `h = h_a` `N^{(a)}`-almost surely for almost every `a`;
   `measure_eq` gives the disintegration identity.

**Checks.**

- Negative control for the lifetime quantifier: redefine `h` as `0` on the `N`-null set `{ζ = a₀}`.
  It keeps `IsExcursionHeight N h`, every `N`-almost-everywhere identity and the mixture identity,
  yet under `N^{(a₀)}` it codes a single point; `h_{a₀}` is unchanged.
- At `α = 3/2` and lifetime `a = 8`, heights are multiplied by `a^{1−1/α} = 2` and the path by
  `a^{1/α} = 4`; at `α = 2`, `heightScale 2 a g = √a g(·/a)`, Brownian scaling.
- `F = 1{ζ > 1}`: both sides equal `N(ζ > 1) = 1/Γ(1 − 1/α)`; at `α = 2`, `1/√π ≈ 0.5642`.

*Needs:* §1.1, §2.1; SpectrallyPositiveLevyProcesses §5.1, §5.2 (`lifetimeDensity`,
`IsLifetimeDisintegration` with its fields `map_scale`, `ae_lifetime`, `measure_eq`,
`IsExcursionMeasure.existsUnique_isLifetimeDisintegration`, `IsNormalizedExcursionLaw`), §5.3
(`firstPassageDensity`, `IsNormalizedExcursionLaw.lintegral_stop`), §5.4
(`IsNormalizedExcursionLaw.ae_shape`).

### 2.4 Shape and regularity

Prove `IsExcursionHeight.ae_shape_of_excursionMeasure`: `N`-almost every `h ω` vanishes at `0` (and
from `ζ` on), is positive on `(0, ζ)` and is Hölder on `ℝ≥0` with every exponent `γ < 1 − 1/α`. Prove
`IsExcursionHeight.ae_shape`: `e`-almost surely `H^exc = hexc ω` vanishes at `0` and on `[1, ∞)`, is
positive on `(0, 1)`, and is Hölder with every exponent `γ < 1 − 1/α`. (K, p. 547, for the
continuous height at lifetime one; D03, p. 1005;
positivity from DLG05, p. 13.) Route (proved here): `h(0) = 0` because `heightApprox ε · 0 = 0`;
positivity from §1.9, read on excursion intervals by §2.2, with the positivity of excursions
(SpectrallyPositiveLevyProcesses §4.2, `IsExcursionMeasure.ae_inf_pos`); Hölder regularity under `N`
from §1.8 through §2.2 and the Poisson property, the local bounds on `[0, ζ]` being global since
`h = 0` after `ζ`. Under `e`, through `IsExcursionHeight.ae_ae_eq_excursionHeightAt` (§2.3) at
almost every lifetime, and scaling: Hölder exponents and positivity are invariant under
`heightScale`, and `IsNormalizedExcursionLaw.ae_shape` (SpectrallyPositiveLevyProcesses §5.4) gives
`ζ = 1`.

**Checks.**

- `α = 2`: `H^exc = √2 e` with `e` the normalized Brownian excursion, and
  `E H^exc_{1/2} = √2 · √(2/π) = 2/√π ≈ 1.1284`.

*Needs:* §1.8, §1.9, §§2.1–2.3; SpectrallyPositiveLevyProcesses §4.2, §5.4
(`IsNormalizedExcursionLaw.ae_shape`); Mathlib `HolderWith`.

### Dependencies

Layer 2 uses Layer 1, SpatialPointProcessFoundations §5.2 and SpectrallyPositiveLevyProcesses
§§1.4, 2.1–2.2, 2.4, 4.1–4.4 and 5.1–5.4. Inside the layer: §2.2 and §2.3 use §2.1; §2.4 uses §§2.1–2.3.

## Layer 3: local times at a level and the Ray–Knight theorem

### 3.1 The exploration above a level

Define `occupationInverse A g t = inf{s | t < ∫_0^s 1{g(r) ∈ A} dr}`, the inverse of the time `g`
spends in `A`, and `levelCut a μ`, the part of `μ` on `(a, ∞)` shifted down by `a`. For
`IsHeightProcess Q H`, `ρ_t = exploration (H x) x t` (§1.6) and `a > 0`, let
`τ^a = occupationInverse (a, ∞) H`, `τ̃^a = occupationInverse (−∞, a] H` and
`ρ^a_t = levelCut a ρ_{τ^a_t}`. Prove `IsHeightProcess.levelCut_exploration`: `(ρ^a_t)_t` has the
law of `(ρ_t)_t` and is independent of the process `(X_{τ̃^a_t}, ρ_{τ̃^a_t})_t` time-changed below
`a`, which generates DLG's σ-field `H_a` up to null sets.

(DLG, Proposition 1.3.1 and its proof, pp. 32–34.) Route, DLG's proof, with `Y_s = ρ_s((a, ∞))`:

1. *Both clocks are unbounded.* The time that `H` spends in `(a, ∞)` during the excursions of
   `X − I` at levels in `(k, k + 1]` (§2.2; `{X = I}` is Lebesgue-null, §2.1, step 3) is
   independent and identically distributed in `k` (SpectrallyPositiveLevyProcesses §4.2), and
   positive with probability `1 − exp(−N(∫_0^ζ 1{h > a} > 0)) > 0` (§1.5: the occupation measure
   of `h` under `N` is Lebesgue measure). So infinitely many exceed some `c > 0` and `τ^a_t < ∞`;
   likewise with `{0 < h ≤ a}` for `τ̃^a_t`. An infinite expected occupation alone would not do.
2. *The mass above `a`.* `Y` is càdlàg and jumps by `ΔX_s` exactly at the jump times with `H_s > a`
   (`ae_explorationProcess_cadlag`, §1.4, at the heights `H`, §1.6); `Y_s > 0` iff `H_s > a`, as
   `ρ_s` has support `[0, H_s]` (§§1.3, 1.6). Let `S^ε_k` be the successive times at which `Y`
   exceeds `ε` and `T^ε_k` the next times at which it vanishes: `F₊`-stopping times, read on a
   version of `ρ` built from rational prefix versions of `H` (§1.7). By (1.13) (§1.4) at `S^ε_k`, up
   to `T^ε_k` `Y` is `X` started at `Y_{S^ε_k}` and stopped at `0` (DLG, (1.16)–(1.17)); at the exit
   `ρ_{T^ε_k} = ρ_{S^ε_k}|_{[0,a]}` and `X_{T^ε_k} = X_{S^ε_k} − Y_{S^ε_k}`.
3. *Threshold recurrence.* Every `S^ε_k` is finite. Under `dt N(dω)` the state `ρ_t` at height `a'`
   has the law of `J_{a'}` (§1.5), and `J_{a'}((a, a'])` exceeds `ε` with positive probability for
   `a'` large, so `N(Y exceeds ε) > 0`; the excursions of `X − I` at levels in successive strips
   `(k, k + 1]` are independent (SpectrallyPositiveLevyProcesses §4.2), so infinitely many contain
   a time at which `Y > ε`.
4. *Conditional pasting.* Given `F₊_{S^ε_k}`, which contains the earlier pieces, the reflected piece
   `Z^{k,ε}` is a copy of `X − I` stopped when `−I` reaches `Y_{S^ε_k}` (LevyProcesses §5.1). That
   level is measurable for the past, so the piece is not independent of it; but the strong Markov
   property of `X − I` at its inverse local times (SpectrallyPositiveLevyProcesses §3.2, at `T_x`)
   makes the pieces, pasted in order, a copy `U^ε` of `X − I` whatever the levels (DLG, pp. 32–33).
5. *Compact times* (DLG, (1.18)–(1.19)). At `S = S^ε_k`, `Y_{S−} ≤ ε` and `Y_S = Y_{S−} + ΔX_S`
   (`ΔX_S` counted only if `H_S > a`), so for each `t`,
   `sup{Y_{S^ε_k} | S^ε_k ≤ t} ≤ ε + sup{ΔX_s | s ≤ t, H_s > a, Y_{s−} ≤ ε}`. The condition is on
   `Y_{s−}`: a jump from `ε/2` to `4ε` crosses the threshold, and with `Y_s ≤ ε` it would not be
   counted. The supremum tends to `0`: finitely many jumps on `[0, t]` exceed a given `η > 0`, and at
   each with `H_s > a`, `ρ_{s−}((a, H_s)) = ρ_s((a, H_s)) > 0` (interval support, §1.3, and the jump
   only adds an atom at `H_s`), so `Y_{s−} > 0` and the jump is excluded once `ε < Y_{s−}`. No bound
   over all `k` is available.
6. *The clocks converge.* The retained clock `∫_0^s 1_{⋃_k [S^ε_k, T^ε_k)}(r) dr` increases to
   `∫_0^s 1{H_r > a} dr` as `ε ↓ 0` (an `r` with `Y_r > ε` lies in some `[S^ε_k, T^ε_k)`), uniformly on
   compacts (Dini), so its inverse converges to `τ^a` at every continuity point of `τ^a`, all but
   countably many. With step 5 and `τ^a_t < ∞` (step 1), `U^ε` and `Y` read in the retained clock
   are uniformly close on compacts, and `⟨ρ^a, 1⟩` has the law of `X − I`.
7. *The component identity, pathwise* (DLG, pp. 33–34). On a component `(p, q)` of `{H > a}`,
   `H_p = a` and `X_r > X_p` for `r ∈ (p, q)` (a time with `X_r = inf_{[p,r]} X` has `H_r ≤ H_p`), so
   the ancestral times of `p + r` in `[0, p]` are those of `p`, and the others carry the heights
   `a` plus those of the path restarted at `p` (reversal at rational times, as for (1.15)). So
   `ρ_{p+r} = [ρ_p, ρ_r(ω)]` for the excursion `ω` of `⟨ρ^a, 1⟩`, on every path where the reversal
   identities hold at all rational times; `p` need not be a stopping time. Thus `ρ^a` is the same
   functional of `⟨ρ^a, 1⟩` as `ρ` of `X − I` (§2.2), and has the law of `ρ`.
8. *Independence.* Let `H^ε_a` be generated by the intervening paths on `[T^ε_{k−1}, S^ε_k]`
   (`T^ε_0 = 0`), each reindexed from its start, `u ↦ (X, ρ)_{(T^ε_{k−1} + u) ∧ S^ε_k}`: their
   absolute times, which reveal the lengths of the removed pieces, are not included. They contain
   the process time-changed below `a`, so `H_a ⊆ H^ε_a`. For bounded tests `f_k` of the removed
   pieces and `g_k` of the intervening ones, condition from the last piece backwards, alternately on
   `F₊_{T^ε_k}` and `F₊_{S^ε_k}`. Given `F₊_{T^ε_k}`, the next intervening piece is a function of the
   exit state `(X_{T^ε_k}, ρ_{T^ε_k})` and of `restart T^ε_k X`, independent of `F₊_{T^ε_k}`
   (LevyProcesses §5.1, (1.13)), and the exit state is determined by the entry state at `S^ε_k`
   (step 2). Given `F₊_{S^ε_k}`, `Z^{k,ε}` is as in step 4. So the removed piece enters only through
   the level `Y_{S^ε_k}`, read on the intervening piece ending at `S^ε_k`, and
   `E[∏ f_k(Z^{k,ε}) g_k] = E[∏ F_k(Y_{S^ε_k}) g_k]`, `F_k(y)` the mean of `f_k` for a copy of `X − I`
   stopped at `−I = y`. Given `H^ε_a`, the `Z^{k,ε}` are therefore independent with the laws of
   step 4, and `U^ε` is independent of `H^ε_a`, hence of `H_a`; let `ε ↓ 0`. The conditional laws
   given each `F₊_{S^ε_k}` alone would not give this conditional independence.

**Checks.**

- `levelCut a δ_r = δ_{r−a}` for `r > a` and `0` for `r ≤ a`, so `⟨ρ^a_t, 1⟩ = Y_{τ^a_t}`.
- Negative control: `ρ_{τ^a_t}` itself is not independent of `H_a`: on an excursion `(p, q)` of
  `{H > a}` its restriction to `[0, a]` is `ρ_p`, a function of the process time-changed below `a`.
  The cut removes exactly that part.

*Needs:* §§1.3–1.7, §§2.1–2.2; LevyProcesses §5.1; SpectrallyPositiveLevyProcesses §3.2, §4.2;
Mathlib `IdentDistrib`, `IndepFun`, `MeasurableSpace.pi`.

### 3.2 Local times under `Q`

Define `levelApprox ε a g s = ε⁻¹ Leb{r ∈ [0, s] | a < g(r) ≤ a + ε}`, the uniform error
`levelError ε b a H ℓ t x = sup_{s≤t} |levelApprox ε b (H x) s − ℓ(x, a)[0, s]|` of the window
`(b, b + ε]`, and, for a measure `μ` on paths, heights `H` and `ℓ : Cadlag ℝ → ℝ → Measure ℝ≥0`, the
structure `IsLevelLocalTime μ H ℓ`: for every `a ≥ 0`, `ℓ(x, a)` is finite on every `[0, s]` for
`μ`-almost every `x`; for every `t` the errors `levelError ε a a H ℓ t` of the window `(a, a + ε]`
are `μ`-a.e. measurable and their integrals tend to `0` as `ε ↓ 0`; and for `a > 0` the same holds
for the window `(a − ε, a]`. These are the localized uniform estimates of DLG, (1.28)–(1.29), which
§§3.3–3.6 and 4.5 use; convergence in measure of each `ℓ(·, a)[0, s]` would not give them
(`n1_{(0,1/n)} → 0` in probability with mean `1`). Prove:

- `IsLevelLocalTime.ae_eq`: for any `μ` and `H`, two level local times agree as measures
  `μ`-almost everywhere at each fixed level `a ≥ 0`;
- `IsHeightProcess.exists_isLevelLocalTime`: there is `ℓ` with `IsLevelLocalTime Q H ℓ`, jointly
  measurable in `(x, a)`, such that almost surely, for every `a`, `ℓ(x, a)` has no atoms (so
  `s ↦ L^a_s` is continuous and nondecreasing), is finite on every `[0, s]` and is carried by
  `{H = a}`; `ℓ(x, 0)[0, s] = −I_s`; and the occupation density formula
  `∫_0^s f(H_r) dr = ∫ f(a) L^a_s da` holds for every measurable `f ≥ 0` and every `s`.

*The fixed-level version.* `∫⁻` of an arbitrary function is a lower integral, which can tend to
`0` while the function does not (Checks); the measurability clause excludes this. Route of
`IsLevelLocalTime.ae_eq`: the difference of the two cumulatives at `s ≤ t` is at most the sum of
two a.e.-measurable errors whose integrals tend to `0`, so by Markov's inequality the cumulatives
agree almost everywhere at each `s`, then at all rational `s` at once, and everywhere by right
continuity; with local finiteness this determines the measure. For a height process `H`, the clause
also makes each cumulative evaluation, at a fixed time or at a random time such as `T_r`,
a.e.-measurable: it is an almost sure limit of Borel approximations along a subsequence (`H` is
almost surely equal to a Borel map, by `IsHeightProcess` at rational times and continuity). Joint
measurability in `(x, a)` is a separate clause of the existence targets, assumed where a level
varies with the path (§§3.4, 3.5).

(DLG, Proposition 1.3.3 and (1.25), p. 36; Definition 1.3.1, p. 34; Lemma 1.3.2, p. 34, at level `0`;
DLG05, §3.2, p. 13.) Route of the existence, DLG's proof:

1. *Level `0`* (DLG, Lemma 1.3.2): `ε⁻¹∫_0^t 1{H_s ≤ ε} ds → −I_t` in `L¹`, from §1.5 (the occupation
   measure of `H` under `N` is Lebesgue measure on `(0, ∞)`), excursion theory for `X − I` and a
   second-moment bound through StableSupremumLadder §4.3; by monotonicity and continuity of `−I`,
   uniformly for `s ≤ t`.
2. *Definition and approximation.* `L^a_s = ℓ^a(∫_0^s 1{H_r > a} dr)` with `ℓ^a` the local time at `0`
   of `⟨ρ^a, 1⟩`, a copy of `X − I` (§3.1; DLG, Definition 1.3.1). As `{a < H_r ≤ a + ε}` is
   `{ρ_r((a, ∞)) > 0, ρ_r((a + ε, ∞)) = 0}`, the approximation from above at level `a` is step 1's
   for the cut process, read at the cut time `∫_0^s 1{H_r > a} dr ≤ s`: so
   `sup_{a≥0} E sup_{s≤t} |levelApprox ε a H s − L^a_s| → 0` (DLG, Proposition 1.3.3). The one from
   below follows by comparison of windows (DLG, p. 37).
3. *A jointly measurable good version.* With `H` replaced by a Borel version and `ε_k ↓ 0` making
   the errors of step 2 summable on every `[0, t]`, let `ℓ(x, a)` be the measure whose distribution
   function is the limit of `levelApprox ε_k a (H x)` on the pairs `(x, a)` where these converge
   locally uniformly to a continuous function, the good pairs, and the zero measure on the bad
   pairs. The good pairs form a Borel set, so `ℓ` is jointly measurable, and for each `a` the bad
   pairs are `Q`-null (Borel–Cantelli); no uncountable intersection of full-measure sets is taken.
   On every pair `ℓ(x, a)` has no atoms, is finite on compacts and is carried by `{H = a}`. The errors
   are a.e.-measurable: `levelApprox` is continuous in `s` and the cumulatives right-continuous, so
   the supremum over `[0, t]` is one over the rational `s` and `t`. For (1.25) (DLG, p. 37, leave it
   to the reader), good levels of full Lebesgue measure (Fubini) are not enough, as a.e. convergent
   densities can lose mass: integrate step 2's uniform-in-level error over bounded level intervals,
   test against continuous `f` of compact support, and conclude by uniqueness of measures.

**Checks.**

- `f = 1`: `s = ∫ L^a_s da`. Level `0`: `L^0_{T_r} = r`, the starting value of §3.6.
- Negative control for the measurability clause: let `E` have inner measure `0` and outer measure
  positive under `Q` (the space is nonatomic), and set `ℓ'(x, 0) = 0` for `x ∈ E`, `ℓ' = ℓ` elsewhere.
  Local finiteness survives, and the lower integrals of the new errors still tend to `0`: a
  measurable function below the new error exceeds the old one only on a measurable subset of `E`,
  which is null. Yet `ℓ'(x, 0)[0, T_r] = r` fails on `E`. The new error is not a.e.-measurable.
- Negative control for the finiteness clause: take the path law `δ_x` of a path whose height is
  identically `0`, so that `ℓ(x, 1) = 0` qualifies. Without the clause, `ℓ'(x, 1) = ⊤ · Leb` would
  qualify as well: its cumulatives `ℓ'(x, 1)[0, s]` are `⊤` for `s > 0` and `0` at `s = 0`, and
  `ENNReal.toReal` reads all of them as `0`, so every convergence is kept; yet `ℓ'(x, 1) ≠ ℓ(x, 1)`, and
  uniqueness fails with probability one. (Under the stable law `Q` the event `{L^a_s = 0 for all s}`
  is null at each `a ≥ 0`, so it gives no witness.)

*Needs:* §1.4, §1.5, §1.6, §3.1; StableSupremumLadder §4.3; SpectrallyPositiveLevyProcesses §4.2;
Mathlib `AEMeasurable`, `NullSingletonClass`.

### 3.3 Local times under `N`, and the exploration at a mark

Prove `IsExcursionHeight.exists_isLevelLocalTime`: there is `Λ`, jointly measurable, with
`IsLevelLocalTime (N|_{ζ > δ}) h Λ` for every `δ > 0`, such that `N`-almost everywhere, for every
`a`, `Λ(ω, a)` has no atoms, is finite and is carried by `{h(ω) = a}`, and
`∫_0^ζ f(h ω r) dr = ∫ f(a) Λ^a_ζ da` for measurable `f ≥ 0`. Prove
`IsLevelLocalTime.lintegral_exploration`, the **exploration at a mark of `Λ^a`**: for every such
`Λ`, `a > 0` and measurable `Φ ≥ 0` on measures, `N(∫ Λ^a(ds) Φ(ρ_s)) = ∫ Φ(μ) M_a(dμ dν)`: under
`N(dω)Λ^a_ω(ds)`, `ρ_s` has the law of `J_a = 1_{[0,a]} dU`, the first marginal of `M_a` (§1.5).
`Λ(·, a)` is determined at each level (`IsLevelLocalTime.ae_eq`, §3.2, on each `{ζ > δ}`).

(DLG, (1.29), p. 37, and Corollary 1.3.4, p. 37; DLG05, (12), p. 14.) Route, DLG's:

1. *Existence, by transfer from `Q`.* `Λ` is chosen as in §3.2 (limits along a fixed sequence, the
   zero measure on the bad pairs), so it is jointly measurable, and the occupation formula is
   §3.2's on an excursion interval (§2.2). The starts `g_b = T_{b−}` are neither stopping times nor
   bounded, so §3.2's estimate on `[0, t]` does not bound the error on `[g_b, g_b + t]`, and a small
   probability of a late start would give convergence in probability only. Instead, fix `K`, `t` and
   two widths `ε, ε'`. At most `1 + K/δ` excursions have `ζ_b > δ` and `g_b ≤ K` (their starts are
   more than `δ` apart); on each, the Cauchy error
   `sup_{u≤t} |levelApprox ε a (h e_b) u − levelApprox ε' a (h e_b) u|` is at most `2(err_ε + err_ε')`,
   the uniform errors of §3.2 on `[0, K + t]`, as on the excursion interval `H = h(e_b)(· − g_b)`
   (§2.2); likewise from below. The compensation formula (SpectrallyPositiveLevyProcesses §4.2)
   factors the expectation of the sum over these excursions into `E[−I_K] ∈ (0, ∞)` times
   `N(Cauchy error; ζ > δ)`, so `N(Cauchy error; ζ > δ) ≤ 2(1 + K/δ)E[err_ε + err_ε']/E[−I_K] → 0`.
   The limit along the fixed sequence is `Λ`, which gives the predicate under `N|_{ζ > δ}` (DLG's
   uniform form (1.29)), with a.e.-measurable errors.
2. *At a mark* (DLG, proof of Corollary 1.3.4, p. 38). Fix `F` bounded and continuous on finite
   measures and `g` continuous with support in `[δ, A]`. The measures `ε⁻¹1{a < h(s) ≤ a + ε} ds`
   converge to `Λ^a(ds)` on `[0, A]`, their distribution functions uniformly in `L¹(N|_{ζ > δ})`
   (the predicate), and `s ↦ g(s)F(ρ_s)` is bounded and continuous off the jump times of `ω` (§1.4,
   `ρ` càdlàg in variation, read on excursions by §2.2), a countable set that the atomless `Λ^a`
   does not charge. So `N(∫ Λ^a(ds) g(s)F(ρ_s))` is the limit of
   `N(ε⁻¹∫ ds 1{a < h(s) ≤ a + ε} g(s)F(ρ_s))`. There `ρ_s` and `h(s) = H(ρ_s)` are pathwise
   functionals of `reverseAt s ω` (§§1.3, 2.2), so StableSupremumLadder §4.3 turns it into
   `ε⁻¹∫_a^{a+ε} dz E[g(A_z)F(Σ_z)]`, `Σ_z = ∑ ΔJ δ_{z − L}` the exploration read off the path stopped
   at `A_z`, of top `z`; by right-continuity in `z` it tends to `E[g(A_a)F(Σ_a)]`. The supplier's
   test has no time argument: `g(s)` enters as `g(freezeTime y)` (StableSupremumLadder §2.3), which
   is `s` on `reverseAt s ω` for `s < ζ` and `A_z` on the path stopped at `A_z`, almost everywhere,
   as neither path is constant on an earlier terminal segment. Letting
   `g ↑ 1_{(0,∞)}` and a monotone class argument give `N(∫ Λ^a(ds) Φ(ρ_s)) = E Φ(Σ_a)`, and `Σ_a`,
   the jumps of `J` on `[0, a]` reversed, has the law of `J_a` (the subordinator of
   StableSupremumLadder §2.2 with §3.3). An
   identity valid for `ds N(dω)`-almost every `(s, ω)` cannot be tested at the marks directly:
   `Λ^a` is singular to `ds`.

**Checks.**

- `Φ = 1`: `N(Λ^a_ζ) = M_a(univ) = 1` for every `a > 0`, as the occupation formula and §1.5 give,
  `N(∫_0^ζ f(h)) = ∫_0^∞ f(a) da` (DLG05, remark after Corollary 3.5, p. 18; its exponential factor
  in DLG's drift coefficient, `0` here, is `1`).
- Under `M_a` the first measure is carried by `[0, a]` and has top `a`: the exploration at a mark of
  `Λ^a` has top `h(s) = a`. `J_a` has no atom at `a` almost surely, so `ρ_s` is carried by `[0, a)`
  for `Λ^a`-almost every `s`, `N`-almost everywhere.
- The count in step 1 at `K = 1`, `δ = 1/4`: at most four starts (`0, 0.26, 0.52, 0.78`), within
  `1 + K/δ = 5`; a fifth would start after `1`.

*Needs:* §1.3, §1.4, §1.5, §2.1, §2.2, §3.2; StableSupremumLadder §2.2, §2.3 (`freezeTime`), §3.2,
§3.3, §4.3;
SpectrallyPositiveLevyProcesses §4.1, §4.2.

### 3.4 The local time at a level of the height started from a measure

Define `killedHeight H μ x`, the height started from `μ` and killed when `μ` is used up:
`H^μ_t = H(k_{−I_t} μ) + H_t` for `t ≤ T_{μ(ℝ)}`, `0` after: up to depletion `H(ρ^μ_t)` for DLG's
exploration `ρ^μ_t = [k_{−I_t}μ, ρ_t]` started from `μ`, then zero (the unkilled top is then `H_t`).
Prove `IsLevelLocalTime.tendstoInMeasure_killedHeight`:
for `a > 0`, `Λ` as in §3.3 and jointly measurable (the limit reads `Λ` at a level that varies with
the excursion), and a finite `μ` carried by `[0, a)`,
`ε⁻¹∫_0^{T_{μ(ℝ)}} 1{a < H^μ_r ≤ a + ε} dr → ∑_j Λ^{a−r_j}_ζ(ω_j)` in `Q`-measure, the sum running
over the excursions `ω_j` of `X − I` at the levels `b_j < μ(ℝ)`, with `r_j = H(k_{b_j}μ) < a`. The
limit is DLG's `L^a_{τ₀}(ρ^μ)`; for `μ = rδ_0` it is `∑_j Λ^a_ζ(ω_j)` over the excursions before
`T_r`, DLG's (1.30).

(DLG, (1.30), p. 38; (1.31) and the paragraph before it, p. 39; Proposition 1.2.6, p. 31; DLG05, p. 16.)
Route, DLG's: on the excursion interval of `ω_j`, `−I = b_j` and `H^μ = r_j + h(ω_j)` (§2.2), and
`{X = I}` is Lebesgue-null (§2.1, step 3). Every `b_j` is positive, and for `b > 0` erasing mass `b` from the top
of `μ`, carried by `[0, a)`, leaves `H(k_bμ) < a`; at `b = 0` this can fail (Lebesgue measure on
`[0, a)` has top `a`), but no excursion has level `0`.

1. *The limit is finite.* As `Λ` is jointly measurable, the `[0, ∞]`-valued sum is measurable, and
   its mean is `∫_0^{μ(ℝ)} db N(Λ^{a−H(k_bμ)}_ζ) = μ(ℝ)` (the compensation formula of
   SpectrallyPositiveLevyProcesses §4.2, and `N(Λ^c_ζ) = 1` for `c > 0`, §3.3). So it is finite
   almost surely and its `toReal` is the sum; that each `Λ(ω, c)` is locally finite would not
   exclude the value `⊤`.
2. *Equal means.* The approximation has mean `μ(ℝ)` too, by the compensation formula and §1.5
   (`N(ε⁻¹∫_0^ζ 1{c < h ≤ c + ε}) = 1` for `c > 0`; this is DLG's Proposition 1.2.6).
3. *Every sequence.* Given `ε_n → 0`, the errors on `[0, K]` on the excursions with
   `δ < ζ_j ≤ K`, at their levels `a − r_j`, have mean `∫ db N(1{δ < ζ ≤ K}|…| ∧ 1) → 0` (the
   predicate at each level, and the compensation formula), so along a subsequence the approximation
   converges on each of these finitely many excursions, and its `liminf` dominates the sum
   (`δ ↓ 0`, `K ↑ ∞`). Nonnegative variables
   whose `liminf` dominates a limit with the same finite mean converge to it in `L¹`. Every sequence
   having such a subsequence, the convergence holds in `L¹(Q)` as `ε ↓ 0`; one well-chosen sequence
   would not give it.

**Checks.**

- `μ = δ_{a/2}`: `r_j = a/2` for every `b_j < 1`, so the limit is `∑_j Λ^{a/2}_ζ(ω_j)` over the
  excursions before `T_1`, of mean `1 = μ(ℝ)`.
- `μ = rδ_0`: `H^μ = H` up to `T_r` (`k_{−I_t}μ` is carried by `{0}`), and `E ∑_j Λ^a_ζ(ω_j) = r`,
  the criticality of §3.6.
- The hypothesis `μ([a, ∞)) = 0` keeps every level `a − r_j` positive, where §3.3's local times are
  defined; DLG, p. 39, make the same restriction.

*Needs:* §1.3, §1.5, §§2.1–2.2, §3.3; SpectrallyPositiveLevyProcesses §2.1 (`firstPassageBelow`),
§4.2 (`excursionPointMeasure`, `IsExcursionMeasure.lintegral_excursionPointMeasure`).

### 3.5 The Markov property at the marks of the level local time

Prove `IsLevelLocalTime.lintegral_stop_mul_future`: for `a > 0`, `Λ` as in §3.3 and jointly
measurable,

- **the killed-future kernel**: for measurable `F, G ≥ 0`, `N(∫ Λ^a(ds) F(ω stopped at s)
  G(h(s + ·))) = N(∫ Λ^a(ds) F(ω stopped at s) Q_{ρ_s}(G))`, `Q_μ` the law of `killedHeight H μ`
  (§3.4) under `Q`;
- **the local time left after a mark**: for measurable `φ ≥ 0`, `N(∫ Λ^a(ds) φ(Λ^a((s, ∞)))) =
  N(∫ Λ^a(ds) E φ(∑_j Λ^{a−H(k_{b_j}ρ_s)}_ζ(ω_j)))`, the sum over the excursions of `X − I` at the
  levels `b_j < ρ_s(ℝ)`: §3.4's limit for `μ = ρ_s`.

(DLG, p. 40, derives `u_a(λ) = λN(∫ dL^a_s F(ρ_s))` from "the strong Markov property of `ρ` under
the excursion measure `N`"; DLG05, (17), p. 17, at fixed times.) The fixed-time Markov property
(§1.4 under `N`) does not give these: the test `1{h(s) = a}` integrates to `0` against every window
`ε⁻¹1{a < h(s) ≤ a + ε} ds` and to the whole mass against `Λ^a`, and the states in those windows
have top above `a`, outside §3.4. Route (proved here):

1. *A canonical functional on continuous paths.* For `g ∈ C(ℝ≥0, ℝ)` let `K_a(g)` be the measure
   whose distribution function is the locally uniform limit of `levelApprox ε_k a g`, along a fixed
   sequence with errors summable on every `{ζ > 1/m}`, where that limit exists and is continuous,
   and `0` otherwise: Borel on `C(ℝ≥0, ℝ)`. On all functions `ℝ≥0 → ℝ` with the product σ-algebra an
   occupation integral is not measurable (changing `g` off a countable set changes it), so `K_a` is
   extended there through the continuous path reconstructed from the rational coordinates (`0` when
   there is none). At the fixed level `a`, `Λ(·, a) = K_a(h)` `N`-almost everywhere
   (`IsLevelLocalTime.ae_eq`, §3.2).
2. *Rational prefix limits after a deterministic age.* Fix `δ > 0` and keep the marks `s > δ`
   (monotone convergence as `δ ↓ 0`). Prefix versions of `h` under `N` come from §2.1 at rational
   ages `u > 0` (§1.7 is under `Q`, whose null sets need not be `N`-null): along a fast sequence
   `h(u) = 1{ω(u) > 0} limsup_k heightApprox ε_k ω u` `N`-almost everywhere, as survival at `u > 0`
   is `ω(u) > 0`; the continuous height up to `s` is rebuilt from them. For rational `s > δ`,
   `C_s = limsup_k (levelApprox ε_k a h s − levelApprox ε_k a h δ)`, read on these versions, is a
   function of the path up to `s`, and the absolute age `τ_r = inf{s ∈ ℚ ∩ (δ, ∞) | C_s > r}` is a
   stopping time of the right-continuous filtration, equal on the good set to the first time
   `Λ^a((δ, ·])` exceeds `r`; its delay is `σ_r = τ_r − δ` (`∞` if the set is empty). Taking the
   local time `0` where the limits fail on the whole path would not be adapted: a failure after `t`
   changes the value before.
3. *Restart on sections.* Under `N(· ; δ < ζ)` the path after `δ` is `killedFrom(ω_δ, X')`, `X'` of
   law `Q` independent of the path up to `δ` (SpectrallyPositiveLevyProcesses §4.4). With the prefix
   up to `δ` fixed, up to depletion (time `ζ − δ`) `ρ_{δ+t} = [k_{−I'_t}ρ_δ, ρ'_t]`, `ρ'` the exploration
   of `X'` on the canonical space (`ae_explorationProcess_restart`, §1.4), and the heights after `δ`
   are `killedHeight H ρ_δ X'`, continuous as `ρ_δ` has interval support (§1.3).
   `explorationProcess_strongMarkov` is stated on the canonical space started at `0`, not at a random
   `ρ_δ`, which is why the prefix is fixed first.
4. *The flow rule, killed at depletion.* For a stopping time `τ` of `X'` before depletion, (1.13)
   for `X'` at `τ`, `I'_{τ+t} = I'_τ ∧ (X'_τ + I''_t)` and the erasure rule `k_m[μ, ν] = [μ, k_m ν]` for
   `m ≤ ν(ℝ)`, `k_{m−ν(ℝ)}μ` for `m ≥ ν(ℝ)` (erase the upper measure first, then the base; on
   distribution functions `F_{k_m μ} = F_μ ∧ (μ(ℝ) − m)`, for `μ` carried by `[0, H(μ)]`) give
   `ρ_{δ+τ+t} = [k_{−I''_t}ρ_{δ+τ}, ρ''_t]` up to depletion, `X'' = restart τ X'`. Nothing is asserted
   after depletion, where `X'` goes on and the excursion is dead.
5. *The marks.* On each section `σ_r` is a stopping time of `X'`, `∞` when less than `r` of local
   time remains, and LevyProcesses §5.1 needs a finite time: apply it to `X'` at `σ_r ∧ n`, restrict
   to `{σ_r < n, τ_r < ζ}`, and let `n → ∞`. With step 4 this gives the first identity at the marks
   `τ_r = δ + σ_r`.
6. *Integrate over the inverse clock.* `Λ^a` has no atoms, so `r ↦ δ + σ_r` maps Lebesgue measure
   on `{r | τ_r < ζ}` to `Λ^a` on `(δ, ζ)`; Fubini gives the first identity. The mark is not
   `δ + τ_r`: that would shift twice (`2δ + r` for a clock of unit rate after `δ`).
7. *The remaining local time.* `Λ^a((s, ∞))` is the terminal value of `K_a` of the heights after `s`
   (subtraction of cumulatives; the killed path is `0` after depletion, so at `a > 0` the cumulative
   is constant from then on). With `G` the indicator that the approximations fail for the future
   path, the first identity shows that they converge `Q_{ρ_s}`-almost surely for
   `N(dω)Λ^a(ds)`-almost every `(ω, s)`; there `ρ_s` is carried by `[0, a)` (§3.3: `J_a` has no atom at
   `a`), so §3.4 identifies the terminal value with the sum, and `G = φ ∘ (terminal value of K_a)`
   gives the second identity.

**Checks.**

- `F = G = 1`: both sides are `N(Λ^a_ζ) = 1` (§3.3).
- Negative control for the marks: `G(g) = 1{g(0) = a}` gives `N(Λ^a_ζ) = 1` on both sides, as
  `h(s) = a` at every mark, while against every window `ε⁻¹1{a < h(s) ≤ a + ε} ds` both sides
  vanish: the identity at the marks is not a limit of fixed-time identities.
- The erasure rule at `μ = δ_0`, `ν = δ_1`: `[μ, ν] = δ_0 + δ_1`; `k_{1/2}` gives `δ_0 + ½δ_1 = [μ, ½δ_1]`
  and `k_{3/2}` gives `½δ_0 = k_{1/2}μ`.
- `φ(y) = e^{−λy}`: `∫ λe^{−λΛ^a((s, ∞))} Λ^a(ds) = 1 − e^{−λΛ^a_ζ}` for an atomless `Λ^a`, so the
  left side of the second identity is `N(1 − e^{−λΛ^a_ζ})/λ`, the entrance law of §3.6 over `λ`.

*Needs:* §1.1, §1.3, §1.4, §2.1, §2.2, §§3.2–3.4; LevyProcesses §5.1; SpectrallyPositiveLevyProcesses
§4.2 (`IsExcursionMeasure.ae_inf_pos`), §4.4.

### 3.6 The stable Ray–Knight theorem

Define `csbpExponent α b λ = u_b(λ) = (λ^{1−α} + (α − 1)b)^{−1/(α−1)}`, for `λ > 0` the solution of
`u_b(λ) + ∫_0^b u_c(λ)^α dc = λ`. For `r > 0` write `Z_a = ℓ(x, a)[0, T_r]`. Prove:

- `IsLevelLocalTime.rayKnight`: `Z_0 = r` almost surely, and for `0 ≤ a < b`, `λ > 0` and every
  measurable `G ≥ 0` of `(Z_c)_{0≤c≤a}`, `E[G e^{−λZ_b}] = E[G e^{−u_{b−a}(λ) Z_a}]`: `(Z_a)_{a≥0}`
  has the finite-dimensional laws of the stable continuous-state branching process started at `r`;
- `IsLevelLocalTime.rayKnight_excursion`: under `N`, `N(1 − e^{−λΛ^a_ζ}) = u_a(λ)` for `a > 0`, and
  the same transitions, `N[G e^{−λΛ^b_ζ}] = N[G e^{−u_{b−a}(λ)Λ^a_ζ}]` for `0 < a < b` and `G ≥ 0` a
  measurable function of `(Λ^c_ζ)_{0<c≤a}`.

The statements fix finite-dimensional laws only: each `Z_c` is determined almost surely at its own
level, and no statement chooses a version with càdlàg paths in `a`. (DLG, Theorem 1.4.1 and (1.32),
p. 39, and (1.33)–(1.34), p. 40; LGLJ, Theorem 4.2, p. 236; DLG05, p. 13 and (13), p. 14, for `N`.)
Route, DLG's proof:

1. *Measurability.* `Z_a` is `H_a`-measurable, by the approximation from below (§3.2). Each `Z_c` is
   a.e.-measurable (§3.2, at the random time `T_r`) and determined almost surely
   (`IsLevelLocalTime.ae_eq`); a measurable `G` on the product σ-algebra factors through countably
   many levels, so `G(Z)` is a.e.-measurable and determined almost surely.
2. *The entrance law solves (1.32).* Let `u_a(λ) = N(1 − e^{−λΛ^a_ζ})`. As `Λ^a` has no atoms,
   `1 − e^{−λΛ^a_ζ} = ∫ λe^{−λΛ^a((s, ∞))} Λ^a(ds)`, so the Markov property at the marks
   (`IsLevelLocalTime.lintegral_stop_mul_future`, §3.5) gives `u_a(λ) = λN(∫ Λ^a(ds) F(ρ_s))`,
   `F(μ) = E exp(−λ∑_j Λ^{a−H(k_{b_j}μ)}_ζ(ω_j))`, DLG's `E exp(−λL^a_{τ₀}(ρ^μ))`. The Poisson
   excursions of `X − I` (SpectrallyPositiveLevyProcesses §4.2) give `F(μ) = exp(−∫_0^{μ(ℝ)} db
   u_{a−H(k_bμ)}(λ)) = exp(−∫ μ(dr) u_{a−r}(λ))`, as `b ↦ H(k_bμ)` maps Lebesgue measure on
   `[0, μ(ℝ)]` to `μ`, and by §3.3 `ρ_s` has the law of `J_a` under `N(dω)Λ^a_ω(ds)`. So
   `u_a(λ) = λ exp(−∫_0^a (u_{a−r}(λ))^{α−1} dr)`, which is (1.32) for `ψ(u) = u^α`.
3. *The explicit solution.* `∂_b u_b = −(λ^{1−α} + (α − 1)b)^{−α/(α−1)} = −u_b^α`, `u_0 = λ`, and
   (1.32) has a unique nonnegative solution.
4. *One level.* The approximation converges uniformly on compact time intervals (the predicate),
   so at `T_r`; §3.4 at `μ = rδ_0` gives (1.30), `Z_a = ∑_j Λ^a_ζ(ω_j)` over the excursions before
   `T_r`, and Poisson excursion theory gives `E e^{−λZ_a} = e^{−r u_a(λ)}` (1.33); at `a = 0`,
   `Z_0 = r` (§3.2) and `u_0(λ) = λ`.
5. *Transitions* (DLG, p. 40). At `a = 0`, where there is no cut process (§3.1 takes `a > 0`),
   `Z_0 = r` almost surely (step 4): `G` reads the constant `r`, and both sides are `G(r)e^{−r u_b(λ)}`
   by (1.33). For `a > 0`, let `ρ^a` be the cut process of §3.1, `l^a` the local time at `0` of
   `⟨ρ^a, 1⟩` and `L̃^c` the local times of its height, built from `ρ^a` by the same measurable
   functionals (limits of approximations along a fixed sequence) as `−I` and `ℓ` from `ρ`, so that
   equality in law transfers. In the cut time `∫_0^s 1{H_r > a} dr`, `{b < H ≤ b + ε}` is
   `{b − a < H(ρ^a) ≤ b − a + ε}`, so `Z_b = L̃^{b−a}` and `Z_a = l^a` at the cut time of `T_r`.
   That cut time is the strict inverse `inf{t | l^a(t) > Z_a}`: by the strong Markov property at
   `T_r` (LevyProcesses §5.1), where `ρ = 0`, the cut process after it is that of `restart T_r X`,
   whose `l^a` increases at once (`−I` of a copy of `X − I`, and `T_0 = 0`,
   SpectrallyPositiveLevyProcesses §2.4); a plateau of `l^a` at `Z_a` would leave it undetermined.
   As `ρ^a` has the law of `ρ`, is independent of `H_a` (`IsHeightProcess.levelCut_exploration`,
   §3.1), and `Z_a` is `H_a`-measurable (step 1), step 4 for `ρ^a` gives
   `E[e^{−λZ_b} | H_a] = e^{−u_{b−a}(λ)Z_a}` (1.34).
6. *Under `N`.* Step 2 is the entrance law. Under `Q` the excursions before `T_r` form a Poisson
   measure of intensity `rN` (SpectrallyPositiveLevyProcesses §4.2) and `Z_c = ∑_j Λ^c_ζ(ω_j)`.
   For the exponential cylinder tests `G = exp(−∑_i θ_iZ_{c_i})`, `0 < c_i ≤ a`, `θ_i ≥ 0`, step 5
   and the Laplace functional of a Poisson measure (SpatialPointProcessFoundations §5.2) give, for
   every `r > 0`, `exp(−rN(1 − e^{−∑θ_iΛ^{c_i}_ζ − λΛ^b_ζ})) = exp(−rN(1 − e^{−∑θ_iΛ^{c_i}_ζ −
   uΛ^a_ζ}))`, `u = u_{b−a}(λ)`. Both exponents are finite (`N(Λ^c_ζ) = 1`, §3.3), so
   `N(e^{−∑θ_iΛ^{c_i}_ζ}(e^{−λΛ^b_ζ} − e^{−uΛ^a_ζ})) = 0` with an integrable integrand; no two infinite
   `N`-masses are subtracted. The finite signed measure `(e^{−λΛ^b_ζ} − e^{−uΛ^a_ζ})N` vanishes on the
   σ-algebra of the levels in `(0, a]`, which gives the identity for all `G ≥ 0`.

**Checks.**

- `u_0(λ) = λ`; `∂_λ u_b(0+) = 1`, so `E Z_b = r` (criticality) and `N(Λ^a_ζ) = 1` (§3.3).
- `λ → ∞`: `u_b → v(b) = ((α − 1)b)^{−1/(α−1)} = N(sup h > b)` (DLG, Corollary 1.4.2 (ii), pp. 40–41, with
  `∫_{v(b)}^∞ du/u^α = b`); at `α = 3/2`, `v(2) = 1`, and `P(sup_{[0,T_r]} H ≤ b) = e^{−r v(b)}`.
- `α = 3/2`, `λ = 1`, `b = 2`: `u_2 = (1 + 1)^{−2} = 1/4` and `∫_0^2 (1 + c/2)^{−3} dc = 3/4`, total
  `1 = λ`. At `α = 2`, `u_b(λ) = λ/(1 + bλ)`, the Feller diffusion. Negative control: Lean's
  `csbpExponent α b 0` is `v(b)`, not `u_b(0) = 0`, hence `λ > 0`.
- Negative control for the levels read by `G`: the predicate constrains `ℓ(x, c)` for `c ≥ 0` only.
  With `ℓ(x, c) = ℓ(x, b)` for `c < 0` and `G(z) = e^{−θ z(−1)}` the left side would be
  `e^{−r u_b(λ+θ)}` and the right side `e^{−r u_a(u_{b−a}(λ) + u_{b−a}(θ))}`, which differ since
  `u_{b−a}` is not additive (`u_2(1) = 1/4`, `u_2(2) ≈ 0.343` at `α = 3/2`); `G` reads `[0, a]` only.

*Needs:* §1.4, §1.5, §2.2, §§3.1–3.5; LevyProcesses §5.1; SpectrallyPositiveLevyProcesses §2.1
(`firstPassageBelow`), §2.4, §4.2; SpatialPointProcessFoundations §5.2; Mathlib `Measurable` on
`MeasurableSpace.pi`.

### Dependencies

Layer 3 uses Layers 1–2, StableSupremumLadder §§2.2, 2.3, 3.2, 3.3, 4.3, LevyProcesses §5.1,
SpatialPointProcessFoundations §5.2 and SpectrallyPositiveLevyProcesses §§2.1, 2.4, 3.2, 4.1, 4.2,
4.4. Inside the layer: §3.2 uses §3.1, §3.3 uses §3.2, §3.4 uses §3.3, §3.5 uses §§3.2–3.4, and §3.6
uses §§3.1–3.5.

## Layer 4: the ancestral line on paths

Throughout this layer `h` is an excursion height (§2.1), `ρ_t = exploration (h ω) ω t` (§2.2), and
the paths before and after a time `s` are `r ↦ h ω (s − r)` and `r ↦ h ω (s + r)`.

### 4.1 The dual exploration and the joint law of the ancestral measures

Define `dualExploration g x t = ∑_{s ∈ ancestorSet x t} (x_s − pathInf x s t) δ_{g(s)}`, the
measure `η_t`: the part of each ancestral jump already explored, where `ρ_t` keeps the part still to
explore. Prove `IsExcursionHeight.lintegral_exploration_pair`: for `IsAncestralPairLaw α a (M a)`
(§1.5) and measurable `Φ ≥ 0`, `N(∫_0^ζ Φ(ρ_t, η_t) dt) = ∫_0^∞ da ∫ Φ dM_a`. Its first marginal
is §1.5; this item adds `η`.

(DLG, (3.2), p. 71, with `β = 0`; Lemma 3.1.1, p. 71, `⟨η_t, 1⟩ < ∞`; Proposition 3.1.3, p. 75;
DLG05, (18), p. 17.) Route, DLG's, as for §1.5: `(ρ_t, η_t)` is a pathwise functional of
`reverseAt t ω`, with `t = freezeTime` of the reversed path, and at `A_z` (StableSupremumLadder §4.3) it is
`(∑ (X_{s_i} − S_{s_i−}) δ_{z−L_{s_i}}, ∑ (ΔX_{s_i} − (X_{s_i} − S_{s_i−})) δ_{z−L_{s_i}})` over the
record jumps. The triples `(L_{s_i}, ΔX_{s_i}, X_{s_i} − S_{s_i−})` are the image, under
`ω ↦ (Δω_σ, ω_σ)` on `{ω_σ > 0}`, of the Poisson measure of the excursions below the supremum
(StableSupremumLadder §2.3, `IsSupMarkovLocalTime.existsUnique_isSupExcursionMeasure`, for the
Markov witness of its §3.2, `IsSupLocalTime.isSupMarkovLocalTime`; DLG, (3.8)), whose intensity is
given by (1.3) (StableSupremumLadder §4.1, `IsSupExcursionMeasure.lintegral_terminalJump`): a
Poisson measure of intensity `dz π(dℓ) 1_{[0,ℓ]}(x) dx`, the construction of `M_z` in §1.5.

**Checks.**

- `x(s) = −s + 2·1_{[1,∞)}(s)`, `t = 2` (as in §1.3): `η_2` has one atom, of weight `x(1) − 0 = 1`,
  and `ρ_2(ℝ) + η_2(ℝ) = 2 = Δx(1)`.
- `Φ(μ, ν) = e^{−λ(μ(ℝ)+ν(ℝ))}`: both sides are `∫_0^∞ e^{−aαλ^{α−1}} da = 1/(αλ^{α−1})`, from the
  diagonal of `ancestralExponent`. `M_a` is symmetric, as `ancestralExponent` is.

*Needs:* §1.3, §1.5, §2.2; StableSupremumLadder §2.3 (`IsSupExcursionMeasure`,
`IsSupMarkovLocalTime.existsUnique_isSupExcursionMeasure`), §3.2 (`exists_isSupLocalTime`,
`IsSupLocalTime.ae_eq`, `IsSupLocalTime.isSupMarkovLocalTime`), §4.1
(`IsSupExcursionMeasure.lintegral_terminalJump`), §4.3; SpatialPointProcessFoundations §5.2.

### 4.2 Time reversal

Prove `IsExcursionHeight.lintegral_reverse`: for measurable `Φ ≥ 0`,
`N(∫_0^ζ Φ(ρ_t, η_t, past at t, future at t) dt) = N(∫_0^ζ Φ(η_t, ρ_t, future at t, past at t) dt)`.

(DLG, Corollary 3.1.6, p. 79: `(ρ_s, η_s)_s` and `(η_{(σ−s)−}, ρ_{(σ−s)−})_s` have the same law
under `N`; DLG05, p. 17, property (iii).) No supplier treats Markov processes in duality, so the
argument is owned here, as DLG's proof, in three steps:

1. *The pair is Markov under `N`* (DLG, (3.5) and Proposition 3.1.2 (ii), pp. 72–75). For
   `s, t > 0`, on `{s + t < ζ}`, `(ρ_{s+t}, η_{s+t}) = [k_{−I'_t}(ρ_s, η_s), (ρ'_t, η'_t)]` for the path
   restarted at `s`. Here the erasure of a pair erases `μ` as `killTop` does and replaces `ν` by `ν'`
   with `(μ + ν)|_{[0, H(k_aμ)]} = k_aμ + ν'`: `ν` restricted below the new top, plus the `μ`-mass
   erased at that top; the concatenation of pairs keeps `ν_1` on `[0, H(μ_1)]` and shifts `ν_2` by
   `H(μ_1)` (DLG, p. 72). The proof is §1.4's splitting of the ancestral times at `s`: the
   `η`-weights of the ancestral times before `s` are unchanged, except at the last one, whose weight
   grows by the erased `ρ`-mass. With SpectrallyPositiveLevyProcesses §4.4 this gives the kernels
   `Π_t`, the law of `[k_{−I_t}(μ, ν), (ρ_t, η_t)]` under `Q` on `{T_{μ(ℝ)} > t}`.
2. *Duality of the kernels under `M = ∫_0^∞ da M_a`* (DLG, Theorem 3.1.4 and its proof, pp. 76–78):
   `M(Φ Π_t Ψ) = M(Ψ Π̂_t Φ)`, `Π̂_t` the image of `Π_t` under `(μ, ν) ↦ (ν, μ)`. For the potential
   kernel `U = ∫_0^∞ Π_t dt`, the compensation formula (SpectrallyPositiveLevyProcesses §4.2) and
   §4.1, over the excursions of `X − I` before `T_{μ(ℝ)}`, give
   `UΦ(μ, ν) = ∫_0^{μ(ℝ)} dr ∫ M(dμ'dν') Φ([k_r(μ, ν), (μ', ν')])` (DLG, (3.10)).
   The Mecke equation (SpatialPointProcessFoundations §5.3, `IsPoissonRandomMeasure.lintegral_mecke`;
   DLG, Lemma 3.1.5), applied to the Poisson construction of `M_a` (§1.5), writes
   `M(dμdν)U((μ, ν), ·)` as the image of a measure invariant under
   `(μ, ν, μ', ν') ↦ (ν', μ', ν, μ)` (DLG, pp. 77–78). The resolvents inherit the duality (DLG,
   p. 78), and `t ↦ M(ΦΠ_tΨ)` is right-continuous for continuous `Φ, Ψ ≤ e^{−c⟨μ,1⟩}` (`ρ`, `η`
   right-continuous in probability, DLG, Lemma 3.1.1), so uniqueness of Laplace transforms gives
   the duality at each `t`.
3. *Reversal* (DLG, proof of Corollary 3.1.6, pp. 79–80). Extend the pair by the zero state
   outside the life; a state is nonzero exactly inside it (DLG, p. 79), and the kernels `Π_t` are
   completed by the absorbing zero state. Anchor at the earliest observation, with offset `0`: for
   `0 = u_1 < ⋯ < u_p`, under `dt N(dω)` on `(0, ζ)` the state at `t` has law `M` (§4.1), so by step 1
   and induction the states at `t + u_1, …, t + u_p` have joint law
   `M(dθ_1) Π_{u_2−u_1}(θ_1, dθ_2) ⋯`, restricted to all `p` observations being alive (killed kernels `Π_t`), by step 2 that of the
   swapped states in reverse order with reversed spacings. Without that restriction the claim fails:
   for offsets `0, u` the completed chain charges (alive, zero) with mass `N(ζ ∧ u) > 0` and
   (zero, alive) with mass `0`. With
   `u_1 > 0` the time integral would miss `(0, u_1 ∧ ζ)` and the first state would not have law `M`.
   For offsets on both sides of the marked time `t`, the observations inside the life form a block
   containing `t`; substitute for `t` the time of the block's earliest observation, so that the
   earlier observations, at times `≤ 0`, become bounds on the new variable and those after the block
   are zero states of the completed kernels. Prescribed zeros outside the alive block are then
   imposed by inclusion–exclusion on the blocks extended by the left neighbour, the right neighbour
   or both (equivalently, death factors `1 − Π_u 1` on the right and `1 − Π̂_u 1` on the left, in the
   original orientation), on finite marked-height windows before subtracting. Under `M_a` both measures have top `a` (§1.5), so at each
   time the heights read on `ρ` and on `η` agree (`h = H(ρ)`, §2.2); the height paths are
   continuous, so finitely many times and a monotone class argument give every measurable `Φ`. Left
   limits, in DLG's form, do not affect a `dt`-integral.

**Checks.**

- `Φ` a function of the heights only: the law of `h` under `N` is invariant under time reversal
  (DLG, p. 79).
- `Φ = Φ_1(ρ_t)`: the identity reads `N(∫_0^ζ Φ_1(ρ_t) dt) = N(∫_0^ζ Φ_1(η_t) dt)`, and both sides
  are `∫_0^∞ da ∫ Φ_1(μ) M_a(dμ dν)` by §4.1 and the symmetry of `M_a`.

*Needs:* §1.4, §1.5, §2.2, §4.1; SpectrallyPositiveLevyProcesses §4.2, §4.4;
SpatialPointProcessFoundations §5.3.

### 4.3 The killed height after a fixed time

The height `H^μ = killedHeight H μ` started from `μ` (§3.4) has under `Q` a law `Q_μ` on height
paths. Prove `IsExcursionHeight.lintegral_stop_mul_future`: for `s > 0` and measurable
`F, G ≥ 0`, `N(F(ω stopped at s) G(future at s); s < ζ) = N(F(ω stopped at s) Q_{ρ_s}(G); s < ζ)`.

(DLG05, p. 16, the definition of `Q_μ` for `μ` with support `[0, H(μ)]`, and (17), p. 17; DLG,
Propositions 1.2.3 and 1.2.6.) Route: by §1.4 under `N`, for `t > 0`,
`ρ_{s+t} = [k_{−I'_t} ρ_s, ρ'_t]` with `ρ'` the exploration of the path restarted at `s`; taking tops
(§2.2 and §1.6 for the restarted path), `h(s + t) = H(k_{−I'_t} ρ_s) + H'_t` until `I'` reaches
`−ρ_s(ℝ) = −ω_s`, that is until `ζ`. SpectrallyPositiveLevyProcesses §4.4 makes the restarted path,
up to that time, `killedFrom(ω_s, ·)` under `Q` given the path up to `s`. The support of `ρ_s` is an
interval (§1.3), so `t ↦ H(k_{−I'_t} ρ_s)` is continuous.

**Checks.**

- `μ = 0`: `Q_0` is the law of the zero path (`T_0 = 0`, SpectrallyPositiveLevyProcesses §2.4).
- `μ = cδ_0`: `k_{−I_t} μ = (c + I_t)δ_0` has top `0`, so `H^μ = H` up to `T_c`: the heights of the
  excursions of `X − I` before local time `c`.

*Needs:* §1.3, §1.4, §1.6, §2.2, §3.4; SpectrallyPositiveLevyProcesses §2.1, §2.4, §4.4.

### 4.4 The two height paths at a uniform time

Prove `IsExcursionHeight.lintegral_height_pair`: for measurable `F ≥ 0` on pairs of height paths,
`N(∫_0^ζ F(past at t, future at t) dt) = ∫_0^∞ da ∫ M_a(dμ dν) ∫∫ F(h, h') Q_μ(dh) Q_ν(dh')`.

(DLG05, Lemma 3.4, p. 17, whose exponential factor in DLG's drift coefficient, `0` here, is `1`;
for `ψ(u) = u²` it is Bismut's decomposition of the Brownian excursion.) Route, DLG05's proof: take
`F = F₁ ⊗ F₂`; §4.3 replaces `F₂(future)` by `Q_{ρ_t}(F₂)`, `F₁(past)` being a function of `ω`
stopped at `t` through the prefix versions of `h` (§2.1 at rational ages, survival read as
`ω(u) > 0`); §4.2 exchanges past and future and `ρ` with `η`, giving
`N(∫_0^ζ F₁(future at t) Q_{η_t}(F₂) dt)`; §4.3 again replaces `F₁(future)`, now by `Q_{ρ_t}(F₁)`
(`η_t` is read on `ω` stopped at `t`, like the past);
§4.1 integrates `Q_{ρ_t}(F₁) Q_{η_t}(F₂)` against `∫ da M_a`, which gives the past the first
measure. Both sides are measures in `F`, possibly infinite (Checks): localize first. They agree on
products and are finite on the products `{b < h'(0) ≤ c}`, which exhaust both sides up to null sets
as `b ↓ 0`, `c ↑ ∞` (`h(t) > 0` for almost every `t < ζ`, §§1.5, 2.2; `H(ν) = a > 0` under `M_a`).
So the uniqueness of σ-finite measures that agree on a π-system extends the identity to all `F`.

**Checks.**

- `F = 1`: both sides are `N(ζ) = ∞`. For `0 ≤ b < c`, `F(h, h') = 1{b < h'(0) ≤ c}` gives
  `N(∫_0^ζ 1{b < h(t) ≤ c} dt) = c − b` on the left, as the occupation measure of `h` under `N` is
  Lebesgue measure (§§1.5, 2.2), and `∫_b^c da = c − b` on the right, since `h'(0) = H(ν) = a`
  under `M_a`. A wrong normalization of `M_a` or of the occupation measure would change one side.

*Needs:* §1.5, §§2.1–2.2, §§4.1–4.3.

### 4.5 The two height paths at a mark of the level local time

Prove `IsExcursionHeight.lintegral_levelLocalTime_height_pair`: for `a > 0` and measurable `F ≥ 0`,
`N(∫ Λ^a(ds) F(past at s, future at s)) = ∫ M_a(dμ dν) ∫∫ F(h, h') Q_μ(dh) Q_ν(dh')`. This is the
law of the height paths on either side of a mark sampled under `N(dω) Λ^a_ω(ds)`, as a mixture over
`M_a`. It does not identify the mixing pair with the actual `(ρ_s, η_s)` at the mark (§4.1 tests that
pair against `ds` only, §3.3 gives its first marginal at the marks). That conditional form, a weight
`W(ρ_s, η_s)` with past kernel `Q_{η_s}` and future kernel `Q_{ρ_s}`, is not stated here.

(DLG05, Corollary 3.5, p. 18.) Both sides are determined, since `IsLevelLocalTime` determines
`Λ(·, a)` `N`-almost everywhere on each `{ζ > δ}` (`IsLevelLocalTime.ae_eq`, §3.2). Route,
DLG05's, from §4.4 and the approximation of `Λ^a` (§3.3), for `F` bounded and continuous for the
topology of uniform convergence on compacts, then a monotone class argument:

1. *Left side.* Apply §4.4 to `ε⁻¹1{a < h(t) ≤ a + ε}F`. On `{δ < ζ ≤ K}` the predicate at time `K`
   and the continuity of `s ↦ F(past at s, future at s)` (`h` is continuous) give convergence to
   `N(∫ Λ^a(ds) F(past at s, future at s); δ < ζ ≤ K)`. The rest is uniformly small: the total
   means are `1` on both sides (§1.5, §3.3), so the mass of the approximation off `{δ < ζ ≤ K}` tends
   to `N(Λ^a_ζ; ζ ∉ (δ, K])`, small for small `δ` and large `K`.
2. *Right side.* The height at the mark is `H(μ) = a'` under `M_{a'}`, so the right side is
   `ε⁻¹∫_a^{a+ε} Ψ_F(a') da'` with `Ψ_F(a') = ∫ M_{a'}(dμ dν) ∫∫ F(h, h') Q_μ(dh) Q_ν(dh')`.
3. *Continuity of the spine laws.* Weak continuity of `a' ↦ M_{a'}` does not make `Ψ_F` continuous,
   as the killed-height kernels are not weakly continuous (Checks). Realize every `M_{a'}` from one
   Poisson measure (§1.5): `(1_{[0,a']}dU¹, 1_{[0,a']}dU²)`, with `U¹`, `U²` strictly increasing and
   without fixed jumps. For `μ = 1_{[0,a']}dU¹`, erasing mass `m` leaves the top
   `(U¹)^{−1}(U¹(a') − m)`, with `(U¹)^{−1}` continuous, so the killed height is
   `(U¹)^{−1}(U¹(a') + I_t) + H_t` up to `T_{U¹(a')}`, where it vanishes, and `0` after. As `a'' → a'`,
   `U¹(a'') → U¹(a')` almost surely, and the subordinator `T` (SpectrallyPositiveLevyProcesses §2.2)
   is almost surely continuous at the independent level `U¹(a')`, so these killed heights converge
   uniformly on compacts; likewise for `ν`. Dominated convergence gives the continuity of `Ψ_F`, and
   step 2 tends to `Ψ_F(a)`.

**Checks.**

- `F = 1`: `N(Λ^a_ζ) = 1` (§3.3).
- Under `M_a`, both measures are carried by `[0, a]` and `H(μ) = H(ν) = a`, so both height paths
  start at `a`: the mark is at height `a`.
- Negative control for step 3: `δ_0 + n⁻¹δ_1 → δ_0` weakly, but the killed heights started from them
  begin at their tops, `1` and `0`; continuity comes from the specific laws `M_{a'}`, whose measures
  have interval support.

*Needs:* §1.5, §3.2, §3.3, §4.4; SpectrallyPositiveLevyProcesses §2.2.

### Dependencies

Layer 4 uses Layers 1–3, StableSupremumLadder §§2.3, 3.2, 4.1, 4.3, SpatialPointProcessFoundations
§§5.2, 5.3 and SpectrallyPositiveLevyProcesses §§2.1, 2.2, 2.4, 4.2, 4.4. Inside the layer, §4.2
uses §4.1, §4.4 uses §§4.1–4.3 and §4.5 uses §4.4.

## Downstream consumers

- A roadmap on stable trees and on scaling limits of conditioned Bienaymé–Galton–Watson trees codes
  the stable tree by `H^exc` (§2.3, with the rescaling at every lifetime, and §2.4); transports §3.3's
  `Λ^a` to `[0, 1]` as level occupation measures; derives the decomposition of the tree along the
  ancestral line of a point sampled from the level measure, and its ball-mass estimates, from §4.5
  (a mixture law over `M_a`) and the Poisson excursions above the spine (DLG05, proof of
  Theorem 4.5); takes its root-ball equation from §3.6 or §4.5; uses §1.2 and §1.6, with
  StableSupremumLadder's record-jump approximation, for its forest invariance principle, and §1.7
  and §2.3 for its exact-size theorems.

## Scope and ownership

Owned here: everything in Layers 1–4 above, from the occupation approximation of the height to the
two height paths at a mark of `Λ^a`, including the determination of the level local times at each
level and the Markov property and kernel duality of the pair `(ρ, η)` under `N`.

Stated elsewhere and used here:

- StableSupremumLadder owns the time reversal of a Lévy path, the local time `L` of `S − X` with its
  prefix functionals, good sequences and uniqueness, the ladder process with its exponent, the
  excursions below the supremum with `N*` and the terminal jump (1.3), the supports of `dL` and
  `dS`, the record-jump approximation and the duality between `N` and the ladder process. Nothing at
  the supremum is owned here.
- SpectrallyPositiveLevyProcesses owns the stable process on `D`, its scaling, first passage, the
  regularity of `0`, `−I`, the strong Markov property of `X − I`, Itô's measure `N` with its
  compensation formula and Markov property, the lifetime disintegration and the normalized
  excursion; it treats no height process (`pathInf x 0 t` is its `runningInf x t`).
- LevyProcesses owns the strong Markov property, SkorokhodSpace the space `D`, stopping and the
  running supremum, SpatialPointProcessFoundations Poisson random measures with their Laplace
  functional and the Mecke equation, StochasticCalculus §1.1 the Kolmogorov–Chentsov theorem.

At `α = 2` every object here has a Brownian counterpart (Checks); no statement covers it.

Not treated here: general branching mechanisms `ψ` (the routes are DLG's general ones, read at
`ψ(u) = u^α`); general Wiener–Hopf theory (the fluctuation identities used are StableSupremumLadder's
stable ladder laws); general Markov processes in duality (§4.2 treats the pair `(ρ, η)` only); the
coding of metric trees by height functions, and the tree form of the ancestral decomposition
(Layer 4 stops at the two height paths); discrete invariance principles; convergence of rescaled
branching processes to continuous-state branching processes; dimensions of trees and of level sets;
the Lévy snake.

## Exact supplier contracts

### From Mathlib

- `MeasureTheory.TendstoInMeasure`, `MeasureTheory.Measure.sum`, `Measure.dirac`, `Measure.map`,
  `Measure.restrict`, `MeasureTheory.Measure.instMeasurableSpace` (the σ-algebra on `Measure ℝ`),
  `MeasurableSpace.pi`, `MeasureTheory.NullSingletonClass`, `AEMeasurable`, `intervalIntegral`,
  `volume` on `ℝ`.
- `Filter.liminf`, `Function.leftLim`, `Real.Gamma`, `Real.rpow`.
- `ContinuousMap.measurableSpace`, `HolderOnWith`, `HolderWith`.
- `MeasureTheory.Filtration`, `StronglyAdapted`, `IsStoppingTime`, `ProbabilityTheory.Indep`,
  `ProbabilityTheory.IndepFun`, `ProbabilityTheory.IdentDistrib`, `WithTop.untopA`.

### From TauCetiRoadmap.StableSupremumLadder

- §1.1 `reverseAt`, `map_reverseAt` (§§1.2, 1.3, 1.5, 1.8).
- §1.3 `ae_supZeroSet`: no jump starts from the running supremum (§1.3).
- §2.2 `IsSupMarkovLocalTime.lintegral_stop_mul_restart`: regeneration at `A_z`, which with §3.3
  makes `(A, J)` a bivariate subordinator (§§1.3, 1.5, 1.6, 3.3).
- §2.3 `IsSupExcursionMeasure`, `IsSupMarkovLocalTime.existsUnique_isSupExcursionMeasure`: the
  Poisson measure of the excursions below the supremum with their final jumps (§§1.3, 4.1); `freezeTime`
  (§3.3).
- §3.1 `ladderExponent`, `κ(q, λ) = (q − λ^α)/(q^{1/α} − λ)`, and `αλ^{α−1}` on the diagonal
  `q^{1/α} = λ`.
- §3.2 `supApprox`, `IsSupLocalTime`, `IsGoodSequence`, `exists_isSupLocalTime`,
  `IsSupLocalTime.exists_measurable_stop` (the hypotheses of §§1.2–1.6, 2.2; prefix functionals in
  §§1.2, 1.8); `IsSupLocalTime.ae_eq` and `IsSupLocalTime.isSupMarkovLocalTime`, the bridge to the
  Markov items (Conventions).
- §3.3 `IsSupLocalTime.ladder`: the ladder laws, `κ(q, 0) = q^{1−1/α}`, `κ(0, λ) = λ^{α−1}`, `J`
  with exponent `λ^{α−1}` (§§1.3, 1.5, 1.6, 1.8, 3.3).
- §4.1 `IsSupLocalTime.ae_lt_iff` (§1.3) and `IsSupExcursionMeasure.lintegral_terminalJump`, the
  terminal jump (1.3), which makes `J` the sum of its jumps (§§1.3, 4.1).
- §4.3 `lintegral_reverseAt_excursion`, the duality between `N` and the ladder process (§§1.5, 3.2,
  3.3, 4.1).

Normalizations used exactly as there: `L` normalized by its occupation approximation, so that the
ladder height has exponent `λ^{α−1}` and `N*(∫_0^σ 1_B(ω_s) ds) = Leb(B)` for Borel
`B ⊂ (−∞, 0)`; `N` normalized by the
local time `−I`, as in §4.3 there.

### From TauCetiRoadmap.SpectrallyPositiveLevyProcesses

- §1.1 no negative jumps (§1.2); §1.4 `IsStableSpectrallyPositive`, `coord`,
  `IsStableSpectrallyPositive.map_scale`, the Lévy measure (§2.1); §1.2 the criterion for unbounded variation (§2.1); §4.3 the drift `d`, zero under unbounded
  variation (§2.1);
  §2.1 `runningInf`,
  `firstPassageBelow`, `isStoppingTime_firstPassageBelow`; §2.2
  `IsSpectrallyPositive.lintegral_exp_firstPassageBelow` (and `T` a subordinator, §4.5); §2.3 the law
  of `X_{e_q} − I_{e_q}` (`IsSpectrallyPositive.lintegral_exp_runningInf_reflected`, Checks of §1.5);
  §2.4 `IsSpectrallyPositive.regular` (`T_0 = 0`, §§2.1, 3.6, 4.3).
- §3.2 `restart`, `IsSpectrallyPositive.reflected_strongMarkov` (the binder pattern of §1.4); §4.1
  `lifetime`; §4.2 `IsExcursionMeasure`, `excursionStart`, `excursionAt`, `excursionPointMeasure`,
  `IsSpectrallyPositive.ae_excursionAt`, `IsExcursionMeasure.ae_inf_pos`,
  `IsExcursionMeasure.lintegral_excursionPointMeasure`; §4.3
  `IsExcursionMeasure.lintegral_one_sub_exp_lifetime`, `IsExcursionMeasure.ae_apply_zero`
  (excursions start at `0`, §§2.1, 2.2); §4.4 `killedFrom`,
  `IsExcursionMeasure.lintegral_stop_mul_shift`.
- §5.1 `scale`, `IsExcursionMeasure.map_scale`, `IsExcursionMeasure.measure_lt_lifetime`; §5.2
  `lifetimeDensity`, `IsLifetimeDisintegration` (fields `map_scale`, `ae_lifetime`, `measure_eq`),
  `IsExcursionMeasure.existsUnique_isLifetimeDisintegration`, `IsNormalizedExcursionLaw`; §5.3
  `firstPassageDensity`, `IsNormalizedExcursionLaw.lintegral_stop`; §5.4
  `IsNormalizedExcursionLaw.ae_shape`.

Normalizations used exactly as there: local time `−I`; `N(1 − e^{−qζ}) = q^{1/α}`;
`N(ζ > t) = t^{−1/α}/Γ(1 − 1/α)`; `X = √2 B` at `α = 2`. Its statements take `α ∈ (1, 2]`; this
roadmap's take `α ∈ (1, 2)` and apply them there.

### From TauCetiRoadmap.LevyProcesses

- §5.1 `IsLevyProcessInLaw.strongMarkov` (at the stopping times of §§1.4, 1.6, 3.1, 3.5 and 3.6).

### From TauCetiRoadmap.SkorokhodSpace

- §1.1 `Cadlag`; §1.4 `Cadlag.measurableSpace_eq_iSup_comap_eval`; §1.5 `Cadlag.stop`; §3.1
  `Cadlag.runningSup`.

### From TauCetiRoadmap.SpatialPointProcessFoundations

- §5.1 `IsPoissonRandomMeasure` (the construction of `M_a`, §1.5); §5.2 the Laplace functional of a
  Poisson random measure (§§1.5, 2.1, 3.6, 4.1); §5.3 `IsPoissonRandomMeasure.lintegral_mecke`, the Mecke
  equation (§4.2).

### From TauCetiRoadmap.StochasticCalculus

- §1.1 the Kolmogorov–Chentsov theorem with Hölder exponents `(q − d)/p` (§1.6, §1.8).

## Prior work

This section is provenance only; the items above are specified independently of it. The author's
Lean library random-trees-lean (GitHub `igor-kortchemski/random-trees-lean`, tag `v1.0.1`,
Apache-2.0) proves versions of several targets for the stable process on its own carriers (paths
in `BGW.Skorokhod.DLoc`, exploration as a `Measure ℝ≥0`, a parameter `θ` for `α`), all in namespace `BGW.StableTrees`:

- §1.3: `exploration`, `exploration_univ` (`HeightProcessBasic.lean`); §§1.6, 1.8:
  `measure_height_increment_gt_le_exp`, `exists_height_continuous_modification`,
  `ae_heightLoc_locallyHolder` (`HeightContinuity{Tail,Kolmogorov,Holder}.lean`).
- §2.1: `heightApprox_tendstoInMeasure_excursionHeight_dilate` (`ExcursionHeightIdentification.lean`),
  the identification by dilation; `exists_heightApprox_tendstoInMeasure_excursion` and
  `exists_lintegral_heightApprox_sub_shift_le` (`HeightBridges{ExcursionLimit,NearStartBound}.lean`).

It has no level local times of the height process, Ray–Knight theorem, dual exploration or
ancestral-line law; `heightApprox` and `exploration` occur there on other path types. Its
supremum-local-time modules are prior work for StableSupremumLadder.

## References

- [DLG] T. Duquesne and J.-F. Le Gall, *Random trees, Lévy processes and spatial branching
  processes*, Astérisque 281, Société Mathématique de France, Paris, 2002; revised version from
  J.-F. Le Gall's page, https://www.imo.universite-paris-saclay.fr/~jean-francois.le-gall/Mono-revised.pdf.
  Cited: Chapter 1, pp. 24–44, with the statements and equations (1.7)–(1.34) named in the items;
  §3.1, pp. 71–80, with (3.1), (3.2), (3.5), (3.8), (3.10), Lemma 3.1.1, Propositions 3.1.2–3.1.3,
  Theorem 3.1.4, Lemma 3.1.5 and Corollary 3.1.6.
- [DLG05] T. Duquesne and J.-F. Le Gall, *Probabilistic and fractal aspects of Lévy trees*, Probab.
  Theory Related Fields 131 (2005), 553–603; https://arxiv.org/abs/math/0501079v1. Cited: §3.1,
  pp. 12–13, (11) and the zero-set display on p. 13; §3.2, pp. 13–14, (12)–(13); §3.3, pp. 16–18,
  the laws `Q_μ`, Lemma 3.4 with (17)–(18), Corollary 3.5 and the remark after it.
- [LGLJ] J.-F. Le Gall and Y. Le Jan, *Branching processes in Lévy processes: the exploration
  process*, Ann. Probab. 26 (1998), no. 1, 213–252; https://doi.org/10.1214/aop/1022855417. Cited:
  §4.3, (4.5) and Theorem 4.2, p. 236; Propositions 4.3–4.4, pp. 238–240; Theorem 4.7, p. 243.
- [K] I. Kortchemski, *A simple proof of Duquesne's theorem on contour processes of conditioned
  Galton–Watson trees*, in Séminaire de Probabilités XLV, Lecture Notes in Math. 2078, Springer,
  2013, 537–558; https://arxiv.org/abs/1109.4138v3. Cited: §2.1, p. 547 (arXiv p. 8), for the
  height process; §2.2, after Proposition 5, p. 548 (arXiv p. 9), for the bound on `q_s`.
- [D03] T. Duquesne, *A limit theorem for the contour process of conditioned Galton–Watson trees*,
  Ann. Probab. 31 (2003), no. 2, 996–1027; https://doi.org/10.1214/aop/1048516543. Cited:
  Remark 3.1 and the scaling of the height, p. 1003; §3.2, p. 1004; (7)–(8), p. 1005.
