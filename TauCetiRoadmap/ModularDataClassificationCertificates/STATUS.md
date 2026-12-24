<!--tauceti-status:v1 {"roadmap":"ModularDataClassificationCertificates","to_sha":"56ba3b759ecb58aa601ae69eb88ca290a115dca3","ts":"2026-12-17T14:40:17Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"numerical-input carriers, CoreConditions, raw relabeling equivalence, NRW/Full admissibility, cyclotomic adapters, categorical convention comparison","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"rank 1–2 classification, rank 3–12 lists, K_ord and orbit budgets with lift adapter, finite raw fibres, branch bookkeeping, S-unit adapters","state":"partial"}],"readme_sha":"db714c6f32d61442051d200ad7e39f010c45f3a87d4363fda176c20f423277af","roadmap":"ModularDataClassificationCertificates","to_sha":"56ba3b759ecb58aa601ae69eb88ca290a115dca3"}-->
# Status: ModularDataClassificationCertificates

This file documents the status of the ModularDataClassificationCertificates roadmap up until `56ba3b7` (2026-12-17T14:40:17Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two pieces are in place, both stated for bare matrices and representations rather than for modular data. The first is the numerical Verlinde core: associativity, the unit rule, the fusion-matrix eigenvectors and the uniform fusion bound from finitely many dimension tuples. The second is the uniform order bound of §3.3.1, proved for representations of SL₂(ℤ/n) of dimension at most twelve. Nothing yet defines a modular datum, so there are no admissibility predicates, raw equivalence or linear lifts. The Layer 2 reductions and every concrete rank-one through rank-twelve classification statement have not begun.

### Named results

- **The uniform level bound** — if the translation [[1,1],[0,1]] has exact order n in a representation of SL₂(ℤ/n) of dimension at most twelve, over a field in which n is invertible, then n divides 2⁶·3³·5²·7·11·13·17·19·23 = 321253732800 ([`TauCeti.ModularData.level_dvd`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ModularData/LevelBound.html#TauCeti.ModularData.level_dvd)).
- **The square-unit bound** — in a finite-dimensional representation of SL_N(ℤ/n) where a unit-parameter transvection has exact order n, units prime to p with distinct squares modulo pᵉ (for pᵉ dividing n) number at most the dimension. It is already stated for any rank r, not only twelve ([`TauCeti.ModularData.length_le_finrank_of_nodup_map_sq`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ModularData/LevelBound.html#TauCeti.ModularData.length_le_finrank_of_nodup_map_sq)).
- **Verlinde associativity** — if S S† = c·1, the raw Verlinde coefficients are associative, with no symmetry, integrality or twist hypothesis ([`Matrix.verlinde_assoc`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ModularData/Verlinde.html#Matrix.verlinde_assoc)). The unit rule holds once the unit row and column agree and every dimension is nonzero ([`Matrix.verlinde_unit_left`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ModularData/Verlinde.html#Matrix.verlinde_unit_left)).
- **Eigenvectors of fusion matrices** — every row of S is a joint eigenvector of the fusion matrices, with eigenvalue S_mi/S_0m. This is the Verlinde contraction that §3.3.3 and §3.3.5 consume ([`Matrix.of_verlinde_mulVec`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ModularData/Verlinde.html#Matrix.of_verlinde_mulVec)).
- **The uniform fusion bound from finitely many dimension tuples** — if the absolute dimension tuples range over a fixed finite set, one natural number bounds every Verlinde coefficient. It rests on the triangle bound |N_ij^k| ≤ √δ · Σ_l 1/|d_l| and is the spectral half of §3.3.5 ([`Matrix.exists_norm_verlinde_le_of_finite`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ModularData/Verlinde.html#Matrix.exists_norm_verlinde_le_of_finite)).

### Notable definitions and infrastructure

- **Raw Verlinde coefficients** ([`Matrix.verlinde`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ModularData/Verlinde.html#Matrix.verlinde)) — N_ij^k = D⁻² Σ_l S_li S_lj conj(S_lk)/d_l, defined for any matrix and unit label, ready for the admissibility clauses to use.
- **Eigenvalue control of finite-order operators** — a finite-order endomorphism whose order is invertible in an algebraically closed field has its order determined by its eigenvalues ([`Module.End.pow_eq_one_of_forall_hasEigenvalue`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/End/FiniteOrder.html#Module.End.pow_eq_one_of_forall_hasEigenvalue)), and every prime-power factor of the order shows up in some eigenvalue. This lets the exact order of T or ρ(t) be read from its spectrum.

### Roadmap coverage

Layer 1 is partial. In §1.2 the spectral associativity and unit rule are proved, but the tree index holds none of the native carriers: the numerical-input structure, CoreConditions, SourceBalancing, the Gauss sum p⁺, the charge matrix and raw relabeling equivalence. The NRW and full admissibility predicates, the §1.1 cyclotomic and Galois denominator adapters and the §1.3 categorical convention comparison are also absent. Layer 2 is untouched. A search found no linear lifts or LiftConditions, no symmetric-sum lemma, no Ng–Wang–Wilson prime-power models and no integral dimension-type lemmas. Layer 3 is partial, and only through §3.3. The core theorem of §3.3.1 (n divides C) holds for representations of SL₂(ℤ/n), but it is not yet attached to lifts of modular data. The Verlinde contraction for §3.3.3 and the spectral fusion bound for §3.3.5 are proved. The rank-one and rank-two classifications, the rank 3–12 statements, finite raw fibres, branch bookkeeping and the S-unit reduction are not.

## The frontier

- **Numerical-input structure and core conditions** — define raw data (S, T, the dual involution) with CoreConditions and SourceBalancing, and restate the Verlinde theorems through them. Every later layer, including the level-bound adapter, needs this.
- **Rank one and rank two** — the eight-member rank-two classification needs only the numerical core, integer Verlinde witnesses and balancing. It is the nearest concrete classification target once the carriers exist.
- **Order-bound bookkeeping (§3.3.1)** — the representation-level theorem is done. What remains is the explicit 5376-element set K_ord, the rank-r orbit-budget sets and their cardinality table, and the passage to raw N and to every lifted level n_α. That passage waits on §2.1's lifts and the factorization of II.4(1).
- **Finite raw fibres of a fusion key (§3.3.3)** — the eigenvector theorem is in place. What remains is to reconstruct S from the joint eigenvalue tuples and to use S² = D²C to pin down duality.
- **Fixed-field S-unit reduction (§3.3.5)** — the spectral half is done. What remains is the integrality and P-unit argument for d_m²/δ, the norm-to-ideal-support adapter and the unit-equation finiteness theorem from SubspaceTheorem §8.2. The tree index does not hold that theorem.
