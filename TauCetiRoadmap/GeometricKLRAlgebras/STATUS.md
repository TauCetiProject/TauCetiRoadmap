<!--tauceti-status:v1 {"roadmap":"GeometricKLRAlgebras","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","remaining":"the Borel model of equivariant cohomology and Borel–Moore homology, Chern classes, pushforward, pavings, localization and convolution","state":"untouched"},{"id":"Layer 1","remaining":"quiver flag varieties F̃_𝐲, pairs of flags and their stratification, paving and graded ranks, varieties of extensions; nilpotent locus as a closed subvariety","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"the §6.1 bijection with heads and duality, the cyclotomic theorem §6.2, positivity and mixedness §6.3; only 'projectives of R^Λ(ν) come from R(ν)' exists","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"}],"readme_sha":"7d7748255a03bd6f0f2da15fd711f544e3836684f5627fda933ef9517b60a031","roadmap":"GeometricKLRAlgebras","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: GeometricKLRAlgebras

This file documents the status of the GeometricKLRAlgebras roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Only the first rung is in place. The representation spaces of §1.1 exist, with their group action, the orbit–isomorphism-class correspondence, the dimension formula and the nilpotent locus. The rest of Layer 1 has not begun: quiver flag varieties, pairs of flags and extension varieties. Neither have the equivariant cohomology of Layer 0, Lusztig's sheaves, the canonical basis, the geometric realization of KLR algebras or weighted KLR algebras.

### Named results

- **Orbits are isomorphism classes** — two points of `E_V` lie in the same `G_V`-orbit exactly when the quiver representations they define are isomorphic ([`mem_orbit_iff_nonempty_iso`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/Representation/Space.html#TauCeti.RepresentationSpace.mem_orbit_iff_nonempty_iso)). Every representation on vertex spaces isomorphic to `V` comes from a point ([`exists_nonempty_toQuiverRep_iso`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/Representation/Space.html#TauCeti.RepresentationSpace.exists_nonempty_toQuiverRep_iso)).
- **The dimension formula** — for a finite quiver and finite-dimensional vertex spaces, the Euler form `⟨ν, ν⟩` is `Σᵢ (dim Vᵢ)² − dim E_V`, the roadmap's `dim E_V − dim G_V = −⟨ν, ν⟩` with `dim G_V` read through the Lie algebra `Πᵢ End(Vᵢ)` ([`eulerForm_eq_finrank_end_sub_finrank`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/Representation/Space.html#TauCeti.RepresentationSpace.eulerForm_eq_finrank_end_sub_finrank)).
- **The equations of the nilpotent locus** — over a field, a point is nilpotent exactly when every path of length `Σᵢ dim Vᵢ` acts by zero ([`mem_nilpotentLocus_iff_forall_length_eq`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/Representation/Space.html#TauCeti.RepresentationSpace.mem_nilpotentLocus_iff_forall_length_eq)). The locus is also `G_V`-stable and a cone.

### Notable definitions and infrastructure

- **The representation space** [`RepresentationSpace`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/Representation/Space.html#TauCeti.RepresentationSpace), `E_V = Π_(e : a ⟶ b) Hom(V a, V b)`, a free finite module with the base-change action of `G_V = Πᵢ GL(Vᵢ)`. Its passage to and from representations makes it the ambient space on which the flag varieties `F̃_𝐲` and their proper maps `π_𝐲` of §1.2 will be built.
- **Transport along isomorphisms of vertex families** ([`RepresentationSpace.congr`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Quiver/Representation/Space.html#TauCeti.RepresentationSpace.congr)), equivariant for the induced isomorphism of groups. This is the "compatible isomorphisms `E_V ≅ E_(V′)`, `G_V ≅ G_(V′)`" that §1.1 asks for.

### Roadmap coverage

Layer 1 is partial. §1.1 is done, with one caveat: the nilpotent locus is given as a set with explicit polynomial-in-paths equations, not as a closed subvariety. §§1.2–1.5 are untouched: the flag varieties `F̃_𝐲`, the pairs of flags with their relative-position stratification, the paving and graded ranks, and the extension varieties. A search of the tree turned up no quiver flag variety and no stratification of pairs of flags by permutations. Layer 6 is partial in one small respect. The KLR library shows that [every graded indecomposable projective of `R^Λ(ν)` comes from `R(ν)`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/KLR/Cyclotomic/Content/Projective.html#TauCeti.KLR.CyclotomicQuiverHeckeAlgebra.isExhaustiveGradedIndecomposableProjectiveFamily_contentMkGradedAlgHom), which is one ingredient of §6.1. The bijection, the cyclotomic theorem and positivity are absent. Layers 0, 2, 3, 4, 5, 7 and 8 are untouched. Tau Ceti has a topological Borel–Moore homology through locally finite chains, but it has no equivariant version, no convolution product, and nothing ℓ-adic. Nothing realises perverse sheaves, `𝒬_V`, the canonical basis, Ext algebras of Lusztig's sheaves, or weighted KLR algebras with ghosts.

## The frontier

- **Quiver flag varieties (§1.2)** — the flag types `Y_ν`, the variety `F̃_𝐲` of representations with a stable flag, its dimension `d_𝐢` and the map `π_𝐲 : F̃_𝐲 → E_V`. This rests directly on the representation space now in place, plus Grassmannians and partial flag schemes from AlgebraicModuliForArithmeticGeometry §1.3.
- **Relative position of pairs of complete flags (§1.3)** — the elementary statement that `GL_n`-orbits on pairs of complete flags are indexed by `S_n` through the dimensions `dim(V_a ∩ V′_b)`, with orbit closures given by rank conditions. The README asks for it to be proved here, and it needs nothing beyond linear algebra.
- **Varieties of extensions (§1.5)** — the diagrams `E_(ν′,ν″)`, `E^(1)` and `F_(ν′,ν″)` with their dimension counts, which feed induction and restriction in Layer 2.
- **The Borel model (§§0.1–0.2)** — equivariant cohomology and Borel–Moore homology through the approximation spaces `U_N`, and `H^*_G(pt)` as a ring of Chern classes. This is blocked on the ℓ-adic six operations and dualizing complexes of EtaleCohomologyFoundations, which the roadmap takes as suppliers.
- **The nilpotent locus as a closed subvariety** — promote the explicit equations already proved to a Zariski-closed `G_V`-stable subscheme of `E_V`, completing §1.1 in the form the README states it.
