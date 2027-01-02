# Roadmap: multistate reliability theory

**Summary.** Develop a common mathematical semantics for static reliability diagrams, finite multistate monotone systems, and interval availability. Fault trees denote measurable system-failure events, reliability block diagrams denote measurable system-success events, and event-tree paths denote measurable consequence events. Their conjunction, disjunction, and complement operations are the corresponding intersection, union, and complement operations on measurable sets. Correct cut-set families characterize the failure assignments of positive fault trees, and each cut set denotes the measurable event obtained by intersecting its basic failure events. A monotone structure function determines system performance from finitely many ordered component states. Minimal successful and maximal unsuccessful configurations describe its threshold events.

For independent component processes, minimal paths and cuts bound the probability that performance stays at or above a specified threshold throughout an interval and the probability that it stays below it. The bounds apply on nonempty countable time sets and on closed real intervals with right-continuous paths. The two probabilities need not sum to one because a path can cross the threshold.

This development builds on Mathlib's finite probability and measure theory and the [Ageing classes and coherent systems](../AgeingClassesAndCoherentSystems/README.md) roadmap, which supplies binary working-set reliability and its polynomial. The layers develop measurable events, finite multistate structures, static diagram semantics and cut-set certification, interval probability bounds, and specialization to the binary theory of coherent systems.

## Conventions

- A performance scale is a finite linearly ordered type with bottom and top. Bottom is complete failure, top is perfect operation, and larger values mean better performance.
- The general measurable adapter permits different finite ordered component types. For the theory in [N07], fix a positive integer $M$, a nonempty finite component set, the common scale $S=\{0,\ldots,M\}$, and component state subsets $\{0,M\}\subseteq S_i\subseteq S$.
- A structure function is deterministic. Random component states and time-indexed component processes are supplied separately.
- A monotone multistate system has a componentwise monotone structure function that maps the all-bottom state to bottom and the all-top state to top, following [N07, Definition 1, p. 3]. Strong, ordinary, and weak coherence add the relevance conditions of [N07, Definition 2, pp. 3–4]. Reliability to level `j` is the probability that the system state is at least `j` at one fixed time. Availability to level `j` throughout a time set `I` is the probability that the system remains at least `j` at every time in `I`; unavailability is the probability that it remains below `j` throughout `I`, following [N07, Definition 7, p. 6].
- Interval bounds concern nonempty countable time sets or closed real intervals $[a,b]$ with $a\le b$ and pathwise right-continuous component processes. On an empty time set both universal events are the whole sample space, so their probabilities sum to two.
- **Needs** lists mathematical prerequisites, not a mandatory linear implementation order. The README is definitive; `Suggested.lean` gives suggested interfaces, not an exhaustive checklist.

The reliability function of AgeingClassesAndCoherentSystems §1.1 supplies the binary comparison in Layers 2, 3 and 5. Layer 4 uses the binary bounds from that roadmap and Harris's inequality from [Importance sampling and variance reduction](../ImportanceSamplingAndVarianceReduction/README.md) §4.1.

## Layer 1: measurable probability events

### 1.1 Event probabilities

**Definitions.** `ReliabilityModel` packages a probability measure and a measurable success event. Failure is its complement.

**Assumptions.** A probability measure and measurable events where required.

*Needs:* Mathlib `MeasureTheory.Measure`, `IsProbabilityMeasure`, `MeasurableSet`, `Measure.real`, and measurable-set algebra.

**Checks.** Complementing the success event gives measurable failure. The empty and full events have probabilities zero and one. Success and failure probabilities sum to one.

### 1.2 Laws and independence

**Definitions.** Measurable observations are ordinary functions with measurability proofs. Their laws are pushforwards under `Measure.map`. Pulling a measurable acceptable set back along an observation gives the success event of a `ReliabilityModel` on the original probability space.

**Results.** For a finite family of mutually independent measurable events $E_i$, prove the union formula

$$
P\left(\bigcup_i E_i\right) = 1 - \prod_i (1 - P(E_i)).
$$

Use Mathlib's pushforward identity, intersection product and preservation of independence under measurable maps.

**Assumptions.** Mutual independence is required for factorization; pairwise independence is insufficient.

*Needs:* §1.1; Mathlib measure mapping, finite products, `iIndepFun`, and `iIndepSet`.

## Layer 2: finite multistate systems

### 2.1 Structure functions and coherence

**Definitions.** `SystemModel ι S β` is the general measurable adapter: it consists of a measurable structure function from the dependent product of component states to the system performance scale and a measurable acceptable-state set. For the monotone/coherent subtheory, specialize to the common finite performance scale used in [N07] and define:

