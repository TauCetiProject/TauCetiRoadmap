<!--tauceti-status:v1 {"roadmap":"PruferDomains","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"}],"readme_sha":"fceaec9041d31dcf75f33fc5f7b7baf3118c6cdcad338e8fbd9e41f58219e6b3","roadmap":"PruferDomains","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: PruferDomains

This file documents the status of the PruferDomains roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Every milestone in the roadmap is proved: the definition and local characterization, all four ideal-theoretic characterizations, flatness and projectivity of torsion-free modules, the overring characterization and Krull's theorem on integral closures. All four layers are done.

### Named results

- **The local characterization of Prüfer domains**: a domain is Prüfer exactly when its localization at every prime ideal is a valuation ring, and exactly when its localization at every maximal ideal is one. Every later layer uses it ([`isPruferDomain_tfae_valuationRing_localization`](https://taucetiproject.org/docs/TauCeti/RingTheory/PruferDomain/Localization.html#TauCeti.isPruferDomain_tfae_valuationRing_localization)).
- **The content formula**: a domain is Prüfer exactly when `c(fg) = c(f) c(g)` for all polynomials over it. This turns Mathlib's inclusion into an equality ([`isPruferDomain_iff_contentIdeal_mul`](https://taucetiproject.org/docs/TauCeti/RingTheory/PruferDomain/Content.html#TauCeti.isPruferDomain_iff_contentIdeal_mul)).
- **Finitely generated torsion-free modules are projective**: a domain is Prüfer exactly when every finitely generated torsion-free module is projective ([`isPruferDomain_iff_projective_of_finite_isTorsionFree`](https://taucetiproject.org/docs/TauCeti/RingTheory/PruferDomain/Projective.html#TauCeti.isPruferDomain_iff_projective_of_finite_isTorsionFree)). It sits beside the flatness characterization, [`isPruferDomain_tfae_flat`](https://taucetiproject.org/docs/TauCeti/RingTheory/PruferDomain/Flat.html#TauCeti.isPruferDomain_tfae_flat). In both, the forward direction is an instance for modules in any universe.
- **The overring characterization**: a domain is Prüfer exactly when every ring between it and its fraction field is Prüfer, and exactly when every such ring is integrally closed ([`isPruferDomain_tfae_overring`](https://taucetiproject.org/docs/TauCeti/RingTheory/PruferDomain/Overring.html#TauCeti.isPruferDomain_tfae_overring)).
- **Krull's theorem**: the integral closure of a Prüfer domain in an integrally closed domain into which it maps injectively is Prüfer. This includes the roadmap's case of an algebraic extension of the fraction field ([`isPruferDomain_integralClosure`](https://taucetiproject.org/docs/TauCeti/RingTheory/PruferDomain/Overring.html#TauCeti.isPruferDomain_integralClosure)). It is an instance, and it sits beside the more general statement that [an integrally closed domain algebraic over a Prüfer domain is Prüfer](https://taucetiproject.org/docs/TauCeti/RingTheory/PruferDomain/Overring.html#TauCeti.IsPruferDomain.of_isAlgebraic).

### Notable definitions and infrastructure

- **Prüfer domains** ([`IsPruferDomain`](https://taucetiproject.org/docs/TauCeti/RingTheory/PruferDomain/Basic.html#TauCeti.IsPruferDomain)) form a class: every nonzero finitely generated ideal is invertible. Instance search makes Bézout and Dedekind domains Prüfer, and makes Prüfer domains integrally closed. It also turns their localizations at primes into valuation rings. This is how the later layers reach valuation-ring arguments without restating hypotheses.
- **Kaplansky's criterion** ([`isInteger_or_isInteger_inv_of_aeval_eq_zero`](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/ValuationRing/Criterion.html#IsIntegrallyClosed.isInteger_or_isInteger_inv_of_aeval_eq_zero)): in an integrally closed local domain, a root `x` of a polynomial with a unit coefficient has `x` or `x⁻¹` in the ring. This is milestone 4.1, and it drives both the overring characterization and Krull's theorem.
- **Finitely generated flat ideals of local rings are principal** ([`Ideal.FG.isPrincipal_of_flat_of_isLocalRing`](https://taucetiproject.org/docs/TauCeti/RingTheory/LocalRing/Module.html#Ideal.FG.isPrincipal_of_flat_of_isLocalRing)). This is the local step behind the converses of both module-theoretic characterizations.

### Roadmap coverage

All four layers are done. Layer 1 (1.1 to 1.4) and Layer 2 (2.1 to 2.4) were finished earlier. Layer 3 is now complete: 3.2 is stated for Prüfer domains, and its converse only needs ideals with two generators to be [projective](https://taucetiproject.org/docs/TauCeti/RingTheory/PruferDomain/Projective.html#TauCeti.IsPruferDomain.of_forall_projective_span_pair). Layer 4 is complete too. 4.2 and 4.3 are assembled for general Prüfer domains, and the Lean form of 4.3 is more general than the README's: the integral closure may be taken in any integrally closed domain, not only an algebraic field extension (TauCeti#57268).

## The frontier

- **No roadmap milestone remains.** Every named target of Layers 1 to 4 is in the tree under the name the README gives it.
- **The README's Checks**: one of the counterexamples is in the tree, namely that [`ℚ` is not a projective `ℤ`-module](https://taucetiproject.org/docs/TauCeti/Algebra/Module/Projective/Rat.html#TauCeti.not_projective_int_rat). A search did not find the others: that `(2, x)` in `ℤ[x]` is torsion-free and not flat, and that `k[t², t³]` and `ℤ[2i]` are not integrally closed and have non-invertible ideals. They are illustrations, not milestones.
- **Reconciling the earlier special cases**: Krull's theorem was first proved here over [valuation rings](https://taucetiproject.org/docs/TauCeti/RingTheory/Valuation/Integral/Prufer.html#ValuationSubring.preValuationRing_atPrime_integralClosure) and, for separable extensions, over [Dedekind domains](https://taucetiproject.org/docs/TauCeti/RingTheory/DedekindDomain/Prufer.html#IsIntegralClosure.preValuationRing_atPrime). Both are phrased as "localizations at primes are valuation rings" rather than through `IsPruferDomain`. With the local characterization they can now be read as cases of the general theorem. Restating them through the class would let the neighbouring roadmaps that use Prüfer domains in the local sense reach the results of this roadmap directly.
