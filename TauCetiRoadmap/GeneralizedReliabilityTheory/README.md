# Roadmap: generalized reliability theory

**Summary.** Build a common probability semantics for static and time-dependent multistate systems. A measurable structure function maps heterogeneous component states to a system performance level. Acceptable-state events give static reliability and point availability; remaining acceptable throughout a mission interval gives mission reliability. Under mutual independence, finite state probabilities factor into component probabilities. For finite-state right-continuous processes, mission events are measurable; their probabilities decrease as the mission interval expands and are bounded by terminal availability. Repair may restore availability without restoring success of an already interrupted mission.

This development builds on Mathlib's measure-theoretic probability, the [Ageing classes and coherent systems roadmap][coherent-roadmap] for binary systems, and [Standard distributions][distributions-roadmap] for lifetime laws and hazard identities. It supplies adapters usable by models from [Continuous-time Markov chains][ctmc-roadmap], without constructing those processes here. Layers 1–2 establish probability and multistate structure functions; Layer 3 supplies static diagrams; Layer 4 supplies lifetime adapters; Layer 5 supplies state-process and mission semantics; Layer 6 connects these interfaces and exercises them on examples.

## Conventions

- Work on a measurable space `Ω` with probability measure `μ`. Use Mathlib's `Measure.real`, `Measure.map`, `iIndepSet`, `iIndepFun`, and almost-everywhere equality directly.
- The component index type `ι` is finite for finite-state sums and diagrams. Component spaces form a family `S : ι → Type*`; the joint state is `(i : ι) → S i`, with the canonical product measurable space. Different components may have different state spaces.
- A structure function is deterministic. Random observations and time-indexed observations are separate arguments. General measurable output spaces admit a measurable acceptable-state set. Ordered finite performance levels use threshold success `c ≤ φ(x)`; larger levels mean better performance. Monotonicity is a hypothesis, not part of every measurable system.
- Binary coherent and monotone systems retain the supplier's distinct definitions, including component relevance for coherence. General multistate models are not automatically called coherent.
- Static reliability is the probability of the specified success event. Point availability is `A(t) = P(Y(t) ∈ G)`; mission reliability is `P(∀ s ∈ [a, b], Y(s) ∈ G)`. These are unconditional probabilities; conditional-on-initial-operation versions require a positive conditioning probability.
- Time is discrete (`ℕ`) or continuous (`ℝ`, with physical missions satisfying `0 ≤ a ≤ b`). Missions include both endpoints. A zero-length mission is the point event; an empty interval gives the full event.
- Lifetimes take values in `[0, ∞]`; `∞` means no failure. Survival is strict, `T > t`, so failure at the terminal time fails the mission. Finite real-valued lifetime laws are a specialization for CDF/density/hazard APIs.
- **Needs** lists mathematical prerequisites, not a mandatory linear implementation order. Supplied declarations are reused; new bridges are explicitly targets here. The README is definitive; `Suggested.lean` gives suggested interfaces, not an exhaustive checklist.

Dependency graph:

```text
Mathlib probability ── 1 ── 2 ── 3 (static diagrams)
                       │    └── 5 (state processes and missions)
                       └── 4 (lifetimes) ──┐
                                3 + 5 ────┴── 6 (interoperability)
Coherent-system APIs ── 2/3/6
CDF, density, hazard and layer-cake APIs ── 4
```

## Layer 1: measurable event probabilities

### 1.1 Reliability events

**Definitions.** `ReliabilityModel` packages a probability measure and measurable success event. Failure is its complement.

**Results.** Prove event measurability, reliability bounds, complement identity, empty/full probabilities, monotonicity under event inclusion, and invariance under almost-everywhere equality. These are reliability-specific uses of existing measure lemmas, not a second measure API.

**Assumptions.** A probability measure; measurability where required by complement and union identities.

*Needs:* Mathlib `MeasureTheory.Measure`, `IsProbabilityMeasure`, `MeasurableSet`, `Measure.real`, and measurable-set algebra. No coherent-system dependency is needed at this foundation.

### 1.2 Laws, independence, and conditioning

**Definitions.** Measurable observations use ordinary functions with measurability proofs; the prototype's `Observation` is a convenience package. Laws are `Measure.map`.

