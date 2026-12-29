<!--tauceti-status:v1 {"roadmap":"DirectSummandsAndBigCohenMacaulay","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b","ts":"2026-12-25T16:43:08Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"completion to balanced modules (0.5), the splitting obstruction (0.7), the general completion and discriminant steps of 0.8","state":"partial"},{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"splitting modulo p^m over W(k)[[T]] (2.2) and André's theorem (2.3)","state":"partial"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"balanced forms of 4.3, 4.5 and 4.12 (need 0.5), criteria (a) and (b) of 4.6, the existence theorems 4.7-4.11","state":"partial"},{"id":"Layer 5","remaining":"the direct summand theorem (5.1), flat domination (5.3), R to R+ splitting (5.4), the monomial theorem (5.5)","state":"partial"},{"id":"Layer 6","remaining":"purity under completion (6.1), weak functoriality for regular targets (6.2), pure subrings are Cohen-Macaulay (6.4), André's flatness (6.5)","state":"partial"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"559ed05c0d136c4550e84edfb8122fb6ee0f528d7bf7aa0cf4e4225797b9e501","roadmap":"DirectSummandsAndBigCohenMacaulay","to_sha":"f4d86a5ada6bf2f8ccef9ea25041e6aafa12a58b"}-->
# Status: DirectSummandsAndBigCohenMacaulay

This file documents the status of the DirectSummandsAndBigCohenMacaulay roadmap up until `f4d86a5` (2026-12-25T16:43:08Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done, so the direct summand theorem holds for every regular ring of characteristic p. It also holds over ℚ through trace splittings and in dimension at most two. Layer 4's machinery is now largely in place: almost Cohen–Macaulay algebras, Hochster's criterion in single and weakly functorial forms, and André's passage from almost Cohen–Macaulay to big Cohen–Macaulay algebras. Everywhere, though, it produces big Cohen–Macaulay algebras that are not yet balanced. Layer 6 has its pure-descent step. Neither mixed-characteristic proof of the direct summand theorem (Layers 2 and 3) is complete, the general theorem is open, and derived splinters have not begun.

### Named results

- **The direct summand theorem in characteristic p**: every Noetherian regular ring of prime characteristic is a [splinter](https://taucetiproject.org/docs/TauCeti/RingTheory/Splinter/Basic.html#TauCeti.Splinter) ([`Splinter.of_isRegularRing`](https://taucetiproject.org/docs/TauCeti/RingTheory/Splinter/Frobenius.html#TauCeti.Splinter.of_isRegularRing)).
- **Hochster's weakly functorial criterion**: take a local map R → S of Noetherian local rings with systems of parameters. There is a compatible pair of algebras over R and S on which the parameters are regular exactly when no double sequence of algebra modifications is bad ([`IsSystemOfParameters.exists_algHom_isRegular_tensorProduct_iff`](https://taucetiproject.org/docs/TauCeti/RingTheory/CohenMacaulay/ModificationCriterion.html#TauCeti.IsSystemOfParameters.exists_algHom_isRegular_tensorProduct_iff)). The single-ring case is [Hochster's criterion](https://taucetiproject.org/docs/TauCeti/RingTheory/CohenMacaulay/ModificationCriterion.html#TauCeti.IsSystemOfParameters.exists_algHom_isRegular_iff).
- **André's construction from almost Cohen–Macaulay algebras**: an almost Cohen–Macaulay algebra yields a big Cohen–Macaulay algebra ([`IsAlmostCohenMacaulay.exists_isBigCohenMacaulay`](https://taucetiproject.org/docs/TauCeti/RingTheory/CohenMacaulay/Almost.html#TauCeti.IsAlmostCohenMacaulay.exists_isBigCohenMacaulay)). A square of almost Cohen–Macaulay algebras over a local map R → S, with compatible roots, [yields a commutative square of big Cohen–Macaulay algebras](https://taucetiproject.org/docs/TauCeti/RingTheory/CohenMacaulay/Almost.html#TauCeti.IsAlmostCohenMacaulay.exists_isBigCohenMacaulay_tensorProduct).
- **Pure descent of Cohen–Macaulayness**: let B → B′ be a pure map to a regular local ring. If a B-algebra on which a system of parameters is regular maps compatibly to a balanced big Cohen–Macaulay B′-algebra, then B is Cohen–Macaulay ([`Ring.IsCohenMacaulay.of_isPure_of_isBalancedBigCohenMacaulay`](https://taucetiproject.org/docs/TauCeti/RingTheory/CohenMacaulay/PureDescent.html#TauCeti.Ring.IsCohenMacaulay.of_isPure_of_isBalancedBigCohenMacaulay)).
- **Faithful flatness of balanced big Cohen–Macaulay modules**: over a regular local ring, every balanced big Cohen–Macaulay module is faithfully flat, finite or not ([`IsBalancedBigCohenMacaulay.faithfullyFlat`](https://taucetiproject.org/docs/TauCeti/RingTheory/RegularLocalRing/BigCohenMacaulay.html#Module.IsBalancedBigCohenMacaulay.faithfullyFlat)).

### Notable definitions and infrastructure

- **Hochster's algebra modifications** ([`AlgebraModification`](https://taucetiproject.org/docs/TauCeti/RingTheory/CohenMacaulay/AlgebraModification.html#TauCeti.AlgebraModification)) drive Layer 4. Together with [Hochster's key lemma](https://taucetiproject.org/docs/TauCeti/RingTheory/CohenMacaulay/Denominators.html#TauCeti.AlgebraModification.exists_lift_of_mul_mem) on controlled denominators, they turn every existence question about big Cohen–Macaulay algebras into a question about bad sequences.
- **Almost Cohen–Macaulay algebras** ([`IsAlmostCohenMacaulay`](https://taucetiproject.org/docs/TauCeti/RingTheory/CohenMacaulay/Almost.html#TauCeti.IsAlmostCohenMacaulay)) are the interface that André's perfectoid constructions (§4.8) are meant to satisfy. They [ascend and descend along injective integral extensions](https://taucetiproject.org/docs/TauCeti/RingTheory/CohenMacaulay/Almost.html#TauCeti.isAlmostCohenMacaulay_map_iff_of_isIntegral).
- **Balanced big Cohen–Macaulay modules** ([`Module.IsBalancedBigCohenMacaulay`](https://taucetiproject.org/docs/TauCeti/RingTheory/CohenMacaulay/Big.html#Module.IsBalancedBigCohenMacaulay)) are what §4.3–§4.12 and Layer 6 ask for. They are also why completion matters: the constructions above stop at the unbalanced notion.

### Roadmap coverage

- **Layer 1 is done.**
- **Layer 0 is partial.** Split algebras, splinters, big and balanced big Cohen–Macaulay modules, faithful flatness (§0.6), the trace splitting (§0.9) and dimension two (§0.10) are done, as are the localisation, descent and characteristic-p completion steps of §0.8. Still open: completion to balanced modules (§0.5), the splitting obstruction (§0.7), and the general completion and discriminant steps of §0.8.
- **Layer 2 is partial.** Only §2.1 is done.
- **Layer 4 is partial.** §4.1, §4.2 and §4.4 are done. §4.3, §4.5 and §4.12 are proved with big Cohen–Macaulay algebras in place of balanced ones. The first assertion of §4.6 is done, but its criteria (a) and (b) are not. §4.7–§4.11 remain.
- **Layer 5 is partial.** Only §5.2, through Chase's theorem on products of flat modules, is done.
- **Layer 6 is partial.** §6.3 is done. §6.1, §6.2, §6.4 and §6.5 remain.
- **Layers 3 and 7 are untouched.**

## The frontier

- **Completion to balanced modules (§0.5).** This is now the only missing step between the unbalanced forms of §4.3, §4.5 and §4.12 and the balanced statements the roadmap asks for. The roadmap routes it through local cohomology of arbitrary modules (DeformationAndDerivedPatchingAlgebraPartII §K0.1).
- **Reductions for existence (§4.7).** Pass balanced big Cohen–Macaulay algebras along quotients by top-dimensional minimal primes, completion and reduction. The completion and reduction parts depend on §0.4 and the transport of parameter systems.
- **Purity survives completion (§6.1).** This is the first step toward §6.4. Its perfect-residue-field part needs the strict Cohen rings of DeformationAndDerivedPatchingAlgebra §1.10.
- **Criteria for almost Cohen–Macaulayness (§4.6 (a), (b)).** These are blocked on the Krull detection lemma of PerfectoidSpacesPartII.
- **The discriminant reduction (§0.8) and splitting modulo pᵐ over W(k)⟦T⟧ (§2.2).** Both are needed for André's theorem, and §2.2 waits on the perfectoid inputs of PerfectoidSpacesPartII §RA.5.
