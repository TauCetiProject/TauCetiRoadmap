# Roadmap: deep linear networks

**Summary.** A deep linear network of depth `L` with widths `d₀, …, d_L` maps a weight tuple
`w = (W₁, …, W_L)`, with `Wᵢ` a real `dᵢ × dᵢ₋₁` matrix, to its end-to-end matrix
`W = W_L ⋯ W₁`. For a loss `f` on `d_L × d₀` matrices the network loss is `F(w) = f(W)`. It is not
convex in general, and the question is which features of `f` survive the factorisation.
Gradients are taken for the Frobenius inner product; "no bottleneck" means `dᵢ ≥ min(d₀, d_L)`
for every `i`.

- *Local minima.* Without a bottleneck, in positive depth, at a local minimum of `F` the gradient
  of `f` at `W` vanishes whenever `f` is differentiable there; so for convex differentiable `f`
  every local minimum of `F` is global. Differentiability cannot be dropped: a convex Lipschitz
  loss already has a spurious local minimum for the widths `1, 1, 2`.
- *The square loss* `½‖WX − Y‖²`. A critical point whose end-to-end matrix has rank
  `min(d₀, d_L)` is a global minimum, for any data. Without a bottleneck and with `YXᵀ` of rank
  `min(d₀, d_L)`, a point of smaller rank is not a local minimum; and in positive depth with
  positive widths and `X ≠ 0` there is no local maximum. Under the hypotheses of the second
  statement a critical point is therefore a global minimum exactly when `W` has full rank, and is
  a saddle otherwise.
- *Residual networks.* For `E = (I + A_ℓ) ⋯ (I + A₁) − R`, a matrix `Σ ⪰ μI` with `μ ≥ 0` and
  blocks of operator norm at most `τ ∈ [0, 1]`, the sum of the squared partial gradients of
  `tr(EΣEᵀ)` is at least `4ℓ(1 − τ)^(2ℓ−2) μ tr(EΣEᵀ)`. A positive definite `R` with
  `e^(−γ)I ⪯ R ⪯ e^γ I` and `γ ≤ ℓ` is such a product with symmetric blocks of norm at most
  `3γ/ℓ`.
- *Balanced flows.* If `f` is differentiable and `Wᵢ₊₁ᵀWᵢ₊₁ = WᵢWᵢᵀ` at one time of a gradient
  flow of `F` on an interval, then at every time of the interval
  `Ẇ = −Σᵢ (WWᵀ)^((L−i)/L) ∇f(W) (WᵀW)^((i−1)/L)`, a sum over `i = 1, …, L`, with the zeroth
  power the identity.

The network and its weight products are Tau Ceti's linear perceptrons from the Neuromanifolds
roadmap; the Frobenius inner product and the functional calculus of Hermitian matrices come from
Tau Ceti and Mathlib. LinearAutoencodersAndPCA treats the two-layer autoencoder of any hidden
width, a neighbour of Layer 2.

Layer 1 proves the local-minimum theorem and its sharpness, Layer 2 the square loss, Layer 3 the
residual parametrisation, Layer 4 the balanced Gram identities and the end-to-end dynamics.

## Conventions

- **Network.** Depth `L ≥ 0`, widths `d : Fin (L + 1) → ℕ`, the network Tau Ceti's
  `TauCeti.Neuromanifold.MLPSpec.linear d` over `ℝ`. A weight tuple `w` has entries `w j`,
  `j : Fin L`; in prose `Wᵢ` is `w (i − 1)`, a `dᵢ × dᵢ₋₁` matrix, for `1 ≤ i ≤ L`.
