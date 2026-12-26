# Roadmap: Little's law and sample-path queueing theory

**Summary.** The main result is the sample-path Little theorem: for nonnegative ordered arrival times tending to infinity and finite departure times no earlier than arrival, convergence of the arrival rate and the arrival-cohort mean complete sojourn to finite limits λ and W implies convergence of the time-average population to λW. The unfinished-sojourn correction divided by the horizon is proved to vanish. The theorem allows zero arrival rate, simultaneous arrivals and departures out of arrival order; it assumes neither stationarity nor independence.

The roadmap builds the queueing library around this theorem: locally finite customer traces, exact finite-horizon customer-time conservation, measurable single-server FIFO queues, and their physical ordering, comparison, uniqueness and integrability properties. Applying Little's law to the waiting area gives mean queue length; separating waiting from service gives the busy-time fraction and a necessary load bound for finite mean waiting. A further sample-path consequence identifies departure throughput with arrival rate and proves that the terminal population grows sublinearly. Every limit theorem carries its required average limits explicitly.

LindleyRecursionAndQueueRuinDuality supplies the deterministic waiting-time recursion for the FIFO construction. Tau Ceti's renewal library supplies partial-sum arrivals and their counts. Mathlib supplies measure theory, integration and limits. M/M/1 is a downstream application of this physical queue library: exponential inputs specialize the construction, and a separately supplied waiting-time limit gives sojourn laws. Those distributional limits are distinct from the average-limit hypotheses of Little's law. The main trace theorem and its proof do not require Markov-chain theory or the M/M/1 application.

Layers 0–3 build input comparison, customer traces, the random FIFO queue and its continuous-time observables. Layer 4 proves exact conservation and the main Little theorem. Layer 5 derives waiting-area Little's law, utilization, the necessary load bound and throughput conservation. Layer 6 develops the exponential-input and M/M/1 sojourn applications, consuming the waiting-law results owned by LindleyRecursionAndQueueRuinDuality.

## Conventions

- Customers have indices n ∈ ℕ, including zero. Observation time and all derived times are real. On a measurable space Ω with probability P, the canonical interarrival gaps take values in ℝ≥0, and service durations are measurable real variables nonnegative almost surely. An adapter accepts measurable real gaps nonnegative almost surely, using their positive parts and proving equality with the original coordinates on one probability-one event.
- The gap uₙ is between customers n and n + 1. Customer zero arrives at a₀ = 0, and aₙ = ∑ᵢ<n uᵢ, written unambiguously in Lean as `∑ i ∈ Finset.range n, (u i : ℝ)`. Simultaneous arrivals are served in index order. Zero services are allowed.
- The queue starts empty: w₀ = 0. Define service start bₙ = aₙ + wₙ, departure dₙ = bₙ + sₙ, and complete sojourn vₙ = dₙ − aₙ = wₙ + sₙ. The shared standalone recursion accepts any real initial value.
- Presence is aₙ ≤ t < dₙ; population includes service. Service occupies [bₙ, dₙ). Counts include arrivals and departures at the horizon, giving N(t) = A(t) − D(t), including simultaneous events and zero durations.
- Nonexplosion means aₙ → +∞; positivity of each gap alone does not imply it. Departures are finite real numbers. A general trace need not have FIFO departures or start its first arrival at zero.
- For every real T, A(T) counts arrivals aₙ ≤ T, D(T) counts departures dₙ ≤ T, and N(T) counts customers present. These vanish at negative times on physical paths. Define S(T) as the sum of complete sojourns over arrivals by T, and R(T) as the sum over that cohort of max(dₙ − T, 0).
- Define λ_T = A(T)/T, W_T = S(T)/A(T), and L_T = (∫_[0,T) N(t) dt)/T. Real division is totalized at zero; an empty cohort has mean zero. Limits concern T → +∞. All limit constants are finite real numbers.
- The common regular event combines every physical inequality and nonexplosion. Physical interpretations and trace bridges apply on this event. The totalized natural renewal count is zero on explosive paths, so the queue's arrival count below equals one at nonnegative times there; this exceptional value has no counting interpretation. Other real sums retain Lean's totalized `tsum` values there.
- In Layer 6, M/M/1 means mutually independent exponential gaps of rate λ > 0 and exponential services of rate μ > 0. The initially empty construction starts with a₀ = 0: this is a distinguished customer at time zero, followed by exponential gaps, rather than an assertion that all arrivals including customer zero form an ordinary Poisson process on [0,∞). The condition λ < μ is imposed only for the limiting sojourn law.
- Results use input sequences, traces, general measure theory and probability. They require no Markov property, transition kernels, generators or transition semigroups.

## Layer 0: Queue-input comparison for the shared recursion

### 0.1 Shared waiting times and joint comparison

Use §1.1 of LindleyRecursionAndQueueRuinDuality: `lindley c ξ 0 = c` and `lindley c ξ (n + 1) = max (lindley c ξ n + ξ n) 0`. The two-sequence notation `lindley u s c n` in `Suggested.lean` is this recursion at ξₙ = sₙ − uₙ; there is one library recursion. Its evaluation, nonnegativity and monotonicity in the initial value are supplied there. Weiss, §1.1, equation (1.2), p. 5, gives the queueing recurrence; his gap Tₙ₊₁ is uₙ here after reindexing customers from zero.

Prove `lindley_mono_input`: for arbitrary real sequences, vₙ ≤ uₙ, sₙ ≤ rₙ and c ≤ e imply wₙ(u,s,c) ≤ wₙ(v,r,e). Give extensionality and dependence of wₙ only on the first n gaps and services. No nonnegativity is needed for comparison.

*Needs:* LindleyRecursionAndQueueRuinDuality §1.1; induction on the shared recursion, real order and finite-prefix extensionality.

