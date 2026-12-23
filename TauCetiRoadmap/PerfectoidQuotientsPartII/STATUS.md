<!--tauceti-status:v1 {"roadmap":"PerfectoidQuotientsPartII","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer Q5","remaining":"Q5.1: computing the tilt modulo a divisor of p, and uniqueness of Fontaine's map","state":"partial"},{"id":"Layer Q6","remaining":"Q6.1 as an equivalence, the valuation-topology half of Q6.5, the rest of Q6.6, Q6.7 and Q6.8","state":"partial"},{"id":"Layer Q7","remaining":"ind-fppf maps (Q7.1), stability of ind-fppf and ind-syntomic maps (Q7.3), glueing flatness along a nonzerodivisor (Q7.4)","state":"partial"},{"id":"Layer Q8","remaining":"topological nilpotence detected by continuous valuations (Q8.4), and the Tate-ring form of Q8.1","state":"partial"},{"id":"Layer Q9","state":"untouched"},{"id":"Layer Q10","state":"untouched"}],"readme_sha":"957530817ddbb87d5840c4f0e0ee5bdd3ea40ae1daab1e20d985cfa49ac265c2","roadmap":"PerfectoidQuotientsPartII","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: PerfectoidQuotientsPartII

This file documents the status of the PerfectoidQuotientsPartII roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer Q5, the tilting identities and fibre products, is done except for Q5.1. Layers Q6, Q7 and Q8 are each partial. Q7 now has its three commutative-algebra inputs except the glueing of flatness, but none of its ind-fppf theory. Q6 lacks the packaged tilting equivalence, algebraically closed fraction fields and torsion-free presentations, and Q8 lacks the nilpotence criterion. The André lemma (Q9) and regular local rings (Q10) have not begun.

### Named results

