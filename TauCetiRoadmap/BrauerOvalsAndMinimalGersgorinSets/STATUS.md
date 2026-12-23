<!--tauceti-status:v1 {"roadmap":"BrauerOvalsAndMinimalGersgorinSets","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e","ts":"2026-12-22T14:26:29Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"}],"readme_sha":"0a2dda0d5fd3d243b7a769b3cf0c127420bd6b8af698f0385ff13f77db806ff1","roadmap":"BrauerOvalsAndMinimalGersgorinSets","to_sha":"205ff033d96894445680797044cd2d741c4fcc4e"}-->
# Status: BrauerOvalsAndMinimalGersgorinSets

This file documents the status of the BrauerOvalsAndMinimalGersgorinSets roadmap up until `205ff03` (2026-12-22T14:26:29Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All three layers are done, so every target in the README is proved: Brauer's ovals and Ostrowski's discs, Brualdi's lemniscates, and Varga's minimal Geršgorin set together with both of its sharpness theorems. All that is left are the extensions the README explicitly leaves out of scope.

### Named results

- **Varga's spectral characterization of the minimal Geršgorin set**: the minimal set is exactly the set of eigenvalues of the matrices with the diagonal of `A` and off-diagonal entries of modulus at most those of `A` ([`Matrix.minimalGersgorinSet_eq_setOf_mem_spectrum`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MinimalGersgorin/Sharpness.html#Matrix.minimalGersgorinSet_eq_setOf_mem_spectrum)).
- **Varga's boundary theorem**: every boundary point of the minimal set is an eigenvalue of a matrix with the diagonal of `A` and off-diagonal entries of exactly the same moduli ([`Matrix.frontier_minimalGersgorinSet_subset`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MinimalGersgorin/Sharpness.html#Matrix.frontier_minimalGersgorinSet_subset)).
- **The spectral radius is a boundary point**: for an entrywise nonnegative real matrix on a nonempty index type, the spectral radius lies on the frontier of the complex minimal Geršgorin set ([`Matrix.ofReal_mem_frontier_minimalGersgorinSet`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MinimalGersgorin/Basic.html#Matrix.ofReal_mem_frontier_minimalGersgorinSet)).
- **Brualdi's theorem**: every eigenvalue of a weakly irreducible matrix lies in a lemniscate `Π_(i ∈ γ) |z − a_ii| ≤ Π_(i ∈ γ) r_i` over some circuit `γ` of its directed graph ([`Matrix.spectrum_subset_brualdiSet`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/BrualdiLemniscates.html#Matrix.spectrum_subset_brualdiSet)).
- **Sharpness of Brauer's ovals**: with at least three indices, the union of the ovals is exactly the set of eigenvalues of matrices with the same diagonal and the same row radii. This is the Varga–Krautstengl theorem ([`Matrix.setOf_mem_spectrum_rowRadius_eq_eq_brauerSet`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/BrauerOvals.html#Matrix.setOf_mem_spectrum_rowRadius_eq_eq_brauerSet)). With two indices the same holds if the radii are only bounded.

### Notable definitions and infrastructure

- **The minimal Geršgorin set** ([`Matrix.minimalGersgorinSet`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MinimalGersgorin/Basic.html#Matrix.minimalGersgorinSet)) is the intersection, over positive weights, of the weighted unions of row discs. Membership can be tested with a single nonzero nonnegative weight vector ([`Matrix.mem_minimalGersgorinSet_iff_exists_nonneg`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MinimalGersgorin/Basic.html#Matrix.mem_minimalGersgorinSet_iff_exists_nonneg)). That test is the common tool behind the inclusion in Brualdi's set, the spectral characterization and the boundary theorem.
- **The Collatz–Wielandt formula** for nonnegative matrices ([`Matrix.ofReal_le_spectralRadius_iff_forall_pos_exists_le_mulVec`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Nonnegative.html#Matrix.ofReal_le_spectralRadius_iff_forall_pos_exists_le_mulVec)) turns weighted row inequalities into statements about the Perron root. Varga's Perron-root criterion rests on it.
- **The cyclic case** ([`Matrix.minimalGersgorinSet_eq_of_isCycleOn`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MinimalGersgorin/Cycle.html#Matrix.minimalGersgorinSet_eq_of_isCycleOn)) computes the minimal set explicitly for a matrix carried by its diagonal and one spanning cycle: it is the closed lemniscate region of that cycle. This makes the README's worked example a theorem.

### Roadmap coverage

Layer 1 is done: Brauer's theorem 1.1, Ostrowski's discs 1.2, and both sharpness theorems 1.3 and 1.4. Layer 2 is done: Brualdi's theorem 2.1 and the inclusion of the lemniscates in the ovals 2.2. Layer 3 is done. It contains Varga's Perron-root criterion 3.1 ([`Matrix.mem_minimalGersgorinSet_iff`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MinimalGersgorin/Basic.html#Matrix.mem_minimalGersgorinSet_iff)), the spectral characterization 3.2, the boundary theorem 3.3, the inclusion in Brualdi's set 3.4 ([`Matrix.minimalGersgorinSet_subset_brualdiSet`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/MinimalGersgorin/Basic.html#Matrix.minimalGersgorinSet_subset_brualdiSet)) and the spectral radius on the boundary 3.5. Brauer's set and Ostrowski's discs are stated over any normed field, which is more general than the README asks.

## The frontier

No roadmap target remains. The README lists the following extensions as outside its scope, and a search of the tree finds none of them:

- **Eigenvalue counts in the components of a disconnected minimal set** (Varga 1965, Theorem 5). This is the minimal-set analogue of the Geršgorin count, which the README assigns to ConditioningAndPerturbation.
- **Boundary theorems of Brauer and Brualdi for irreducible matrices**: these are the counterparts, for ovals and lemniscates, of the boundary theorem now proved for the minimal set.
- **Sharpness of Brualdi's set** through closures of matrix families (Varga 2001, Theorem 2).
- **Ostrowski's mixed ovals and nonsingularity criteria** (Ostrowski 1951, Satz I, II and V), and minimal sets defined by column sums or other norms.
