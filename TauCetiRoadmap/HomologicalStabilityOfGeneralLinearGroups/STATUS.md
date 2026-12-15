<!--tauceti-status:v1 {"roadmap":"HomologicalStabilityOfGeneralLinearGroups","to_sha":"844a816956a453f61f7275f80c1c70fd396a822f","ts":"2026-12-14T00:41:32Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"G^(P,Q) frame complexes of all kinds in van der Kallen's range (1.1), the spectral sequence (1.2), Nesterenko–Suslin and Suslin's spectral sequence (1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"relative groups Rel_m^n(ρ) and the direct-sum degree bound (3.1), the relative spectral sequence (3.2), twisted stability (3.3–3.4)","state":"partial"}],"readme_sha":"e0f4bc10d0aa77d9f9ba2bfe64f5b19569daf33270a250b1b4a4f92d6dbf3018","roadmap":"HomologicalStabilityOfGeneralLinearGroups","to_sha":"844a816956a453f61f7275f80c1c70fd396a822f"}-->
# Status: HomologicalStabilityOfGeneralLinearGroups

This file documents the status of the HomologicalStabilityOfGeneralLinearGroups roadmap up until `844a816` (2026-12-14T00:41:32Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Most of the group theory and combinatorics of Layer 1 is in place: van der Kallen's groups, the affine group, stabilisers of standard frames, transitivity on frames, and acyclicity of the frame complex over semilocal rings with infinite residue fields. Layer 3's definitions now reach the degree of a coefficient system. No homological statement is proved yet: the spectral sequences, the Nesterenko–Suslin property and every stability theorem are still to come, and Layer 2 has not begun.

### Named results

- **Acyclicity of the frame complex over semilocal rings** — over a semilocal ring whose residue fields are all infinite, [the augmented complex of unimodular frames of `Rⁿ` is exact in every degree below `n`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/FrameComplex/Semilocal.html#TauCeti.frameSystem_chainComplex_exactAt_of_lt). This is the `(n − 2)`-acyclicity that Suslin's spectral sequence in 1.3 rests on.
- **Transitivity on unimodular frames** — over a ring of Bass stable range at most `s`, [every unimodular `k`-frame of `Rⁿ` with `k + s ≤ n` is moved to a standard frame by an elementary matrix](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UnimodularFrame/StableRange.html#TauCeti.HasStableRangeLE.exists_mem_elementarySubgroup_smul_eq_submatrix_one). Over a semilocal ring, [`GL_n` is transitive on unimodular `k`-frames for every `k`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UnimodularFrame/Semilocal.html#TauCeti.exists_smul_eq_of_mul_eq_one), with [stably free modules being free](https://taucetiproject.org/docs/TauCeti/Algebra/Module/StablyFree/Semilocal.html#Module.free_of_isStablyFree_of_finite_maximalSpectrum) as the input.
- **Stabilisers of standard frames** — [in `G^(P,Q)` the stabiliser of a standard frame is again a van der Kallen group](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/VanDerKallen.html#TauCeti.stabilizer_vanDerKallenSubgroup_submatrix_one). In `GL_n` [the stabiliser of `(e₁, …, e_r)` is the affine group `A_{n−r,r}(R)`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Affine.html#TauCeti.stabilizerCastLEEquivAffineGroup).
- **The standard system has degree one** — the column vectors `Rⁿ` form a system [of degree at most `1`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Stability/Degree.html#TauCeti.GLCoefficientSystem.hasDegreeLE_one_standard), and over a nontrivial ring [not of degree `0`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Stability/Degree.html#TauCeti.GLCoefficientSystem.not_hasDegreeLE_zero_standard). Constant systems [have degree `0`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Stability/Degree.html#TauCeti.GLCoefficientSystem.hasDegreeLE_zero_const).

### Notable definitions and infrastructure

- **Van der Kallen's groups** — [`TauCeti.vanDerKallenSubgroup`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/VanDerKallen.html#TauCeti.vanDerKallenSubgroup) is `G^(P,Q)`, with its upper inclusion and square subgroup. These are the groups that index the spectral sequences of 1.2 and 3.2.
- **Column systems and their chain complexes** — [`TauCeti.ColumnSystem.chainComplex`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/FrameComplex.html#TauCeti.ColumnSystem.chainComplex) is the augmented complex of permutation representations attached to a face-closed family of matrices with a group action. The frame complex and the affine frame complex are instances, and a coning criterion proves exactness for any such family.
- **The degree of a coefficient system** — [`HasDegreeLE`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Stability/Degree.html#TauCeti.GLCoefficientSystem.HasDegreeLE) follows van der Kallen's recursive definition through a split `τ : ρ → Σρ` and the [cokernel](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Stability/CoefficientSystem.html#TauCeti.GLCoefficientSystem.coker) of coefficient systems. It is the hypothesis of twisted stability.

### Roadmap coverage

**Layer 1 is partial.**

- **1.1:** the groups `G^(P,Q)` and their stabilisers are done, and so is transitivity on frames in a free summand in the stable range. The frame and affine-frame complexes carry group actions and are exact in degrees `0` and `1`. Three things are missing: the row and mixed kinds, acyclicity in the full range `n − t − 2 − sdim`, and transitivity for the non-free-summand kinds.
- **1.2:** the general hyperhomology spectral sequence exists as [`groupHyperhomologySpectralSequence`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Hyperhomology.html#HomologicalComplex.groupHyperhomologySpectralSequence), but `E(P, Q; n)` has not been built from it.
- **1.3:** the affine group, the stabiliser identification, semilocal transitivity and acyclicity are done. The Nesterenko–Suslin property and Suslin's spectral sequence are not.

**Layer 2 is untouched.**

**Layer 3 is partial.** 3.1 has coefficient systems, centrality, the shift, `τ`, cokernels and the degree, with the constant and standard examples. Its remaining pieces are the bound `deg(ρ ⊕ ρ') ≤ max` and the relative groups `Rel_m^n(ρ)` with their long exact sequence. 3.4 has only `standardRep`, and 3.2 and 3.3 have nothing.

## The frontier

- **Suslin's spectral sequence** — the acyclicity, transitivity and stabiliser inputs over semilocal rings with infinite residue fields are now all present. What remains is to feed the frame complex into the hyperhomology spectral sequence, identify `E¹` by Shapiro's lemma, and compute `d¹`. Identifying `E¹` with `H_s(GL_(n−r))` needs the Nesterenko–Suslin property.
- **The Nesterenko–Suslin property** — prove that `affineInclusion` is bijective on `H_k(−; ℤ)` over a semilocal ring with infinite residue fields.
- **Relative groups of a coefficient system** — define `Rel_m^n(ρ)` as the homology of the mapping cone of the induced map on chains, with its long exact sequence. This finishes 3.1 and is the input of the relative spectral sequence of 3.2.
- **Frame complexes of `G^(P,Q)` in van der Kallen's range** — add the row and mixed kinds and prove `d`-acyclicity with `d = n − t − 2 − sdim` beyond degree `1`. Also prove transitivity for the affine, row and mixed kinds.
- **The spectral sequence of 1.2** — build `E(P, Q; n)` from the hyperhomology spectral sequence, then prove the `d¹` parity rule. All of Layer 2 waits on it.
