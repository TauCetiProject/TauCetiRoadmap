<!--tauceti-status:v1 {"roadmap":"EquivariantLayersAndConvolutionalNetworks","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696","ts":"2026-12-13T16:46:42Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"pattern basis of permutation-equivariant tensor maps (1.1) and the Stirling/Bell dimension count (1.2)","state":"untouched"},{"id":"Layer 2","remaining":"power-sum closed embedding (2.1), sum-decomposition (2.2), latent-dimension bound (2.3), equivariant maps (2.4)","state":"untouched"},{"id":"Layer 3","remaining":"3.2: stride-one function space via real roots of the filter form, and the filling criterion e ≤ 1","state":"partial"}],"readme_sha":"0a9e9ecb0264ca341ea695395270d3db6d2efff0ff6c1fe60c5bbd6b105de8d7","roadmap":"EquivariantLayersAndConvolutionalNetworks","to_sha":"2e5ce2b8d1db4312b184b42c5ee179ba0461e696"}-->
# Status: EquivariantLayersAndConvolutionalNetworks

This file documents the status of the EquivariantLayersAndConvolutionalNetworks roadmap up until `2e5ce2b` (2026-12-13T16:46:42Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The reduction of a linear convolutional network to one convolution (target 3.1) is proved in full generality. Layer 3 is therefore half done: the stride-one function space and the filling criterion (3.2) remain. Layer 1 (equivariant tensor layers) and Layer 2 (continuous functions of sets) have not begun.

### Named results

**A linear convolutional network is one convolution** — over any commutative ring, a bias-free network with identity activations, positive filter lengths and a nonempty output realizes the valid convolution whose stride is the product of the strides and whose filter is the coefficient list of the product `Π_i w_i(X^(s_0 ⋯ s_(i−1)))`. This is Kohn–Merkh–Montúfar–Trager, Prop. 2.2, Prop. 2.6 and Remark 2.8, extended to `L` layers and to zero strides: [`realizeWeights_eq_convolution`](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/Convolution/FilterPolynomial.html#TauCeti.Neuromanifold.ConvolutionSpec.realizeWeights_eq_convolution).

**Composition of two valid convolutions** — stride `s` with filter `v` followed by stride `t` with filter `w` is stride `st` with filter polynomial `v(X) · w(X^s)`. This is the two-layer step of the induction: [`convolution_comp_convolution`](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/Convolution/FilterPolynomial.html#TauCeti.Neuromanifold.convolution_comp_convolution).

**The input-length formula** — for positive filter lengths and a nonempty output, the input width is `(Π_i s_i)(d_L − 1)` plus the end-to-end filter length: [`width_zero_eq_compositeLength`](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/Convolution/FilterPolynomial.html#TauCeti.Neuromanifold.ConvolutionSpec.width_zero_eq_compositeLength).

### Notable definitions and infrastructure

- **The end-to-end filter polynomial and filter length.** [`compositeFilterPoly`](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/Convolution/FilterPolynomial.html#TauCeti.Neuromanifold.ConvolutionSpec.compositeFilterPoly) and [`compositeLength`](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/Convolution/FilterPolynomial.html#TauCeti.Neuromanifold.ConvolutionSpec.compositeLength) come with recursions that split off the first layer. They also come with a degree bound, [`natDegree_compositeFilterPoly_lt`](https://taucetiproject.org/docs/TauCeti/Geometry/Neuromanifold/Convolution/FilterPolynomial.html#TauCeti.Neuromanifold.ConvolutionSpec.natDegree_compositeFilterPoly_lt), which shows that the listed coefficients carry the whole polynomial. At stride one the polynomial becomes the plain product of the layers' filter polynomials, which is what 3.2 factors over `ℝ`. The roadmap's `filterPoly` is played by the library's `Polynomial.ofFn`. No separate definition was made.

### Roadmap coverage

Layer 3 is partial. Target 3.1 is done, including the input-length equation. Target 3.2 is not: the tree has no `evenFilterCount`, no `realRootCount` and no characterization of `realizedFunctions` at stride one. Layers 1 and 2 are untouched. A search for the pattern maps, the space `equivariantMaps` of tensor maps, the power-sum map and the decomposition theorems 2.2–2.4 found nothing. The suppliers those layers name are present: the orbit-sum basis, the equality-pattern permutation lemma, the Bell–Stirling identity [`Nat.bell_eq_sum_stirlingSecond`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Enumerative/Stirling/Bell.html#Nat.bell_eq_sum_stirlingSecond) and invariance of dimension.

## The frontier

- **The stride-one function space (3.2).** Define the count of even filter lengths and the real-root count on the projective line. Then show that the realized convolutions are those whose filter is zero or has at least `e` real roots, and that the network is filling exactly when `e ≤ 1`. 3.1 supplies the product formula; the rest is real factorization into linear and quadratic factors.
- **The pattern basis (1.1).** Define `tensorPerm`, `equivariantMaps` and `patternMap`, and prove that the pattern maps of partitions with at most `n` blocks form a basis. The Tau Ceti supplier, the orbit-sum basis, is in place.
- **The dimension count (1.2).** This depends only on 1.1. It also needs the count of partitions of `Fin m` into `j` blocks as `S(m, j)`.
- **The power-sum embedding (2.1).** Show that the power-sum map is a closed embedding on the cone of nondecreasing tuples. This unlocks the sum-decomposition theorem 2.2 and the equivariant form 2.4 via Tietze extension.
- **The latent-dimension lower bound (2.3).** This is independent of 2.1 and rests on the library's invariance of dimension.
