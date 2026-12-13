<!--tauceti-status:v1 {"roadmap":"DirectSummandsAndBigCohenMacaulay","to_sha":"4b0afec38df9a891055cdc71ed90fb7b11f0df51","ts":"2026-12-10T15:31:02Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"completion to balanced modules (0.5), the derived splitting obstruction (0.7), the general completion and discriminant steps of 0.8","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"splitting modulo p^m over W(k)[[T]] (2.2) and André's theorem (2.3)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"the converse of Hochster's criterion (4.3), the key lemma (4.4), almost Cohen–Macaulay algebras and the existence theorems (4.1, 4.5–4.12)","state":"partial"},{"id":"Layer 5","remaining":"the direct summand theorem (5.1), flat domination (5.3), R to R+ splitting (5.4), the monomial theorem (5.5)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"04f030a5520fceaa5a7c575f0986f002d427fba702c4b9ae84b010eb240f1945","roadmap":"DirectSummandsAndBigCohenMacaulay","to_sha":"4b0afec38df9a891055cdc71ed90fb7b11f0df51"}-->
# Status: DirectSummandsAndBigCohenMacaulay

This file documents the status of the DirectSummandsAndBigCohenMacaulay roadmap up until `4b0afec` (2026-12-10T15:31:02Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done, so the direct summand theorem holds for every regular ring of characteristic p. It also holds over ℚ through trace splittings and in dimension at most two. Layer 0 is mostly built, and Layer 4 has its first section, Hochster's algebra modifications. Both mixed-characteristic proofs (Layers 2 and 3), the general theorem, pure subrings and derived splinters are still open.

### Named results

- **The direct summand theorem in characteristic p**: every Noetherian regular ring of prime characteristic is a splinter ([`Splinter.of_isRegularRing`](https://taucetiproject.org/docs/TauCeti/RingTheory/Splinter/Frobenius.html#TauCeti.Splinter.of_isRegularRing)).
- **Faithful flatness of balanced big Cohen–Macaulay modules**: over a regular local ring, every balanced big Cohen–Macaulay module is faithfully flat, finite or not ([`IsBalancedBigCohenMacaulay.faithfullyFlat`](https://taucetiproject.org/docs/TauCeti/RingTheory/RegularLocalRing/BigCohenMacaulay.html#Module.IsBalancedBigCohenMacaulay.faithfullyFlat)).
- **The direct summand theorem in dimension at most two**: every regular ring of dimension at most two is a splinter, because the reflexive hull of a finite extension domain is free ([`Splinter.of_isRegularRing_of_ringKrullDim_le_two`](https://taucetiproject.org/docs/TauCeti/RingTheory/SplitAlgebra/DimensionTwo.html#TauCeti.Splinter.of_isRegularRing_of_ringKrullDim_le_two)).
- **The trace splitting in characteristic zero**: over an integrally closed domain containing ℚ, the divided trace splits every finite algebra with injective structure map ([`SplitAlgebra.of_injective_of_algebraRat`](https://taucetiproject.org/docs/TauCeti/RingTheory/SplitAlgebra/Trace.html#TauCeti.SplitAlgebra.of_injective_of_algebraRat)).
- **Chase's theorem**: over a coherent ring, and so over any Noetherian ring, an arbitrary product of flat modules is flat ([`Module.Flat.pi_of_isCoherentRing`](https://taucetiproject.org/docs/TauCeti/RingTheory/Flat/Pi.html#Module.Flat.pi_of_isCoherentRing)).

### Notable definitions and infrastructure

- **Splinters** ([`Splinter`](https://taucetiproject.org/docs/TauCeti/RingTheory/Splinter/Basic.html#TauCeti.Splinter)) are the predicate that every case of the direct summand theorem concludes. Being a splinter can be [checked at maximal ideals](https://taucetiproject.org/docs/TauCeti/RingTheory/Splinter/Descent.html#TauCeti.Splinter.of_localization_maximal) and [descends along faithfully flat maps](https://taucetiproject.org/docs/TauCeti/RingTheory/Splinter/Descent.html#TauCeti.Splinter.of_faithfullyFlat). These are the localisation and descent steps of the §0.8 reductions.
- **Hochster's algebra modifications** ([`AlgebraModification`](https://taucetiproject.org/docs/TauCeti/RingTheory/CohenMacaulay/AlgebraModification.html#TauCeti.AlgebraModification)) come with sequences and double sequences of modifications and their universal property. Maps into an algebra on which the parameters are weakly regular [extend along any sequence](https://taucetiproject.org/docs/TauCeti/RingTheory/CohenMacaulay/AlgebraModification.html#TauCeti.IsModificationSequence.exists_comp_eq). This is the language in which Hochster's criterion and the key lemma (§4.3, §4.4) are stated.
- **Balanced big Cohen–Macaulay modules** ([`Module.IsBalancedBigCohenMacaulay`](https://taucetiproject.org/docs/TauCeti/RingTheory/CohenMacaulay/Big.html#Module.IsBalancedBigCohenMacaulay)) are defined for arbitrary modules and come with systems of parameters. They are the target type of Layer 4 and are now known to be flat over regular local rings.

### Roadmap coverage

- **Layer 0 is partial.** These sections are done: split algebras and splinters, big and balanced big Cohen–Macaulay modules, faithful flatness over regular local rings (§0.6), the characteristic-zero trace splitting (§0.9) and dimension at most two (§0.10). In §0.8, localisation, descent and the domain quotient are done, and so is the completion step in the form characteristic p needs. Still open:
  - completion to balanced modules (§0.5)
  - the derived splitting obstruction (§0.7)
  - the general completion statement and the discriminant element g of §0.8
- **Layer 1 is done**, covering Hochster's criterion (§1.1), splitting of pure maps out of complete local rings (§1.2) and the characteristic-p theorem (§1.3).
- **Layer 2 is partial.** Only §2.1, splitting from splittings modulo powers of an ideal, is done.
- **Layer 4 is partial.** §4.2 is done apart from the finite witness of bounded degree for a bad sequence, which these declarations do not establish. §4.3 has only its easy direction: no sequence is bad when the parameters are weakly regular on some target algebra. §4.1 and §4.4–§4.12 remain.
- **Layer 5 is partial.** Only §5.2, on products of flat modules, is done.
- **Layers 3, 6 and 7 are untouched.**

## The frontier

- **Hochster's key lemma (§4.4).** This extends algebra maps along a modification while keeping control of π-power denominators. It needs only §4.2 and regularity of π, both of which are now available.
- **The converse of Hochster's criterion (§4.3).** This builds a big Cohen–Macaulay algebra as the direct limit of iterated modifications. It also needs §0.5 to make the result balanced.
- **Completion to balanced modules (§0.5).** This needs local cohomology of arbitrary modules and its Čech comparison from DeformationAndDerivedPatchingAlgebraPartII §K0.1.
- **The discriminant reduction (§0.8).** This chooses g outside the minimal primes of pA so that B[1/(pg)] is étale over A[1/(pg)]. Both mixed-characteristic routes depend on it.
- **Splitting modulo pᵐ over W(k)⟦T⟧ (§2.2).** This is the core of André's theorem, and §2.1 is ready to receive it. It is blocked on the perfectoid inputs of PerfectoidSpacesPartII §RA.5.
