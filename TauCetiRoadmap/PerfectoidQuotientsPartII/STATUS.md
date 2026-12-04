<!--tauceti-status:v1 {"roadmap":"PerfectoidQuotientsPartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer Q5","remaining":"Q5.1: computing the tilt modulo a divisor of p, and uniqueness of Fontaine's map, are not established in the supplied material","state":"partial"},{"id":"Layer Q6","remaining":"the tilting equivalence (Q6.1), the rest of Q6.5 and Q6.6, algebraically closed fraction fields (Q6.7), torsion-free presentations (Q6.8)","state":"partial"},{"id":"Layer Q7","remaining":"ind-fppf and ind-syntomic maps and their stability (Q7.1-Q7.3), glueing flatness (Q7.4), syntomic hypersurfaces (Q7.6)","state":"partial"},{"id":"Layer Q8","state":"untouched"},{"id":"Layer Q9","state":"untouched"},{"id":"Layer Q10","state":"untouched"}],"readme_sha":"a29a16866eaee53ac23052922fe3ab777261a4c1867c7fc61a8d3fbe3f027e9d","roadmap":"PerfectoidQuotientsPartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: PerfectoidQuotientsPartII

This file documents the status of the PerfectoidQuotientsPartII roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer Q5, the commutative algebra of integral perfectoid rings, is done except for Q5.1, whose two statements the supplied material does not establish. Its summit, fibre products, is proved. Layer Q6 is partial. It has the valuation-ring and completeness transfers of Česnavičius–Scholze Proposition 2.1.9, but not the tilting equivalence, algebraically closed fraction fields or torsion-free presentations. Layer Q7 has only its blowup-algebra lemma. Q8–Q10 (continuous valuations, the André lemma and regular local rings) have not begun.

### Named results

