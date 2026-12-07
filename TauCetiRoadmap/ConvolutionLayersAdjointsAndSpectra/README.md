# Roadmap: convolution layers, adjoints and spectra

**Summary.** A convolution layer of a neural network takes an image with `C` channels of size
`h × w` to an image with `O` channels. Output channel `o` at position `(i, j)` is the sum, over
input channels `c` and kernel offsets `(a, b)` in a `kh × kw` window, of the weight `W[o, c, a, b]`
times the input at `(s i + a − p, s j + b − p)`. Here `s` is the stride, `p` the zero padding, and
inputs outside the image count as `0`. This roadmap studies these layers as linear maps between
finite arrays of real numbers, for every stride, padding, kernel size, image size and output size,
together with circular convolution on a discrete torus and max pooling.

Its headline theorems are these.

- The adjoint of a convolution layer is the transposed convolution, for every stride, padding and
  size. For `s ≥ 1` it inserts `s − 1` zeros between the entries of the output array, pads by
  `kh − 1 − p` and `kw − 1 − p` (a crop when negative) and cross-correlates with the kernel flipped
  in both offsets and transposed in its two channel indices. For a square `k × k` kernel with stride
  `1`, padding `⌊(k − 1)/2⌋` and output the size of the input ("same" padding), with `k`, the image
  sides and both channel numbers positive, every such layer has the same-padded flipped convolution
  as its adjoint if and only if `k` is odd.
- On the torus `ℤ/n × ℤ/n'` (`n, n' ≥ 1`), the multi-channel circular convolution is
  block-diagonalized by the two-dimensional Fourier basis. The eigenvalues of `MᵀM` for its matrix
  `M` (the squared singular values, zeros included) are, as a multiset, the union over the `n n'`
  frequencies of the eigenvalues of `PᴴP` for an `O × C` complex symbol matrix `P`, and its `ℓ²`
  operator norm is the largest operator norm of a symbol (Sedghi, Gupta and Long).
- A zero-padded layer with stride `s ≥ 1` is bounded in `ℓ²` by the norm of the circular convolution
  with the same kernel on any torus with `n ≥ h + kh − 1` and `n' ≥ w + kw − 1`. In the sup norms
  its operator norm is at most the largest absolute row sum `max_o Σ_(c,a,b) |W[o, c, a, b]|`, with
  equality when some output window lies inside the image.
- Max pooling over any finite family of windows is `1`-Lipschitz in the sup norms. In `ℓ²` its least
  Lipschitz constant is `√q`, where `q` is the largest number of windows containing one position.
  Off ties it is differentiable with the 0/1 selection matrix as derivative. For any rule that picks
  a maximizer in each window, the selection matrix is the derivative at almost every input.

The derivatives are Mathlib's Fréchet derivatives, and the norms are Mathlib's sup norm on arrays
and `ℓ²` operator norm of matrices. The roadmap is a neighbour of SamplingAndDiscreteFourierAnalysis
and LaxEquivalenceAndFiniteDifferenceSchemes (one-dimensional circulant matrices and their norms),
Neuromanifolds (valid one-dimensional convolutions) and RobustnessCertificates (Lipschitz
certificates of fully connected networks).

## Conventions

- Arrays are functions on `Fin` indices with real values: an image is
  `x : Fin C → Fin h → Fin w → ℝ`, a kernel is `W : Fin O → Fin C → Fin kh → Fin kw → ℝ`. The
  pairing of two arrays of the same shape is the sum of the products of their entries,
  `⟨x, y⟩ = Σ x[c, u, v] y[c, u, v]`. The norm `‖x‖` of an array is Mathlib's norm on function
  types, the largest absolute value of an entry (`0` for an empty array).
- `padRead x c m n` is the entry `x[c, m, n]` when `0 ≤ m < h` and `0 ≤ n < w`, and `0` at all other
  integers `m, n`: the image extended by zero to `ℤ²`. `conv2d s p W x` reads it at the integer
  positions `(s i + a − p, s j + b − p)`. The stride `s` and the padding `p` are natural numbers
  shared by both axes; `s = 0` is allowed and repeats one window.
- The output size `oh × ow` is a free parameter, fixed by the type of the result. In machine
  learning it is `⌊(h + 2p − kh)/s⌋ + 1` by `⌊(w + 2p − kw)/s⌋ + 1` when `s ≥ 1`, `kh ≤ h + 2p` and
  `kw ≤ w + 2p` (Dumoulin–Visin, Relationship 6). These are exactly the indices `i ≥ 0` with
  `s i + kh ≤ h + 2p`, the windows that lie inside the padded image. Every statement below holds for
  every output size, so no statement depends on a size formula with natural-number subtraction.
- `Fin.rev a = kh − 1 − a` reverses a kernel offset. `flipTranspose W` is the kernel
  `(c, o, a, b) ↦ W[o, c, kh − 1 − a, kw − 1 − b]`, from `O` input channels to `C` output channels.
