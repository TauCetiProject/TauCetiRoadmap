<!--tauceti-status:v1 {"roadmap":"LieGroupsPartII","to_sha":"a2251059e5999591264a2e4b653b6c0882f4d26c","ts":"2026-12-09T21:47:57Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the reductive Cartan datum, the reductivity criterion and conjugacy of Cartan involutions; blocked on LieGroups' CartanInvolution","state":"untouched"},{"id":"Layer 2","remaining":"restricted roots, conjugacy of maximal abelian subspaces, the two Weyl groups and the component condition","state":"untouched"},{"id":"Layer 3","remaining":"P = MAN, its Langlands decomposition and the minimal parabolic datum","state":"untouched"},{"id":"Layer 4","remaining":"the Bruhat decomposition over the restricted Weyl group with cell coordinates","state":"untouched"},{"id":"Layer 5","remaining":"the group 0L and the split component","state":"untouched"},{"id":"Layer 6","remaining":"the dynamical description on an Iwasawa triple (6.2) and the complexification criterion (6.3)","state":"partial"},{"id":"Layer 7","remaining":"IsSelfAdjointLinearGroup and polar decomposition, the dynamicalParabolic comparison, the minimal parabolic and Bruhat statements of 7.3, and 7.4","state":"partial"},{"id":"Layer 8","remaining":"real points of connected reductive groups as self-adjoint linear groups","state":"untouched"}],"readme_sha":"11d55071da95fc4e77de4271484072fbc3a40bd623f9875faa4c2eb679c36624","roadmap":"LieGroupsPartII","to_sha":"a2251059e5999591264a2e4b653b6c0882f4d26c"}-->
# Status: LieGroupsPartII

