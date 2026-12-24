<!--tauceti-status:v1 {"roadmap":"DirectSummandsAndBigCohenMacaulay","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a","ts":"2026-12-19T06:57:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"completion to balanced modules (0.5), the splitting obstruction (0.7), the general completion and discriminant steps of 0.8","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"splitting modulo p^m over W(k)[[T]] (2.2) and André's theorem (2.3)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"balanced and double-sequence forms of 4.3, almost Cohen–Macaulay algebras (4.1) and 4.5's statement, the existence theorems 4.6–4.12","state":"partial"},{"id":"Layer 5","remaining":"the direct summand theorem (5.1), flat domination (5.3), R to R+ splitting (5.4), the monomial theorem (5.5)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"559ed05c0d136c4550e84edfb8122fb6ee0f528d7bf7aa0cf4e4225797b9e501","roadmap":"DirectSummandsAndBigCohenMacaulay","to_sha":"9c8134debbbd9deaa4c9e0b0bf056a122a438d8a"}-->
# Status: DirectSummandsAndBigCohenMacaulay

This file documents the status of the DirectSummandsAndBigCohenMacaulay roadmap up until `9c8134d` (2026-12-19T06:57:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done, so the direct summand theorem holds for every regular ring of characteristic p. It also holds over ℚ through trace splittings, and in dimension at most two. Layer 0 is mostly built. Layer 4 now has Hochster's criterion for a single ring, though the big Cohen–Macaulay algebras it gives are not yet balanced. Neither mixed-characteristic proof (Layers 2 and 3) is complete, and the general theorem, pure subrings and derived splinters are still open.

### Named results

- **The direct summand theorem in characteristic p**: every Noetherian regular ring of prime characteristic is a splinter ([`Splinter.of_isRegularRing`](https://taucetiproject.org/docs/TauCeti/RingTheory/Splinter/Frobenius.html#TauCeti.Splinter.of_isRegularRing)).
- **The direct summand theorem in dimension at most two**: every regular ring of dimension at most two is a splinter, because the reflexive hull of a finite extension domain is free ([`Splinter.of_isRegularRing_of_ringKrullDim_le_two`](https://taucetiproject.org/docs/TauCeti/RingTheory/SplitAlgebra/DimensionTwo.html#TauCeti.Splinter.of_isRegularRing_of_ringKrullDim_le_two)).
- **The trace splitting in characteristic zero**: over an integrally closed domain containing ℚ, the divided trace splits every finite algebra with injective structure map ([`SplitAlgebra.of_injective_of_algebraRat`](https://taucetiproject.org/docs/TauCeti/RingTheory/SplitAlgebra/Trace.html#TauCeti.SplitAlgebra.of_injective_of_algebraRat)).
- **Hochster's criterion for big Cohen–Macaulay algebras**: for a system of parameters of a Noetherian local ring, an algebra maps to one on which the parameters are regular exactly when no sequence of algebra modifications of it is bad ([`IsSystemOfParameters.exists_algHom_isRegular_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/CohenMacaulay/ModificationCriterion.html#TauCeti.IsSystemOfParameters.exists_algHom_isRegular_iff)). In particular, a ring with no bad sequence [has a big Cohen–Macaulay algebra](https://taucetiproject.org/docs/TauCeti/RingTheory/CohenMacaulay/ModificationCriterion.html#TauCeti.IsSystemOfParameters.exists_isBigCohenMacaulay).
- **Faithful flatness of balanced big Cohen–Macaulay modules**: over a regular local ring, every balanced big Cohen–Macaulay module is faithfully flat, finite or not ([`IsBalancedBigCohenMacaulay.faithfullyFlat`](https://taucetiproject.org/docs/TauCeti/RingTheory/RegularLocalRing/BigCohenMacaulay.html#Module.IsBalancedBigCohenMacaulay.faithfullyFlat)).

### Notable definitions and infrastructure

- **Splinters** ([`Splinter`](https://taucetiproject.org/docs/TauCeti/RingTheory/Splinter/Basic.html#TauCeti.Splinter)) are what every case of the direct summand theorem concludes. Being a splinter is [checked at maximal ideals](https://taucetiproject.org/docs/TauCeti/RingTheory/Splinter/Descent.html#TauCeti.Splinter.of_localization_maximal) and [descends along faithfully flat maps](https://taucetiproject.org/docs/TauCeti/RingTheory/Splinter/Descent.html#TauCeti.Splinter.of_faithfullyFlat), two of the §0.8 reductions.
- **Hochster's algebra modifications** ([`AlgebraModification`](https://taucetiproject.org/docs/TauCeti/RingTheory/CohenMacaulay/AlgebraModification.html#TauCeti.AlgebraModification)) are the engine of Layer 4. [Hochster's key lemma](https://taucetiproject.org/docs/TauCeti/RingTheory/CohenMacaulay/Denominators.html#TauCeti.AlgebraModification.exists_lift_of_mul_mem) extends maps along them with controlled denominators. It yields [no bad sequence](https://taucetiproject.org/docs/TauCeti/RingTheory/CohenMacaulay/Denominators.html#TauCeti.IsModificationSequence.map_ne_top_of_compatible_roots) when compatible p-power roots of a nonzerodivisor kill the colon quotients and the root ideal survives. The [direct-limit construction](https://taucetiproject.org/docs/TauCeti/RingTheory/CohenMacaulay/ModificationCriterion.html#TauCeti.exists_algHom_isWeaklyRegular_and_exists_isModificationSequence) behind Hochster's criterion then turns "no bad sequence" into an algebra.
- **Balanced big Cohen–Macaulay modules** ([`Module.IsBalancedBigCohenMacaulay`](https://taucetiproject.org/docs/TauCeti/RingTheory/CohenMacaulay/Big.html#Module.IsBalancedBigCohenMacaulay)) are defined for arbitrary modules. They are the target type of Layer 4.

### Roadmap coverage

- **Layer 0 is partial.** Done: split algebras and splinters, big and balanced big Cohen–Macaulay modules, faithful flatness over regular local rings (§0.6), the trace splitting (§0.9) and dimension at most two (§0.10). In §0.8, localisation, descent, the domain quotient and the completion step that characteristic p needs are all done. Still open: completion to balanced modules (§0.5), the splitting obstruction of a unit map (§0.7), and the general completion statement and the discriminant element g of §0.8.
- **Layer 1 is done**: Hochster's endomorphism criterion, splitting of pure maps out of complete local rings, and the characteristic-p theorem.
- **Layer 2 is partial.** Only §2.1, splitting from splittings modulo powers of an ideal, is done.
- **Layer 4 is partial.** §4.2 and §4.4 are done. §4.3 is done for a single ring and a fixed system of parameters. It still lacks balance, which needs §0.5, and the converse for double sequences over a local map R → S. §4.5 has both of its ingredients, but no theorem yet states its conclusion. §4.1 is not a named definition, and §4.6–§4.12 remain.
- **Layer 5 is partial.** Only §5.2 is done, through [Chase's theorem](https://taucetiproject.org/docs/TauCeti/RingTheory/Flat/Pi.html#Module.Flat.pi_of_isCoherentRing) on products of flat modules.
- **Layers 3, 6 and 7 are untouched.**

## The frontier

- **Completion to balanced modules (§0.5).** This is now the main gap between Hochster's criterion and a *balanced* big Cohen–Macaulay algebra, and so for §4.3 and §4.5 as stated. The roadmap routes it through local cohomology of arbitrary modules (DeformationAndDerivedPatchingAlgebraPartII §K0.1).
- **Almost Cohen–Macaulay algebras (§4.1) and §4.5.** Package the hypotheses of the no-bad-sequence theorem as a definition, and combine that theorem with Hochster's criterion to state André's Proposition 4.1.2.
- **The weakly functorial criterion (§4.3).** Prove the converse for double sequences over a local map R → S; the easy direction is in place.
- **The discriminant reduction (§0.8).** Choose g outside the minimal primes of pA so that B[1/(pg)] is étale over A[1/(pg)]. Both mixed-characteristic routes depend on it.
- **Splitting modulo pᵐ over W(k)⟦T⟧ (§2.2).** This is the core of André's theorem, and §2.1 is ready to receive it. It is blocked on the perfectoid inputs of PerfectoidSpacesPartII §RA.5.
