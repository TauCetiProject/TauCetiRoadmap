import Mathlib

/-!
# Convolution layers: adjoints and spectra

Multi-channel two-dimensional convolution layers in the form used in machine learning
(cross-correlation with stride and zero padding) on arrays indexed by `Fin`, their adjoints
(transposed convolutions) and parameter gradients, the singular values and the operator norm of
multi-channel circular convolution, operator-norm bounds for zero-padded convolution, and max
pooling: its derivative off ties, almost everywhere, and its Lipschitz constants.

This file is not the roadmap; the definitive document is `README.md`. The file states the
headline theorems of the README against the pinned Mathlib API. Every headline theorem is stated
here; none is left out as not statable. The `sorry` proofs are targets, not completed results.
-/

namespace TauCetiRoadmap.ConvolutionLayersAdjointsAndSpectra

open Finset Matrix MeasureTheory

/-! ## Layer 1: the convolution layer, its adjoint and its gradients -/

section Layer1

variable {O C kh kw h w oh ow : ℕ}

/-- §1.1 The zero-extended read of a multi-channel image: the value of channel `c` at the integer
position `(m, n)`, which is `0` outside `0 ≤ m < h`, `0 ≤ n < w`. -/
noncomputable def padRead (x : Fin C → Fin h → Fin w → ℝ) (c : Fin C) (m n : ℤ) : ℝ :=
  if hm : 0 ≤ m ∧ m < h then
    if hn : 0 ≤ n ∧ n < w then x c ⟨m.toNat, by omega⟩ ⟨n.toNat, by omega⟩ else 0
  else 0

/-- §1.1 The convolution layer with stride `s` and zero padding `p` (cross-correlation, as in
machine learning): output channel `o` at position `(i, j)` is
`∑_{c, a, b} W o c a b · x̄ c (s i + a − p) (s j + b − p)`, with `x̄` the zero-extended input.
The output size `oh × ow` is a free parameter. -/
noncomputable def conv2d (s p : ℕ) (W : Fin O → Fin C → Fin kh → Fin kw → ℝ)
    (x : Fin C → Fin h → Fin w → ℝ) : Fin O → Fin oh → Fin ow → ℝ :=
  fun o i j => ∑ c, ∑ a, ∑ b,
    W o c a b * padRead x c ((s : ℤ) * i + a - p) ((s : ℤ) * j + b - p)

/-- §1.1 Zero-upsampling by the stride `s`, read at an integer position: the sum of the entries
`y o i j` with `(s i, s j) = (m, n)` (one entry or none when `s ≥ 1`). -/
noncomputable def upsampleRead (s : ℕ) (y : Fin O → Fin oh → Fin ow → ℝ) (o : Fin O)
    (m n : ℤ) : ℝ :=
  ∑ i : Fin oh, ∑ j : Fin ow, if (s : ℤ) * i = m ∧ (s : ℤ) * j = n then y o i j else 0

/-- §1.1 The transposed convolution: zero-upsample by `s`, pad by `k − 1 − p` (an integer, a
crop when negative), and cross-correlate with the flipped, channel-transposed kernel
`(c, o, a, b) ↦ W o c (kh − 1 − a) (kw − 1 − b)`. -/
noncomputable def convTranspose2d (s p : ℕ) (W : Fin O → Fin C → Fin kh → Fin kw → ℝ)
    (y : Fin O → Fin oh → Fin ow → ℝ) : Fin C → Fin h → Fin w → ℝ :=
  fun c u v => ∑ o, ∑ a, ∑ b, W o c (Fin.rev a) (Fin.rev b) *
    upsampleRead s y o ((u : ℤ) + a - ((kh : ℤ) - 1 - p)) ((v : ℤ) + b - ((kw : ℤ) - 1 - p))

/-- §1.1 The adjoint of the convolution layer is the transposed convolution: for all strides
`s` (including `0`), paddings `p`, kernel, image and output sizes,
`⟨conv2d s p W x, y⟩ = ⟨x, convTranspose2d s p W y⟩`. -/
theorem conv2d_adjoint (s p : ℕ) (W : Fin O → Fin C → Fin kh → Fin kw → ℝ)
    (x : Fin C → Fin h → Fin w → ℝ) (y : Fin O → Fin oh → Fin ow → ℝ) :
    (∑ o, ∑ i, ∑ j, conv2d s p W x o i j * y o i j) =
      ∑ c, ∑ u, ∑ v, x c u v * convTranspose2d s p W y c u v := by
  sorry

/-- §1.2 The kernel gradient: the cross-correlation of the zero-extended input with the
cotangent `g`, read with stride `s`. -/
noncomputable def kernelGrad (s p : ℕ) (x : Fin C → Fin h → Fin w → ℝ)
    (g : Fin O → Fin oh → Fin ow → ℝ) : Fin O → Fin C → Fin kh → Fin kw → ℝ :=
  fun o c a b => ∑ i, ∑ j, g o i j * padRead x c ((s : ℤ) * i + a - p) ((s : ℤ) * j + b - p)

