<!--tauceti-status:v1 {"roadmap":"RelativeFarguesFontaine","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the Q-Teichmuller lift beyond power series, weak topology, Lubin-Tate lift, integral period charts and their gluing, Cohen lifts (0.12-0.23)","state":"partial"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","remaining":"finite etale gluing, Stacks 15.92.8, non-noetherian Beauville-Laszlo, and modifications and B-pairs (6.6-6.16)","state":"partial"},{"id":"Layer 7","state":"unassessed"}],"readme_sha":"42c5b7847510824b56fb78ac3a6bbcc22d6dfe786af01592efd8a002cc25f23b","roadmap":"RelativeFarguesFontaine","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: RelativeFarguesFontaine

This file documents the status of the RelativeFarguesFontaine roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The first of the roadmap's four headline theorems, the ramified Dwork criterion, is in the tree, and Kedlaya–Liu's finite projective patching lemma is now complete. Layers 0 and 6 are partial. The other three headlines are not established: non-noetherian Beauville–Laszlo, modifications as `B⁺`-lattices, and the `G`-bundle version. Nothing here establishes the state of Layers 1–5 or 7.

### Named results

- **The ramified Dwork criterion** — let `σ` be an `O`-algebra endomorphism of `A` that lifts the `q`-power map modulo `π`. A sequence is then a ghost sequence [exactly when it satisfies Dwork's congruences](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/Ghost.html#TauCeti.exists_ramifiedGhost_eq_iff). When `π` is a nonzerodivisor, the ghost map is [injective](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/Ghost.html#TauCeti.ramifiedGhost_injective). Over rings where `π` vanishes it [is not](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/Ghost.html#TauCeti.not_injective_ramifiedGhost_of_algebraMap_eq_zero), which is the roadmap's §0.2 together with its counterexample. A [`Q`-twisted version](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/Twisted/Ghost.html#TauCeti.exists_twistedGhost_eq_iff) holds as well.
- **Kedlaya–Liu's finite projective patching lemma (1.3.8–1.3.9)** — take an exact square with universal comparison surjectivity whose corner spectra cover the maximal ideals of the base. The sections of a finite projective datum are then finitely presented and [projective](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/FiniteProjective.html#TauCeti.ExactSquare.projective_sections), and both comparison maps are [bijective](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/FiniteProjective.html#TauCeti.ExactSquare.bijective_compareLeft).
- **Recovery of glueable modules** — over an exact square, a module is glueable exactly when it is [the sections of its canonical datum](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/Glueable.html#TauCeti.ExactSquare.isGlueable_iff_bijective_canUnit), and maps between such modules [descend uniquely](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/Data.html#TauCeti.ExactSquare.canHomEquiv). Flat modules and modules without `f`-power torsion are glueable.
- **The torsion criterion for glueable modules** — for a glueing pair, `M` is glueable exactly when [`M[f^∞] → (R′ ⊗ M)[f^∞]` is bijective](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/Glueable.html#TauCeti.GlueingPair.isGlueable_iff_bijOn) (Stacks 15.92.10).
- **Regular completions are glueing pairs** — if `f` is a nonzerodivisor, `R` and its `f`-adic completion [form a glueing pair](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/Fracture.html#IsRegular.glueingPair_adicCompletion), with no noetherian hypothesis.

### Notable definitions and infrastructure

- **[Exact squares](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/ExactSquare.html#TauCeti.ExactSquare) and [patching data](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/Data.html#TauCeti.PatchingData)** — the topology-free setting for every gluing statement in Layer 6. Taking sections is right adjoint to the canonical datum. Zariski squares and glueing pairs are special cases.
- **[Glueable modules](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/Glueable.html#TauCeti.IsGlueable)** — the class of modules on which the Beauville–Laszlo equivalence of §6.5(a) is meant to hold.
- **[Twisted ramified Witt vectors](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/Twisted/Basic.html#TauCeti.TwistedRamifiedWittVector)** — §0.11's `Q`-twisted functor, with a [ghost-preserving isomorphism](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/Twisted/Basic.html#TauCeti.TwistedRamifiedWittVector.ramifiedEquiv) to the ramified Witt vectors. It is the coordinate system the `Q`-Teichmüller lift needs.

### Roadmap coverage

**Layer 0 is partial.** Ramified ghost evaluation (§0.1), the Dwork criterion (§0.2) and the twisted Witt vectors (§0.11) are done. The `Q`-Teichmüller lift (§0.12) exists only for power series over a perfect ring, the equal-characteristic case. Searches of the tree found nothing for the weak coefficient topology, the Lubin–Tate Teichmüller lift, the integral period charts and their gluing, or the Cohen coefficient lifts (§§0.13–0.23).

**Layer 6 is partial.**
- §6.1 is done except tensor products and duals of data, base change along maps of squares, and the comparison with Tate glueing squares.
- §6.2 is proved in substance, but the equivalence of categories is not packaged as one statement.
- §6.4 is done except the flat-completion case (Stacks 15.92.8).
- Of §6.5, only the recovery of glueable modules is present.
- Nothing has landed for §6.3 or §§6.6–6.16.

**Layers 1–5 and 7 are unassessed.** Spot searches turned up nothing recognisably theirs, but this report has not audited them.

## The frontier

- **The finite projective equivalence (§6.2)** — package `Can` as an equivalence from finite projective modules to finite projective data. All of its ingredients are proved.
- **Finite étale gluing (§6.3, Kedlaya–Liu 1.3.10)** — both inputs are now in the tree: Lemma 1.3.9(b) and the [trace-form criterion for étaleness](https://taucetiproject.org/docs/TauCeti/RingTheory/Trace/Projective.html#Algebra.etale_iff_projectiveTraceForm_bijective). What remains is gluing the algebra structure and checking that the trace pairing is perfect.
- **Non-noetherian Beauville–Laszlo (§6.5)** — what remains is effectivity of arbitrary data, the Tor-vanishing step, exactness for flat modules, and descent of flatness and finite projectivity. For finite projective data and a nonzerodivisor `f` there is a shorter route. Verify universal surjectivity for the completion square by density (Kedlaya–Liu Remark 2.7.9), then apply 1.3.9.
- **Flat completions (Stacks 15.92.8)** — show that `(R, f)` is a glueing pair whenever `R → R̂` is flat. This is the last item of §6.4.
- **The ramified Teichmüller and period-chart layer (§§0.12–0.17)** — the `Q`-Teichmüller lift is still needed over ramified Witt vectors of general perfect algebras. After it come the Lubin–Tate lift and the integral chart rings.