**Results.** Prove observation/pushforward agreement. Use indexed independence to obtain finite intersection and union-complement product formulas and its preservation under measurable transformations. Use Mathlib conditional measures for path probabilities; identify conditional event probability with the intersection-to-conditioning-probability ratio when the denominator is positive.

**Assumptions.** A joint law need not be a product law. Product-law identification requires mutual independence; pairwise independence is insufficient.

*Needs:* §1.1; Mathlib measure mapping, product measures, `iIndepFun`, `iIndepSet`, and `ProbabilityTheory.cond` from `Mathlib.Probability.ConditionalProbability`.

**Check.** Repeating the same nontrivial event twice leaves its intersection unchanged. A product formula cannot treat the two occurrences as independent.

## Layer 2: static multistate systems

### 2.1 Structure functions and acceptable states

**Definitions.** `SystemModel ι S β` contains a measurable structure function and measurable acceptable-state set. Its success event is the preimage under a measurable joint observation. It does not contain a probability law or a fixed observation.

**Results.** Prove success measurability, agreement with Layer 1 and the pushforward system law, and invariance under pointwise or almost-surely equal observations. For ordered performance levels, prove threshold-event inclusion as the required level increases. For monotone structure functions, prove success-event inclusion under componentwise improvement.

**Assumptions.** Measurability of the joint observation and structure function. Threshold sets must be measurable; finite discrete measurable spaces provide this automatically. Componentwise comparison additionally needs the relevant orders and monotonicity.

*Needs:* §§1.1–1.2; Mathlib dependent product measurable spaces, `Measurable.comp`, `Monotone`, and finite ordered types. Natvig [N] supplies the multistate/performance-level terminology.

### 2.2 Finite-state probabilities and binary specialization

**Results.** For a finite product of finite component spaces with measurable singletons, prove
> `P(φ(X) ∈ G) = Σ_{x : φ(x) ∈ G} ∏_i P(X_i = x_i)`
under mutual independence. Without independence retain the finite sum of joint configuration probabilities. Identify binary configurations with the supplier's working-set representation and prove agreement with `TauCeti.Reliability.reliability`. Reuse its bounds, monotonicity, and pivotal decomposition.

**Assumptions.** Independence is required only for factorization. Binary specialization is not permission to threshold each multistate component arbitrarily: such a reduction needs a proved factorization of the structure function through those component thresholds.

*Needs:* §2.1, §1.2; `TauCeti.Probability.Reliability.CoherentSystem`, particularly `reliability`, `reliability_eq_sum_prod_ite`, `IsCoherent`, and `IsMonotoneSystem`.

**Check.** Components with two and three states have six joint configurations. A capacity-sum threshold must retain distinctions between degraded and fully operational components.

## Layer 3: static diagram adapters

### 3.1 Set-valued fault-tree expressions and RBDs

**Definitions.** `FaultTree ι` is the single symbolic syntax used throughout this layer. Its constructors are named for their set semantics: `basic`, `univ`, `empty`, `inter`, `union`, and `compl`. Given component events `E_i ⊆ Ω`, `FaultTree.event E` interprets these constructors as `E_i`, `Ω`, `∅`, finite intersection, finite union, and complement. Engineering AND/OR/NOT gates are therefore interpretations of intersection/union/complement, not a separate Boolean formalization. Series is intersection and parallel is union. “Series of parallel groups” and “parallel of series groups” are specified by their nesting, avoiding ambiguity in compound arrangement names.

**Results.** Prove event measurability, constructor equations, extensional equivalence under all component-event assignments, and the series/parallel expansion lemmas. Derive event bounds without independence and product formulas with independence. For nested products, require independence of all distinct component events and disjoint component groups, or explicitly assume independence of the derived group events. Connect binary state predicates to §2.2.

**Assumptions.** Finite expressions; measurable atoms. Repeated component identifiers denote the same event.

*Needs:* §§1.1–1.2 and §2.1; Mathlib list recursion, finite unions/intersections, complements, and set extensionality. Rausand–Høyland [RH] and IEC 61078 [RBD] supply the engineering terminology.

### 3.2 Event trees

**Definitions.** An event tree records an initiating event, ordered selected branch events for each terminal path, and consequence labels. A path event is the initiating event intersected with all selected branch events.

**Results.** Prove path measurability and containment in the initiating event. Under explicit disjointness and coverage hypotheses, terminal paths partition the initiating event. Consequence probability is the sum over its terminal paths. Prove the chain-rule product of conditional branch probabilities using successive path prefixes; multiply by initiating-event probability for the unconditional path probability.