/-- §1.2 The gradient of the layer `(W, β, x) ↦ conv2d s p W x + β` paired with a cotangent `g`:
it is differentiable everywhere, with kernel gradient `kernelGrad s p x g`, bias gradient the
spatial sums of `g`, and input gradient `convTranspose2d s p W g`. -/
theorem fderiv_conv2dLayer (s p : ℕ) (g : Fin O → Fin oh → Fin ow → ℝ)
    (W : Fin O → Fin C → Fin kh → Fin kw → ℝ) (β : Fin O → ℝ)
    (x : Fin C → Fin h → Fin w → ℝ) :
    DifferentiableAt ℝ
        (fun θ : (Fin O → Fin C → Fin kh → Fin kw → ℝ) × (Fin O → ℝ) ×
            (Fin C → Fin h → Fin w → ℝ) =>
          ∑ o, ∑ i, ∑ j, g o i j * (conv2d s p θ.1 θ.2.2 o i j + θ.2.1 o)) (W, β, x) ∧
      ∀ (V : Fin O → Fin C → Fin kh → Fin kw → ℝ) (β' : Fin O → ℝ)
        (ξ : Fin C → Fin h → Fin w → ℝ),
        fderiv ℝ
            (fun θ : (Fin O → Fin C → Fin kh → Fin kw → ℝ) × (Fin O → ℝ) ×
                (Fin C → Fin h → Fin w → ℝ) =>
              ∑ o, ∑ i, ∑ j, g o i j * (conv2d s p θ.1 θ.2.2 o i j + θ.2.1 o))
            (W, β, x) (V, β', ξ) =
          (∑ o, ∑ c, ∑ a, ∑ b, V o c a b * kernelGrad s p x g o c a b) +
            (∑ o, β' o * ∑ i, ∑ j, g o i j) +
            ∑ c, ∑ u, ∑ v, ξ c u v * convTranspose2d s p W g c u v := by
  sorry

/-- §1.3 The flipped, channel-transposed kernel `(c, o, a, b) ↦ W o c (kh − 1 − a) (kw − 1 − b)`. -/
def flipTranspose (W : Fin O → Fin C → Fin kh → Fin kw → ℝ) :
    Fin C → Fin O → Fin kh → Fin kw → ℝ :=
  fun c o a b => W o c (Fin.rev a) (Fin.rev b)

/-- §1.3 Same padding and parity: for a `k × k` kernel, stride `1`, padding `⌊(k − 1)/2⌋` and output
size equal to the input size, the adjoint of every such layer is the same-padded convolution
with the flipped, channel-transposed kernel if and only if `k` is odd (with `k, h, w`, and the
numbers of channels all positive). -/
theorem conv2d_same_adjoint_iff_odd {k : ℕ} (hk : 0 < k) (hh : 0 < h) (hw : 0 < w)
    (hO : 0 < O) (hC : 0 < C) :
    (∀ (W : Fin O → Fin C → Fin k → Fin k → ℝ) (x : Fin C → Fin h → Fin w → ℝ)
        (y : Fin O → Fin h → Fin w → ℝ),
        (∑ o, ∑ i, ∑ j, conv2d 1 ((k - 1) / 2) W x o i j * y o i j) =
          ∑ c, ∑ u, ∑ v, x c u v * conv2d 1 ((k - 1) / 2) (flipTranspose W) y c u v) ↔
      Odd k := by
  sorry

end Layer1

/-! ## Layer 2: circular convolution and its spectrum -/

section Layer2

variable {O C n n' : ℕ}

/-- §2.1 The matrix of the multi-channel circular convolution (cross-correlation) on the torus
`ZMod n × ZMod n'` with kernel `K`: the entry in row `(o, (r, t))` and column `(c, (r', t'))` is
`K o c (r' − r) (t' − t)`. -/
def circularConvMatrix (K : Fin O → Fin C → ZMod n → ZMod n' → ℝ) :
    Matrix (Fin O × (ZMod n × ZMod n')) (Fin C × (ZMod n × ZMod n')) ℝ :=
  fun r c => K r.1 c.1 (c.2.1 - r.2.1) (c.2.2 - r.2.2)

/-- §2.1 The symbol of the kernel at the frequency `(u, v)`: the `O × C` complex matrix with
entries `∑_{p, q} K o c p q · e(u p / n) · e(v q / n')`, where `e(t) = exp(2πi t)`. -/
noncomputable def convSymbol [NeZero n] [NeZero n'] (K : Fin O → Fin C → ZMod n → ZMod n' → ℝ)
    (u : ZMod n) (v : ZMod n') : Matrix (Fin O) (Fin C) ℂ :=
  fun o c => ∑ p : ZMod n, ∑ q : ZMod n',
    (K o c p q : ℂ) * ZMod.stdAddChar (u * p) * ZMod.stdAddChar (v * q)

/-- §2.1 The two-dimensional Fourier matrix on `ZMod n × ZMod n'`: the column of the frequency
`(u, v)` is the character `(r, t) ↦ e(u r / n) e(v t / n')`. -/
noncomputable def fourierMatrix2 (n n' : ℕ) [NeZero n] [NeZero n'] :
    Matrix (ZMod n × ZMod n') (ZMod n × ZMod n') ℂ :=
  fun r f => ZMod.stdAddChar (f.1 * r.1) * ZMod.stdAddChar (f.2 * r.2)

/-- §2.1 Block diagonalization: the Fourier matrix intertwines the circular convolution with the
block-diagonal matrix of its symbols, `M (1 ⊗ F) = (1 ⊗ F) diag(P(u, v))`. -/
theorem circularConvMatrix_mul_kronecker_fourier [NeZero n] [NeZero n']
    (K : Fin O → Fin C → ZMod n → ZMod n' → ℝ) :
    (circularConvMatrix K).map (algebraMap ℝ ℂ) *
        kroneckerMap (· * ·) (1 : Matrix (Fin C) (Fin C) ℂ) (fourierMatrix2 n n') =
      kroneckerMap (· * ·) (1 : Matrix (Fin O) (Fin O) ℂ) (fourierMatrix2 n n') *
        blockDiagonal (fun f : ZMod n × ZMod n' => convSymbol K f.1 f.2) := by
  sorry

/-- §2.2 The singular values (Sedghi–Gupta–Long, Theorem 6): the characteristic polynomial of
`Mᵀ M` is the product over all frequencies of the characteristic polynomials of
`P(u, v)ᴴ P(u, v)`. -/
theorem charpoly_transpose_mul_circularConvMatrix [NeZero n] [NeZero n']
    (K : Fin O → Fin C → ZMod n → ZMod n' → ℝ) :
    ((circularConvMatrix K)ᵀ * circularConvMatrix K).charpoly.map (algebraMap ℝ ℂ) =
      ∏ f : ZMod n × ZMod n', ((convSymbol K f.1 f.2)ᴴ * convSymbol K f.1 f.2).charpoly := by
  sorry

open scoped Matrix.Norms.L2Operator in
/-- §2.3 The operator norm: the `ℓ²` operator norm of the circular convolution is the largest
`ℓ²` operator norm of its symbols. -/
theorem l2_opNorm_circularConvMatrix [NeZero n] [NeZero n']
    (K : Fin O → Fin C → ZMod n → ZMod n' → ℝ) :
    ‖circularConvMatrix K‖ =
      univ.sup' univ_nonempty (fun f : ZMod n × ZMod n' => ‖convSymbol K f.1 f.2‖) := by
  sorry

end Layer2

/-! ## Layer 3: norms of zero-padded convolution layers -/

section Layer3

variable {O C kh kw h w oh ow n n' : ℕ}

/-- §3.1 The `ℓ∞` operator norm: for every input, `‖conv2d s p W x‖ ≤ L ‖x‖` in the sup norms, with
`L = max_o ∑_{c, a, b} |W o c a b|`; and `L` is attained by an input of norm at most `1` when some
output row and some output column see the whole kernel inside the image. -/
theorem norm_conv2d_le_and_attained (s p : ℕ) (W : Fin O → Fin C → Fin kh → Fin kw → ℝ) :
    (∀ x : Fin C → Fin h → Fin w → ℝ,
        ‖(conv2d s p W x : Fin O → Fin oh → Fin ow → ℝ)‖ ≤
          (⨆ o, ∑ c, ∑ a, ∑ b, |W o c a b|) * ‖x‖) ∧
      ((∃ i : Fin oh, p ≤ s * (i : ℕ) ∧ s * (i : ℕ) + kh ≤ h + p) →
        (∃ j : Fin ow, p ≤ s * (j : ℕ) ∧ s * (j : ℕ) + kw ≤ w + p) →
        ∃ x : Fin C → Fin h → Fin w → ℝ, ‖x‖ ≤ 1 ∧
          ‖(conv2d s p W x : Fin O → Fin oh → Fin ow → ℝ)‖ = ⨆ o, ∑ c, ∑ a, ∑ b, |W o c a b|) := by
  sorry

/-- §3.2 The kernel `W` placed on the torus `ZMod n × ZMod n'` at the offsets `(a mod n, b mod n')`
(entries landing on the same point are added). -/
def embedKernel (n n' : ℕ) (W : Fin O → Fin C → Fin kh → Fin kw → ℝ) :
    Fin O → Fin C → ZMod n → ZMod n' → ℝ :=
  fun o c r t => ∑ a : Fin kh, ∑ b : Fin kw,
    if ((a : ℕ) : ZMod n) = r ∧ ((b : ℕ) : ZMod n') = t then W o c a b else 0

open scoped Matrix.Norms.L2Operator in
/-- §3.2 A zero-padded convolution layer with stride `s ≥ 1`, any padding and any output size is
bounded in `ℓ²` by the largest symbol norm of its kernel on any torus of size at least
`(h + kh − 1) × (w + kw − 1)`. -/
theorem sum_sq_conv2d_le [NeZero n] [NeZero n'] (s p : ℕ) (hs : 1 ≤ s) (hn : h + kh ≤ n + 1)
    (hn' : w + kw ≤ n' + 1) (W : Fin O → Fin C → Fin kh → Fin kw → ℝ)
    (x : Fin C → Fin h → Fin w → ℝ) :
    (∑ o, ∑ i, ∑ j, (conv2d s p W x : Fin O → Fin oh → Fin ow → ℝ) o i j ^ 2) ≤
      (univ.sup' univ_nonempty
          (fun f : ZMod n × ZMod n' => ‖convSymbol (embedKernel n n' W) f.1 f.2‖)) ^ 2 *
        ∑ c, ∑ u, ∑ v, x c u v ^ 2 := by
  sorry

end Layer3

/-! ## Layer 4: max pooling -/

section Layer4

variable {ι κ : Type*}

/-- §4.1 Max pooling over a family of windows `S k ⊆ ι`: the maximum of `x` over `S k`, and `0`
for an empty window. -/
noncomputable def maxPool (S : κ → Finset ι) (x : ι → ℝ) : κ → ℝ :=
  fun k => if hk : (S k).Nonempty then (S k).sup' hk x else 0

/-- §4.1 The selection map of a choice `σ` of one position per window: `y ↦ (k ↦ y (σ k))` on
nonempty windows, `0` on empty ones. -/
noncomputable def poolSelection [Fintype ι] (S : κ → Finset ι) (σ : κ → ι) :
    (ι → ℝ) →L[ℝ] (κ → ℝ) :=
  ContinuousLinearMap.pi fun k =>
    if (S k).Nonempty then ContinuousLinearMap.proj (σ k) else 0

/-- §4.1 Off ties, max pooling is differentiable with the selection Jacobian: if `σ k` is the
unique maximizer of `x` on every nonempty window `S k`, the derivative at `x` is
`poolSelection S σ`. -/
theorem hasFDerivAt_maxPool [Fintype ι] [Fintype κ] (S : κ → Finset ι) (x : ι → ℝ)
    (σ : κ → ι) (hσ : ∀ k, (S k).Nonempty → σ k ∈ S k ∧ ∀ i ∈ S k, i ≠ σ k → x i < x (σ k)) :
    HasFDerivAt (maxPool S) (poolSelection S σ) x := by
  sorry

/-- §4.2 Every tie-breaking rule gives the derivative almost everywhere: if `σ x k` is a maximizer
of `x` on each nonempty window, then for Lebesgue-almost every `x` the selection map of `σ x` is
the derivative of max pooling at `x`. -/
theorem ae_hasFDerivAt_maxPool [Fintype ι] [Fintype κ] (S : κ → Finset ι)
    (σ : (ι → ℝ) → κ → ι)
    (hσ : ∀ x k, (S k).Nonempty → σ x k ∈ S k ∧ ∀ i ∈ S k, x i ≤ x (σ x k)) :
    ∀ᵐ x ∂(volume : Measure (ι → ℝ)), HasFDerivAt (maxPool S) (poolSelection S (σ x)) x := by
  sorry

/-- §4.3 Lipschitz constants of max pooling: it is `1`-Lipschitz for the sup norms, and the
least constant `L ≥ 0` with `∑_k (maxPool x − maxPool y)_k² ≤ L ∑_i (x − y)_i²` is the largest
number `q` of windows containing one position. -/
theorem lipschitz_maxPool [Fintype ι] [DecidableEq ι] [Fintype κ] (S : κ → Finset ι) :
    LipschitzWith 1 (maxPool S) ∧
      IsLeast {L : ℝ | 0 ≤ L ∧ ∀ x y : ι → ℝ,
          (∑ k, (maxPool S x k - maxPool S y k) ^ 2) ≤ L * ∑ i, (x i - y i) ^ 2}
        ((univ.sup fun i => (univ.filter fun k => i ∈ S k).card : ℕ) : ℝ) := by
  sorry

end Layer4

end TauCetiRoadmap.ConvolutionLayersAdjointsAndSpectra
