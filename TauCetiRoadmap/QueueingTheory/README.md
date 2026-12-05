# Roadmap: Queueing theory — single-server paths and Little's law

**Summary.** This roadmap builds the sample-path foundations of queueing theory: Lindley's waiting-time recursion, an initially empty work-conserving single-server FIFO queue, and customer-time conservation for locally finite arrival and departure traces. Inputs can be dependent and nonstationary. For a trace with nonnegative ordered arrival times tending to infinity and finite departure times no earlier than arrival, the integral of the number present up to a time horizon equals the complete sojourn time of the customers who arrived by that horizon, minus their unfinished time beyond it. Consequently, if the arrival rate and the average complete sojourn time converge to finite limits and the unfinished-time correction divided by the horizon tends to zero, the time-average population converges to their product. No convergence of the population average is assumed.

The entire development is independent of Markov-chain formalization. Its foundations are deterministic input sequences, customer traces, and measurable random variables on a given probability space. Mathlib's measure and integration library supplies integrals and limits; its probability library supplies probability measures and pushforward laws. The construction assumes neither independence nor stationarity of inputs. The related Markov-chain, renewal-process and continuous-time Markov-chain roadmaps are neighboring areas, not suppliers of prerequisites for this development.

Layer 0 develops deterministic waiting times. Layer 1 builds locally finite customer traces and counting. Layer 2 constructs random FIFO queues on a given probability space. Layer 3 connects their measurable continuous-time observables to traces. Layer 4 proves conservation and the sample-path and almost-sure forms of Little's law. The worked examples test empty service intervals, simultaneous arrivals, boundary corrections and overload.

## Conventions

- **Independence of Markov-chain theory.** Every layer, construction, proof and worked example must be developed without importing or requiring discrete-time or continuous-time Markov-chain formalizations, transition kernels, generator or transition-semigroup theory, or a Markov-property assumption. Prove queue identities directly from input sequences and customer traces. General measure theory, integration and probability are the foundations. This is a requirement on the proof dependencies of the whole roadmap, including the almost-sure results.
- Customers are indexed by $n\in\mathbb N$, including customer zero. Time, interarrival times, service times and waiting times take values in $\mathbb R$. A stochastic model uses an explicit measurable space $\Omega$ and an explicit probability measure $P$; no topology on $\Omega$ is required.
- In a FIFO queue, $u_n$ is the gap from arrival $n$ to arrival $n+1$, $s_n$ is customer $n$'s service duration, and $a_0=0$. Thus $a_n=\sum_{i<n}u_i$. The physical inputs are nonnegative, pointwise for deterministic models and almost surely for random inputs. Simultaneous arrivals are served in index order; zero service durations are allowed.
- The queue starts empty, so $w_0=0$. The standalone recursion also accepts an arbitrary initial waiting time. Define service start $b_n=a_n+w_n$, departure $d_n=b_n+s_n$, and complete sojourn $v_n=d_n-a_n=w_n+s_n$.
- Presence means $a_n\le t<d_n$. Population includes the customer in service. Service occupies $[b_n,d_n)$, so zero service creates an empty interval. Arrival and departure counts include events at the horizon. These endpoint conventions give population = arrivals − departures, including at simultaneous events.
- Nonexplosion means $a_n\to+\infty$. It is a hypothesis, not a consequence of merely positive gaps. Every specified departure is a finite real number; abandonment and infinite service durations are outside this model.
- For $T\ge0$, let $A(T)=\#\{n:a_n\le T\}$, $D(T)=\#\{n:d_n\le T\}$, and $N(t)=\sum_n\mathbf1_{[a_n,d_n)}(t)$. All these counts are finite on physical nonexplosive paths. A trace need not have departures in arrival order; FIFO is imposed only by the queue construction.
- Complete-sojourn averages use the cohort of arrivals by $T$, including customers still present at $T$. Write $S(T)=\sum_{a_n\le T}(d_n-a_n)$, $R(T)=\sum_{a_n\le T}(d_n-T)^+$, $\lambda_T=A(T)/T$, $W_T=S(T)/A(T)$, and $L_T=T^{-1}\int_{[0,T)}N(t)\,dt$. Here $x^+=\max(x,0)$. Set the empty-cohort mean to zero. Lean's real division also totalizes expressions at $T=0$; limiting results concern positive horizons.
- Nonnegativity and divergence assumptions for countably many coordinates must be combined into one common probability-one event before using pathwise results. Definitions on exceptional samples must be stated explicitly and must never be used to infer physical finiteness there.

