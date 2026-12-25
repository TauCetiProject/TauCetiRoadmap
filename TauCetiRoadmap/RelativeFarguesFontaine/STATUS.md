<!--tauceti-status:v1 {"roadmap":"RelativeFarguesFontaine","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31","ts":"2026-12-23T15:06:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"V_pi expansion and perfect limit for the Q-Teichmuller lift; weak topology, Lubin-Tate lift, integral period charts and gluing, Cohen lifts (0.13-0.23)","state":"partial"},{"id":"Layer 1","state":"unassessed"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","remaining":"packaged equivalences (6.2, 6.5), flatness in Beauville-Laszlo, finite etale gluing, Stacks 15.92.8, and modifications and B-pairs (6.6-6.16)","state":"partial"},{"id":"Layer 7","state":"unassessed"}],"readme_sha":"465f37e7a1f7e2a8319a66a081b556324068420aa038a2560435f8661b4e24ca","roadmap":"RelativeFarguesFontaine","to_sha":"ab545a05a8f149e6a5c012f878b38163c490dc31"}-->
# Status: RelativeFarguesFontaine

This file documents the status of the RelativeFarguesFontaine roadmap up until `ab545a0` (2026-12-23T15:06:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The ramified Dwork criterion is in the tree, and so is the core of the non-noetherian Beauville–Laszlo theorem: effectivity of arbitrary glueing data and finite projective gluing. Its flatness half and its packaging as an equivalence remain. Layers 0 and 6 are partial. The modification theorems, linear and for `G`-bundles, have not begun. The state of Layers 1–5 and 7 is not established here.

### Named results

- **The Beauville–Laszlo theorem for glueing pairs** — for a glueing pair `(R → R′, f)`, every patching datum over `R′`, `R_f` is [the canonical datum of its module of sections](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/BeauvilleLaszlo.html#TauCeti.GlueingPair.isIso_compareHom), with [both comparison maps bijective](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/BeauvilleLaszlo.html#TauCeti.GlueingPair.bijective_compareLeft) (Stacks 15.92.16), and no noetherian hypothesis.
- **Finite projective Beauville–Laszlo gluing** — the glueing-pair square [satisfies Kedlaya–Liu's universal surjectivity](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/BeauvilleLaszlo.html#TauCeti.GlueingPair.universalPatching), so the sections of a finite projective datum [are finite projective](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/BeauvilleLaszlo.html#TauCeti.GlueingPair.projective_sections). This is the gluing step behind the roadmap's lattice-modification theorem.
- **The ramified Dwork criterion** — if `σ` lifts the `q`-power map modulo `π`, a sequence is a ghost sequence [exactly when it satisfies Dwork's congruences](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/Ghost.html#TauCeti.exists_ramifiedGhost_eq_iff). The ghost map is [injective](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/Ghost.html#TauCeti.ramifiedGhost_injective) when `π` is a nonzerodivisor, and [not otherwise](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/Ghost.html#TauCeti.not_injective_ramifiedGhost_of_algebraMap_eq_zero).
- **Kedlaya–Liu's finite projective patching lemma (1.3.8–1.3.9)** — over an exact square with universal comparison surjectivity whose corners cover the maximal ideals, the sections of a finite projective datum are [projective](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/FiniteProjective.html#TauCeti.ExactSquare.projective_sections) and recover both pieces.
- **Regular completions are glueing pairs** — if `f` is a nonzerodivisor, `R` and its `f`-adic completion [form a glueing pair](https://taucetiproject.org/docs/TauCeti/RingTheory/AdicCompletion/Fracture.html#IsRegular.glueingPair_adicCompletion), so the Beauville–Laszlo theorem applies to completions that need not be flat.

### Notable definitions and infrastructure

- **[Exact squares](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/ExactSquare.html#TauCeti.ExactSquare) and [patching data](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/Data.html#TauCeti.PatchingData)** — the topology-free setting for every gluing statement in Layer 6. Taking sections is right adjoint to the canonical datum, and Zariski squares and glueing pairs are special cases.
- **[The `Q`-Teichmüller representative](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/Twisted/Teichmuller.html#TauCeti.RamifiedWittVector.twistedTeichmuller)** — the natural lift `a ↦ [a]_Q` into ramified Witt vectors with ghost components `Q_n(a)`, commuting with `Q` and with Frobenius. It is the input to the Lubin–Tate lift of §0.14.
- **[Twisted ramified Witt vectors](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/Twisted/Basic.html#TauCeti.TwistedRamifiedWittVector)** — §0.11's `Q`-twisted functor, with a [ghost-preserving isomorphism](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/Twisted/Basic.html#TauCeti.TwistedRamifiedWittVector.ramifiedEquiv) to the ramified Witt vectors. When `Q(0) = 0`, it identifies `[a]_Q` with `(a, 0, 0, …)`.

### Roadmap coverage

**Layer 0 is partial.** Ghost evaluation (§0.1), the Dwork criterion (§0.2) and the twisted Witt vectors (§0.11) are done. The `Q`-Teichmüller lift (§0.12) is done except for two pieces: the `V_π`-expansion and the limit formula over perfect algebras. Its uniqueness is also proved only over `π`-torsion-free algebras. Searches found nothing for §§0.13–0.23: the weak topology, the Lubin–Tate lift, the integral period charts and their gluing, and the Cohen lifts.

**Layer 6 is partial.**
- §6.1 is done except tensor products and duals of data, base change along maps of squares, and the Tate-square comparison.
- §6.2 is proved in substance but not packaged as an equivalence.
- Nothing has landed for §6.3.
- §6.4 is done except the flat-completion case (Stacks 15.92.8).
- In §6.5, effectivity, recovery of glueable modules, morphism descent and finite projective gluing are proved. Flat exactness, flatness descent and a packaged equivalence are missing.
- For §§6.6–6.16 there is only a ring-level [Beauville–Laszlo bijection on lattices](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/Lattice.html#TauCeti.GlueingPair.latticeEquiv); nothing for modifications on the curve.

**Layers 1–5 and 7 are unassessed.** Spot searches found nothing recognisably theirs, but no audit has been made.

## The frontier

- **The Beauville–Laszlo equivalence (§6.5(a), with §6.2)** — package `Can` as an equivalence: from glueable modules to glueing data, and from finite projective modules to finite projective data. Every ingredient is proved.
- **Flatness in Beauville–Laszlo (§6.5(b)–(c))** — what remains is the Tor-vanishing step (Stacks 15.92.13–15.92.15), exactness for flat modules, and descent of flatness (15.92.18).
- **Finite étale gluing (§6.3, Kedlaya–Liu 1.3.10)** — glue the algebra structure on sections and check that the trace pairing is perfect. The [trace-form criterion for étaleness](https://taucetiproject.org/docs/TauCeti/RingTheory/Trace/Projective.html#Algebra.etale_iff_projectiveTraceForm_bijective) is available.
- **Flat completions (Stacks 15.92.8)** — show `(R, f)` is a glueing pair whenever `R → R̂` is flat. This is the last item of §6.4.
- **Finishing §0.12 and the Lubin–Tate lift (§§0.13–0.14)** — the `V_π`-expansion and the perfect-algebra limit formula for `[a]_Q`. The weak coefficient topology then comes before the Lubin–Tate lift.
