<!--tauceti-status:v1 {"roadmap":"RelativeFarguesFontaine","to_sha":"70bbc0d8454159067760de92e60a35c90023abea","ts":"2026-12-26T06:26:27Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"Gauss-norm description of the weak topology (0.13); Lubin-Tate lift, integral period charts and gluing, Cohen lifts (0.14-0.23)","state":"partial"},{"id":"Layer 1","remaining":"continuity on spectra (1.3); Frechet and union Robba rings (1.4); sections 1.5-1.18 not audited, nothing found from 1.7 on","state":"partial"},{"id":"Layer 2","state":"unassessed"},{"id":"Layer 3","state":"unassessed"},{"id":"Layer 4","state":"unassessed"},{"id":"Layer 5","state":"unassessed"},{"id":"Layer 6","remaining":"glueable-module equivalence and flatness half of 6.5, Stacks 15.92.8, tensor and dual data in 6.1, modifications and B-pairs (6.6-6.16)","state":"partial"},{"id":"Layer 7","state":"unassessed"}],"readme_sha":"465f37e7a1f7e2a8319a66a081b556324068420aa038a2560435f8661b4e24ca","roadmap":"RelativeFarguesFontaine","to_sha":"70bbc0d8454159067760de92e60a35c90023abea"}-->
# Status: RelativeFarguesFontaine

This file documents the status of the RelativeFarguesFontaine roadmap up until `70bbc0d` (2026-12-26T06:26:27Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Kedlaya–Liu's exact-square gluing is complete for finite projective modules and for finite étale algebras. The core of the non-noetherian Beauville–Laszlo theorem is also in: effectivity, and descent of finite projectivity. Its flatness half and the glueable-module equivalence remain. Layers 0, 1 and 6 are partial. Nothing has landed for the modification theorems, linear or for `G`-bundles, and Layers 2–5 and 7 have not been audited.

### Named results

- **Finite étale gluing (Kedlaya–Liu 1.3.10)** — over an exact square with universal comparison surjectivity whose corners cover the maximal ideals, base change is [an equivalence](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/FiniteEtale.html#TauCeti.ExactSquare.finiteEtalePatchingEquiv) from finite étale algebras to finite étale patching data.
- **The finite projective patching equivalence (Kedlaya–Liu 1.3.8–1.3.9)** — under the same hypotheses, [the canonical datum is an equivalence](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/FiniteProjective/Equivalence.html#TauCeti.ExactSquare.finiteProjectivePatchingEquiv) from finite projective modules to finite projective patching data, with sections as quasi-inverse.
- **The Beauville–Laszlo theorem for glueing pairs** — every patching datum over `R′`, `R_f` is [the canonical datum of its sections](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/BeauvilleLaszlo.html#TauCeti.GlueingPair.isIso_compareHom) (Stacks 15.92.16). Also, [finite projectivity descends](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/Descent.html#TauCeti.GlueingPair.finite_and_projective_iff) (Stacks 15.92.19). Neither needs a noetherian hypothesis.
- **Expansions in `Q`-Teichmüller digits** — every ramified Witt vector has [a unique `V`-adic expansion](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/Twisted/Expansion.html#TauCeti.RamifiedWittVector.existsUnique_verschiebung_twistedTeichmuller) in `Q`-Teichmüller digits. Over perfect residue algebras, `[a]_Q` is [a `π`-adic limit of iterates of `Q`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/Twisted/Expansion.html#TauCeti.RamifiedWittVector.tendsto_iterate_aeval_twistedTeichmuller).
- **The ramified Dwork criterion** — if `σ` lifts the `q`-power map modulo `π`, a sequence is a ghost sequence [exactly when it satisfies Dwork's congruences](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/Ghost.html#TauCeti.exists_ramifiedGhost_eq_iff).

### Notable definitions and infrastructure

- **[Exact squares](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/ExactSquare.html#TauCeti.ExactSquare) and [patching data](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/Data.html#TauCeti.PatchingData)** — the topology-free setting for every gluing statement in Layer 6. Zariski squares and glueing pairs are special cases.
- **[The `Q`-Teichmüller representative](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/Twisted/Teichmuller.html#TauCeti.RamifiedWittVector.twistedTeichmuller)** — the natural lift `a ↦ [a]_Q` with ghost components `Q_n(a)`. It is the input to the Lubin–Tate lift of §0.14.
- **[Gauss norms](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/GaussNorm/Basic.html#TauCeti.RamifiedWittVector.gaussNorm) and [interval rings `B_[r,s]`](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/IntervalRing/Basic.html#TauCeti.RamifiedWittVector.IntervalRing) on ramified Witt vectors** — the norms are log-convex in the exponent. The interval rings are [uniform](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/IntervalRing/Basic.html#TauCeti.RamifiedWittVector.isUniform_intervalRing), and functions [glue across two overlapping annuli](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/IntervalRing/Glue.html#TauCeti.RamifiedWittVector.existsUnique_intervalRingRestrict_eq). This is the analytic ground for Layer 1.

### Roadmap coverage

**Layer 0 is partial.** §§0.1, 0.2, 0.11 and 0.12 are done, though uniqueness of `[a]_Q` is stated only over `π`-torsion-free algebras. §0.13 is half done: for `π = 0` and a surjective `q`-power map, the `(π, [ϖ])`-adic topology is [the coordinatewise product topology](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/Complete.html#TauCeti.RamifiedWittVector.adicTopology_span_algebraMap_self_teichmuller_eq_induced_coeff), and it is complete. Its description by Gauss norms is missing. Searches found nothing for §§0.14–0.23.

**Layer 1 is partial.** This is the first assessment of the layer. §1.3 is done in substance: the Gauss norm of a Teichmüller representative recovers the coefficient seminorm, and [any seminorm is bounded by the Gauss norm of its Teichmüller restriction](https://taucetiproject.org/docs/TauCeti/RingTheory/WittVector/Ramified/GaussNorm/Restriction.html#TauCeti.RamifiedWittVector.le_gaussNorm_teichmullerSeminorm). Continuity on spectra was not found. Interval rings exist with Frobenius, restriction and two-annulus gluing. The Fréchet and union Robba variants of §1.4 and everything from §1.7 on were not found, but the layer has not been audited section by section.

**Layer 6 is partial.**
- §§6.2 and 6.3 are done.
- §6.1 is done except tensor products and duals of data, base change along maps of squares, and the Tate-square comparison.
- §6.4 is done except the flat-completion case (Stacks 15.92.8).
- In §6.5, effectivity, recovery of glueable modules and finite projective gluing and descent are proved. The equivalence on glueable modules, flat exactness and flatness descent are missing.
- For §§6.6–6.16 there is only a ring-level [Beauville–Laszlo bijection on lattices](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/Lattice.html#TauCeti.GlueingPair.latticeEquiv).

**Layers 2–5 and 7 are unassessed.** Layer 3 has generic inputs: [symmetric powers of sheaves](https://taucetiproject.org/docs/TauCeti/CategoryTheory/Sites/SymmetricPower.html#TauCeti.CategoryTheory.symmetricPowerSheaf) on any site, for `Div^d`, and distinguished ramified Witt vectors. No divisor moduli were found.

## The frontier

- **Flatness in Beauville–Laszlo (§6.5(b)–(c))** — prove the Tor-vanishing step (Stacks 15.92.13–15.92.15), exactness for flat modules, and descent of flatness (15.92.18). The tree's flatness detection for formal glueing assumes a flat map `R → S`, so it does not cover glueing pairs.
- **The glueable-module equivalence (§6.5(a))** — package `Can` as an equivalence from glueable modules to glueing data. The [counit](https://taucetiproject.org/docs/TauCeti/RingTheory/Patching/BeauvilleLaszlo.html#TauCeti.GlueingPair.isIso_counit) and unit isomorphisms are already proved.
- **Flat completions (Stacks 15.92.8)** — show `(R, f)` is a glueing pair whenever `R → R̂` is flat. This is the last item of §6.4.
- **The weak topology and the Lubin–Tate lift (§§0.13–0.14)** — show the Gauss norms for `0 < ρ < 1` induce the `(π, [ϖ])`-adic topology. Then build the weak limit `[x]_LT` and its compatibility with the formal group.
- **Relative extended Robba rings (§1.4)** — build the Fréchet completions and unions over radii from the interval rings, and compare them with the supplied carriers.
