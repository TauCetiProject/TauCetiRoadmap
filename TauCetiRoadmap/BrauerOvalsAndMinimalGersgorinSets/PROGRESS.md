# Progress log: BrauerOvalsAndMinimalGersgorinSets

An append-only record of what landed on the BrauerOvalsAndMinimalGersgorinSets roadmap, one section per window of
merged pull requests, oldest first. Generated; the prose is not security-validated.
For a current snapshot instead, read `STATUS.md` beside this file.

<!--tauceti-progress:v1 {"from_sha":"d5dac66b1c709fb098fc9c9fbe37c3a064502158","prs":[54991],"roadmap":"BrauerOvalsAndMinimalGersgorinSets","to_sha":"faebe01bee4552a699d4676eca129a782bc73317"}-->
## BrauerOvalsAndMinimalGersgorinSets: 2026-12-07 to 2026-12-07 (`d5dac66` to `faebe01`)

The roadmap opens with Brauer's theorem on the ovals of Cassini ([`Matrix.spectrum_subset_brauerSet`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/BrauerOvals.html#Matrix.spectrum_subset_brauerSet)): for a square matrix with at least two indices, every eigenvalue `λ` satisfies `|λ − a_ii| |λ − a_jj| ≤ r_i r_j` for some pair `i ≠ j`, where `r_i` is the deleted row sum. The ovals are packaged as [the Brauer set](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/BrauerOvals.html#Matrix.brauerSet). Both the set and the theorem are stated over any normed field, not only over ℂ as the roadmap requires (TauCeti#54991).

The same work gives the set its basic properties. It is closed, it is empty over a one-point index type, it contains the diagonal entries once there are two indices, and it is monotone in the row radii when the diagonals agree. That monotonicity is the easy half of the sharpness result 1.3. The set also lies inside the union of the Geršgorin discs ([`Matrix.brauerSet_subset_iUnion_closedBall`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/BrauerOvals.html#Matrix.brauerSet_subset_iUnion_closedBall)), so Brauer's inclusion really does sharpen Geršgorin's. Ostrowski's discs, the two sharpness theorems and the later layers have not been started.
