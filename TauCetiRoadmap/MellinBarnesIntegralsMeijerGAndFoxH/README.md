# Roadmap: Integral Transforms: Mellin–Barnes Integrals, Meijer G and Fox H

**Summary.** A Mellin–Barnes integral is a contour integral of a ratio of products of Gamma
functions against a power `z^{−s}`. The Meijer `G`-function and the Fox `H`-function are the
general such integrals, and the elementary, Bessel and hypergeometric functions are among their
special cases. This roadmap proves:

- for a kernel `K(s)` that is a ratio of products of `Γ(b + βs)` and `Γ(1 − a − αs)` with
  positive weights: the bound `C(1 + |Im s|)^K e^{−πΔ|Im s|/2}` on vertical strips away from the
  poles, the exact size `C_± |τ|^{γ(σ)} e^{−πΔ|τ|/2}` on each vertical line, and integrability of
  `K(s) z^{−s}` along rays to `−∞` when `κ > 0`, or `κ = 0` and `|z| < ρ`;
- for separated families of poles, `Δ > 0` and `|ph z| < πΔ/2`: the Fox `H`-function as an
  integral over a separating contour, independent of the contour and holomorphic in `z`; its
  Mellin transform `K(s)` on the strip between the two families of poles; and the Mellin
  convolution of two `H`-functions as the `H`-function of the concatenated parameters;
- for the Meijer `G`-function (unit weights) with separated poles: convergence of the residue
  series over the left poles and its equality with the loop integral when `p < q`, or `p = q` and
  `|z| < 1`; agreement with the line integral in `|ph z| < (m + n − (p + q)/2)π`; holomorphy on
  the Riemann surface of the logarithm, minus `|z| = 1` outside that sector when `p = q`; the
  residue formula as a sum of `m` regularized `ₚF_{q−1}` when the `b_j`, `j ≤ m`, are pairwise
  incongruent modulo `1`; and the inversion and shift formulas;
- Barnes's second lemma on every separating contour, when none of `a, b, c, a + d, b + d, c + d`
  is a non-positive integer;
- for `f` continuous on `(0, ∞)`, `O(x^{−b})` at `∞` with `b > 1`, with an expansion
  `f₀ + Σ A_k x^{α_k}` at `0⁺` and a Mellin transform decaying faster than every power on vertical
  strips: `Σ_{n≥1} f(nx) = x⁻¹ ∫₀^∞ f − f₀/2 + Σ_{k<N} A_k ζ(−α_k) x^{α_k} + O(x^{Re α_N})` as
  `x → 0⁺`.

It is a synthesis of several monographs and tables (Paris–Kaminski, Prudnikov–Brychkov–Marichev,
Yakubovich–Luchko, Brychkov–Marichev–Savischenko and the Bertrand–Bertrand–Ovarlez chapter of
Poularikas), not a transcription of any one of them. Its nearest roadmaps are
[SpecialFunctionsGeneralizedHypergeometric](../SpecialFunctionsGeneralizedHypergeometric/README.md),
whose Mellin–Barnes integrals for `ₚF_q` with `p ≤ q + 1` it extends to general Gamma products,
[SpecialFunctionsHypergeometric](../SpecialFunctionsHypergeometric/README.md) and
[SpecialFunctionsGamma](../SpecialFunctionsGamma/README.md), whose Barnes integrals it consumes,
[AsymptoticExpansions](../AsymptoticExpansions/README.md), whose line shifting, continued
transforms and Gamma bounds it uses, and MellinTransformOnWeightedSpaces,
whose transform-side inversion it applies.

## How to read the build

Layer 1 proves the estimates for Gamma-product kernels on which everything else rests: a strip
bound, the exact size on vertical lines and the rule for rays. Layer 2 defines the separating
contour and the Fox `H`-function and proves its independence of the contour, holomorphy, Mellin
transform and convolution theorem. Layer 3 treats the Meijer `G`-function, the case of unit
weights, with its three contour forms, residue formula, symmetries, examples and Barnes's second
lemma. Layer 4 expands harmonic sums. Layer 1 uses
[ZerosOfLFunctions](../ZerosOfLFunctions/README.md) §§1.2–1.3 and AsymptoticExpansions §8.6.
Layer 2 uses Layer 1, AsymptoticExpansions §8.2,
MellinTransformOnWeightedSpaces §3.2 and Tau Ceti's uniqueness of Mellin transforms on a line.
Layer 3 uses Layers 1 and 2, ZerosOfLFunctions §1.2, SpecialFunctionsGamma §9.2,
[SpecialFunctionsBessel](../SpecialFunctionsBessel/README.md) §5.3,
SpecialFunctionsHypergeometric §§4.2, 6.3 and AsymptoticExpansions §8.7. Layer 4 uses
AsymptoticExpansions §§8.2–8.3 and Tau Ceti's harmonic-sum rule and growth of `ζ`. Every bold
headline
with a Lean name is stated in `Suggested.lean`; the other
headlines are targets of the same standing, stated in prose.

## Conventions

- Functions are written in the logarithmic variable `w`, with `z = e^w`, so that `z^{−s}` is
  `e^{−sw}` and no branch of `log z` enters a definition. On the slit plane the classical function
  of `z` is the function at `w = log z` (principal logarithm); on the Riemann surface of the
  logarithm it is the function at any `w` over `z`. Complex powers of positive reals go through
  the real logarithm.
- A parameter set (`FoxHParams`) lists pairs `(a_j, α_j)` and `(b_j, β_j)` with positive weights in
  four groups: `aTop` (`j ≤ n`, numerator factors `Γ(1 − a_j − α_j s)`), `aBot` (`j > n`,
  denominator factors `Γ(a_j + α_j s)`), `bTop` (`j ≤ m`, numerator factors `Γ(b_j + β_j s)`) and
  `bBot` (`j > m`, denominator factors `Γ(1 − b_j − β_j s)`). The kernel (`foxHKernel`) is
  `K(s) = N(s)/D(s)` with `N(s) = ∏_{j≤m} Γ(b_j + β_j s) ∏_{j≤n} Γ(1 − a_j − α_j s)` and
  `D(s) = ∏_{j>m} Γ(1 − b_j − β_j s) ∏_{j>n} Γ(a_j + α_j s)`, with denominators
  written as reciprocal Gamma functions, which are entire; the integrand is `K(s) e^{−sw}`
  (`foxHIntegrand`). This is the convention of Prudnikov–Brychkov–Marichev and Yakubovich–Luchko;
  Paris–Kaminski's `z^s` with `Γ(b − βs)` is the same after `s ↦ −s`.
- `p` and `q` are the numbers of `a`'s and `b`'s; for the Meijer `G`-function (`MeijerGParams`,
  all weights `1`) the parameter lists are of complex numbers and `toFoxH` attaches unit weights.
