# Roadmap: channel polarization

**Summary.** This roadmap proves Arıkan's channel polarization theorem and the coding theorem for
polar codes. It is not Dover-era mathematics: the results date from 2009 (Arıkan's paper and the
rate of polarization of Arıkan and Telatar), and have since become textbook material. A
binary-input channel with a finite output alphabet is a matrix `W` of transition probabilities
with two rows; its symmetric capacity `I(W)` is the mutual information, in nats, of input and
output for a uniform input bit, and its Bhattacharyya parameter is `Z(W) = Σ_y √(W(y|0) W(y|1))`.
Two independent copies of `W`, fed with `u₁ + u₂` and `u₂` (sums mod 2), split into a worse
channel `W⁻` that decodes `u₁` from both outputs and a better channel `W⁺` that decodes `u₂` from
both outputs and `u₁`. Iterating along a sign sequence `s` of length `n` gives `2ⁿ` channels
`W_s`. The only standing hypothesis is that `W` is a channel. The main theorems:

- *One step.* `I(W⁻) + I(W⁺) = 2 I(W)` and `I(W⁻) ≤ I(W) ≤ I(W⁺)`; `Z(W⁺) = Z(W)²` and
  `Z(W) ≤ Z(W⁻) ≤ 2 Z(W) − Z(W)²`; the binary erasure channels are closed under the step, with
  erasure probabilities `2ε − ε²` and `ε²`, and a binary erasure channel has `I = (1 − ε) log 2`
  and `Z = ε`. Moreover `log (2/(1 + Z)) ≤ I ≤ log 2 · √(1 − Z²)`.
- *Polarization.* For `0 < δ < log 2`, the fraction of the `2ⁿ` channels `W_s` with
  `I(W_s) > log 2 − δ` tends to `I(W)/log 2`, and the fraction with `I(W_s) < δ` tends to
  `1 − I(W)/log 2`. For `0 ≤ β < 1/2` the fraction with `Z(W_s) ≤ 2^(−2^(nβ))` tends to
  `I(W)/log 2`; if `I(W) < log 2` and `β > 1/2`, the fraction with `Z(W_s) ≥ 2^(−2^(nβ))` tends to
  `1`. As a consequence, `I(W) ≥ (1 − Z(W)) log 2`: erasure channels have the best trade-off.
- *Polar codes.* The channel seen by the bit `u_i` of a word `u` of length `N = 2ⁿ` sent as
  `u F^{⊗n}`, given the output and the earlier bits, has the same `I` and `Z` as `W_s` for `s` the
  binary digits of `i`, the most significant first. Hence, for every rate `R < I(W)` and
  `β < 1/2`, for all large `n` there is a code of length `N` whose codewords are the transforms
  `u F^{⊗n}` of the words with prescribed frozen bits outside an information set, with at least
  `exp(N R)` codewords and average error probability at most `2^(−N^β)`.

Channels, mutual information, codes and error probabilities are those of the roadmap
ChannelCoding, whose definitions are copied verbatim; its capacity theorems are not used. Layer 1
is the single step, Layer 2 the recursion along sign sequences and its asymptotics, Layer 3 the
encoder, the synthesized channels and the coding theorem.

## Conventions

- `Fin 2` is the input alphabet, with addition mod 2. A channel is `W : Fin 2 → B → ℝ` with
  `IsChannel W` (nonnegative entries, rows summing to `1`); the output alphabet `B` is a finite
  type with a σ-algebra in which singletons are measurable, as in ChannelCoding.
- Logarithms are natural; `I(W)` lies in `[0, log 2]`. Arıkan's `I(W)` in bits is `I(W)/log 2`,
  and every statement of the sources is translated accordingly.
- `W⁻ = polarMinus W` has output `(y₁, y₂)` and `W⁻((y₁, y₂) | u₁) = Σ_{u₂} W(y₁|u₁+u₂) W(y₂|u₂)/2`;
  `W⁺ = polarPlus W` has output `((y₁, y₂), u₁)` and
  `W⁺(((y₁, y₂), u₁) | u₂) = W(y₁|u₁+u₂) W(y₂|u₂)/2`.
- Sign sequences are lists of booleans, `false` for minus and `true` for plus, the head applied
  first; `W_s` is `along ⟨B, W⟩ s`. Since the output alphabet changes with every step, the
  recursion acts on `BinaryInputChannel`, a channel bundled with its output type in `Type`; the
  theorems of Layers 2 and 3 therefore take `B : Type`.
- Fractions of sign sequences are `#{s : Fin n → Bool | …} / 2ⁿ`, the sequence being
  `List.ofFn s`. The thresholds `2^(−2^(nβ))` are real powers.

## Layer 1: one step of channel combining and splitting

### 1.1 Definitions

Copied verbatim from ChannelCoding 1.1: `labelEntropy`, `finiteMutualInformation`, `IsChannel`,
`jointMeasure` and `channelMutualInformation` (the first two put into Lean the finite-label
entropy and mutual information defined in prose in ProbabilisticAndMetricNumberTheory §5.1a and
§5.2). New here:

- `symmetricCapacity W = channelMutualInformation (fun _ => 1/2) W`;
- `bhattacharyya W = Σ_y √(W 0 y) · √(W 1 y)`;
- `polarMinus W`, `polarPlus W` as in the Conventions;
- `IsBinaryErasure W ε`: every output `y` has `W 0 y · W 1 y = 0` or `W 0 y = W 1 y` (an erasure),
  and the erasures have total probability `Σ_{y : W 0 y = W 1 y} W 0 y = ε`. An output that no input
  produces counts as an erasure of probability `0`.

Checks:

