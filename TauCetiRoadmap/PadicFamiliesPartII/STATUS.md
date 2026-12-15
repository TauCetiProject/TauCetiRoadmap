<!--tauceti-status:v1 {"roadmap":"PadicFamiliesPartII","to_sha":"ad6103861cb942a2d428fa5809705027a3c65a73","ts":"2026-12-15T01:00:22Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Morita degrees and normalized U operators; needs PEL moduli at Iwahori level (gap:pel-iwahori-complements)","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"Hilbert–Siegel models, partial Igusa towers and the commuting U operators through the quadratic relation of §4.10","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"§6.1 and §6.4(a)–(b) done; §6.4(c) and §§6.1a–6.3 need the Hilbert–Siegel special fibre of Layer 4","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"4cfc5657e1e245ce952bc110cc5557c2e6d08baeed8861ab57f12b0e235d0792","roadmap":"PadicFamiliesPartII","to_sha":"ad6103861cb942a2d428fa5809705027a3c65a73"}-->
# Status: PadicFamiliesPartII

This file documents the status of the PadicFamiliesPartII roadmap up until `ad61038` (2026-12-15T01:00:22Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** None of the four headline theorems is in reach yet. Each needs Shimura varieties, their compactifications and their coherent cohomology, which the roadmap says the pinned libraries do not have. What has landed is the algebra of Layer 6: all of §6.1, the doubling companion operator, and parts (a) and (b) of §6.4, the Hensel factorisation and the decomposition into two graphs. Layer 6 is therefore partial, and every other layer is untouched.

### Named results

- **The quadratic relation for the companion operator** — for any endomorphisms T and U of a module over a commutative ring, the companion operator C satisfies C² − diag(T)∘C + diag(U) = 0, with no commutation hypothesis ([`Module.End.quadraticCompanion_sq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/QuadraticCompanion.html#Module.End.quadraticCompanion_sq)).
- **Invertibility of the companion operator** — C is invertible exactly when U is, which proves more than the one direction the README asks for. The inverse is the explicit map (x, y) ↦ (−y, U⁻¹x + U⁻¹Ty) ([`Module.End.isUnit_quadraticCompanion_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/QuadraticCompanion.html#Module.End.isUnit_quadraticCompanion_iff)).
- **Lifting a residually separable quadratic** — in a commutative ring, if α − β is a unit and t − (α + β) and u − αβ are nilpotent, then X² − tX + u factors uniquely as (X − a)(X − b) with a ≡ α and b ≡ β modulo nilpotents ([`TauCeti.existsUnique_add_eq_and_mul_eq_of_isNilpotent`](https://taucetiproject.org/docs/TauCeti/RingTheory/Nilpotent/QuadraticSplitting.html#TauCeti.existsUnique_add_eq_and_mul_eq_of_isNilpotent)). This is the Hensel step of §6.4(a), proved without the local Artinian detour.
- **The graph decomposition of the companion operator** — for commuting T and U whose quadratic is residually split with distinct roots, M × M is the direct sum of the two root kernels of C. No semisimplicity is assumed ([`Module.End.exists_isCompl_ker_quadraticCompanion_sub_prodMap_of_isNilpotent`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/QuadraticCompanion.html#Module.End.exists_isCompl_ker_quadraticCompanion_sub_prodMap_of_isNilpotent)).
- **Root kernels are graphs** — for an invertible root ξ, the vectors on which C acts as diag(ξ) are exactly the pairs (f, −ξ⁻¹f) ([`Module.End.ker_quadraticCompanion_sub_prodMap_eq_graph`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/QuadraticCompanion.html#Module.End.ker_quadraticCompanion_sub_prodMap_eq_graph)). For a scalar ξ, the eigenvectors are characterised by Tf = ξf + ξ⁻¹Uf ([`Module.End.mem_eigenspace_quadraticCompanion_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/QuadraticCompanion.html#Module.End.mem_eigenspace_quadraticCompanion_iff)). This is the computation behind the doubling injection of §6.3.

### Notable definitions and infrastructure

- **The doubling companion operator** — (x, y) ↦ (Tx + Uy, −x) on M × M, the block matrix [[T, U], [−1, 0]] ([`Module.End.quadraticCompanion`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/QuadraticCompanion.html#Module.End.quadraticCompanion)). It also comes packaged as a unit when U is invertible ([`Module.End.quadraticCompanionUnit`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/QuadraticCompanion.html#Module.End.quadraticCompanionUnit)).
- **Diagonal operators commuting with C** — diag(S) commutes with C exactly when S commutes with T and U ([`Module.End.commute_prodMap_quadraticCompanion_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/QuadraticCompanion.html#Module.End.commute_prodMap_quadraticCompanion_iff)). This is the stability §6.3 needs when it restricts C and U_{w,2} to the kernel of the doubling map.
- **Roots inside the operator algebra** — for commuting T and U in an algebra, the lifted roots lie in the subalgebra the two generate ([`TauCeti.exists_mem_adjoin_add_eq_and_mul_eq_of_isNilpotent`](https://taucetiproject.org/docs/TauCeti/RingTheory/Nilpotent/QuadraticSplitting.html#TauCeti.exists_mem_adjoin_add_eq_and_mul_eq_of_isNilpotent)). So the roots commute with everything that commutes with T and U.

### Roadmap coverage

Layer 6 is partial. §6.1 is done in full. Of §6.4, parts (a) and (b) are done abstractly, for any module and any commuting pair of operators with residually distinct roots, so they will apply to the space M of the README once it exists. Part (c), the doubling map on each graph, is missing, as are §§6.1a–6.3, all of which need the Hilbert–Siegel special fibre. Layers 1–5 and 7–9 are untouched. That covers PEL degrees and continuation, singular Siegel weight, Hilbert coefficient geometry and families, completed cohomology, the Sen operator and the projective Hida modules. A search of the tree finds nothing on Kassaei continuation, Igusa towers, partial Hasse invariants, Hilbert–Siegel models or a Sen operator.

## The frontier

- **The doubling injection (§6.3)** — needs the operators U_Kli, U_Iw, Z and U_{w,2} on weight-two Hilbert–Siegel sections, together with the commutations and quadratic relation of §4.10. It waits on gap:hilbert-siegel-models and the partial Igusa towers of Layer 4. Its linear-algebra input is now complete.
- **The unit-root refinements (§6.4(c))** — the doubling map on the graph of ξ is f ↦ f − U_Iw⁻¹(ξ̃′f), and its injectivity is §6.3. With (a) and (b) in place, only this geometric step remains of §6.4.
- **Hasse commutation and low-weight vanishing (§6.1a)** — needs gap:partial-hasse-regularity and the special-fibre correspondences of §§4.4 and 4.7.
- **PEL Morita degrees (§1.1)** — the entry point to the first headline theorem. It waits on gap:pel-iwahori-complements and on PELModuli and HodgeTateAndCanonicalSubgroups.
- **Layers 7–9** — these depend on completed cohomology of Shimura towers, higher Coleman functors and the integral complexes of HigherHidaAndColemanTheory. None of them can be stated with what exists now.