- The constants are `Δ = Σ_{j≤n} α_j − Σ_{j>n} α_j + Σ_{j≤m} β_j − Σ_{j>m} β_j` (`delta`;
  Prudnikov–Brychkov–Marichev's `a*`, and `2c* = 2(m + n) − p − q` for `G`),
  `κ = Σ β_j − Σ α_j` (`kappa`; Paris–Kaminski's `κ`, Prudnikov–Brychkov–Marichev's `Δ`) and
  `ρ = ∏ β_j^{β_j} / ∏ α_j^{α_j}` (`radius`; the reciprocal of Paris–Kaminski's `h`).
- Left poles are those of the factors `Γ(b_j + β_j s)`, `j ≤ m`, right poles those of
  `Γ(1 − a_j − α_j s)`, `j ≤ n` (`leftPoles`, `rightPoles`); they are sets, so coincident poles
  of several factors are one pole of higher order. `Separated` is their disjointness.
- Lines are parametrized as `c + τ i` with Lebesgue measure `dτ`, and the factor `(2π)⁻¹` stands
  in front of every line integral, as in Mathlib's `mellinInv`. A line integral that is not
  absolutely convergent is never used: statements that need its value carry an `Integrable`
  conjunct or hypothesis.
- Residues are Tau Ceti's `TauCeti.Contour.residue`; the Mellin transform is Mathlib's `mellin`
  with `HasMellin` and `MellinConvergent`, and the Mellin convolution is Tau Ceti's
  `TauCeti.mellinConv`, `(f ⋆ g)(x) = ∫₀^∞ f(y) g(x/y) dy/y`.
- Regularized hypergeometric functions are Mathlib's `Complex.regularizedHGFun`, with multisets
  of parameters, whose coefficients divide by `∏ Γ(b + k)`; at a pole of `Γ` this is the junk
  division by `0`, which equals the true value `0` of the reciprocal Gamma function.

## Layer 1: Gamma-product kernels

### 1.1 Parameters, kernels and poles

Sources: Paris–Kaminski §2.4, (2.4.1)–(2.4.3), p. 63, and the remark on p. 63 that these are the
Fox and Meijer functions; Prudnikov–Brychkov–Marichev vol. 3, 8.3.1.1, p. 626, with `a*`, `Δ`
and `δ` on p. 627; Yakubovich–Luchko (1.50)–(1.53), p. 7.

Definitions: `FoxHParams` with `foxHKernel`, `foxHIntegrand`, `delta`, `kappa`, `radius`,
`leftPoles`, `rightPoles`, `Separated` and `LineAvoidsPoles` (the line `Re s = c` meets no
pole), as in the Conventions.

**Checks.**

- For `G^{2,1}_{2,3}` with `a = (0.3; 0.8 + 0.2i)`, `b = (0.1, 0.45; 0.6)`,
  `Δ = 2 + 1 − 1 − 1 = 1 = 2c*` with `c* = m + n − (p + q)/2 = 1/2`.
- For `H^{1,0}_{0,1}[z | (0, β)]` the kernel is `Γ(βs)`, `Δ = κ = β`, and `ρ = β^β`; at `β = 1/2`,
  `ρ = 2^{−1/2} ≈ 0.70711`.
- The kernel of `e^{−z}` (`bTop = (0, 1)`, other groups empty) at `s = 1/2` is `Γ(1/2) ≈ 1.7724539`.
- Negative control: with Paris–Kaminski's `h = ∏ α^α / ∏ β^β` in place of `ρ`, the example of 1.3
  (`α = 1, 1`, `β = 2`) would have radius `1/4` instead of `4`, and the convergent ray integral at
  `|z| = 3` would be classed as divergent.
- For Barnes's second lemma (3.5) the left poles `−a − k`, `−b − k`, `−c − k` and right poles
  `d + k`, `k` (`k ∈ ℕ`) are disjoint exactly when none of `a, b, c, a + d, b + d, c + d` is in
  `{0, −1, −2, …}`.

*Needs:* Mathlib `Complex.Gamma`.

### 1.2 Strip bounds and the size on vertical lines

Sources: Paris–Kaminski (2.4.4), p. 64, from Stirling's formula; Prudnikov–Brychkov–Marichev
vol. 3, p. 627 (the convergence conditions of 8.3.1.1, in terms of `a*` and `δ`).

**Strip bound** (`exists_norm_foxHKernel_le`). For `u ≤ v` and `η > 0` there are `C` and `K` with
`‖K(s)‖ ≤ C (1 + |Im s|)^K e^{−πΔ|Im s|/2}` for every `s` with `u ≤ Re s ≤ v` at distance at least
`η` from every pole.

**Size on vertical lines** (`tendsto_norm_foxHKernel_vertical`). On the line `Re s = σ`, with
`γ(σ) = Re(Σ b_j − Σ a_j) + σκ + (p − q)/2` (`verticalExponent`), there are constants
`C₊, C₋ > 0` such that `‖K(σ ± τi)‖ / (τ^{γ(σ)} e^{−πΔτ/2}) → C_±` as `τ → +∞`.

Route: on a strip every factor has real part in a bounded interval. For the strip bound, each
Gamma factor is bounded by AsymptoticExpansions §8.6 away from its poles, and each reciprocal
factor by the same estimate from below for `|Im s|` large (ZerosOfLFunctions §1.3), with
compactness for `|Im s|` bounded. For the size on a line, apply ZerosOfLFunctions §1.3
(`log |Γ(x + iy)| = (x − 1/2) log |y| − π|y|/2 + log(2π)/2 + O(1/|y|)` uniformly for `x` in compact
sets) to each factor, for example to `Γ(b + βs)` with `x = Re b + βσ`, `y = Im b + βτ`. Summing the
exponents gives `γ(σ)` and the rate `πΔ/2`. The constants `C_±` differ through factors such as
`e^{∓π Im b/2}`.

**Checks.**

- For `e^{−z}`, `|Γ(1/2 + τi)| e^{πτ/2} = 2.50662827…` at `τ = 10` and `40`, which is
  `√(2π)`; here `Δ = 1`, `γ(1/2) = 0`.
- For the Fox kernel with `a = ((0.3, 0.5); (0.2, 1.5))`,
  `b = ((0.4, 2), (0.1 + 0.3i, 0.7); (0.25, 0.6))` (`Δ = 1.1`, `κ = 1.3`), the ratio of the
  second headline at `σ = 0.1` (`γ = −0.12`) is `1.98538`, `1.98956`, `1.99062` at
  `τ = 50, 200, 800`, and `5.11039` at `τ = −800`; at `σ = −0.3` (`γ = −0.64`) it is `1.57775`,
  `1.58394`, `1.58549`.
- On the strip `−0.4 ≤ σ ≤ 0.2` of the same kernel, `max_σ ‖K‖ e^{πΔτ/2} / τ^{γ_max}` is `2.0959`,
  `2.1051`, `2.1068` at `τ = 20, 100, 400`.
- Negative control: with `(q − p)/2` in place of `(p − q)/2` in `γ`, the ratio at `σ = 0.1` is
  `0.00995` and `0.00249` at `τ = 200, 800`, tending to `0`.
- For Barnes's integrand (3.5; `Δ = 4`, `κ = 0`, `γ = −2`), `‖K(−0.2 + τi)‖ e^{2πτ}` is `1.4222`
  and `0.37787` at `τ = 5, 10`, about `35.6/τ²` and `37.8/τ²`.

*Needs:* 1.1; ZerosOfLFunctions §1.3; AsymptoticExpansions §8.6.

### 1.3 Rays to the left

Sources: Paris–Kaminski (2.4.5), p. 65, Lemma 2.5 (Rule 2), p. 66, and the rule for the direction
of the loops, p. 67; Prudnikov–Brychkov–Marichev vol. 3,
8.2.1.1, p. 617, for the Meijer case.

**Rule 2** (`integrableOn_foxHIntegrand_ray`). If `κ > 0`, or `κ = 0` and `Re w < log ρ`, then for
every `σ` and every `η` such that no pole with real part at most `σ` has imaginary part `η`, the
integrand `K(s) e^{−sw}` is integrable along the ray `s = x + ηi`, `x ≤ σ`.

Route: on the ray the real parts of the arguments of the factors leave every compact set, so the
vertical-strip estimates of 1.2 do not apply. The factors `Γ(1 − a − αs)` and `1/Γ(1 − b − βs)` have
arguments tending to `+∞` with fixed imaginary part, inside the sector `|ph s| ≤ π − δ`. The
reflection formula turns `Γ(b + βs)` into `π/(sin π(b + βs) Γ(1 − b − βs))` and `1/Γ(a + αs)` into
`sin π(a + αs) Γ(1 − a − αs)/π`, again with arguments in the sector. The sines in denominators are
bounded below on the ray: `Im(b + βs) = Im b + βη` is fixed and non-zero, since if it vanished every
left pole `−(b + k)/β` of this factor would have imaginary part `η`, and infinitely many of them
have real part at most `σ`, which the hypothesis excludes. Stirling on the sector, ZerosOfLFunctions
§1.2 (uniform on `|ph s| ≤ π − δ`, as Paris–Kaminski (2.4.4), p. 64, uses it), then gives
`log |K(x + ηi)| = −κ |x| log |x| + |x|(κ − log ρ) + O(log |x|)` as `x → −∞`, and
`|e^{−sw}| = e^{|x| Re w + η Im w}`. The mirror statement for rays to `+∞` (with `κ < 0`, or `κ = 0`
and `Re w > log ρ`) follows by `s ↦ −s` and is a prose target.

**Checks.**

- For `a = (0.2; 0.7)`, `b = ((0.3, 2))` with unit `α`'s, `κ = 0` and `ρ = 4`: at `|z| = 3` the
  integrand on the ray `Im s = 1/2` has modulus `1.08·10^{−3}`, `9.74·10^{−9}`, `2.78·10^{−26}` at
  `x = −20, −60, −200`.
- Negative control: at `|z| = 5 > ρ` the same moduli are `29.5`, `1.99·10^5`, `6.52·10^{18}`.
- For `G` with `p = q` (so `κ = 0`, `ρ = 1`) the condition is `|z| < 1`, the classical one of
  Prudnikov–Brychkov–Marichev 8.2.1.1.

*Needs:* 1.1; ZerosOfLFunctions §1.2; Mathlib `Complex.Gamma_mul_Gamma_one_sub`.

## Layer 2: Separating contours and the Fox `H`-function

### 2.1 The contour integral and its independence

Sources: Paris–Kaminski §2.4, Lemma 2.4 (Rule 1), p. 66, and (2.4.6), p. 66;
Prudnikov–Brychkov–Marichev vol. 3, 8.3.1.1 and its conditions, pp. 626–627, and 8.3.2.5, p. 628;
Yakubovich–Luchko (1.50)–(1.53), p. 7.

**Definition** (`foxHContour`). For a line `Re s = c`, the line integral
`(2π)⁻¹ ∫ K(c + τi) e^{−(c+τi)w} dτ`, plus the residues of the integrand at the left poles with
real part above `c`, minus the residues at the right poles with real part below `c`. This is the
integral over a contour that follows the line and makes detours around the finitely many poles on
the wrong side.

**Definition** (`foxHLog`, with `foxHAbscissa`). The Fox `H`-function in the logarithmic variable,
`foxHContour` on a line meeting no pole, chosen by `Classical.epsilon`. Its value is specified when
the parameters are separated, `Δ > 0` and `|Im w| < πΔ/2`, and is not used otherwise. A line
meeting no pole always exists, because the real parts of the poles form a countable set, so
`Classical.epsilon` returns an admissible line, and by the next theorem every admissible line
gives the same value.

**Independence of the contour** (`foxHLog_eq_foxHContour`). If the parameters are separated,
`Δ > 0`, `|Im w| < πΔ/2` and the line `Re s = c` meets no pole, then the integrand is integrable on
the line and `foxHLog P w = foxHContour P c w`.

**Holomorphy** (`differentiableOn_foxHLog`). Under the same conditions on the parameters,
`foxHLog P` is holomorphic on the strip `|Im w| < πΔ/2`.

Route: integrability is 1.2 with `|e^{−(c+τi)w}| = e^{−c Re w + τ Im w}`. Moving the line from `c`
to `c'` crosses finitely many poles; AsymptoticExpansions §8.2 (the line shift with residues under
absolute integrability on both lines and decay on the strip, from 1.2) shows that the change of
the line integral is cancelled by the change of the residue terms. Holomorphy: differentiate
under the integral sign on a compact subset of the strip, dominated by 1.2; the residue terms are
finite sums of exponential polynomials in `w`. In the variable `z` the strip is the sector
`|arg z| < πΔ/2` of Paris–Kaminski (2.4.6).

**Checks.**

- For `H^{1,0}_{0,1}[z | (0, β)] = β⁻¹ exp(−z^{1/β})`, at `z = 1.7 e^{0.2βi}` the line integral at
  `c = 0.4` is `0.098864 − 0.063950i` for `β = 1/2` and `0.13467 − 0.035686i` for `β = 2`, equal to
  the closed form to 15 digits.
- For Barnes's integrand (3.5) at `w = 0`, the line `Re s = −0.2` gives `2.33868 − 0.77387i`; the
  line `Re s = 0.1` gives `−0.63976 + 0.13873i`, and subtracting the residue
  `−2.97844 + 0.91260i` at the right pole `0` (to the left of that line) gives `2.33868 − 0.77387i`
  again.
- Negative control: adding that residue instead gives `−3.61819 + 1.05133i`.
- For `G^{1,1}_{1,1}(z | 1 − a; 0) = Γ(a)(1 + z)^{−a}` (`Δ = 2`), the strip is the slit plane
  `|Im w| < π`; at `a = 0.6 + 0.3i` the moduli `6.4999`, `13.754`, `97.985` at `z = e^{iθ}`,
  `θ = 3.0, 3.1, 3.14`, grow without bound towards the edge `z = −1`.

*Needs:* 1.1–1.2; AsymptoticExpansions §8.2.

### 2.2 The Mellin transform

Sources: Prudnikov–Brychkov–Marichev vol. 3, 8.3.1.1, p. 626, read as a Mellin inversion;
Brychkov–Marichev–Savischenko 3.36.1.1, p. 535, for `G`; Yakubovich–Luchko (1.50), p. 7.

**Mellin transform** (`hasMellin_foxHLog`). If `Δ > 0`, `|Im w₀| < πΔ/2` and `Re s` lies strictly
between the real parts of the left poles and those of the right poles, then
`x ↦ H(w₀ + log x)` has Mellin transform `e^{−s w₀} K(s)` at `s`.

Route: by 2.1, `H(w₀ + log x) = mellinInv c F x` with `F(s) = e^{−s w₀} K(s)` for every `c` in the
gap between the poles; `F` is holomorphic on the gap and integrable on its lines with uniform
decay on closed substrips (1.2, since `|e^{−s w₀}| = e^{−σ Re w₀ + τ Im w₀}`), so
MellinTransformOnWeightedSpaces §3.2 (inversion from the transform side) gives the transform. The
transform of `G` (Brychkov–Marichev–Savischenko 3.36.1.1 with `ω = e^{w₀}`) is the case of unit
weights, on `−min_{j≤m} Re b_j < Re s < 1 − max_{j≤n} Re a_j` when `2(m + n) > p + q`.

**Checks.**

- `∫₀^∞ x^{s−1} β⁻¹ e^{−x^{1/β}} dx = Γ(βs)` at `s = 0.8 + 1.3i`: `0.49759 − 0.80627i` for
  `β = 1/2` and `0.021094 + 0.12203i` for `β = 2`, both sides.
- For `G^{1,1}_{1,1}(x | 1 − a; 0) = Γ(a)(1 + x)^{−a}` the gap is `0 < Re s < Re a` and the
  transform `Γ(s)Γ(a − s)` is the Beta integral.
- Negative control: for `G^{1,0}_{0,1}(x | 0) = e^{−x}` the gap is `Re s > 0`; at `s = 0` the
  transform `Γ(0)` is a pole and `∫₀^∞ x^{−1} e^{−x} dx` diverges.

*Needs:* 2.1; MellinTransformOnWeightedSpaces §3.2; Mathlib `HasMellin`, `mellinInv`.

### 2.3 The convolution theorem

Sources: Prudnikov–Brychkov–Marichev vol. 3, 2.24.1.1, p. 346 (the integral of a product of two
`G`-functions), of which this is the Mellin-convolution form.

Definition: `append`, the concatenation of two parameter sets group by group. Its kernel is the
product of the two kernels, its poles the unions, and `Δ` is additive.

**Convolution** (`mellinConv_foxHLog`). If `Δ_P, Δ_Q > 0`, `|Im w₁| < πΔ_P/2`,
`|Im w₂| < πΔ_Q/2`, and some line `Re s = c` lies strictly between all left poles and all right
poles of `P` and `Q`, then for `x > 0`
`(H_P(w₁ + log ·) ⋆ H_Q(w₂ + log ·))(x) = H_{P⊕Q}(w₁ + w₂ + log x)`, where `P ⊕ Q` is `append`.

Route: both functions are Mellin convergent at `c` (2.2), so Tau Ceti's
`TauCeti.hasMellin_mellinConv` gives the transform `e^{−s(w₁+w₂)} K_P(s) K_Q(s)` of the
convolution at every `s` of the common gap; this is the transform of the right side by 2.2. The
convolution is continuous on `(0, ∞)` (dominated convergence), and Tau Ceti's uniqueness of a
function from its Mellin transform on one line (`TauCeti/Analysis/MellinTransform/Uniqueness.lean`,
almost everywhere) with continuity of both sides gives equality everywhere.

**Checks.**

- `(e^{−x} ⋆ e^{−x})(0.9) = 0.258534336…`, equal to `G^{2,0}_{0,2}(0.9 | 0, 0)` as a line integral
  at `c = 1/2` and to `2K₀(2√0.9)`.
- `append` of the parameters of `e^{−z}` with themselves has the kernel `Γ(s)²` and the single
  left pole `0` of order `2` (pole sets are sets): its residue of `Γ(s)² e^{−sw}` is
  `−w − 2γ = −1.0490708` at `w = log 0.9`. Negative control: counting the pole twice as two
  simple poles of residue `1` would give `2`.
- `Δ` is additive: `Δ = 1 + 1 = 2` for that convolution, and the strip `|Im w| < π` is the slit
  plane, where `2z^{(a+b)/2} K_{a−b}(2√z)` is holomorphic.
- Negative control: the convolution theorem fails for the additive convolution:
  `∫₀^x e^{−y} e^{−(x−y)} dy = x e^{−x} = 0.36591` at `x = 0.9`, not `0.25853`.

*Needs:* 2.2; Tau Ceti uniqueness on one line, `TauCeti.mellinConv`,
`TauCeti.hasMellin_mellinConv`.

## Layer 3: The Meijer `G`-function

### 3.1 Three contours and their agreement

Sources: Prudnikov–Brychkov–Marichev vol. 3, 8.2.1.1, p. 617 (the contours `L_{−∞}`, `L_{+∞}`,
`L_{iγ∞}` and their conditions), 8.2.2.3, p. 618 (residue series) and 8.2.2.7, p. 618
(analyticity in `|arg z| < c*π` and continuation across `|z| = 1`), and 8.3.2.21, p. 629 (`H`
with unit weights is `G`); Yakubovich–Luchko
(1.46)–(1.47), p. 6; Paris–Kaminski p. 63 and Lemmas 2.4–2.5, p. 66; Brychkov–Marichev–Savischenko
§3.36, p. 533 (the series at `0` and at `∞` with their conditions).

Definitions: `MeijerGParams` with `p`, `q`, `m`, `n` and `toFoxH`; `domain`, the set of all `w`
when `p ≠ q` and, when `p = q`, the half-planes `Re w ≠ 0` together with the strip
`|Im w| < (m + n − p)π`; `foxHLoop`, the loop from `−∞ − ηi` to `σ − ηi`, up to `σ + ηi` and back to
`−∞ + ηi`, with the factor `(2πi)⁻¹`.

**Definition** (`meijerGLog`). The sum of the residues of `K(s) e^{−sw}` at the left poles when
`p < q`, or `p = q` and `Re w < 0`; minus the sum at the right poles when `p > q`, or `p = q` and
`Re w > 0`; and `foxHLog` when `p = q` and `Re w = 0`.

**Residue series** (`hasSum_meijerGLog`). For separated parameters with `p < q`, or `p = q` and
`Re w < 0`, the residues at the left poles are summable with sum `meijerGLog P w`.

**Loop form** (`meijerGLog_eq_foxHLoop`). Under the same conditions, if all left poles lie in the
open half-strip `Re s < σ`, `|Im s| < η` and no right pole lies in its closure, the integrand is
integrable along both rays of the loop and `meijerGLog P w = foxHLoop P.toFoxH σ η w`.

**Agreement** (`meijerGLog_eq_foxHContour`). For separated parameters with `Δ = 2c* > 0` and
`|Im w| < πΔ/2`, `meijerGLog P w = foxHContour P.toFoxH c w` on every line `Re s = c` meeting no
pole.

**Holomorphy** (`differentiableOn_meijerGLog`). For separated parameters `meijerGLog P` is
holomorphic on `domain`.

Route: the loop form is the residue theorem on the truncated loop (Mathlib's rectangle theorem
with Tau Ceti's residues), the left side of the truncation tending to `0` and the rays being
integrable by 1.3 (`κ = q − p > 0`, or `κ = 0`, `ρ = 1` and `Re w < 0`); summability follows by
letting the truncation run through the gaps between successive left poles: on the vertical
segments `Re s = σ_N → −∞` at a fixed distance from the poles, Stirling on the sector
(ZerosOfLFunctions §1.2) after reflection bounds the integrand as in 1.3. Agreement: close the
line of 2.1 to the left (for `p < q`, or `p = q`, `Re w < 0`) or to the right (`p > q`, or
`p = q`, `Re w > 0`) by 1.3 and its mirror; at `p = q`, `Re w = 0` the two sides coincide by
definition. Holomorphy: the series converge locally uniformly on their
regions, 2.1 covers the strip, and agreement glues them.

**Checks.**

- `G^{2,1}_{2,3}(0.7e^{0.3i})` with the parameters of 1.1: the line integral at `c = 0.05` is
  `0.0368561791791849 − 0.152852095025975i`, equal to the value of mpmath's Meijer `G` routine
  and to the residue formula (3.2).
- At `z = −2`, outside the sector `|arg z| < π/2` of the line, the loop with `σ = 1/2`, `η = 1`
  for `G^{1,0}_{0,1}(z | 0) = e^{−z}` gives `7.3890561`, which is `e²`.
- For `p = q = 1`, `m = n = 1`, the domain is the whole `w`-plane minus the lines
  `Re w = 0, |Im w| ≥ π`, which over `z` is the plane minus `z = −1` on every sheet.
- Negative control: for `m = 0` and `p < q` there are no left poles and `meijerGLog` is `0`, as
  the loop of Prudnikov–Brychkov–Marichev 8.2.1.1 then encloses nothing; a definition through the
  line integral would be undefined there (`Δ = 2n − p − q < 0`).

*Needs:* 1.1–1.3, 2.1; ZerosOfLFunctions §1.2; Mathlib
`Complex.integral_boundary_rect_eq_zero_of_differentiableOn`; Tau Ceti
`TauCeti.Contour.residue`.

### 3.2 The residue formula

Sources: Prudnikov–Brychkov–Marichev vol. 3, 8.2.2.3, p. 618; Brychkov–Marichev–Savischenko
§3.36, p. 533; DLMF 16.17.2 (in unregularized form).

Definitions: `residueCoeff`, `residueUpper`, `residueLower`, the coefficient and the parameters of
the `k`-th term below.

**Residue formula** (`meijerGLog_eq_sum_regularizedHGFun`). For separated parameters with
`b_j − b_k ∉ ℤ` for distinct `j, k ≤ m`, and `p < q`, or `p = q` and `Re w < 0`,
`G = Σ_{k≤m} A_k e^{b_k w} ₚF̃_{q−1}(1 + b_k − a; 1 + b_k − b_{≠k}; (−1)^{p−m−n} e^w)` with
`A_k = ∏_{j≤m, j≠k} π/sin π(b_j − b_k) · ∏_{j≤n} Γ(1 + b_k − a_j) / ∏_{j>n} Γ(a_j − b_k)`.

Route: at `s = −b_k − ℓ` only `Γ(b_k + s)` has a pole; its residue is `(−1)^ℓ/ℓ!`; the reflection
formula turns the other factors into Pochhammer symbols times `A_k`, and the signs collect into
`(−1)^{p−m−n}`. The regularized form keeps the identity valid when some `1 + b_k − b_j` is a
non-positive integer (for `j > m`).

**Checks.**

- For the `G^{2,1}_{2,3}` of 3.1 the formula gives `0.0368561791791852 − 0.152852095025975i`.
- `G^{2,1}_{2,2}(0.4e^{0.5i} | 0.2; 0.9 | 0.35, −0.15)`: formula and mpmath both
  `1.6225983185523 − 0.360982280738041i` (`p = q`, `|z| < 1`).
- Negative control: with argument `e^w` in place of `(−1)^{p−m−n} e^w`, and nothing else changed,
  the first value becomes `0.78211 − 0.99258i`.
- `G^{1,0}_{0,2}(1/4 | 0, 0) = 0.765197686558 = J₀(1)` (one term, `₀F̃₁`).

*Needs:* 3.1; Mathlib `Complex.regularizedHGFun`, `Complex.Gamma_mul_Gamma_one_sub`.

### 3.3 Inversion and shift

Sources: Prudnikov–Brychkov–Marichev vol. 3, 8.2.2.14 and 8.2.2.15, p. 619; Yakubovich–Luchko
(1.48)–(1.49), p. 7; DLMF 16.19.1–16.19.2.

Definitions: `inv` (`a ↦ 1 − b`, `b ↦ 1 − a`, exchanging `m` and `n`) and `shift` (all parameters
plus `σ`).

**Inversion** (`meijerGLog_neg`). For separated parameters and `w ∈ domain`,
`meijerGLog P (−w) = meijerGLog P.inv w`, that is `G(1/z | a; b) = G(z | 1 − b; 1 − a)`.

**Shift** (`cexp_mul_meijerGLog`). For separated parameters and `w ∈ domain`,
`e^{σw} meijerGLog P w = meijerGLog (P.shift σ) w`, that is `z^σ G(z | a; b) = G(z | a + σ; b + σ)`.

Route: the kernel of `inv` is `s ↦ K(−s)`, which exchanges left and right poles and the cases of
the definition; the kernel of `shift σ` is `s ↦ K(s + σ)`, whose residue at `p − σ` is `e^{σw}`
times that of `K(s) e^{−sw}` at `p`. The
inversion and shift formulas for `H` have the same proof and are prose targets.

**Checks.**

- `G^{2,1}_{2,3}(1/z)` and `G^{1,2}_{3,2}(z | 0.9, 0.55; 0.4 | 0.7; 0.2 − 0.2i)` at
  `z = 0.7 e^{0.3i}` are both `−0.127028472428519 + 0.0159913243431172i`.
- `e^{σw} G` and the shifted `G` at `σ = 0.25 + 0.1i`: both
  `0.0380256531837822 − 0.134288989854303i`.
- Negative control: `e^{−σw} G` is `0.0347174 − 0.173697i`.
- The domain is invariant under `inv`, which exchanges `p` and `q` and keeps `m + n`.
- The domain is invariant under `shift`, which keeps `p`, `q`, `m` and `n`.

*Needs:* 3.1.

### 3.4 Examples

The following identities are targets in prose, each a one-step corollary of the results cited
with it.

- `G^{1,0}_{0,1}(z | b) = z^b e^{−z}` on all of `ℂ` (the residue formula with `₀F̃₀ = exp`,
  Mathlib's `Complex.regularizedHGFun_zero_zero`); as a line integral at `b = 0` this is the
  Cahen–Mellin integral of AsymptoticExpansions §8.7.
- `G^{1,1}_{1,1}(z | 1 − b; 0) = Γ(b)(1 + z)^{−b}` on the slit plane: agreement (3.1) with
  SpecialFunctionsGamma §9.2 at its `a = 0`, which is
  `(2π)⁻¹ ∫ Γ(c + iy) Γ(b − c − iy) z^{−c−iy} dy = Γ(b)(1 + z)^{−b}`, the line integral of the
  kernel `Γ(s) Γ(b − s)` of that `G`.
- `G^{2,0}_{0,2}(z | a, b) = 2 z^{(a+b)/2} K_{a−b}(2√z)` for `|arg z| < π`: agreement with the
  Mellin–Barnes integral 10.32.13 of SpecialFunctionsBessel §5.3 after `w = 2√z`.
- `G^{1,0}_{0,2}(x²/4 | ν/2, −ν/2) = J_ν(x)`: the residue formula with Mathlib's
  `Complex.besselJ`, which is defined through the regularized `₀F̃₁(; ν + 1; −x²/4)`.

**Checks.**

- `G^{1,0}_{0,1}(−3 + 0.5i | 0)` from the residue formula is `17.6267 − 9.62952i = e^{3−0.5i}`.
- `G^{1,1}_{1,1}(z | 0.4 − 0.3i; 0)` by the line `c = 0.3` equals `Γ(a)(1 + z)^{−a}`,
  `a = 0.6 + 0.3i`: `0.842788 − 0.610023i`, `0.425505 − 0.279328i`, `2.20153 − 3.00820i` at
  `z = 0.5 + 0.2i`, `2.5 − 1.5i`, `e^{2.8i}`.
- `G^{2,0}_{0,2}(1.3 + 2i | 0.8, 0.1 + 0.4i)` by the line `c = 0.2` and `2z^{(a+b)/2} K_{a−b}(2√z)`:
  both `0.0427756 − 0.103262i`.
- `G^{1,0}_{0,2}(1.9²/4 | 0.35, −0.35) = J_{0.7}(1.9) = 0.584978103023736`.

*Needs:* 3.1–3.3; SpecialFunctionsGamma §9.2; SpecialFunctionsBessel §5.3; AsymptoticExpansions
§8.7.

### 3.5 Barnes's second lemma

Sources: Paris–Kaminski Lemma 3.6, (3.3.57), p. 105, with the proof on p. 106; Barnes's first
lemma there is Lemma 3.5, (3.3.56), p. 103. Source note: in the proof of Lemma 3.5, p. 104, the
common strip is printed with upper bound `max{Re c, Re d}`; it should be `min{Re c, Re d}`, as
the two Mellin transforms used on that page require. Nothing here uses the printed strip.

Definition: `barnesSecondParams a b c d`, the kernel
`Γ(a + s) Γ(b + s) Γ(c + s) Γ(d − s) Γ(−s) / Γ(e + s)` with `e = a + b + c + d`, as `G^{3,2}_{3,3}`
parameters (`aTop = (1 − d, 1)`, `aBot = (e)`, `bTop = (a, b, c)`).

**Barnes's second lemma** (`barnes_second_lemma`). If none of `a, b, c, a + d, b + d, c + d` lies
in `{0, −1, −2, …}`, then on every line `Re s = σ` meeting no pole the integrand at `w = 0` is
integrable and the separating-contour integral equals
`Γ(a) Γ(b) Γ(c) Γ(a + d) Γ(b + d) Γ(c + d) / (Γ(b + c + d) Γ(a + c + d) Γ(a + b + d))`.

Route: first for `Re a, Re b, Re c, Re d > 0` on a line `−min(Re a, Re b, Re c) < σ < 0`, the
straight-line form: write `Γ(c + s)/Γ(e + s) = Γ(c)/Γ(e) · ₂F₁(e − c, −s; e; 1)` through
Gauss's sum (SpecialFunctionsHypergeometric §4.2; it converges since `Re(c + s) > 0`), integrate
termwise, each term `Γ(a + s) Γ(b + s) Γ(n − s) Γ(d − s)` being Barnes's first lemma with
`c = n` (SpecialFunctionsHypergeometric §6.3, in Tau Ceti's
`TauCeti/Analysis/SpecialFunctions/Gamma/MellinBarnes/Basic.lean` on every separating line), and
sum the resulting `₃F₂(1)`, which needs `Re(c + d) > 0` and contracts to a Gauss sum, as in
Paris–Kaminski p. 106. Then both sides are holomorphic in `(a, b, c, d)` on the
connected set where the hypothesis holds and a line separates the poles locally, by 2.1 for the
left side; the identity theorem extends the equality, and 2.1 moves the line. When some
`e − a = b + c + d` is in `{0, −1, …}` the right side has the junk division by `Γ(e − a) = 0`,
whose value `0` is the true value.

**Checks.**

- `a = 0.7`, `b = 0.4`, `c = 0.9 + 0.2i`, `d = 0.6`, line `Re s = −0.2`: both sides
  `2.33868151021583 − 0.773871719207419i`.
- Negative control: with `e = a + b + c + d + 0.3` in the kernel, the integral is
  `1.83407 − 0.66046i`, while the formula written with `Γ(e − a) Γ(e − b) Γ(e − c)` in the
  denominator gives `1.49276 − 0.61127i`.
- On the line `Re s = 0.1`, with the residue at `0` subtracted, the same value (2.1).
- `Δ = 2 + 3 − 1 = 4`: the integrand decays like `|τ|^{−2} e^{−2π|τ|}` (1.2).

*Needs:* 2.1; SpecialFunctionsHypergeometric §§4.2, 6.3.

## Layer 4: Harmonic sums

### 4.1 The Euler–Maclaurin form

Sources: Paris–Kaminski (4.1.1)–(4.1.4), p. 118, (4.1.5), p. 119, the Poisson–Jacobi example
(4.1.12), p. 120, and the growth of `ζ` and the cancellation of poles by trivial zeros, (4.1.15),
p. 121; Bertrand–Bertrand–Ovarlez in Poularikas §12.2.2.1, (12.110)–(12.114), p. 12-11 (the
representation `Σ f(n) = (2πi)⁻¹ ∫ F(s) ζ(s) ds`), and §12.2.2.6, (12.161)–(12.165), p. 12-16, with
the example on pp. 12-16–12-17 (harmonic sums).

**Euler–Maclaurin form** (`isBigO_tsum_comp_nat_mul_sub_eulerMaclaurin`). Let `f` be continuous on
`(0, ∞)`, `f(x) = O(x^{−b})` at `∞` with `b > 1`, and
`f(x) = f₀ + Σ_{k<N} A_k x^{α_k} + O(x^{Re α_N})` as `x → 0⁺` for every `N`, with
`0 < Re α_0 < Re α_1 < …` tending to `∞`. Let `G` agree with `mellin f` on `0 < Re s < b`, be
holomorphic on `Re s < b` outside `0` and the points `−α_k`, and decay faster than every power of
`|Im s|` on closed vertical strips in `Re s < b`. Then for every `N`
`Σ_{n≥1} f(nx) = x⁻¹ ∫₀^∞ f − f₀/2 + Σ_{k<N} A_k ζ(−α_k) x^{α_k} + O(x^{Re α_N})` as `x → 0⁺`.

Route. The general harmonic-sum expansion is a prose corollary of pinned results, used here and
not restated: for `g(x) = Σ λ_k f(μ_k x)` with `Σ |λ_k| μ_k^{−c} < ∞` and `f` Mellin convergent
at `c`, Tau Ceti's harmonic-sum rule (`TauCeti/Analysis/MellinTransform/Series.lean`) gives
`mellin g = Λ(s) mellin f s` with `Λ(s) = Σ λ_k μ_k^{−s}` on `Re s = c`; Mathlib's
`mellinInv_mellin_eq` writes `g` as `mellinInv c` of it at points of continuity; and
AsymptoticExpansions §8.2 (in `TauCeti/Analysis/MellinTransform/LineShift.lean`, with
the Riemann–Lebesgue bound of `TauCeti/Analysis/MellinInversion.lean`) moves the line to `Re s = d`,
giving `g(x) = Σ residues of x^{−s} F(s) + o(x^{−d})` for a continuation `F` that decays
uniformly and is integrable on both lines. Here take `λ_k = 1`, `μ_k = k`, `Λ = ζ`, `c ∈ (1, b)`
and `d = −Re α_N − ε`, with `ε > 0` so small that `−Re α_{N+1} < d`; the residue at `−α_N` is
`O(x^{Re α_N})` and the far line gives `o(x^{Re α_N + ε})`. The poles of `ζ(s) G(s)` are `s = 1`
(residue `G(1) = ∫₀^∞ f`), `s = 0` (`ζ(0) f₀ = −f₀/2`) and `s = −α_k` (`A_k ζ(−α_k)`); the
principal parts `f₀/s` and `A_k/(s + α_k)` of `G` are those of the continued transform of
AsymptoticExpansions §8.3 (2.5.25, with `Re α_k → ∞`; in
`TauCeti/Analysis/MellinTransform/Continued.lean`), which agrees with `G` by the identity theorem.
The decay of `ζ(s) G(s)` on strips combines the hypothesis with Tau Ceti's polynomial growth of
`(s − 1)ζ(s)` on vertical strips (`TauCeti/NumberTheory/LSeries/RiemannZeta/Growth.lean`).

**Checks.**

- `f = e^{−x}` (`f₀ = 1`, `α_k = k + 1`, `A_k = (−1)^{k+1}/(k+1)!`): `Σ e^{−nx} = 1/(e^x − 1)`,
  and `(Σ − (1/x − 1/2 + x/12))/x³` is `−0.00138856` at `x = 0.1` and `−0.00138881` at
  `x = 0.05`, tending to `A_2 ζ(−3) = −1/720 = −0.00138889`.
- Negative control: with `+f₀/2` (the sum from `n = 0`), `Σ − (1/x + 1/2)` is `−0.99167` at
  `x = 0.1`, near `−1` instead of `0`.
- `f = e^{−x²}`: all `A_k ζ(−α_k)` vanish (`α_k = 2(k + 1)`, trivial zeros), and
  `Σ e^{−n²x²} − (√π/(2x) − 1/2)` is `2.54·10^{−17}` at `x = 1/2`, matching the Poisson–Jacobi
  remainder `(√π/x) Σ e^{−π²n²/x²}`, beyond every power of `x`.
- Negative control for the decay hypothesis: `f(x) = max(1 − x, 0)` meets every other hypothesis
  (`f₀ = 1`, `α_0 = 1`, `A_0 = −1`, `A_k = 0` for `k ≥ 1` with `α_k = k + 1`, compact support),
  but its transform `1/(s(s + 1))` decays only like `|τ|^{−2}`. At `x = 1/M` the sum is exactly
  `(M − 1)/2`, while the expansion with `N = 1` is `(M − 1)/2 + x/12 + O(x²)`: the error is
  `−x/12`, that is `−0.0083333` at `x = 1/10` and `−0.0020833` at `x = 1/40`, not `O(x²)`.
- The general expansion of the route, with alternating signs (`Λ(s) = (1 − 2^{1−s}) ζ(s)`):
  `Σ (−1)^{k+1} e^{−kx} = 1/(e^x + 1)` is `0.475020813` at `x = 0.1`, against `1/2 − x/4 = 0.475`
  from the poles of `Γ(s)` at `0` and `−1`.
- With `λ_k = d(k)` (the number of divisors) the continuation `Γ(s) ζ(s)²` has a double pole at
  `1` with residue term `(γ − log x)/x`, and `Σ d(k) e^{−kx} − (γ − log x)/x` is `0.249306` at
  `x = 0.1` and `0.249861` at `x = 0.02`, tending to the residue `ζ(0)² = 1/4` at `0`.

*Needs:* AsymptoticExpansions §§8.2–8.3; Mathlib `mellinInv_mellin_eq`, `riemannZeta`; Tau Ceti
harmonic-sum rule, line shift and growth of `ζ` on vertical strips.

## Downstream consumers

- [PartitionFunctionAsymptotics](../PartitionFunctionAsymptotics/README.md) lists Meinardus'
  theorem beyond its scope for want of the Mellin asymptotics of harmonic sums. 4.1 and its route
  supply them for real argument `x → 0⁺`, including the Dirichlet series `Λ(s) = D(s) ζ(s + 1)`
  of `log ∏ (1 − e^{−nx})^{−aₙ}`, where `D(s) = Σ aₙ n^{−s}`. Meinardus' theorem also needs the
  expansion for complex `τ → 0` uniformly in a sector `|arg τ| ≤ θ₀ < π/2` (see Beyond), so that
  input is not supplied here.

## Scope and ownership

Owned here: the parameter sets, kernels, constants and pole sets of Fox and Meijer functions and
the strip bound, vertical size and ray rule for their kernels (1.1–1.3); the separating-contour
integral, the Fox `H`-function, its independence of the contour, holomorphy, Mellin transform and
convolution theorem (2.1–2.3); the Meijer `G`-function with its residue series, loop and line
forms, residue formula, inversion and shift, and the examples of 3.4 as prose targets (3.1–3.4);
Barnes's second lemma on every separating contour (3.5); the Euler–Maclaurin form of harmonic
sums (4.1).

SpecialFunctionsGeneralizedHypergeometric names a roadmap for the Meijer `G`-function as a
consumer of its Layers 1, 3 and 7, and lists DLMF §§16.17–16.22 and the non-terminating `ₚF_q`
for `p > q + 1` beyond its scope. This roadmap provides `G` for every `p ≠ q` and for `p = q` off
`|z| = 1` (3.1). The Mellin–Barnes integrals of `ₚF_q` for `p ≤ q + 1` of that roadmap's §7.2 are
the case `G^{1,p}_{p,q+1}` of 3.1 (after `s ↦ −s`); they are stated there, not restated here, and
no section here uses them. It does not build the non-terminating `ₚF_q` for `p > q + 1` (see
Beyond), and it does not consume [SpecialFunctionsAppell](../SpecialFunctionsAppell/README.md),
whose Downstream names a Meijer `G` roadmap as a consumer of its Layer 1.

Boundaries with neighbouring results: the expansion of an inverse Mellin transform at `0⁺` from
its poles is AsymptoticExpansions §8.2, and its version at `∞` with an improper far line is
MellinTransformOnWeightedSpaces §8.2; Müntz's formula (Paris–Kaminski (4.1.11)) is
MellinTransformOnWeightedSpaces §6.1. 4.1 uses the first and none of the others.

Consumed and not restated: the Cahen–Mellin integral of `e^{−z}` (AsymptoticExpansions §8.7, at
the pin in `TauCeti/Analysis/SpecialFunctions/Gamma/Vertical/ExponentialMellin.lean`); Barnes's
Beta integral `Γ(a + b) z^a (1 + z)^{−a−b}` on the slit plane (SpecialFunctionsGamma §9.2, which
also covers `(1 + z)^{−b}` as its case `a = 0`); the Mellin–Barnes integral 10.32.13 of `K_ν`
(SpecialFunctionsBessel §5.3); Barnes's first lemma, the Mellin–Barnes integrals 15.6.6–15.6.7 and
Gauss's sum (SpecialFunctionsHypergeometric §§4.2, 6.3; the first lemma on every separating line
is in `TauCeti/Analysis/SpecialFunctions/Gamma/MellinBarnes/Basic.lean`); Stirling on
sectors and on vertical strips (ZerosOfLFunctions §§1.2–1.3; in
`TauCeti/Analysis/SpecialFunctions/Gamma/Stirling/Sector.lean` and `…/Stirling/Vertical.lean`);
line shifting, continued transforms and Gamma bounds (AsymptoticExpansions §§8.2, 8.3, 8.6);
transform-side inversion (MellinTransformOnWeightedSpaces §3.2); Tau Ceti's uniqueness on one
line, harmonic-sum rule, Mellin convolution, residues and growth of `ζ`. Tau Ceti's line integral
of `Γ(s) Γ(s + p) c^{−s}` on the slit plane, for `p ∉ ℤ`, as the two-term `₀F̃₁` residue formula
(`TauCeti/Analysis/SpecialFunctions/Gamma/MellinBarnes/ShiftedProduct.lean`) is the case
`m = q = 2`, `n = p = 0` of 3.1–3.2 and the `K_ν` example of 3.4, which 3.1–3.2 generalize. The
Mellin–Barnes integrals of `e^{−z}`, `(1 + z)^{−b}` and `K_ν` therefore appear here only as
examples of `G`.

## Exact supplier contracts

### From Mathlib

- `Complex.Gamma`, `Complex.Gamma_mul_Gamma_one_sub` (reflection), `Complex.regularizedHGFun`,
  `Complex.regularizedHGFun_zero_zero`, `Complex.besselJ`, `riemannZeta`.
- `mellin`, `MellinConvergent`, `HasMellin`, `mellinInv`, `mellinInv_mellin_eq`.
- `Complex.integral_boundary_rect_eq_zero_of_differentiableOn`, `Classical.epsilon`.

### From Tau Ceti

- `TauCeti.Contour.residue`; `TauCeti.mellinConv` and `TauCeti.hasMellin_mellinConv` (the
  transform of a convolution under absolute convergence at `Re s`).
- By path and content, in modules this roadmap does not import:
  - `TauCeti/Analysis/MellinTransform/Series.lean`: the transform of `Σ λ_k f(μ_k x)` is
    `Λ(s) mellin f s` when `Σ ‖λ_k‖ μ_k^{−Re s}` converges and `f` is Mellin convergent at `s`;
  - `TauCeti/Analysis/MellinTransform/LineShift.lean`: `mellinInv c G = Σ residues + mellinInv d G`
    for `G` continuous on the closed strip and holomorphic on the open strip off finitely many
    points, integrable on both lines and tending to `0` uniformly on the strip;
  - `TauCeti/Analysis/MellinInversion.lean`: `mellinInv d G x = o(x^{−d})` as `x → 0⁺` for `G`
    integrable on the line;
  - `TauCeti/Analysis/MellinTransform/Uniqueness.lean`: a Mellin-convergent function is
    determined almost everywhere by its transform on one line;
  - `TauCeti/Analysis/MellinTransform/Continued.lean`: the continued transform of
    AsymptoticExpansions §8.3 with its principal parts;
  - `TauCeti/NumberTheory/LSeries/RiemannZeta/Growth.lean`: polynomial growth of `(s − 1) ζ(s)`
    on vertical strips;
  - `TauCeti/Analysis/SpecialFunctions/Gamma/Stirling/Sector.lean` and `…/Stirling/Vertical.lean`:
    Stirling on sectors and on vertical strips (ZerosOfLFunctions §§1.2–1.3);
  - `TauCeti/Analysis/SpecialFunctions/Gamma/MellinBarnes/Basic.lean`: Barnes's first lemma, also
    on every line separating the poles;
  - `TauCeti/Analysis/SpecialFunctions/Gamma/Vertical/ExponentialMellin.lean`: the Cahen–Mellin
    integral.

### From [MellinTransformOnWeightedSpaces](../MellinTransformOnWeightedSpaces/README.md)

- §3.2: for `F` holomorphic on `a < Re s < b`, integrable on its lines and tending to `0` on them
  uniformly on closed substrips, `mellinInv c F` does not depend on `c` and has transform `F` on
  the strip.

### From AsymptoticExpansions

- §8.2: the line shift with residues under absolute integrability on both lines and uniform
  decay on the strip, and the bound `o(x^{−d})` of the far line integral.
- §8.3: the continued transform from an expansion `Σ a_k t^{α_k}` at `0⁺` with strictly
  increasing `Re α_k → ∞`, meromorphic on `Re z < b` with principal parts `a_k/(z + α_k)`.
- §8.6: `|Γ(x + iy)| ≤ C(1 + |y|)^K e^{−π|y|/2}` on vertical strips away from the poles.
- §8.7: `(2π)⁻¹ ∫ Γ(c + iy) z^{−c−iy} dy = e^{−z}` for `c > 0`, `Re z > 0`.

### From ZerosOfLFunctions

- §1.2: for `0 < δ < π`, uniformly on `|ph s| ≤ π − δ`,
  `log Γ(s) = (s − 1/2) log s − s + log(2π)/2 + O(1/|s|)` as `|s| → ∞`.
- §1.3: `log|Γ(σ + it)| = (σ − 1/2) log|t| − π|t|/2 + log(2π)/2 + O(1/|t|)` uniformly on compact
  `σ`-intervals.

### From SpecialFunctionsGamma

- §9.2: for `Re(a + b) > 0`, `−Re a < c < Re b` and `z` in the slit plane,
  `(2π)⁻¹ ∫ Γ(c + iy + a) Γ(b − c − iy) z^{−c−iy} dy = Γ(a + b) z^a (1 + z)^{−a−b}`.

### From SpecialFunctionsHypergeometric

- §4.2: Gauss's sum `₂F₁(a, b; c; 1) = Γ(c) Γ(c − a − b)/(Γ(c − a) Γ(c − b))` for
  `Re(c − a − b) > 0`.
- §6.3: Barnes's first lemma for positive real parts on a line.

### From SpecialFunctionsBessel

- §5.3: the Mellin–Barnes integral 10.32.13 of `K_ν`.

## Beyond this roadmap

- The non-terminating `ₚF_q` for `p > q + 1`, including `₂F₀` of DLMF 13.6.21, as a `G`-function
  whose formal series is its asymptotic expansion at `0` in `|ph(−z)| ≤ (p + 1 − q − δ)π/2`.
  SpecialFunctionsGeneralizedHypergeometric (Beyond) and
  [SpecialFunctionsConfluent](../SpecialFunctionsConfluent/README.md) (Beyond, for `₂F₀`) expect it
  from a roadmap on generalized hypergeometric or Meijer `G` functions. In `G`
  form its convergent residue series is the one over the right poles, in powers of `1/z`, and the
  expansion at `0` rests on the large-argument expansions of `G` in the next bullet but one.
- The Fox `H`-function with `Δ ≤ 0`, defined by loop integrals or residue series alone, and its
  residue series when poles of different weights cluster (Paris–Kaminski p. 65 for the logarithmic
  terms): the analytic setting requires further case analysis on `κ` and on coincident poles.
- Asymptotic expansions of `G` and `H` for large argument (exponentially small and algebraic
  expansions; Paris–Kaminski Chapter 5), integral transforms with `G` and `H` kernels
  (Yakubovich–Luchko Chapter 3) and multiplication formulas.
- The differential equation of `G` (DLMF §16.21) and the integrals and series of `G` (DLMF
  §16.20), which SpecialFunctionsGeneralizedHypergeometric's Beyond also hands to a Meijer `G`
  roadmap.
- The Mellin transform of `G` in the balanced cases `2(m + n) = p + q`, where the defining
  integral converges only conditionally (Brychkov–Marichev–Savischenko 3.36.1.2, p. 535).
- The expansion of 4.1 and of its route for complex argument `τ → 0` uniformly in a sector
  `|arg τ| ≤ θ₀ < π/2`, for transforms decaying like `e^{−θ|Im s|}` with `θ > θ₀` (as `Γ` does),
  which Meinardus' theorem needs: it rests on an inverse Mellin integral with complex argument and
  a line shift for it, which neither Mathlib's `mellinInv` nor AsymptoticExpansions §8.2 (both for
  real argument) provides.
- Barnes's first lemma on a contour with indentations (non-separable by a line); its form on every
  separating line is in Tau Ceti.

## Prior formalization

- **lean-SFIT** (commit `33d8c89`, module paths under `SFIT/Mellin/`; "without `sorry`" means that
  `#print axioms` lists no `sorryAx`): definitions of the Meijer and Fox parameter sets, kernels and
  constants in `Basic/MeijerG.lean`, `Basic/FoxH.lean` and `Basic/GammaConstants.lean`, without
  `sorry`; line shifting and simple-pole residues in `MellinBarnes.lean`, without `sorry`;
  Barnes's second lemma (barnes_second_lemma) and Barnes's first lemma in `BarnesIntegrals.lean`,
  proved from lean-DLMF's contour evaluation without `sorry`. In `Dirichlet.lean` the declarations
  hasMellin_tsum_smul_comp_mul (the general harmonic-sum rule), hasMellin_tsum_comp_nat_mul,
  hasMellin_tsum_neg_one_pow_comp_nat_mul, hasMellin_one_div_exp_add_one and
  hasMellin_tsum_exp_neg_pi_mul_sq are without `sorry`, though the module has three sorried
  declarations (Müntz's formula and two continued Bose pairs). In `Asymptotics.lean` the theta
  example tsum_exp_neg_mul_sq is without `sorry`; the module's Euler–Maclaurin expansion and two
  residue lemmas are sorried. Stated with `sorry` there also: the strip bounds
  (`GammaEstimates.lean`), the contour, residue, example, Fox and Mellin theorems of
  `MeijerG.lean`, and the continuation of `Continuation.lean`. lean-SFIT has no convolution
  theorem for `G` or `H`.
- **lean-DLMF** (commit `6f46232b`): Gamma bounds on strips away from poles and Mellin–Barnes
  integrability, with sorry-free closures, in `DLMF/Gamma/VerticalStrips.lean`,
  `DLMF/Gamma/VerticalBounds.lean` and `DLMF/Gamma/MellinBarnes.lean`; Barnes's second lemma at `0`
  in `DLMF/Gamma/Integrals/BarnesSecondLemma.lean`, sorry-free; the Meijer `G`-function (definition,
  contour existence and independence, analyticity, contour agreement, the residue expansion,
  inversion and shift, and `ₚF_q` as `G`) under `DLMF/GeneralizedHypergeometric/`, whose proofs are
  sorry-free but whose import closures admit modules with `sorry`
  (`DLMF/Hypergeometric/Asymptotics.lean` and others, and for the residue expansion, inversion and
  shift also q-hypergeometric modules); Barnes's second lemma on a line (`BarnesSummations.lean`)
  and on the contour (`BarnesSecondContour.lean`, the evaluation that lean-SFIT uses, and
  `BarnesDeformations.lean`) in `DLMF/Gamma/Integrals/`, without `sorry` in the sense above; the
  `sorry`s of these files are in the very-well-poised and balanced Barnes integrals, on which the
  second lemma does not depend. lean-DLMF has no Fox `H`-function.

## References

- R. B. Paris, D. Kaminski, *Asymptotics and Mellin–Barnes Integrals*, Encyclopedia of
  Mathematics and its Applications 85, Cambridge University Press, 2001. §§2.4, 3.3, 4.1.
- A. P. Prudnikov, Yu. A. Brychkov, O. I. Marichev, *Integrals and Series*, vol. 3: *More Special
  Functions*, Gordon and Breach, 1990. §§2.24, 8.2–8.3.
- S. B. Yakubovich, Yu. F. Luchko, *The Hypergeometric Approach to Integral Transforms and
  Convolutions*, Kluwer, 1994. Chapter 1.
- Yu. A. Brychkov, O. I. Marichev, N. V. Savischenko, *Handbook of Mellin Transforms*, CRC Press,
  2019. §3.36.
- J. Bertrand, P. Bertrand, J.-P. Ovarlez, The Mellin transform, in A. D. Poularikas (ed.),
  *Transforms and Applications Handbook*, 3rd ed., CRC Press, 2010. Chapter 12.
- NIST Digital Library of Mathematical Functions, §§16.17–16.19.
