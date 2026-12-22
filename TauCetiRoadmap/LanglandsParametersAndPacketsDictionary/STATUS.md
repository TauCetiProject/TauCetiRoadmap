<!--tauceti-status:v1 {"roadmap":"LanglandsParametersAndPacketsDictionary","to_sha":"02914fb202af6e52004f565026b67287c163bdb3","ts":"2026-12-21T17:13:38Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"nonarchimedean norm q^deg with ‖Art(x)‖ = |x|⁻¹; ι_F and the Weil–Deligne group; the topological L-group and its semisimple elements","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"ee807ee747d98464bfb1de051cc1ebad925377d470fe9c654111f0806ee09e34","roadmap":"LanglandsParametersAndPacketsDictionary","to_sha":"02914fb202af6e52004f565026b67287c163bdb3"}-->
# Status: LanglandsParametersAndPacketsDictionary

This file documents the status of the LanglandsParametersAndPacketsDictionary roadmap up until `02914fb` (2026-12-21T17:13:38Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The roadmap has only just started. In Layer 0, the norm on the archimedean Weil groups is in place, but the nonarchimedean norm, the Weil–Deligne group, the complex L-group and its semisimple elements are not. Layers 1 to 7 are untouched: inner twists and their rigidifications, relevance, L-parameters, component groups, packets and Arthur parameters.

### Named results

**The archimedean Weil norm** — on `W_ℝ` the positive norm [`absNorm`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/Norm.html#TauCeti.ClassFieldTheory.WeilGroupReal.absNorm) is the absolute value of the reciprocity norm. It is surjective onto the positive reals, gives `j` norm 1 although the reciprocity norm sends `j` to `−1`, and [restricts on `ℂˣ`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/Norm.html#TauCeti.ClassFieldTheory.WeilGroupReal.absNorm_includeComplex) to the complex norm `z ↦ |z|²` ([`absNorm`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/Norm.html#TauCeti.ClassFieldTheory.WeilGroupComplex.absNorm)). The complex norm's [kernel is the unit circle](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Archimedean/Norm.html#TauCeti.ClassFieldTheory.WeilGroupComplex.mem_ker_absNorm).

None of the roadmap's three headline statements exists yet: the comparison between the Weil–Deligne and `SL₂` forms of L-parameters, the cohomology of Kaletha's group u, and the twisting criterion for essential temperedness.

### Roadmap coverage

Layer 0 is partial. Of §0.1, the archimedean norms and their compatibility have landed. The index has no nonarchimedean norm `q^{deg w}` with `‖Art(x)‖ = |x|_F⁻¹`, although the Weil degree and the arithmetic Artin map it would be built from are present. §§0.2–0.4 have not begun: the embedding `ι_F` into `W_F × SL₂(ℂ)`, the Weil–Deligne group, the topological group `ᴸG = Ĝ(ℂ) ⋊ W_F` with its finite forms, and the semisimple elements of the L-group. I searched the index for each target in Layers 1 to 7 and found no declaration that realises any of them, so all seven are untouched. Neighbouring material elsewhere in Tau Ceti covers only `GLₙ`: Weil–Deligne parameters on `ℂⁿ` with their Frobenius-semisimplicity predicate, and bounded parameters into `GLₙ(ℂ)`. This roadmap's statements are about a general `ᴸG`, so that material does not settle any of its layers.

## The frontier

- **The nonarchimedean Weil norm.** Define `‖w‖ = q^{deg w}` on `W_F`, show that it is trivial on inertia, and prove `‖Art(x)‖ = |x|_F⁻¹`. This would complete §0.1, using the existing degree map and arithmetic Artin map.
- **The Langlands group and the Weil–Deligne group (§0.2).** Define `ι_F(w) = (w, d(w))` and the relation `Ad(d(w)) e = ‖w‖ e`. This needs only the norm above and `SL₂(ℂ)`.
- **The complex L-group (§0.3).** Build `Ĝ(ℂ) ⋊ W_F` as a topological group, together with its finite forms. This is blocked on the pinned dual group and its Galois action from ReductiveGroupsPartII §§RG2.5.1–RG2.5.2, which the roadmap's own signature file reports as unavailable at the pins.
- **Pure and extended pure inner twists (§§1.2–1.3).** These come before the L-group in no logical sense and could start in parallel. They depend on nonabelian `H¹` and on the basic part of the Kottwitz set `B(G)`, both of which come from neighbouring roadmaps.
- **Kaletha's group u (§1.6).** The construction is the inverse system `Res_{E/F} μ_n / μ_n` with its transition maps. The headline `H¹(Γ, u) = 0` comes after that construction.
