<!--tauceti-status:v1 {"roadmap":"HeckeStacksAndLocalShtukas","to_sha":"59c6e4584d9d4582b7963d3556b436844110024f","ts":"2026-12-21T12:28:37Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer HS0","remaining":"global Hecke stacks; needs the stack of G-bundles on the relative Fargues–Fontaine curve","state":"untouched"},{"id":"Layer HS1","remaining":"Satake kernels and the solid/lisse Hecke action; needs solid and lisse sheaves on Bun_G and integral tensor generation over ℤ_ℓ[√q]","state":"untouched"},{"id":"Layer HS2","remaining":"shtuka spaces, period maps and towers; only set-level conjugate-level translation and ADLV point loci exist","state":"untouched"},{"id":"Layer HS3","remaining":"tower complexes C_K and their compactness and duality; only finite-level trace/pullback identities on orbit sets exist","state":"untouched"},{"id":"Layer HS4","remaining":"everything; depends on the HS1 action and HS3 cohomology","state":"untouched"}],"readme_sha":"0f1dc77ba2fb8a7f6cafbde063f9f41935feba9e4fdb979624f5f26241db67f1","roadmap":"HeckeStacksAndLocalShtukas","to_sha":"59c6e4584d9d4582b7963d3556b436844110024f"}-->
# Status: HeckeStacksAndLocalShtukas

This file documents the status of the HeckeStacksAndLocalShtukas roadmap up until `59c6e45` (2026-12-21T12:28:37Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** No layer has begun in the roadmap's own terms. Its geometric carriers are not in the tree: the stack of `G`-bundles on the relative Fargues–Fontaine curve, global Hecke stacks, solid and lisse sheaves on them, Satake kernels, local shtuka towers and the Kottwitz set `B(G)`. What exists is set-level and finite-level group theory that matches parts of the checks in HS2.6, HS2.19 and HS3.7.

### Notable definitions and infrastructure

- **Translation between conjugate orbit spaces.** [The translation equivalence](https://taucetiproject.org/docs/TauCeti/Algebra/GroupAction/OrbitRelQuotient.html#TauCeti.MulAction.orbitRelQuotientSMulEquiv) identifies `X/H` with `X/gHg⁻¹`. It now comes with its composition law, inverse and identity, naturality in the subgroup, and equivariance for a commuting action (TauCeti#63087). On the no-leg tower with `b = 1` this is the content of HS2.6's level isomorphisms `Sht_K ≅ Sht_{gKg⁻¹}`, before any geometry.
- **Level trace on orbit spaces.** [The level trace](https://taucetiproject.org/docs/TauCeti/GroupTheory/DoubleCoset/WeightedPairing.html#TauCeti.levelTrace) sums over cosets from `V`-orbits to `U`-orbits. It comes with [trace after pullback is the index](https://taucetiproject.org/docs/TauCeti/GroupTheory/DoubleCoset/WeightedPairing.html#TauCeti.levelTrace_comp_map_of_le), [transitivity](https://taucetiproject.org/docs/TauCeti/GroupTheory/DoubleCoset/WeightedPairing.html#TauCeti.levelTrace_levelTrace) and compatibility with conjugation. These are the finite-level identities that HS3.7 asks of `tr` and `pull` on the complexes `C_K`, here proved only for functions on orbit sets.
- **Affine Deligne–Lusztig point loci.** [The point locus](https://taucetiproject.org/docs/TauCeti/NumberTheory/HeckeStacks/ADLV/Basic.html#TauCeti.ADLV.affineDeligneLusztigPoints) is the set of cosets `gI` with `g⁻¹bσ(g) ∈ IwI`. It comes with its change-of-framing equivalence and its stability under the `σ`-centralizer. This is the description by `k`-points of the reduction in HS2.19, abstracted to groups. The perfect scheme and the integral local Shimura variety are not there.

### Roadmap coverage

All five layers are untouched in terms of their milestones. HS0 (global modifications), HS1 (the solid and lisse Hecke action) and HS4 (coherent operations) have nothing in the tree that realises a target. Searches for the stack of bundles, Hecke stacks, v-stacks, Satake kernels, ULA objects and Bernstein–Zelevinsky duality found nothing relevant. HS2 (shtuka spaces and period towers) and HS3 (tower cohomology) have only the group-theoretic shadows described above. None of these realises a stated target, because the targets are statements about v-sheaves and complexes of sheaves. In particular, the tree has no Lubin–Tate tower, so the reciprocity map of HS2.18 is not defined, and no Kottwitz map or Newton point, so the nonemptiness criterion of HS2.15 cannot yet be stated.

## The frontier

- **Level towers (HS2.6).** The translation, transition and commuting-action bookkeeping is in place for orbit sets. What remains is the tower `Sht_K = 𝓟_η/K` itself, which needs the trivialization torsor and the period map of HS2.5 and the v-sheaf quotient theory of DiamondsAndVStacks.
- **Trace and pullback on tower complexes (HS3.7).** The identities `tr ∘ pull = [K:K']`, transitivity and conjugation compatibility hold for functions on orbit spaces. Transporting them to `C_K` needs the completed compact-support complexes of HS3.2 and the Hecke comparison of HS3.4.
- **Global Hecke stacks (HS0.1).** The whole of HS0 and HS1 waits on the stack of `G`-bundles on the relative Fargues–Fontaine curve and on its solid and lisse sheaf categories, which come from VStackSheavesAndLisseCategories and AutomorphicGaloisRepresentationsPartII. The roadmap notes that the tree's Fargues–Fontaine modules give the orbit space, not the relative curve with its bundles.
- **The Kottwitz set and nonemptiness (HS2.15).** Stating "the admissible cell is nonempty exactly when `[b] ∈ B(G,μ⁻¹)`" first needs `B(G)`, the Kottwitz map and Newton points. None of these is in the tree.
- **Integral tensor generation (HS1.0).** This needs a split reductive group scheme over `ℤ_ℓ[√q]` and its finite projective representations. The roadmap records that the existing reductive group scheme carrier lives over a field.
