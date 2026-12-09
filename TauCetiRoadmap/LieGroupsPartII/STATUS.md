<!--tauceti-status:v1 {"roadmap":"LieGroupsPartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9","ts":"2026-12-03T18:48:12Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the reductive Cartan datum and conjugacy of Cartan involutions; blocked on LieGroups' CartanInvolution","state":"untouched"},{"id":"Layer 2","remaining":"restricted roots, conjugacy of maximal abelian subspaces, the two Weyl groups and the component condition","state":"untouched"},{"id":"Layer 3","remaining":"P = MAN, its Langlands decomposition and the minimal parabolic datum","state":"untouched"},{"id":"Layer 4","remaining":"the Bruhat decomposition over the restricted Weyl group with cell coordinates","state":"untouched"},{"id":"Layer 5","remaining":"the group 0L and the split component","state":"untouched"},{"id":"Layer 6","remaining":"the dynamical description on an Iwasawa triple (6.2) and the complexification criterion (6.3)","state":"partial"},{"id":"Layer 7","remaining":"IsSelfAdjointLinearGroup with K and polar decomposition, theta-transport of dynamic subgroups, and all of 7.3-7.4","state":"partial"},{"id":"Layer 8","remaining":"real points of connected reductive groups as self-adjoint linear groups","state":"untouched"}],"readme_sha":"11d55071da95fc4e77de4271484072fbc3a40bd623f9875faa4c2eb679c36624","roadmap":"LieGroupsPartII","to_sha":"de05ab65547bebe90f72fa3be0e43622b82604e9"}-->
# Status: LieGroupsPartII