**Assumptions.** Finitely many terminal paths, measurable branches, and positive prefix probabilities for the conditional product theorem. Coverage is of the initiating event, not automatically of the whole outcome space.

*Needs:* §§1.1–1.2 and §3.1; Mathlib finite disjoint-union probability and conditional measures; IEC 62502 [ETA].

**Check.** An initiating event of probability `1/2` split into two equally likely conditional branches gives unconditional path probabilities `1/4`, not `1/2`.

### 3.3 Fault trees and MOCUS

*Needs:* §§1.1–1.2 and §3.1.

#### 3.3.1 Construction and reusable subsystems

**Definitions.** Use only the `FaultTree` syntax from §3.1. `inter` and `union` accept finite lists of subtrees; their empty cases denote the full and empty events. `compl` supplies complement. XOR is the symmetric difference of two subtree events; NAND and NOR complement an intersection and union. Relabelling maps basic-event labels, while substitution replaces each label by an entire subtree, allowing nested subsystem models without changing the outcome space. A finite voting event is the measurable event that the number of true input predicates lies in a specified interval; the usual `k-out-of-n` event is the lower-threshold specialization.

**Results.** Prove measurability from measurable basic events, constructor semantics, De Morgan identities, relabelling identity/composition, substitution identity and associativity, and interpretation commuting with relabelling and substitution. Prove the voting-event membership equation and impossibility when the upper bound is below the lower bound. Under mutual independence of the **child output events**, prove
> `P(AND(T_1, …, T_n)) = ∏_i P(T_i)`
>
> `P(OR(T_1, …, T_n)) = 1 − ∏_i (1 − P(T_i))`
Obtain NOT, NAND and NOR probabilities by complementation. Derive the OR formula by transporting indexed independence through complements, using Mathlib's independence API rather than a list-specific replacement. Without independence, XOR has probability `P(A) + P(B) − 2P(A ∩ B)`; independence specializes the intersection term to a product. Use Mathlib probability bounds and finite-union/intersection theory rather than introducing a private probability or mutual-independence foundation.

**Assumptions.** All labels denote measurable events in one probability space. Independence of basic labels alone does not justify independence of subtrees sharing labels; repeated occurrences denote the same event. Inhibit/comparator conventions differ across encodings; do not adopt the reference implementation's three-input inhibit formula as a universal definition. Temporal gates and switching semantics remain outside scope. Complemented trees retain event and probability semantics but are not inputs to ordinary MOCUS cutset computation.

*Needs:* §§1.1–1.2 and 3.1; Mathlib `iIndepSet`, finite products and complement probability; [FTA] for static gate terminology. Substitution is a generic syntax operation, not a new reliability concept.

**Checks.** Empty AND/OR probabilities are 1/0. `A ∧ A` denotes `A`, not an independent copy with probability `P(A)^2`. `A XOR A` is empty. Substituting a subsystem in two stages agrees with composed substitution. A vote interval with upper bound below lower bound is empty.

#### 3.3.2 Structural minimal cuts on the same syntax

**Definitions.** `FaultTree.IsPositive` identifies trees built from `basic`, `univ`, `empty`, `inter`, and `union`, excluding `compl`. No second tree type or embedding is introduced. Interpret the same tree on the sample space `Set ι`, assigning label `i` the event `{F | i ∈ F}`; the resulting set `failureAssignments` contains exactly the component-failure assignments producing the top event. A cut `K` is sufficient when every `F ⊇ K` belongs to `failureAssignments`, and it is minimal when no strict subset is sufficient. Labels need decidable equality, not a finite ambient type. Structural minimality quantifies over all failure assignments, independently of which assignments have positive probability.

**Results.** Prove that `failureAssignments` is monotone for positive trees. Implement executable MOCUS expansion on the unified syntax: each row consists of pending trees and accumulated labels; `inter` adds children to a row, `union` branches into alternative rows, `univ` removes a pending tree, `empty` deletes a row, and a basic label is inserted once. Prove termination by a decreasing pending-tree size and row-level preservation of set membership. Remove rows containing a strict-subset row; prove that absorption preserves meaning and is idempotent.

