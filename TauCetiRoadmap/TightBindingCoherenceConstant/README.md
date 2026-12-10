# Roadmap: The dimensionless coherence constant `C_N(d)` and the lattice mass gap

**Summary.** This roadmap studies one explicit sequence of real numbers and the gaps built from it. For `d ≥ 2` and `θ = π / (d + 1)`, the squared coherence constant is the closed form `C_N(d)² = 2 (d − 1) / ((d + 1) cos² θ) · (((d + 1)² + 2) / 6 · sin² θ − 1)`. It equals `1` at `d = 2` and `d = 3`, and `(99 − 42√5) / 5 > 1` at `d = 4`. It is strictly increasing from `d = 3` on, and for every `d ≥ 4` it lies strictly between `1` and `π² / 3 − 2`. As `d` grows, `C_N(d)` tends to `√(π² / 3 − 2)` without reaching it. Built from it are the dimensionless mass constant `C_N(d)² − 1`, which vanishes exactly at `d = 2, 3` and is positive from `d = 4` on, and the ratio `1 / C_N(d)²`. The second layer also proves the spectral gap `2 cos(π / (N + 1)) − 2 cos(2π / (N + 1)) > 0` between the two largest eigenvalues of the path `P_N`, equal to `1` at `N = 4`. It then shows that the smaller of the path gap and the mass constant is positive for `N ≥ 2` and `d ≥ 4`.

The roadmap builds on `GraphSpectra`, whose path-graph spectrum (`adjSpectrum_pathGraph`) is already in Tau Ceti and gives the path gap. `TightBindingAlphaModel` uses the constant and the mass constant as its dimensional gate. Its Layer 5 identifies `C_N(d)²` with the Robertson ratio of position and transport in the fundamental mode of the open tight-binding chain of `OpenTightBindingChain`, and with the energy–position uncertainty ratio of the chain's maximal-current state.

Layer 1 proves the values, the monotonicity, the two-sided bound and the limit of `C_N(d)`. Layer 2 builds the path gap, the mass constant, their minimum and the ratio `1 / C_N(d)²`. Every `d` and `N` is finite: the limit is approached by finite sizes and attained by none.

## Conventions

- **The coherence constant.** `theta d = Real.pi / ((d : ℝ) + 1)`, `coherenceConstantSq d = 2 * ((d : ℝ) - 1) / (((d : ℝ) + 1) * Real.cos (theta d) ^ 2) * (((((d : ℝ) + 1) ^ 2 + 2) / 6) * Real.sin (theta d) ^ 2 - 1)` and `coherenceConstant d = Real.sqrt (coherenceConstantSq d)`, together with `coherenceConstantInf = Real.sqrt (Real.pi ^ 2 / 3 - 2)`, `geometricGap d = coherenceConstant d - 1` and `deltaInf = coherenceConstantInf - 1`. At `d = 0, 1` the closed form takes the values `2` and `0`; every statement about its meaning is for `2 ≤ d`.
- **The label `N`.** The subscript in `C_N(d)` is a label, not a parameter: the argument is `d`, and `N` is used in Layer 2 for the number of vertices of the path `P_N`.
- **Gaps and ratio.** `chainSpectralGap N = 2 * Real.cos (Real.pi / (N + 1)) - 2 * Real.cos (2 * Real.pi / (N + 1))`, `massConstantSq d = coherenceConstantSq d - 1`, `latticeUnifiedGap N d = min (chainSpectralGap N) (massConstantSq d)` and `mandelstamTammRatio d = 1 / coherenceConstantSq d`.

## Layer 1: The coherence constant

### 1.1 Saturation at `d = 2, 3` and the closed form at `d = 4` (`coherenceConstantSq_two`, `coherenceConstantSq_three`, `coherenceConstantSq_four_eq`, `coherenceConstantSq_eq_one_iff`)

Prove `coherenceConstantSq 2 = 1`, `coherenceConstantSq 3 = 1`, `coherenceConstantSq 4 = (99 - 42 * Real.sqrt 5) / 5`, and, for `2 ≤ d`, `coherenceConstantSq d = 1 ↔ d = 2 ∨ d = 3`.
*Source:* `leanprover-community/physlib`, `PhyslibAlpha/CondensedMatter/TightBindingChain/MaxCurrentState/Variances.lean` (`uncertaintyRatio_sq_eq`: for `t ≠ 0` and `2 ≤ N` the squared ratio of the maximal-current state equals this closed form) and `MaxCurrentState/UncertaintyRatio.lean` (`uncertaintyRatio_eq_one_iff`). The value at `d = 4` is in none of the cited files; it is computed from `Real.cos_pi_div_five` (`cos²(π/5) = (3 + √5)/8`, `sin²(π/5) = (5 − √5)/8`).

