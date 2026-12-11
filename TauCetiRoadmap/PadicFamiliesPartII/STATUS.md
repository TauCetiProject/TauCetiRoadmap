<!--tauceti-status:v1 {"roadmap":"PadicFamiliesPartII","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907","ts":"2026-12-05T22:30:39Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Morita degrees and normalized U operators; needs PEL moduli at Iwahori level (gap:pel-iwahori-complements)","state":"untouched"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","state":"untouched"},{"id":"Layer 4","remaining":"Hilbert–Siegel models, partial Igusa towers and the commuting U operators through the quadratic relation of §4.10","state":"untouched"},{"id":"Layer 5","state":"untouched"},{"id":"Layer 6","remaining":"§6.1 done; §6.4 still needs the Hensel factorisation and graph decomposition; §§6.1a–6.3 need Hilbert–Siegel geometry","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","state":"untouched"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"4cfc5657e1e245ce952bc110cc5557c2e6d08baeed8861ab57f12b0e235d0792","roadmap":"PadicFamiliesPartII","to_sha":"68e6e891de3ec36fdda9d845a25db1ced3d7e907"}-->
# Status: PadicFamiliesPartII

This file documents the status of the PadicFamiliesPartII roadmap up until `68e6e89` (2026-12-05T22:30:39Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** None of the four headline theorems is in reach yet: each needs Shimura varieties, their compactifications and their coherent cohomology, which the roadmap says the pinned libraries do not have. What has landed is the one target that can be stated with what exists now, the algebra of the doubling companion operator (§6.1), plus two lemmas that §6.4 will use. Layer 6 is therefore partial. Every other layer is untouched.

### Named results

- **The quadratic relation for the companion operator** — for any endomorphisms T and U of a module over a commutative ring, the companion operator C satisfies C² − diag(T)∘C + diag(U) = 0, with no commutation hypothesis ([`Module.End.quadraticCompanion_sq`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/QuadraticCompanion.html#Module.End.quadraticCompanion_sq)).
- **Invertibility of the companion operator** — C is invertible exactly when U is, which goes beyond the one direction the README asks for; the inverse is the explicit map (x, y) ↦ (−y, U⁻¹x + U⁻¹Ty) ([`Module.End.isUnit_quadraticCompanion_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/QuadraticCompanion.html#Module.End.isUnit_quadraticCompanion_iff)).
- **Eigenvectors of the companion operator are graphs** — for a unit scalar ξ, the ξ-eigenvectors of C are exactly the pairs (f, −ξ⁻¹f) with Tf = ξf + ξ⁻¹Uf, which is the computation behind the doubling injection of §6.3 ([`Module.End.mem_eigenspace_quadraticCompanion_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/QuadraticCompanion.html#Module.End.mem_eigenspace_quadraticCompanion_iff)). A version with ξ an invertible endomorphism is also proved ([`Module.End.quadraticCompanion_apply_eq_prodMap_apply_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/QuadraticCompanion.html#Module.End.quadraticCompanion_apply_eq_prodMap_apply_iff)).
- **Splitting the companion relation** — if X² − TX + U factors as (X − a)(X − b) with a and b commuting, then (C − diag(a))(C − diag(b)) = 0. This is the step from a factorisation to an annihilating relation that §6.4(a) needs ([`Module.End.quadraticCompanion_sub_prodMap_mul_sub_prodMap`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/QuadraticCompanion.html#Module.End.quadraticCompanion_sub_prodMap_mul_sub_prodMap)).

### Notable definitions and infrastructure

- **The doubling companion operator** — (x, y) ↦ (Tx + Uy, −x) on M × M, the block matrix [[T, U], [−1, 0]] ([`Module.End.quadraticCompanion`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/QuadraticCompanion.html#Module.End.quadraticCompanion)). It also comes packaged as a unit when U is invertible ([`Module.End.quadraticCompanionUnit`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/QuadraticCompanion.html#Module.End.quadraticCompanionUnit)). A further lemma says that a diagonal operator commutes with C exactly when it commutes with T and U ([`Module.End.commute_prodMap_quadraticCompanion_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/QuadraticCompanion.html#Module.End.commute_prodMap_quadraticCompanion_iff)). That is the stability §6.3 needs when it restricts C and U_{w,2} to the kernel of the doubling map.

### Roadmap coverage

Layer 6 is partial. §6.1 is done in full, and of §6.4 the companion relation (C − a)(C − b) = 0 and the graph description of eigenvectors are in place. The rest of §6.4 is missing: the Hensel factorisation over the local Artinian algebra E and the decomposition of M ⊕ M into two graphs. §§6.1a–6.3 have not started, since they need the Hilbert–Siegel special fibre. Layers 1–5 and 7–9 are untouched: PEL degrees and continuation, singular Siegel weight, Hilbert coefficient geometry and families, completed cohomology, the Sen operator and the projective Hida modules.

## The frontier

- **The algebraic half of §6.4** — over a local Artinian commutative algebra E of operators, use Hensel's lemma to lift a residually separable factorisation of X² − TX + U, then show that M ⊕ M is the direct sum of the two eigen-graphs, keeping any nilpotent part. Nothing here is geometric. With the splitting lemma above, this is the nearest target.
- **The doubling injection (§6.3)** — needs the operators U_Kli, U_Iw, Z and U_{w,2} on weight-two Hilbert–Siegel sections, together with the commutations and quadratic relation of §4.10. That waits on gap:hilbert-siegel-models and the partial Igusa towers of Layer 4.
- **Hasse commutation and low-weight vanishing (§6.1a)** — needs gap:partial-hasse-regularity and the special-fibre correspondences of §§4.4 and 4.7.
- **PEL Morita degrees (§1.1)** — the entry point to the first headline theorem. It waits on gap:pel-iwahori-complements and on PELModuli and HodgeTateAndCanonicalSubgroups.
- **Layers 7–9** — these depend on completed cohomology of Shimura towers, higher Coleman functors and the integral complexes of HigherHidaAndColemanTheory. No part of them can be stated with what exists now.
