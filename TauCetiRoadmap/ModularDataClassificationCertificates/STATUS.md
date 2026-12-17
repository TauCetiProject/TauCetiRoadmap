<!--tauceti-status:v1 {"roadmap":"ModularDataClassificationCertificates","to_sha":"5979d7ef2c5457804270452c081457ab4442741f","ts":"2026-12-13T09:28:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"numerical-input carriers, CoreConditions, raw relabeling equivalence, NRW/Full admissibility, cyclotomic adapters, categorical convention comparison","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"rank 1–2 classification, rank 3–12 lists, order bound, finite raw fibres, branch bookkeeping, S-unit fusion bound adapters","state":"partial"}],"readme_sha":"7b39d90b6fd0c3c47a18f84bda8144d2bd2cc8a5b5651ca9e108b9f6cc7be93c","roadmap":"ModularDataClassificationCertificates","to_sha":"5979d7ef2c5457804270452c081457ab4442741f"}-->
# Status: ModularDataClassificationCertificates

This file documents the status of the ModularDataClassificationCertificates roadmap up until `5979d7e` (2026-12-13T09:28:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The numerical Verlinde core is in place: associativity, commutativity and the unit rule for raw Verlinde coefficients, plus the triangle bound on fusion coefficients. These hold for any row-orthogonal matrix S. Nothing defines a modular datum yet. The admissibility predicates, raw equivalence, linear lifts, the classification reductions of Layer 2 and every concrete classification statement are still open.

### Named results

- **Verlinde associativity** — if S S† = c·1, the raw Verlinde coefficients satisfy Σ_x N_ij^x N_xk^l = Σ_x N_jk^x N_ix^l, with no symmetry, integrality or twist hypothesis ([`Matrix.verlinde_assoc`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ModularData/Verlinde.html#Matrix.verlinde_assoc)).
- **The unit rule** — when the unit row and column of S agree and every dimension S_0l is nonzero, the unit label is a two-sided identity for the Verlinde coefficients ([`Matrix.verlinde_unit_left`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ModularData/Verlinde.html#Matrix.verlinde_unit_left), [`Matrix.verlinde_unit_right`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ModularData/Verlinde.html#Matrix.verlinde_unit_right)).
- **Eigenvectors of fusion matrices** — every row of S is a joint eigenvector of the fusion matrices (N_ij^k)_{j,k}, with eigenvalue S_mi/S_0m. This is the Verlinde contraction that §3.3.3 and §3.3.5 consume ([`Matrix.of_verlinde_mulVec`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ModularData/Verlinde.html#Matrix.of_verlinde_mulVec)).
- **The Verlinde triangle bound** — |N_ij^k| ≤ √δ · Σ_l 1/|d_l| ([`Matrix.norm_verlinde_le`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ModularData/Verlinde.html#Matrix.norm_verlinde_le)).
- **The uniform fusion bound from finitely many dimension tuples** — if the absolute dimension tuples range over a fixed finite set, one natural number bounds every Verlinde coefficient. This is §3.3.5's purely spectral target ([`Matrix.exists_norm_verlinde_le_of_finite`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ModularData/Verlinde.html#Matrix.exists_norm_verlinde_le_of_finite)).

### Notable definitions and infrastructure

- **Raw Verlinde coefficients** ([`Matrix.verlinde`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/ModularData/Verlinde.html#Matrix.verlinde)) — the formula N_ij^k = D⁻² Σ_l S_li S_lj conj(S_lk)/d_l, defined for any matrix and unit label. Every later admissibility clause and classification statement can refer to it directly.
- **Row-to-column orthogonality** ([`Matrix.conjTranspose_mul_eq_smul_one_of_mul_conjTranspose_eq_smul_one`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/RowOrthogonal.html#Matrix.conjTranspose_mul_eq_smul_one_of_mul_conjTranspose_eq_smul_one)) — S S† = c·1 implies S† S = c·1. Together with the entry bound |S_li| ≤ √δ ([`Matrix.norm_apply_le_sqrt_of_mul_conjTranspose_eq_smul_one`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/RowOrthogonal.html#Matrix.norm_apply_le_sqrt_of_mul_conjTranspose_eq_smul_one)), this is what the triangle bound runs on.

### Roadmap coverage

Layer 1 is partial. In §1.2 the spectral associativity and unit rule are proved, but the native carriers named there do not exist yet. Those are the numerical-input structure, CoreConditions, SourceBalancing, the Gauss sum p⁺ and the charge matrix, plus raw relabeling equivalence. The NRW and full admissibility predicates, the §1.1 cyclotomic and Galois denominator adapters, and the §1.3 categorical convention comparison are also missing. Layer 2 is untouched: the tree has no linear lifts, LiftConditions, symmetric-sum lemma, Weil models or integral dimension-type lemmas. Layer 3 is partial only through §3.3. The Verlinde contraction behind the §3.3.3 fibre argument and the spectral finite-dimensions fusion bound of §3.3.5 are proved. The rank-one and rank-two classifications, the rank 3–12 membership and exhaustiveness statements, the explicit order bound, finite raw fibres, branch bookkeeping and the fixed-field S-unit reduction are not. The tree index also has no affine unit-equation finiteness theorem `finite_setOf_sum_unit_eq_one`, though the nondegenerate-solution predicate it uses is there.

## The frontier

- **Numerical-input structure and core conditions** — define raw data (S, T, the dual involution) with CoreConditions and SourceBalancing, and restate the existing Verlinde theorems through them. Every later layer needs this.
- **Rank one and rank two** — the eight-member rank-two classification needs only the numerical core, integer Verlinde witnesses and balancing. It is the nearest concrete classification target once the carriers exist.
- **Raw relabeling equivalence** — simultaneous permutation fixing the unit, shown to be an equivalence relation and to preserve the core conditions.
- **Finite raw fibres of a fusion key** (§3.3.3) — the eigenvector theorem is already in place. What remains is to reconstruct S from the joint eigenvalue tuples, and to use S² = D²C to pin down duality.
- **Fixed-field S-unit reduction** (§3.3.5) — the spectral half is done. What remains is the integrality and P-unit argument for d_m²/δ, the norm-to-ideal-support adapter, and the unit-equation finiteness theorem it consumes, which SubspaceTheorem §8.2 owns and which the tree index does not hold.