- **Products.** `Pᵢ = Wᵢ ⋯ W₁` (Tau Ceti's `MLPSpec.weightProduct` at layer `i`, `P₀ = I`) and
  `Sᵢ = W_L ⋯ Wᵢ₊₁` (`suffixProduct`, `S_L = I`), for `0 ≤ i ≤ L`; the end-to-end matrix is
  `W = P_L` (`endToEnd`), and `W = Sᵢ Pᵢ` for every `i`. In depth `0` the end-to-end matrix is the
  identity and `F` is constant.
- **Losses.** For `f` on `d_L × d₀` matrices, `F = networkLoss d f`, `F(w) = f(W)`. The square
  loss is `squareLoss X Y Q = ½ Σᵢ Σₜ ((QX − Y)ᵢₜ)²` with data `X` (`d₀ × m`) and targets `Y`
  (`d_L × m`), any `m ≥ 0`; no rank or invertibility hypothesis is standing.
- **Norms and gradients.** Matrices carry the Frobenius norm and the Frobenius inner product
  `⟨A, B⟩ = Σ AᵢⱼBᵢⱼ` (scoped instances of Mathlib and Tau Ceti); `∇f(A)` is the gradient for it,
  which is `0` when `f` is not differentiable at `A`, so differentiability is always a hypothesis.
  Weight tuples carry the product topology and norm; local extrema are Mathlib's `IsLocalMin` and
  `IsLocalMax`, global minima `IsMinOn F univ`. A critical point is a `w` at which `F` has
  derivative `0`; a saddle is a critical point that is neither a local minimum nor a local maximum.
- **Partial gradients.** For a function `F` of a tuple, `∇ⱼF(w)` (`partialGradient`) is the
  gradient of `B ↦ F(w with entry j replaced by B)` at `w j`.
- **Order and powers.** For square `A, B`, `A ⪯ B` means that `B − A` is positive semidefinite;
  for `τ ≥ 0`, "operator norm at most `τ`" is written `AᵀA ⪯ τ²I`. For positive semidefinite `M`
  and real `r`, `M^r` is `cfc (fun x => x ^ r) M`, Mathlib's continuous functional calculus with the
  real power; since `0^0 = 1` for that power, `M⁰ = I` even when `M` is singular, and for `r > 0`
  the kernel of `M` is the kernel of `M^r`. In exponents `i/L` is real division, `0` when `L = 0`.
- **Residual networks.** For `n × n` matrices `A₁, …, A_ℓ` (indexed by `Fin ℓ`, `ℓ ≥ 0`), the
  residual product is `(I + A_ℓ) ⋯ (I + A₁)` (`residualProduct`, the identity for `ℓ = 0`) and the
  residual loss is `tr(EΣEᵀ)` with `E` the residual product minus `R` (`residualLoss R Σ`).
- **Balance and flows.** `w` is balanced (`IsLayerBalanced`) if `Wᵢ₊₁ᵀWᵢ₊₁ = WᵢWᵢᵀ` for
  `1 ≤ i < L`. A curve `t ↦ w(t)` is a gradient flow of `F` on `I ⊆ ℝ` (`IsGradientFlowOn`) if at
  every `t ∈ I` each layer has derivative `−∇ⱼF(w(t))`; `I` is order-connected in Layer 4.

## Layer 1: local minima for a differentiable loss

### 1.1 Local minima are critical for the loss of the product

Prove (`gradient_eq_zero_of_isLocalMin`) that if `L ≥ 1`, `dᵢ ≥ min(d₀, d_L)` for every `i`, `f`
is differentiable at `W` and `w` is a local minimum of `F`, then `∇f(W) = 0` (Laurent–von Brecht,
Theorem 3, §2).

- Consequence, LvB's Theorem 1: if moreover `f` is convex, `W` minimises `f` and `w` minimises
  `F`, since a convex function is minimised where its gradient vanishes.
- If `f` is differentiable at `W`, then at every tuple with end-to-end matrix `W` the partial
  gradient of `F` in layer `i` is `Sᵢᵀ ∇f(W) Pᵢ₋₁ᵀ`, by the chain rule through `B ↦ Sᵢ B Pᵢ₋₁`.

*Needs:* Mathlib `IsLocalMin.hasFDerivAt_eq_zero`, `gradient`, `Matrix.rank_mul_le_left`,
`Matrix.rank_mul_le_right`; Tau Ceti `Matrix.frobeniusInnerProductSpace`,
`TauCeti.Neuromanifold.MLPSpec.weightProduct_succ`.

**Checks.**

- The bottleneck cannot be allowed, even for a convex quadratic loss. Take `d = (2, 1, 2)` and
  `f(A) = Σᵢⱼ cᵢⱼ (Aᵢⱼ − δᵢⱼ)²` with `c = [[1, 4], [4, 2]]`. At `W₁ = (1, 0)`, `W₂ = (1, 0)ᵀ` the
  product is `e₁e₁ᵀ` and `F = 2`, while `F = 1` at the product `e₂e₂ᵀ`, and `1` is the least value
  of `f` on matrices of rank at most one. Writing `W₁ = (p, q)`, `W₂ = (r, s)ᵀ`, exactly
  `F − 2 = (rp − 1)² + 4r²q² + 4s²p² + 2s²q² − 4sq`, and with `a = rq`, `b = sp` the last four
  terms are at least `4a² + 4b² − 4|ab|/(rp) ≥ 0` once `rp ≥ 1/2`: a local minimum that is not
  global. Here `d₁ = 1 < 2 = min(d₀, d₂)`, and `∇f(e₁e₁ᵀ)` has `(2, 2)` entry `−4`.
- Critical points are not enough: for `L = 3`, all widths `1` and `f(a) = −a`, every partial
  gradient vanishes at the zero tuple, but `F(t, t, t) = −t³`, so it is not a local minimum, and
  `∇f(0) = −1`.
- Depth `0` is excluded: for `L = 0`, `d₀ = 1` and `f(a) = a`, `F` is constant, so the empty tuple
  is a local minimum, but `∇f(1) = 1`.

Route (Proved here, after LvB). By transposition (`B ↦ f(Bᵀ)` and the reversed tuple of
transposes) assume `d₀ ≤ d_L`, so every `dᵢ ≥ d₀`. Write `G = ∇f(W)` and choose `ε` with `F ≥ F(w)`
on the `ε`-box around `w`. Any tuple `w̃` within `ε/2` of `w` with the same end-to-end matrix is
again a local minimum, so at `w̃` every partial gradient `S̃ᵢᵀ G P̃ᵢ₋₁ᵀ` vanishes.
If `P_{L−1}` is injective, the last one gives `G P_{L−1}ᵀ = 0`, hence `G = 0`. Otherwise let `k`
be the least index with `ker Pₖ ≠ 0` (the kernels grow with `i`). For `i ≥ k`, `Pᵢ` has rank below
`d₀ ≤ dᵢ`, so a unit `uᵢ` has `uᵢᵀPᵢ = 0`. Put `W̃ᵢ = Wᵢ` for `i ≤ k` and
`W̃ᵢ = Wᵢ + δᵢvᵢuᵢ₋₁ᵀ` for `i > k`, with unit `vᵢ` and `0 ≤ δᵢ ≤ ε/2`: by induction `P̃ᵢ = Pᵢ`
for `i ≥ k`, so the end-to-end matrix is unchanged. The partial gradient in layer `k`, with
`Pₖ₋₁` injective (or `k = 1`), gives `Gᵀ W̃_L ⋯ W̃ₖ₊₁ = 0` for every admissible choice. Comparing
`δₖ₊₁ > 0` with `δₖ₊₁ = 0` and multiplying by `uₖ` gives `Gᵀ W̃_L ⋯ W̃ₖ₊₂ vₖ₊₁ = 0` for every unit
`vₖ₊₁`, so `Gᵀ W̃_L ⋯ W̃ₖ₊₂ = 0`; repeating up to layer `L` gives `G = 0`.

### 1.2 Differentiability cannot be dropped

Prove (`exists_convexOn_isLocalMin_not_isMinOn`) that for `d = (1, 1, 2)` there are a convex
Lipschitz `f` on `2 × 1` matrices and a local minimum of `F` that is not a global minimum
(Laurent–von Brecht, Theorem 2, §3).

*Needs:* Mathlib `ConvexOn`, `LipschitzWith`, `IsLocalMin`, `IsMinOn`.

**Checks.**

- With `f(x, y) = |x| + max(1 − y, 0) − 1` and `w = (0, (1, 0)ᵀ)`: `F(w) = f(0, 0) = 0`, while
  `W₁ = 1`, `W₂ = (0, 1)ᵀ` gives `f(0, 1) = −1`.
- The widths `1, 1, 2` have no bottleneck (`min(d₀, d₂) = 1`), so 1.1 fails only through
  differentiability: `f` has no gradient at `(0, 0)`.

Route (Proved here). `f` is a sum of convex functions and is `2`-Lipschitz. If `|W₁| ≤ 1/4` and
`W₂` is within `1/4` of `(1, 0)ᵀ` entrywise, the product `(x, y)` has `|y| ≤ |x|/3` and `|y| < 1`,
so `f(x, y) = |x| − y ≥ 2|x|/3 ≥ 0 = F(w)`.

### Dependencies

1.1 and 1.2 use only the conventions; 1.2 shows a hypothesis of 1.1 to be needed and does not use
it.

## Layer 2: the square loss

### 2.1 Critical points of full rank are global minima

Prove (`isMinOn_of_hasFDerivAt_of_rank_eq`) that if `F` is the network square loss for data `X`,
`Y` and `w` is a critical point whose end-to-end matrix has rank `min(d₀, d_L)`, then `w` is a
global minimum of `F` (Yun–Sra–Jadbabaie, Theorem 2.1, first half, Proposition 3.4; their full-rank
hypotheses on `XXᵀ` and `YXᵀ` are not used, and the statement here holds for all data).

- With `L₀ = squareLoss X Y` and `M = (WX − Y)Xᵀ`, the square loss satisfies exactly
  `L₀(Q) − L₀(W) = ⟨M, Q − W⟩ + ½‖(Q − W)X‖²`, so `∇L₀(W) = M`.

*Needs:* §1.1; Mathlib `HasFDerivAt`, `Matrix.rank_mul_le_left`, `Matrix.rank_mul_le_right`.

**Checks.**

- `d = (1, 1, 1)`, `X = Y = (1)`: `F(a, b) = ½(ab − 1)²` has partial derivatives
  `(b(ab − 1), a(ab − 1))`; the critical points with `ab = 1` have rank `1` and value `0`, the
  least value, while the critical point `(0, 0)` has rank `0` and value `½`: the rank hypothesis
  is needed.

Route (Proved here). For `L = 0`, `F` is constant. For `L ≥ 1`, by the expansion and 1.1's partial
gradients, the partial gradient in layer `i` is `Sᵢᵀ M Pᵢ₋₁ᵀ`, and all vanish. If `d_L ≤ d₀`,
`W = S₁W₁` forces `rank S₁ = d_L`, so `S₁ᵀ` is injective and `M = 0` from layer `1`. If
`d₀ ≤ d_L`, `W = W_L P_{L−1}` forces `rank P_{L−1} = d₀`, so `P_{L−1}ᵀ` is onto and `M = 0` from
layer `L`. Then `F(w′) − F(w) = ½‖(W′ − W)X‖² ≥ 0` for every `w′`.

### 2.2 No local maximum

Prove (`not_isLocalMax_networkLoss_squareLoss`) that if `L ≥ 1`, every `dᵢ ≥ 1` and `X ≠ 0`,
the network square loss has no local maximum. (Yun–Sra–Jadbabaie, Lemma B.1, for critical points
with `d₀ < d_L` and with `XXᵀ` and `YXᵀ` of full rank; the statement for every point and every `Y`
is proved here.)

*Needs:* Mathlib `IsLocalMax`.

**Checks.**

- `d = (1, 1, 1)`, `X = Y = (1)`: at `(0, 0)` the value is `½`, and along `(t, −t)` it is
  `½(t² + 1)² > ½` for `t ≠ 0`.
- Each hypothesis is needed: for `L = 0`, for a zero width, or for `X = 0`, `F` is constant and
  every point is a local maximum.

Route (Proved here). If `WX ≠ 0`, scaling `W₁` by `s` gives `s ↦ ½‖sWX − Y‖²`, a quadratic with
positive leading coefficient, which has no local maximum at `s = 1`. If `WX = 0`, then
`F(w′) − F(w) = ½‖W′X‖² − ⟨W′X, Y⟩`. For any directions `Δᵢ`, the matrix `W′X` at `w′ = w + (tᵢΔᵢ)ᵢ`
is a polynomial `Σ_S C_S ∏_(i∈S) tᵢ` over subsets `S` of the layers, affine in each `tᵢ`, with
matrix coefficients and `C_∅ = WX = 0`. If for some directions some `C_S ≠ 0`, take `S` minimal for
inclusion, set `tᵢ = 0` off `S` and `tᵢ = ±ε` on `S` with product of signs `σ`: then
`W′X = σε^|S| C_S` and `F(w′) − F(w) = ½ε^(2|S|)‖C_S‖² − σε^|S|⟨C_S, Y⟩`, which is positive for
every `ε > 0` once `σ⟨C_S, Y⟩ ≤ 0`; so `w` is not a local maximum. Otherwise, for every choice of
the `Δᵢ`, every `C_S` vanishes, and `W′X = 0` for every tuple `w′` (take `Δᵢ = w′ᵢ − wᵢ`, `tᵢ = 1`).
But positive widths realise every rank-one `uvᵀ` as an end-to-end matrix (`W₁ = e₁vᵀ`, middle layers
`e₁e₁ᵀ`, `W_L = ue₁ᵀ`; `W₁ = uvᵀ` when `L = 1`), and `uvᵀX ≠ 0` for some `u`, `v` since `X ≠ 0`.

### 2.3 Points of deficient rank are not local minima

Prove (`not_isLocalMin_of_rank_lt`) that if `dᵢ ≥ min(d₀, d_L)` for every `i` and `YXᵀ` has rank
`min(d₀, d_L)`, then no `w` whose end-to-end matrix has smaller rank is a local minimum of the
network square loss (Yun–Sra–Jadbabaie, Theorem 2.1, second half, without their hypothesis on
`XXᵀ` and without assuming `w` critical).

- With 2.1 and 2.2: under these hypotheses a critical point is a global minimum exactly when its
  end-to-end matrix has rank `min(d₀, d_L)`, and is a saddle otherwise.

*Needs:* §1.1, §2.1; Mathlib `IsLocalMin`, `Matrix.rank_mul_le_left`.

**Checks.**

- `d = (1, 1, 1)`, `X = Y = (1)`: along `(t, t)` the value at `(0, 0)` drops to `½(t² − 1)²`.
- The bottleneck is excluded: for `d = (2, 1, 2)` and `X = Y = I`, the product `e₁e₁ᵀ` of rank
  `1 < 2` gives `½`, the least value over rank at most one, so it is a global minimum.
- The rank of `YXᵀ` is needed: for `d = (1, 1, 1)`, `X = (1)` and `Y = 0` the zero tuple is a
  global minimum, of rank `0 < 1`.

Route (Proved here). In depth `0`, `W = I` has rank `d₀ = min(d₀, d_L)`, so assume `L ≥ 1`. At a
local minimum 1.1 applies to the differentiable square loss, so `∇L₀(W) = (WX − Y)Xᵀ = 0` by the
expansion of 2.1. Then `WXXᵀ = YXᵀ`, and `rank YXᵀ ≤ rank W` contradicts the hypotheses.

### Dependencies

2.1 uses §1.1 (partial gradients); 2.2 uses only the conventions; 2.3 uses §1.1 and §2.1.

## Layer 3: linear residual networks

### 3.1 Gradient domination near the identity

Prove (`mul_residualLoss_le_sum_norm_partialGradient_sq`) that if `μ ≥ 0`, `Σ − μI ⪰ 0`,
`0 ≤ τ ≤ 1` and `AᵢᵀAᵢ ⪯ τ²I` for every `i`, then
`4ℓ(1 − τ)^(2ℓ−2) μ tr(EΣEᵀ) ≤ Σᵢ ‖∇ᵢ tr(EΣEᵀ)‖²` (Hardt–Ma, Theorem 2.2 and inequality (2.3),
stated there for `τ < 1` and the population risk, which is `tr(EΣEᵀ)` plus a constant by their
Claim 2.3).

- Consequence: if `ℓ ≥ 1`, `μ > 0`, `τ < 1` and every partial gradient vanishes, then
  `tr(EΣEᵀ) = 0`, the least value: inside the region every critical point is a global minimum.
- For symmetric `Σ` the partial gradient is `∇ᵢ = 2 Sᵢᵀ EΣ Pᵢᵀ`, where in this layer
  `Sᵢ = (I + A_ℓ) ⋯ (I + Aᵢ₊₁)` and `Pᵢ = (I + Aᵢ₋₁) ⋯ (I + A₁)` (Hardt–Ma, Lemma 2.4).

*Needs:* Tau Ceti `Matrix.frobeniusInnerProductSpace`; Mathlib `Matrix.PosSemidef`, `gradient`,
`cfc`.

**Checks.**

- `ℓ = 2`, `n = 1`, `R = 0`, `A₁ = A₂ = 1/2`, `τ = 1/2`, `Σ = μ = 1`: the loss is `81/16`, the
  partial gradients are `27/4` each, their squares sum to `729/8 ≥ 81/8`, the bound.
- `τ ≤ 1` is needed: `n = 1`, `ℓ = 2`, `A₁ = A₂ = −1`, `R = 1`, `Σ = μ = 1`, `τ = 2`: both
  partial gradients are `0`, the loss is `1` and the bound is `8`.
- `τ ≥ 0` is needed: `n = 1`, `ℓ = 2`, `A₁ = A₂ = −1/2`, `R = 0`, `Σ = μ = 1`, `τ = −1/2`: the
  partial gradients are `1/4` each, their squares sum to `1/8`, below the value `9/8` of the bound.

Route (Proved here, after Hardt–Ma). `Σ` is symmetric, and the gradient formula comes from
`E(Aᵢ + H) = E + Sᵢ H Pᵢ`. From `AᵀA ⪯ τ²I`, `‖Ax‖ ≤ τ‖x‖` and `‖Aᵀx‖ ≤ τ‖x‖`, so `I + Aⱼ` and its
transpose stretch no vector by less than `1 − τ`; hence `‖Sᵢᵀ Z Pᵢᵀ‖ ≥ (1 − τ)^(ℓ−1) ‖Z‖`, applied
column by column and row by row. So `‖∇ᵢ‖² ≥ 4(1 − τ)^(2ℓ−2) ‖EΣ‖²`, and
`‖EΣ‖² = tr(EΣ²Eᵀ) ≥ μ tr(EΣEᵀ)` because `Σ² − μΣ = Σ^(1/2)(Σ − μI)Σ^(1/2) ⪰ 0`. Sum over the `ℓ`
indices; for `ℓ = 0` both sides are `0`.

### 3.2 A positive definite matrix as a short residual product

Prove (`exists_residualProduct_eq_of_posDef`) that if `R` is positive definite with
`e^(−γ)I ⪯ R ⪯ e^γ I` and `γ ≤ ℓ`, then `R = (I + A_ℓ) ⋯ (I + A₁)` with every `Aᵢ` symmetric and
`−(3γ/ℓ)I ⪯ Aᵢ ⪯ (3γ/ℓ)I` (Hardt–Ma, Theorem 2.1, the positive semidefinite case of Appendix A.1,
stated there with `ℓ ≥ 3γ`).

*Needs:* Mathlib `Matrix.PosDef`, `cfc`, `cfc_pow`, `cfc_comp`, `Real.exp`.

**Checks.**

- `R = diag(4, 1)`, `ℓ = 2`, `γ = log 4`: `R^(1/2) = diag(2, 1)`, each `Aᵢ = diag(1, 0)`, and
  `1 ≤ 3 log 4 / 2`, which holds because `e^(2/3) < 4`.
- `γ ≤ ℓ` is needed: for `n = ℓ = 1` and `R = e³` (`γ = 3`) the only choice is `A₁ = e³ − 1`,
  above `9 = 3γ/ℓ`.

Route (Proved here, after Hardt–Ma). For `ℓ = 0` the hypotheses force `R = I` (or `n = 0`). For
`ℓ ≥ 1` put every `Aᵢ = R^(1/ℓ) − I`, symmetric. Then the residual product is
`(R^(1/ℓ))^ℓ = R` by the functional calculus, since the spectrum of `R` lies in `(0, ∞)`. The
eigenvalues `z` of `R` satisfy `|log z| ≤ γ`, so those of `Aᵢ` are `e^x − 1` with
`|x| = |log z|/ℓ ≤ 1`, and `|e^x − 1| ≤ (e − 1)|x| ≤ 3γ/ℓ`.

### Dependencies

3.1 and 3.2 use only the conventions and are independent of each other and of Layers 1–2.

## Layer 4: balanced weights and the end-to-end dynamics

### 4.1 Gram matrices of a balanced tuple

Prove (`gram_eq_cfc_of_isLayerBalanced`) that for a balanced `w` and every `0 ≤ i ≤ L`,
`PᵢᵀPᵢ = (WᵀW)^(i/L)` and `SᵢSᵢᵀ = (WWᵀ)^((L−i)/L)`, with the zeroth power the identity
(Arora–Cohen–Hazan, equations (23)–(24) in the proof of Theorem 1, Appendix A.1, by singular value
decompositions of all layers; the route below uses integer powers instead).

- Integer form: `PᵢᵀPᵢ = (W₁ᵀW₁)^i` and `WᵀW = (W₁ᵀW₁)^L`, so `W₁ᵀW₁ = (WᵀW)^(1/L)` for `L ≥ 1`;
  symmetrically `SᵢSᵢᵀ = (W_LW_Lᵀ)^(L−i)`.

*Needs:* Mathlib `cfc`, `cfc_comp`, `cfc_pow`, `cfc_id`; Tau Ceti
`TauCeti.Neuromanifold.MLPSpec.weightProduct_succ`.

**Checks.**

- `d = (1, 2, 1)`, `W₁ = (c, 0)ᵀ`, `W₂ = (c, 0)`: balanced (`W₂ᵀW₂ = W₁W₁ᵀ = diag(c², 0)`),
  `W = c²` and `W₁ᵀW₁ = c² = (c⁴)^(1/2)`.
- Balance is needed: `W₁ = (1, 0)ᵀ`, `W₂ = (2, 0)` gives `W = 2` and `W₁ᵀW₁ = 1 ≠ 2 = (W²)^(1/2)`.
- The zeroth power: for `L = 2`, `W₁ = W₂ = diag(1, 0)` (balanced), `P₀ᵀP₀ = I`, whereas the
  projection onto the support of `WᵀW = diag(1, 0)` is `diag(1, 0)`.

Route (Proved here). By induction on `i ≥ 1`,
`Pᵢᵀ(WᵢWᵢᵀ)^k Pᵢ = (W₁ᵀW₁)^(i+k)` for every `k ≥ 0`: the step rewrites
`Wᵢ₊₁ᵀ(Wᵢ₊₁Wᵢ₊₁ᵀ)^k Wᵢ₊₁ = (Wᵢ₊₁ᵀWᵢ₊₁)^(k+1) = (WᵢWᵢᵀ)^(k+1)` by balance. With `C = W₁ᵀW₁ ⪰ 0`,
`(C^L)^(i/L) = C^i` by the functional calculus, because `(x^L)^(i/L) = x^i` for `x ≥ 0`, including
`0^0 = 1`. The suffix statement is the prefix statement for the balanced tuple
`(W_Lᵀ, …, W₁ᵀ)`, whose prefix of length `L − i` is `Sᵢᵀ`. Depth `0` and `i = 0` give `I = I`.

### 4.2 The end-to-end dynamics

Prove (`hasDerivAt_endToEnd_of_isGradientFlowOn`) that if `f` is differentiable, `I` is
order-connected, `w` is a gradient flow of `F` on `I` and `w(t₀)` is balanced for some `t₀ ∈ I`,
then at every `t ∈ I` the end-to-end matrix has derivative
`−Σᵢ (WWᵀ)^((L−i)/L) ∇f(W) (WᵀW)^((i−1)/L)`, summed over `1 ≤ i ≤ L` and evaluated at `w(t)`
(Arora–Cohen–Hazan, Theorem 1, without weight decay and with unit learning rate).

- Conservation (proved inline in the route): along any gradient flow of `F`,
  `Wᵢ₊₁ᵀWᵢ₊₁ − WᵢWᵢᵀ` is constant on `I`, so `w(t)` is balanced for every `t ∈ I`.

*Needs:* §1.1, §4.1; Mathlib `HasDerivAt`, `Convex.is_const_of_fderivWithin_eq_zero`,
`Set.OrdConnected.convex`.

**Checks.**

- Depth `2`, `W₁ = W₂ = diag(1, 0)`, `∇f(W) = [[0, 1], [1, 0]]`: the flow gives
  `Ẇ = −(∇f W₁ᵀW₁ + W₂W₂ᵀ ∇f) = −[[0, 1], [1, 0]]`, which the formula reproduces with `M⁰ = I`;
  with the support projection in place of `M⁰` it would give `0`.
- All widths `1`, depth `3`, `Wᵢ = a`, `∇f = g`: the flow gives `Ẇ = −3a⁴g`, and the formula
  gives `−Σᵢ (a⁶)^((3−i)/3) g (a⁶)^((i−1)/3) = −3a⁴g`.

Route (Proved here, after Arora–Cohen–Hazan). By 1.1's computation the flow is
`Ẇᵢ = −Sᵢᵀ G Pᵢ₋₁ᵀ` with `G = ∇f(W)`. Then `Wᵢ₊₁ᵀẆᵢ₊₁ = −SᵢᵀGPᵢᵀ = ẆᵢWᵢᵀ`, and with the
transposes the derivative of `Wᵢ₊₁ᵀWᵢ₊₁ − WᵢWᵢᵀ` vanishes on `I`; `I` is convex, so the
difference is constant there and balance holds at every `t ∈ I`. The product rule gives
`Ẇ = Σᵢ SᵢẆᵢPᵢ₋₁ = −Σᵢ (SᵢSᵢᵀ) G (Pᵢ₋₁ᵀPᵢ₋₁)`, and 4.1 at time `t` rewrites the two Gram
matrices as the stated powers.

### Dependencies

4.1 uses only the conventions; 4.2 uses §1.1 (partial gradients) and §4.1.

## Scope and ownership

This roadmap owns the network loss of a deep linear network and the four groups of results
above: Laurent and von Brecht's local-minimum theorem and its sharpness (1.1–1.2), the square-loss
landscape (2.1–2.3), Hardt and Ma's residual parametrisation (3.1–3.2), and the balanced Gram
identities with Arora, Cohen and Hazan's end-to-end dynamics (4.1–4.2). Its definitions are the
end-to-end matrix, the network and square losses, the suffix product, balance, partial gradients,
gradient flows of a tuple, and the residual product and loss.

From the libraries and other roadmaps, used and not restated:

- Neuromanifolds, as realised in Tau Ceti's `TauCeti/Geometry/Neuromanifold/`, owns
  multilayer perceptron specifications, `MLPSpec.linear` and the weight products; its README
  places optimisation outside its scope.
- LinearAutoencodersAndPCA §2.3 owns the landscape of the two-layer autoencoder `x ↦ BAx` with any
  hidden width `p`, square loss and `Y = X`, a bottleneck included. Its statement that the loss has
  no local maximum for `p ≥ 1` and `X ≠ 0` is the case `L = 2`, `d = (n, p, n)`, `Y = X` of 2.2,
  for a loss twice ours; its local-minimum statement with `p < n` is not covered here.
- Tau Ceti owns the Frobenius inner product on matrices; Mathlib owns the functional calculus of
  Hermitian matrices, gradients, local extrema and the mean value theorem.

Not treated here: deep linear networks with a bottleneck and the square loss (Lu and Kawaguchi's
theorem that every local minimum is global when `X` and `Y` have full row rank, Theorem 2.3 of
their paper, rests on continuity of singular subspaces); the general case of Hardt–Ma's
Theorem 2.1 (`det R > 0`), which needs the real normal form of orthogonal matrices; the statement
that the end-to-end field is not a gradient field (Arora–Cohen–Hazan, Theorem 2); convergence rates
of gradient flows and of gradient descent; nonlinear activations (UniversalApproximation,
ReLUNetworkExpressivity); random and reservoir features; every algorithm.

Prior formalization. google-deepmind/formal-papers-2026 (Apache-2.0), file
`arxiv/2605.29152/Papers/arxiv_2605_29152/DeepLinearImbalance.lean`, proves the conservation law
`adjacentImbalance_loss_eq_of_gradientFlow` for any differentiable loss on Tau Ceti's linear
perceptrons and the layer gradient `gradient_deepLinearProd_update`; these are used only as route
steps here, proved inline. google-deepmind/formal-papers-2021 (Apache-2.0), file
`arxiv/2106.16225/Papers/arxiv_2106_16225/TrainingDynamics.lean`, proves preservation of balance
for the square loss (`isBalanced_of_isGradientFlow`) and the integer-power Gram identity for square
layers (`suffixChainBwd_mul_suffixChain_eq_pow`); fractional powers and the end-to-end equation
are not there. google-deepmind/formal-papers-2025 (Apache-2.0), file
`arxiv/2501.14440/Papers/arxiv_2501_14440/BalancedFlowInvariants.lean`, proves preservation of
balance along gradient flows of linear graph networks (`isBalanced_of_isGradientFlow`), and
open-theory-org/open-theory, file `formal/core/Theory/Training/Singular/BalancedFlow.lean`, proves
conservation of `AAᵀ − BᵀB` along the gradient flow of `½‖BA − C‖²` for two layers (`gap_const`).
No formalisation of 1.1–2.3, 3.1–3.2 or 4.2 is known to us.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Topology/Order/LocalExtr.lean`: `IsLocalMin`, `IsLocalMax`;
  `Mathlib/Order/Filter/Extr.lean`: `IsMinOn`. Used in 1.1–2.3.
- `Mathlib/Analysis/Calculus/LocalExtr/Basic.lean`: `IsLocalMin.hasFDerivAt_eq_zero` (a local
  minimum has zero derivative). Used in 1.1.
- `Mathlib/Analysis/Calculus/Gradient/Basic.lean`: `gradient`. Used in 1.1, 3.1, 4.2.
- `Mathlib/Analysis/Calculus/FDeriv/Defs.lean`: `HasFDerivAt`;
  `Mathlib/Analysis/Calculus/Deriv/Basic.lean`: `HasDerivAt`. Used in 2.1, 4.2.
- `Mathlib/LinearAlgebra/Matrix/Rank.lean`: `Matrix.rank`, `Matrix.rank_mul_le_left`,
  `Matrix.rank_mul_le_right`. Used in 1.1, 2.1, 2.3.
- `Mathlib/Analysis/Convex/Function.lean`: `ConvexOn`;
  `Mathlib/Topology/EMetricSpace/Lipschitz.lean`: `LipschitzWith`. Used in 1.2.
- `Mathlib/LinearAlgebra/Matrix/PosDef.lean`: `Matrix.PosSemidef`, `Matrix.PosDef`. Used in 3.1,
  3.2.
- `Mathlib/Analysis/CStarAlgebra/ContinuousFunctionalCalculus/Unital.lean`: `cfc`, `cfc_comp`,
  `cfc_pow`, `cfc_id` (for self-adjoint `a`);
  `Mathlib/Analysis/Matrix/HermitianFunctionalCalculus.lean`: the instance for Hermitian matrices
  and `Matrix.IsHermitian.cfc_eq` (it agrees with the eigenvector formula). Used in
  3.1, 3.2, 4.1, 4.2.
- `Mathlib/Analysis/Calculus/MeanValue.lean`: `Convex.is_const_of_fderivWithin_eq_zero`;
  `Mathlib/Analysis/Convex/Basic.lean`: `Set.OrdConnected.convex`. Used in 4.2.
- `Mathlib/Analysis/Matrix/Normed.lean`: the scoped Frobenius norm `Matrix.Norms.Frobenius`. Used
  throughout.

### From Tau Ceti

- `TauCeti/Geometry/Neuromanifold/MLP/Basic.lean`: `TauCeti.Neuromanifold.MLPSpec`,
  `MLPSpec.Weights`, `MLPSpec.linear` (identity activations, `linear_width`). Used throughout.
- `TauCeti/Geometry/Neuromanifold/MLP/Linear.lean`: `MLPSpec.weightProduct` (`Wᵢ ⋯ W₁`, the
  identity at layer `0`), `weightProduct_zero`, `weightProduct_succ`. Used throughout.
- `TauCeti/Analysis/Matrix/Frobenius.lean`: `Matrix.frobeniusInnerProductSpace` (the Frobenius
  inner product, scoped in `Matrix.Norms.Frobenius`), `Matrix.frobenius_real_inner_eq_sum_mul`
  (`⟨A, B⟩ = Σ AᵢⱼBᵢⱼ`). Used in 1.1, 2.1, 3.1, 4.2.

## References

- Thomas Laurent and James von Brecht, *Deep linear networks with arbitrary loss: all local minima
  are global*, ICML 2018, [arXiv:1712.01473v2](https://arxiv.org/abs/1712.01473v2), Theorems 1–3,
  §§2–3.
- Chulhee Yun, Suvrit Sra and Ali Jadbabaie, *Global optimality conditions for deep neural
  networks*, ICLR 2018, [arXiv:1707.02444v3](https://arxiv.org/abs/1707.02444v3), Theorem 2.1,
  Proposition 3.4, Lemma B.1.
- Moritz Hardt and Tengyu Ma, *Identity matters in deep learning*, ICLR 2017,
  [arXiv:1611.04231v3](https://arxiv.org/abs/1611.04231v3), Theorems 2.1–2.2, inequality (2.3),
  Claim 2.3, Lemma 2.4, Appendix A.1.
- Sanjeev Arora, Nadav Cohen and Elad Hazan, *On the optimization of deep networks: implicit
  acceleration by overparameterization*, ICML 2018,
  [arXiv:1802.06509v2](https://arxiv.org/abs/1802.06509v2), Theorems 1–2, Appendix A.1.
- Haihao Lu and Kenji Kawaguchi, *Depth creates no bad local minima*,
  [arXiv:1702.08580v2](https://arxiv.org/abs/1702.08580v2), Theorem 2.3.