- ChannelCoding's `bec ε` (outputs `0`, `1` and the erasure `2`) satisfies `IsBinaryErasure` with
  erasure probability `ε`. So does the channel on four outputs with rows `(2/3, 0, 1/3, 0)` and
  `(0, 2/3, 1/3, 0)`, for `ε = 1/3`; its last output is never produced.
- The binary symmetric channel with crossover `1/4` has `Z = 2 √(3/16) = √3/2`; the product form
  `√(W 0 y) √(W 1 y)` and the form `√(W 0 y · W 1 y)` agree on channels.

### 1.2 One step preserves the symmetric capacity

`symmetricCapacity_polarMinus_add_polarPlus`: for a channel `W`,
`I(W⁻) + I(W⁺) = 2 I(W)`.

Arıkan, Proposition 4, eq. (24), p. 7; proof in Appendix C, p. 21.

*Route.* By ChannelCoding 1.1 (`channelMutualInformation_eq_sum`) each symmetric capacity is
`Σ_{u,y} (1/2) V(y|u) log (V(y|u)/q_V(y))` with `q_V(y) = Σ_u V(y|u)/2`. Both `W⁻` and `W⁺` are
channels (nonnegativity is clear; the row sums are `Σ_{y₁,y₂} Σ_{u₂} W(y₁|·) W(y₂|·)/2 = 1` and
`Σ_{y₁,y₂,u₁} W(y₁|u₁+u₂) W(y₂|u₂)/2 = 1`). Let `(U₁, U₂)` be uniform on `Fin 2 × Fin 2`,
`X₁ = U₁ + U₂`, `X₂ = U₂` and `P(y₁, y₂ | u₁, u₂) = W(y₁|X₁) W(y₂|X₂)`. The output law of `W⁻` is
`q(y₁) q(y₂)` with `q = q_W`, and the output law of `W⁺` at `((y₁, y₂), u₁)` is
`W⁻((y₁, y₂)|u₁)/2`. Hence, at every point of positive probability,

    log (W⁻/q_{W⁻}) + log (W⁺/q_{W⁺}) = log (W(y₁|x₁)/q(y₁)) + log (W(y₂|x₂)/q(y₂)),

and averaging over the joint law of `(U₁, U₂, Y₁, Y₂)` (the law of `W⁻` is its marginal) gives
`I(W⁻) + I(W⁺)` on the left and `2 I(W)` on the right, because `(U₁, U₂) ↦ (X₁, X₂)` is a
bijection of `Fin 2 × Fin 2` (`Fintype.sum_equiv`). Points of probability `0` carry weight `0` on
both sides.

*Needs:* ChannelCoding 1.1 (`channelMutualInformation_eq_sum`); `Fintype.sum_equiv`.

### 1.3 One step moves the symmetric capacity apart

`symmetricCapacity_polarMinus_le`: for a channel `W`, `I(W⁻) ≤ I(W) ≤ I(W⁺)`.

Arıkan, Proposition 4, eq. (25), p. 7; proof in Appendix C, p. 21.

*Route.* By 1.2 it suffices to show `I(W) ≤ I(W⁺)`. With the variables of 1.2,
`I(W⁺) − I(W)` is the average of `log (P(u₂, y₁, u₁ | y₂) / (P(u₂ | y₂) P(y₁, u₁ | y₂)))` under the
joint law, which equals `I(W⁺) = I(U₂; Y₁ Y₂ U₁)` minus `I(W) = I(U₂; Y₂)`: the second is the
mutual information of the channel `u₂ ↦ y₂`, which is `W`. This average is a sum over `y₂` of
`P(y₂)` times a Kullback–Leibler divergence of two laws on a finite set, hence `≥ 0` by
`log x ≤ x − 1` (`Real.log_le_sub_one_of_pos`) applied to the ratio of the two laws.

*Needs:* 1.2; ChannelCoding 1.1 (`channelMutualInformation_eq_sum`);
`Real.log_le_sub_one_of_pos`.

### 1.4 The Bhattacharyya parameter under one step

`bhattacharyya_polarPlus_and_polarMinus`: for a channel `W`, `Z(W⁺) = Z(W)²` and
`Z(W) ≤ Z(W⁻) ≤ 2 Z(W) − Z(W)²`.

Arıkan, Proposition 5, eqs. (26)–(28), p. 7; proof in Appendix D, pp. 22–23 (Lemma 4 for (28)).

*Route.* (26): `Z(W⁺) = Σ_{y₁,y₂,u₁} (1/2) √(W(y₁|u₁) W(y₂|0)) √(W(y₁|u₁+1) W(y₂|1))`; split the
square roots with `Real.sqrt_mul` (nonnegative entries) and sum over `y₂` and then over `(y₁, u₁)`
to get `Z(W) · Z(W)`. (27): with `α = W(y₁|0)`, `δ = W(y₁|1)`, `β = W(y₂|0)`, `γ = W(y₂|1)`, the
identity of Appendix D bounds `√((αβ + δγ)(αγ + δβ))`, whose sum over `(y₁, y₂)` is `2 Z(W⁻)`, by
`(√(αβ) + √(δγ))(√(αγ) + √(δβ)) − 2 √(αβδγ)`; summing over `(y₁, y₂)`, each of the four terms
of the expanded product gives `Z(W)` (a row sums to `1`) and the last term gives `2 Z(W)²`, so
`2 Z(W⁻) ≤ 4Z − 2Z²`. (28):
`W⁻ = (W₀ + W₁)/2` with the channels `W₀((y₁, y₂)|u₁) = W(y₁|u₁) W(y₂|0)` and
`W₁((y₁, y₂)|u₁) = W(y₁|u₁+1) W(y₂|1)`, each with Bhattacharyya parameter `Z(W)` (sum over `y₂`
first). `Z` is concave under mixtures of channels (Lemma 4): for each output,
`Σ_j Q_j √(a_j b_j) ≤ √((Σ_j Q_j a_j)(Σ_j Q_j b_j))` by the Cauchy–Schwarz inequality
`Finset.sum_mul_sq_le_sq_mul_sq`. This gives `Z(W⁻) ≥ (Z(W₀) + Z(W₁))/2 = Z(W)`.