### 0.2 Domination and empty waiting

For initial value zero and nonnegative gaps and services, prove 0 ≤ wₙ ≤ ∑ᵢ<n sᵢ. If sₙ ≤ uₙ for all n, prove wₙ = 0. These give domination by finitely many service durations without moments of the gaps.

*Needs:* LindleyRecursionAndQueueRuinDuality §1.1; the shared deterministic recursion, induction, real order and finite sums. No probabilistic portion of its supplier is required.

## Layer 1: Locally finite customer traces

### 1.1 Trace and arrival count

Define `CustomerPath` with arrivals aₙ ≥ 0, monotone in n, tending to +∞, and departures dₙ ≥ aₙ. Define `CustomerPath.count` as the first index with arrival strictly after T. Prove `CustomerPath.count_spec`: n < A(T) ↔ aₙ ≤ T for every real T. Prove count uniqueness, monotonicity, divergence A(T) → +∞ and trace extensionality. This trace supports an arbitrary first arrival, unlike the partial-sum queue construction.

*Needs:* ordered nonnegative real sequences, nonexplosion, `Nat.find`, monotone sequences and `Filter.Tendsto`.

### 1.2 Presence, departures and customer sums

Define `CustomerPath.presence` as the indicator of [aₙ,dₙ), and `CustomerPath.population` as its sum. Prove finite support at every time and reduction to the finite arrival cohort up to any larger horizon. Define the departure count by counting dₙ ≤ T inside that cohort, and prove D(T) ≤ A(T) and N(T) = A(T) − D(T) without FIFO.

Define `CustomerPath.totalSojourn`, `CustomerPath.residual`, `CustomerPath.arrivalRate`, `CustomerPath.meanSojourn` and `CustomerPath.meanPopulation` by the conventions. Supply nonnegativity for nonnegative horizons, zero values for empty cohorts, and extensionality. Establish measurability of the time functions, integrability of population on bounded nonnegative intervals, and the integral of each presence indicator as its interval-intersection length.

*Needs:* §1.1, Mathlib finite sums, `Nat.find`, monotone sequences, `Filter.Tendsto`, indicators and Lebesgue Bochner set integrals. Layer 0 is not needed. This is a definition-level trace target; no external source is required.

## Layer 2: Random single-server FIFO queues

### 2.1 Inputs and library arrivals

Define `QueueInput` on Ω with explicit probability P, measurable gaps uₙ : Ω → ℝ≥0 and measurable services sₙ : Ω → ℝ nonnegative almost surely. Define `QueueInput.arrivalTime` as the real coercion of `TauCeti.Probability.arrival`. Use its evaluation, monotonicity and measurability lemmas. Independence and identical distributions are not assumptions.

Give the real-gap adapter from the conventions: replace each raw real gap by `Real.toNNReal`, prove measurability, and prove agreement of all finite-customer coordinates on a common event where every raw gap is nonnegative. Prove invariance under almost-sure equality of raw inputs; thus the canonical representation also handles inputs with nonnegativity only almost surely.

*Needs:* Layer 0, Tau Ceti's renewal arrival API, measurable real arithmetic and `Real.toNNReal`. This is an adapter target built from the definitions and the cited library API; no additional external source is required.

### 2.2 FIFO construction and physical order

Define `QueueInput.waitingTime` using §0.1 at initial zero, then `QueueInput.serviceStart`, `QueueInput.departureTime` and `QueueInput.sojournTime`. Prove coordinate measurability, uniqueness from the empty initial condition and FIFO work-conserving recurrence, extensionality and almost-sure invariance under equality of inputs. Lift the joint input comparison to coupled queues.

On one probability-one event, prove aₙ ≤ bₙ ≤ dₙ ≤ bₙ₊₁, monotonicity of starts and departures, and disjointness of distinct service intervals. The formulas bₙ₊₁ = max(aₙ₊₁,dₙ) and dₙ₊₁ = max(aₙ₊₁,dₙ) + sₙ₊₁ identify the construction with work conservation (Weiss, Example 1.1, p. 6). `serviceStart_succ` is an algebraic sanity check; `physical_order_ae` states the physical theorem.

*Needs:* Layer 0, §2.1, measurable arithmetic and maxima, `ae_all_iff`, FIFO induction and almost-sure equality of input coordinates. The FIFO formulas are definition-level targets; Weiss, Example 1.1, p. 6, is the cited mathematical model.

### 2.3 Integrability and waiting-time laws

If every service duration is integrable, prove `integrable_waitingTime` and integrability of each fixed-customer sojourn from §0.2. No gap moment is required. Define the waiting-time law by `Measure.map`; its probability-measure instance is Mathlib's, which holds for every image of a probability measure.

*Needs:* Layers 0 and 2.2, the library arrival API, measurable arithmetic and maxima, `ae_all_iff`, integrable finite-sum domination and pushforward measures. Nonexplosion is not needed for this layer; the integrability statements are proved from the definitions and §0.2.

## Layer 3: Continuous-time observables and the trace bridge

### 3.1 Library arrival count and regular traces

Define `QueueInput.NonExplosive` as almost-sure divergence of arrivals. For T ≥ 0 define `QueueInput.arrivalCount T` by the real cast of `TauCeti.Probability.renewalCountNat u T.toNNReal + 1`; for T < 0 set it to zero. The extra one counts customer zero. On nonexplosive paths prove n < A(T) ↔ aₙ ≤ T using `le_renewalCountNat_iff`. Reuse the library count measurability theorem.

Prove `customerPath_exists_ae`: on a single probability-one regular event, the queue coordinates form a Layer 1 trace. Identify its arrival count with the library-backed queue count simultaneously for all real times. Do not construct a second partial-sum arrival/count API.

