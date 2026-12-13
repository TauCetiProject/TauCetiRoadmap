<!--tauceti-status:v1 {"roadmap":"HomologicalStabilityOfGeneralLinearGroups","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675","ts":"2026-12-04T23:25:46Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"frame-complex actions of all four kinds (1.1), the spectral sequence (1.2), the Nesterenko-Suslin property and Suslin's spectral sequence (1.3)","state":"partial"},{"id":"Layer 2","state":"untouched"},{"id":"Layer 3","remaining":"degree of a coefficient system and relative groups (3.1), the relative spectral sequence (3.2), twisted stability (3.3-3.4)","state":"partial"}],"readme_sha":"e0f4bc10d0aa77d9f9ba2bfe64f5b19569daf33270a250b1b4a4f92d6dbf3018","roadmap":"HomologicalStabilityOfGeneralLinearGroups","to_sha":"cf3aa02a260d1ea38cf3c9892da121d2430ed675"}-->
# Status: HomologicalStabilityOfGeneralLinearGroups

This file documents the status of the HomologicalStabilityOfGeneralLinearGroups roadmap up until `cf3aa02` (2026-12-04T23:25:46Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The group theory under Layer 1 is largely in place: van der Kallen's groups `G^(P,Q)`, the affine group, stabilisers of standard frames, and transitivity on unimodular frames in the stable range. Layer 3 has begun with coefficient systems. No homological statement of the roadmap is proved yet: the spectral sequences, the Nesterenko–Suslin property and every stability theorem are still to come, and Layer 2 has not begun.

### Named results

- **Transitivity on unimodular frames in the stable range** — over a commutative ring of Bass stable range at most `s`, [every unimodular `k`-frame of `Rⁿ` with `k + s ≤ n` is moved to a standard frame by an elementary matrix](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UnimodularFrame/StableRange.html#TauCeti.HasStableRangeLE.exists_mem_elementarySubgroup_smul_eq_submatrix_one), so the [`GL_n`-orbit of such a frame](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UnimodularFrame/StableRange.html#TauCeti.HasStableRangeLE.orbit_eq_unimodularFrames) is the set of all of them. A [relative form](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UnimodularFrame/StableRange.html#TauCeti.HasStableRangeLE.exists_mem_inf_vanDerKallenSubgroup_smul_eq_submatrix_one) does the same while fixing a disjoint standard frame.
- **Stably free modules over semilocal rings are free** — [over a commutative ring with finitely many maximal ideals, every finitely generated stably free module is free](https://taucetiproject.org/docs/TauCeti/Algebra/Module/StablyFree/Semilocal.html#Module.free_of_isStablyFree_of_finite_maximalSpectrum). In the roadmap's route this completes frames to bases over semilocal rings.
- **Stabilisers of standard frames in van der Kallen's groups** — [the stabiliser of the standard frame `(e_(f a))_a` in `G^(P,Q)` is `G^(P ∪ range f, Q)`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/VanDerKallen.html#TauCeti.stabilizer_vanDerKallenSubgroup_submatrix_one). In `GL_n` itself, [the stabiliser of `(e₁, …, e_r)` is the affine group `A_{n−r,r}(R)`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Affine.html#TauCeti.stabilizerCastLEEquivAffineGroup). Through Shapiro's lemma these supply the `E¹`-terms of the spectral sequences.
- **The standard coefficient system is strongly central** — [the column vectors `Rⁿ`, with `v ↦ (v; 0)`, form a strongly central system](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Stability/CoefficientSystem.html#TauCeti.GLCoefficientSystem.isStronglyCentral_standard), as do the [constant systems](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Stability/CoefficientSystem.html#TauCeti.GLCoefficientSystem.isStronglyCentral_const).

### Notable definitions and infrastructure

- **Van der Kallen's groups** — [`TauCeti.vanDerKallenSubgroup`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/VanDerKallen.html#TauCeti.vanDerKallenSubgroup) is `G^(P,Q)`, the matrices fixing the standard columns indexed by `P` and the standard rows indexed by `Q`. It has the [upper inclusion](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/VanDerKallen.html#TauCeti.stabilizeVanDerKallen) along the stabilization and the [square group `G^(T,T)` identified with `GL`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/VanDerKallen.html#TauCeti.vanDerKallenSubgroupEquiv) of the remaining coordinates, the groups that index the spectral sequences of 1.2 and 3.2.
- **The affine group** — [`TauCeti.affineGroup`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Affine.html#TauCeti.affineGroup) consists of the block matrices `(g 0; u 1)`, with the inclusion `g ↦ diag(g, 1)` and its retraction. This is the object of the Nesterenko–Suslin property.
- **Coefficient systems** — [`TauCeti.GLCoefficientSystem`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Stability/CoefficientSystem.html#TauCeti.GLCoefficientSystem) is a sequence of integral `GL_n(R)`-representations with structure maps linear along the stabilization. Together with the [shift](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Stability/CoefficientSystem.html#TauCeti.GLCoefficientSystem.shift) `Σρ` and the [map `τ : ρ ⟶ Σρ`](https://taucetiproject.org/docs/TauCeti/RepresentationTheory/Homological/GroupHomology/Stability/CoefficientSystem.html#TauCeti.GLCoefficientSystem.toShift) of a central system, this is what the definition of degree in 3.1 needs.

### Roadmap coverage

Layer 1 is partial, and only in its group theory.

- **1.1:** the groups `G^(P,Q)` with their upper inclusion, square subgroup and stabilisers of standard frames are done. Transitivity is proved for frames in a free summand, in the stable range. The actions on the four kinds of frame complex, and transitivity for affine, row and mixed frames, are not.
- **1.2:** nothing has landed.
- **1.3:** the affine-group API and the stabiliser identification are done, and so is the input that stably free modules over semilocal rings are free. Transitivity over semilocal rings for all `r ≤ n` is not stated as such. The Nesterenko–Suslin property and Suslin's spectral sequence are missing.

Layer 2 is untouched. Layer 3 is partial: 3.1 has coefficient systems, morphisms, the central and strongly central conditions, the shift and `τ`, and the constant and standard examples, and 3.4 has `standardRep`. Still missing are the degree, the splitting of `Σρ`, `ker τ` and `coker τ` as systems, the relative groups `Rel_m^n(ρ)`, and all of 3.2–3.4's theorems.

## The frontier

- **Transitivity on frames over semilocal rings** — combine stable range one for semilocal rings (AlgebraicKTheory 4.2) with the frame transitivity above. The `k = n` case is trivial. Together these give 1.3's statement for every `r ≤ n`.
- **The degree of a coefficient system** — define the splitting of `Σρ`, `coker τ` as a system and the degree, then prove that constant systems have degree `0` and the standard system degree `1`.
- **Frame complexes as `G^(P,Q)`-sets** — make `G^(P,Q)` act on SchemeKTheoryOperations §6.7's frame complexes of all four kinds, and prove transitivity for the affine, row and mixed kinds. This depends on §6.7's frames.
- **The Nesterenko–Suslin property** — prove that `affineInclusion` is a bijection on `H_k(−; ℤ)` over a semilocal ring with infinite residue fields.
- **The spectral sequence of 1.2** — build it from §6.7's hyperhomology spectral sequence and Shapiro's lemma, together with the `d¹` parity rule. Suslin's spectral sequence and all of Layer 2 wait on it.