## Layer 0: Deterministic waiting-time recursion

For arbitrary real sequences $u,s$ and initial value $c$, define $w_0=c$ and

$$
w_{n+1}=\max(0,w_n+s_n-u_n).
$$

Provide evaluation and uniqueness lemmas, nonnegativity when $c\ge0$, monotonicity in $c$ and in service durations, and antitonicity in interarrival gaps. State comparison jointly: if $v_n\le u_n$, $s_n\le r_n$ and $c\le e$, then $w_n(u,s,c)\le w_n(v,r,e)$ for every $n$. These comparisons do not need input nonnegativity.

For $c=0$ and nonnegative gaps and services, prove $0\le w_n\le\sum_{i<n}s_i$. If $s_n\le u_n$ for all $n$, prove $w_n=0$. Supply extensionality in the input sequences and dependence only on the first $n$ gaps and services for $w_n$.

*Needs:* induction on natural numbers, finite sums, real order and arithmetic from Mathlib.

## Layer 1: Locally finite customer traces

A customer trace consists of ordered nonnegative arrivals $a_n$, departures $d_n\ge a_n$, and divergence $a_n\to+\infty$. Construct the natural-valued arrival count as the first index whose arrival exceeds $T$ and prove

$$
n<A(T)\quad\Longleftrightarrow\quad a_n\le T\qquad(T\ge0).
$$

A representation carrying a count function must prove this specification and provide a constructor from ordered divergent arrivals; a count cannot be an unconstrained field. Establish uniqueness of the count, its monotonicity, finite support of presence, and the equality of population with the finite sum over the arrival cohort. Define departure counting by the same finite-support principle and prove $0\le D(T)\le A(T)$ and $N(T)=A(T)-D(T)$. This counting identity must not assume FIFO departures.

Provide trace extensionality, nonnegativity of all counts and cohort sums, measurability of the time functions, and integrability of population on every bounded nonnegative time interval. Each individual presence indicator integrates to the length of its interval intersected with the integration domain. Infinite arrival sequences can describe finite observable populations, but cannot describe a finite total number of customers; the latter is outside this representation.

*Needs:* Layer 0 is not required. Use Mathlib finite sums, `Nat.find`, convergence at `Filter.atTop`, interval indicators, Lebesgue measure and Bochner set integrals.

## Layer 2: Random single-server FIFO queues

On $(\Omega,P)$ take measurable real random variables $u_n,s_n$ with $u_n,s_n\ge0$ almost surely. Construct $a_n,w_n,b_n,d_n,v_n$ with the conventions above and prove each coordinate measurable. Prove

$$
b_{n+1}=\max(a_{n+1},d_n),\qquad
d_{n+1}=\max(a_{n+1},d_n)+s_{n+1}.
$$

On the common physical event, prove $a_n\le b_n\le d_n\le b_{n+1}$, monotonicity of starts and departures, and disjointness of service intervals of distinct customers. This is the work-conservation and single-server API, not just a recurrence assigned a queueing name. Show uniqueness of the queue constructed from the inputs and the empty initial condition, and lift Layer 0's input comparison to queues driven on the same sample space.

If each $s_i$ is integrable, prove integrability of $w_n$ and $v_n$ for every fixed $n$, using the finite-sum domination from Layer 0; integrability of interarrival gaps and independence are unnecessary. Define the law of $w_n$ by `Measure.map` and prove that it is a probability measure. Include extensionality under equality of input coordinates, and invariance of the derived coordinates almost surely when inputs agree almost surely.