This file documents the status of the LieGroupsPartII roadmap up until `a225105` (2026-12-09T21:47:57Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 6's Tits-system statement (§6.1) is done. In Layer 7, the dynamic subgroups (§7.2) are done but for one comparison, and §7.3 has the groups `M` and `N_K(𝔞)`. Self-adjoint linear groups (§7.1) are only begun. Nothing exists for the minimal parabolic, the Bruhat decomposition, the abstract Layers 1–5 or Layer 8.

### Named results

- **Conjugation into a standard parabolic** — in any Tits system, [`g P_J g⁻¹ ≤ P_{J'}`](https://taucetiproject.org/docs/TauCeti/GroupTheory/TitsSystem/Parabolic/Conjugate.html#TauCeti.TitsSystem.conj_smul_standardParabolic_le_iff) holds exactly when `J ⊆ J'` and `g ∈ P_{J'}`, so [conjugate standard parabolics are equal](https://taucetiproject.org/docs/TauCeti/GroupTheory/TitsSystem/Parabolic/Conjugate.html#TauCeti.TitsSystem.conj_standardParabolic_eq_iff).
- **The Levi decomposition of the dynamic parabolic subgroup** — for a symmetric matrix `X` and a closed matrix group normalised by every `exp(tX)`, [every element of the dynamic parabolic subgroup factors uniquely as `l·u`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GeneralLinearGroup/Dynamic.html#Subgroup.existsUnique_dynamicLevi_mul_dynamicUnipotent). This is the matrix form of `Q = L ⋉ N`.
- **The parabolic meets its opposite in the Levi** — for symmetric `X` and a group stable under the inverse transpose, [the dynamic parabolic subgroup meets its image under `θ(g) = (g⁻¹)ᵀ` exactly in the dynamic Levi subgroup](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GeneralLinearGroup/Dynamic.html#Subgroup.dynamicParabolic_inf_map_inverseTranspose).
- **θ-transport of the dynamic subgroups** — for any matrix group `G` and any `X`, θ carries [the dynamic parabolic](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GeneralLinearGroup/Dynamic.html#Subgroup.map_inverseTranspose_dynamicParabolic) and unipotent subgroups of `X` onto those of `−Xᵀ` in `θG`, and [the Levi subgroup](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GeneralLinearGroup/Dynamic.html#Subgroup.map_inverseTranspose_dynamicLevi) onto that of `Xᵀ`.
- **The faithful Weyl action** — for any subgroup of `GL_m(ℝ)` and any space `𝔞` of matrices, [`N_K(𝔞)/M` acts faithfully on `𝔞`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Orthogonal/Normalizer.html#Subgroup.orthogonalWeylRepresentation_injective) by `H ↦ kHkᵀ`, and both groups are [compact](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Orthogonal/Normalizer.html#Subgroup.isCompact_orthogonalNormalizer) when the subgroup is closed. Its identification with `W_G` is not yet proved.

### Notable definitions and infrastructure

- **The dynamic subgroups of a matrix.** The [dynamic parabolic subgroup](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GeneralLinearGroup/Dynamic.html#Subgroup.dynamicParabolic) consists of the elements whose conjugates `exp(−tX)·g·exp(tX)` stay bounded as `t → +∞`. Its [unipotent](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GeneralLinearGroup/Dynamic.html#Subgroup.dynamicUnipotent) and [Levi](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GeneralLinearGroup/Dynamic.html#Subgroup.dynamicLevi) companions are the elements whose conjugates tend to `1` and the elements commuting with `X`.
- **The groups `M` and `N_K(𝔞)`.** The [orthogonal centralizer](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Orthogonal/Normalizer.html#Subgroup.orthogonalCentralizer) and [orthogonal normalizer](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Orthogonal/Normalizer.html#Subgroup.orthogonalNormalizer) are §7.3's `M = Z_K(𝔞)` and `N_K(𝔞)`, from which the matrix minimal parabolic `P = M·exp(𝔞)·N` and its Bruhat cells are built. At `𝔞 = 0` the normalizer is all of `K = G ∩ O(m)`, so compactness of `K` for closed `G` follows, although it is not stated separately.
- **The linear Lie algebra of a subgroup of units.** The [linear Lie algebra](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/Subgroup/Units.html#Subgroup.linearLieAlgebra) is the set of elements whose whole exponential line lies in the subgroup. For closed subgroups it is [the intrinsic Lie subalgebra](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/Subgroup/Units.html#Subgroup.linearLieSubalgebra_eq_map).

### Roadmap coverage

- **Layers 1–5 and 8** are untouched. Toward Layer 1 there is only a lemma that `B`-orthogonal complements of Lie submodules are Lie submodules under an adjoint hypothesis, the opening step of §1.1's reductivity criterion.
- **Layer 6** is partial. §6.1 is done, and so is its `GL₃(k)` example of non-conjugate maximal standard parabolics. The dynamical description on an Iwasawa triple (§6.2) and the complexification criterion (§6.3) are untouched.
- **Layer 7** is partial.
  - §7.2 is done except for the comparison of `dynamicParabolic` with RealSemisimpleLieGroups' `dynamicalParabolic`.
  - §7.1 has the linear Lie algebra API, and compactness of `K` follows as described above. `IsSelfAdjointLinearGroup`, the polar decomposition, the trace form and the diagonalisability of `ad X` have not landed.
  - In §7.3, the `M`/`N_K(𝔞)` items (subgroups of `K`, normality, compactness, faithful action) are done. Everything else in §7.3 has not started.
  - §7.4 is untouched.

## The frontier

- **Self-adjoint linear groups (§7.1)** — define `IsSelfAdjointLinearGroup` and prove the polar decomposition `g = k·exp(X)` with `X` symmetric, the trace form with its reductivity fields, and the diagonalisability of `ad X` for symmetric `X`. The polar decomposition is to come from LieGroups Layer 9.
- **Finishing §7.2** — identify `dynamicParabolic G X` with RealSemisimpleLieGroups' `dynamicalParabolic X` for closed `G` and `X` in the linear Lie algebra. This needs §7.1's Lie-group adapter.
- **The matrix minimal parabolic (§7.3)** — maximal abelian symmetric subspaces and regular elements, then `P = M·exp(𝔞)·N` with its Langlands decomposition, `N_K(𝔞)/M ≅ W_G`, the Bruhat decomposition over `N_K(𝔞)` with cell coordinates, and the component condition. The prerequisite is §7.1, and the README routes the deeper statements through §6.2 and the abstract Layers 2–4.
- **The abstract layers (1–5, §§6.2–6.3)** — these are blocked on LieGroups' `CartanInvolution`, with its finite central matrix-cover model, and on its `IwasawaData`.
- **Real points (Layer 8)** — `isSelfAdjointLinearGroup_of_zeroLocus` waits on §7.1 and on the component-condition work of Layers 2 and 7.
