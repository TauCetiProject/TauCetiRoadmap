# Roadmap: multistate monotone systems and interval availability

**Summary.** Develop the probability theory of finite multistate monotone systems. A monotone structure function determines system performance from finitely many ordered component states. Minimal successful and maximal unsuccessful configurations describe its threshold events. For mutually independent component performance processes, their probabilities of remaining above or below specified levels give upper and lower bounds on the system's probability of doing so throughout an interval. The development includes coherence conditions, exact finite-state probability formulas, and the countable-sampling arguments needed for right-continuous finite-state paths.

This development builds on Mathlib's finite probability and measure theory and the [Ageing classes and coherent systems](../AgeingClassesAndCoherentSystems/README.md) roadmap, which supplies binary working-set reliability and its polynomial. The layers develop measurable events, finite multistate structures, interval probability bounds, and specialization to the existing binary theory.

## Conventions

- A performance scale is a finite linearly ordered type with bottom and top. Bottom is complete failure, top is perfect operation, and larger values mean better performance.
- The general measurable adapter permits different finite ordered component types. For the theory in [N07], fix a positive integer $M$, a nonempty finite component set, the common scale $S=\{0,\ldots,M\}$, and component state subsets $\{0,M\}\subseteq S_i\subseteq S$.
- A structure function is deterministic. Random component states and time-indexed component processes are supplied separately.
- A monotone multistate system has a componentwise monotone structure function that maps the all-bottom state to bottom and the all-top state to top, following [N07, Definition 1, p. 3]. Strong, ordinary, and weak coherence add the relevance conditions of [N07, Definition 2, pp. 3–4].
- Reliability to level `j` is the probability that the system state is at least `j` at one fixed time. Availability to level `j` throughout a time set `I` is the probability that the system remains at least `j` at every time in `I`; unavailability is the probability that it remains below `j` throughout `I`, following [N07, Definition 7, p. 6].
- Interval bounds concern nonempty countable time sets or closed real intervals $[a,b]$ with $a\le b$ and pathwise right-continuous component processes. On an empty time set both universal events are the whole sample space, so their probabilities sum to two.
- **Needs** lists mathematical prerequisites, not a mandatory linear implementation order. The README is definitive; `Suggested.lean` gives suggested interfaces, not an exhaustive checklist.

Dependency graph:

```text
Mathlib finite probability ── 1 ── 2 ── 3
                                  │     │
Tau Ceti binary reliability ──────┘     └── 4
```

## Layer 1: measurable probability events

### 1.1 Event probabilities

**Definitions.** `ReliabilityModel` packages a probability measure and a measurable success event. Failure is its complement.

**Results.** Prove measurability of failure, bounds in `[0, 1]`, the complement identity, empty/full probabilities, monotonicity under event inclusion, and invariance under almost-everywhere equality. These are a small reliability-facing API over Mathlib's measure theory, not replacement definitions of probability.

**Assumptions.** A probability measure and measurable events where required.

*Needs:* Mathlib `MeasureTheory.Measure`, `IsProbabilityMeasure`, `MeasurableSet`, `Measure.real`, and measurable-set algebra.

### 1.2 Laws and independence

**Definitions.** Measurable observations are ordinary functions with measurability proofs. Their laws are `Measure.map`.

**Results.** Prove agreement between event probabilities and pushforward laws. For finite mutually independent families, prove intersection product and union-complement product formulas, and preservation of independence under measurable transformations.

**Assumptions.** Mutual independence is required for factorization; pairwise independence is insufficient.

*Needs:* §1.1; Mathlib measure mapping, finite products, `iIndepFun`, and `iIndepSet`.

## Layer 2: finite multistate systems

### 2.1 Structure functions and coherence

**Definitions.** `SystemModel ι S β` is the general measurable adapter: it consists of a measurable structure function from the dependent product of component states to the system performance scale and a measurable acceptable-state set. For the monotone/coherent subtheory, specialize to the common finite performance scale used in [N07] and define:

- a multistate monotone system by componentwise monotonicity and preservation of the all-bottom and all-top states;
- strong coherence, coherence, and weak coherence by [N07, Definition 2, p. 4], each including $\min_i x_i\le\varphi(x)\le\max_i x_i$. For each component $i$ and level $1\le j\le M$, strong coherence requires a fixed configuration of the other components such that every replacement $k\in S_i$ with $k\ge j$ gives output at least $j$ and every replacement $\ell\in S_i$ with $\ell<j$ gives output below $j$. Coherence instead requires $\varphi(k_i,x)>\varphi(\ell_i,x)$ for all such replacements at one fixed configuration. Weak coherence requires, for each component, one configuration with $\varphi(M_i,x)>\varphi(0_i,x)$;
- the multistate series and parallel structures as componentwise minimum and maximum, as in [N07, p. 4].

