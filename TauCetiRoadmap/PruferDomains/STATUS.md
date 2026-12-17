<!--tauceti-status:v1 {"roadmap":"PruferDomains","to_sha":"844a816956a453f61f7275f80c1c70fd396a822f","ts":"2026-12-14T00:41:32Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","remaining":"3.2 as an equivalence for Prüfer domains; the forward direction exists for rings with invertible f.g. ideals in the total fraction ring","state":"partial"},{"id":"Layer 4","remaining":"assemble the overring characterization 4.2 and Krull's theorem 4.3 for general Prüfer domains; 4.1 is done","state":"partial"}],"readme_sha":"fceaec9041d31dcf75f33fc5f7b7baf3118c6cdcad338e8fbd9e41f58219e6b3","roadmap":"PruferDomains","to_sha":"844a816956a453f61f7275f80c1c70fd396a822f"}-->
# Status: PruferDomains

This file documents the status of the PruferDomains roadmap up until `844a816` (2026-12-14T00:41:32Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layers 1 and 2 are done: the local characterization and all four ideal-theoretic characterizations are proved. Layer 3 is done except for the projectivity equivalence 3.2. Layer 4 has its key lemma and most of its local arguments, but neither the overring characterization nor Krull's theorem has been stated for Prüfer domains.

### Named results

- **The local characterization of Prüfer domains**: a domain is Prüfer exactly when its localization at every prime ideal is a valuation ring, and exactly when its localization at every maximal ideal is one ([`isPruferDomain_tfae_valuationRing_localization`](https://taucetiproject.org/docs/TauCeti/RingTheory/PruferDomain/Localization.html#TauCeti.isPruferDomain_tfae_valuationRing_localization)).
- **Dedekind domains are the Noetherian Prüfer domains**: this places the classical Dedekind theory inside the Prüfer setting ([`isDedekindDomain_iff_isPruferDomain_and_isNoetherianRing`](https://taucetiproject.org/docs/TauCeti/RingTheory/PruferDomain/Dedekind.html#TauCeti.isDedekindDomain_iff_isPruferDomain_and_isNoetherianRing)).
- **The content formula**: a domain is Prüfer exactly when `c(fg) = c(f) c(g)` for all polynomials over it, which turns Mathlib's inclusion into an equality ([`isPruferDomain_iff_contentIdeal_mul`](https://taucetiproject.org/docs/TauCeti/RingTheory/PruferDomain/Content.html#TauCeti.isPruferDomain_iff_contentIdeal_mul)).
- **Torsion-free modules are flat**: a domain is Prüfer exactly when every torsion-free module is flat, and exactly when every finitely generated ideal is ([`isPruferDomain_tfae_flat`](https://taucetiproject.org/docs/TauCeti/RingTheory/PruferDomain/Flat.html#TauCeti.isPruferDomain_tfae_flat)). The forward direction holds in any universe, as an instance.
- **Kaplansky's criterion**: in an integrally closed local domain, a root `x` of a polynomial with a unit coefficient satisfies `x ∈ R` or `x⁻¹ ∈ R` ([`isInteger_or_isInteger_inv_of_aeval_eq_zero`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/ValuationRing/Criterion.html#IsIntegrallyClosed.isInteger_or_isInteger_inv_of_aeval_eq_zero)). This is the roadmap's lemma 4.1.

### Notable definitions and infrastructure

- **Prüfer domains** ([`IsPruferDomain`](https://taucetiproject.org/docs/TauCeti/RingTheory/PruferDomain/Basic.html#TauCeti.IsPruferDomain)) are a class: every nonzero finitely generated ideal is invertible. Instances make Bézout and Dedekind domains Prüfer, and make localizations of a Prüfer domain at primes into valuation rings automatically. Every later layer uses this to reach valuation rings.
- **Finitely generated flat ideals of local rings are principal** ([`Ideal.FG.isPrincipal_of_flat_of_isLocalRing`](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/Module.html#Ideal.FG.isPrincipal_of_flat_of_isLocalRing)). This is the local step behind the converse of 3.1.
- **Overrings and valuation rings** ([`valuationRing_of_forall_isIntegrallyClosed`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/ValuationRing/Overring.html#TauCeti.valuationRing_of_forall_isIntegrallyClosed)): a local domain whose overrings are all integrally closed is a valuation ring. Alongside it, [every overring is integrally closed](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/ValuationRing/Overring.html#TauCeti.isIntegrallyClosed_of_forall_valuationRing_localizationAtPrime) when all localizations at primes are valuation rings. These are the two halves of 4.2.

### Roadmap coverage

- **Layer 1** (1.1 to 1.4) is done.
- **Layer 2** (2.1 to 2.4) is done: cancellation, distributivity, `(I + J)(I ∩ J) = IJ` and the content formula are each proved as characterizations.
- **Layer 3** is partial. 3.1 is done. For 3.2, two pieces exist:
  - [finitely generated torsion-free modules are projective](https://taucetiproject.org/docs/TauCeti/RingTheory/FractionalIdeal/FiniteProjective.html#TauCeti.projective_of_finite_isTorsionFree_of_isUnit_fg_ideals) over any ring whose nonzero finitely generated ideals are invertible in the total fraction ring;
  - [nonzero projective fractional ideals are invertible](https://taucetiproject.org/docs/TauCeti/RingTheory/FractionalIdeal/Projective.html#FractionalIdeal.isUnit_of_projective).

  The equivalence stated for Prüfer domains is not there yet.
- **Layer 4** is partial.
  - 4.1 is done, as Kaplansky's criterion.
  - 4.2 has its local ingredients but no assembled characterization of Prüfer domains by overrings.
  - 4.3 is proved only in special cases: the integral closure is Prüfer when the base is [a valuation ring](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Integral/Prufer.html#ValuationSubring.preValuationRing_atPrime_integralClosure) (any algebraic extension) or [a Dedekind domain](https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/Prufer.html#IsIntegralClosure.preValuationRing_atPrime) (separable algebraic extensions). These results are stated as "localizations at primes are valuation rings", not through `IsPruferDomain`.

## The frontier

- **Projectivity of finitely generated torsion-free modules (3.2)**: what remains is the Prüfer-named equivalence. The forward direction needs a bridge from `IsPruferDomain` to the total-fraction-ring hypothesis of the existing theorem. The converse is projective ⇒ flat, followed by 3.1.
- **The overring characterization (4.2)**: what remains is the three-way equivalence: Prüfer, every overring Prüfer, every overring integrally closed. The local arguments for all three implications are present, including the [prime-of-an-overring step](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/ValuationRing/Overring.html#Ideal.valuationRing_localizationAtPrime_of_under). They need to be combined with the local characterization.
- **Krull's theorem (4.3)**: what remains is the general statement that the integral closure of a Prüfer domain in an algebraic extension of its fraction field is Prüfer. The local step, that [an integrally closed local domain algebraic over a valuation ring is a valuation ring](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/ValuationRing/Criterion.html#ValuationRing.of_isAlgebraic), is already proved, so this looks like assembly, together with the localization of the base at the contracted prime.