Prove soundness, completeness, and the exact characterization: an output set belongs to `failureAssignments` and no proper subset does. Derive the antichain property, nonmembership of the canonical assignment after deleting any member of an output cut, and the fact that every assignment in `failureAssignments` contains an output cut. Prove equality of `failureAssignments` preserves the output family; derive absorption, repeated-label simplification, and invariance under permutation of finite `inter`/`union` inputs. Minimality must mention the tree: being an antichain alone is insufficient. Output size may be exponential; no polynomial complexity claim is made.

The binary adapter identifies system success with nonmembership of the complement of the working-component set in `failureAssignments`. Reuse the coherent-system roadmap's minimal-cut conventions; only the tree-to-system bridge and algorithm correctness belong here. The current imported modules do not expose a minimal-cut API, so do not claim an existing qualified declaration for it or manufacture a copy under a supplier namespace.

**Assumptions.** MOCUS accepts a `FaultTree` together with a proof of `FaultTree.IsPositive`; trees containing `compl`, including XOR expansions, do not satisfy this predicate. Minimal means inclusion-minimal, not minimum cardinality. Constants are supported without asserting boundary normalization or relevance of every component required by stronger definitions of coherence.

*Needs:* §3.3.1 and §2.2; Mathlib `Set`, `Finset`, subset/strict-subset and well-founded recursion; coherent-system roadmap [C] for the mathematical cut convention; the original MOCUS report [M] and [FTA]. Algorithm correctness and the tree-to-system adapter belong here, not a second abstract cut/path theory.

**Checks.** `A ∨ (A ∧ B)` has only `{A}`. `(A ∨ B) ∧ (A ∨ C)` has `{A}` and `{B, C}`, preserving both minimal cuts despite different cardinalities. `A ∧ A` has only `{A}`. False returns no cuts; true returns the empty cut. A false AND branch contributes no cut.

#### 3.3.3 Top-event quantification and multistate adapters

**Definitions.** For basic failure events `E_i`, the event of a cut `K` is `C_K = ⋂_{i ∈ K} E_i`. Prove measurability and `C_{K ∪ L} = C_K ∩ C_L`. The empty cut denotes the full event.

**Results.** Identify the top event `F` exactly with `⋃_{K ∈ mocus(T)} C_K`. For every output cut, prove
> `P(C_K) ≤ P(F) ≤ Σ_{L ∈ mocus(T)} P(C_L)`
Under mutual independence restricted to the components in `K`, prove `P(C_K) = ∏_{i ∈ K} P(E_i)`. Sum equality requires pairwise disjoint cut events. For overlapping cuts obtain exact probabilities by applying Mathlib finite inclusion–exclusion to this union; intersections of cuts are events of unions of their label sets. Do not treat the sum bound as an exact rare-event formula.

The success adapter negates failure on the complement of the working set and is monotone. For finite labels, feed the resulting family of successful working sets to §2.2's existing binary reliability-polynomial adapter; do not define a second polynomial. Multistate component failures can be measurable below-threshold events from Layer 2. At a fixed time they can be supplied by Layer 5 observations. These are event instantiations, not a claim that binary minimal cuts enumerate multistate minimal state vectors or temporal failure sequences. Threshold events for the same component are generally dependent.

*Needs:* §3.3.2, §1.2, §2.2; Mathlib finite union bounds, disjoint-union probabilities, inclusion–exclusion, and `iIndepSet`. Fixed-time examples use Layer 5 only when instantiated in Layer 6; the static theorem has no process dependency.

**Check.** For independent `A, B, C` of probability `1/2`, `(A ∨ B) ∧ (A ∨ C)` has probability `1/2 + 1/4 − 1/8 = 5/8`, while the cut-sum bound is `3/4`. This detects the incorrect addition of overlapping cuts.

## Layer 4: lifetime and survival adapters

### 4.1 Lifetime events and mean time to failure

**Definitions.** `lifetimeEvent T t` is `{T > t}` for a measurable extended nonnegative lifetime. `meanTimeToFailure` is its extended nonnegative expectation. Finite real-valued lifetimes use `Measure.map` for their laws.

**Results.** Prove measurable and antitone survival events, failure/survival complement identities, law agreement, and
> `E[T] = ∫_0^∞ P(T > t) dt`
Allow infinite expectation. Identify the real-law tail with `1 − cdf(t)`. Import `aliveSet` and its product-law probability theorem for finite binary lifetime systems, rather than redefining coherent lifetimes.

