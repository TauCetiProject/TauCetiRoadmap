<!--tauceti-status:v1 {"roadmap":"DirectSummandsAndBigCohenMacaulay","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696","ts":"2026-12-13T16:46:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"completion to balanced modules (0.5), the derived splitting obstruction (0.7), the general completion and discriminant steps of 0.8","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"splitting modulo p^m over W(k)[[T]] (2.2) and André's theorem (2.3)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"converse of Hochster's criterion (4.3), almost Cohen–Macaulay algebras as a definition (4.1) and the existence theorems (4.5–4.12)","state":"partial"},{"id":"Layer 5","remaining":"the direct summand theorem (5.1), flat domination (5.3), R to R+ splitting (5.4), the monomial theorem (5.5)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"7c24d132ced9935f8e3807d2752f746665a624a4cd9ab49486f7ab1956da53e1","roadmap":"DirectSummandsAndBigCohenMacaulay","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696"}-->
# Status: DirectSummandsAndBigCohenMacaulay

This file documents the status of the DirectSummandsAndBigCohenMacaulay roadmap up until `2e5ce2b` (2026-12-13T16:46:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done, so the direct summand theorem holds for every regular ring of characteristic p. It also holds over ℚ through trace splittings, and in dimension at most two. Layer 0 is mostly built. Layer 4 now has Hochster's modifications, his key lemma and the "no bad sequence" half of André's argument, but no big Cohen–Macaulay algebra has been constructed yet. Neither mixed-characteristic proof (Layers 2 and 3) is complete, and the general theorem, pure subrings and derived splinters are all still open.

### Named results

- **The direct summand theorem in characteristic p**: every Noetherian regular ring of prime characteristic is a splinter ([`Splinter.of_isRegularRing`](https://taucetiproject.org/docs/TauCeti/RingTheory/Splinter/Frobenius.html#TauCeti.Splinter.of_isRegularRing)).
- **The direct summand theorem in dimension at most two**: every regular ring of dimension at most two is a splinter, because the reflexive hull of a finite extension domain is free ([`Splinter.of_isRegularRing_of_ringKrullDim_le_two`](https://taucetiproject.org/docs/TauCeti/RingTheory/SplitAlgebra/DimensionTwo.html#TauCeti.Splinter.of_isRegularRing_of_ringKrullDim_le_two)).
- **The trace splitting in characteristic zero**: over an integrally closed domain containing ℚ, the divided trace splits every finite algebra with injective structure map ([`SplitAlgebra.of_injective_of_algebraRat`](https://taucetiproject.org/docs/TauCeti/RingTheory/SplitAlgebra/Trace.html#TauCeti.SplitAlgebra.of_injective_of_algebraRat)).
- **Faithful flatness of balanced big Cohen–Macaulay modules**: over a regular local ring, every balanced big Cohen–Macaulay module is faithfully flat, finite or not ([`IsBalancedBigCohenMacaulay.faithfullyFlat`](https://taucetiproject.org/docs/TauCeti/RingTheory/RegularLocalRing/BigCohenMacaulay.html#Module.IsBalancedBigCohenMacaulay.faithfullyFlat)).
- **Hochster's key lemma**: algebra maps extend along an algebra modification with controlled denominators, provided a given element kills the parameter colon quotient ([`AlgebraModification.exists_lift_of_mul_mem`](https://taucetiproject.org/docs/TauCeti/RingTheory/CohenMacaulay/Denominators.html#TauCeti.AlgebraModification.exists_lift_of_mul_mem)).

### Notable definitions and infrastructure

- **Splinters** ([`Splinter`](https://taucetiproject.org/docs/TauCeti/RingTheory/Splinter/Basic.html#TauCeti.Splinter)) are what every case of the direct summand theorem concludes. Being a splinter is [checked at maximal ideals](https://taucetiproject.org/docs/TauCeti/RingTheory/Splinter/Descent.html#TauCeti.Splinter.of_localization_maximal) and [descends along faithfully flat maps](https://taucetiproject.org/docs/TauCeti/RingTheory/Splinter/Descent.html#TauCeti.Splinter.of_faithfullyFlat), which are the localisation and descent steps of the §0.8 reductions.
- **Hochster's algebra modifications** ([`AlgebraModification`](https://taucetiproject.org/docs/TauCeti/RingTheory/CohenMacaulay/AlgebraModification.html#TauCeti.AlgebraModification)) come with sequences, double sequences and their universal property. Combined with the key lemma, they now prove that [no sequence is bad](https://taucetiproject.org/docs/TauCeti/RingTheory/CohenMacaulay/Denominators.html#TauCeti.IsModificationSequence.map_ne_top_of_compatible_roots) when a compatible system of p-power roots of a nonzerodivisor kills the successive colon quotients on D and the root ideal survives. This is the almost Cohen–Macaulay input to §4.5.
- **Balanced big Cohen–Macaulay modules** ([`Module.IsBalancedBigCohenMacaulay`](https://taucetiproject.org/docs/TauCeti/RingTheory/CohenMacaulay/Big.html#Module.IsBalancedBigCohenMacaulay)) are defined for arbitrary modules and come with systems of parameters. They are the target type of Layer 4.

### Roadmap coverage

- **Layer 0 is partial.** Done: split algebras and splinters, big and balanced big Cohen–Macaulay modules, faithful flatness over regular local rings (§0.6), the trace splitting (§0.9) and dimension at most two (§0.10). In §0.8, localisation, descent, the domain quotient and the completion step that characteristic p needs are all done. Still open: completion to balanced modules (§0.5), the derived splitting obstruction (§0.7), and the general completion statement and the discriminant element g of §0.8.
- **Layer 1 is done**: Hochster's criterion, splitting of pure maps out of complete local rings, and the characteristic-p theorem.
- **Layer 2 is partial.** Only §2.1, splitting from splittings modulo powers of an ideal, is done.
- **Layer 4 is partial.** §4.2 and §4.4 are done. §4.2's bounded-degree witness is not stated on its own; the uniform-exponent lemma seems to do the work §4.5 needs it for. §4.3 has only its easy direction. §4.5 has its central step, but not its conclusion. §4.1 is not yet a named definition, and §4.6–§4.12 remain.
- **Layer 5 is partial.** Only §5.2 is done, through [Chase's theorem](https://taucetiproject.org/docs/TauCeti/RingTheory/Flat/Pi.html#Module.Flat.pi_of_isCoherentRing) on products of flat modules.
- **Layers 3, 6 and 7 are untouched.**

## The frontier

- **The converse of Hochster's criterion (§4.3).** Build a big Cohen–Macaulay algebra as the direct limit of iterated modifications when no sequence is bad. This is now the only missing step before §4.5 yields a big Cohen–Macaulay algebra from an almost Cohen–Macaulay one, apart from the balancing that §0.5 provides.
- **Almost Cohen–Macaulay algebras (§4.1) and their criteria (§4.6).** Package the hypotheses of the no-bad-sequence theorem as a definition, then prove André's flatness criteria. §4.6 relies on the detection lemma from PerfectoidSpacesPartII.
- **Completion to balanced modules (§0.5).** The roadmap routes this through local cohomology of arbitrary modules and its Čech comparison (DeformationAndDerivedPatchingAlgebraPartII §K0.1).
- **The discriminant reduction (§0.8).** Choose g outside the minimal primes of pA so that B[1/(pg)] is étale over A[1/(pg)]. Both mixed-characteristic routes depend on it.
- **Splitting modulo pᵐ over W(k)⟦T⟧ (§2.2).** This is the core of André's theorem, and §2.1 is ready to receive it. It is blocked on the perfectoid inputs of PerfectoidSpacesPartII §RA.5.