Nonexplosion is an additional explicit hypothesis for continuous-time counting. It is not needed to define the customer-indexed recursion or its finite-customer measurability and integrability theory. Do not build GI/GI/1 independence or identical-distribution assumptions into the general queue type.

*Needs:* Layer 0, Mathlib measurable-function arithmetic and `max`, `ae_all_iff`, `Integrable`, finite-sum domination and probability-measure pushforwards.

## Layer 3: Continuous-time observables and the trace bridge

For a nonexplosive random queue, construct a common probability-one event where all physical inequalities and divergence hold and turn every sample in it into a Layer 1 trace. Prove the trace's arrivals and departures equal the queue coordinates.

Define random arrival and departure counts, population, complete-sojourn cohort sums and residual sums directly from those coordinates. One total definition uses real-valued countable sums of the corresponding indicators and marks; on regular samples these reduce to finite sums. Prove that reduction explicitly. Off the regular event these are totalized Lean sums with no asserted counting interpretation. For negative times, physical traces have zero arrivals, departures and population.

Prove measurability in the sample for every fixed time, joint measurability of population in $(t,\omega)$, and measurability of $L_T$, $\lambda_T$, and $W_T$ for fixed $T$. Prove all the trace-identification lemmas for counts, population, $S(T)$ and $R(T)$, and hence $N(T)=A(T)-D(T)$ almost surely. Prove that bounded-horizon population integrals exist on regular paths. This pathwise integrability does not assert integrability over the probability space.

*Needs:* Layers 1–2, Mathlib measurability of countable sums into $\mathbb R$, measurable interval predicates, product measurable spaces and measurability of parameterized Bochner integrals. No Markov, renewal or stationarity theorem is needed.

## Layer 4: Conservation and Little's law

For every Layer 1 trace and $T\ge0$, prove the customer-time identity

$$
\int_{[0,T)}N(t)\,dt
=\sum_{a_n\le T}\bigl(\min(d_n,T)-a_n\bigr)
=S(T)-R(T).
$$

The proof reduces to the finite arrival cohort, integrates its indicators, and sums the identity $\min(d,T)-a=d-a-(d-T)^+$. In particular, prove the exact finite-horizon formula

$$
L_T=\lambda_T W_T-\frac{R(T)}{T}.
$$

For finite real $\lambda,W$, assume exactly $\lambda_T\to\lambda$, $W_T\to W$ and $R(T)/T\to0$ as $T\to+\infty$, and prove $L_T\to\lambda W$. Also prove the identification form: if $L_T\to L$ under these hypotheses, then $L=\lambda W$. Neither positive rate nor independence nor convergence of $L_T$ is needed for the first statement. Include the zero-rate and zero-mean cases.

Lift the finite identity and the limiting theorem through Layer 3 to the random queue: if the three input limits hold almost surely with finite real constants $\lambda,W$, then $L_T\to\lambda W$ almost surely. Require the boundary limit explicitly. No assertion here derives it from a load inequality or concludes convergence of expectations. The trace theorem must remain usable for non-FIFO customer traces.

*Needs:* Layers 1 and 3, finite-sum integration, multiplication and subtraction of convergent real functions, and uniqueness of limits in Mathlib. The random conclusion uses the intersection of the relevant probability-one events, not a stationarity theorem.

## Worked examples

1. **D/D/1.** On any probability space take $u_n=1$ and $s_n=c\ge0$. Prove $a_n=n$, nonexplosion, and $w_n=0$ for $c\le1$ while $w_n=n(c-1)$ for $c\ge1$. The case $c>1$ exhibits unbounded waiting and prevents accidental stability assertions from the general construction.
2. **Boundary correction.** Take $a_0=0,d_0=2$, and $a_n=d_n=n+2$ for $n\ge1$. At $T=1$, prove $A(T)=1$, $S(T)=2$, $R(T)=1$, and $\int_{[0,1)}N(t)\,dt=1$. Omitting the residual would give a false finite-horizon identity.
3. **Zero service.** In D/D/1 with $c=0$, prove $d_n=a_n$, population identically zero and $A(T)=D(T)$, including at an arrival time. This distinguishes half-open presence from a closed interval indicator.
4. **Simultaneous arrivals.** Take $u_0=0$, $u_n=1$ for $n\ge1$, $s_0=2$ and $s_n=0$ for $n\ge1$. Prove $a_0=a_1=0$, $w_1=2$, and $A(0)=2$. Arrival order resolves the service order; a strict-arrival counting convention gives the wrong count.