*Needs:* `Real.sqrt_mul`, `Real.sqrt_mul_self`, `Finset.sum_mul_sq_le_sq_mul_sq`.

### 1.5 Erasure channels are closed under one step

`isBinaryErasure_polarMinus_polarPlus`: if `W` is a channel and `IsBinaryErasure W ε`, then
`IsBinaryErasure W⁻ (2ε − ε²)` and `IsBinaryErasure W⁺ ε²`.

Arıkan, Proposition 6, p. 7 (the direct part).

*Route.* For `W⁻` at `(y₁, y₂)`: if both outputs are erasures, both rows of `W⁻` agree; if `y₁` is
an erasure, `W⁻(·|u₁) = W(y₁|0) Σ_{u₂} W(y₂|u₂)/2` does not depend on `u₁`; likewise if `y₂` is an
erasure; if neither is, `y₁` and `y₂` are seen under at most one input each, so at most one `u₁`
gives a positive value. The erasures of `W⁻` are thus the pairs with an erased coordinate (plus
pairs of probability `0`), of total probability `1 − (1 − ε)² = 2ε − ε²` by the row sums. For `W⁺`
at `((y₁, y₂), u₁)`: a non-erased `y₂` fixes `u₂`, and an erased `y₂` with a non-erased `y₁` fixes
`u₂ = u₁ + x₁`; only pairs of erasures are erasures of `W⁺`, of total probability
`Σ_{u₁} ε · ε / 2 = ε²`.

*Needs:* nothing beyond the definitions. (Proved here.)

### 1.6 Rate and reliability of an erasure channel

`symmetricCapacity_bhattacharyya_of_isBinaryErasure`: if `W` is a channel and
`IsBinaryErasure W ε`, then `I(W) = (1 − ε) log 2` and `Z(W) = ε`.

*Route.* `Z`: an output seen under one input contributes `0`, an erasure contributes
`√(W 0 y)² = W 0 y`; the sum is `ε`. `I`: by ChannelCoding 1.1, `I(W)` is the average of
`log (W(y|u)/q(y))`; at an output seen only under `u` the ratio is `2`, at an erasure it is `1`;
the outputs seen under one input have total probability `1 − ε`, which gives `(1 − ε) log 2`.
(Proved here.)

*Needs:* ChannelCoding 1.1 (`channelMutualInformation_eq_sum`); `Real.sqrt_mul_self`.

### 1.7 Symmetric capacity against the Bhattacharyya parameter

`log_two_div_le_symmetricCapacity_le`: for a channel `W`,
`log (2/(1 + Z(W))) ≤ I(W) ≤ log 2 · √(1 − Z(W)²)`.

Arıkan, Proposition 1, eqs. (1)–(2), p. 1, in bits; proof of (2) in Appendix A (Lemma 2),
p. 20. For (1) Arıkan refers to Gallager's cutoff rate; the route below is complete.

*Route.* `Z ≤ 1` by Cauchy–Schwarz (`Finset.sum_mul_sq_le_sq_mul_sq` with the row sums), so both
sides are defined as intended. (1): `I(W) = log 2 − H(X | Y)` with
`H(X | Y) = Σ_y q(y) h(π_y)`, where
`π_y = W(y|0)/(2 q(y))` is the posterior of `0` and `h` the binary entropy in nats, and
`Z = Σ_y 2 q(y) √(π_y (1 − π_y))`. For every `π ∈ [0, 1]`,
`h(π) ≤ 2 log (√π + √(1 − π)) = log (1 + 2 √(π(1 − π)))` by Jensen's inequality for the concave
`log` applied to the weights `π, 1 − π` and the points `π^(−1/2), (1 − π)^(−1/2)` (terms of weight
`0` omitted); then Jensen again, over `y` with weights `q(y)`, gives
`H(X | Y) ≤ log (1 + Z)`, that is (1). (2): with `d = Σ_y |W(y|0) − W(y|1)|/2`, Lemma 2 of
Arıkan gives `I(W) ≤ d log 2` (in nats), and `d² ≤ 1 − Z²` follows, as in Appendix A, from
`|a − b| = |√a − √b| (√a + √b)` and Cauchy–Schwarz:
`d² ≤ (Σ (√a − √b)²/2)(Σ (√a + √b)²/2) = (1 − Z)(1 + Z)`.

*Needs:* ChannelCoding 1.1 (`channelMutualInformation_eq_sum`); `ConcaveOn.le_map_sum` with
`strictConcaveOn_log_Ioi`; `Finset.sum_mul_sq_le_sq_mul_sq`.

### Examples

Exact values for the binary symmetric channel `W` with crossover `1/4` (`W⁻` is the binary
symmetric channel with crossover `3/8`):

- `Z(W) = √3/2`, `Z(W⁺) = 3/4 = Z(W)²`, `Z(W⁻) = √15/4`, and `√3/2 < √15/4 < √3 − 3/4`
  (the first by squaring; the second because `(4√3 − 3)² = 57 − 24√3 > 15`, as
  `(24√3)² = 1728 < 42² = 1764`).