*Needs:* §1.1, §§2.1–2.2, Tau Ceti's natural renewal counts and their count specification, and a single probability-one regular event.

### 3.2 Observables and measurable integration

Define `QueueInput.cohortSum` by real countable sums of marks restricted to aₙ ≤ T. Define departure counts, `QueueInput.population`, `QueueInput.totalSojourn` and `QueueInput.residual` from coordinates. On every regular path prove finite-sum reduction, equality with the Layer 1 quantities, and N(T) = A(T) − D(T) for all times. In particular, the cohort sum of ones agrees with the arrival count on that event.

Define `QueueInput.arrivalRate`, `QueueInput.meanSojourn` and `QueueInput.meanPopulation`. Prove fixed-time sample measurability of all observables, `jointly_measurable_population`, and measurability of the finite-horizon averages. Prove pathwise integrability on bounded horizons. This does not assert integrability over Ω.

*Needs:* §3.1, Layers 1–2, measurable countable sums, product measurable spaces, parameterized Bochner integrals and countable intersections of probability-one events. These are definition-level observable and measurability targets; no external source is required.

## Layer 4: Customer-time conservation and the main Little theorem

### 4.1 Exact finite-horizon conservation

For every Layer 1 trace and T ≥ 0, prove `area_eq_totalSojourn_sub_residual`:

`∫_[0,T) N(t) dt = ∑_{n < A(T)} (min(dₙ,T) − aₙ) = S(T) − R(T)`.

Reduce to the finite arrival cohort and integrate indicators. Then prove `little_law_finite`: L_T = λ_T W_T − R(T)/T, including T = 0 and empty cohorts with the stated totalization. The interval-intersection formula is Sigman, equations (8)–(10), p. 2; the residual rearrangement follows by min(d,T) − a = d − a − max(d − T,0).

*Needs:* §§1.1–1.2, finite-support reduction, interval indicators and Lebesgue integration. No supplier recursion or §3.2 FIFO construction is needed; this is the deterministic trace/conservation target described by Sigman, equations (8)–(10).

### 4.2 Deriving the residual limit

For finite λ,W, assume only λ_T → λ and W_T → W. Prove `residual_div_tendsto_zero`, with conclusion R(T)/T → 0. This follows from the stronger `residual_div_tendsto_zero_of_total`: for any finite c, convergence S(T)/T → c suffices. The residual limit is a conclusion of the theorem.

Build the nonnegative, monotone prefix sums Vₘ = ∑ₖ<m vₖ and cohort totals S(T) equal to `V` at index `A(T)`. Prove `sojourn_le_increment`: vₙ ≤ S(aₙ) − S(aₙ − 1). The unit-window difference contains the entire arrival batch at aₙ, even when departures are unordered. From S(T)/T → c, derive S(T − 1)/T → c and hence `sojourn_div_arrival_tendsto_zero`: vₙ/aₙ → 0. Arrival divergence makes aₙ positive eventually.

For each δ > 0, choose K so vₙ ≤ δ aₙ for n ≥ K. Every such customer arriving by T/(1+δ) departs by T. Prove `residual_le_cohort_difference` by integrating the presence indicators and bounding the finitely many early customers by V_K:

`0 ≤ R(T) ≤ S(T) − S(T/(1+δ)) + V_K`.

After division by T, the upper bound tends to c − c/(1+δ). Let δ decrease to zero. The two-average theorem follows from S(T)/T = λ_T W_T. This argument includes λ = 0 and W = 0 and requires no FIFO departure order.

Also prove `prefix_mean_tendsto`: when λ > 0, the arrival-cohort mean limit implies Vₘ/m → W, even with batches of simultaneous arrivals. At positive arrival times tending to infinity, compare A(aₙ − 1) ≤ n < A(aₙ). The arrival-rate limit makes both bounding counts divided by aₙ tend to λ; nonnegativity bounds Vₙ between the corresponding cohort totals. Thus Vₙ/aₙ → λW and n/aₙ → λ, giving Vₙ/n → W. Taking differences of consecutive prefix means gives vₙ/(n+1) → 0. No bound on batch sizes is assumed.

*Needs:* §4.1, nonnegative prefix sums, real limit arithmetic, squeeze arguments and the arrival-count/cohort bridge.

### 4.3 Sample-path and almost-sure Little theorems

**Main theorem.** Prove `CustomerPath.little_law`: the two finite limits λ_T → λ and W_T → W imply L_T → λW. The residual limit is supplied by §4.2. Include λ = 0 and W = 0. Sigman, Theorem 1.1, p. 2, gives the sample-path theorem with customer-indexed mean Vₘ/m; §4.2 supplies the additional bridge from horizon-indexed cohort means, including batch arrivals. The theorem is traditionally attributed to Stidham (1974).

Lift conservation and the two-limit theorem through Layer 3: `QueueInput.little_law_finite_ae` and `QueueInput.little_law_ae`. If the two average limits hold almost surely with finite constants λ,W, prove almost-sure convergence of both L_T and R(T)/T on a common event; the latter is `QueueInput.residual_div_tendsto_zero_ae`. The conclusion is pathwise and does not assert convergence of expectations. Identifying an already known population limit with λW is a uniqueness-of-limits sanity check.

*Needs:* §§4.1–4.2, nonnegative sums, the prefix/cohort bridge and squeeze argument, real limit arithmetic and Layer 3 for the random statements. No stationarity or renewal limit theorem is used.

## Layer 5: Queueing properties from Little's law

### 5.1 Waiting-area and service-area decomposition

Define `QueueInput.waitingPopulation` by the indicators of [aₙ,bₙ) and `QueueInput.busyPopulation` by the indicators of [bₙ,dₙ). On a common regular event, prove `population_eq_waiting_add_busy_ae` simultaneously for every real time:

