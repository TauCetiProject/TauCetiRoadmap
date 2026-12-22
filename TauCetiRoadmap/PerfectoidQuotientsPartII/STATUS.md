<!--tauceti-status:v1 {"roadmap":"PerfectoidQuotientsPartII","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2","ts":"2026-12-08T23:35:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer Q5","remaining":"Q5.1: computing the tilt modulo a divisor of p, and uniqueness of Fontaine's map","state":"partial"},{"id":"Layer Q6","remaining":"the tilting equivalence (Q6.1), the rest of Q6.5 and Q6.6, algebraically closed fraction fields (Q6.7), torsion-free presentations (Q6.8)","state":"partial"},{"id":"Layer Q7","remaining":"ind-fppf maps (Q7.1), stability of ind-syntomic maps (Q7.3), glueing flatness (Q7.4), syntomic hypersurfaces (Q7.6)","state":"partial"},{"id":"Layer Q8","remaining":"topological nilpotence detected by continuous valuations (Q8.4), and the Tate-ring form of Q8.1","state":"partial"},{"id":"Layer Q9","state":"untouched"},{"id":"Layer Q10","state":"untouched"}],"readme_sha":"a2f4a7bbaf883f9d8547e5be9808978d10c8426a68483c91738878dfcaf5452e","roadmap":"PerfectoidQuotientsPartII","to_sha":"d5573ad059a8028aea4cb19c15fa53e5197803b2"}-->
# Status: PerfectoidQuotientsPartII