This file documents the status of the LieGroupsPartII roadmap up until `de05ab6` (2026-12-03T18:48:12Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The abstract Tits-system statement of Layer 6 (§6.1) is done, and in Layer 7 the dynamic subgroups of a symmetric matrix and their Levi decomposition (§7.2) are mostly in place, on top of part of §7.1's linear Lie algebra. Nothing has started on the minimal parabolic or the Bruhat decomposition, in either the abstract or the matrix form, or on the abstract Layers 1–5 or the real points of Layer 8.

### Named results

- **Conjugation into a standard parabolic** — in any Tits system, [`g P_J g⁻¹ ≤ P_{J'}`](https://taucetiproject.org/docs/TauCeti/GroupTheory/TitsSystem/Parabolic/Conjugate.html#TauCeti.TitsSystem.conj_smul_standardParabolic_le_iff) holds exactly when `J ⊆ J'` and `g ∈ P_{J'}`. It needs no topology, field or finiteness.
- **Conjugate standard parabolics are equal** — [`g P_J g⁻¹ = P_{J'}`](https://taucetiproject.org/docs/TauCeti/GroupTheory/TitsSystem/Parabolic/Conjugate.html#TauCeti.TitsSystem.conj_standardParabolic_eq_iff) forces `J = J'` and `g ∈ P_J`. More generally, [distinct overgroups of `B` are never conjugate and each is self-normalising](https://taucetiproject.org/docs/TauCeti/GroupTheory/TitsSystem/Parabolic/Conjugate.html#TauCeti.TitsSystem.conj_smul_eq_iff_of_subgroupB_le).
- **The Levi decomposition of the dynamic parabolic subgroup** — for a symmetric matrix `X` and a closed matrix group normalised by every `exp(tX)`, [every element of the dynamic parabolic subgroup factors uniquely as `l·u`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GeneralLinearGroup/Dynamic.html#Subgroup.existsUnique_dynamicLevi_mul_dynamicUnipotent), with `l` commuting with `X` and `u` in the dynamic unipotent subgroup. This is the matrix form of `Q = L ⋉ N`.
- **The parabolic meets its opposite in the Levi** — for symmetric `X` and an inverse-transpose-stable group, [the dynamic parabolic subgroup meets its image under `θ(g) = (g⁻¹)ᵀ` exactly in the dynamic Levi subgroup](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GeneralLinearGroup/Dynamic.html#Subgroup.dynamicParabolic_inf_map_inverseTranspose).
- **Block-triangular form in an eigenbasis** — when `X = O·diag(d)·O⁻¹`, [membership in the dynamic parabolic subgroup](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GeneralLinearGroup/Dynamic.html#Subgroup.mem_dynamicParabolic_units_conj_diagonal_iff) means that the entries `(i, j)` of `O⁻¹gO` with `d i < d j` vanish. The unipotent and Levi subgroups have matching descriptions.

### Notable definitions and infrastructure

- **The dynamic subgroups of a matrix.** The [dynamic parabolic subgroup](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GeneralLinearGroup/Dynamic.html#Subgroup.dynamicParabolic) consists of the elements whose conjugates `exp(−tX)·g·exp(tX)` stay entrywise bounded as `t → +∞`. Its [unipotent](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GeneralLinearGroup/Dynamic.html#Subgroup.dynamicUnipotent) and [Levi](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GeneralLinearGroup/Dynamic.html#Subgroup.dynamicLevi) companions are the elements whose conjugates tend to `1` and those commuting with `X`.
- **The linear Lie algebra of a subgroup of units.** The [linear Lie algebra](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/Subgroup/Units.html#Subgroup.linearLieAlgebra) is the set of elements whose whole exponential line lies in the subgroup. For closed subgroups it is closed, closed under commutators and [equal to the transported intrinsic Lie subalgebra](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/Subgroup/Units.html#Subgroup.linearLieSubalgebra_eq_map), and [inverse-transpose stability of a matrix group makes it transpose-stable](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/Subgroup/GeneralLinear.html#Subgroup.transpose_mem_linearLieAlgebra).
- **Orthogonal diagonalisation.** A [real symmetric matrix is `O·diag(d)·O⁻¹` with `O⁻¹ = Oᵀ`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/Spectrum.html#Matrix.IsSymm.exists_orthogonal_diagonal). It supplies the eigenbasis for the block descriptions.

### Roadmap coverage

- **Layers 1–5 and 8** are untouched. Layers 1–5 need a reductive Cartan datum built on LieGroups' `CartanInvolution` and `IwasawaData`, which the roadmap's target file records as absent from the pinned Mathlib and Tau Ceti.
- **Layer 6** is partial. §6.1 is done. The dynamical description on an Iwasawa triple (§6.2) and the complexification criterion (§6.3) are untouched.
- **Layer 7** is partial.
  - §7.2 is done except two items: the general `θ`-transport of the three dynamic subgroups to `θG` and `−Xᵀ`, and the comparison with RealSemisimpleLieGroups' `dynamicalParabolic`. Its four assertions land as separate theorems, not as one `dynamicLevi_decomposition`.
  - §7.1 has the linear Lie algebra API. `IsSelfAdjointLinearGroup`, compactness of `K = G ∩ O(n)`, the polar decomposition, the trace form and the diagonalisability of `ad X` have not landed.
  - §§7.3–7.4 are untouched.

## The frontier

- **Finishing §7.2** — the `θ`-transport of the dynamic parabolic, unipotent and Levi subgroups to `θG` and `−Xᵀ` remains, along with its same-group `±X` forms. The general case needs the README's Cayley–Hamilton argument that inverses of bounded conjugate families stay bounded.
- **Self-adjoint linear groups (§7.1)** — define `IsSelfAdjointLinearGroup` and prove that `K = G ∩ O(n)` is compact. Also prove the polar decomposition `g = k·exp(X)` with `X` symmetric, the trace form with its reductivity fields, and the diagonalisability of `ad X` for symmetric `X`. The polar decomposition is to come from LieGroups Layer 9 with the identity covering.
- **The minimal parabolic and Bruhat decomposition in the matrix model (§7.3)** — the Langlands decomposition `P = M·exp(𝔞)·N`, conjugacy of the pairs `(𝔞, P)`, the Bruhat decomposition over `N_K(𝔞)/Z_K(𝔞)` and the component condition. These need §7.1 and the Levi decomposition above. The README routes them through §6.2 and the abstract Layers 2–4.
- **The abstract layers (1–5, §§6.2–6.3)** — these are blocked on LieGroups' `CartanInvolution` with its finite central matrix-cover model and its `IwasawaData`.
- **Real points (Layer 8)** — `isSelfAdjointLinearGroup_of_zeroLocus` waits on §7.1 and on the component-condition work of Layers 2 and 7.