**Results.** Prove success-event measurability, threshold-event antitonicity in the required level, monotonicity under componentwise state improvement, and the implication chain from strong coherence to coherence to weak coherence. Prove that series and parallel structures are strongly coherent: fix the other components at $M$ for series and at $0$ for parallel. Prove that on the binary scale all three coherence conditions agree with the imported binary notion on a nonempty component set.

**Assumptions.** The coherence predicates use the common finite scale and component state subsets of [N07, pp. 3–4]. The general measurable adapter may remain heterogeneous. Relevance hypotheses must quantify the unchanged states of the other components exactly; they are not replaced by a generic nonconstancy condition.

The definitions and series/parallel examples are [N07, Definitions 1–2, pp. 3–4], surveying the published mathematical theory initiated in [BW] and [EPS].

*Needs:* Layer 1; Mathlib finite orders, dependent products, `Monotone`, and discrete measurable spaces; Tau Ceti `Probability.Reliability.CoherentSystem`.

### 2.2 Threshold decompositions and minimal vectors

**Definitions.** For a level `j`, a minimal path vector is a component-state vector `x` with system performance at least `j`, while every strictly smaller vector has performance below `j`. A minimal cut vector is defined dually. These are [N07, Definition 4, p. 5]. A binary-type strongly coherent system carries, for every nonbottom level `j`, a binary coherent structure whose success exactly characterizes the threshold event at level `j`, as in [N07, Definition 3, pp. 4–5].

**Results.** In a finite state space, prove existence of a minimal path vector below every successful vector and a minimal cut vector above every unsuccessful vector. Express each threshold-success set as the upward closure of its minimal path vectors and its complement as the downward closure of its minimal cut vectors. Prove that minimal path vectors and minimal cut vectors are antichains. For binary-type systems, prove agreement between the multistate threshold event and the imported binary reliability event at every level.

**Assumptions.** Finiteness is needed for existence; the upward/downward-closure representations also require monotonicity. System levels form a linear order. The binary-type decomposition is a separate hypothesis; an arbitrary multistate monotone system is not silently thresholded componentwise.

*Needs:* §2.1; finite posets and `TauCeti.Probability.Reliability.CoherentSystem`.

### 2.3 Fixed-time probabilities

**Results.** For finite component-state spaces, prove the configuration formula

$$
P(\varphi(X) \ge j)
= \sum_{x:\,\varphi(x)\ge j} P(X=x).
$$

Under mutual independence of the component observations, identify each configuration probability with the product of the component point probabilities. Without independence, retain the finite sum of joint configuration probabilities. For binary-type systems, recover the imported reliability polynomial at each threshold level.

**Assumptions.** Measurable singletons and a finite component index. Mutual independence is used only for the product factorization.

*Needs:* §§1.2 and 2.1–2.2; Tau Ceti's `reliability` and `reliability_eq_sum_prod_ite`.

**Check.** One binary component and one three-state component have six configurations. A capacity threshold distinguishes the degraded and fully operational states.

## Layer 3: availability in a fixed time interval

### 3.1 Performance processes and interval events

**Definitions.** A component performance process and the induced system performance process follow [N07, Definition 5, pp. 5–6]. Define component-process independence on a time set by independence of every finite collection of time samples, following [N07, Definition 6, p. 6]. Define interval availability and unavailability to level `j` by [N07, Definition 7, p. 6].

**Results.** Prove fixed-time measurability of the induced system state. For countable time sets, prove measurability of interval availability and unavailability by countable intersections. On a nonempty time set, prove that the two interval events are disjoint and hence their probabilities sum to at most one; for a singleton time set, prove that they are complementary and the sum is one, as observed immediately after [N07, Definition 7, p. 6]. Prove antitonicity under enlargement of the time set and antitonicity of availability as the required performance level increases. From finite-dimensional component-process independence, prove mutual independence of component interval events on countable time sets, using decreasing finite intersections and continuity of probability. The countable set may be a subtype of an uncountable time domain.