N(t) = N_q(t) + B(t), with B(t) ∈ {0, 1}.

The bound on B uses the pairwise disjoint single-server service intervals of §2.2 and finite-support reduction from §3.2. Prove fixed-time and joint measurability and bounded-horizon integrability for both populations. Prove `waitingPath_exists_ae`: the arrivals aₙ and service starts bₙ form a Layer 1 trace on the same regular event, whose population is N_q and whose complete customer sojourns are the waiting times wₙ.

Define `QueueInput.meanWaiting` and `QueueInput.meanService` as arrival-cohort averages of wₙ and sₙ, using the same A(T) and zero-cohort convention as W_T. Define `QueueInput.meanWaitingPopulation` and `QueueInput.busyFraction` by time integration of N_q and B, divided by T. Prove `meanSojourn_eq_meanWaiting_add_meanService_ae` at every nonnegative horizon. Include zero durations and arrivals exactly at the horizon.

*Needs:* §§1.1–1.2, §2.2 and §§3.1–3.2; interval-indicator partition, finite sums, and measurable integration. The generic queue inputs remain dependent and nonstationary.

### 5.2 Waiting-area Little law, utilization and the necessary load bound

For finite constants λ,w,s, assume almost-sure convergence of the arrival rate to λ, the arrival-cohort mean waiting to w, and the arrival-cohort mean service to s. Assuming `QueueInput.NonExplosive`, prove `little_law_queue_and_utilization_ae`: almost surely, (1/T)∫₀ᵀ N_q(t) dt → λw, (1/T)∫₀ᵀ B(t) dt → λs, and (1/T)∫₀ᵀ N(t) dt → λ(w+s). Apply §4.3 to the waiting trace of §5.1 and to the full customer trace. Derive the utilization limit by subtracting the two population integrals. This is an application of the same Little theorem to different customer intervals, as described by Sigman following Theorem 1.1, p. 2; specify and prove the interval and cohort bridges here.

From 0 ≤ B(t) ≤ 1, prove `load_le_one_of_mean_limits`: λs ≤ 1 whenever these finite limits exist. Prove the contrapositive `meanWaiting_not_tendsto_of_overload`: if the arrival and service averages have finite limits with λs > 1, the mean waiting cannot converge almost surely to any finite constant. This is a necessary condition for finite mean waiting. It does not state that λs < 1 implies existence of the waiting or sojourn average; no stability theorem is assumed or asserted.

*Needs:* §5.1 and §4.3; linearity and monotonicity of finite-horizon integrals, limit arithmetic and order closure of limits. The waiting and service average limits are explicit hypotheses, not consequences of independence or of a waiting-time distributional limit; the random statements also need `QueueInput.NonExplosive`.

### 5.3 Departure throughput and sublinear terminal population

For a general `CustomerPath`, define `CustomerPath.departureRate` by D(T)/T. Under the same two hypotheses as the main theorem, prove `CustomerPath.departureRate_tendsto` and `CustomerPath.population_div_tendsto_zero`:

The conclusions are D(T)/T → λ and N(T)/T → 0.

Use §4.2 to obtain vₙ ≤ δaₙ outside a finite prefix of size K, for every δ > 0. Every such customer arriving by T/(1+δ) has departed by T. Thus

`A(T/(1+δ)) − K ≤ D(T) ≤ A(T)`.

Divide by T and let δ decrease to zero; use the zero-rate squeeze when λ = 0. Combine with N(T) = A(T) − D(T). The statement permits unordered departures and simultaneous arrivals. It gives a sublinear terminal count, not pointwise convergence of N(T) to its time-average limit. Lift both conclusions to the random FIFO queue as `QueueInput.departureRate_tendsto_ae` and `QueueInput.population_div_tendsto_zero_ae` on one regular event.

*Needs:* §§1.1–1.2, §4.2's individual-sojourn control and the two average limits of §4.3; §3.2's count and trace bridges for the random statements. No renewal limit theorem or Markov-chain theory is required; the random statements also need `QueueInput.NonExplosive`.

## Layer 6: M/M/1 applications of the physical queue library

### 6.1 Exponential inputs, nonexplosion and uniqueness in law

For λ,μ > 0, specialize `QueueInput` to mutually independent coordinates (Uₙ,Sₙ)ₙ∈ℕ with gap law Exp(λ) and service law Exp(μ). State mutual independence using `iIndepFun` on the disjoint union of gap and service indices; independence within each sequence alone is insufficient. For real exponential coordinates, use the real-gap adapter of §2.1 and prove almost-sure agreement with the nonnegative-gap representation.

Construct a canonical realization on the countable product of pairs with law `expMeasure λ × expMeasure μ`. Prove nonexplosion from the exponential gap mean and the strong law, and identify the resulting service starts, departures and population with Layers 2–3. Prove aₙ/n → 1/λ and A(T)/T → λ almost surely; obtain the inverse count limit from the count specification and arrival monotonicity, retaining the extra customer zero. No load inequality is required for these statements.

Use §2.2's pathwise uniqueness to prove that two physical FIFO solutions driven by the same inputs and empty initial condition have the same customer coordinates and population on their common regular event. Also prove uniqueness in law across probability spaces: any two realizations of the stated mutually independent exponential input laws give the same finite-dimensional distributions for customer coordinates and for the population observed at finitely many deterministic times. First identify the input-sequence laws with the canonical product law, then push them forward through the measurable construction. These are uniqueness statements about the physical queue; uniqueness of an invariant waiting-time measure belongs to LindleyRecursionAndQueueRuinDuality §3.3.

