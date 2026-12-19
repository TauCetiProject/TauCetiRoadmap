<!--tauceti-status:v1 {"roadmap":"LieGroupsPartII","to_sha":"e615ac61a44bf1f2784c9f056ba69b98363710c5","ts":"2026-12-15T10:12:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the reductive Cartan datum, the reductivity criterion and conjugacy of Cartan involutions; blocked on LieGroups' group-level CartanInvolution","state":"untouched"},{"id":"Layer 2","remaining":"restricted roots, conjugacy of maximal abelian subspaces, the two Weyl groups and the component condition","state":"untouched"},{"id":"Layer 3","remaining":"P = MAN, its Langlands decomposition and the minimal parabolic datum","state":"untouched"},{"id":"Layer 4","remaining":"the Bruhat decomposition over the restricted Weyl group with cell coordinates","state":"untouched"},{"id":"Layer 5","remaining":"the group 0L and the split component","state":"untouched"},{"id":"Layer 6","remaining":"the dynamical description on an Iwasawa triple (6.2) and the complexification criterion (6.3)","state":"partial"},{"id":"Layer 7","remaining":"IsSelfAdjointLinearGroup with trace form and reductivity fields, the dynamicalParabolic comparison, 7.3 beyond M, N_K(a) and nonnegEigenspaces, and 7.4","state":"partial"},{"id":"Layer 8","remaining":"real points of connected reductive groups as self-adjoint linear groups","state":"untouched"}],"readme_sha":"1faf1ffcbaeea99ef323bbbca05b6f69661409773e50c45a799fa4339873ed48","roadmap":"LieGroupsPartII","to_sha":"e615ac61a44bf1f2784c9f056ba69b98363710c5"}-->
# Status: LieGroupsPartII