- a multistate monotone system by componentwise monotonicity and preservation of the all-bottom and all-top states;
- strong coherence, coherence, and weak coherence by [N07, Definition 2, p. 4], each including $\min_i x_i\le\varphi(x)\le\max_i x_i$. For each component $i$ and level $1\le j\le M$, strong coherence requires a fixed configuration of the other components such that every replacement $k\in S_i$ with $k\ge j$ gives output at least $j$ and every replacement $\ell\in S_i$ with $\ell<j$ gives output below $j$. Coherence instead requires $\varphi(k_i,x)>\varphi(\ell_i,x)$ for all such replacements at one fixed configuration. Weak coherence requires, for each component, one configuration with $\varphi(M_i,x)>\varphi(0_i,x)$;
- the multistate series and parallel structures as componentwise minimum and maximum, as in [N07, p. 4].

**Results.** Prove that strong coherence implies coherence and that coherence implies weak coherence. Prove that series and parallel structures are strongly coherent: fix the other components at $M$ for series and at $0$ for parallel. Prove that on the binary scale all three coherence conditions agree with the binary notion on a nonempty component set.

**Assumptions.** The coherence predicates use the common finite scale and component state subsets of [N07, pp. 3–4]. The general measurable adapter allows different component state types. Relevance hypotheses must quantify the unchanged states of the other components exactly; they are not replaced by a generic nonconstancy condition. The Lean coherence predicates specialize to $S_i = S$ for each component $i$.

The definitions and series/parallel examples are [N07, Definitions 1–2, pp. 3–4], surveying the published mathematical theory initiated in [BW] and [EPS].

*Needs:* Layer 1; Mathlib finite orders, dependent products, `Monotone`, and discrete measurable spaces; AgeingClassesAndCoherentSystems §1.1.

**Checks.** Measurable joint observations give measurable success events. Raising the required level shrinks the threshold event. For a monotone system, improving the components preserves threshold success.

### 2.2 Threshold decompositions and minimal vectors

**Definitions.** For a level `j`, a minimal path vector is a component-state vector `x` with system performance at least `j`, while every strictly smaller vector has performance below `j`. A minimal cut vector is defined dually. These are [N07, Definition 4, p. 5]. A binary-type strongly coherent system carries, for every nonbottom level `j`, a binary coherent structure whose success exactly characterizes the threshold event at level `j`, as in [N07, Definition 3, pp. 4–5].

**Results.** Use Mathlib's `Minimal` for the predicate $j \le \varphi(x)$ and `Maximal` for $\varphi(x) < j$. In a finite state space, `Finite.exists_le_minimal` gives a minimal path vector below each successful vector and `Finite.exists_le_maximal` gives a minimal cut vector above each unsuccessful vector. Express each threshold-success set as the upward closure of its minimal path vectors and its complement as the downward closure of its minimal cut vectors. Prove that minimal path vectors and minimal cut vectors are antichains. For binary-type systems, prove agreement between the multistate threshold event and the binary reliability event at every level.

**Assumptions.** Finiteness is needed for existence; the upward/downward-closure representations also require monotonicity. System levels form a linear order. The binary-type decomposition is a separate hypothesis; an arbitrary multistate monotone system is not silently thresholded componentwise.

*Needs:* §2.1; Mathlib finite posets; AgeingClassesAndCoherentSystems §1.1.

### 2.3 Fixed-time probabilities

**Results.** For finite component-state spaces, prove the configuration formula

$$
P(\varphi(X) \ge j)
= \sum_{x:\,\varphi(x)\ge j} P(X=x).
$$

Under mutual independence of the component observations, identify each configuration probability with the product of the component point probabilities. Without independence, retain the finite sum of joint configuration probabilities. For binary-type systems at each nonbottom level, recover the reliability polynomial of AgeingClassesAndCoherentSystems §1.1 when the component threshold events are mutually independent.

**Assumptions.** Measurable singletons and a finite component index. Mutual independence is used only for the product factorization.

*Needs:* §1.2, §§2.1–2.2; AgeingClassesAndCoherentSystems §1.1.

**Check.** One binary component and one three-state component have six configurations. A capacity threshold distinguishes the degraded and fully operational states.

## Layer 3: static reliability diagrams and minimal cuts

The historical sources and the mathematical specification play different roles. [H65], [TS62], [VA64], [N71], and [W1400] establish the early engineering constructions. Their Lean semantics are specified by the Boolean algebra of measurable sets, coherent-system theory, finite sets, and probability, using [SH38], [Q52], [MC56], [BES61], [EP63], [R01], and [P98]. Diagram syntax never replaces events by `Bool`: truth-functional operations describe set operations on events.

### 3.1 Fault-tree and reliability-block-diagram semantics

**Definitions.** Define a finite `FaultTree ι` syntax with basic labels, true and false constants, finite conjunction, finite disjunction, and complement. Its failure-event semantics interprets every basic label as a measurable failure event in one sample space, conjunction as intersection, disjunction as union, and complement as set complement. Define substitution and relabeling and prove their semantic laws.