- **The integral approximation lemma** — every element `a` of an integral perfectoid ring has a sharp `a'♯` with `v(a − a'♯) ≤ v(p) · max(v(a'♯), v(ϖ)^{pm})` for all continuous valuations `v ≤ 1` at once (Česnavičius–Scholze Lemma 2.3.1): [`IsIntegralPerfectoid.exists_approximation`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Integral/Approximation.html#TauCeti.Perfectoid.IsIntegralPerfectoid.exists_approximation).
- **Fibre products of integral perfectoid rings** — if `A ↠ A'` is a surjection of integral perfectoid rings and `B → A'` any map from an integral perfectoid ring, then `A ×_{A'} B` is integral perfectoid (Česnavičius–Scholze Proposition 2.1.4): [`IsIntegralPerfectoid.pullback`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Integral/Pullback.html#TauCeti.Perfectoid.IsIntegralPerfectoid.pullback).
- **Valuation rings under tilting** — a nonzero integral perfectoid ring is a valuation ring if and only if its tilt is, in any rank, and then the sharp map [matches the value groups](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Integral/ValuationRing.html#PreTilt.valueGroupMap_bijective): [`valuationRing_iff_preTilt`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Integral/ValuationRing.html#TauCeti.Perfectoid.IsIntegralPerfectoid.valuationRing_iff_preTilt).
- **Tilting is fully faithful over an integral perfectoid base** — algebra maps between integral perfectoid algebras over a nonzero integral perfectoid ring correspond to maps of their tilts, which is the morphism half of Q6.1: [`PreTilt.algHomEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Integral/FullyFaithful.html#PreTilt.algHomEquiv).
- **Fibrewise nonzero hypersurfaces are syntomic** — if `g ∈ R[x₀, …, xₙ]` is nonzero in every fibre, then `R[x]/(g)` is standard syntomic of relative dimension `n`, and so is `R[T, X]/(ϖX − q)` for monic `q` (Stacks 10.136.13): [`quotient_span_singleton_of_map_ne_zero`](https://taucetiproject.org/docs/TauCeti/RingTheory/Syntomic/Hypersurface.html#TauCeti.Algebra.IsStandardSyntomicOfRelativeDimension.quotient_span_singleton_of_map_ne_zero).

### Notable definitions and infrastructure

- **The tilt of a continuous valuation.** [`Valuation.preTilt`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/PreTilt/Valuation.html#Valuation.preTilt) sends `v` to `x ↦ v(x♯)` on any `p`-adically complete ring. It is continuous and natural in ring maps, and the approximation lemma is proved with it.
- **Syntomic and ind-syntomic maps.** [`IsSyntomic`](https://taucetiproject.org/docs/TauCeti/RingTheory/Syntomic/Basic.html#TauCeti.Algebra.IsSyntomic) and [`IsIndSyntomic`](https://taucetiproject.org/docs/TauCeti/RingTheory/Syntomic/IndSyntomic.html#TauCeti.Algebra.IsIndSyntomic) are the notions in which the André lemma is stated. Syntomic maps are flat, finitely presented and stable under base change and composition.
- **Untilting a distinguished quotient.** [`Ideal.equivPreTiltQuotient`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Integral/Untilt.html#Ideal.equivPreTiltQuotient) identifies the tilt of `W(S)/I` with `S`, and the quotient by a distinguished `ξ` [is integral perfectoid](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Integral/Untilt.html#WittVector.IsDistinguished.isIntegralPerfectoid_quotient). This is the object half of Q6.1 and the construction Q6.8 needs.

### Roadmap coverage

- **Q5: done except Q5.1.** Q5.2–Q5.7 are proved. The tree index shows nothing computing the tilt modulo a divisor `ϖ` of `p` or proving that `θ` is unique.
- **Q6: partial.** Q6.2–Q6.4 are done. Q6.5 has its `a`-adic assertion, [localizations of complete valuation rings are complete](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/ValuationRing/AdicComplete.html#TauCeti.ValuationRing.isAdicComplete_of_isLocalization_atPrime), but not the valuation-topology one. Q6.6 has its first assertion. Q6.1 has the untilt construction and full faithfulness but is not stated as an equivalence. Q6.7 and Q6.8 are missing.
- **Q7: partial.** Q7.5 and Q7.6 are done. Q7.2 has both definitions and the syntomic API, and ind-syntomic maps are flat and include the syntomic ones. The link to ind-fppf maps is still missing. Q7.1, Q7.3 and Q7.4 are missing.
- **Q8: partial.** Q8.2 and Q8.3 are done, and Q8.1 is proved in the element-adic form. The form for a topologically nilpotent unit of a Tate ring is not established, and Q8.4 is missing.
- **Q9 and Q10: untouched.**

## The frontier

- **Topological nilpotence via valuations (Q8.4).** Tau Ceti already has the forward direction, [`lt_one_of_isTopologicallyNilpotent`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Continuous/TopologicallyNilpotent.html#Valuation.IsContinuous.lt_one_of_isTopologicallyNilpotent), and the [integrality step](https://taucetiproject.org/docs/TauCeti/RingTheory/Huber/Continuous/ValuativeCriterion.html#TauCeti.Huber.isIntegral_of_forall_continuous_valuation_le_one). What remains is the dominating-valuation-ring construction, the rank-one coarsening and the Tate-ring form of Q8.1.
- **Glueing flatness along a nonzerodivisor (Q7.4).** This is self-contained commutative algebra with no noetherian hypothesis. The local flatness criterion already in Tau Ceti is the noetherian one and does not cover it.
- **Ind-fppf maps and stability (Q7.1, Q7.3).** What remains is ind-fppf maps, the filtered-colimit characterisations, and stability under composition, base change, products and colimits. The hypersurfaces of Q7.6 are ready to become the syntomic stages of the André extension once filtered colimits of syntomic algebras are handled.
- **The tilting equivalence and its consequences (Q6.1, Q6.6, Q6.7).** Both halves of Q6.1 exist, so what remains is assembling them into an equivalence over `A` with the `ξ₀`-completeness condition. The rest of Q6.6 and then Q6.7 build on it.
- **Torsion-free presentations (Q6.8) and Q5.1.** Q6.8 still needs the completion results of PerfectoidQuotients §0.6. The André lemma (Q9) waits on Q6.8, Q7 and Q8.4, and Q10 waits on Q9's inputs and PerfectoidSpaces.