*Needs:* Mathlib `Real.cos_pi_div_three`, `Real.cos_pi_div_four`, `Real.cos_pi_div_five`.

*Check:* at `d = 5`, `θ = π / 6` and the closed form is `28 / 27 ≈ 1.0370`.

### 1.2 Positivity at `d = 4`, monotonicity, and the two-sided bound (`geometricGap_four_pos`, `coherenceConstantSq_strictMonoOn`, `one_lt_coherenceConstantSq_lt`)

Prove `0 < geometricGap 4`, `StrictMonoOn coherenceConstantSq {d | 3 ≤ d}`, and `1 < coherenceConstantSq d ∧ coherenceConstantSq d < Real.pi ^ 2 / 3 - 2` for every `4 ≤ d`. The step from `d = 3` to `d = 4` is by the values of §1.1.
*Source:* `leanprover-community/physlib`, `PhyslibAlpha/CondensedMatter/TightBindingChain/MaxCurrentState/LongChainMonotonicity.lean` (`uncertaintyRatioSqForm_strictMonoOn`, monotone for `d ≥ 4` there, and `uncertaintyRatio_lt_sqrt_pi_sq_div_three_sub_two`) and `MaxCurrentState/UncertaintyRatio.lean` (`one_lt_uncertaintyRatio`).

*Needs:* §1.1; Mathlib `Real.pi_gt_d2`, `Real.sin_gt_sub_cube`.

### 1.3 Asymptotic limit and positive excess (`tendsto_coherenceConstant`, `deltaInf_pos`)

Prove `Tendsto coherenceConstant atTop (𝓝 coherenceConstantInf)` and `0 < deltaInf`. Here `atTop` means `d` finite and as large as one likes: by §1.2, `coherenceConstantSq d < π² / 3 − 2` for every `4 ≤ d`, so no `d` attains the limit.
*Proof sketch:* write the closed form through `Real.sinc` and pass to the limit with `Real.continuous_sinc`; `deltaInf_pos` is `π² / 3 − 2 > 1`, from `Real.pi_gt_three`.
*Source:* `leanprover-community/physlib`, `PhyslibAlpha/CondensedMatter/TightBindingChain/MaxCurrentState/LongChainLimit.lean` (`tendsto_uncertaintyRatio`, `one_lt_sqrt_pi_sq_div_three_sub_two`).

*Needs:* Mathlib `Real.continuous_sinc`, `Real.pi_gt_three`.

## Layer 2: The path gap, the mass constant, and the unified gap

### 2.1 Spectral gap of the path (`chainSpectralGap_pos`, `chainSpectralGap_four`, `chainSpectralGap_eq_adjSpectrum_gap`)

The two largest eigenvalues of the adjacency matrix of `P_N` are `2 cos(π / (N + 1))` and `2 cos(2π / (N + 1))`, so `chainSpectralGap N` is the gap between them (for the open tight-binding chain `-t A(P_N)` with `t > 0`, the gap between its two lowest energies in units of `t`). Prove that reading: for `2 ≤ N` there are `l₁, l₂` in `(pathGraph N).adjSpectrum`, with `l₂` in the spectrum with one copy of `l₁` removed, such that `l₁` bounds the spectrum, `l₂` bounds what remains, and `l₁ − l₂ = chainSpectralGap N` (the values `2 cos(π j / (N + 1))`, `j = 1, …, N`, of `adjSpectrum_pathGraph` strictly decrease in `j`). Prove also `0 < chainSpectralGap N` for `2 ≤ N`, and `chainSpectralGap 4 = 1`, from `2 cos(π / 5) = φ` and `2 cos(2π / 5) = φ − 1`.
*Source:* A. E. Brouwer and W. H. Haemers, *Spectra of Graphs*, Springer Universitext (2012), §1.4.4 (*The path*, p. 9).

*Needs:* Tau Ceti `SimpleGraph.adjSpectrum_pathGraph`, `SimpleGraph.largestEigenvalue_pathGraph_four`; Mathlib `Real.cos_lt_cos_of_nonneg_of_le_pi`.

*Check:* at `N = 1`, `chainSpectralGap 1 = 2 cos(π / 2) − 2 cos π = 2`, although `P_1` has a single eigenvalue: the gap reading needs `2 ≤ N`.

### 2.2 The mass constant (`massConstantSq_two`, `massConstantSq_three`, `massConstantSq_four_eq`, `massConstantSq_pos`, `massConstantSq_eq_zero_iff`)