**Fault-tree equations.** Fix one probability space $(\Omega,\mathcal F,\mathbb P)$ and a measurable basic failure event $F_i\in\mathcal F$ for every label $i$. The failure event denoted by a fault tree is defined recursively by

$$
\begin{aligned}
\llbracket \operatorname{basic}(i)\rrbracket_F &= F_i,\\
\llbracket \top\rrbracket_F &= \Omega,\\
\llbracket \bot\rrbracket_F &= \varnothing,\\
\llbracket \operatorname{AND}(T_1,\ldots,T_n)\rrbracket_F
  &= \bigcap_{j=1}^{n}\llbracket T_j\rrbracket_F,\\
\llbracket \operatorname{OR}(T_1,\ldots,T_n)\rrbracket_F
  &= \bigcup_{j=1}^{n}\llbracket T_j\rrbracket_F,\\
\llbracket \operatorname{NOT}(T)\rrbracket_F
  &= \Omega\setminus\llbracket T\rrbracket_F.
\end{aligned}
$$

The top-event probability is

$$
q(T)=\mathbb P\!\left(\llbracket T\rrbracket_F\right).
$$

For mutually independent measurable events $E_1,\ldots,E_n$, the AND and OR gates satisfy

$$
\mathbb P\!\left(\bigcap_{j=1}^{n}E_j\right)
=\prod_{j=1}^{n}\mathbb P(E_j),
$$

$$
\mathbb P\!\left(\bigcup_{j=1}^{n}E_j\right)
=1-\prod_{j=1}^{n}\left(1-\mathbb P(E_j)\right).
$$

Without independence, the event semantics is unchanged and the finite union bound remains available:

$$
\mathbb P\!\left(\bigcup_{j=1}^{n}E_j\right)
\leq\sum_{j=1}^{n}\mathbb P(E_j).
$$

[H65] is the early fault-tree source for top-event decomposition into Boolean AND/OR combinations; its notation includes expressions of the form $F=A\cdot B+C$. [BES61], [EP63], and [R01] supply the mathematical system, path, cut, and minimal-cut formulations used to state the formal results.

Define positive fault trees as the complement-free fragment. Define series and parallel reliability block diagrams as their own finite syntax with component, series, parallel and voting constructors. A series RBD denotes intersection of component-success events and a parallel RBD denotes their union. Its fault-tree adapter is the failure dual: a series RBD becomes a disjunction of child-failure events, a parallel RBD becomes a conjunction of child-failure events, and RBD success is the complement of the resulting fault-tree failure event. Prove this complement law and agreement with the reliability function of AgeingClassesAndCoherentSystems §1.1.

**Reliability-block-diagram equations.** Let $W_i\in\mathcal F$ be the working event of component $i$. The success event denoted by an RBD is

$$
\begin{aligned}
\llbracket \operatorname{component}(i)\rrbracket_W &= W_i,\\
\llbracket \operatorname{series}(D_1,\ldots,D_n)\rrbracket_W
  &= \bigcap_{j=1}^{n}\llbracket D_j\rrbracket_W,\\
\llbracket \operatorname{parallel}(D_1,\ldots,D_n)\rrbracket_W
  &= \bigcup_{j=1}^{n}\llbracket D_j\rrbracket_W.
\end{aligned}
$$

Writing $F_i=W_i^{\mathsf c}$, the RBD-to-fault-tree translation is characterized by the failure dual

$$
\llbracket D^{\mathrm{FT}}\rrbracket_F
=\left(\llbracket D\rrbracket_W\right)^{\mathsf c}.
$$

For a finite set $S$ of distinct component labels, the $k$-out-of-$S$ working event is

$$
\llbracket k\text{-out-of-}S\rrbracket_W
=
\left\{
\omega\in\Omega:
k\leq\left|\{i\in S:\omega\in W_i\}\right|
\right\}.
$$

If the component working events are mutually independent and $p_i=\mathbb P(W_i)$, then

$$
\mathbb P\!\left(\bigcap_{i\in S}W_i\right)=\prod_{i\in S}p_i,
$$

$$
\mathbb P\!\left(\bigcup_{i\in S}W_i\right)
=1-\prod_{i\in S}(1-p_i),
$$

and

$$
\mathbb P\!\left(\llbracket k\text{-out-of-}S\rrbracket_W\right)
=
\sum_{\substack{A\subseteq S\\|A|\geq k}}
\left(\prod_{i\in A}p_i\right)
\left(\prod_{i\in S\setminus A}(1-p_i)\right).
$$

When $|S|=n$ and every $p_i=p$, this becomes

$$
\sum_{r=k}^{n}\binom nr p^r(1-p)^{n-r}.
$$

The voting gate succeeds exactly when some $k$-element subset of $S$ works. Its dual requires a failure in every such subset. Check that zero votes always suffice and that more votes than labels never suffice.