*Needs:* §§2.1–2.2 and §§3.1–3.2; Mathlib `Measure.infinitePi`, `iIndepFun_infinitePi`, `iIndepFun_iff_map_fun_eq_infinitePi_map`, the strong law, measurable maps into countable products and `Measure.map_map`; Tau Ceti's exponential mean and moment API and the library renewal count specification. Establish any missing input-to-observable measurability and inverse-count limit lemmas here. Nonexplosion is not a hypothesis here: it is proved first (`QueueInput.nonExplosive_mm1`) and then used for the other random conclusions.

### 6.2 Own-service independence and finite-customer sojourn laws

Prove that Wₙ depends measurably only on the gaps and services with indices strictly below n. Under mutual independence of all input coordinates, deduce independence of Wₙ and Sₙ, and identify the law of Vₙ = Wₙ + Sₙ as the image of the product of their laws under addition. This independence statement applies to all mutually independent inputs; exponential gaps are not needed for it.

For exponential services of rate μ, derive the finite-customer tail formula, with probabilities viewed as real numbers:

Pr(Vₙ > t) = e^(−μt) + ∫₀ᵗ μe^(−μs) Pr(Wₙ > t−s) ds, for t ≥ 0.

Prove the formula by integrating the event Wₙ + Sₙ > t against the independent product law, splitting service durations at t, and using nonnegativity of Wₙ. This gives an exact transient sojourn API without assuming an equilibrium initial wait. As a check, customer zero has W₀ = 0 and V₀ = S₀ ∼ Exp(μ).

*Needs:* §0.1's finite-input dependence, §2.2's measurable waiting times, Mathlib independence of functions of disjoint coordinate families, product pushforwards and Tonelli integration, and the exponential density and tail API. Prove the finite-prefix measurable factorization and the product integration identity in this section.

### 6.3 Limiting tagged-customer sojourn law

Assume 0 < λ < μ and write ρ = λ/μ. Consume the kernel-free waiting-time limit stated in LindleyRecursionAndQueueRuinDuality, Layer 4 Examples: for every u ≥ 0, Pr(Wₙ > u) → ρe^(−(μ−λ)u). Its suppliers are that roadmap's §2.3 and RuinTheory §4.2. The waiting-time limit and its mixture law are not new targets here.

Apply dominated convergence to §6.2 on each finite interval [0,t], using 0 ≤ Pr(Wₙ > t−s) ≤ 1, and evaluate the resulting exponential integral using ρμ = λ. Prove, for every t ≥ 0,

Pr(Vₙ > t) → e^(−(μ−λ)t).

Express this also as convergence in distribution to `expMeasure (μ − λ)`, proving the bridge from distribution functions at every real threshold. For negative thresholds, nonnegativity gives probability one for the strict tail. The source formula is Adan–Resing §4.4, equation (4.13), p. 34; the proof here proceeds from independent wait-plus-service sums and the supplied waiting limit.

**Checks.** At λ = 1 and μ = 2, the limiting sojourn tail at t = 1 is e⁻¹; the waiting tail at the same threshold is ½e⁻¹ and the own-service mean is ½. The customer-zero sojourn still has tail e⁻²ᵗ, so the limiting law is not asserted at every finite customer index. The means of transient sojourns and the almost-sure customer averages are not inferred from convergence in distribution. This is a customer-indexed distributional limit; no stationary queue or stationary law is constructed.

*Needs:* §§6.1–6.2; LindleyRecursionAndQueueRuinDuality §2.3; RuinTheory §4.2; dominated convergence on finite intervals, integration of real exponentials, the exponential-law mean, and Mathlib convergence in distribution. Establish the input-law and distribution-function bridges and any absent convolution integral helper here. No transition kernel or invariant-measure theorem is used by the proof route.

## Worked examples

1. **D/D/1.** For uₙ = 1 and sₙ = c ≥ 0, prove aₙ = n, nonexplosion, wₙ = 0 when c ≤ 1, and wₙ = n(c − 1) when c ≥ 1. For c ≤ 1, prove that the mean waiting tends to zero, the busy-time fraction and mean population tend to c, and departure throughput tends to 1. For c > 1, use the load bound to rule out a finite limiting mean waiting; the explicit waiting times also grow linearly.
2. **Boundary correction.** For a₀ = 0, d₀ = 2 and aₙ = dₙ = n + 2 for n ≥ 1, prove at T = 1 that A(T) = 1, S(T) = 2, R(T) = 1 and the population integral is 1. This tests the residual term.
3. **Zero service.** For uₙ = 1 and sₙ = 0, prove dₙ = aₙ, N identically zero and A(T) = D(T), including arrival times. This tests half-open presence.
4. **Simultaneous arrivals.** For u₀ = 0, uₙ = 1 for n ≥ 1, s₀ = 2 and sₙ = 0 for n ≥ 1, prove a₀ = a₁ = 0, w₁ = 2 and A(0) = 2. Also prove N(0) = 2, N_q(0) = 1 and B(0) = 1. This tests index order, the library count's extra one and the waiting/service partition.
5. **Zero rate.** For the trace aₙ = (n+1)² and dₙ = aₙ + 1, prove λ_T → 0, W_T → 1 and L_T → 0. This checks that positive arrival rate is not a hidden hypothesis of §4.3.
6. **Identical increments, different calendar-time populations.** Compare constant inputs (uₙ,sₙ) = (1,1/2) and (2,3/2). Both give ξₙ = −1/2 and wₙ = 0 for every customer. The first has limiting (λ,W,L) = (1,1/2,1/2), while the second has (1/2,3/2,3/4). Prove these limits from the explicit service intervals. The increment sequence and waiting times alone therefore do not determine the observables of Layers 1–4.

## Scope and ownership