Prove `massConstantSq 2 = 0`, `massConstantSq 3 = 0`, `massConstantSq 4 = (94 - 42 * Real.sqrt 5) / 5`, `0 < massConstantSq d` for `4 ≤ d`, and, for `2 ≤ d`, `massConstantSq d = 0 ↔ d = 2 ∨ d = 3`. The gap opens in one step at `d = 4`, where the largest eigenvalue of `P_4` is the golden ratio and `massConstantSq 4 ≈ 0.017`. From there it grows strictly towards `π² / 3 − 3 ≈ 0.290` (§§1.2–1.3) without reaching it.

*Needs:* §§1.1–1.2.

### 2.3 The unified lattice gap (`latticeUnifiedGap_pos`, `latticeUnifiedGap_four_four`)

For `2 ≤ N` and `4 ≤ d`, prove `0 < latticeUnifiedGap N d`, and prove `latticeUnifiedGap 4 4 = massConstantSq 4`, since `massConstantSq 4 < 1 = chainSpectralGap 4`.

*Needs:* §§2.1–2.2.

### 2.4 The Mandelstam–Tamm ratio (`mandelstamTammRatio_two`, `mandelstamTammRatio_three`, `mandelstamTammRatio_lt_one`, `one_sub_mandelstamTammRatio`)

Prove `mandelstamTammRatio 2 = 1`, `mandelstamTammRatio 3 = 1`, `mandelstamTammRatio d < 1` for `4 ≤ d`, and `1 - mandelstamTammRatio d = massConstantSq d / coherenceConstantSq d` when `coherenceConstantSq d ≠ 0`. With nonzero hopping and `2 ≤ d`, `1 / C_N(d)²` is the ratio `⟨J⟩² / (4 Var H · Var X)` of the maximal-current state of the open chain, so the Mandelstam–Tamm and Cramér–Rao bounds of that state are attained exactly at `d = 2, 3`. That ratio follows from the two identities of `TightBindingAlphaModel` §5.3 for the maximal-current state, `|⟨J⟩| = maxCurrent = 2 |a t| cos θ_d` and `Var H · Var X = C_N(d)² (a t cos θ_d)²`.
*Source:* `leanprover-community/physlib`, `PhyslibAlpha/CondensedMatter/TightBindingChain/MaxCurrentState/MandelstamTamm.lean` (`mandelstamTammRatio_maxCurrentState`) and `Current/MandelstamTamm.lean` (`mandelstam_tamm`, `cramer_rao`).

*Needs:* §§1.1–1.2, §2.2.

## Scope and ownership

- This roadmap owns `theta`, `coherenceConstantSq`, `coherenceConstant`, `coherenceConstantInf`, `geometricGap`, `deltaInf`, `chainSpectralGap`, `massConstantSq`, `latticeUnifiedGap` and `mandelstamTammRatio`, all as closed forms in `d` or `N`.
- The identification of `C_N(d)²` with uncertainty ratios of the open tight-binding chain is `TightBindingAlphaModel` Layer 5, which uses the chain of `OpenTightBindingChain`.
- The path-graph spectrum belongs to `GraphSpectra` and is already in Tau Ceti.
- The constant and its long-chain behaviour are formalized in physlib under `PhyslibAlpha/CondensedMatter/TightBindingChain/MaxCurrentState/`; this roadmap builds them over Mathlib and Tau Ceti and cites them as prior work.

## Exact supplier contracts

### From GraphSpectra

- `SimpleGraph.adjSpectrum_pathGraph` and `SimpleGraph.largestEigenvalue_pathGraph_four` (`TauCeti/Combinatorics/SimpleGraph/PathGraph/AdjSpectrum.lean`), used in §2.1.

## References

- A. E. Brouwer and W. H. Haemers, *Spectra of Graphs*, Springer Universitext (2012), DOI `10.1007/978-1-4614-1939-6`, §1.4.4 (*The path*, p. 9).
- `leanprover-community/physlib` (prior formalization; paths at commit `7e0bd142f6`, 2026-12-10):
  - `PhyslibAlpha/CondensedMatter/TightBindingChain/MaxCurrentState/Variances.lean` (`uncertaintyRatio_sq_eq`)
  - `PhyslibAlpha/CondensedMatter/TightBindingChain/MaxCurrentState/UncertaintyRatio.lean` (`uncertaintyRatio_eq_one_iff`, `one_lt_uncertaintyRatio`)
  - `PhyslibAlpha/CondensedMatter/TightBindingChain/MaxCurrentState/LongChainMonotonicity.lean` (`uncertaintyRatioSqForm_strictMonoOn`)
  - `PhyslibAlpha/CondensedMatter/TightBindingChain/MaxCurrentState/LongChainLimit.lean` (`tendsto_uncertaintyRatio`, `one_lt_sqrt_pi_sq_div_three_sub_two`)
  - `PhyslibAlpha/CondensedMatter/TightBindingChain/MaxCurrentState/MandelstamTamm.lean` (`mandelstamTammRatio_maxCurrentState`)