**Nested diagrams.** Define support as the set of distinct labels in a diagram, taking unions at series and parallel gates and the entire voting set at a voting gate. Prove that mutually independent measurable working events give mutually independent child successes when the child supports are pairwise disjoint. For mutually independent child successes, apply the series and parallel laws to their probabilities. In particular, for pairwise disjoint groups $G$ of independent components, prove the following formulas in order for a series of parallel groups and a parallel arrangement of series groups.

$$
\prod_{g\in G}\left(1-\prod_{i\in g}(1-p_i)\right),
\qquad
1-\prod_{g\in G}\left(1-\prod_{i\in g}p_i\right).
$$

[VA64, §4.1.1, pp. 19–20] gives the early series/parallel RBD interpretation, and its appendix derives propositional system-success expressions. [BES61] and [EP63] provide the corresponding coherent-system path and cut mathematics.

**Results.** Prove measurability by structural induction; the empty- and singleton-child equations; permutation, associativity, and flattening laws; substitution and relabeling laws; and probability formulas under the exact mutual-independence hypotheses. Include repeated labels: two occurrences of one label denote the same event and must not be treated as independent copies. Prove series-product and parallel-complement-product formulas for mutually independent component events.

**Assumptions.** Fault-tree basic labels denote measurable failure events, while RBD component labels denote measurable success events, all in one probability space. Independence is an additional theorem hypothesis, not part of diagram syntax. Static RBD connectivity describes logical success and need not coincide with physical connectivity. Dynamic gates, standby switching, repair, and time-dependent gate behavior are not part of this static syntax.

*Needs:* Layer 1; Mathlib finite unions/intersections, complements, `Finset`, and indexed independence; AgeingClassesAndCoherentSystems §1.1.

[BES61] and [EP63] supply the binary coherent-system mathematics. Historical RBD descriptions are [TS62] and [VA64, §4.1.1, pp. 19–20]; the Boolean foundations are [SH38] and [MS56].

### 3.2 Event trees

**Definitions.** An event tree has a measurable initiating event and finitely many terminal paths. Each path contains an ordered finite list of selected measurable branch events and a consequence label. Its path event is the initiating event intersected with its selected branch events. Define prefix events and a predicate saying that the terminal path events form a pairwise-disjoint partition of the initiating event.

**Event-tree equations.** Let $I\in\mathcal F$ be the initiating event. At each binary branch use the complementary alternatives $B$ and $B^{\mathsf c}$; relative to the current prefix event these alternatives are mutually exclusive and exhaustive. If path $p$ selects the measurable branch events $A_{p,1},\ldots,A_{p,m_p}$, define

$$
E_p=I\cap\bigcap_{j=1}^{m_p}A_{p,j}.
$$

For a complete finite family $\mathcal P$ of terminal paths, require

$$
E_p\cap E_q=\varnothing\qquad(p\neq q)
$$

and

$$
\bigcup_{p\in\mathcal P}E_p=I.
$$

Finite additivity then gives

$$
\mathbb P(I)=\sum_{p\in\mathcal P}\mathbb P(E_p).
$$

If $c(p)$ is the consequence label of path $p$, its consequence event and probability are

$$
E_c=\bigcup_{\substack{p\in\mathcal P\\c(p)=c}}E_p,
$$

$$
\mathbb P(E_c)
=\sum_{\substack{p\in\mathcal P\\c(p)=c}}\mathbb P(E_p).
$$

Define the successive prefix events by

$$
E_{p,0}=I,
\qquad
E_{p,j}=E_{p,j-1}\cap A_{p,j}.
$$

The path-probability chain rule is

$$
\mathbb P(E_p)
=
\mathbb P(I)
\prod_{j=1}^{m_p}
\mathbb P\!\left(A_{p,j}\mid E_{p,j-1}\right).
$$

The chain rule uses conditional branch probabilities given the preceding prefix and requires no independence. If the initiating event and all selected branch events are jointly independent, the path probability equals the product of their marginal probabilities. Under this independence hypothesis, each conditional factor equals its marginal whenever the preceding prefix has positive probability. For a zero-probability prefix, that equality can fail even though both products vanish. [N71, §2.2, pp. 9–12] gives the early mutually exclusive yes/no branching construction after a critical event; [W1400, Appendix I] develops event-tree sequences using conditional system successes and failures; [P98] supplies the outcome-space, path-event, partition, reduction, and probability-space formulation.

**Results.** Prove path-event and prefix-event measurability, prefix monotonicity, and containment in the initiating event. Under the partition predicate, prove that the probability of the initiating event is the finite sum of terminal path probabilities. For a path whose successive branch events carry conditional-probability hypotheses, prove the chain-product formula. Define event-tree reduction as replacement by a smaller path family with the same consequence-labelled event partition, and prove preservation of consequence probabilities.