**Assumptions.** Lifetimes are measurable. Real-law adapters require nonnegative, almost surely finite lifetimes. Infinite-lifetime results do not invoke real CDFs via a lossy `toReal` conversion.

*Needs:* §§1.1–1.2; Mathlib `ENNReal`, nonnegative integration, `Mathlib.MeasureTheory.Integral.Layercake`, and `ProbabilityTheory.cdf_eq_real`; `TauCeti.Probability.Reliability.AliveSet`.

**Check.** A lifetime equal to infinity survives every finite time and has infinite MTTF. A lifetime equal to zero fails at zero.

### 4.2 Density, hazard, and rate units

**Results.** Use existing density and hazard reconstruction theorems to express reliability for absolutely continuous finite lifetime laws. Derivative statements hold almost everywhere unless additional pointwise regularity is given. Reuse exponential, geometric, Weibull, and other distribution identities from StandardDistributions as examples, not new distribution definitions. FIT conversion is `10^9` times the rate in failures per hour; include its inverse conversion and nonnegativity.

**Assumptions.** Use the exact supplier hypotheses: absolute continuity/density representation, nonnegative support, and positive survival on the interval of hazard reconstruction. Atoms, including mass at zero, are not silently covered by density formulas.

*Needs:* §4.1; [StandardDistributions][distributions-roadmap]; Mathlib `HasPDF`/`pdf`; `TauCeti.Probability.Hazard`, especially `one_sub_cdf_eq_mul_exp_neg_integral` and `one_sub_cdf_eq_exp_neg_integral_rnDeriv`. [RH] supplies reliability and lifetime terminology.

## Layer 5: dynamic multistate reliability

### 5.1 State processes and fixed-time systems

**Definitions.** `StateProcess Time State` contains a process and measurability at every fixed time. Apply a Layer 2 structure function to a joint component process to obtain the system process. Define `upEvent` and `pointAvailability` using a measurable acceptable-state set.

**Results.** Prove fixed-time measurability, bounds, complement identity, threshold monotonicity, and equality with the static model evaluated at that time. Permit degradation and repair; no temporal independence or absorbing failure assumption is built into the interface.

**Assumptions.** Fixed-time joint measurability. Finite-state process models use the discrete measurable and topological structures.

*Needs:* §§1.1 and 2.1; measurable composition. Existing CTMC or other process constructions can supply observations but are not prerequisites for defining this interface.

### 5.2 Mission events and measurability

**Definitions.** `missionEvent good a b` means acceptable operation at every time in `[a, b]`. `missionReliability` takes an explicit proof of this event's measurability. A general first-failure stopping time is not assumed or constructed.

**Results.** For countable time domains, obtain measurability by countable intersections. For finite discrete state spaces and paths right-continuous at every time for every outcome, prove
> `{ω | ∀ s ∈ [a, b], Y(s, ω) ∈ G}`
> `= {ω | Y(b, ω) ∈ G} ∩ ⋂_{q ∈ ℚ ∩ [a, b)} {ω | Y(q, ω) ∈ G}`
Then derive measurability from the countable representation. Right continuity detects failure at the left endpoint; the separately included terminal observation detects failure exactly at `b`. General state spaces can use the explicit measurable-mission-event interface without asserting this finite-state theorem.

**Assumptions.** `a ≤ b` for the displayed representation. Fixed-time measurability alone does not justify an uncountable intersection. The right-continuity hypothesis is pathwise; almost-sure path regularity needs a separate measurable-null-set treatment.

*Needs:* §5.1; Mathlib `ContinuousWithinAt` on `Ici t`, discrete topology, density/countability of rationals, and measurable countable intersections. This is a reliability-event lemma, not a replacement construction of Skorokhod path space.

### 5.3 Reliability comparison and composition

**Results.** Prove mission-event inclusion under interval expansion and acceptable-set shrinkage, the corresponding probability inequalities, and
> `P(∀ s ∈ [a, b], Y(s) ∈ G) ≤ P(Y(b) ∈ G)`
For series systems, interchange finite component conjunction with mission-time conjunction. Apply product laws to component mission events only under their mutual independence. For parallel systems, a union of component mission events is contained in the system mission event; equality need not hold when components alternate operation.

**Assumptions.** `a ≤ b`, measurable mission events, and explicit independence when factoring probabilities. Independence at each fixed time does not imply independence of entire paths or mission events.

