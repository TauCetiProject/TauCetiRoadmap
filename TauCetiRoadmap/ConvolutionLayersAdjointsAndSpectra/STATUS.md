<!--tauceti-status:v1 {"roadmap":"ConvolutionLayersAdjointsAndSpectra","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30","ts":"2026-12-09T14:54:24Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"1.2 kernelGrad and fderiv_conv2dLayer; 1.3 conv2d_same_adjoint_iff_odd (same padding adjoint iff k odd)","state":"partial"},{"id":"Layer 2","remaining":"circularConvMatrix, convSymbol and the Fourier block diagonalization, then singular values and operator norm","state":"untouched"},{"id":"Layer 3","remaining":"3.1 sup-norm operator norm of conv2d; 3.2 l2 bound by circular convolution (needs 2.3)","state":"untouched"},{"id":"Layer 4","remaining":"maxPool: derivative off ties, a.e. derivative for any tie-break, Lipschitz constants 1 and sqrt q","state":"untouched"}],"readme_sha":"3a9414d32ac9fea49a1b533d58985fc20a1157b27a5bd7de52aeb73b7f318425","roadmap":"ConvolutionLayersAdjointsAndSpectra","to_sha":"03c4c8828bb4e0589439c3e06b32e9cb9893cc30"}-->
# Status: ConvolutionLayersAdjointsAndSpectra

This file documents the status of the ConvolutionLayersAdjointsAndSpectra roadmap up until `03c4c88` (2026-12-09T14:54:24Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** The adjoint theorem that opens Layer 1 is proved in full generality, so the transposed convolution is now formally the adjoint of the convolution layer. The gradients and the parity theorem that complete Layer 1 are still open. Circular convolution and its spectrum (Layer 2), the norms of zero-padded layers (Layer 3) and max pooling (Layer 4) have not begun.

### Named results

- **The adjoint of a convolution layer is the transposed convolution** — for every stride (including `0`), padding, kernel, image and output size, `⟨conv2d s p W x, y⟩ = ⟨x, convTranspose2d s p W y⟩`, with no size formula or `s ≥ 1` assumed ([`conv2d_adjoint`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Conv2d/Basic.html#TauCeti.conv2d_adjoint)).
- **The stride-one transposed convolution is a flipped convolution** — with stride one and padding `p ≤ k − 1`, the transposed convolution of a `k × k` kernel is the convolution with padding `k − 1 − p` of the flipped, channel-transposed kernel, as in Dumoulin and Visin's Relationship 9 ([`convTranspose2d_one`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Conv2d/Basic.html#TauCeti.convTranspose2d_one)).
- **Upsampling is adjoint to strided reading** — reading the zero extension of an image along a shifted stride-`s` grid is adjoint to reading the zero-upsampled array with the opposite shift. This identity does most of the work in the adjoint theorem ([`sum_padRead_mul_eq_sum_mul_upsampleRead`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Conv2d/Basic.html#TauCeti.sum_padRead_mul_eq_sum_mul_upsampleRead)).

### Notable definitions and infrastructure

- **The convolution layer** [`conv2d`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Conv2d/Basic.html#TauCeti.conv2d) is the multi-channel cross-correlation with stride and zero padding used in machine learning. It is defined through the zero-extended read [`padRead`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Conv2d/Basic.html#TauCeti.padRead), and its output size is a free parameter. Every later layer of the roadmap is stated in terms of it.
- **The transposed convolution** [`convTranspose2d`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Conv2d/Basic.html#TauCeti.convTranspose2d) upsamples, pads or crops, and cross-correlates with the kernel [`flipTranspose`](https://taucetiproject.org/docs/TauCeti/Analysis/NeuralNetwork/Conv2d/Basic.html#TauCeti.flipTranspose). The input gradient of 1.2 is this map, and `flipTranspose` is the kernel that appears in the parity theorem of 1.3.
- **Worked examples** check the roadmap's small cases: the stride-two layer whose transpose is `(W₀ y, W₁ y, 0)`, and the stride-one case showing that the unflipped kernel is not the adjoint ([`conv2d_stride_one`](https://taucetiproject.org/docs/TauCeti/Examples/Analysis/NeuralNetwork/Conv2d.html#TauCeti.Conv2dExamples.conv2d_stride_one)).

### Roadmap coverage

Layer 1 is partial. Its first milestone, 1.1 (the definitions, the adjoint theorem and the stride-one remark), is done. Milestone 1.2 is not started: neither the kernel gradient `kernelGrad` nor the Fréchet-derivative statement `fderiv_conv2dLayer` has landed. Milestone 1.3 is open: `flipTranspose` exists, but `conv2d_same_adjoint_iff_odd` does not. Layers 2, 3 and 4 are untouched. None of `circularConvMatrix`, `convSymbol`, the sup-norm and `ℓ²` bounds, or `maxPool` has landed.

## The frontier

- **The gradients of the layer (1.2)** — define `kernelGrad` and prove that the loss `Φ(W, β, x)` is differentiable, with derivative given by the kernel gradient, the spatial sum of the cotangent, and the transposed convolution. The input-gradient part follows directly from the adjoint theorem that has now landed.
- **Same padding and kernel parity (1.3)** — prove `conv2d_same_adjoint_iff_odd`. The "if" direction should follow from `convTranspose2d_one` and the identity `k − 1 − p = p` for odd `k`, and "only if" needs the single-entry counterexample described in the README.
- **The sup-norm operator norm (3.1)** — `norm_conv2d_le_and_attained` uses only `conv2d` and Mathlib's sup norm, so it can be proved now, independently of Layer 2.
- **Block diagonalization of circular convolution (2.1)** — define `circularConvMatrix`, `convSymbol` and `fourierMatrix2` and prove the Fourier intertwining identity. This is the gate to the singular values (2.2), the operator norm (2.3) and the `ℓ²` bound of Layer 3 (3.2).
- **Max pooling (4.1–4.3)** — this layer is independent of the others: the derivative off ties, the almost-everywhere statement for any tie-breaking rule, and the Lipschitz constants `1` and `√q`.