This roadmap owns input comparison and domination beyond the shared Lindley API, the general initially empty FIFO queue, arbitrary locally finite customer traces, the queue-to-trace bridge, customer-time conservation, the two-limit Little theorem with its residual and cohort/prefix lemmas, the waiting/service decomposition, waiting-area Little law, utilization and necessary load bound, throughput conservation, and the exponential-input applications with physical uniqueness in law and sojourn laws.

LindleyRecursionAndQueueRuinDuality §1.1 owns the real-sequence recursion, nonnegativity and initial-value monotonicity. Its waiting-time distribution theory is reused through the explicit Layer 6 supplier contract; its invariant-measure uniqueness and Markov kernels remain owned there. The queue's two-sequence spelling is an adapter at ξ = s − u, not a separate recursion. Tau Ceti's renewal library owns partial-sum arrivals and renewal counts without independence assumptions; only the general trace count with arbitrary first arrival is constructed here. [MarkovChainsAndRenewal](../MarkovChainsAndRenewal/README.md) owns the probabilistic renewal limit theorems.

Stationary calendar-time queue constructions, geometric stationary queue-length laws, PASTA, regenerative and ergodic limit theorems, GI/GI/1 stationary waiting laws, M/G/1 and Pollaczek–Khinchine formulas, multiple servers, queueing networks, abandonment and infinite durations are outside scope. Layer 6's distributional limits do not establish the complete-sojourn average hypothesis of Layer 4; deriving that almost-sure average for M/M/1 is outside scope. The M/M/1 waiting law is supplied by LindleyRecursionAndQueueRuinDuality, while the sojourn and physical-realization results are targets here. [ContinuousTimeMarkovChains](../ContinuousTimeMarkovChains/README.md) owns continuous-time generators; none is required here.

### Scope and ownership relative to LindleyRecursionAndQueueRuinDuality

The contribution is a complementary formalization of classical queueing mathematics. Lindley's recursion and Little's law are established results; no claim of a new mathematical theorem or of the first formalization is made. The following division identifies the additional library material specified here relative to LindleyRecursionAndQueueRuinDuality.

| Object or result | LindleyRecursionAndQueueRuinDuality | QueueingTheory |
| --- | --- | --- |
| Deterministic waiting recursion | §1.1 owns the recursion, nonnegativity and initial-value monotonicity; §§1.2–1.3 give the maximum identity and discrete reflection characterization. | §0.1 specializes the shared recursion to ξ = s − u; §§0.1–0.2 add joint input comparison and service-sum domination. |
| Random waiting times | §2.1 identifies their laws with walk maxima under exchangeability; §§2.2–2.3 prove queue–ruin duality and forgetting of the initial wait. | §§2.1–2.3 construct measurable FIFO service starts and departures for arbitrary dependent, non-identically distributed inputs, prove service-interval disjointness and uniqueness, and obtain integrability from service moments alone. |
| Continuous-time population | The targets concern the customer-indexed recursion, its laws and its transition kernel. | Layers 1 and 3 construct locally finite traces, half-open presence, departure counts, jointly measurable population and a simultaneous queue-to-trace identification. |
| M/M/1 specialization | §4.1 owns the invariant waiting law; Layer 4 Examples give the waiting-tail limit from §2.3 and RuinTheory §4.2. | Layer 6 constructs exponential-input physical queues, proves uniqueness in law of their observables, and derives transient and limiting sojourn laws using own-service independence. |
| Queueing properties from Little's law | The targets describe the waiting recursion and its laws. | Layer 5 applies the trace theorem to waiting areas, derives utilization and a necessary load bound, and proves departure throughput and sublinear terminal population. |
| Long-run conclusions | §§3.3–3.4 characterize invariant waiting-time laws by the sign of the i.i.d. increment mean; §4.1 computes the M/M/1 waiting law. | Layer 4 proves exact customer-time conservation and the two-limit Little theorem, deriving the residual limit, with zero rate, batch arrivals and unordered departures included. |

Absence of Markov assumptions alone does not distinguish the roadmaps: LindleyRecursionAndQueueRuinDuality also has deterministic and exchangeable results. The central mathematical content is the customer-time conservation and Little theorem API, together with its waiting-area, utilization and throughput consequences for physical queues. The M/M/1 sojourn application also adds each customer's independent service time to the supplied waiting time. Worked example 6 shows calendar-time information that the increment sequence discards. The customer-trace parts of Layers 1 and 4 are independent of the shared recursion; Layers 2–3 connect the FIFO construction to that general trace theory. Layers 0–5 consume only LindleyRecursionAndQueueRuinDuality §1.1. Layer 6 additionally consumes that roadmap's kernel-free waiting-tail limit (its Layer 4 Examples, through its §2.3 and RuinTheory §4.2). Physical uniqueness in §6.1 concerns the queue determined by its driving input law; LindleyRecursionAndQueueRuinDuality's uniqueness in §3.3 concerns invariant measures of the waiting recursion. These are separate mathematical statements.

### Suggested interface correspondence and dependency

`README.md` is the specification. [`Suggested.lean`](Suggested.lean) gives concrete definitions and headline signatures for every numbered section below. The table is a section-by-section correspondence, not a replacement for the basic APIs and worked examples required by the prose. Layer 4 is the main theorem; Layer 5 contains its general queueing consequences. The Layer 6 M/M/1 distribution results are separate application targets, not conclusions inferred from Little's law.

**Required supplier:** LindleyRecursionAndQueueRuinDuality §1.1. Sections 0, 2 and 3 consume its recursion through the two-input adapter. Section 6.3 consumes its §2.3 and RuinTheory §4.2 through the waiting-tail bridge. Since roadmap files do not import one another, `SharedLindley.lindley` is a concrete local mirror of the supplier equation used to elaborate the interfaces; it is not a second recursion. The waiting-tail bridge and the interfaces with `sorry` bodies are clearly marked in `Suggested.lean`. The customer-trace conservation and limit interfaces are independent of the supplier. A successful build of admitted signatures validates their types, not their proofs.

