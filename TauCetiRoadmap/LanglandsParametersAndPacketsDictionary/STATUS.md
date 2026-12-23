<!--tauceti-status:v1 {"roadmap":"LanglandsParametersAndPacketsDictionary","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2","ts":"2026-12-23T00:09:56Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"§0.3 the topological L-group Ĝ(ℂ) ⋊ W_F with its finite forms, and §0.4 its semisimple elements; blocked on the pinned dual group","state":"partial"},{"id":"Layer 1","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"57e7aee80e1e83d06d01f4f7da87bfd79b0e477734141cc0e9aa55bf7d9960b5","roadmap":"LanglandsParametersAndPacketsDictionary","to_sha":"5bfb6b7ff5fb7804c4e02463a0f4598899a7fdb2"}-->
# Status: LanglandsParametersAndPacketsDictionary

This file documents the status of the LanglandsParametersAndPacketsDictionary roadmap up until `5bfb6b7` (2026-12-23T00:09:56Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 0 is half done: §§0.1 and 0.2 are complete. These give the norm on the Weil group of every local field, its compatibility with the arithmetic Artin maps, the Langlands group embedding and the Weil–Deligne group. The complex L-group and its semisimple elements (§§0.3–0.4) have not begun, and no milestone of Layers 1 to 7 has landed.

### Named results

**The norm of an Artin symbol** — for a nonarchimedean local field of any characteristic, [`‖Art(x)‖ = |x|⁻¹`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Norm.html#TauCeti.ClassFieldTheory.coe_weilAbsNormAbelianization_weilArtinMap), where the norm [`q^{deg w}`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Norm.html#TauCeti.ClassFieldTheory.weilAbsNorm) has [kernel exactly inertia](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/WeilGroup/Norm.html#TauCeti.ClassFieldTheory.ker_weilAbsNorm). This fixes the sign convention that every later Weil–Deligne relation depends on.

**The global normalisation check** — for `x` in a number field, the Weil norms of its arithmetic local Artin symbols at all places [multiply to 1](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Global/LocalArtin/WeilNorm.html#TauCeti.ClassFieldTheory.finprod_mul_prod_mul_prod_absNorm_localWeilArtinEquiv_eq_one). Using the geometric archimedean identifications instead gives [`|N(x)|²`](https://taucetiproject.org/docs/TauCeti/NumberTheory/ClassFieldTheory/Global/LocalArtin/WeilNorm.html#TauCeti.ClassFieldTheory.finprod_mul_prod_mul_prod_absNorm_infinitePlace_eq_sq_norm). This is the last Check of §0.1, and it rests on [the product formula over all places](https://taucetiproject.org/docs/TauCeti/NumberTheory/NumberField/Global/Places/Basic.html#TauCeti.GlobalNumberFields.finprod_normalizedAbsValue_eq_one).

**The adjoint relation for `d(w)`** — for every algebraic homomorphism `η` out of `SL₂`, [`Ad(η(d(w)))` scales `dη(e)` by `‖w‖`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/AdjointNorm.html#BialgHom.adDerivation_mapDomain_normDiagonal). This is the relation that ties the `SL₂` form of a parameter to the Weil–Deligne form.

**The Weil–Deligne group inside `W × SL₂(ℂ)`** — the topological group [`ℂ ⋊ W`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/WeilDeligneGroup.html#TauCeti.Langlands.WeilDeligneGroup) with `w z w⁻¹ = ‖w‖ z` is [a closed subgroup](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/WeilDeligneGroup.html#ContinuousMonoidHom.isClosedEmbedding_weilDeligneEmbedding) of `W × SL₂(ℂ)`. In it, an arithmetic Frobenius lift [scales `ℂ` by `q`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/WeilDeligneGroup.html#TauCeti.ClassFieldTheory.weilDeligneGroup_conj_inl_of_isArithFrobeniusLift) and inertia centralises it.

None of the roadmap's three headline statements exists yet. They are the comparison between the Weil–Deligne and `SL₂` forms of L-parameters, the cohomology of Kaletha's group u, and the twisting criterion for essential temperedness. All three need the L-group.

### Notable definitions and infrastructure

- **The norm diagonal and the Langlands group embedding.** [`normDiagonal`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/NormDiagonal.html#TauCeti.Langlands.normDiagonal) is `d(w) = diag(‖w‖^{1/2}, ‖w‖^{−1/2})`, and its graph [`normEmbedding`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Langlands/NormDiagonal.html#ContinuousMonoidHom.normEmbedding) is the embedding `ι_F` of §0.2. It is a topological embedding, stated for any group with a continuous positive norm.
- **Topological semidirect products.** A semidirect product of topological groups [is a topological group exactly when the action is jointly continuous](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Semidirect/Product.html#SemidirectProduct.isTopologicalGroup_iff). Continuity is automatic when the action [factors through a discrete group](https://taucetiproject.org/docs/TauCeti/Topology/Algebra/Group/Semidirect/Product.html#SemidirectProduct.isTopologicalGroup_comp_of_discrete). This second case is exactly what §0.3 needs for `Ĝ(ℂ) ⋊ W_F`.
- **Ingredients for Layers 3 and 4.** A continuous cocycle on a compact nonarchimedean group, with coefficients having no small subgroups, [has finite image](https://taucetiproject.org/docs/TauCeti/GroupTheory/CrossedCocycle/WildCutoff.html#TauCeti.CrossedCocycle.finite_image_of_hasNoSmallSubgroups). This is the inertia finiteness bullet of §3.1 in abstract form. A continuous complex character has [a unique positive twist with bounded image](https://taucetiproject.org/docs/TauCeti/Analysis/Complex/TemperedCharacter.html#ContinuousMonoidHom.existsUnique_positive_twist_isCompact_closure_range), the rank-one case of the route in §4.2.

### Roadmap coverage

Layer 0 is partial. §0.1 is done: the archimedean and nonarchimedean norms, triviality on inertia, `‖Art(x)‖ = |x|⁻¹`, and the archimedean normalisation Check. §0.2 is done: `d`, `ι_F`, the adjoint relation and the Weil–Deligne group. §0.3 (the topological L-group `Ĝ(ℂ) ⋊ W_F` with its finite forms) and §0.4 (semisimple elements) are missing. A search of the index finds no L-group or dual-group declaration. Layers 1 to 7 are untouched. I searched for inner twists and their rigidifications, Kaletha's u, relevance, L-parameters, component groups, Whittaker data, packets and Arthur parameters, and found nothing that realises them. The two generic ingredients above are not milestones of Layers 3 and 4. Tau Ceti's existing `GLₙ` Weil–Deligne and bounded parameters still do not settle the roadmap's statements for a general `ᴸG`.

## The frontier

- **The complex L-group (§0.3).** Build `Ĝ(ℂ) ⋊ W_F` as a topological group with its finite forms `ᴸG_K`. The semidirect-product topology is now in place. The blocker is the pinned dual group with its Galois action from ReductiveGroupsPartII §§RG2.5.1–RG2.5.2, which the roadmap's signature file reports as unavailable at the pins.
- **Semisimple elements of `ᴸG` (§0.4).** Define semisimplicity through the image in `ᴸG_K` and prove independence of K. This needs §0.3.
- **Pure and extended pure inner twists (§§1.2–1.3).** These do not depend on the L-group and could start in parallel. They need nonabelian `H¹` and the basic part of `B(G)` from neighbouring roadmaps.
- **Kaletha's group u (§1.6).** Build the inverse system `Res_{E/F} μ_n / μ_n` with its transition maps. The headline `H¹(Γ, u) = 0` comes after that construction.
- **The Weil–Deligne comparison (§3.2).** The group-level relation is proved. The headline bijection of conjugacy classes still waits on L-parameters, and so on §§0.3–0.4.