This file documents the status of the PerfectoidQuotientsPartII roadmap up until `d5573ad` (2026-12-08T23:35:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer Q5, the tilting identities and fibre products, is done except for Q5.1. Layer Q6 is partial: the valuation-ring and completeness transfers are proved, but the tilting equivalence, algebraically closed fraction fields and torsion-free presentations are not. Layer Q8 has its tilted valuation and the integral approximation lemma, but not the nilpotence criterion. Layer Q7 has its definitions of syntomic and ind-syntomic maps and the blowup lemma. The André lemma (Q9) and regular local rings (Q10) have not begun.

### Named results

- **The integral approximation lemma** — every element `a` of an integral perfectoid ring has a sharp `a'♯` with `v(a − a'♯) ≤ v(p) · max(v(a'♯), v(ϖ)^{pm})` for all continuous valuations `v` with `v ≤ 1` at once (Česnavičius–Scholze Lemma 2.3.1): [`IsIntegralPerfectoid.exists_approximation`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Integral/Approximation.html#TauCeti.Perfectoid.IsIntegralPerfectoid.exists_approximation).
- **Fibre products of integral perfectoid rings** — if `A ↠ A'` is a surjection of integral perfectoid rings and `B → A'` is any map from an integral perfectoid ring, then `A ×_{A'} B` is integral perfectoid (Česnavičius–Scholze Proposition 2.1.4): [`IsIntegralPerfectoid.pullback`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Integral/Pullback.html#TauCeti.Perfectoid.IsIntegralPerfectoid.pullback).
- **Valuation rings under tilting** — a nonzero integral perfectoid ring is a valuation ring if and only if its tilt is, in any rank, and then the sharp map [matches the value groups](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Integral/ValuationRing.html#PreTilt.valueGroupMap_bijective): [`valuationRing_iff_preTilt`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Integral/ValuationRing.html#TauCeti.Perfectoid.IsIntegralPerfectoid.valuationRing_iff_preTilt).
- **Completeness transfers along tilting** — for `t` in the tilt with `t♯ ∣ p`, the tilt is `t`-adically complete if and only if the ring is `t♯`-adically complete. This is Q6.2 with the hypothesis `t♯ ∣ p` in place of `ϖ♭ ∣ ξ₀`: [`isAdicComplete_preTilt_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Integral/Tilt.html#TauCeti.Perfectoid.IsIntegralPerfectoid.isAdicComplete_preTilt_iff).
- **Torsion of a perfectoid ring and of its tilt** — the sharp map identifies the torsion of the ring with the corresponding torsion of the tilt as `A_inf`-modules (Česnavičius–Scholze (2.1.2.5)): [`PreTilt.torsionByEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Integral/Torsion.html#PreTilt.torsionByEquiv).

### Notable definitions and infrastructure

- **The tilt of a continuous valuation.** [`Valuation.preTilt`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/PreTilt/Valuation.html#Valuation.preTilt) sends `v` to `x ↦ v(x♯)` on any `p`-adically complete ring. It is [continuous](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/PreTilt/Valuation.html#Valuation.isContinuous_preTilt) and natural in ring maps. The approximation lemma is proved with it.
- **Syntomic and ind-syntomic maps.** [`IsSyntomic`](https://taucetiproject.org/docs/TauCeti/RingTheory/Syntomic/Basic.html#TauCeti.Algebra.IsSyntomic) and [`IsIndSyntomic`](https://taucetiproject.org/docs/TauCeti/RingTheory/Syntomic/IndSyntomic.html#TauCeti.Algebra.IsIndSyntomic) are the notions in which the André lemma is stated.
- **Untilting a distinguished quotient.** [`Ideal.equivPreTiltQuotient`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Integral/Untilt.html#Ideal.equivPreTiltQuotient) identifies the tilt of `W(S)/I` with `S`, and the quotient by a distinguished `ξ` is [integral perfectoid](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Integral/Untilt.html#WittVector.IsDistinguished.isIntegralPerfectoid_quotient). This is the object-level half of Q6.1 and the construction that Q6.8 needs.

### Roadmap coverage

- **Q5: done except Q5.1.** Q5.2–Q5.7 are proved, Q5.7 through a more general glueing along a reduced quotient. The supplied material does not establish Q5.1, which computes the tilt modulo a divisor of `p` and proves that `θ` is unique.
- **Q6: partial.** Q6.2–Q6.4 are done. Q6.5 and Q6.6 have their first assertions and Q6.1 its object-level half. Q6.7 and Q6.8 are missing.
- **Q7: partial.** Q7.5 is done. For Q7.2, both definitions and the syntomic API landed, and ind-syntomic maps are shown to be flat and to include syntomic ones. Q7.2 still lacks the link to ind-fppf maps, and Q7.1, Q7.3, Q7.4 and Q7.6 are missing.
- **Q8: partial.** Q8.2 and Q8.3 are done. Q8.1 is proved in the element-adic form; beyond the criteria Tau Ceti already had, the supplied material does not establish the Tate-ring form through a topologically nilpotent unit. Q8.4 is missing.
- **Q9 and Q10: untouched.**

## The frontier

- **Topological nilpotence via valuations (Q8.4).** This is the last theorem of Q8. Per the README, the forward direction and the integrality step are already in Tau Ceti. What remains is the valuation-ring construction, the rank-one coarsening, and the Tate-ring form of Q8.1.
- **Ind-fppf maps and stability (Q7.1, Q7.3).** Now that the definitions exist, what remains is ind-fppf maps, the filtered-colimit characterisations, and stability under composition, base change, products and colimits.
- **Glueing flatness and syntomic hypersurfaces (Q7.4, Q7.6).** Both are self-contained commutative algebra, and neither has started.
- **Algebraically closed fraction fields and torsion-free presentations (Q6.7, Q6.8).** Q6.7 needs the rest of Q6.6. Q6.8 still needs the completion results of PerfectoidQuotients §0.6.
- **Q5.1, the tilting equivalence (Q6.1) and beyond.** The README calls Q6.1 not statable at the pins because the tilt is not a functor there. Tau Ceti's functorial [`PreTilt.map`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/PreTilt/Map.html#PreTilt.map) may now make it statable. The André lemma (Q9) waits on Q6.8, Q7 and Q8.4, and Q10 on Q9's inputs and PerfectoidSpaces.