*Needs:* §§5.1–5.2, §1.2 and the event semantics of §3.1.

## Layer 6: interoperability and worked examples

**Definitions and results.** Construct constant processes from static observations and nonrepairable binary processes from extended lifetimes. Prove constant-process mission events equal static success and nonrepairable mission success equals `T > b` on `[a, b]`. Show that measurable joint processes and structure functions agree with the static model at each time. For finite state spaces, provide the right-continuity preservation lemma for a structure function applied to finitely many right-continuous component paths.

**Assumptions.** Nonempty mission intervals and the measurability/path conditions of Layer 5. Arbitrary measurable structure functions on nondiscrete spaces need not preserve right continuity.

*Needs:* Layers 2–5; `TauCeti.Reliability.measureReal_aliveSet_mem` for the existing independent binary lifetime calculation.

**Checks.**

- Two-state specialization agrees with the imported reliability polynomial.
- A two-state component and a three-state component combine through a capacity threshold, including a degraded state.
- A three-level process with levels `2, 0, 2` at times `0, 1, 2` is available at time 2 but fails the mission `[0, 2]` at threshold 1.
- On discrete times 0 and 1, two parallel components alternate up/down. The system succeeds throughout the mission even though neither component does individually.
- A zero-length mission equals its point event; failure exactly at the endpoint fails a closed mission.
- Empty/full events, repeated diagram atoms, MOCUS absorption, and the initiating-event partition exercise the preceding layer conventions.

## Scope and ownership

This roadmap owns measurable static and dynamic reliability adapters, heterogeneous multistate structure-function interfaces, static diagram semantics, MOCUS correctness, and mission-event measurability/comparison results. Generic measure theory, standard distributions, hazard calculus, and binary coherent-system foundations retain their existing owners.

