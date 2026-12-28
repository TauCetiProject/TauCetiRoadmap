<!--tauceti-status:v1 {"roadmap":"PadicFamiliesPartII","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267","ts":"2026-12-25T09:01:30Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"§1.4's argument is proved abstractly; Morita degrees (§1.1), normalized U operators (§1.2) and monotonicity (§1.3) need gap:pel-iwahori-complements","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"Hilbert–Siegel models, partial Igusa towers and the commuting U operators through the quadratic relation of §4.10","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"§6.1 and §6.4(a)–(b) done; §6.4(c) and §§6.1a–6.3 need the Hilbert–Siegel special fibre of Layer 4","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"47b7e9815850aa021071167fa8cdbd38fc3eaab5167f905bbe38e1e5860dac68","roadmap":"PadicFamiliesPartII","to_sha":"faa3720d842aacee29abc9b1d9d9d9ac8f365267"}-->
# Status: PadicFamiliesPartII

This file documents the status of the PadicFamiliesPartII roadmap up until `faa3720` (2026-12-25T09:01:30Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** None of the four headline theorems is in reach. Each needs Shimura varieties, their compactifications and their coherent cohomology, none of which the tree has. What exists is the algebra of Layer 6 (all of §6.1 and parts (a) and (b) of §6.4) and the abstract compactness argument behind Layer 1's uniform progress on degree bands. Layers 1 and 6 are partial; every other layer is untouched.

### Named results

- **Uniform progress between integral walls** — for finitely many correspondences that each weakly increase their own coordinate, fix it only at integers and preserve the others, one iteration bound carries every point above m − ν into the region above m − η, for every word in the correspondences. Compactness and lower semicontinuity of the gain on the band are assumed ([`TauCeti.eventually_iterate_image_subset_of_eq_imp_intCast`](https://taucetiproject.org/docs/TauCeti/Dynamics/Correspondence.html#TauCeti.eventually_iterate_image_subset_of_eq_imp_intCast)). This is the abstract form of §1.4.
- **The quadratic relation for the companion operator** — for any endomorphisms T and U of a module over a commutative ring, the companion operator C satisfies C² − diag(T)∘C + diag(U) = 0, with no commutation hypothesis ([`Module.End.quadraticCompanion_sq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/QuadraticCompanion.html#Module.End.quadraticCompanion_sq)).
- **Lifting a residually separable quadratic** — in a commutative ring, if α − β is a unit and t − (α + β) and u − αβ are nilpotent, then X² − tX + u factors uniquely as (X − a)(X − b) with a ≡ α and b ≡ β modulo nilpotents ([`TauCeti.existsUnique_add_eq_and_mul_eq_of_isNilpotent`](https://taucetiproject.org/docs/TauCeti/RingTheory/Nilpotent/QuadraticSplitting.html#TauCeti.existsUnique_add_eq_and_mul_eq_of_isNilpotent)). This is the Hensel step of §6.4(a), proved without the local Artinian detour.
- **The graph decomposition of the companion operator** — for commuting T and U whose quadratic is residually split with distinct roots, M × M is the direct sum of the two root kernels of C, with no semisimplicity assumed ([`Module.End.exists_isCompl_ker_quadraticCompanion_sub_prodMap_of_isNilpotent`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/QuadraticCompanion.html#Module.End.exists_isCompl_ker_quadraticCompanion_sub_prodMap_of_isNilpotent)).
- **Root kernels are graphs** — for an invertible root ξ, the vectors on which C acts as diag(ξ) are exactly the pairs (f, −ξ⁻¹f) ([`Module.End.ker_quadraticCompanion_sub_prodMap_eq_graph`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/QuadraticCompanion.html#Module.End.ker_quadraticCompanion_sub_prodMap_eq_graph)). This is the computation behind the doubling injection of §6.3.

### Notable definitions and infrastructure

- **The doubling companion operator** — (x, y) ↦ (Tx + Uy, −x) on M × M ([`Module.End.quadraticCompanion`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/QuadraticCompanion.html#Module.End.quadraticCompanion)). It is invertible exactly when U is ([`Module.End.isUnit_quadraticCompanion_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/QuadraticCompanion.html#Module.End.isUnit_quadraticCompanion_iff)).
- **Diagonal operators commuting with C** — diag(S) commutes with C exactly when S commutes with T and U ([`Module.End.commute_prodMap_quadraticCompanion_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/QuadraticCompanion.html#Module.End.commute_prodMap_quadraticCompanion_iff)). This is the stability §6.3 needs when it restricts C and U_{w,2} to the kernel of the doubling map.
- **Progress counted by occurrences** — sufficiently many occurrences of one correspondence move the region d ≥ a into d ≥ b, whatever the other steps and their order ([`TauCeti.exists_le_count_imp_le_of_isCompact`](https://taucetiproject.org/docs/TauCeti/Dynamics/Correspondence.html#TauCeti.exists_le_count_imp_le_of_isCompact)). This is what lets the bound hold for products of the U_i and not just for powers of one.

### Roadmap coverage

Layer 6 is partial: §6.1 is done, and §6.4(a)–(b) are done abstractly, for any module and any commuting pair with residually distinct roots. Still missing are §6.4(c), the doubling map on each graph, and §§6.1a–6.3, which all need the Hilbert–Siegel special fibre. Layer 1 is partial in a thinner sense: the dynamical argument of §1.4 is proved abstractly, but the Morita degree of §1.1, the normalized U operators of §1.2 and the monotonicity of §1.3 are absent, so neither §1.3 nor §1.4 holds yet for the PEL variety. Layers 2–5 and 7–9 are untouched. The tree has no Kassaei continuation, Igusa towers, Hilbert–Siegel models or Sen operator.

## The frontier

- **PEL Morita degrees and U operators (§§1.1–1.3)** — the degree coordinate, the normalized correspondences and their monotonicity with its integral equality case. These wait on gap:pel-iwahori-complements, PELModuli and the degree theory of HodgeTateAndCanonicalSubgroups. §1.4 would then follow from the abstract theorem, given the compactness and semicontinuity it assumes; the README gets these from quasi-compactness and the maximum modulus principle (AdicSpacesPartIII §R2.10).
- **The doubling injection (§6.3)** — needs the operators U_Kli, U_Iw, Z and U_{w,2} on weight-two Hilbert–Siegel sections, with the commutations and quadratic relation of §4.10. It waits on gap:hilbert-siegel-models and the partial Igusa towers of Layer 4. Its linear-algebra input is complete.
- **The unit-root refinements (§6.4(c))** — the doubling map on the graph of ξ is f ↦ f − U_Iw⁻¹(ξ̃′f), and its injectivity is §6.3. This is the only part of §6.4 that remains.
- **Hasse commutation and low-weight vanishing (§6.1a)** — needs gap:partial-hasse-regularity and the special-fibre correspondences of §§4.4 and 4.7.
- **Layers 7–9** — these need completed cohomology of Shimura towers, higher Coleman functors and the integral complexes of HigherHidaAndColemanTheory, and cannot yet be stated.
