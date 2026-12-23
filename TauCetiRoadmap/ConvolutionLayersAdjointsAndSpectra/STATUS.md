<!--tauceti-status:v1 {"roadmap":"ConvolutionLayersAdjointsAndSpectra","to_sha":"5eceea9073037a033fd61c84f586d182422eb7f2","ts":"2026-12-16T20:11:06Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","remaining":"circularConvMatrix, convSymbol, fourierMatrix2 and the Fourier block diagonalization (2.1), then the singular values (2.2) and the operator norm (2.3)","state":"untouched"},{"id":"Layer 3","remaining":"3.2: the bound by the largest symbol norm sigma; the comparison with circular cross-correlation is proved, the rest needs 2.3","state":"partial"},{"id":"Layer 4","state":"done"}],"readme_sha":"3a9414d32ac9fea49a1b533d58985fc20a1157b27a5bd7de52aeb73b7f318425","roadmap":"ConvolutionLayersAdjointsAndSpectra","to_sha":"5eceea9073037a033fd61c84f586d182422eb7f2"}-->
# Status: ConvolutionLayersAdjointsAndSpectra

This file documents the status of the ConvolutionLayersAdjointsAndSpectra roadmap up until `5eceea9` (2026-12-16T20:11:06Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The convolution layer is now fully treated: its adjoint, its gradients and the parity theorem (Layer 1) are proved, and so is all of max pooling (Layer 4). The norms of zero-padded layers (Layer 3) are partial. The sup-norm operator norm is done, but the ℓ² bound stops at a comparison with circular convolution. Circular convolution and its spectrum (Layer 2) have not begun.

### Named results

- **The adjoint of a convolution layer is the transposed convolution**: for every stride (zero included), padding, kernel and output size, pairing the layer's output with an array equals pairing the image with the transposed convolution of that array ([`conv2d_adjoint`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Conv2d/Basic.html#TauCeti.conv2d_adjoint)).
- **The gradients of a convolution layer**: the loss pairing the biased output with a cotangent is differentiable everywhere. Its kernel gradient is the cross-correlation of the padded input with the cotangent, its bias gradient is the spatial sum of the cotangent, and its input gradient is the transposed convolution ([`fderiv_conv2dLayer`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Conv2d/Gradient.html#TauCeti.fderiv_conv2dLayer)).
- **Same padding and the parity of the kernel**: with all sizes and channel numbers positive, every same-padded stride-one layer has the same-padded flipped convolution as its adjoint exactly when the kernel size is odd. The "only if" direction has no counterpart in the prior formalizations the roadmap credits ([`conv2d_same_adjoint_iff_odd`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Conv2d/SamePadding.html#TauCeti.conv2d_same_adjoint_iff_odd)).
- **The sup-norm operator norm of a convolution layer**: the layer is bounded by the largest absolute row sum of its kernel, and this bound is attained when some output window lies inside the image ([`norm_conv2d_le_and_attained`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Conv2d/SupNorm.html#TauCeti.norm_conv2d_le_and_attained)).
- **Max pooling is differentiable almost everywhere, whatever the tie-breaking**: for any rule that picks a maximizer in each window, with no measurability assumed, the 0/1 selection map is the derivative at Lebesgue-almost every input ([`ae_hasFDerivAt_maxPool`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/MaxPool/Deriv.html#TauCeti.ae_hasFDerivAt_maxPool)).

### Notable definitions and infrastructure

- **The layer and its transpose.** [`conv2d`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Conv2d/Basic.html#TauCeti.conv2d) and [`convTranspose2d`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Conv2d/Basic.html#TauCeti.convTranspose2d) are stated for every stride, padding and output size, with the output size left free. Every theorem above is stated in terms of these two maps.
- **Moving a layer onto a torus.** [`torusPad`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Conv2d/Torus.html#TauCeti.torusPad) places an image on `ZMod n × ZMod n'` and [`embedKernel`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Conv2d/Torus.html#TauCeti.embedKernel) wraps a kernel onto it. With them, [`sum_sq_conv2d_le_sum_sq_circular`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Conv2d/Torus.html#TauCeti.sum_sq_conv2d_le_sum_sq_circular) bounds the ℓ² energy of a strided zero-padded layer by that of a circular cross-correlation on a large enough torus. This is the zero-padded half of milestone 3.2.
- **Operator-norm tools for the circular spectrum.** These are general matrix lemmas: a [block-diagonal matrix has the norm of its largest block](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/L2OpNorm.html#Matrix.l2_opNorm_blockDiagonal), [matrices intertwined by scaled unitaries have equal norms](https://taucetiproject.org/docs/TauCeti/Analysis/Matrix/L2OpNorm.html#Matrix.l2_opNorm_eq_of_mul_eq_mul), and a real matrix has the same norm over `ℂ`. Together they cover the norm-theoretic steps of the README's route to 2.3.

### Roadmap coverage

Layers 1 and 4 are done. Layer 1 has the adjoint theorem (1.1), the gradients (1.2) and the parity theorem (1.3). Layer 4 has the derivative off ties (4.1), the almost-everywhere statement (4.2), and both Lipschitz constants (4.3): 1 in the sup norms, and the least squared ℓ² constant equal to the largest window overlap. Layer 3 is partial. Milestone 3.1 is done. For 3.2, the comparison with circular cross-correlation is proved, but the bound by the largest symbol norm `σ` is not, because it needs 2.3. Layer 2 is untouched. A search of the current tree finds no `circularConvMatrix`, `convSymbol` or `fourierMatrix2`, and none of 2.1–2.3. Only the general norm lemmas above, which its proof route uses, have landed.

## The frontier

- **Fourier block diagonalization (2.1)**: define `circularConvMatrix`, `convSymbol` and `fourierMatrix2`, and prove that `M · (1_C ⊗ F) = (1_O ⊗ F) · blockDiagonal(P)`. Everything else that remains depends on this.
- **The operator norm of circular convolution (2.3)**: once 2.1 exists, the remaining steps are the character-sum identity `Fᴴ F = n n' · 1` and the matrix norm lemmas that are already in the tree.
- **The singular values (2.2)**: the characteristic polynomial of `MᵀM` as the product of those of the `PᴴP`. This also needs the unitary `U_m` built from 2.1.
- **Closing the ℓ² bound (3.2)**: rewrite the proved comparison with circular cross-correlation as `Σ conv² ≤ σ² Σ x²`. This needs only the identification of the circular cross-correlation with `circularConvMatrix (embedKernel n n' W)` and 2.3.
