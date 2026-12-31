<!--tauceti-status:v1 {"roadmap":"EquivariantLayersAndConvolutionalNetworks","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71","ts":"2026-12-24T13:59:13Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"}],"readme_sha":"0a9e9ecb0264ca341ea695395270d3db6d2efff0ff6c1fe60c5bbd6b105de8d7","roadmap":"EquivariantLayersAndConvolutionalNetworks","to_sha":"4cab27443e99d25fbc06aed4485251807c6ffd71"}-->
# Status: EquivariantLayersAndConvolutionalNetworks

This file documents the status of the EquivariantLayersAndConvolutionalNetworks roadmap up until `4cab274` (2026-12-24T13:59:13Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** All three layers are done. Layer 1 now has both of its targets: the pattern basis of the equivariant tensor layers and their dimension, in the corrected form of Maron et al. Layers 2 and 3 were already complete, and their headline bounds have since been sharpened.

### Named results

**The dimension of equivariant tensor layers** — the permutation-equivariant linear maps from order-`k` to order-`l` tensors over `Fin n` have dimension `Σ_(j ≤ n) S(k + l, j)`, which is [the Bell number `B(k + l)` exactly when `k + l ≤ n`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Tensor/EquivariantLayer.html#TauCeti.finrank_equivariantMaps_eq_bell_iff). This corrects Maron–Ben-Hamu–Shamir–Lipman, p. 2 and Thm 1: [`finrank_equivariantMaps`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Tensor/EquivariantLayer.html#TauCeti.finrank_equivariantMaps).

**Sum decomposition of continuous invariant functions** — a continuous `f : ℝ^M → ℝ` is permutation-invariant exactly when it is a continuous function of the first `M` power sums (Wagstaff et al., Thm 4.3; Zaheer et al., Thm 7). The equivariant form is [`equivariant_iff_exists_continuous`](https://taucetiproject.org/docs/TauCeti/Analysis/SymmetricFunction/PowerSum.html#TauCeti.equivariant_iff_exists_continuous). The invariant form is [`invariant_iff_exists_continuous_comp_powerSum`](https://taucetiproject.org/docs/TauCeti/Analysis/SymmetricFunction/PowerSum.html#TauCeti.invariant_iff_exists_continuous_comp_powerSum).

**The least latent dimension** — the maximum of a family indexed by `ι` is `ρ(Σ_i φ(x_i))` with continuous `φ, ρ` through a finite-dimensional `F` exactly when `|ι| ≤ dim F`: [`exists_continuous_sum_decomposition_iSup_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/SymmetricFunction/SumDecomposition.html#TauCeti.exists_continuous_sum_decomposition_iSup_iff). The lower bound holds even for discontinuous `ρ`, strengthening Wagstaff et al., Thm 4.1, but a Hamel basis of `ℝ` over `ℚ` shows it fails for discontinuous `φ`.

**The stride-one function space** — over a real closed field, a stride-one linear convolutional network realizes exactly the convolutions of its end-to-end filter length whose filter has at least `e` roots on the projective line, `e` being the number of even filter lengths (Kohn–Merkh–Montúfar–Trager, Cor. 2.7 and Lemma 4.2): [`realizedFunctions_realizeWeights_of_stride_eq_one`](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/Convolution/FunctionSpace.html#TauCeti.Neuromanifold.ConvolutionSpec.realizedFunctions_realizeWeights_of_stride_eq_one).

**The filling criterion** — such a network realizes every convolution of its filter length exactly when at most one filter length is even (KMMT, Thm 4.1): [`realizedFunctions_realizeWeights_eq_range_iff`](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/Convolution/FunctionSpace.html#TauCeti.Neuromanifold.ConvolutionSpec.realizedFunctions_realizeWeights_eq_range_iff).

### Notable definitions and infrastructure

- **The pattern basis.** The [pattern map](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Tensor/EquivariantLayer.html#TauCeti.patternMap) of a partition of `Fin (k + l)` has entry `1` exactly at the pairs of input and output tuples with that equality pattern. Those with at most `n` blocks form [`patternBasis`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Tensor/EquivariantLayer.html#TauCeti.patternBasis), and a layer's coordinates in it are its matrix entries. This makes concrete layer computations routine, among them Deep Sets' `λI + γ𝟙𝟙ᵀ` and [the fifteen maps of Maron et al.'s Figure 1](https://taucetiproject.org/docs/TauCeti/Examples/LinearAlgebra/Tensor/EquivariantLayer.html#TauCeti.EquivariantLayerExamples.finrank_equivariantMaps_two_two).
- **A linear convolutional network is one convolution.** Over any commutative ring, the bias-free realization is the valid convolution whose stride is the product of the strides and whose filter polynomial is `Π_i w_i(X^(s_0 ⋯ s_(i−1)))` (KMMT, Prop. 2.2 and 2.6): [`realizeWeights_eq_convolution`](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/Convolution/FilterPolynomial.html#TauCeti.Neuromanifold.ConvolutionSpec.realizeWeights_eq_convolution). Every Layer 3 statement is read through it.
- **Factorization with prescribed degree bounds.** Over a real closed field, a polynomial factors with degrees at most `d_i` exactly when, read as a form, it has at least as many projective roots as there are odd `d_i` (KMMT, Lemma 4.2): [`exists_natDegree_le_and_prod_eq_iff`](https://taucetiproject.org/docs/TauCeti/Algebra/Polynomial/RealClosed/Factorization.html#Polynomial.exists_natDegree_le_and_prod_eq_iff). It is the algebraic engine of the stride-one theorems.

### Roadmap coverage

Every layer is done. Layer 1 has 1.1, the pattern basis, which is spanning and free, with the pattern maps of partitions into more than `n` blocks shown to vanish. It also has 1.2, the dimension formula with its Bell-number criterion, and the README's checks and examples: Deep Sets, `n ≤ 1`, and `k = l = 2`. Layer 2 has 2.1–2.4: the power-sum embedding, both decomposition theorems and the latent-dimension bound. The bound is now an exact threshold for any finite-dimensional latent space. Layer 3 has 3.1 and 3.2, with 3.2 over any real closed field. It also has a pointwise membership criterion and KMMT's Examples 2.4 and 4.3. The README's group-convolution remark and KMMT's semi-algebraic full-dimensionality claim were never targets.

## The frontier

- **No roadmap target remains open.** A search of the tree finds a declaration for every milestone of Layers 1–3.
- **Group convolutions on finite groups.** The README states this remark with a proof but deliberately makes no target of it, deferring the Hom spaces between induced representations to InductionRestriction. It is the natural next statement if this area is extended.