This file documents the status of the LieGroupsPartII roadmap up until `e615ac6` (2026-12-15T10:12:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 6's Tits-system statement (§6.1) is done. Layer 7, the self-adjoint matrix model, is the only other layer with work in it. Its dynamic subgroups (§7.2) are done except for one comparison, and most analytic ingredients of §7.1 are now in the tree, but the predicate `IsSelfAdjointLinearGroup` is not. §7.3 has only its first objects. Nothing exists for the abstract Layers 1–5, for §§6.2–6.3 or for Layer 8.

### Named results

- **Conjugation into a standard parabolic**: in any Tits system, [`g P_J g⁻¹ ≤ P_{J'}`](https://taucetiproject.org/docs/TauCeti/GroupTheory/TitsSystem/Parabolic/Conjugate.html#TauCeti.TitsSystem.conj_smul_standardParabolic_le_iff) holds exactly when `J ⊆ J'` and `g ∈ P_{J'}`, so conjugate standard parabolics are equal.
- **The Levi decomposition of the dynamic parabolic subgroup**: for a symmetric `X` and a closed matrix group normalised by every `exp(tX)`, [every element of the dynamic parabolic subgroup factors uniquely as `l·u`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GeneralLinearGroup/Dynamic.html#Subgroup.existsUnique_dynamicLevi_mul_dynamicUnipotent). This is the matrix form of `Q = L ⋉ N`.
- **The parabolic meets its opposite in the Levi**: for symmetric `X` and a group stable under `θ(g) = (g⁻¹)ᵀ`, [the dynamic parabolic subgroup meets its θ-image exactly in the dynamic Levi subgroup](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GeneralLinearGroup/Dynamic.html#Subgroup.dynamicParabolic_inf_map_inverseTranspose).
- **The faithful Weyl action**: [`N_K(𝔞)/M` acts faithfully on `𝔞`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Orthogonal/Normalizer.html#Subgroup.orthogonalWeylRepresentation_injective) by `H ↦ kHkᵀ`. Its identification with `W_G` is not yet proved.
- **Diagonalisability of the commutator map**: for a Hermitian matrix `X`, [the eigenspaces of `Y ↦ XY − YX` span all matrices](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Hermitian/Commutator.html#Matrix.IsHermitian.iSup_eigenspace_mulLeft_sub_mulRight_eq_top). This is §7.1's diagonalisability of `ad X` for symmetric `X`.

### Notable definitions and infrastructure

- **The dynamic subgroups of a matrix.** The [dynamic parabolic subgroup](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GeneralLinearGroup/Dynamic.html#Subgroup.dynamicParabolic) consists of the elements whose conjugates `exp(−tX)·g·exp(tX)` stay bounded as `t → +∞`. Its [unipotent](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GeneralLinearGroup/Dynamic.html#Subgroup.dynamicUnipotent) and [Levi](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GeneralLinearGroup/Dynamic.html#Subgroup.dynamicLevi) companions are the elements whose conjugates tend to `1` and the elements commuting with `X`.
- **The groups `M` and `N_K(𝔞)`.** The [orthogonal centralizer](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Orthogonal/Normalizer.html#Subgroup.orthogonalCentralizer) and [orthogonal normalizer](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Orthogonal/Normalizer.html#Subgroup.orthogonalNormalizer) are §7.3's `M = Z_K(𝔞)` and `N_K(𝔞)`, compact for closed `G`. The matrix minimal parabolic `P = M·exp(𝔞)·N` and its Bruhat cells are to be built from them.
- **Non-negative eigenspaces.** [`nonnegEigenspaces`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Eigenspace/Nonneg.html#Module.End.nonnegEigenspaces) is the sum of the eigenspaces with non-negative eigenvalue. For `ad a` it is closed under products, contains the centralizer, and meets its counterpart for `−ad a` exactly in that centralizer. This is the Lie-algebra side of the parabolic subalgebras of §7.3.

### Roadmap coverage

- **Layers 1–5 and 8** are untouched. Toward Layer 1 there is only the lemma that `B`-orthogonal complements of Lie submodules are Lie submodules under an adjoint hypothesis, the opening step of §1.1's reductivity criterion.
- **Layer 6** is partial: §6.1 is done, with its `GL₃(k)` example, while the dynamical description (§6.2) and the complexification criterion (§6.3) are untouched.
- **Layer 7** is partial.
  - In §7.1, the linear Lie algebra is closed under the Lie operations and [transpose-stable for transpose-stable groups](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/Subgroup/GeneralLinear.html#Subgroup.transpose_mem_linearLieAlgebra). `ad X` is diagonalisable. The polar decomposition is available as Tau Ceti's [global Cartan decomposition](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Cartan/Closed/Basic.html#Subgroup.existsUnique_unitary_mul_exp_of_isClosed) of closed, transpose-stable matrix groups with finitely many components, together with [maximal compactness of `K`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Cartan/Closed/Basic.html#Subgroup.maximal_isCompact_unitarySubgroup_subgroupOf_of_isClosed); the earlier report listed it as missing. Still absent are `IsSelfAdjointLinearGroup` itself, the trace form with the reductivity fields, and the adapter to LieGroups Layer 9.
  - §7.2 is done except for the comparison with RealSemisimpleLieGroups' `dynamicalParabolic`.
  - §7.3 has the `M`/`N_K(𝔞)` items and the `nonnegEigenspaces` bullet. `IsMaximalAbelianSymmetric`, regular elements, `minimalParabolic` and everything stated about them have not started.
  - §7.4 is untouched.

## The frontier

- **Self-adjoint linear groups (§7.1)**: define `IsSelfAdjointLinearGroup`, which can rest on the existing global Cartan decomposition. Then prove the trace form and the reductivity fields, which say that a transpose-stable matrix Lie algebra is its centre plus a semisimple derived algebra. Finally build the identity-cover adapter to LieGroups' Cartan structure. A group-level `CartanInvolution` does not appear in the tree, though its matrix-cover model [`FiniteCartanMatrixModel`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Cartan/Closed/FiniteModel.html#TauCeti.FiniteCartanMatrixModel) does.
- **The matrix minimal parabolic (§7.3)**: define maximal abelian symmetric subspaces and regular elements, then prove `P = M·exp(𝔞)·N` with its Langlands decomposition, `N_K(𝔞)/M ≅ W_G`, the Bruhat decomposition over `N_K(𝔞)` with cell coordinates, and the component condition. It needs §7.1, and the README routes the deeper statements through §6.2 and Layers 2–4.
- **Finishing §7.2**: identify `dynamicParabolic G X` with `dynamicalParabolic X`. That declaration does not appear in the tree, so this waits on RealSemisimpleLieGroups §4.4 as well as on §7.1.
- **The abstract layers (1–5, §§6.2–6.3)**: these are blocked on LieGroups' group-level `CartanInvolution` and on its `IwasawaData`. Neither appears in the tree.
- **Real points (Layer 8)**: `isSelfAdjointLinearGroup_of_zeroLocus` waits on §7.1 and on the component-condition work of Layers 2 and 7.
