<!--tauceti-status:v1 {"roadmap":"RelativeFarguesFontaine","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008","ts":"2026-12-07T14:32:33Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"unassessed"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","remaining":"Kedlaya-Liu 1.3.9(b), finite etale gluing, the flat-completion glueing pair, Beauville-Laszlo, and the modification and B-pair sections 6.6-6.16","state":"partial"},{"id":"Layer 7","state":"unassessed"}],"readme_sha":"f84781fcfff0d4a7afc7fdbe0fa8a5eca87b85918ed3396821f225182a3b816e","roadmap":"RelativeFarguesFontaine","to_sha":"f98bd9c3c208db35fc8f57a4d28b8c152fb83008"}-->
# Status: RelativeFarguesFontaine

This file documents the status of the RelativeFarguesFontaine roadmap up until `f98bd9c` (2026-12-07T14:32:33Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The evidence so far covers only the algebraic patching of Layer 6, and that layer is partial. Exact squares, patching data, Kedlaya–Liu's Lemmas 1.3.8 and 1.3.9(a), glueing pairs and glueable modules are in place. None of the roadmap's four headline theorems is established: the ramified Dwork criterion, non-noetherian Beauville–Laszlo, modifications as `B⁺`-lattices, and the `G`-bundle version. The supplied material does not show the state of Layers 0–5 or Layer 7.

### Named results

- **Kedlaya–Liu's finite projective patching lemma, part (a)** — if the [universal patching hypothesis](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/FiniteProjective.html#TauCeti.UniversalPatching) holds, the sections of a finite projective datum over an exact square are [finitely presented](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/FiniteProjective.html#TauCeti.ExactSquare.finitePresentation_sections), and both comparison maps are bijective ([first](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/FiniteProjective.html#TauCeti.ExactSquare.bijective_compareLeft), [second](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/FiniteProjective.html#TauCeti.ExactSquare.bijective_compareRight)).
- **Kedlaya–Liu's surjectivity lemma** — if the first comparison map of a patching datum is surjective, [so is the second](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/FiniteProjective.html#TauCeti.ExactSquare.surjective_compareRight). For finite pieces, a finitely generated submodule of the sections [already surjects onto both](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/FiniteProjective.html#TauCeti.ExactSquare.exists_fg_surjective_compareLeft_compareRight).
- **Recovery of glueable modules** — over an exact square, a module is glueable exactly when it is [the sections of its canonical datum](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/Glueable.html#TauCeti.ExactSquare.isGlueable_iff_bijective_canUnit), and its maps [descend uniquely](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/Data.html#TauCeti.ExactSquare.canHomEquiv). [Flat modules](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/Glueable.html#TauCeti.GlueingPair.isGlueable_of_flat) and [modules without `f`-power torsion](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/Glueable.html#TauCeti.isGlueable_of_isSMulRegular) qualify. For the Zariski square of coprime `f, g` this is gluing of quasicoherent modules, since that square is [exact](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/ExactSquare.html#TauCeti.exactSquare_of_isCoprime).
- **The torsion criterion for glueable modules** — for a glueing pair, `M` is glueable exactly when [`M[f^∞] → (R′ ⊗ M)[f^∞]` is bijective](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/Glueable.html#TauCeti.GlueingPair.isGlueable_iff_bijOn) (Stacks 15.92.10).
- **Regular completions are glueing pairs** — if `f` is a nonzerodivisor, then `R` and its `f`-adic completion [form a glueing pair](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/Fracture.html#IsRegular.glueingPair_adicCompletion), even though the completion map need not be flat (Stacks Remark 15.92.7, with no noetherian hypothesis).

### Notable definitions and infrastructure

- **[Exact squares](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/ExactSquare.html#TauCeti.ExactSquare)** — the topology-free setting for every patching statement in the layer. Zariski squares and [glueing pairs](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/GlueingPair.html#TauCeti.GlueingPair.exactSquare) are both special cases.
- **[Patching data](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/Data.html#TauCeti.PatchingData)** — taking [sections](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/Data.html#TauCeti.PatchingData.sections) is [right adjoint to the canonical datum](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/Data.html#TauCeti.PatchingData.canAdjunction). Every recovery and effectivity statement, including Beauville–Laszlo, is phrased through this adjunction.
- **[Glueable modules](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/Glueable.html#TauCeti.IsGlueable)** — injectivity of `m ↦ 1 ⊗ m` on `f`-power torsion. This picks out the modules on which the Beauville–Laszlo equivalence of §6.5(a) is supposed to hold.

### Roadmap coverage

Layer 6 is partial. §6.1 has exact squares, patching data, sections, the canonical adjunction, recovery and the identity and Zariski squares. Tensor products and duals of data, base change along maps of squares, and the comparison with AdicSpacesPartIII's Tate glueing squares are missing. In §6.2, Lemmas 1.3.8 and 1.3.9(a) are done, but 1.3.9(b), finite projectivity of the sections, is not. §6.4 is done except the flat-completion case (Stacks 15.92.8). Nothing has landed for §6.3, for the Beauville–Laszlo theorem of §6.5 beyond the recovery of glueable modules, or for §§6.6–6.16. Layers 0–5 and 7 are unassessed: the evidence covers only this patching work.

## The frontier

- **Finite projective effectivity (Kedlaya–Liu 1.3.9(b))** — show that the sections are finite projective under the maximal-ideal condition, using rank idempotents and Fitting ideals. The canonical datum then becomes an equivalence on finite projective modules. Its inputs from §§6.1–6.2, and the spectral covering for glueing pairs, are in place.
- **Non-noetherian Beauville–Laszlo (§6.5)** — what remains is effectivity of arbitrary glueing data, the Tor-vanishing step (Stacks 15.92.13–15.92.15), exactness for flat modules, and descent of flatness and finite projectivity. For a nonzerodivisor `f` and finite projective data there is a shorter route: verify the universal patching hypothesis for the completion square by density (Kedlaya–Liu Remark 2.7.9), then apply 1.3.9(b).
- **Flat completions (Stacks 15.92.8)** — if `R → R̂` is flat, as for noetherian `R`, then `(R, f)` is a glueing pair. This is the last item of §6.4.
- **Finite étale gluing (§6.3, Kedlaya–Liu 1.3.10)** — this follows from 1.3.9(b) together with AdicSpacesPartIII's trace-pairing criterion for étaleness.
- **The ramified Dwork criterion (§0.2)** — the first headline theorem. Its status is not established by the evidence so far.