**Assumptions.** A branch selected on a path is an event, not an unconditional numeric probability. The outgoing alternatives at a binary branch are $B$ and $B^{\mathsf c}$ and partition the current prefix event. Terminal path events must form a pairwise-disjoint partition of the initiating event before the finite-additivity formulas apply. Product formulas use conditional probabilities given the preceding prefix event; unconditional products require additional independence hypotheses. Paths that reach the same consequence remain distinct until their events are combined into the consequence event.

[N71, §§2.1–2.2 and §4] is the early cause/consequence construction, [W1400, Appendix I] is the early large-system event-tree methodology, and [P98, pp. 169–183] supplies the outcome-space, cylinder-set, partition, reduction, and probability-space specification.

*Needs:* Layer 1; Mathlib conditional probability, finite intersections, pairwise disjointness, and finite additivity.

### 3.3 Generic cut-set semantics

**Definitions.** A monotone failure predicate assigns to every set of occurring basic events the proposition that the system is down and is upward closed under adding events. A cut set is a finite set $C$ such that every occurring-event set containing $C$ satisfies the failure predicate. It is minimal when no strict subset has this property. A cut-set family is sound when every member is a cut set and complete when every failed assignment contains one of its members. A correct cut-set family is both sound and complete, equivalently

$$
\operatorname{Fails}(F)\iff\exists C\in\mathcal C,\ C\subseteq F.
$$

A minimal cut-set family is a correct family all of whose members are inclusion-minimal. The measurable event denoted by $C$ is $\bigcap_{i\in C}E_i$, where every $E_i$ is a measurable basic failure event. A positive fault tree supplies a monotone failure predicate by evaluating each basic label as membership in the occurring-event set.

**Results.** Prove that for a monotone failure predicate, $C$ is a cut set exactly when the system fails on the assignment $C$. For a finite component type, prove that every failed assignment contains a minimal cut set. Prove that minimal cut sets form an antichain and that the family of all minimal cut sets is the unique minimal correct family. Specialize these results to positive fault trees. For every correct cut-set family $\mathcal C$, prove the top-event identity

$$
E(T)=\bigcup_{C\in\mathcal C}\bigcap_{i\in C}E_i.
$$

Prove that every sound cut event is a measurable subset of the system-failure event. From any correct family derive the union bound for top-event probability and the exact finite sum under pairwise-disjoint cut events. Connect minimal cuts to the binary coherent-system cut convention and to threshold events of multistate systems without introducing a second incompatible cut-vector theory.

A cut enumerator certifies its returned family by soundness and completeness. Prove their equivalence to the displayed failure identity. Only results using minimality require the additional minimality certificate.

**Structural consequences.** For finite label sets and monotone failure predicates, prove the following.

- A single-event vulnerability is a label whose singleton is a cut. Test it by failing just that label, even if the empty set already forces failure.
- A label is relevant if adding it to some nonfailing assignment causes failure. Prove this is equivalent to membership in some minimal cut.
- A redundant label belongs to no minimal cut. Prove that toggling it preserves the failure predicate on every assignment.
- The minimum cut cardinality is the least size of a cut when a cut exists. Prove that minimizing over minimal cuts gives the same value. It is zero for constant failure and undefined for a system that never fails.
- One positive tree implies another when every failed assignment of the first fails the second. Prove this holds exactly when each minimal cut of the first contains a minimal cut of the second.

**Assumptions.** Cut sets contain basic-event labels; their measurable events are interpretations of those labels. Minimal means inclusion-minimal, not minimum cardinality. The set-of-failures formulation applies to monotone failure predicates and hence to positive fault trees. Complemented trees retain event semantics but require a separate signed-literal or partial-assignment theory rather than being silently treated as monotone.

*Needs:* §2.2, §3.1; AgeingClassesAndCoherentSystems §1.1; Mathlib `Finset`, strict subset, finite antichains, upward-closed families, and Boolean/set identities.

[Q52] and [MC56] supply Boolean minimization background, while [R01] specifies minimal-cut mathematics.

## Layer 4: availability in a fixed time interval

### 4.1 Performance processes and interval events

**Definitions.** A component performance process and the induced system performance process follow [N07, Definition 5, pp. 5–6]. For any finite list of times in the time set, form one vector of sampled values per component. Require mutual independence of those vectors across components, allowing dependence between times within one vector [N07, Definition 6, p. 6] [NGR12, Definition 7, p. 1077]. Define interval availability and unavailability to level `j` by [N07, Definition 7, p. 6].

**Results.** Prove fixed-time measurability of the induced system state. For countable time sets, prove measurability of interval availability and unavailability by countable intersections. On a nonempty time set, prove that the two interval events are disjoint and hence their probabilities sum to at most one; for a singleton time set, prove that they are complementary and the sum is one, as observed immediately after [N07, Definition 7, p. 6]. Prove antitonicity under enlargement of the time set and antitonicity of availability as the required performance level increases. From finite-dimensional component-process independence, prove mutual independence of component interval events on countable time sets, using decreasing finite intersections and continuity of probability. The countable set may be a subtype of an uncountable time domain.