| README section | Headline interfaces in `Suggested.lean` |
| --- | --- |
| §0.1 Shared waiting times and joint comparison | `lindley`, `lindley_mono_input`, `lindley_congr_prefix` |
| §0.2 Domination and empty waiting | `lindley_le_sum_service`, `lindley_eq_zero` |
| §1.1 Trace and arrival count | `CustomerPath`, `CustomerPath.count`, `CustomerPath.count_spec`, `CustomerPath.count_tendsto` |
| §1.2 Presence, departures and customer sums | `CustomerPath.presence`, `CustomerPath.population`, `CustomerPath.departureCount`, `CustomerPath.population_eq_count_sub_departureCount`, `CustomerPath.integrableOn_population` |
| §2.1 Inputs and library arrivals | `QueueInput`, `QueueInput.ofRealGaps`, `QueueInput.ofRealGaps_interarrival_ae`, `QueueInput.arrivalTime` |
| §2.2 FIFO construction and physical order | `QueueInput.waitingTime`, `QueueInput.serviceStart`, `QueueInput.departureTime`, `QueueInput.sojournTime`, `QueueInput.waitingTime_unique`, `QueueInput.physical_order_ae`, `QueueInput.service_intervals_disjoint_ae`, `QueueInput.coordinates_congr_ae` |
| §2.3 Integrability and waiting-time laws | `QueueInput.integrable_waitingTime`, `QueueInput.integrable_sojournTime`, `QueueInput.waitingTimeLaw`, `QueueInput.waitingTimeLaw_isProbabilityMeasure` |
| §3.1 Library arrival count and regular traces | `QueueInput.NonExplosive`, `QueueInput.arrivalCount`, `QueueInput.customerPath_exists_ae`, `QueueInput.arrivalCount_eq_trace` |
| §3.2 Observables and measurable integration | `QueueInput.cohortSum`, `QueueInput.departureCount`, `QueueInput.population`, `QueueInput.totalSojourn`, `QueueInput.residual`, `QueueInput.arrivalRate`, `QueueInput.meanSojourn`, `QueueInput.meanPopulation`, `QueueInput.jointly_measurable_population`, `QueueInput.measurable_observables`, `QueueInput.observables_eq_trace` |
| §4.1 Exact finite-horizon conservation | `CustomerPath.area_eq_totalSojourn_sub_residual`, `CustomerPath.little_law_finite` |
| §4.2 Deriving the residual limit | `CustomerPath.sojourn_le_increment`, `CustomerPath.sojourn_div_arrival_tendsto_zero`, `CustomerPath.residual_le_cohort_difference`, `CustomerPath.residual_div_tendsto_zero_of_total`, `CustomerPath.residual_div_tendsto_zero`, `CustomerPath.prefix_mean_tendsto` |
| §4.3 Sample-path and almost-sure Little theorems | `CustomerPath.little_law`, `QueueInput.little_law_finite_all_ae`, `QueueInput.little_law_ae`, `QueueInput.residual_div_tendsto_zero_ae` |
| §5.1 Waiting-area and service-area decomposition | `QueueInput.waitingPopulation`, `QueueInput.busyPopulation`, `QueueInput.meanWaiting`, `QueueInput.meanService`, `QueueInput.meanWaitingPopulation`, `QueueInput.busyFraction`, `QueueInput.waitingPath_exists_ae`, `QueueInput.population_eq_waiting_add_busy_ae`, `QueueInput.meanSojourn_eq_meanWaiting_add_meanService_ae` |
| §5.2 Waiting-area Little law, utilization and the necessary load bound | `QueueInput.little_law_queue_and_utilization_ae`, `QueueInput.busyFraction_bounds_ae`, `QueueInput.load_le_one_of_mean_limits`, `QueueInput.meanWaiting_not_tendsto_of_overload` |
| §5.3 Departure throughput and sublinear terminal population | `CustomerPath.departureRate`, `CustomerPath.departureRate_tendsto`, `CustomerPath.population_div_tendsto_zero`, `QueueInput.departureRate`, `QueueInput.departureRate_tendsto_ae`, `QueueInput.population_div_tendsto_zero_ae` |
| §6.1 Exponential inputs, nonexplosion and uniqueness in law | `QueueInput.IsMM1`, `MM1Sample`, `mm1Measure`, `canonicalMM1`, `canonicalMM1_isMM1`, `QueueInput.inputSequence_hasLaw_mm1`, `QueueInput.nonExplosive_mm1`, `QueueInput.arrivalTime_div_tendsto_mm1`, `QueueInput.arrivalRate_tendsto_mm1`, `QueueInput.customerCoordinates_map_eq_mm1`, `QueueInput.population_finiteDimensional_map_eq_mm1` |
| §6.2 Own-service independence and finite-customer sojourn laws | `QueueInput.IndependentInputs`, `QueueInput.waitingTime_finite_prefix`, `QueueInput.indepFun_waitingTime_service`, `QueueInput.sojournTime_map_eq_add`, `QueueInput.sojournTime_tail_eq_integral`, `QueueInput.sojournTime_zero_hasLaw_mm1` |
| §6.3 Limiting tagged-customer sojourn law | `QueueInput.waiting_tail_tendsto_mm1` (supplier bridge), `QueueInput.sojournTime_tail_tendsto_mm1`, `QueueInput.sojournTime_tendstoInDistribution_mm1` |

## Exact supplier contracts

### From LindleyRecursionAndQueueRuinDuality