- Choice of carrier: all statements are about finite arrays, and the infinite grid `ℤ²` enters only
  through the integer positions read by `padRead`. Padding is then the shift by `p`, a stride is the
  sublattice `sℤ²`, and an index outside the image reads `0`; no theorem needs a separate statement
  on `ℤ²`. On zero-extended signals, stride-one cross-correlation with `W` is multiplication by the
  reversed kernel in the group algebra of `ℤ²` (Mathlib's `AddMonoidAlgebra`); nothing below uses
  that algebra.
- Circular convolution lives on `ZMod n × ZMod n'` with `n, n' ≥ 1` (instances `NeZero`).
  `e(t) = exp(2πi t)`, and Mathlib's `ZMod.stdAddChar` sends `j` to `e(j/n)`. Matrices on the torus
  are indexed by pairs (channel, torus point), the channel first.
- `‖A‖` for a matrix (Layers 2 and 3) is the `ℓ²` operator norm, Mathlib's
  `Matrix.instL2OpNormedAddCommGroup`, available with `open scoped Matrix.Norms.L2Operator`. For a
  real matrix it is the norm over `ℝ`, for a complex matrix the norm over `ℂ`.
- A window family for max pooling is `S : κ → Finset ι` on finite index types; empty windows are
  allowed and output `0`.

## Layer 1: the convolution layer, its adjoint and its gradients

### 1.1 The transposed convolution is the adjoint

Define `padRead`, `conv2d s p W`, the zero-upsampling read `upsampleRead s y o m n` (the sum of the
entries `y[o, i, j]` with `(s i, s j) = (m, n)`, a single entry or none when `s ≥ 1`), and

    convTranspose2d s p W y [c, u, v]
      = Σ_(o, a, b) W[o, c, kh − 1 − a, kw − 1 − b]
          · upsampleRead s y o (u + a − (kh − 1 − p)) (v + b − (kw − 1 − p)),

with `kh − 1 − p` and `kw − 1 − p` computed in `ℤ`. Prove `conv2d_adjoint`: for every stride `s`,
padding `p`, kernel `W`, image `x : Fin C → Fin h → Fin w → ℝ` and array
`y : Fin O → Fin oh → Fin ow → ℝ`,

    ⟨conv2d s p W x, y⟩ = ⟨x, convTranspose2d s p W y⟩.

This is Dumoulin–Visin's description of the transposed convolution: §4.1 (p. 20) identifies it with
the transpose `Cᵀ` of the matrix of the convolution; Relationships 8–14 (pp. 22–26) describe it as a
convolution with padding `k − p − 1` of the input with `s − 1` zeros inserted, with
`a = (h + 2p − k) mod s` extra zeros at the bottom and right. Goodfellow–Bengio–Courville, §9.5, Eq.
(9.13) (p. 351), give the same map for an unpadded strided convolution. On the finite arrays here
the extra zeros are automatic: `upsampleRead` reads `0` at every position that is not `s` times an
output index.

*Proof route.* Write `padRead x c m n` as `Σ_(u, v) [m = u ∧ n = v] x[c, u, v]` (`u, v` running over
`Fin h × Fin w`, the bracket an indicator in `ℤ`). Then the left side is the sum over
`o, i, j, c, a, b, u, v` of
`W[o, c, a, b] [s i + a − p = u] [s j + b − p = v] x[c, u, v] y[o, i, j]`. On the right, substitute
`a ↦ kh − 1 − a` and `b ↦ kw − 1 − b` (`Fin.revPerm`, `Equiv.sum_comp`); the argument
`u + (kh − 1 − a) − (kh − 1 − p)` becomes `u − a + p`, and the condition `s i = u − a + p` is
`s i + a − p = u`. The two sums agree term by term after `Finset.sum_comm`, `Finset.mul_sum` and
`Finset.sum_ite_eq`. Nothing uses `s ≥ 1`, `p ≤ kh − 1` or a size relation.

When `kh = kw = k`, `s = 1` and `p ≤ k − 1`, `upsampleRead 1 y o` is `padRead y o`, so
`convTranspose2d 1 p W` is `conv2d 1 (k − 1 − p) (flipTranspose W)`: the stride-one convolution with
padding `k − 1 − p` of the flipped, channel-transposed kernel (Dumoulin–Visin, Relationship 9).

Credit: *Verified Deep Learning with Lean 4* (repository brettkoonce/lean4-mlir) proves the
input-gradient formula of the same-padded stride-one layer (padding `⌊(kh − 1)/2⌋` and
`⌊(kw − 1)/2⌋`, output size equal to the input size), on `Fin` arrays, as the entries of `fderiv`:
`LeanMlir/Proofs/Architectures/CNN.lean`, `Proofs.conv2dHasVJP3_correct`. The stride-2 layer is
treated there as decimation of the stride-one layer, and its input gradient for odd kernels is
`LeanMlir/Proofs/Architectures/ConvBackCertifiedTie.lean`,
`Proofs.flatConvStride2Back_eq_vjp_backward`. `LeanMlir/Proofs/Architectures/Depthwise.lean`,
`Proofs.depthwiseHasVJP3_correct`, proves the input gradient of the same-padded depthwise layer, the
case `O = C` with `W[o, c] = 0` for `o ≠ c`. TorchLean (lean-dojo/TorchLean,
`TorchLean/NN/Op/Conv.lean`) proves the pairing identity
`TorchLean.Tensor.inner_conv_eq_inner_convBackwardInput` for its `r`-dimensional convolution with
stride, padding, dilation and groups, at the output size given by the size formula, with the input
gradient written as a sum over aligned positions.

**Checks.**
- `O = C = 1`, `kh = 2`, `kw = 1`, `s = 2`, `p = 0`, `h = 3`, `w = 1`, `oh = ow = 1`: the layer is
  `x ↦ W[0] x[0] + W[1] x[1]`, and `convTranspose2d` sends `y` to `(W[0] y, W[1] y, 0)`. The last
  row is never read (`2 ∤ h − kh = 1`), and Dumoulin–Visin's extra zero `a = 1` is the `0`.
- With the machine-learning output size and `a = (h + 2p − kh) mod s`,
  `s (oh − 1) + a + kh − 2p = h` (Dumoulin–Visin, Relationship 14): for `h = 6`, `kh = 3`, `s = 2`,
  `p = 1`, `oh = 3`, `a = 1` and `2·2 + 1 + 3 − 2 = 6`.
- The adjoint is not the stride-one convolution with the unflipped kernel and the same padding: for
  `O = C = 1`, `kh = 2`, `kw = 1`, `s = 1`, `p = 0`, `h = oh = 2` (`w = ow = 1`) the layer is
  `x ↦ (W[0] x[0] + W[1] x[1], W[0] x[1])`, whose transpose sends `y` to
  `(W[0] y[0], W[1] y[0] + W[0] y[1])`, while the unflipped convolution sends it to
  `(W[0] y[0] + W[1] y[1], W[0] y[1])`.

*Needs:* Mathlib `Fin.revPerm`, `Equiv.sum_comp`, `Finset.sum_comm`, `Finset.mul_sum`,
`Finset.sum_ite_eq`. (Definitions and target.)

### 1.2 The gradients of the layer

Define `kernelGrad s p x g`, with entries

    kernelGrad s p x g [o, c, a, b] = Σ_(i, j) g[o, i, j] · padRead x c (s i + a − p) (s j + b − p),

the cross-correlation of the padded input with a cotangent `g : Fin O → Fin oh → Fin ow → ℝ`. Prove
`fderiv_conv2dLayer`: the function

    Φ(W, β, x) = Σ_(o, i, j) g[o, i, j] · (conv2d s p W x [o, i, j] + β[o])

on kernels, biases `β : Fin O → ℝ` and images is differentiable at every point, and its derivative
at `(W, β, x)` in the direction `(V, β', ξ)` is

    ⟨V, kernelGrad s p x g⟩ + Σ_o β'[o] Σ_(i, j) g[o, i, j] + ⟨ξ, convTranspose2d s p W g⟩.

So the kernel gradient is `kernelGrad s p x g`, the bias gradient is the spatial sum of `g`, and the
input gradient is the transposed convolution of `g`. The kernel and input gradients of an unpadded
strided layer are Goodfellow–Bengio–Courville, §9.5, Eqs. (9.11) and (9.13) (p. 351; indices from
`1` there).

*Proof route.* `Φ` is a finite sum of products of two continuous linear functionals of `(W, β, x)`
(an entry of `W` and an entry of `x`, or `0`) plus a linear function of `β`. So it is differentiable
(`HasFDerivAt.sum`, `HasFDerivAt.mul` and `hasFDerivAt_apply` applied to the coordinate maps), with
derivative `Σ g [o, i, j] (conv2d s p V x [o, i, j] + conv2d s p W ξ [o, i, j] + β'[o])` by
bilinearity of `(W, x) ↦ conv2d s p W x`; `HasFDerivAt.fderiv` identifies it with `fderiv`. The
first term is `⟨V, kernelGrad s p x g⟩` after exchanging the finite sums (`Finset.sum_comm`,
`Finset.mul_sum`). The second term is `⟨ξ, convTranspose2d s p W g⟩` by 1.1.

Credit: the book proves, for the same-padded stride-one layer, the kernel Jacobian
(`LeanMlir/Proofs/Architectures/ConvGrad.lean`, `Proofs.conv2d_weight_pdiv`), the kernel gradient as
a spatial sum of padded input times cotangent (`Proofs.convWeightGrad_eq_dot`) and the bias gradient
as a spatial sum (`Proofs.convBiasGrad_eq_sum`); for stride 2 and 4, the kernel gradient after
decimation (`LeanMlir/Proofs/Architectures/StridedConv.lean`,
`Proofs.flatConvStride2WeightGradHasVJP_correct`, `Proofs.flatConvStride4WeightGradHasVJP_correct`).
TorchLean (`TorchLean/NN/Op/Conv.lean`) proves the kernel pairing identity
`TorchLean.Tensor.inner_conv_eq_inner_convBackwardWeight` and, in
`TorchLean.Op.conv_prod_backward_eq_adjoint`, that its backward map is the adjoint of the joint
derivative in kernel, bias and input.

*Needs:* 1.1; Mathlib `HasFDerivAt.sum`, `HasFDerivAt.mul`, `hasFDerivAt_apply`,
`HasFDerivAt.fderiv`, `Finset.sum_comm`, `Finset.mul_sum`.

### 1.3 Same padding and the parity of the kernel

Define `flipTranspose`. Prove `conv2d_same_adjoint_iff_odd`: let `k, h, w, O, C` be positive and
`p = ⌊(k − 1)/2⌋`. The identity

    ⟨conv2d 1 p W x, y⟩ = ⟨x, conv2d 1 p (flipTranspose W) y⟩

holds for every `k × k` kernel `W`, every image `x : Fin C → Fin h → Fin w → ℝ` and every
`y : Fin O → Fin h → Fin w → ℝ` (both layers with output size equal to the input size) if and only
if `k` is odd. "If" is Dumoulin–Visin, Relationship 10 (p. 22). "Only if" is proved here.

*Proof route.* By 1.1 the identity says that
`convTranspose2d 1 p W y = conv2d 1 p (flipTranspose W) y` for all `W` and `y`; by the remark after
1.1 the left side is `conv2d 1 (k − 1 − p) (flipTranspose W) y`. If `k` is odd, `k − 1 − p = p`
(`omega`), so the identity holds. If `k` is even, then `k ≥ 2` and `k − 1 − p = p + 1`. Fix channels
`o₀, c₀` and take `W` with the single nonzero entry `W[o₀, c₀, p, p] = 1`, `y` with the single
nonzero entry `y[o₀, 0, 0] = 1`, and `x` with the single nonzero entry `x[c₀, 0, 0] = 1` (all exist
since `h, w, O, C ≥ 1` and `p < k`). The only nonzero term of `convTranspose2d 1 p W y` at
`(c₀, 0, 0)` has `k − 1 − a = p`, and it reads `y` at `0 + (k − 1 − p) − (k − 1 − p) = 0`: the value
is `1`. The only nonzero term of `conv2d 1 p (flipTranspose W) y` at `(c₀, 0, 0)` reads `y` at
`(k − 1 − p) − p = 1` in both coordinates, where `y` is `0` (or outside the image): the value is
`0`. So the two pairings with `x` are `1` and `0`.

**Checks.**
- `k = 2`, `p = 0`, `O = C = 1`, `h = w = 2`, `W` with the single entry `W[0, 0, 0, 0] = 1`: the
  layer is the identity, its own adjoint, while `conv2d 1 0 (flipTranspose W)` sends `y` to
  `(u, v) ↦ y[u + 1, v + 1]`, which differs at `y` with the single entry `y[1, 1] = 1`.
- The positivity hypotheses are needed: for even `k` the identity holds trivially when `k = 0`
  (empty kernel), when `h = 0` or `w = 0` (empty images), and when `O = 0` or `C = 0`; in each case
  both pairings are `0`.

Credit: the book proves "if" for odd `kh` and `kw`
(`LeanMlir/Proofs/Architectures/ConvBackCertifiedTie.lean`, `Proofs.convFlatBack_eq_vjp_backward`:
the flipped forward convolution is the input gradient). For even kernels it proves that the
convolution equals the one with the kernel extended by a zero row and column
(`LeanMlir/Proofs/Architectures/EvenKernelConvBack.lean`, `Proofs.conv2d_padOdd_eq`) and that the
flipped convolution of the extended kernel is the input gradient
(`Proofs.convFlatBack_padOdd_eq_vjp_backward`).

*Needs:* 1.1 and the remark after it.

### Examples

- A `3 × 3` kernel with padding `1` and stride `1` is its own "same" case: by 1.3 the adjoint is the
  same-padded convolution with the flipped kernel. A `4 × 4` kernel with padding `1` is not.
- For the `2 × 2`, stride-`2` layer without padding on a `2h × 2w` image, `convTranspose2d` places
  `W[o, c, a, b] y[o, i, j]` at `(2i + a, 2j + b)`: windows do not overlap, and each input entry
  receives one term per output channel.

### Dependencies

Mathlib only (finite sums, `Fin.revPerm`, the Fréchet derivative). 1.2 and 1.3 use 1.1.

## Layer 2: circular convolution and its spectrum

### 2.1 Block diagonalization by the Fourier basis

Define `circularConvMatrix K`, for a kernel `K : Fin O → Fin C → ZMod n → ZMod n' → ℝ`: the real
matrix with rows `(o, (r, t))` and columns `(c, (r', t'))` whose entry is `K[o, c, r' − r, t' − t]`.
It is the matrix of the circular cross-correlation
`x ↦ (Σ_(c, p, q) K[o, c, p, q] x[c, r + p, t + q])` (Sedghi–Gupta–Long, Eq. (5), p. 5). Define
`convSymbol K u v`, the complex `O × C` matrix with entries
`Σ_(p, q) K[o, c, p, q] e(u p / n) e(v q / n')`, and `fourierMatrix2 n n'`, whose column at the
frequency `(u, v)` is the character `(r, t) ↦ e(u r / n) e(v t / n')`. Prove
`circularConvMatrix_mul_kronecker_fourier`: as complex matrices,

    M · (1_C ⊗ F) = (1_O ⊗ F) · blockDiagonal(P(u, v)),

where `M` is `circularConvMatrix K` with real entries viewed in `ℂ`, `F = fourierMatrix2 n n'`,
`1_C ⊗ F` is the Kronecker product, and `blockDiagonal` places `P(u, v) = convSymbol K u v` on the
diagonal block of the frequency `(u, v)`. This is the first step of Sedghi–Gupta–Long's proof of
Theorem 6 (§2.2, p. 5): each channel block `D_cd = Q* B_cd Q` is diagonal, by the eigenvectors of
their Theorem 2 and the eigenvalues of their Theorem 5 (p. 4), and the diagonal entries are
regrouped by frequency as in their Theorem 8 (p. 6). It is written here without the normalization
`1/n` of their `Q`.

*Proof route.* Compare entries in row `(o, (r, t))` and column `(c, (u, v))`. On the left,
`Σ_(r', t') K[o, c, r' − r, t' − t] e(u r'/n) e(v t'/n')`; substitute `r' = r + d₁`, `t' = t + d₂`
(`Equiv.addLeft`, `Equiv.sum_comp`) and split `e(u (r + d₁)/n) = e(u r/n) e(u d₁/n)`
(`AddChar.map_add_eq_mul`, `mul_add`): the entry is `e(u r/n) e(v t/n') P(u, v)[o, c]`. On the
right, `Matrix.mul_apply`, `Matrix.kroneckerMap_apply`, `Matrix.one_apply` and
`Matrix.blockDiagonal_apply` leave the single term with `o' = o` and `(u', v') = (u, v)`, which is
the same product.

**Checks.**
- `n = 3`, `n' = 1`, `O = C = 1`, `K = δ₁` (the kernel `1` at `1`, `0` elsewhere):
  `M x (r) = x(r + 1)`, the character `r ↦ e(u r/3)` is an eigenvector with eigenvalue `e(u/3)`, and
  `P(u) = e(u/3)`. With the conjugate convention `P(u) = e(−u/3)` the identity fails at `u = 1`,
  since `e(1/3) ≠ e(2/3)`.
- `n = 2`, `n' = 1`, `O = C = 1`, `K = (K₀, K₁)`: `M` has rows `(K₀, K₁)` and `(K₁, K₀)`, and the
  symbols are `K₀ + K₁` and `K₀ − K₁`.

*Needs:* Mathlib `Equiv.addLeft`, `Equiv.sum_comp`, `AddChar.map_add_eq_mul`, `Matrix.mul_apply`,
`Matrix.kroneckerMap_apply`, `Matrix.one_apply`, `Matrix.blockDiagonal_apply`,
`Fintype.sum_prod_type`.

### 2.2 The singular values

Prove `charpoly_transpose_mul_circularConvMatrix`: the characteristic polynomial of `MᵀM`, mapped to
`ℂ[X]`, is the product over all `n n'` frequencies `(u, v)` of the characteristic polynomials of
`P(u, v)ᴴ P(u, v)`. Equivalently, the squared singular values of `M` (the `C n n'` eigenvalues of
`MᵀM`, with multiplicity) are the union, as a multiset, of the `C` eigenvalues of each
`P(u, v)ᴴ P(u, v)`. This is Sedghi–Gupta–Long's Theorem 6 (p. 5), stated there for `O = C` on a
square torus `n = n'`; their footnote 2 (p. 2) says that their code also handles different numbers
of input and output channels.

Credit: atlas-lean (`Atlas/StatisticalMechanics/Code/Onsager/BlockCirculant2D.lean`,
`StatMech.Onsager.ons_det_blockCirculant2D`) proves that the determinant of a complex block
circulant matrix on `ℤ/L × ℤ/L` with square blocks is the product of the determinants of its
symbols.

*Proof route.* Let `F` be as in 2.1. The character sums `Σ_r e((u − u') r/n) = n [u = u']`
(`AddChar.sum_mulShift` with the primitive character `ZMod.stdAddChar`,
`ZMod.isPrimitive_stdAddChar`) and `e(−t) = conj e(t)` (`AddChar.map_neg_eq_conj`) give
`Fᴴ F = n n' · 1`, so `U_m = (n n')^(−1/2) (1_m ⊗ F)` is unitary for every `m`. By 2.1,
`M_ℂ = U_O B U_Cᴴ` with `B = blockDiagonal(P)`, hence `M_ℂᴴ M_ℂ = U_C (Bᴴ B) U_Cᴴ` and
`Bᴴ B = blockDiagonal(P(u, v)ᴴ P(u, v))` (`Matrix.blockDiagonal_conjTranspose`,
`Matrix.blockDiagonal_mul`). Since `M` is real, `M_ℂᴴ M_ℂ` is `MᵀM` mapped to `ℂ`
(`Matrix.conjTranspose_map`), and `Matrix.charpoly_map` moves the map outside. Conjugation by the
unit `U_C` does not change the characteristic polynomial (`Matrix.charpoly_units_conj'`). Finally
the characteristic matrix of a block-diagonal matrix is the block-diagonal matrix of the
characteristic matrices (`Matrix.blockDiagonal_map`, `Matrix.blockDiagonal_one`), so its determinant
is the product (`Matrix.det_blockDiagonal`).

**Checks.**
- `n = 2`, `n' = 1`, `O = 1`, `C = 2`, with `K[0, 0] = δ₀` and `K[0, 1] = δ₁`:
  `M x (r) = x₀(r) + x₁(r + 1)`, so `M` is the `2 × 4` matrix with rows `(1, 0, 0, 1)` and
  `(0, 1, 1, 0)` in the column order `(0, 0), (0, 1), (1, 0), (1, 1)`. `MᵀM` has eigenvalues
  `2, 2, 0, 0`. The symbols are `P(0) = (1, 1)` and `P(1) = (1, −1)`, and each `PᴴP` has eigenvalues
  `2, 0`. Both sides are `X² (X − 2)²`.

*Needs:* 2.1; Mathlib `AddChar.sum_mulShift`, `ZMod.isPrimitive_stdAddChar`,
`AddChar.map_neg_eq_conj`, `Matrix.blockDiagonal_conjTranspose`, `Matrix.blockDiagonal_mul`,
`Matrix.conjTranspose_map`, `Matrix.charpoly_map`, `Matrix.charpoly_units_conj'`,
`Matrix.blockDiagonal_map`, `Matrix.blockDiagonal_one`, `Matrix.det_blockDiagonal`.

### 2.3 The operator norm

Prove `l2_opNorm_circularConvMatrix`: the `ℓ²` operator norm of the real matrix `M` is the largest
`ℓ²` operator norm of the complex matrices `P(u, v)`. Sedghi–Gupta–Long use that the operator norm
is the largest singular value (§2.1, after the proof of Theorem 5, p. 5); with Theorem 6 this is the
statement.

*Proof route.* Three steps.
- The real norm of `M` equals the complex norm of `M_ℂ`. For complex `z = x + i y`,
  `‖M_ℂ z‖² = ‖M x‖² + ‖M y‖² ≤ ‖M‖² ‖z‖²` (`Matrix.l2_opNorm_mulVec`), so `‖M_ℂ‖ ≤ ‖M‖`
  (`ContinuousLinearMap.opNorm_le_bound` through `Matrix.l2_opNorm_def`). Real vectors give the
  reverse inequality.
- `‖M_ℂ‖² = ‖M_ℂᴴ M_ℂ‖ = ‖U_C (BᴴB) U_Cᴴ‖ = ‖BᴴB‖` (`Matrix.l2_opNorm_conjTranspose_mul_self`;
  `CStarRing.norm_mul_coe_unitary` and `CStarRing.norm_coe_unitary_mul` for the square matrices,
  with the C*-ring structure `Matrix.instCStarRing`), and `‖BᴴB‖ = ‖B‖²` in the same way.
- `‖B‖ = max_(u, v) ‖P(u, v)‖` for the block-diagonal `B`. For `z = (z_(u, v))`,
  `‖B z‖² = Σ ‖P(u, v) z_(u, v)‖² ≤ (max ‖P‖)² ‖z‖²`; and `P(u, v)` is `B` composed with the
  inclusion of the block `(u, v)` and the projection onto it, two matrices of norm at most `1`
  (`Matrix.l2_opNorm_mul`).

**Checks.** In the example of 2.2, `‖P(0)‖ = ‖P(1)‖ = √2` and `‖M‖ = √2`, the square root of the
largest eigenvalue `2` of `MᵀM`.

*Needs:* 2.1, 2.2 (the unitary `U_m` of its route); Mathlib `Matrix.l2_opNorm_def`,
`Matrix.l2_opNorm_mulVec`, `Matrix.l2_opNorm_mul`, `Matrix.l2_opNorm_conjTranspose_mul_self`,
`Matrix.instCStarRing`, `CStarRing.norm_mul_coe_unitary`, `CStarRing.norm_coe_unitary_mul`,
`ContinuousLinearMap.opNorm_le_bound`.

### Examples

- One channel, `n' = 1`: `M` is the circulant matrix of the reversed kernel `r ↦ K(−r)`, and 2.1–2.3
  give its eigenvalues `P(u) = Σ_p K(p) e(u p/n)` and its norm `max_u |P(u)|`.
- For a kernel supported in a `kh × kw` window, `P(u, v)` is the two-dimensional Fourier transform
  of the window, read at the `n n'` frequencies of the torus: 2.3 computes the norm from `n n'`
  matrices of size `O × C`.

### Dependencies

Mathlib only: `ZMod.stdAddChar`, Kronecker products, block-diagonal matrices, characteristic
polynomials and the `ℓ²` operator norm with its C*-ring structure.

## Layer 3: norms of zero-padded convolution layers

### 3.1 The sup-norm operator norm

Let `L = max_o Σ_(c, a, b) |W[o, c, a, b]|`, written `⨆ o, …` (in `ℝ`, this is `0` when `O = 0`).
Prove `norm_conv2d_le_and_attained`: for every stride, padding, kernel and sizes,

- `‖conv2d s p W x‖ ≤ L ‖x‖` for every image `x`;
- if some output row index `i` has `p ≤ s i` and `s i + kh ≤ h + p`, and some output column index
  `j` has `p ≤ s j` and `s j + kw ≤ w + p` (the window of `(i, j)` lies inside the image), then some
  `x` with `‖x‖ ≤ 1` has `‖conv2d s p W x‖ = L`.

So, under that condition, `L` is the operator norm of the layer for the sup norms. (Proved here.)

*Proof route.* The first item: `|padRead x c m n| ≤ ‖x‖` (`norm_le_pi_norm` three times, or the
value `0`), so `|conv2d s p W x [o, i, j]| ≤ (Σ_(c, a, b) |W[o, c, a, b]|) ‖x‖ ≤ L ‖x‖` (`le_ciSup`
with `Finite.bddAbove_range`), and `pi_norm_le_iff_of_nonneg` gives the norm. The second item: if
`O = 0`, `x = 0` works (`Real.iSup_of_isEmpty`). Otherwise choose `o*` with `Σ |W[o*, ·]| = L`
(`Finset.exists_max_image`) and let `x[c, s i + a − p, s j + b − p] = sign W[o*, c, a, b]` for all
`(c, a, b)` and `x = 0` elsewhere; these positions lie in the image by the condition and are
distinct for distinct `(a, b)`. Then `‖x‖ ≤ 1`, the entry `(o*, i, j)` of the output is
`Σ sign(W) W = L` (`sign_mul_self`), and the first item bounds the norm by `L`.

**Checks.**
- The condition is needed: `O = C = 1`, `kh = 2`, `kw = 1`, `h = w = 1`, `s = 1`, `p = 0`,
  `oh = ow = 1`, `W = (1, 1)`: the second tap reads outside the image, the layer is `x ↦ x[0, 0]`
  with norm `1`, while `L = 2`. Here `s·0 + kh = 2 > h + p = 1`.
- `s = 0` is allowed: every output entry then reads the window at `(−p, −p)`, and both items hold.

*Needs:* Mathlib `norm_le_pi_norm`, `pi_norm_le_iff_of_nonneg`, `le_ciSup`, `Finite.bddAbove_range`,
`Real.iSup_of_isEmpty`, `Finset.exists_max_image`, `sign_mul_self`.

### 3.2 The `ℓ²` bound by a circular convolution

Define `embedKernel n n' W`, the kernel on `ZMod n × ZMod n'` with value at `(r, t)` the sum of the
`W[o, c, a, b]` with `a ≡ r (mod n)` and `b ≡ t (mod n')`. Prove `sum_sq_conv2d_le`: if `s ≥ 1`,
`h + kh ≤ n + 1` and `w + kw ≤ n' + 1`, then for every padding `p`, output size and image `x`,

    Σ_(o, i, j) (conv2d s p W x [o, i, j])² ≤ σ² Σ_(c, u, v) x[c, u, v]²,

where `σ` is the largest `ℓ²` operator norm of `convSymbol (embedKernel n n' W) u v` over all
frequencies. By 2.3, `σ` is the operator norm of the circular convolution with kernel
`embedKernel n n' W` on the `n × n'` torus. (Proved here.) Sedghi–Gupta–Long (§1, p. 2) describe the
circular layer as an approximation of the zero-padded one; this is a one-sided comparison.

*Proof route.* Fix `o`. For integers `(t₁, t₂)` let
`G(t₁, t₂) = Σ_(c, a, b) W[o, c, a, b] padRead x c (t₁ + a) (t₂ + b)` (the full cross-correlation).
(a) `conv2d s p W x [o, i, j] = G(s i − p, s j − p)`, and `(i, j) ↦ (s i − p, s j − p)` is injective
since `s ≥ 1`. (b) `G(t₁, t₂) = 0` unless `−kh < t₁ < h` and `−kw < t₂ < w`, since otherwise every
read is outside the image. (c) For `t₁, t₂` in these ranges, `G(t₁, t₂)` is the entry
`(o, (t₁ mod n, t₂ mod n'))` of `M x̂`, where `M = circularConvMatrix (embedKernel n n' W)` and
`x̂[c, (r, t)] = x[c, r, t]` when the representatives `0 ≤ r < n`, `0 ≤ t < n'` satisfy `r < h` and
`t < w`, and `0` otherwise. Indeed
`(M x̂)(o, (r, t)) = Σ_(c, a, b) W[o, c, a, b] x̂[c, r + a, t + b]`, and for `t₁ + a` between
`−kh + 1` and `h + kh − 2` the residue of `t₁ + a` lies in `[0, h)` exactly when `t₁ + a` does: a
negative `t₁ + a` has residue at least `n − kh + 1 ≥ h`, and a value in `[h, h + kh − 2]` is below
`n` (both by `h + kh ≤ n + 1`, `ZMod.val_intCast`); likewise in the second coordinate. (d) The
interval `(−kh, h)` has `h + kh − 1 ≤ n` integers, so it maps injectively to `ZMod n`. Hence
`Σ_(i, j) conv² ≤ Σ_(t₁, t₂) G² ≤ Σ_((r, t)) (M x̂)(o, (r, t))²`, and summing over `o`,
`Σ conv² ≤ ‖M x̂‖² ≤ ‖M‖² ‖x̂‖² ≤ ‖M‖² Σ x²` (`Matrix.l2_opNorm_mulVec`, `EuclideanSpace.norm_eq`;
`x̂` keeps a subset of the entries of `x`). Finally `‖M‖ = σ` by 2.3.

**Checks.**
- The size condition is needed: `O = C = 1`, `h = w = 1`, `kh = 2`, `kw = 1`, `W = (1, −1)`,
  `s = 1`, `p = 1`, `oh = ow = 2`. The layer sends `x` to the array with `−x` at `(0, 1)`, `x` at
  `(1, 1)` and `0` elsewhere, so the left side is `2 x²`. On `n = n' = 1` (`h + kh = 3 > 2`) the
  embedded kernel is `1 − 1 = 0` and `σ = 0`. On `n = 2`, `n' = 1` the symbols are `0` and `2`, and
  `2 x² ≤ 4 x²`.
- `s ≥ 1` is needed: `O = C = 1`, `kh = kw = 1`, `W = 1`, `h = w = 2`, `s = 0`, `p = 0`,
  `oh = ow = 3`, `n = n' = 2`: every output entry is `x[0, 0, 0]`, so the left side is
  `9 x[0, 0, 0]²`, while `σ = 1`.

*Needs:* 2.3; Mathlib `Matrix.l2_opNorm_mulVec`, `EuclideanSpace.norm_eq`, `ZMod.val_intCast`,
`Finset.sum_comm`.

### Examples

- Same padding, `kh = kw = k`, `p = ⌊(k − 1)/2⌋`, stride `1` or `2`: 3.2 applies on the
  `(h + k − 1) × (w + k − 1)` torus, and for `s = 2` the bound is the same as for `s = 1`.
- For the identity kernel (`O = C ≥ 1`, `kh = kw = 1`, `W[o, c] = [o = c]`) all symbols are the
  identity matrix and `σ = 1`; 3.1 gives `L = 1`.

### Dependencies

2.3, and Mathlib's sup norm on function types and `ℓ²` operator norm.

## Layer 4: max pooling

### 4.1 The derivative off ties

Define `maxPool S x k`, the maximum of `x` on the window `S k` (`Finset.sup'`), and `0` when `S k`
is empty, and `poolSelection S σ`, for a choice `σ : κ → ι` of one position per window, the
continuous linear map `y ↦ (k ↦ y (σ k))` on nonempty windows and `0` on empty ones. Prove
`hasFDerivAt_maxPool`: if for every nonempty window `σ k ∈ S k` and `x i < x (σ k)` for every other
`i ∈ S k`, then `maxPool S` has derivative `poolSelection S σ` at `x`. Two-dimensional max pooling
over `kh × kw` windows with stride `s` on each channel, from an `H × W` image to an `H' × W'` array,
is the case `ι = Fin C × Fin H × Fin W`, `κ = Fin C × Fin H' × Fin W'`.

*Proof route.* Finitely many strict inequalities `x i < x (σ k)` persist on a neighbourhood
(`ContinuousAt.eventually_lt`, `Filter.eventually_all`). There `maxPool S y = poolSelection S σ y`:
`y (σ k) ≤ maxPool S y k` by `Finset.le_sup'`, and `maxPool S y k ≤ y (σ k)` by `Finset.sup'_le`. A
continuous linear map is its own derivative (`ContinuousLinearMap.hasFDerivAt`), and
`HasFDerivAt.congr_of_eventuallyEq` transfers it.

Credit: the book proves this for product windows `{(r i a, s j b) : a, b < k}` of nonempty offset
sets, on `Fin` arrays (`LeanMlir/Proofs/Architectures/WindowMax.lean`,
`Proofs.windowMax_flat_hasFDerivAt`, and the Jacobian entries `Proofs.pdiv3_windowMax_smooth`).
TorchLean (`TorchLean/NN/Op/Pool.lean`) proves it for its strided, padded and dilated pooling
windows (`TorchLean.Tensor.hasFDerivAt_pool`), with no derivative at a tie
(`TorchLean.Tensor.differentiableAt_pool_iff`).

*Needs:* Mathlib `ContinuousAt.eventually_lt`, `Filter.eventually_all`, `Finset.le_sup'`,
`Finset.sup'_le`, `ContinuousLinearMap.hasFDerivAt`, `HasFDerivAt.congr_of_eventuallyEq`.

### 4.2 Any tie-breaking rule is correct almost everywhere

Prove `ae_hasFDerivAt_maxPool`: let `σ x k` be, for every `x` and every nonempty window, some
maximizer of `x` on `S k`. Then for Lebesgue-almost every `x : ι → ℝ`, `maxPool S` has derivative
`poolSelection S (σ x)` at `x`. No measurability of `σ` is assumed. (Proved here.) Bertoin, Bolte,
Gerchinovitz and Pauwels state the corresponding statement for backpropagation through whole ReLU
networks, with any value of `ReLU′(0)` in a bounded interval (Theorem 1, §2.2), and attribute it to
Bolte and Pauwels's conservative fields.

*Proof route.* For `i ≠ j` the set `{x | x i = x j}` is the kernel of the nonzero linear functional
`x ↦ x i − x j`, a proper subspace, so it has Lebesgue measure `0` (`Measure.addHaar_submodule`;
`volume` on `ι → ℝ` is an additive Haar measure). The finite union `Z` over `i ≠ j` is null
(`measure_iUnion_null`). For `x ∉ Z` the entries of `x` are distinct, so the maximizer `σ x k` of
each nonempty window is strict, and 4.1 applies. The set where the conclusion fails lies in `Z`
(`measure_mono_null`, `ae_iff`).

**Checks.**
- At a tie the conclusion can fail: `ι = {1, 2}`, one window `{1, 2}`, `x = (0, 0)`. Along `(t, 0)`
  the pool is `max(t, 0)`, with slopes `1` for `t > 0` and `0` for `t < 0`, so it has no derivative
  at `x`, whichever maximizer `σ` picks.

*Needs:* 4.1; Mathlib `Measure.addHaar_submodule`, `measure_iUnion_null`, `measure_mono_null`,
`ae_iff`.

### 4.3 Lipschitz constants

Let `q` be the largest number of windows containing one position, `max_i #{k : i ∈ S k}` (`0` when
`ι` is empty). Prove `lipschitz_maxPool`:

- `maxPool S` is `1`-Lipschitz for the sup norms;
- the least `L ≥ 0` with `Σ_k (maxPool S x k − maxPool S y k)² ≤ L Σ_i (x i − y i)²` for all `x, y`
  is `q`. So `√q` is the least `ℓ²` Lipschitz constant.

(Proved here.)

*Proof route.* For a nonempty window choose `i*` with `maxPool S x k = x i*`
(`Finset.exists_mem_eq_sup'`); then `maxPool S y k ≥ y i*` (`Finset.le_sup'`), so
`maxPool S x k − maxPool S y k ≤ x i* − y i*`; with the symmetric bound,
`|maxPool S x k − maxPool S y k| ≤ max_(i ∈ S k) |x i − y i|`. For empty windows both sides are `0`.
This gives the sup-norm bound (`LipschitzWith.of_dist_le_mul`) and
`(maxPool S x k − maxPool S y k)² ≤ Σ_(i ∈ S k) (x i − y i)²`; summing over `k` and exchanging the
sums (`Finset.sum_comm`, `Finset.sum_boole`), the right side is
`Σ_i #{k : i ∈ S k} (x i − y i)² ≤ q Σ_i (x i − y i)²`. Least: if `ι` is empty the set is all
`L ≥ 0` and `q = 0`. Otherwise take `i₀` lying in `q` windows (`Finset.exists_max_image`), `x` the
indicator of `i₀` and `y = 0`: the pool of `x` is `1` on the windows containing `i₀` and `0`
elsewhere, the pool of `y` is `0`, so the left side is `q` and the right side is `L`.

**Checks.**
- `2 × 2` windows with stride `2` on a `4 × 4` image (one channel): the windows do not overlap,
  `q = 1`, and the pool is `1`-Lipschitz in `ℓ²`. With stride `1` on a `3 × 3` image the centre lies
  in all four windows, `q = 4`, and the least `ℓ²` constant is `2`.
- Windows of size `1` make the pool a coordinate selection; a position chosen by `m` windows gives
  `q ≥ m`, and at the indicator of a position chosen by `q` windows the bound with `L = q` is an
  equality.

Credit: the book proves the sup-norm bound for product windows
(`LeanMlir/Proofs/Architectures/WindowMax.lean`, `Proofs.windowMax_close`).

*Needs:* Mathlib `Finset.exists_mem_eq_sup'`, `Finset.le_sup'`, `LipschitzWith.of_dist_le_mul`,
`Finset.sum_comm`, `Finset.sum_boole`, `Finset.exists_max_image`.

### Examples

- `3 × 3` windows with stride `2` on one channel: along each axis a position lies in at most two
  windows, so `q ≤ 4` and the pool is `2`-Lipschitz in `ℓ²`.

### Dependencies

Mathlib only (`Finset.sup'`, Lebesgue measure on `ι → ℝ`, the Fréchet derivative). 4.2 uses 4.1.

## Scope and ownership

This roadmap owns the convolution layer with stride and zero padding on finite arrays, its
transposed convolution, its gradients and the parity theorem (1.1–1.3); multi-channel circular
convolution on `ZMod n × ZMod n'`, its block diagonalization, singular values and operator norm
(2.1–2.3); the sup-norm operator norm and the `ℓ²` bound of the zero-padded layer (3.1–3.2); and max
pooling with its derivative, its almost-everywhere derivative and its Lipschitz constants (4.1–4.3).
Mathlib and Tau Ceti define no strided or zero-padded convolution layer, no multi-channel
convolution layer and no pooling. Mathlib's `MeasureTheory.convolution` is vector-valued through
a continuous bilinear map, so it can carry channels, but it is unstrided and unpadded, and Mathlib
states no matrix, symbol, spectrum or operator norm for it; the product of `AddMonoidAlgebra` is
single-channel and unstrided.

- SamplingAndDiscreteFourierAnalysis, Layer 2, diagonalizes the circulant matrices on `ZMod N` by
  the discrete Fourier transform (one dimension, one channel); with one channel and `n' = 1` the
  matrix of 2.1 is the circulant matrix of the reversed kernel. Nothing of that roadmap is used: 2.1
  is proved directly with characters.
- LaxEquivalenceAndFiniteDifferenceSchemes, Layer 2, computes the `ℓ²` operator norm of the powers
  of a stencil matrix on `ZMod N`, a one-dimensional circular cross-correlation, as the largest
  modulus of its symbol. For the first power, a real stencil and the trivial denominator stencil
  this is 2.3 with one channel and `n' = 1`; 2.3 treats several channels and two dimensions and is
  proved directly.
- Neuromanifolds and its Tau Ceti library (`TauCeti/Geometry/Neuromanifold/Convolution/Basic.lean`)
  own the valid one-dimensional strided convolution `TauCeti.Neuromanifold.convolution` and its
  matrix (`convolutionMatrix_mulVec`). With `O = C = 1`, `w = kw = ow = 1`, `p = 0` and
  `h = s (oh − 1) + kh`, `conv2d` reads the same positions `s i + a`. Nothing of it is used.
- RobustnessCertificates bounds Lipschitz constants and propagates intervals through affine layers
  given as matrices; a convolution layer is such a layer, and its box propagation is that roadmap's
  statement, not restated here. Its list of exclusions names convolutional layers; 3.1 and 3.2 give
  their operator norms.
- NewtonTypeMethodsAndAlgorithmicDifferentiation, Layers 7–8, treats reverse-mode differentiation of
  programs and its cost. The gradients of 1.2 and the derivatives of 4.1–4.2 are closed-form
  statements about one layer, not instances of it; nothing of it is used.
- The open roadmap EquivariantLayersAndConvolutionalNetworks composes the valid one-dimensional
  convolutions of Neuromanifolds (the special case of `conv2d` above) without padding or biases, and
  its remark on group convolutions over finite groups, which states no target, includes after
  reversing the kernel the circular cross-correlation of Layer 2 (the group `ℤ/n × ℤ/n'`). It has no
  adjoint, spectrum, operator norm or pooling statement. The open roadmaps
  NormalizationLayersAndScaleInvariance and SoftmaxCrossEntropyAndAttention treat normalization,
  softmax and attention layers and share no object with this roadmap.
- Not treated: dilated, grouped and depthwise-separable convolutions as separate objects (a
  depthwise layer is a kernel vanishing off `o = c`); average pooling; the projection of a layer
  onto an operator-norm ball (Sedghi–Gupta–Long, §3); the Clarke Jacobian of max pooling;
  backpropagation through whole networks at kinks, which needs conservative fields (Bertoin et al.,
  Theorem 1; Bolte–Pauwels); the examples of Kakade–Lee, which are about programs rather than
  functions.

**Prior formalization.** The book *Verified Deep Learning with Lean 4* (repository
brettkoonce/lean4-mlir, BSD-3-Clause, commit 855ff2a5) proves, on `Fin` arrays, the gradients of the
same-padded stride-one layer and of the stride-2 and stride-4 layers by decimation, the
flipped-kernel backward for odd kernels and its repair for even kernels, the depthwise layer, and
the derivative and sup-norm bound of max pooling over product windows; the declarations are credited
at 1.1–1.3, 4.1 and 4.3. It also bounds by `O kh kw max |W|` the `ℓ¹` mass of the taps from one
input entry to all outputs (`LeanMlir/Proofs/Architectures/ConvGrad.lean`, `Proofs.convTap_out_l1`).
It has no adjoint for general stride and padding, no "only if" in 1.3, no circular convolution or
spectrum, no operator norm and no almost-everywhere statement. TorchLean (lean-dojo/TorchLean, MIT,
commit f9dff85; no `sorry` in the files cited) proves the pairing identities of its convolution in
input and kernel, the adjointness of its convolution backward map, and the derivative of max pooling
off ties with non-differentiability at ties, for windows given by stride, padding and dilation
(credited at 1.1, 1.2 and 4.1); it has no free output size, no parity theorem, no spectrum or
operator norm, no almost-everywhere statement and no Lipschitz constant of pooling. SciLean
(lecopivo/SciLean, commit 95f8119), `SciLean/Modules/ML/XLA/ConvWithPaddingStride.lean`, states
`SciLean.convWithPaddingStride.arg_x.adjoint_rule`, the reversed-kernel adjoint of a single-channel
strided padded convolution, with its proof left as `sorry`. The repository
facebookresearch/atlas-lean (commit f99a5a5dc):
`CSLibExt/MachineLearning/Convolution/Equivariance.lean`, `circConv_shift`, one-dimensional circular
convolution commutes with cyclic shifts; and
`Atlas/StatisticalMechanics/Code/Onsager/BlockCirculant2D.lean`,
`StatMech.Onsager.ons_det_blockCirculant2D`, the determinant of a block circulant matrix on
`ℤ/L × ℤ/L` (credited at 2.2).

## Exact supplier contracts

### From Mathlib

Each item is a declaration at the pin, by module.

- `Mathlib.Data.Fin.Rev`: `Fin.revPerm`. `Mathlib.Algebra.BigOperators.Group.Finset.Defs`:
  `Equiv.sum_comp`. `Mathlib.Data.Fintype.BigOperators`: `Fintype.sum_prod_type`.
  `Mathlib.Algebra.BigOperators.Group.Finset.Sigma`: `Finset.sum_comm`.
  `Mathlib.Algebra.BigOperators.Ring.Finset`: `Finset.mul_sum`, `Finset.sum_boole`.
  `Mathlib.Algebra.BigOperators.Group.Finset.Piecewise`: `Finset.sum_ite_eq`.
- `Mathlib.Analysis.Calculus.FDeriv.Add`: `HasFDerivAt.sum`. `…FDeriv.Mul`: `HasFDerivAt.mul`.
  `…FDeriv.Prod`: `hasFDerivAt_apply`. `…FDeriv.Basic`: `HasFDerivAt.fderiv`. `…FDeriv.Linear`:
  `ContinuousLinearMap.hasFDerivAt`. `…FDeriv.Congr`: `HasFDerivAt.congr_of_eventuallyEq`.
- `Mathlib.Algebra.Group.AddChar`: `AddChar.map_add_eq_mul`.
  `Mathlib.NumberTheory.LegendreSymbol.AddCharacter`: `AddChar.sum_mulShift` (a finite commutative
  ring, a primitive character). `Mathlib.Analysis.RCLike.Basic`: `AddChar.map_neg_eq_conj` (a finite
  group). `Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar`: `ZMod.stdAddChar`,
  `ZMod.isPrimitive_stdAddChar` (`[NeZero N]`). `Mathlib.Algebra.Group.Units.Equiv`:
  `Equiv.addLeft`.
- `Mathlib.Data.Matrix.Mul`: `Matrix.mul_apply`. `Mathlib.Data.Matrix.Diagonal`: `Matrix.one_apply`.
  `Mathlib.LinearAlgebra.Matrix.Kronecker`: `Matrix.kroneckerMap_apply`.
  `Mathlib.Data.Matrix.Block`: `Matrix.blockDiagonal_apply`, `Matrix.blockDiagonal_mul`,
  `Matrix.blockDiagonal_conjTranspose`, `Matrix.blockDiagonal_map`, `Matrix.blockDiagonal_one`.
  `Mathlib.LinearAlgebra.Matrix.ConjTranspose`: `Matrix.conjTranspose_map`.
  `Mathlib.LinearAlgebra.Matrix.Determinant.Basic`: `Matrix.det_blockDiagonal`.
  `Mathlib.LinearAlgebra.Matrix.Charpoly.Basic`: `Matrix.charpoly_map`,
  `Matrix.charpoly_units_conj'`.
- `Mathlib.Analysis.CStarAlgebra.Matrix`: `Matrix.instL2OpNormedAddCommGroup` (scoped in
  `Matrix.Norms.L2Operator`), `Matrix.l2_opNorm_def`, `Matrix.l2_opNorm_mulVec`,
  `Matrix.l2_opNorm_mul`, `Matrix.l2_opNorm_conjTranspose_mul_self`, `Matrix.instCStarRing`
  (`RCLike 𝕜`). `Mathlib.Analysis.CStarAlgebra.Basic`: `CStarRing.norm_mul_coe_unitary`,
  `CStarRing.norm_coe_unitary_mul`.
- `Mathlib.Analysis.Normed.Group.Constructions`: `norm_le_pi_norm`, `pi_norm_le_iff_of_nonneg`.
  `Mathlib.Analysis.Normed.Operator.Basic`: `ContinuousLinearMap.opNorm_le_bound`.
  `Mathlib.Analysis.InnerProductSpace.PiL2`: `EuclideanSpace.norm_eq`.
  `Mathlib.Order.ConditionallyCompleteLattice.Indexed`: `le_ciSup`. `Mathlib.Data.Fintype.Order`:
  `Finite.bddAbove_range`. `Mathlib.Algebra.Order.Archimedean.Real.Basic`: `Real.iSup_of_isEmpty`.
  `Mathlib.Basic.Sign.Basic`: `sign_mul_self`. `Mathlib.Data.Finset.Max`: `Finset.exists_max_image`.
  `Mathlib.Data.Finset.Lattice.Fold`: `Finset.exists_mem_eq_sup'`, `Finset.le_sup'`,
  `Finset.sup'_le`. `Mathlib.Topology.MetricSpace.Lipschitz`: `LipschitzWith.of_dist_le_mul`.
  `Mathlib.Topology.Order.OrderClosed`: `ContinuousAt.eventually_lt`. `Mathlib.Order.Filter.Finite`:
  `Filter.eventually_all`. `Mathlib.Data.ZMod.Basic`: `ZMod.val_intCast` (`[NeZero n]`).
- `Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar`: `MeasureTheory.Measure.addHaar_submodule` (a
  proper submodule of a finite-dimensional real space is null for an additive Haar measure).
  `Mathlib.MeasureTheory.OuterMeasure.Basic`: `measure_iUnion_null`, `measure_mono_null`.
  `Mathlib.MeasureTheory.OuterMeasure.AE`: `MeasureTheory.ae_iff`.

### From Tau Ceti

Nothing is used. The valid one-dimensional convolution of
`TauCeti/Geometry/Neuromanifold/Convolution/Basic.lean` is related in Scope.

## References

- V. Dumoulin and F. Visin, *A guide to convolution arithmetic for deep learning*,
  arXiv:1603.07285v2 (2018). Relationships 1–6 (pp. 13–15), §4.1 (p. 20), Relationships 8–14 (pp.
  22–26).
- I. Goodfellow, Y. Bengio and A. Courville, *Deep Learning*, MIT Press, 2016; open at
  deeplearningbook.org. Chapter 9, §9.5, Eq. (9.8) (p. 343) and Eqs. (9.11)–(9.13) (p. 351).
- H. Sedghi, V. Gupta and P. M. Long, *The singular values of convolutional layers*, ICLR 2019;
  arXiv:1805.10408v2. §1 (pp. 1–3, footnote 2), Lemma 1, Theorems 2 and 5 (p. 4), Theorem 6 and
  Lemma 7 (p. 5), Theorem 8 (p. 6).
- D. Bertoin, J. Bolte, S. Gerchinovitz and E. Pauwels, *Numerical influence of ReLU′(0) on
  backpropagation*, NeurIPS 2021; arXiv:2106.12915v4. Theorem 1 (§2.2).
- J. Bolte and E. Pauwels, *A mathematical model for automatic differentiation in machine learning*,
  NeurIPS 2020; arXiv:2006.02080v2.
- S. Kakade and J. D. Lee, *Provably correct automatic subdifferentiation for qualified programs*,
  NeurIPS 2018; arXiv:1809.08530v2. §1 (p. 2).
- B. Koonce, *Verified Deep Learning with Lean 4*, repository brettkoonce/lean4-mlir (BSD-3-Clause),
  commit 855ff2a5.