**Assumptions.** Fixed-time measurability alone does not make an arbitrary uncountable intersection measurable. General interval probabilities therefore take an explicit measurability proof unless §4.2 supplies one.

*Needs:* §§1.1–1.2 and §2.1; Mathlib countable intersections, continuity of measures, and indexed independence.

**Check.** Take two independent fair bits. At the first time use them as the two component states and at the second time swap them. Require state one for success. The components are independent at each time, yet both uninterrupted success events are the same event of probability $1/4$. Their intersection has probability $1/4$, whereas the product of their probabilities is $1/16$.

### 4.2 Real intervals and right-continuous finite-state paths

**Results.** Prove that a structure function on a finite product of finite discrete component spaces preserves pathwise right continuity. Apply this to the induced system process as well as testing each component process. For a finite discrete state space and paths right-continuous at every time, prove that success throughout a closed real interval is determined by the terminal value and rational sample times before the terminal point:

$$
\{\omega \mid \forall s \in [a,b],\ j \le Y(s,\omega)\}
= \{\omega \mid j \le Y(b,\omega)\}
  \cap \bigcap_{q\in\mathbb{Q}\cap[a,b)}
  \{\omega \mid j \le Y(q,\omega)\}.
$$

Derive measurability from this countable representation. State and prove the dual representation for remaining below `j`. Right continuity detects a threshold violation from rational times immediately to its right; the separately included terminal value handles a violation exactly at `b`. Transfer the component interval-event independence result from §4.1 to real intervals using the same rational times and terminal sample for every component.

**Assumptions.** `a ≤ b`, finite discrete state space, fixed-time measurable observations, and pathwise right continuity. Almost-sure path regularity requires a separate null-set argument and is not substituted for the pathwise hypothesis.

This is a supporting measurability and independence lemma for the events in [N07, Definition 7, p. 6]. The rational representation is specified here explicitly; it is not a theorem asserted in that source.

*Needs:* §2.1, §4.1; Mathlib finite products of discrete spaces, `ContinuousWithinAt`, density and countability of the rationals, and measurable countable intersections.

### 4.3 Path/cut-vector bounds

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

Prove the four elementary lower bounds first. For the product-of-probabilistic-sums bounds, define each component's minimum and maximum performance over $I$, prove these extrema are measurable using the countable representations, and transfer process independence to them. For each family of extrema, factor the joint probabilities of threshold events by §4.1 and recover point probabilities by finite differences. This identifies the joint law on the finite product. Apply Harris's inequality from ImportanceSamplingAndVarianceReduction §4.1. Embed the finite extrema in the reals and identify their joint law with the product of their marginal laws. For each cut, use the increasing event that some component minimum exceeds its cut coordinate. For each path, use the decreasing event that some component maximum falls below its path coordinate. Their indicators are bounded and square-integrable. Negate both indicators in the decreasing case. Iterate the two-event inequality by intersecting the preceding events, which preserves the direction of monotonicity. This concerns independent component extrema and does not assume temporal association of a component process.

For a binary system at a single time $I=\{t\}$, prove that $\ell_1^*(I)$ and $1-\bar\ell_1^*(I)$ recover the Esary–Proschan lower and upper bounds in AgeingClassesAndCoherentSystems §1.3, respectively. The optimized bounds $B_1(I)$ and $1-\bar B_1(I)$ can be strictly stronger.

**Assumptions.** A multistate monotone structure on the common scale, a nonempty countable time set or closed real interval with pathwise right-continuous components, and the process-independence hypothesis of §4.1. Independence at each fixed time is insufficient. Finite-dimensional independence reaches interval events through §§4.1–4.2. These regularity assumptions make the probabilistic events explicit in Lean. The bounds in `Suggested.lean` specialize to $S_i = S$ for each component $i$.

[NGR12, §3, Theorems 2–3, pp. 1084–1085, equations (6)–(9)] gives the two pairs of bounds at each level under component-process independence. The omitted coordinates in its support products contribute neutral factors by the endpoint conventions above. Combine the bounds by monotonicity in the level, taking higher levels for availability and lower positive levels for unavailability. [N07, Theorem 1, pp. 6–7] states the combined chains and credits [N93] for dispensing with temporal association.

*Needs:* §1.2, §2.2, and §§4.1–4.2; AgeingClassesAndCoherentSystems §1.3; ImportanceSamplingAndVarianceReduction §4.1; Mathlib finite probability, finite extrema, and real infima.

## Layer 5: interoperability and checks

**Results.** Apply a multistate structure function to a joint component process and prove agreement between fixed-time system reliability and §2.3. Connect every binary-type threshold structure to the binary coherent-system reliability supplied by [AgeingClassesAndCoherentSystems](../AgeingClassesAndCoherentSystems/README.md). Provide series and parallel examples at multiple performance levels and verify the singleton-time specialization of the interval theory.