**Assumptions.** Fixed-time measurability alone does not make an arbitrary uncountable intersection measurable. General interval probabilities therefore take an explicit measurability proof unless §3.2 supplies one.

*Needs:* §§1.1–1.2 and §2.1; Mathlib countable intersections, continuity of measures, and indexed independence.

### 3.2 Real intervals and right-continuous finite-state paths

**Results.** For a finite discrete state space and paths right-continuous at every time, prove that success throughout a closed real interval is determined by the terminal value and rational sample times before the terminal point:

$$
\{\omega \mid \forall s \in [a,b],\ j \le Y(s,\omega)\}
= \{\omega \mid j \le Y(b,\omega)\}
  \cap \bigcap_{q\in\mathbb{Q}\cap[a,b)}
  \{\omega \mid j \le Y(q,\omega)\}.
$$

Derive measurability from this countable representation. State and prove the dual representation for remaining below `j`. Right continuity detects a threshold violation from rational times immediately to its right; the separately included terminal value handles a violation exactly at `b`. Transfer the component interval-event independence result from §3.1 to real intervals using the same rational times and terminal sample for every component.

**Assumptions.** `a ≤ b`, finite discrete state space, fixed-time measurable observations, and pathwise right continuity. Almost-sure path regularity requires a separate null-set argument and is not substituted for the pathwise hypothesis.

This is a supporting measurability and independence lemma for the events in [N07, Definition 7, p. 6]. The rational representation is specified here explicitly; it is not a theorem asserted in that source.

*Needs:* §3.1; Mathlib `ContinuousWithinAt`, density and countability of the rationals, and measurable countable intersections.

### 3.3 Path/cut-vector bounds

**Definitions.** Write $p_i^r(I)=P(\forall t\in I,\ X_i(t)\ge r)$ and $q_i^r(I)=P(\forall t\in I,\ X_i(t)<r)$. Write $h_j(I)$ and $g_j(I)$ for the corresponding system probabilities. For nonempty $I$, extend the component thresholds to $0$ and $M+1$: $p_i^0=1$, $q_i^0=0$, $p_i^{M+1}=0$, and $q_i^{M+1}=1$. Let $\mathcal P_j$ and $\mathcal C_j$ be the nonempty finite sets of minimal path and cut vectors at level $j$. Use the finite expression $\coprod_i a_i=1-\prod_i(1-a_i)$. Define the bounds from [N07, Theorem 1, pp. 6–7]:

$$
\begin{aligned}
\ell_j^0(I)&=\max_{y\in\mathcal P_j}\prod_i p_i^{y_i}(I), &
\bar\ell_j^0(I)&=\max_{z\in\mathcal C_j}\prod_i q_i^{z_i+1}(I),\\
\ell_j^*(I)&=\prod_{z\in\mathcal C_j}\coprod_i p_i^{z_i+1}(I), &
\bar\ell_j^*(I)&=\prod_{y\in\mathcal P_j}\coprod_i q_i^{y_i}(I),\\
B_j(I)&=\max_{j\le k\le M}\max\{\ell_k^0(I),\ell_k^*(I)\}, &
\bar B_j(I)&=\max_{1\le k\le j}\max\{\bar\ell_k^0(I),\bar\ell_k^*(I)\}.
\end{aligned}
$$

**Results.** For $1\le j\le M$, prove both chains in [N07, Theorem 1, pp. 6–7]:

$$
B_j(I)\le h_j(I)\le\inf_{t\in I}(1-\bar B_j(\{t\}))\le 1-\bar B_j(I),
$$

$$
\bar B_j(I)\le g_j(I)\le\inf_{t\in I}(1-B_j(\{t\}))\le 1-B_j(I).
$$

Prove the four elementary lower bounds first. For the product-of-probabilistic-sums bounds, define each component's minimum and maximum performance over $I$, prove these extrema are measurable using the countable representations, and transfer process independence to them. Establish the required positive-association inequality for increasing (and for decreasing) events of independent finite ordered random variables by induction on the component count, or reuse an existing Mathlib theorem with that exact contract. This concerns independent component extrema and does not assume temporal association of a component process. Specialize to a singleton time and the binary scale, checking agreement with the existing binary bounds.

**Assumptions.** A multistate monotone structure on the common scale, a nonempty countable time set or closed real interval with pathwise right-continuous components, and the process-independence hypothesis of §3.1. Independence at each fixed time is insufficient. Finite-dimensional independence reaches interval events through §§3.1–3.2. These regularity assumptions make the probabilistic events explicit in Lean.

