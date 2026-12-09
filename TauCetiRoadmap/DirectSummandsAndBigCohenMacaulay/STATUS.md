<!--tauceti-status:v1 {"roadmap":"DirectSummandsAndBigCohenMacaulay","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"completion to balanced modules (0.5), faithful flatness over regular local rings (0.6), the derived obstruction (0.7), completion and discriminant reductions (0.8)","state":"partial"},{"id":"Layer 1","remaining":"the characteristic-p theorem for all regular rings, beyond F-finite or complete with perfect residue field (1.3)","state":"partial"},{"id":"Layer 2","remaining":"splitting modulo p^m over W(k)[[T]] (2.2) and André's theorem (2.3)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","remaining":"the direct summand theorem (5.1), flat domination (5.3), R to R+ splitting (5.4), the monomial theorem (5.5)","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"04f030a5520fceaa5a7c575f0986f002d427fba702c4b9ae84b010eb240f1945","roadmap":"DirectSummandsAndBigCohenMacaulay","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: DirectSummandsAndBigCohenMacaulay

This file documents the status of the DirectSummandsAndBigCohenMacaulay roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The foundations of Layer 0 are in place, and the direct summand theorem is proved in characteristic zero, in dimension at most two, and in characteristic p for F-finite or complete regular local rings. The general characteristic-p theorem, the mixed-characteristic proofs, big Cohen–Macaulay algebras, pure subrings and derived splinters have not begun.

### Named results

- **The direct summand theorem in dimension at most two** — every regular ring of dimension at most two is a splinter, because the reflexive hull of a finite extension domain of a regular local ring of dimension at most two is free ([`Splinter.of_isRegularRing_of_ringKrullDim_le_two`](https://taucetiproject.org/docs/TauCeti/RingTheory/SplitAlgebra/DimensionTwo.html#TauCeti.Splinter.of_isRegularRing_of_ringKrullDim_le_two)).
- **The trace splitting in characteristic zero** — over an integrally closed domain containing ℚ, the divided trace splits every finite algebra with injective structure map ([`SplitAlgebra.of_injective_of_algebraRat`](https://taucetiproject.org/docs/TauCeti/RingTheory/SplitAlgebra/Trace.html#TauCeti.SplitAlgebra.of_injective_of_algebraRat)).
- **Hochster's endomorphism criterion** — a local ring that is free over an endomorphism, with suitably separated iterated images of its maximal ideal, splits every extension carrying a compatible endomorphism and a nonzero linear functional ([`SplitAlgebra.of_ne_zero_of_endomorphism`](https://taucetiproject.org/docs/TauCeti/RingTheory/SplitAlgebra/Endomorphism.html#TauCeti.SplitAlgebra.of_ne_zero_of_endomorphism)).
- **The direct summand theorem for complete regular local rings of characteristic p** — with perfect residue field, such a ring is a splinter ([`Splinter.of_isAdicComplete_of_perfectRing`](https://taucetiproject.org/docs/TauCeti/RingTheory/Splinter/Frobenius.html#TauCeti.Splinter.of_isAdicComplete_of_perfectRing)), and so is every F-finite regular local ring ([`Splinter.of_finite_frobenius`](https://taucetiproject.org/docs/TauCeti/RingTheory/Splinter/Frobenius.html#TauCeti.Splinter.of_finite_frobenius)).
- **Chase's theorem** — over a coherent ring, in particular any Noetherian ring, an arbitrary product of flat modules is flat ([`Module.Flat.pi_of_isCoherentRing`](https://taucetiproject.org/docs/TauCeti/RingTheory/Flat/Pi.html#Module.Flat.pi_of_isCoherentRing)).

### Notable definitions and infrastructure

- **Split algebras** ([`SplitAlgebra`](https://taucetiproject.org/docs/TauCeti/RingTheory/SplitAlgebra/Basic.html#TauCeti.SplitAlgebra)) carry the full §0.1 interface, including checking at maximal ideals and [descent along faithfully flat maps](https://taucetiproject.org/docs/TauCeti/RingTheory/SplitAlgebra/Descent.html#TauCeti.splitAlgebra_tensorProduct_iff_of_faithfullyFlat). With these, the reduction steps of §0.8 can be carried out.
- **Splinters** ([`Splinter`](https://taucetiproject.org/docs/TauCeti/RingTheory/Splinter/Basic.html#TauCeti.Splinter)) are defined as in §0.2, shown to be integrally closed, and shown to contract ideals from integral extensions. This is the predicate every case of the direct summand theorem concludes.
- **Balanced big Cohen–Macaulay modules** ([`Module.IsBalancedBigCohenMacaulay`](https://taucetiproject.org/docs/TauCeti/RingTheory/CohenMacaulay/Big.html#Module.IsBalancedBigCohenMacaulay)) are defined over arbitrary modules, along with systems of parameters and the unbalanced notion. They come with the comparison for finite modules and the [monomial property of regular sequences](https://taucetiproject.org/docs/TauCeti/RingTheory/Regular/Monomial.html#RingTheory.Sequence.IsRegular.not_prod_pow_smul_top_le), which together give the target type for Layer 4.

### Roadmap coverage

- **Layer 0 is partial.** Split algebras, splinters, big and balanced big Cohen–Macaulay modules, the characteristic-zero trace splitting (§0.9) and dimension at most two (§0.10) are done, along with the domain-quotient step of §0.8. The following remain:
  - completion to balanced modules (§0.5)
  - faithful flatness over regular local rings (§0.6)
  - the derived splitting obstruction (§0.7)
  - the completion and discriminant steps of §0.8
- **Layer 1 is partial.** Hochster's criterion (§1.1) is done, and so is the fact that pure maps out of complete local rings split (§1.2). The characteristic-p theorem (§1.3) is proved only for F-finite or complete regular local rings with perfect residue field.
- **Layer 2 is partial.** Only §2.1, which recovers a splitting from splittings modulo the powers of an ideal in the Jacobson radical, has landed ([`splitAlgebra_iff_forall_splitAlgebra_quotient_pow`](https://taucetiproject.org/docs/TauCeti/RingTheory/SplitAlgebra/QuotientPow.html#TauCeti.splitAlgebra_iff_forall_splitAlgebra_quotient_pow)).
- **Layer 5 is partial.** Only §5.2, on products of flat modules and when they are faithfully flat, is done.
- **Layers 3, 4, 6 and 7 are untouched.**

## The frontier

- **The characteristic-p direct summand theorem (§1.3).** It remains to pass from the complete case with perfect residue field to every regular ring of characteristic p. That needs the completion and residue-field-extension step of §0.8. Splitting is already checked at maximal ideals and descends along faithfully flat maps.
- **The remaining reductions (§0.8).** These are completing and enlarging the residue field while staying regular, and choosing a discriminant element g outside the minimal primes of pA. Both mixed-characteristic routes depend on them.
- **Completion and faithful flatness of big Cohen–Macaulay modules (§0.5, §0.6).** These need local cohomology for arbitrary modules and Tor vanishing over regular local rings, supplied by DeformationAndDerivedPatchingAlgebraPartII and EnhancedDerivedSheaves.
- **Splitting modulo pᵐ over W(k)⟦T⟧ (§2.2).** This is André's theorem, which §2.1 is ready to receive. It is blocked on the perfectoid inputs of PerfectoidSpacesPartII §RA.5.
- **The splitting obstruction in D(A) (§0.7).** This is the entry point for Bhatt's proof (Layer 3) and the derived theorems (Layer 7), and it depends on EnhancedDerivedSheaves §E1.8.
