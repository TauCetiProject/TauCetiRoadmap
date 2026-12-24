<!--tauceti-status:v1 {"roadmap":"HomologicalStabilityOfGeneralLinearGroups","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d","ts":"2026-12-22T20:08:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"row and mixed frame kinds with full-range acyclicity (1.1), E(P,Q;n) and the parity rule (1.2), Nesterenko–Suslin and d¹ of Suslin's spectral sequence (1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"direct-sum degree bound (3.1), the relative spectral sequence (3.2), twisted stability (3.3–3.4)","state":"partial"}],"readme_sha":"e0f4bc10d0aa77d9f9ba2bfe64f5b19569daf33270a250b1b4a4f92d6dbf3018","roadmap":"HomologicalStabilityOfGeneralLinearGroups","to_sha":"a6aa384582d87000366d08332f0d2562829cbe9d"}-->
# Status: HomologicalStabilityOfGeneralLinearGroups

This file documents the status of the HomologicalStabilityOfGeneralLinearGroups roadmap up until `a6aa384` (2026-12-22T20:08:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1's group theory over semilocal rings is essentially complete. The frame spectral sequence there has its first page in terms of affine groups and a vanishing abutment, but not the Nesterenko–Suslin property or `d¹`. Layer 3.1 is done except for the direct-sum degree bound. No stability theorem is proved yet, and Layer 2 has not begun.

### Named results

- **Shapiro's lemma for frames and the first page of Suslin's spectral sequence** — over a semilocal ring, [the homology of `GL_n(R)` with coefficients in the permutation module on `p`-frames is that of the affine group `A_{n−p,p}(R)`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Stability/FrameSpectralSequence.html#TauCeti.groupHomologyFrameSystemIso). This gives [`E¹_(p,q) = H_q(A_{n−p,p}(R))`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Stability/FrameSpectralSequence.html#TauCeti.frameSpectralSequenceFirstPageXIso), and when the residue fields are infinite, [the abutment vanishes below the rank](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Stability/FrameSpectralSequence.html#TauCeti.isZero_groupHyperhomology_frameSystem_of_lt).
- **Acyclicity of the frame complex over semilocal rings** — when all residue fields are infinite, [the augmented complex of unimodular frames of `Rⁿ` is exact in every degree below `n`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/FrameComplex/Semilocal.html#TauCeti.frameSystem_chainComplex_exactAt_of_lt).
- **Transitivity on unimodular frames** — over a ring of Bass stable range at most `s`, [elementary matrices carry every `k`-frame of `Rⁿ` with `k + s ≤ n` to a standard frame](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UnimodularFrame/StableRange.html#TauCeti.HasStableRangeLE.exists_mem_elementarySubgroup_mul_eq_submatrix_one). A [relative form](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UnimodularFrame/StableRange.html#TauCeti.HasStableRangeLE.exists_mem_inf_columnRowFixingSubgroup_smul_eq_submatrix_one) fixes a disjoint standard frame, and [an affine form](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/FrameComplex/Affine.html#TauCeti.HasStableRangeLE.exists_mem_elementarySubgroup_smul_eq_rowFixingAffineFrameSystem) uses the group fixing the last row. Over a semilocal ring, [`GL_n` is transitive on `p`-frames for every `p`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/FrameComplex/Semilocal.html#TauCeti.isPretransitive_frameSystem).
- **The long exact sequence of relative group homology** — for `(f, φ) : (G, A) → (H, B)`, the groups `H_n(H, G; B, A)` fit into the exact sequence of Convention 5, as in [exactness at `H_n(G; A)`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Relative.html#TauCeti.relativeGroupHomology.exact_δ_map), and [vanish for the identity](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Relative.html#TauCeti.relativeGroupHomology.isZero_id).
- **Degrees of the basic coefficient systems** — [constant systems have degree `0`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Stability/Degree.html#TauCeti.GLCoefficientSystem.hasDegreeLE_zero_const). [The standard system `Rⁿ` has degree at most `1`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Stability/Degree.html#TauCeti.GLCoefficientSystem.hasDegreeLE_one_standard), and over a nontrivial ring [not `0`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Stability/Degree.html#TauCeti.GLCoefficientSystem.not_hasDegreeLE_zero_standard).

### Notable definitions and infrastructure

- **Van der Kallen's groups** — [`columnRowFixingSubgroup`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/ColumnRowFixing.html#TauCeti.columnRowFixingSubgroup) is `G^(P,Q)`. It has the [upper inclusion](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/ColumnRowFixing.html#TauCeti.stabilizeVanDerKallen), the identification of the square group with `GL` of the remaining coordinates, stabilisers of standard frames, and the inverse transpose `G^(P,Q) ≅ G^(Q,P)`. The earlier parallel `vanDerKallenSubgroup` is no longer in the tree.
- **Relative groups of a coefficient system** — [`Rel_m^n(ρ)`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Stability/RelativeHomology.html#TauCeti.GLCoefficientSystem.relativeHomology) is the relative homology of the stabilization paired with `F_n`. Twisted stability (3.3) asserts they vanish.
- **The degree of a coefficient system** — [`HasDegreeLE`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Stability/Degree.html#TauCeti.GLCoefficientSystem.HasDegreeLE) follows van der Kallen's recursion through a split `τ : ρ → Σρ` and cokernels of systems.

### Roadmap coverage

**Layer 1 is partial.**

- **1.1:** `G^(P,Q)` and its stabilisers are done. So is transitivity for frames in a free summand and for affine frames under the row-fixing group. The frame and affine-frame complexes are exact in degrees `0` and `1`. Three things are missing: the row and mixed kinds, acyclicity in the full range `n − t − 2 − sdim`, and transitivity in van der Kallen's general `(P,Q)` setting for the non-free kinds.
- **1.2:** the general hyperhomology spectral sequence exists, but `E(P, Q; n)` and the `d¹` parity rule do not.
- **1.3:** the affine group, stabilisers, semilocal transitivity, acyclicity, Shapiro's identification of `E¹` and the vanishing abutment are done. The Nesterenko–Suslin property and the differentials are missing.

**Layer 2 is untouched.** No stabilization theorem for `E_n` or the infinite-residue-field range is in the tree.

**Layer 3 is partial.** 3.1 is done except for `deg(ρ ⊕ ρ') ≤ max`. 3.4 has only `standardRep`. 3.2 and 3.3 have nothing.

## The frontier

- **The Nesterenko–Suslin property** — prove that `affineInclusion` is bijective on `H_k(−; ℤ)` over a semilocal ring with infinite residue fields. With it, the existing `E¹` identification becomes `H_s(GL_(n−r))`, and 2.3 comes within reach.
- **The differentials of Suslin's spectral sequence** — compute `d¹` as the stabilization map for `r` even and zero for `r` odd.
- **The spectral sequence of 1.2** — build `E(P, Q; n)` from the hyperhomology spectral sequence and prove the parity rule. All of 2.1 waits on it.
- **Frame complexes of `G^(P,Q)` in van der Kallen's range** — add the row and mixed kinds and prove `d`-acyclicity beyond degree `1`. The inverse transpose `G^(P,Q) ≅ G^(Q,P)` is a natural route to the row kind.
- **The rest of 3.1 and the relative spectral sequence** — prove the direct-sum degree bound, then build 3.2 from the mapping-cone machinery that now underlies `Rel_m^n(ρ)`.