The published sources are [FN] and [N93]; [N07, Theorem 1, pp. 6–7] gives the precise combined statement and explicitly credits [N93] for removal of the temporal-association assumption.

*Needs:* §1.2, §2.2, and §§3.1–3.2; Mathlib finite probability, finite extrema, and real infima.

## Layer 4: interoperability and checks

**Results.** Apply a multistate structure function to a joint component process and prove agreement between fixed-time system reliability and §2.3. Prove that a structure function on finite discrete component spaces preserves pathwise right continuity. Connect every binary-type threshold structure to Tau Ceti's existing binary coherent-system reliability. Provide series and parallel examples at multiple performance levels and verify the singleton-time specialization of the interval theory.

*Needs:* Layers 2–3 and `TauCeti.Probability.Reliability.CoherentSystem`.

**Checks.**

- The two-state specialization agrees with the imported reliability polynomial.
- A two-state component and a three-state component combine through a capacity threshold without discarding the degraded state.
- Interval availability and interval unavailability can sum to less than one when a path crosses the threshold during the interval.
- On a singleton time set, the two probabilities sum to one.
- Minimal path and cut vectors for multistate series and parallel structures agree with their direct order-theoretic descriptions.

## Scope and ownership

This roadmap owns finite multistate monotone and coherent structure functions, their threshold/minimal-vector theory, fixed-time finite-state probability formulas, and the fixed-interval availability and unavailability results of [N07]. Generic measure theory and binary coherent-system foundations retain their existing owners.

Fault-tree languages, MOCUS and other cut-set enumeration algorithms, reliability block diagrams, event trees, engineering standards, queueing theory, maintenance optimization, and the construction of CTMC or Skorokhod process models are outside this roadmap. They require separate roadmaps with their own published mathematical targets and dependencies.

## Exact supplier contracts

| Supplier | Contract used here |
| --- | --- |
| Mathlib measure theory | `Measure.real`, `Measure.map`, measurable preimages, countable intersections, finite sums/products, and indexed independence. |
| `TauCeti.Probability.Reliability.CoherentSystem` | Binary working-set reliability, monotonicity/coherence predicates, `reliability`, and `reliability_eq_sum_prod_ite`. |
| [AgeingClassesAndCoherentSystems](../AgeingClassesAndCoherentSystems/README.md) | Owns binary structure and path/cut theory; this roadmap supplies multistate generalizations and agreement checks. |
| [N07] | Definitions 1–7 on pp. 3–6 and Theorem 1 on pp. 6–7 are the specification locators in the accessible manuscript. |

## References

- **[N07]** Bent Natvig, “Multistate Reliability Theory,” *Encyclopedia of Statistics in Quality and Reliability*, Wiley (2007; online 2008), [doi:10.1002/9780470061572.eqr120](https://doi.org/10.1002/9780470061572.eqr120). [Accessible manuscript: University of Oslo Statistical Research Report 1 (2007)](https://webdoc.sub.gwdg.de/ebook/serien/e/uio_statistical_rr/01-07.pdf). All page locators here refer to the manuscript: Definitions 1–7, pp. 3–6; Theorem 1, pp. 6–7. This published survey supplies mathematical statements, beyond terminology.
- **[BW]** Richard E. Barlow and Alexander S. Wu, “Coherent systems with multi-state components,” *Mathematics of Operations Research* 3 (1978), no. 4, 275–281. [doi:10.1287/moor.3.4.275](https://doi.org/10.1287/moor.3.4.275).
- **[EPS]** Emad El-Neweihi, Frank Proschan, and Jayaram Sethuraman, “Multistate coherent systems,” *Journal of Applied Probability* 15 (1978), no. 4, 675–688. [doi:10.2307/3213425](https://doi.org/10.2307/3213425).
- **[FN]** Espen Funnemark and Bent Natvig, “Bounds for the availabilities in a fixed time interval for multistate monotone systems,” *Advances in Applied Probability* 17 (1985), 638–665. [doi:10.2307/1427124](https://doi.org/10.2307/1427124). Original interval-bound theory, summarized in [N07].
- **[N93]** Bent Natvig, “Strict and exact bounds for the availabilities in a fixed time interval for multistate monotone systems,” *Scandinavian Journal of Statistics* 20 (1993), 171–175. Source credited in [N07, p. 6, reference 13] for dispensing with temporal association in Theorem 1.