- **Fibre products of integral perfectoid rings** — if `A ↠ A'` is a surjection of integral perfectoid rings and `B → A'` is any map from an integral perfectoid ring, then `A ×_{A'} B` is integral perfectoid (Česnavičius–Scholze Proposition 2.1.4): [`IsIntegralPerfectoid.pullback`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Integral/Pullback.html#TauCeti.Perfectoid.IsIntegralPerfectoid.pullback).
- **Valuation rings under tilting** — a nonzero integral perfectoid ring is a valuation ring if and only if its tilt is, with no assumption on the rank: [`valuationRing_iff_preTilt`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Integral/ValuationRing.html#TauCeti.Perfectoid.IsIntegralPerfectoid.valuationRing_iff_preTilt).
- **Value groups under tilting** — for such a valuation ring, the sharp map induces an order-preserving bijection `Frac(A♭)ˣ/(A♭)ˣ ≅ Frac(A)ˣ/Aˣ`: [`PreTilt.valueGroupMap_bijective`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Integral/ValuationRing.html#PreTilt.valueGroupMap_bijective).
- **Completeness transfers along tilting** — for `t` in the tilt with `t♯ ∣ p`, the tilt is `t`-adically complete if and only if the ring is `t♯`-adically complete. This is the roadmap's Q6.2 headline, with the hypothesis `t♯ ∣ p` in place of `ϖ♭ ∣ ξ₀`: [`isAdicComplete_preTilt_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Integral/Tilt.html#TauCeti.Perfectoid.IsIntegralPerfectoid.isAdicComplete_preTilt_iff).
- **Torsion of a perfectoid ring and of its tilt** — the torsion of the ring and the corresponding torsion of the tilt are isomorphic as `A_inf`-modules via the sharp map, so torsion-freeness transfers in both directions (Česnavičius–Scholze (2.1.2.5)): [`PreTilt.torsionByEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Integral/Torsion.html#PreTilt.torsionByEquiv).

### Notable definitions and infrastructure

- **Functoriality of the tilt.** [`PreTilt.map`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/PreTilt/Map.html#PreTilt.map) gives a map of tilts for any ring map, with identity and composition laws, and is natural for the sharp map and for [Fontaine's map](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/PreTilt/Map.html#WittVector.theta_natural_comp). The analysis of `A_inf` of a surjection and the fibre-product theorem both depend on it.
- **Tilts and `A_inf` of fibre products.** [`PreTilt.pullbackEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/PreTilt/Pullback.html#PreTilt.pullbackEquiv) and [`PreTilt.wittVectorPullbackEquiv`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/PreTilt/Pullback.html#PreTilt.wittVectorPullbackEquiv) identify these with fibre products of tilts and of `A_inf`, compatibly with `θ`. Products have the same identifications, so this covers all of Q5.2.
- **Untilting a distinguished quotient.** [`Ideal.equivPreTiltQuotient`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Integral/Untilt.html#Ideal.equivPreTiltQuotient) identifies the tilt of `W(S)/I` with `S`. For distinguished `ξ` the quotient is [integral perfectoid](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Integral/Untilt.html#WittVector.IsDistinguished.isIntegralPerfectoid_quotient). This is the object-level half of the relative tilting equivalence and the construction that Q6.8 needs.

### Roadmap coverage

- **Q5: done except Q5.1.**
  - Q5.2–Q5.6 are proved: tilts of products and fibre products, the tilt [modulo `t`](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Integral/Tilt.html#PreTilt.quotientSpanEquiv), torsion transfer, `A_inf` of a surjection, and fibre products.
  - Q5.7 is covered by a more general [glueing along a reduced quotient](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Integral/Glueing.html#TauCeti.Perfectoid.IsIntegralPerfectoid.pullback_quotient_radical).
  - Q5.1 is not established in the supplied material: computing the tilt modulo a divisor `ϖ` of `p`, and the uniqueness of `θ`.
- **Q6: partial.**
  - Done: Q6.2, Q6.3 and Q6.4.
  - Started: Q6.5 and Q6.6 have their first assertions, [completeness of localized complete valuation rings](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/ValuationRing/AdicComplete.html#TauCeti.ValuationRing.isAdicComplete_of_isLocalization_atPrime) and [perfectoidness of localized perfectoid valuation rings](https://taucetiproject.org/docs/TauCeti/RingTheory/Perfectoid/Integral/Localization.html#TauCeti.Perfectoid.IsIntegralPerfectoid.of_isLocalization_atPrime). Q6.1 has its object-level half.
  - Missing: Q6.7 and Q6.8.
- **Q7: partial.** Only Q7.5 is done: the [affine blowup algebra of a regular pair](https://taucetiproject.org/docs/TauCeti/RingTheory/Ideal/AffineBlowup/RegularPair.html#Ideal.adjoinRootEquivAffineBlowup) is `R[X]/(aX − g)`.
- **Q8, Q9 and Q10: untouched.**

## The frontier

- **Algebraically closed fraction fields (Q6.7).** This needs the rest of Q6.6: the localization at the height-one prime is a perfectoid field and its tilt is the localization of the tilt. With that in place, PerfectoidSpaces P3.7 concludes the proof.
- **Torsion-free presentations (Q6.8).** All three theorems remain. The untilting of distinguished quotients is now available. The rest of the construction still needs the completion results of PerfectoidQuotients §0.6.
- **Ind-fppf and ind-syntomic maps (Q7.1–Q7.4, Q7.6).** This is general commutative algebra that does not depend on Q5–Q6. `IsSyntomic` and `IsIndSyntomic` still have to be defined, on top of StableReduction Layer 1.
- **Continuous valuations (Q8).** The layer is untouched: the tilted valuation, the integral approximation lemma and the valuative nilpotence criterion. It needs only Q5 and existing Tau Ceti valuation theory, so it is ready to start.
- **Q5.1 and the relative tilting equivalence (Q6.1).** The README called Q6.1 not statable because the tilt was not a functor at the pins. The functoriality through `PreTilt.map` may now make it statable. The André lemma (Q9) and Q10 wait on Q6.8, Q7 and Q8.