*Needs:* §§2.1–2.3, §§4.1–4.3; AgeingClassesAndCoherentSystems §1.1.

**Checks.**

- The two-state specialization agrees with the reliability polynomial of AgeingClassesAndCoherentSystems §1.1.
- A two-state component and a three-state component combine through a capacity threshold without discarding the degraded state.
- Interval availability and interval unavailability can sum to less than one when a path crosses the threshold during the interval.
- On a singleton time set, the two probabilities sum to one.
- Minimal path and cut vectors for multistate series and parallel structures agree with their direct order-theoretic descriptions.

## Scope and ownership

This roadmap owns finite multistate monotone and coherent structure functions, their threshold/minimal-vector theory, fixed-time finite-state probability formulas, static fault-tree and reliability-block-diagram event semantics, finite event-tree path semantics, generic cut-set correctness for positive trees, and the fixed-interval availability and unavailability results of [N07]. Generic measure theory and binary coherent-system foundations retain their existing owners.

Engineering standards, dynamic fault-tree gates, repairable and standby RBD semantics, queueing theory, maintenance optimization, and the construction of CTMC or Skorokhod process models are outside this roadmap. Static diagram semantics must remain interoperable with the multistate threshold and binary coherent-system theory of AgeingClassesAndCoherentSystems §1.1 rather than creating competing abstractions.

## Exact supplier contracts

| Supplier | Contract used here |
| --- | --- |
| Mathlib measure theory | Use `measureReal_nonneg`, `measureReal_le_one`, `measureReal_add_measureReal_compl`, `measureReal_mono`, `measureReal_congr` and `map_measureReal_apply` for event probabilities and laws. Use `iIndepSet_iff_meas_biInter` for intersection products and `iIndepFun.comp` for measurable transformations. |
| [ImportanceSamplingAndVarianceReduction](../ImportanceSamplingAndVarianceReduction/README.md) | §4.1 supplies Harris's inequality for square-integrable increasing functions under a finite product of real probability measures. §4.3 here applies it to independent component extrema. |
| Mathlib finite combinatorics | `Finset`, strict subset, finite antichains, list recursion, and finite pairwise-disjoint unions. For §2.2 use `Minimal`, `Maximal`, `Finite.exists_le_minimal` and `Finite.exists_le_maximal` for path and cut vectors and their existence. |
| [AgeingClassesAndCoherentSystems](../AgeingClassesAndCoherentSystems/README.md) | §1.1 supplies binary coherence, working sets, minimal paths and cuts, and the reliability polynomial. §1.3 supplies the Esary–Proschan bounds for the binary specialization. |
| [H65], [VA64], [N71], and [W1400] | Historical constructions of fault trees, RBDs, cause/consequence diagrams, and event trees; they do not replace the mathematical specifications below. |
| [BES61], [EP63], [R01], and [P98] | Coherent-system, minimal-cut, and event-tree mathematical specifications used for formal targets. |
| [NGR12] | §1, Definitions 4–7 and pp. 1076–1078 give minimal vectors, processes, independence and interval probabilities. §3, Theorems 2–3 give the per-level bounds. |
| [N07] | Definitions 1–7, pp. 3–6 and Theorem 1, pp. 6–7 use the pagination of the Oslo report. |

## References