- `I(W) = log 2 − h(1/4) = (3/4) log 3 − log 2`, `I(W⁻) = log 2 − h(3/8)
  = (3/8) log 3 + (5/8) log 5 − 2 log 2`, `I(W⁺) = (9/8) log 3 − (5/8) log 5`, and
  `I(W⁻) + I(W⁺) = (3/2) log 3 − 2 log 2 = 2 I(W)` exactly; `I(W) < I(W⁺)` because it reduces to
  `5⁵ = 3125 < 3³ · 2⁸ = 6912`, and then `I(W⁻) < I(W)` by the identity.
- 1.7: here `1 − Z² = 1/4`. The upper bound `(3/4) log 3 − log 2 ≤ (1/2) log 2` reduces to
  `27 ≤ 64`; the lower bound `log (4/(2 + √3)) ≤ (3/4) log 3 − log 2` reduces, after raising to the
  fourth power, to `4096 ≤ 27 (2 + √3)⁴ = 2619 + 1512 √3`.

For `bec (1/2)`: `I = (1/2) log 2`, `Z = 1/2`; `W⁻` has erasure probability `3/4`,
`I(W⁻) = (1/4) log 2`, `Z(W⁻) = 3/4 = 2 · 1/2 − 1/4` (equality in 1.4); `W⁺` has `ε = 1/4`,
`I(W⁺) = (3/4) log 2`. For the four-output erasure channel of 1.1 (`ε = 1/3`), `I = (2/3) log 2`,
`Z = 1/3`, and the step gives erasure probabilities `5/9` and `1/9`.

### Dependencies

ChannelCoding 1.1 (copied definitions; `channelMutualInformation_eq_sum`). Mathlib:
`Fintype.sum_equiv`, `Real.log_le_sub_one_of_pos`, `Real.sqrt_mul`, `Real.sqrt_mul_self`,
`Finset.sum_mul_sq_le_sq_mul_sq`, `ConcaveOn.le_map_sum`, `strictConcaveOn_log_Ioi`.

## Layer 2: polarization along sign sequences

### 2.1 Definitions

- `BinaryInputChannel`: a structure with an output type `Out : Type`, instances `Fintype Out`,
  `MeasurableSpace Out`, `MeasurableSingletonClass Out`, and a matrix `W : Fin 2 → Out → ℝ`.
- `BinaryInputChannel.step V b`: `⟨Out × Out, polarMinus V.W⟩` for `b = false` and
  `⟨(Out × Out) × Fin 2, polarPlus V.W⟩` for `b = true`.
- `BinaryInputChannel.along V s`: `V` for the empty list, `(V.step b).along s` for `b :: s`.

### 2.2 Polarization

`tendsto_card_symmetricCapacity_along`: let `W` be a channel and `0 < δ < log 2`. Then

    #{s : Fin n → Bool | log 2 − δ < I(W_s)} / 2ⁿ → I(W)/log 2   and
    #{s : Fin n → Bool | I(W_s) < δ} / 2ⁿ → 1 − I(W)/log 2   as n → ∞.

Arıkan, Theorem 1, p. 3 (`δ ∈ (0, 1)` in bits); proof in Section IV-A, Propositions 8–10, pp. 8–9.

Check: the hypothesis `δ < log 2` is needed. For `bec (1/2)`, every `W_s` is an erasure channel
with erasure probability strictly between `0` and `1` (the maps `ε ↦ 2ε − ε²` and `ε ↦ ε²` keep
`(0, 1)`), so `I(W_s) > 0 = log 2 − δ` for all `s` when `δ = log 2`: the first fraction is `1`,
not `1/2`. The hypothesis `0 < δ` is needed too: for `δ = 0` both fractions are `0` for every `n`.

*Route.* Each `W_s` is a channel (1.2). Let `Ω = ℕ → Bool` carry the product of uniform laws
(`Measure.infinitePi` of `ProbabilityTheory.uniformOn univ`); under it the first `n` coordinates
are uniform on `Fin n → Bool` (`Measure.infinitePi_map_restrict`), so each fraction above is the
probability of the corresponding event for `I_n(ω) = I(W_{ω₀ … ω_{n−1}})`, and similarly for
`Z_n`. With the natural filtration, `I_n` is a martingale by 1.2 and `Z_n` is a supermartingale by
1.4 (`(Z(W⁻) + Z(W⁺))/2 ≤ (2Z − Z² + Z²)/2 = Z`); `I_n` takes values in `[0, log 2]` and `Z_n`
in `[0, 1]` (1.7 and `Z ≤ 1`). So `−Z_n` is a bounded submartingale and converges almost surely
(`Submartingale.ae_tendsto_limitProcess`), and in `L¹` by dominated convergence; hence
`E|Z_{n+1} − Z_n| → 0`. Since `Z_{n+1} = Z_n²` when `ω_n = true` (1.4),
`E|Z_{n+1} − Z_n| ≥ E[Z_n (1 − Z_n)]/2`, so the limit `Z_∞` has `E[Z_∞(1 − Z_∞)] = 0` and takes
values in `{0, 1}` almost surely. By 1.7, `I_n → log 2` where `Z_∞ = 0` and `I_n → 0` where
`Z_∞ = 1`. The martingale property gives `E I_n = I(W)` for every `n`; dominated convergence gives
`P(Z_∞ = 0) · log 2 = I(W)`. Finally, since `0 < log 2 − δ` and `δ < log 2`, the indicator of
`{log 2 − δ < I_n}` converges almost surely to that of `{Z_∞ = 0}`, and the indicator of
`{I_n < δ}` to that of `{Z_∞ = 1}`; dominated convergence gives both limits.

