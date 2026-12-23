<!--tauceti-status:v1 {"roadmap":"EquivariantLayersAndConvolutionalNetworks","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf","ts":"2026-12-22T12:04:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"the pattern basis exists_basis_patternMap (1.1) and finrank_equivariantMaps (1.2); the Stirling/Bell partition count is already proved","state":"partial"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"}],"readme_sha":"0a9e9ecb0264ca341ea695395270d3db6d2efff0ff6c1fe60c5bbd6b105de8d7","roadmap":"EquivariantLayersAndConvolutionalNetworks","to_sha":"4439b07132087ce79efeeea6c9398909eb6a6baf"}-->
# Status: EquivariantLayersAndConvolutionalNetworks

This file documents the status of the EquivariantLayersAndConvolutionalNetworks roadmap up until `4439b07` (2026-12-22T12:04:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Two of the three layers are done. Layer 2 (continuous functions of sets) and Layer 3 (linear convolutional networks) have every target proved, including the latent-dimension bound and the filling criterion. Layer 1 (equivariant tensor layers) is partial. Its definitions, its matrix criterion and its combinatorial count are in place, but the pattern basis and the dimension theorem are not.

### Named results

**A linear convolutional network is one convolution.** Over any commutative ring, a bias-free network with identity activations is the valid convolution whose stride is the product of the strides. Its filter polynomial is the product `Π_i w_i(X^(s_0 ⋯ s_(i−1)))` (Kohn–Merkh–Montúfar–Trager, Prop. 2.2 and 2.6, for `L` layers and zero strides): [`realizeWeights_eq_convolution`](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/Convolution/FilterPolynomial.html#TauCeti.Neuromanifold.ConvolutionSpec.realizeWeights_eq_convolution).

**The stride-one function space.** Over a real closed field, a stride-one linear network realizes exactly the convolutions of the end-to-end filter length whose filter has at least `e` roots on the projective line, with `e` the number of even filter lengths (KMMT, Cor. 2.7 and Lemma 4.2): [`realizedFunctions_realizeWeights_of_stride_eq_one`](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/Convolution/FunctionSpace.html#TauCeti.Neuromanifold.ConvolutionSpec.realizedFunctions_realizeWeights_of_stride_eq_one).

**The filling criterion.** Such a network realizes every convolution of its filter length exactly when at most one filter length is even (KMMT, Thm 4.1): [`realizedFunctions_realizeWeights_eq_range_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/Convolution/FunctionSpace.html#TauCeti.Neuromanifold.ConvolutionSpec.realizedFunctions_realizeWeights_eq_range_iff).

**Sum decomposition of continuous invariant functions.** A continuous `f : ℝ^M → ℝ` is permutation-invariant exactly when `f = ρ ∘ powerSum M` for a continuous `ρ` defined on all of `ℝ^M` (Wagstaff et al., Thm 4.3; Zaheer et al., Thm 7): [`invariant_iff_exists_continuous_comp_powerSum`](https://taucetiproject.org/docs/TauCeti/Analysis/SymmetricFunction/PowerSum.html#TauCeti.invariant_iff_exists_continuous_comp_powerSum). The equivariant form, `F(x)_i = ρ(x_i, Σ_(j≠i) φ(x_j))`, is [`equivariant_iff_exists_continuous`](https://taucetiproject.org/docs/TauCeti/Analysis/SymmetricFunction/PowerSum.html#TauCeti.equivariant_iff_exists_continuous).

**The latent-dimension bound.** If `N < M`, the maximum of `M` reals is not `ρ(Σ_i φ(x_i))` for any continuous `φ : ℝ → ℝ^N`, whether `ρ` is continuous or not. This strengthens Wagstaff et al., Thm 4.1: [`not_exists_sum_decomposition_iSup`](https://taucetiproject.org/docs/TauCeti/Analysis/SymmetricFunction/LatentDimension.html#TauCeti.not_exists_sum_decomposition_iSup).

### Notable definitions and infrastructure

- **The power-sum embedding.** On the cone of nondecreasing tuples, the real power-sum map is a closed embedding: [`isClosedEmbedding_powerSum_monotone`](https://taucetiproject.org/docs/TauCeti/Analysis/SymmetricFunction/PowerSum.html#TauCeti.isClosedEmbedding_powerSum_monotone). Together with the Tietze property of that cone, it carries both decomposition theorems of Layer 2. A continuous inverse that recovers the sorted tuple is also available.
- **Factorization with prescribed degree bounds.** Over a real closed field, a polynomial is a product of factors of degrees at most `d_i` exactly when, read as a form, it has at least as many projective roots as there are odd `d_i` (KMMT, Lemma 4.2): [`exists_natDegree_le_and_prod_eq_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/RealClosed/Factorization.html#Polynomial.exists_natDegree_le_and_prod_eq_iff). This is the algebraic core of the stride-one theorems.
- **Equivariant tensor maps.** [`equivariantMaps`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Tensor/EquivariantLayer.html#TauCeti.equivariantMaps), built on the relabelling action `tensorPerm`, comes with a [matrix criterion](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Tensor/EquivariantLayer.html#LinearMap.mem_equivariantMaps_iff_forall_toMatrix'_apply_comp): a map is equivariant exactly when simultaneous relabelling of input and output tuples fixes every matrix entry. This is step (i) of the route to the pattern basis.

### Roadmap coverage

Layers 2 and 3 are done. Layer 2 has 2.1–2.4: the power-sum embedding, sum decomposition, the latent-dimension bound and continuous equivariant maps. Layer 3 has 3.1 and 3.2, with 3.2 proved over any real closed field rather than only `ℝ`; the semi-algebraic full-dimensionality claim of KMMT was never a target. Layer 1 is partial. `tensorPerm`, `equivariantMaps` and the matrix criterion exist. The counting half of 1.2 is also proved: equivalence relations with at most `n` classes are [counted by `Σ_(j ≤ n) S(m, j)`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Stirling/Setoid.html#Setoid.card_subtype_card_quotient_le_eq_sum_stirlingSecond), and that sum is [the Bell number exactly when `m ≤ n`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Stirling/Bell.html#Nat.sum_range_stirlingSecond_eq_bell_iff). The Deep Sets example is proved too: the matrices commuting with every permutation matrix are [`a·I + b·J`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Matrix/Permutation.html#Matrix.forall_commute_permMatrix_iff_exists_smul_one_add_smul), including the version with an injective nonlinearity. A search of the tree finds no `patternMap`, no basis of `equivariantMaps` and no formula for its dimension.

## The frontier

- **The pattern basis (1.1).** Define `patternMap` and prove `exists_basis_patternMap`. The matrix criterion settles step (i). The supplier for step (ii) is already in the tree: [`exists_perm_apply_eq_of_eq_iff`](https://taucetiproject.org/docs/TauCeti/GroupTheory/Perm/Basic.html#TauCeti.exists_perm_apply_eq_of_eq_iff), which relates families with the same equality pattern by a permutation. Still to do are the orbit-sum basis transfer and the correspondence between orbits and partitions with at most `n` blocks.
- **The dimension theorem (1.2).** Prove `finrank_equivariantMaps`. Once 1.1 is in place, only `Module.finrank_eq_card_basis` remains, because the count of partitions by Stirling and Bell numbers has already landed.