- **[NGR12]** Bent Natvig, Jørund Inge Gåsemyr and Trond Reitan, [“Bayesian Assessment of Availabilities and Unavailabilities of Multistate Monotone Systems”](https://doi.org/10.1007/s11009-011-9221-3), *Methodology and Computing in Applied Probability* 14 (2012), 1075–1095. [Open-access publisher PDF, Theorems 2–3](https://link.springer.com/content/pdf/10.1007/s11009-011-9221-3.pdf#page=10). The interval bounds are used here independently of the Bayesian moment analysis.
- **[N07]** Bent Natvig, “Multistate Reliability Theory,” *Encyclopedia of Statistics in Quality and Reliability*, Wiley (2007; online 2008), [doi:10.1002/9780470061572.eqr120](https://doi.org/10.1002/9780470061572.eqr120). University of Oslo Statistical Research Report 1 (2007). All page locators here refer to the manuscript: Definitions 1–7, pp. 3–6; Theorem 1, pp. 6–7. This published survey supplies mathematical statements, beyond terminology.
- **[BW]** Richard E. Barlow and Alexander S. Wu, “Coherent systems with multi-state components,” *Mathematics of Operations Research* 3 (1978), no. 4, 275–281. [doi:10.1287/moor.3.4.275](https://doi.org/10.1287/moor.3.4.275).
- **[EPS]** Emad El-Neweihi, Frank Proschan, and Jayaram Sethuraman, “Multistate coherent systems,” *Journal of Applied Probability* 15 (1978), no. 4, 675–688. [doi:10.2307/3213425](https://doi.org/10.2307/3213425).
- **[FN]** Espen Funnemark and Bent Natvig, “Bounds for the availabilities in a fixed time interval for multistate monotone systems,” *Advances in Applied Probability* 17 (1985), 638–665. [doi:10.2307/1427124](https://doi.org/10.2307/1427124). Original interval-bound theory, summarized in [N07].
- **[N93]** Bent Natvig, “Strict and exact bounds for the availabilities in a fixed time interval for multistate monotone systems,” *Scandinavian Journal of Statistics* 20 (1993), 171–175. Source credited in [N07, p. 6, reference 13] for dispensing with temporal association in Theorem 1.
- **[SH38]** Claude E. Shannon, “A symbolic analysis of relay and switching circuits,” *Transactions of the American Institute of Electrical Engineers* 57 (1938), 713–723. [doi:10.1109/T-AIEE.1938.5057767](https://doi.org/10.1109/T-AIEE.1938.5057767). Boolean switching-network foundation for series, parallel, equivalence, and synthesis.
- **[Q52]** W. V. Quine, “The problem of simplifying truth functions,” *American Mathematical Monthly* 59 (1952), no. 8, 521–531. [doi:10.2307/2308219](https://doi.org/10.2307/2308219).
- **[MC56]** E. J. McCluskey Jr., “Minimization of Boolean functions,” *Bell System Technical Journal* 35 (1956), no. 6, 1417–1444. [doi:10.1002/j.1538-7305.1956.tb03835.x](https://doi.org/10.1002/j.1538-7305.1956.tb03835.x).
- **[MS56]** E. F. Moore and C. E. Shannon, “Reliable circuits using less reliable relays,” parts I–II, *Journal of the Franklin Institute* 262 (1956), 191–208 and 281–297. [Part I doi:10.1016/0016-0032(56)90559-2](https://doi.org/10.1016/0016-0032(56)90559-2); [Part II doi:10.1016/0016-0032(56)90044-8](https://doi.org/10.1016/0016-0032(56)90044-8).
- **[BES61]** Z. W. Birnbaum, J. D. Esary, and S. C. Saunders, “Multi-component systems and structures and their reliability,” *Technometrics* 3 (1961), no. 1, 55–77. [doi:10.1080/00401706.1961.10489927](https://doi.org/10.1080/00401706.1961.10489927).
- **[TS62]** Bernard Tiger and Morton J. Smith, “Methodology for system reliability analysis,” *Proceedings of the Eighth National Symposium on Reliability and Quality Control* (1962), 135–141. Transforms a system block diagram into a switching-network logic model evaluated by probability analysis.
- **[EP63]** J. D. Esary and F. Proschan, “Coherent structures of non-identical components,” *Technometrics* 5 (1963), no. 2, 191–209. [doi:10.1080/00401706.1963.10490075](https://doi.org/10.1080/00401706.1963.10490075). Gives reliability bounds from minimal paths and cuts.
- **[VA64]** David E. Van Tijn, *Description of the Computerized Reliability Analysis Method (CRAM)*, ARINC Research Monograph 11, NASA-CR-77414 (1964). [NASA record and report](https://ntrs.nasa.gov/citations/19660025501). Section 4.1.1, pp. 19–20, defines RBD logic and series/parallel interpretation; the appendix gives Boolean reliability expressions.
- **[H65]** David F. Haasl, “Advanced concepts in fault tree analysis,” System Safety Symposium, University of Washington and Boeing Company (1965). The opening historical discussion records Bell Telephone Laboratories' 1961 Minuteman fault-tree work and describes Boolean/probabilistic evaluation.
- **[N71]** Dan S. Nielsen, *The Cause/Consequence Diagram Method as a Basis for Quantitative Accident Analysis*, Risø-M-1374 (1971). [Publisher record and report](https://orbit.dtu.dk/en/publications/the-causeconsequence-diagram-method-as-a-basis-for-quantitative-a/). See §§2.1–2.2 and §4.
- **[W1400]** U.S. Nuclear Regulatory Commission, *Reactor Safety Study: An Assessment of Accident Risks in U.S. Commercial Nuclear Power Plants*, WASH-1400/NUREG-75/014 (1975), Appendix I, “Accident Definition and Use of Event Trees.” [Appendix I record](https://digital.library.unt.edu/ark:/67531/metadc1444116/).
- **[R01]** Antoine Rauzy, “Mathematical foundations of minimal cutsets,” *IEEE Transactions on Reliability* 50 (2001), no. 4, 389–396. [doi:10.1109/24.983400](https://doi.org/10.1109/24.983400).
- **[P98]** Ioannis A. Papazoglou, “Mathematical foundations of event trees,” *Reliability Engineering & System Safety* 61 (1998), no. 3, 169–183. [doi:10.1016/S0951-8320(98)00010-6](https://doi.org/10.1016/S0951-8320(98)00010-6).