§1.1 supplies `lindley c ξ`, its zero/successor evaluations, nonnegativity and monotonicity in c. Layers 0–5 consume only these deterministic results. The suggested two-sequence form is the same recursion at ξₙ = sₙ − uₙ; use the shared implementation and prove any missing adapter lemmas in Layer 0.

Layer 6 additionally consumes the M/M/1 waiting-tail limit in Layer 4 Examples: under mutually independent exponential services and gaps with 0 < λ < μ, the queue started empty satisfies P(Wₙ > u) → (λ/μ) exp(−(μ−λ)u) for u ≥ 0. This supplier follows from §2.3 (`tendsto_measure_lt_lindley_of_integral_neg`) and RuinTheory §4.2 (`ruinProb_eq_of_exponential_claims_and_waiting_times`), with increments ξₙ = Sₙ − Uₙ and mean 1/μ − 1/λ < 0. Use that kernel-free route and prove the input-law bridge in §6.1. Neither §3.3's invariant-measure uniqueness nor `invariant_lindleyKernel_mm1_iff` is a target here.

### From Tau Ceti

- `TauCeti.Probability.Renewal.Basic`: `TauCeti.Probability.arrival`, `arrival_zero`, `arrival_succ`, `monotone_arrival` and `measurable_arrival` supply the canonical queue arrivals. `renewalCount`, `measurable_renewalCount`, `natCast_le_renewalCount_iff` and `tendsto_arrival_atTop_iff` supply the extended count specification and finiteness/nonexplosion equivalence. These declarations need no independence or common-law assumption.
- `TauCeti.Probability.Renewal.Count`: `renewalCountNat`, `measurable_renewalCountNat`, `le_renewalCountNat_iff`, `renewalCountNat_eq_iff` and `natCast_renewalCountNat` supply natural counts and their identification on nonexplosive paths. Add one for customer zero at nonnegative times. The library exceptional-path convention is retained.

- `TauCeti.Probability.Distributions.Exponential.Basic`: `measure_Ioi_expMeasure`, `integral_id_expMeasure` and `integrable_pow_expMeasure` supply exponential tails, means and moments for Layer 6.

### From RuinTheory

[§4.2](../RuinTheory/README.md) supplies `TauCetiRoadmap.RuinTheory.ruinProb_eq_of_exponential_claims_and_waiting_times`. Layer 6 uses it through LindleyRecursionAndQueueRuinDuality's Layer 4 Examples, with premium rate c = 1, claim rate μ and exponential waiting-time rate λ. No duplicate ruin or waiting-tail theorem is specified here.

### From Mathlib

Use real arithmetic, finite sums, `Nat.find`, `Monotone`, `Filter.Tendsto`, `Filter.atTop`, limit arithmetic and squeeze lemmas. Use `MeasureTheory.Measure`, `IsProbabilityMeasure`, `Measurable`, `Integrable`, `Measure.map`, interval indicators, finite-sum integration, `ae_all_iff`, finite-sum domination and parameterized Lebesgue Bochner integration. `Real.toNNReal` supplies the real-gap adapter. Layer 6 also uses `ProbabilityTheory.expMeasure`, `iIndepFun`, `IndepFun`, countable product probability measures, the strong law, product integration, dominated convergence and convergence in distribution. Prove any needed helper not already available in the layer that consumes it; no work is assigned to Mathlib.

## References

- Ivo Adan and Jacques Resing, [*Queueing Systems*](https://iadan.win.tue.nl/queueing.pdf), version of 26 March 2015, §4.4, equation (4.13), p. 34: the M/M/1 sojourn tail; §4.3, equation (4.9), p. 32: its mean. Their derivation uses queue-length probabilities and PASTA. Layer 6 specifies a route through the supplied waiting-time law and independent exponential service instead. These are classical formulas; the distinct targets here are their connection to the physical queue and its sojourn observables.

- Gideon Weiss, [*Scheduling and Control of Queueing Networks*, excerpt](https://assets.cambridge.org/97811084/15323/excerpt/9781108415323_excerpt.pdf), §1.1, equations (1.1)–(1.2), p. 5, and Example 1.1, p. 6: population conservation and FIFO waiting/service recurrences. Only the deterministic identities are used, without the surrounding distributional assumptions.
- Karl Sigman, [*Notes on Little's Law*](https://www.columbia.edu/~ks20/stochastic-I/stochastic-I-LL.pdf) (2009), Theorem 1.1, p. 2, Lemma 1.1, p. 3, and equations (8)–(10), p. 2: sample-path Little theorem, individual-sojourn control and the interval-intersection identity. His mean is indexed by customer; §4.2 also treats convergence specified through arrival cohorts. The discussion after Theorem 1.1, p. 2, motivates applying the law to waiting and service areas; Layer 5 specifies the required queue-specific bridges and consequences.
- John D. C. Little, [*Little's Law as Viewed on Its 50th Anniversary*](https://doi.org/10.1287/opre.1110.0940), Operations Research **59** (2011), no. 3, 536–549, §3.1.1, p. 541: the two-limit sample-path result in customer-indexed form. Layer 4 supplies the bridge from that form to complete arrival cohorts, including simultaneous arrivals.
- S. Stidham, Jr., [*A last word on L = λW*](https://doi.org/10.1287/opre.22.2.417), Operations Research **22** (1974), 417–421. Historical attribution for the sample-path theorem; the explicit statement locator used here is Sigman's Theorem 1.1.
- D. V. Lindley, [*The theory of queues with a single server*](https://doi.org/10.1017/S0305004100027638), Proceedings of the Cambridge Philosophical Society **48** (1952), 277–289. Historical attribution for the recurrence; the explicit equation locator used here is Weiss (1.2).