Steady-state availability, renewal-reward theory, dynamic fault-tree gates, standby/switching semantics, CTMC construction, stochastic calculus, inference, and optimization are outside scope. The [Markov chains and renewal processes roadmap](../MarkovChainsAndRenewal/README.md#scope-and-ownership) explicitly excludes renewal-reward theory; it is not cited as supplying an alternating-renewal availability theorem.

## Exact supplier contracts

### From Mathlib

| Need | Supplier |
| --- | --- |
| Real probabilities and laws | `Mathlib.MeasureTheory.Measure.Real`, `Mathlib.MeasureTheory.Measure.Map` |
| Heterogeneous joint observations | `Mathlib.MeasureTheory.Constructions.Pi` |
| Mutual independence | `Mathlib.Probability.Independence.Basic`, `iIndepSet`, `iIndepFun` |
| Conditioning | `Mathlib.Probability.ConditionalProbability`, `ProbabilityTheory.cond` |
| Real-law survival | `Mathlib.Probability.CDF`, `ProbabilityTheory.cdf_eq_real` |
| Densities and expectations | `Mathlib.Probability.Density`; `Mathlib.MeasureTheory.Integral.Layercake` |
| Mission events | Countable measurable intersections, rational density, discrete topology and right continuity |

These are library imports and hypotheses to reuse, not new roadmap targets.

### From Tau Ceti and other roadmaps

| Supplier | Exact use and status |
| --- | --- |
| [CoherentSystem][coherent-api] | Implemented `TauCeti.Reliability.IsCoherent`, `IsMonotoneSystem`, `reliability`, and polynomial theory; consume directly. |
| [AliveSet][alive-api] | Implemented `TauCeti.Reliability.aliveSet`, `mem_aliveSet`, `aliveSet_preimage_singleton`, `measureReal_aliveSet_mem`; consume directly. |
| [Hazard][hazard-api] | Implemented `TauCeti.Probability.one_sub_cdf_eq_mul_exp_neg_integral` and `one_sub_cdf_eq_exp_neg_integral_rnDeriv`; use their exact hypotheses. |
| [AgeingClassesAndCoherentSystems][coherent-roadmap] | Mathematical ownership of binary path/cut/lifetime and ageing theory. Do not describe all its targets as implemented in the two imported reliability modules. |
| [StandardDistributions][distributions-roadmap] | Ownership of distribution definitions, CDFs, densities, moments and hazard examples. |
| [ContinuousTimeMarkovChains][ctmc-roadmap] | Possible supplier of process instances and downstream consumer; its construction theorems are not reimplemented here. |

`Suggested.lean` follows the same six-layer order. Its core interfaces are `ReliabilityModel`, `SystemModel`, `thresholdEvent`, the single set-valued `FaultTree` syntax, relabelling and substitution, voting events, `FaultTree.IsPositive`, executable `mocusExpand`/`minimizeCuts`/`FaultTree.mocus` with correctness stated through `failureAssignments`, the binary reliability-polynomial adapter, `lifetimeEvent`, `meanTimeToFailure`, and `StateProcess` with point and mission events. Supplier theorems may be cited directly rather than duplicated as local targets. Remaining proofs marked `sorry` are specification targets.

### Fault-tree formalization provenance

The user-supplied local `FT_lean4` project is secondary formalization evidence, not a published mathematical reference or an imported dependency. Its `Gates.lean` develops measurable gate semantics, relabelling and substitution, bounded voting events, and AND/OR probability results; `cutsets.lean` develops terminating row expansion, strict-superset removal, minimality, congruence, event decomposition, and cut-probability bounds. Its README identifies the [HOL4 `FT_deep` theory](https://github.com/HOL-Theorem-Prover/HOL/blob/develop/examples/dependability/FT/FT_deepScript.sml) as antecedent. The local README's list of remaining work is not an implementation inventory: `Gates.lean` includes `OR_gate_thm`.

The same local directory also contains `queuing.lean`, a sample-path proof of Little's law. That development does not supply a reliability interface used here: queueing limits, occupancy integrals, and renewal-reward or steady-state availability theory remain outside this roadmap's scope.

These targets are specified independently using existing Tau Ceti and Mathlib interfaces. No license file or repository revision was available in the supplied local directory; copying or integrating that implementation requires establishing permission and provenance first. Published terminology and mathematical references are [FTA] and [M], not local declaration names. No proof-completion claim for this roadmap follows from the reference project's results.

## References

- **[N]** Bent Natvig, *Multistate Systems Reliability Theory with Applications*, Wiley, print edition 2011 (online publication 2010), [doi:10.1002/9780470977088](https://doi.org/10.1002/9780470977088). Source for multistate performance levels and system reliability terminology.
- **[RH]** Marvin Rausand and Arnljot Høyland, *System Reliability Theory: Models, Statistical Methods, and Applications*, 2nd ed., Wiley, 2004, ISBN 978-0-471-47133-2. Source for structure functions, reliability, lifetime models and repairable-system terminology.
- **[M]** J. B. Fussell, E. B. Henry, and N. H. Marshall, *MOCUS: a computer program to obtain minimal sets from fault trees*, report ANCR-1156, August 1974. [Original report record, OSTI 4267950](https://www.osti.gov/biblio/4267950). This is the direct MOCUS algorithm reference.
- **[FTA]** W. E. Vesely, F. F. Goldberg, N. H. Roberts, and D. F. Haasl, *Fault Tree Handbook*, NUREG-0492, U.S. Nuclear Regulatory Commission, 1981. [NRC publication record](https://www.nrc.gov/reading-rm/doc-collections/nuregs/staff/sr0492/index.html). Source for basic/top events, gates and cut sets.
- **[RBD]** IEC 61078:2016, *Reliability block diagrams*. Source for static RBD arrangements.
- **[ETA]** IEC 62502:2010, *Analysis techniques for dependability — Event tree analysis (ETA)*. Source for event-tree branches, sequences and consequences.
- **[C]** [Ageing classes and coherent systems][coherent-roadmap], Tau Ceti roadmap. Mathematical ownership reference; implementation claims are listed separately above.

[coherent-roadmap]: https://github.com/TauCetiProject/TauCetiRoadmap/tree/main/TauCetiRoadmap/AgeingClassesAndCoherentSystems
[distributions-roadmap]: ../StandardDistributions/README.md
[ctmc-roadmap]: ../ContinuousTimeMarkovChains/README.md
[coherent-api]: https://github.com/TauCetiProject/TauCeti/blob/main/TauCeti/Probability/Reliability/CoherentSystem.lean
[alive-api]: https://github.com/TauCetiProject/TauCeti/blob/main/TauCeti/Probability/Reliability/AliveSet.lean
[hazard-api]: https://github.com/TauCetiProject/TauCeti/blob/main/TauCeti/Probability/Hazard.lean