*Needs:* 1.2, 1.4, 1.7; `Measure.infinitePi`, `Measure.infinitePi_map_restrict`,
`ProbabilityTheory.uniformOn`, `Supermartingale.neg`, `Submartingale.ae_tendsto_limitProcess`,
`tendsto_integral_of_dominated_convergence`.

### 2.3 Rate of polarization

`tendsto_card_bhattacharyya_along_le`: let `W` be a channel and `0 ≤ β < 1/2`. Then

    #{s : Fin n → Bool | Z(W_s) ≤ 2^(−2^(nβ))} / 2ⁿ → I(W)/log 2   as n → ∞.

Arıkan–Telatar, Theorem 2, eq. (11), p. 2, which states that the lower limit equals `I(W)` (in
bits), for every binary-input channel and every `β < 1/2`; proof in Sections II–IV (Theorem 3).
The source has no lower bound on `β`. It is imposed here because the upper limit below uses
`2^(−2^(nβ)) ≤ 1/2`; for `β < 0` the thresholds tend to `1`.

*Route.* With the probability space of 2.2, the source gives
`liminf P(Z_n ≤ t_n) = I(W)/log 2` for `t_n = 2^(−2^(nβ))`. For the upper limit: `β ≥ 0` gives
`2^(nβ) ≥ 1` and `t_n ≤ 1/2`. By the route of 2.2, `Z_n → Z_∞` almost surely with
`Z_∞ ∈ {0, 1}` and `P(Z_∞ = 0) = I(W)/log 2`. Where `Z_∞ = 1`, eventually `Z_n > 1/2 ≥ t_n`, so
the indicator of `{Z_n ≤ t_n}` is eventually `0`; the reverse Fatou lemma (indicators are bounded
by `1`) bounds the upper limit of `P(Z_n ≤ t_n)` by `P(Z_∞ = 0)`.

*Needs:* 2.2 (its probability space and the limit `Z_∞`).

### 2.4 The exponent `1/2` is sharp

`tendsto_card_le_bhattacharyya_along`: let `W` be a channel with `I(W) < log 2` and `β > 1/2`.
Then `#{s : Fin n → Bool | 2^(−2^(nβ)) ≤ Z(W_s)} / 2ⁿ → 1`.

Arıkan–Telatar, Theorem 2, eq. (12), p. 2 (`I(W) < 1` in bits; the lower limit is `1`, and the
fractions are at most `1`); proof in Section III, eqs. (16)–(19), p. 3.

Check: the hypothesis `I(W) < log 2` is needed. For the noiseless channel (`bec 0`), every `W_s`
is an erasure channel with erasure probability `0` (1.5), so `Z(W_s) = 0` (1.6) and the fraction
is `0`.

*Route.* Let `z = Z(W)`. By 1.7, `I(W) < log 2` forces `z > 0` (if `z = 0` the lower bound gives
`I(W) ≥ log 2`), and `z ≤ 1`. By 1.4, `Z(V⁻) ≥ Z(V)` and `Z(V⁺) = Z(V)²` for every channel `V`,
so by induction on `s`, `Z(W_s) ≥ z^(2^k)` where `k` is the number of entries `true` of `s`.
Hence `2^(−2^(nβ)) ≤ Z(W_s)` as soon as `k + c ≤ nβ`, where `c = log₂ log₂ (1/z)` (for `z = 1`
always). The number of `s : Fin n → Bool` with `k` entries `true` is binomial with mean `n/2`
and variance `n/4`, and `β > 1/2`, so by Chebyshev's inequality the fraction of `s` with
`k + c > nβ` tends to `0`. This is the argument of Arıkan–Telatar, eqs. (17)–(19).

