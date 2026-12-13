<!--tauceti-status:v1 {"roadmap":"BrauerOvalsAndMinimalGersgorinSets","to_sha":"faebe01bee4552a699d4676eca129a782bc73317","ts":"2026-12-07T10:52:47Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"Ostrowski's discs (1.2) and the sharpness theorems 1.3 and 1.4 realising oval points as eigenvalues","state":"partial"},{"id":"Layer 2","remaining":"define brualdiSet and weak irreducibility; prove Brualdi's theorem (2.1) and brualdiSet ⊆ brauerSet (2.2)","state":"untouched"},{"id":"Layer 3","remaining":"define minimalGersgorinSet and prove Varga's Perron-root criterion (3.1), which needs RegularSplittingsAndMMatrices 1.3","state":"untouched"}],"readme_sha":"0a2dda0d5fd3d243b7a769b3cf0c127420bd6b8af698f0385ff13f77db806ff1","roadmap":"BrauerOvalsAndMinimalGersgorinSets","to_sha":"faebe01bee4552a699d4676eca129a782bc73317"}-->
# Status: BrauerOvalsAndMinimalGersgorinSets

This file documents the status of the BrauerOvalsAndMinimalGersgorinSets roadmap up until `faebe01` (2026-12-07T10:52:47Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Brauer's ovals of Cassini are in place: the set is defined and Brauer's inclusion theorem is proved. The rest of Layer 1 is still open: Ostrowski's discs and the two sharpness theorems. Brualdi's lemniscates (Layer 2) and the minimal Geršgorin set (Layer 3) have not been started.

### Named results

- **Brauer's theorem on the ovals of Cassini** ([`Matrix.spectrum_subset_brauerSet`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/BrauerOvals.html#Matrix.spectrum_subset_brauerSet)): when there are at least two indices, every eigenvalue of a square matrix over a normed field lies in some oval `|z − a_ii| |z − a_jj| ≤ r_i r_j` with `i ≠ j`. This is milestone 1.1, stated more generally than the complex case the roadmap asks for.
- **The ovals refine the Geršgorin discs** ([`Matrix.brauerSet_subset_iUnion_closedBall`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/BrauerOvals.html#Matrix.brauerSet_subset_iUnion_closedBall)): every point of the union of the ovals lies in some disc `|z − a_ii| ≤ r_i`. The roadmap lists this as an example (Varga's Theorem A), not as a milestone.

### Notable definitions and infrastructure

- **The Brauer set** ([`Matrix.brauerSet`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/BrauerOvals.html#Matrix.brauerSet)) is the union of the ovals of Cassini. Several properties are proved for it. It is closed, it contains the diagonal entries once there are two indices, and it is monotone in the row radii when the diagonals agree ([`Matrix.brauerSet_mono`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/BrauerOvals.html#Matrix.brauerSet_mono)). Monotonicity gives the inclusion direction of the sharpness theorem 1.3.
- **The row estimate for an eigenvector** ([`Matrix.norm_sub_diag_mul_le_of_mulVec_eq_smul`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/BrauerOvals.html#Matrix.norm_sub_diag_mul_le_of_mulVec_eq_smul)): if `Ax = μx`, then `|μ − a_pp| |x_p| ≤ Σ_(k ≠ p) |a_pk| |x_k|` for every row `p`. This is the inequality that the routes of 2.1, 3.2 and 3.4 start from.

### Roadmap coverage

Layer 1 is partial: 1.1 (Brauer's theorem) is done. Ostrowski's discs (1.2) are open, and so are the sharpness theorems 1.3 and 1.4, which say the ovals are filled by eigenvalues of matrices with the same diagonal and smaller, or equal, row radii. Layer 2 (Brualdi's set, its inclusion theorem, and its containment in the Brauer set) is untouched. So is Layer 3 (the minimal Geršgorin set, Varga's Perron-root criterion and the results built on it).

## The frontier

- **Ovals filled by dominated matrices (1.3)**: the inclusion direction follows from 1.1 and [`Matrix.brauerSet_mono`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/BrauerOvals.html#Matrix.brauerSet_mono). What remains is the converse: realise each point of an oval as an eigenvalue of an explicit matrix that has a single 2×2 off-diagonal block. The roadmap spells out this construction.
- **Lemniscates inside the ovals (2.2)**: needs only the definition of `brualdiSet` and the product argument over a cyclic permutation. No spectral input is required.
- **Brualdi's theorem (2.1)**: define weak irreducibility and the Brualdi set, then run the circuit-chasing argument from the eigenvector row estimate already proved.
- **Ostrowski's discs (1.2)**: a Hölder argument combined with Mathlib's Geršgorin theorem for the endpoint exponents. It is independent of the rest of the layer.
- **Varga's Perron-root criterion (3.1)**: this opens Layer 3 and depends on RegularSplittingsAndMMatrices 1.3 (`spectralRadius_map_lt_one_iff`). From the supplied material it is not clear whether that supplier has landed.