## Scope and ownership

This roadmap owns deterministic single-server waiting-time comparison, the general initially empty FIFO construction, locally finite customer traces, customer-time conservation, and the stated conditional sample-path and almost-sure Little theorems. Place implementations under `TauCeti/Probability/Queueing/`; public names should follow existing Mathlib and Tau Ceti conventions rather than preserve a prototype's spelling. Provide docstrings and usable evaluation, measurability and extensionality APIs with the objects they describe.

It excludes stationary queue constructions, stability and ergodic theorems, GI/GI/1 stationary waiting-time laws, M/M/1 and M/G/1 distribution formulas, Pollaczek–Khinchine formulas, multiple servers, networks, abandonment and infinite durations. There are no targets in those topics in this proposal. Renewal counts and their probabilistic limit theorems belong to [MarkovChainsAndRenewal](../MarkovChainsAndRenewal/README.md); finite-state continuous-time generators belong to [ContinuousTimeMarkovChains](../ContinuousTimeMarkovChains/README.md). These links identify scope boundaries only. No result from either roadmap is required, and the present roadmap's arrival counts are constructed directly for general ordered divergent arrival sequences.

## Exact supplier contracts

### From Mathlib: order, counting and limits

Use real arithmetic, `Finset.range`, finite sums, `Nat.find`, `Monotone`, `Filter.Tendsto` and `Filter.atTop`. The trace-to-count construction proves the needed count specification here; it does not import a renewal-process hypothesis. Layer 4 uses multiplication and subtraction of limits and `tendsto_nhds_unique`.

### From Mathlib: measure and probability

Use `MeasureTheory.Measure`, `IsProbabilityMeasure`, `Measurable`, `Integrable`, `Measure.map`, interval indicators and Lebesgue Bochner set integration. Concrete import anchors include `Mathlib.MeasureTheory.Integral.Bochner.Set`, `Mathlib.MeasureTheory.Measure.Lebesgue.Basic`, `Mathlib.MeasureTheory.Constructions.BorelSpace.Order`, `Mathlib.MeasureTheory.Constructions.Polish.Basic` and `Mathlib.MeasureTheory.Integral.Prod`. Needed mechanisms are integration of finite sums and interval indicators, combining countably many almost-sure hypotheses with `ae_all_iff`, finite-sum integrable domination, and parameterized integration. If a more general helper is absent at the current pin, proving that helper is part of the layer consuming it.

## References

- D. V. Lindley, [*The theory of queues with a single server*](https://doi.org/10.1017/S0305004100027638), Proceedings of the Cambridge Philosophical Society **48** (1952), 277–289. Source for the waiting-time recurrence; this roadmap separates its deterministic API from distributional questions.
- J. D. C. Little, [*A Proof for the Queuing Formula: $L=\lambda W$*](https://doi.org/10.1287/opre.9.3.383), Operations Research **9** (1961), 383–387. Historical reference for Little's law. The exact finite-horizon cohort identity and conditional limit statement above are the specification here; this proposal does not claim to reproduce all hypotheses or conclusions of the original paper.
- **Prototype provenance.** The proposer's existing Lean project `QueueingTheory` contains `Lindley.lean` (recursion and random inputs), `Little.lean` (trace conservation and conditional limits), and `GG1.lean` (general FIFO model and measurable observables). These are source material, not the specification. The interfaces in `Suggested.lean` are design aids; the prose above governs the scope, including API improvements beyond the prototype. A public source locator and the permission for any copied implementation must accompany an implementation contribution; no prototype implementation is imported by this roadmap.
