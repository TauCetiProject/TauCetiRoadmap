<!--tauceti-status:v1 {"roadmap":"LieGroupsPartII","to_sha":"60d20a3f9e61779462285003ca03dae654693043","ts":"2026-12-24T00:24:15Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"split-centre decomposition and A_G, transport by g, restriction to the identity component, and conjugacy of involutions with equal split centre (§1.2)","state":"partial"},{"id":"Layer 2","remaining":"group-level restricted roots: K⁰-conjugacy of maximal abelian subspaces, the IwasawaData bridge, W_G versus W(Σ), the component condition","state":"untouched"},{"id":"Layer 3","remaining":"abstract P = MAN and its Langlands decomposition; only the matrix form of §7.3 exists","state":"untouched"},{"id":"Layer 4","remaining":"the Bruhat decomposition over W_G with cell coordinates","state":"untouched"},{"id":"Layer 5","remaining":"the group ⁰L and the split component","state":"untouched"},{"id":"Layer 6","remaining":"the dynamical description (§6.2) and the complexification criterion (§6.3)","state":"partial"},{"id":"Layer 7","remaining":"§7.3 conjugacy, Bruhat cells, component condition and Tits system; §7.2 dynamicalParabolic comparison; §7.4","state":"partial"},{"id":"Layer 8","remaining":"the component-condition half of isSelfAdjointLinearGroup_of_zeroLocus","state":"partial"}],"readme_sha":"1faf1ffcbaeea99ef323bbbca05b6f69661409773e50c45a799fa4339873ed48","roadmap":"LieGroupsPartII","to_sha":"60d20a3f9e61779462285003ca03dae654693043"}-->
# Status: LieGroupsPartII

This file documents the status of the LieGroupsPartII roadmap up until `60d20a3` (2026-12-24T00:24:15Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The self-adjoint matrix model (Layer 7) is now the developed part of the roadmap. §7.1 is done, §7.2 is done except for one comparison, and §7.3 has its minimal parabolic with the Langlands decomposition but no conjugacy, Bruhat or component-condition results yet. Layer 1 has its reductive Cartan datum and reductivity criterion, Layer 6 has its Tits-system statement, and Layer 8 has its first half. The abstract Layers 2–5 have not begun.

### Named results

- **The Langlands decomposition of the matrix minimal parabolic.** For a maximal abelian subspace `𝔞` of the symmetric part of the Lie algebra of `G ≤ GL_m(ℝ)`, [every element of `P = M·exp(𝔞)·N` is uniquely `k·exp(H)·u`](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/Subgroup/SelfAdjoint/MinimalParabolic.html#Subgroup.IsMaximalAbelianSymmetric.existsUnique_mul_expUnit_mul). With [`G = K·P`](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/Subgroup/SelfAdjoint/MinimalParabolic.html#Subgroup.IsMaximalAbelianSymmetric.exists_mul_eq) and [`K ∩ P = M`](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/Subgroup/SelfAdjoint/MinimalParabolic.html#Subgroup.IsMaximalAbelianSymmetric.unitarySubgroup_inf_minimalParabolic), this is `minimalParabolic_langlands` of §7.3.
- **The polar decomposition of a self-adjoint linear group.** [Every `g ∈ G` is uniquely `k·exp X`](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/Subgroup/SelfAdjoint/Basic.html#Subgroup.IsSelfAdjointLinearGroup.existsUnique_mul_expUnit), with `k ∈ G ∩ O(m)` and `X` a symmetric element of the Lie algebra.
- **The reductivity criterion.** For an anisotropic reflexive form under which the adjoint of every `ad x` is some `ad x'`, [the Lie algebra is its centre plus its derived algebra](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/Reductive/AdjointClosed.html#LinearMap.BilinForm.isCompl_center_derivedSeries_one_of_adjointClosed), and the derived algebra is semisimple.
- **The Levi decomposition of the dynamic parabolic subgroup.** For symmetric `X` and a closed group normalised by every `exp(tX)`, [each element factors uniquely as `l·u`](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/GeneralLinearGroup/Dynamic.html#Subgroup.existsUnique_dynamicLevi_mul_dynamicUnipotent).
- **Conjugation into a standard parabolic.** In any Tits system, [`g P_J g⁻¹ ≤ P_{J'}`](https://taucetiproject.org/docs/TauCeti/GroupTheory/TitsSystem/Parabolic/Conjugate.html#TauCeti.TitsSystem.conj_smul_standardParabolic_le_iff) holds exactly when `J ⊆ J'` and `g ∈ P_{J'}`.

### Notable definitions and infrastructure

- **Reductive Cartan data.** A [reductive Cartan datum](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/RealReductive/InvariantForm.html#TauCeti.Lie.ReductiveCartanDatum) is a Cartan involution datum together with a compatible form `B`, whose twisted form `B_θ` is an inner product. [A Lie group is real reductive exactly when it carries one](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/RealReductive/TraceForm.html#TauCeti.Lie.isRealReductive_iff_nonempty_reductiveCartanDatum). This is the carrier on which the abstract layers are to be stated.
- **Self-adjoint linear groups.** [`IsSelfAdjointLinearGroup`](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/Subgroup/SelfAdjoint/Basic.html#Subgroup.IsSelfAdjointLinearGroup) has instances for `GL`, `SL`, `O(p, q)`, `Sp(2n)` and `SU(p, q)`. Through the adapter showing that [such a group is real reductive](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/RealReductive/SelfAdjoint.html#Subgroup.IsSelfAdjointLinearGroup.isRealReductive), the matrix model and the abstract theory refer to the same objects.
- **The matrix minimal parabolic.** [`minimalParabolic`](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/Subgroup/SelfAdjoint/MinimalParabolic.html#Subgroup.minimalParabolic) is built from maximal abelian symmetric subspaces, regular elements and the existing groups `M` and `N_K(𝔞)`. It is computed explicitly for `GL_m(ℝ)`, where it is the upper triangular group, and for `SO₀(n, 1)`.

### Roadmap coverage

- **Layer 1** is partial. The datum, the inner product `B_θ`, the `B_θ`-symmetry and skewness of `ad`, and the reductivity criterion are all done. The fact that `dθ` is a Cartan involution on `[𝔤, 𝔤]` is also done. Still missing are the split-centre decomposition with its vector group `A_G`, transport of a datum by `g`, restriction to `G⁰`, and the conjugacy of §1.2.
- **Layers 2–5** are untouched at the group level. Lie-algebra ingredients are in the tree, such as conjugacy of maximal abelian subspaces of `𝔭` under automorphisms of `𝔤`. Layer 3's Langlands decomposition exists only in its matrix form in §7.3.
- **Layer 6** is partial: §6.1 is done, and §§6.2–6.3 are untouched.
- **Layer 7** is partial.
  - §7.1 is done.
  - §7.2 lacks only the comparison with `dynamicalParabolic`.
  - §7.3 has its definitions, existence of maximal abelian subspaces and regular elements, and `minimalParabolic_langlands`. Its other statements are missing.
  - §7.4 is untouched.
- **Layer 8** is partial. A [transpose-stable subgroup cut out by polynomials is a self-adjoint linear group](https://taucetiproject.org/docs/TauCeti/Geometry/Lie/Subgroup/SelfAdjoint/Classical.html#Subgroup.IsSelfAdjointLinearGroup.of_forall_eval_eq_zero). The component-condition half of `isSelfAdjointLinearGroup_of_zeroLocus` is missing.

## The frontier

- **Conjugacy and Bruhat for the matrix `P` (§7.3).** Three statements remain: `exists_conj_minimalParabolic`, `bruhat_decomposition_linear` with its cell coordinates, and the union formula `dynamicParabolic_eq_iUnion_doubleCoset`. The [faithful action of `N_K(𝔞)/M` on `𝔞`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/Orthogonal/Normalizer.html#Subgroup.orthogonalWeylRepresentation_injective) still has to be identified with `W_G`.
- **The component condition (§7.3, Layer 8).** Still to do: define `LinearComponentCondition` and prove `linearComponentCondition_iff`, `eq_dynamicParabolic_of_le` and `exists_titsSystem_linear`. The second half of Layer 8 waits on this and on RealSemisimpleLieGroups §2.3.
- **Finishing Layer 1.** Transport, restriction to `G⁰` and the conjugacy of involutions with equal split centre remain. The group-level `CartanInvolution`, which earlier reports listed as missing, is now in the tree. So is the Lie-algebra [conjugacy of Cartan involutions](https://taucetiproject.org/docs/TauCeti/Algebra/Lie/CartanInvolution/Conjugacy.html#LieEquiv.IsCartanInvolution.exists_conj_normedExp_ad_eq), which is step 1 of the proof sketch.
- **The abstract Layers 2–5 and §6.2.** These need LieGroups' `IwasawaData`, which does not appear in the tree.
- **Smaller gaps.** `positiveCharacterKernel` (§7.4) has not been started. The §7.2 comparison waits on `dynamicalParabolic`, which does not appear in the tree.