*Needs:* 1.4, 1.7; `ProbabilityTheory.meas_ge_le_variance_div_sq` (Chebyshev's inequality).

### 2.5 Erasure channels have the best trade-off

`one_sub_bhattacharyya_mul_log_two_le`: for a channel `W`, `(1 − Z(W)) log 2 ≤ I(W)`.

Arıkan, Proposition 11, p. 9 (`I(W) + Z(W) ≥ 1` in bits; equality exactly for erasure channels).
It strengthens the lower bound of 1.7: `log (2/(1 + z)) ≤ (1 − z) log 2` on `[0, 1]`, since the
difference is convex in `z` and vanishes at `z = 0` and `z = 1`, with strict inequality inside
(at `z = 1/2`, `log (4/3) < (1/2) log 2`, that is `16/9 < 2`). The lower bound of 1.7 is not
superseded: the route below rests on it through 2.2.

*Route.* Let `z = Z(W)`, so `0 ≤ z ≤ 1` (1.7), and let `W'` be ChannelCoding's `bec z`, an erasure
channel with erasure probability `z` (1.1 Check). For every sign sequence `s`,
`Z(W_s) ≤ Z(W'_s)`, by induction on `s`: `Z(W'_s)` follows the equality case of 1.4 by 1.5 and
1.6, the maps `x ↦ x²` and `x ↦ 2x − x²` are increasing on `[0, 1]`, and 1.4 gives
`Z(W_s⁺) = Z(W_s)²` and `Z(W_s⁻) ≤ 2 Z(W_s) − Z(W_s)²`. Hence
`#{s | Z(W_s) ≤ 1/2} ≥ #{s | Z(W'_s) ≤ 1/2}` for every `n`. By 2.3 with `β = 0` (threshold
`1/2`), applied to `W` and to `W'`, the two fractions tend to `I(W)/log 2` and
`I(W')/log 2 = 1 − z` (1.6). So
`I(W) ≥ (1 − z) log 2`.

*Needs:* 1.4, 1.5, 1.6, 1.7, 2.3; ChannelCoding 1.5 (`bec`).

### Examples

For `bec (1/2)` and `n = 2`, the four channels `W_s` are erasure channels with erasure
probabilities `15/16` (minus, minus), `9/16` (minus, plus), `7/16` (plus, minus) and `1/16`
(plus, plus), so `Z(W_s)` takes these values and `I(W_s) = (1 − Z(W_s)) log 2` (1.5, 1.6): the
average of the `I(W_s)` is `(1/2) log 2 = I(W)`. For the binary symmetric channel with crossover
`1/4`, `(1 − √3/2) log 2 < (3/4) log 3 − log 2 = I`, a strict case of 2.5: the inequality says
`2^(8 − 2√3) < 27`, which holds because `8 − 2√3 < 23/5` and `2⁴⁶ < 27¹⁰`.

### Dependencies

Layer 1; the source theorems of Arıkan (Theorem 1 as route) and Arıkan–Telatar (Theorem 2);
ChannelCoding 1.5 (`bec`, in the route of 2.5). Mathlib: `Measure.infinitePi`,
`Measure.infinitePi_map_restrict`, `ProbabilityTheory.uniformOn`, `Supermartingale.neg`,
`Submartingale.ae_tendsto_limitProcess`, `tendsto_integral_of_dominated_convergence`,
`ProbabilityTheory.meas_ge_le_variance_div_sq`.

## Layer 3: polar codes

### 3.1 Definitions

Copied verbatim from ChannelCoding 1.4 and 2.1: `productChannel`, `ChannelCode`, `errorProb`,
`avgErrorProb`. New here, with `N = 2ⁿ` and indices in `Fin N`:

- `polarEncode n u`, the transform `x = u F^{⊗n}` of `u : Fin N → Fin 2`, where `F` has rows
  `(1, 0)` and `(1, 1)`: `x_j` is the sum mod 2 of the `u_i` over the `i` whose binary digits
  contain those of `j` (`i.val &&& j.val = j.val`);
- `synthesizedChannel W n i`, the channel `W_N^(i)` from `u_i` to the received word and the earlier
  bits: at `(y, (u_0, …, u_{i−1}))` and input `a`, it is `2^(−(N − 1))` times the sum, over
  the words `u` with these first `i` bits and `u_i = a`, of
  `productChannel W N (polarEncode n u) y`;
- `signsOfIndex n i`, the binary digits of `i`, the most significant first, `true` for `1`.

Checks: `polarEncode 1` sends `(1, 0)` to `(1, 0)` and `(0, 1)` to `(1, 1)` (the rows of `F`);
`polarEncode 2` sends the last unit word `(0, 0, 0, 1)` to `(1, 1, 1, 1)` and the first unit word to
`(1, 0, 0, 0)`; `signsOfIndex 3 6 = [true, true, false]`.

### 3.2 The synthesized channels are the channels of the recursion

`synthesizedChannel_eq_along`: for a channel `W`, every `n` and every `i < 2ⁿ`, `W_N^(i)` has the
same symmetric capacity and the same Bhattacharyya parameter as `W_s` for `s = signsOfIndex n i`.

Arıkan, Proposition 3 with (21), p. 6, and the labelling of Section IV, p. 8 (the channel
`W_N^(i)` sits at the node `b₁ … bₙ` with `i − 1 = Σ_j b_j 2^(n−j)`, `b₁` applied first);
Proposition 16, p. 14 (`G_N = B_N F^{⊗n} = F^{⊗n} B_N`).

*Route.* Arıkan's encoder is `u G_N = (u F^{⊗n}) B_N`, a fixed permutation `B_N` of the
coordinates of `polarEncode n u`; since `productChannel W N` is invariant under permuting the
coordinates of input and output together, `synthesizedChannel W n i` is Arıkan's `W_N^(i+1)`
with its output relabelled by a bijection. By Proposition 3 and (21), `W_{2N}^(2i−1)` and
`W_{2N}^(2i)` are `W⁻` and `W⁺` of `W_N^(i)` up to a one-to-one map of outputs, so by induction on
`n` the channel `W_N^(i+1)` is `W_s` up to a one-to-one map of outputs. Finally, `I` and `Z` are
unchanged by an injective relabelling of outputs whose image carries all the mass: for `Z` by
reindexing the sum (`Fintype.sum_equiv` on the image; other outputs contribute `0`), for `I` by
ChannelCoding 1.1 in the same way.

Check: the order of the digits matters. For `bec (1/2)` and `n = 2`, the synthesized channels for
`i = 0, 1, 2, 3` have `Z = 15/16, 9/16, 7/16, 1/16` and `I = (1/16, 7/16, 9/16, 15/16) · log 2`,
computed from the definition; reading the digits least significant first would exchange
`9/16` and `7/16`.

*Needs:* 1.2 (the channels `W⁻`, `W⁺`); ChannelCoding 1.1 (`channelMutualInformation_eq_sum`);
`Fintype.sum_equiv`.

### 3.3 Polar codes achieve the symmetric capacity

`eventually_exists_polarCode`: let `W` be a channel, `R < I(W)` and `β < 1/2`. For all large `n`,
with `N = 2ⁿ`, there are a set `A` of indices with `2^|A| ≥ exp(N R)`, frozen bits
`f : Fin N → Fin 2` and a code with `2^|A|` messages whose encoder is injective and sends every
message to `polarEncode n u` for some `u` agreeing with `f` outside `A`, such that the average
error probability of the code on `productChannel W N` is at most `2^(−2^(nβ)) = 2^(−N^β)`.

Arıkan–Telatar, Theorem 1, p. 2 (for `I(W) > 0`; block error probability under successive
cancellation decoding `o(2^(−N^β))`, averaged over frozen bits); Arıkan, Proposition 2, eqs.
(13)–(14), p. 4, and its proof in Section V-B, p. 10.

*Route.* If `I(W) = 0`, then `R < 0`; take `A = ∅` and the one-message code, whose error
probability is `0`. Otherwise fix `β'` with `0 < β'`, `β < β' < 1/2`, and
`R/log 2 < r < I(W)/log 2`. By 3.2 and 2.3
(with `β'`), for large `n` at least `r N` indices `i` have `Z(W_N^(i)) ≤ 2^(−N^β')`; let `A` be
those indices. Then `|A| log 2 ≥ r N log 2 ≥ N R`. Proposition 2 bounds the error of successive
cancellation decoding of Arıkan's code with information set `A`, averaged over messages and frozen
bits, by `Σ_{i ∈ A} Z(W_N^(i)) ≤ N 2^(−N^β')`, which is `≤ 2^(−N^β)` for large `n`; so some frozen
bits `f` reach that bound (14). Successive cancellation is a deterministic map from received words
to messages; composing it with the permutation `B_N` of 3.2 gives the decoder of a code for
`polarEncode`, with the same error probability. The encoder enumerates the coset
`{polarEncode n u : u = f outside A}` injectively, since `polarEncode n` is injective
(`F^{⊗n}` is its own inverse mod 2), and the coset has `2^|A|` elements.

*Needs:* 2.3, 3.2; ChannelCoding 2.1 (`ChannelCode`, `avgErrorProb`).

### Examples

For `n = 1` the code with `A = {1}` and frozen bit `u_0 = 0` has the codewords
`polarEncode 1 (0, 0) = (0, 0)` and `polarEncode 1 (0, 1) = (1, 1)`: the repetition code, whose
information bit sees `W⁺`. With `A = {0}` and `u_1 = 0` the codewords are `(0, 0)` and `(1, 0)`.

### Dependencies

Layers 1 and 2; the source theorems of Arıkan (Propositions 2, 3, 16) and Arıkan–Telatar
(Theorem 1); ChannelCoding 1.1, 1.4, 2.1 (copied definitions, `channelMutualInformation_eq_sum`).

## Scope and ownership

This roadmap owns the symmetric capacity and Bhattacharyya parameter of binary-input channels,
the single-step transforms `W⁻` and `W⁺` with their effect on `I` and `Z`, binary erasure
channels as a class closed under the step, the recursion along sign sequences with polarization
and its rate, the polar transform `u F^{⊗n}`, the synthesized channels and the coding theorem for
polar codes.

Consumed from the roadmap ChannelCoding: the definitions copied in 1.1 and 3.1 (channels as
matrices, the joint law, the mutual information of an input law and a channel, the memoryless
channel on words, codes and their error probabilities); its 1.1 (`channelMutualInformation_eq_sum`,
the mutual information as an average of the information density) in the routes of Layer 1 and
3.2; its binary erasure channel `bec` in the route of 2.5. ChannelCoding computes the capacity
of `bec ε`, the maximum over input laws; 1.6 computes the symmetric capacity, for every channel
of the erasure class, and is not a restatement. ChannelCoding's achievability theorem gives codes
below the capacity without structure; 3.3 gives codes of a fixed linear form below the symmetric
capacity with a doubly exponential error bound.

Neighbouring statements on main: MathematicalStatisticsNonparametric §1.1 defines the Hellinger
affinity `hellingerAffinity P Q` of two measures; for the two rows of a channel, seen as measures
on a finite set, it is the Bhattacharyya parameter. It is not used here. BoundsOnCodes treats
the combinatorics of block codes in Hamming space; no statement here involves Hamming distance.

Not treated here: polarization for non-binary inputs and general kernels, the scaling exponent
and finite-length behaviour, the converse of Proposition 6 of Arıkan and the equality cases of
1.3, 1.4 and 2.5, channels with memory, list and other decoders, the construction of the
information set, and every question of encoding or decoding complexity.

**Prior formalization.** No public Lean development of channel polarization, polar codes, the
binary erasure channel or the single-step transforms as statements about channels was found in the
repositories searched (listed in the pull request). Five developments formalize neighbouring
objects.

- [atlas-lean](https://github.com/facebookresearch/atlas-lean) (Meta Platforms; read at commit
  d0ca6d1): `MathlibExt/Probability/BhattacharyyaCoeff.lean` defines the Bhattacharyya
  coefficient `∑ x, √(p x * q x)` of two nonnegative vectors on a finite type (in the namespace
  `MathlibExt.Quantum.ClassicalFuchsVanDeGraaf`). The parameter `bhattacharyya` here is that
  coefficient of the two rows of a channel, written as a product of square roots; no statement
  about channels uses it there. Its `MathlibExt/InformationTheory/ChannelCapacity.lean` proves
  that the binary symmetric channel with crossover `δ` and uniform input has mutual information
  `1 − h(δ)/log 2` bits (`bsc_finiteMutualInformation_uniform`): the symmetric capacity of that
  one channel, which appears here only in Examples.
- [cslib-frontier](https://github.com/cslib-community/cslib-frontier) (Apache-2.0; read at commit
  c63925a): `CslibFrontier/Probability/Hellinger.lean`, by C. Reitwiessner and S. Schlesinger,
  defines the Bhattacharyya coefficient of two probability mass functions (`PMF`) and proves,
  without `sorry`, that it is at most `1` and equals `1` exactly for equal laws, its relation to
  the Hellinger distance, Le Cam's bound `dist p q ² ≤ H²(2 − H²)` with `H² = 1 − BC`
  (`dist_sq_le_hellingerSq_mul_two_sub`), its joint concavity under mixtures
  (`sum_mul_bhattacharyya_le_bhattacharyya_bind`), its invariance under injective relabelling
  and its multiplicativity on products.
- [theorem-atlas](https://github.com/FawadHa1der/theorem-atlas) (GitHub user FawadHa1der; read at commit
  28bb3f0): `07-game-sampler-and-quantum-parallel-bridge/ArikanPolarMartingaleUcbOptimismAndCondorcetParadoxFrontier.lean`
  proves, in core Lean over the natural numbers and without `sorry`, the arithmetic of the erasure
  probabilities of one step for a binary erasure channel scaled by `S²`
  (`(2eS − e²) + e² = 2eS`, and `e² < eS < 2eS − e²` for `0 < e < S`) and a few numerical
  instances. It defines no channel, mutual information or Bhattacharyya parameter; 1.5 and 1.6 are
  the statements about channels behind that arithmetic.
- [lemma](https://github.com/math-proof/lemma) (read at commit eb705e1):
  `Theorem/Measure/Atlas/v1/HighDimensionalStatistics/code/Chapter5/InfoTheory.lean`, a copy of a
  high-dimensional statistics chapter of atlas-lean, defines the Bhattacharyya coefficient
  `∫ √(dP/dQ) dQ` and the total variation distance of two measures and proves, without `sorry`,
  `BC(P, Q)² ≤ 1 − TV(P, Q)²` for probability measures with `P ≪ Q`, the measure form of the
  inequality `d² ≤ 1 − Z²` in the route of 1.7.
- [lean-pool](https://github.com/LeanPool/lean-pool) (read at commit 9f6270b):
  `LeanPool/ChannelCapacity/`, by A. Benenson (Apache-2.0), proves for Markov kernels the
  existence and uniqueness of capacity-achieving input laws under nondegeneracy conditions; it has
  no symmetric capacity, no binary-input transforms and no codes.

None of these is a target here. An implementer may adapt, for rows of a channel written as
`PMF`s, the concavity lemma of cslib-frontier in 1.4 (Arıkan's Lemma 4), Le Cam's bound in the
upper bound of 1.7 (or the total-variation bound of lemma) and the relabelling lemma in 3.2.

## Exact supplier contracts

### From Mathlib

- `Mathlib/Algebra/BigOperators/Group/Finset/Defs.lean`: `Fintype.sum_equiv`
  (`∑ x, f x = ∑ x, g x` when `f x = g (e x)` for an equivalence `e`).
- `Mathlib/Analysis/Real/Sqrt.lean`: `Real.sqrt_mul` (`0 ≤ x` gives `√(x y) = √x √y`),
  `Real.sqrt_mul_self` (`0 ≤ x` gives `√(x x) = x`).
- `Mathlib/Algebra/Order/BigOperators/Ring/Finset.lean`: `Finset.sum_mul_sq_le_sq_mul_sq`
  (Cauchy–Schwarz for finite sums in a linearly ordered commutative semiring).
- `Mathlib/Analysis/SpecialFunctions/Log/Basic.lean`: `Real.log_le_sub_one_of_pos` (`0 < x` gives
  `log x ≤ x − 1`); `Mathlib/Analysis/Convex/Jensen.lean`: `ConcaveOn.le_map_sum` (Jensen for a
  concave function and nonnegative weights summing to `1`);
  `Mathlib/Analysis/Convex/SpecificFunctions/Basic.lean`: `strictConcaveOn_log_Ioi`.
- `Mathlib/Probability/ProductMeasure.lean`: `Measure.infinitePi` and
  `Measure.infinitePi_map_restrict` (restricting the product of probability measures to a finite
  set of coordinates gives `Measure.pi`); `Mathlib/Probability/UniformOn.lean`:
  `ProbabilityTheory.uniformOn`.
- `Mathlib/Probability/Martingale/Convergence.lean`: `Submartingale.ae_tendsto_limitProcess`
  (an `L¹`-bounded submartingale on a finite measure converges almost surely);
  `Mathlib/Probability/Martingale/Basic.lean`: `Supermartingale.neg`;
  `Mathlib/MeasureTheory/Integral/DominatedConvergence.lean`:
  `tendsto_integral_of_dominated_convergence`.
- `Mathlib/Probability/Moments/Variance.lean`: `ProbabilityTheory.meas_ge_le_variance_div_sq`
  (Chebyshev's inequality `μ {ω | c ≤ |X ω − E X|} ≤ Var X / c²`).

### From Tau Ceti

None of its declarations is used.

### From TauCetiRoadmap.ChannelCoding

- 1.1: `labelEntropy`, `finiteMutualInformation`, `IsChannel`, `jointMeasure`,
  `channelMutualInformation` (copied verbatim); `channelMutualInformation_eq_sum`: for nonnegative
  `p` and a channel `W`, `I(p, W) = Σ_a Σ_b p a · W a b · informationDensity p W a b`, with
  measurable singletons in both alphabets.
- 1.4: `productChannel` (copied verbatim).
- 1.5: `bec ε`, the binary erasure channel on outputs `Fin 3`.
- 2.1: `ChannelCode`, `errorProb`, `avgErrorProb` (copied verbatim).

## References

Numbering of propositions, theorems, equations and pages is that of the two arXiv versions cited;
the journal and conference versions may number differently.

- E. Arıkan, *Channel polarization: a method for constructing capacity-achieving codes for
  symmetric binary-input memoryless channels*, IEEE Trans. Inform. Theory 55 (2009), 3051–3073;
  arXiv:0807.3917v5.
- E. Arıkan and E. Telatar, *On the rate of channel polarization*, Proc. IEEE ISIT 2009,
  1493–1495; arXiv:0807.3806v3.
