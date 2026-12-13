# Roadmap: stable population theory in discrete time

**Summary.** This roadmap builds the discrete-time theory of age-structured populations: the
Euler–Lotka equation, the renewal equation for births, and Leslie matrices. A net maternity is a
sequence `k(s) ≥ 0`, `s ≥ 1`, the expected number of daughters produced at age `s`. Its
Euler–Lotka equation is `∑ k(s) z⁻ˢ = 1`. The births `b(t)` of a population started from a given
state solve `b(t) = g(t) + ∑_{1 ≤ s ≤ t} k(s) b(t − s)`, where the forcing `g` collects the births
to the individuals present at time zero.

The headline theorems are these.

- *The Euler–Lotka root.* The equation has at most one positive root `ρ`, and one whenever its
  left side converges to a value at least one at some positive point. When `∑ k(s)` converges, `ρ`
  and the net reproductive number `R₀ = ∑ k(s)` lie on the same side of one. Every complex root
  has modulus at most `ρ`, and the roots of modulus `ρ` are exactly the `z` with `zᵈ = ρᵈ`, where
  `d` is the gcd of the fertile ages.
- *Lotka's theorem in discrete time.* If `∑ g(j) ρ⁻ʲ` converges absolutely, then `ρ⁻ᵗ b(t)`
  differs from `(d/μ) ∑_{j ≤ t, d | t − j} g(j) ρ⁻ʲ` by a term tending to zero, where
  `μ = ∑ s k(s) ρ⁻ˢ` is the mean age of childbearing discounted at the rate `ρ` (the term is zero
  for `μ = ∞`). For `d = 1`, `ρ⁻ᵗ b(t) → ∑ g(j) ρ⁻ʲ / μ`. The route goes through the renewal
  theorem for renewal sequences.
- *Leslie matrices.* Every Leslie matrix has characteristic polynomial
  `Xⁿ − ∑ f_a ℓ_a X^(n−1−a)`, with `ℓ` the survivorship. Let the fertilities and survival
  probabilities be nonnegative and let `ρ > 0` be the Euler–Lotka root of the matrix, which exists
  when some fertile class is reached with positive survivorship; irreducibility is not assumed.
  Then the eigenvalues of maximal modulus are the `μ` with `μᵈ = ρᵈ`, all simple. Fisher's
  reproductive value is a left eigenvector whose pairing with the stable age vector is `μ`. For
  every initial state, the class-`i` population divided by `ρᵗ` is asymptotic to the stable age
  vector at `i` times a `d`-periodic function of `t − i`, which for `d = 1` is the constant
  (reproductive value of the initial state)/`μ`. With positive survival probabilities and a fertile
  last class the matrix is irreducible of period `d`, so it is primitive exactly when `d = 1`.

The roadmap builds on Tau Ceti's renewal measures and its lattice renewal theorem, and on
PeriodicNonnegativeMatrices (the period of a nonnegative matrix and primitivity). Layer 1 studies
the Euler–Lotka equation for a single sequence. Layer 2 proves the renewal theorem for sequences
and Lotka's theorem. Layer 3 applies both to Leslie matrices.

## Conventions

- **Ages and maternities.** Ages are natural numbers. A net maternity is `k : ℕ → ℝ` with
  `k 0 = 0` and `k s ≥ 0`. Its fertile ages are the `s` with `k s > 0`, and `d` is their gcd,
  Mathlib's `Nat.setGcd {s | 0 < k s}`. The net reproductive number is `R₀ = ∑' s, k s`, used
  only for summable `k`: the `tsum` of a non-summable family is `0`.
- **Roots.** A real or complex `z` is a root of the Euler–Lotka equation when
  `HasSum (fun s => k s * (z ^ s)⁻¹) 1`. The convergence is part of the definition, so the value
  `0` that Lean gives to the `tsum` of a non-summable family plays no role.
- **Means.** For a root `ρ > 0`, `μ = ∑ s k(s) ρ⁻ˢ` is computed in `ℝ≥0∞` as
  `∑' s : ℕ, (s : ℝ≥0∞) * ENNReal.ofReal (k s * (ρ ^ s)⁻¹)`, and `r = (μ⁻¹).toReal`. So `r = 1/μ`
  for finite `μ` and `r = 0` for `μ = ∞`; `μ > 0` because the terms `k(s) ρ⁻ˢ` sum to one.
- **Renewal sequences.** For `p : ℕ → ℝ`, `renewalSeq p` is defined by `u 0 = 1` and
  `u (n + 1) = ∑_{1 ≤ s ≤ n + 1} p s * u (n + 1 − s)`. The value `p 0` is never used.
- **Leslie matrices.** For `n : ℕ` and `f s : ℕ → ℝ`, `leslie n f s : Matrix (Fin n) (Fin n) ℝ` has
  entry `f j` at `(0, j)` and `s j` at `(j + 1, j)`, zero elsewhere. Age class `j` has fertility
  `f j` and survival probability `s j`. Only `f j` for `j < n` and `s j` for `j + 1 < n` enter.
  The survivorship is `ℓ a = ∏_{m < a} s m`, with `ℓ 0 = 1`. The net maternity of `L` is
  `leslieMaternity n f s`, equal to `f (a − 1) ℓ (a − 1)` at ages `1 ≤ a ≤ n` and to zero
  elsewhere. At a rate `ρ` the stable vector is `w i = ℓ i ρ⁻ⁱ`, and the Euler–Lotka equation of
  `L` is the finite sum `∑_{a < n} f a ℓ a ρ^(−(a+1)) = 1`.
- **Spectra.** Eigenvalues are complex: those of `(leslie n f s).map (↑)`, as in the spectra of
  PeriodicNonnegativeMatrices. The spectrum is Mathlib's `spectrum ℂ`, and multiplicities are
  `Polynomial.rootMultiplicity` in the characteristic polynomial.
- **Periods and primitivity.** `period A i` is PeriodicNonnegativeMatrices' period, the gcd of the
  `k ≥ 1` with `(A ^ k) i i > 0`. Irreducible and primitive mean Mathlib's `Matrix.IsIrreducible`
  and `Matrix.IsPrimitive`.

## Layer 1: The discrete Euler–Lotka equation

Throughout, `k` is a net maternity (Conventions), `D` is the set of real `z > 0` where the series
`∑ k(s) z⁻ˢ` converges, and `F(z) = ∑ k(s) z⁻ˢ` for `z ∈ D`.

### 1.1 Existence and uniqueness of the root

`existsUnique_eulerLotka_root`: if `k s ≥ 0`, `k 0 = 0`, and `F(z) ≥ 1` for some `z ∈ D`, then the
Euler–Lotka equation has exactly one positive root `ρ` (BDM, §2.1, p. 5, the paragraph after
(2.4)).

Two facts on `F`, proved first, serve 1.2 and 1.3 as well.

- `D` contains every `z' ≥ z` when it contains `z`, since the terms decrease in `z`.
- On `D` the function `F` is strictly decreasing as soon as `k` is not zero, because some fertile
  age `s ≥ 1` has a strictly decreasing term (Mathlib `hasSum_lt`).

Route (proved here). Since `F(z) ≥ 1 > 0`, `k` is not zero and `F` is strictly decreasing on `D`;
two roots in `D` would have equal values, so there is at most one. On `[z, ∞)` the series
converges uniformly by the M-test with the summable majorant `k(s) z⁻ˢ`
(`continuousOn_tsum`), so `F` is continuous there. Every term tends to zero as `y → ∞`, the term
`s = 0` being zero, so `F(y) → 0` by dominated convergence with the same majorant
(`tendsto_tsum_of_dominated_convergence`). The intermediate value theorem on `[z, y₁]`, where
`F(y₁) < 1`, gives a root.

**Checks.**
- `k(1) = 1`, `k(2) = 2`: `F(z) = z⁻¹ + 2z⁻²`, and `F(z) = 1` means `z² − z − 2 = 0`, with the
  positive root `ρ = 2`.
- `k 0 = 0` is needed: for `k 0 = 1` and `k s = 0` otherwise, every `z > 0` is a root.
- The hypothesis `F(z) ≥ 1` somewhere is needed, even for `R₀ < 1`: for `k(s) = 1/(2 s² 2ˢ)`,
  `s ≥ 1`, the series diverges for `z < 1/2`, and for `z ≥ 1/2` it is at most
  `∑ 1/(2s²) = π²/12 < 1`, so there is no root.

*Needs:* Mathlib `continuousOn_tsum`, `tendsto_tsum_of_dominated_convergence`,
`intermediate_value_Icc'`, `hasSum_lt`.

### 1.2 The root and the net reproductive number

`eulerLotka_root_compare`: let `k s ≥ 0`, `k 0 = 0`, `R₀ = ∑ k(s)` finite, and `ρ > 0` a root. Then
`ρ > 1 ⟺ R₀ > 1` and `ρ = 1 ⟺ R₀ = 1`. If moreover some age `s ≥ 2` is fertile, then `R₀ > 1`
implies `ρ < R₀` and `R₀ < 1` implies `R₀ < ρ`. So, given a fertile age `s ≥ 2`, exactly one of
`1 < ρ < R₀`, `ρ = R₀ = 1`, `R₀ < ρ < 1` holds (BDM, §2.1, p. 5, items (i)–(iii); [LS],
Theorem 3.1, p. 5, the same trichotomy for an irreducible matrix model `T + F`, `T ≠ 0`).

Route (proved here). `1 ∈ D` with `F(1) = R₀`, and `F` is strictly decreasing on `D`, with
`F(ρ) = 1`; this gives the first two statements. Let `s₀ ≥ 2` be fertile. If `R₀ > 1`, then
`R₀ ∈ D` and `F(R₀) = ∑ k(s) R₀⁻ˢ < ∑ k(s) R₀⁻¹ = 1`, the inequality being strict at `s₀`; so
`ρ < R₀`. If `R₀ < 1` (and `R₀ > 0`, since `k ≠ 0`) and `R₀ ∈ D`, then likewise `F(R₀) > 1`, so
`ρ > R₀`; if `R₀ ∉ D`, then `ρ > R₀` because `D` is upward closed and contains `ρ`.

**Checks.**
- `k(1) = 1`, `k(2) = 2`: `R₀ = 3` and `1 < ρ = 2 < 3`.
- With `k(1) = c > 0` the only fertile age, `ρ = c = R₀`; this is why the strict inequalities need
  a fertile age `s ≥ 2`.
- `k(2) = 1` and `k(s) = 0` otherwise: `ρ = R₀ = 1`, so a fertile age `s ≥ 2` alone does not make
  the comparison strict; `R₀ ≠ 1` is needed as well.
- Summability is needed: for `k(s) = 1` at every `s ≥ 1`, `∑ 2⁻ˢ = 1`, so `ρ = 2 > 1`, while the
  `tsum` defining `R₀` is `0`.

*Needs:* §1.1; Mathlib `hasSum_lt`.

### 1.3 The complex roots

`eulerLotka_complex_roots`: let `k s ≥ 0`, `k 0 = 0` and `ρ > 0` a root, and let `d` be the gcd of
the fertile ages. Every complex root `z` satisfies `‖z‖ ≤ ρ`, and `‖z‖ = ρ` if and only if
`zᵈ = ρᵈ`. Conversely every `z` with `zᵈ = ρᵈ` is a root. So the roots of modulus `ρ` are the `d`
numbers `ρ e^(2πij/d)`, and `ρ` is the only one exactly when `d = 1` (BDM, §2.1, p. 5, for
`‖z‖ ≤ ρ` and for the roots `ρ e^(2πij/p)` when the fertile ages are multiples of `p`).

Route (proved here). The fertile ages are positive and there is at least one, so `d ≥ 1`
(`Nat.setGcd_eq_zero_iff`). If `‖z‖ > ρ`, then `‖z‖ ∈ D` and
`1 = ‖∑ k(s) z⁻ˢ‖ ≤ F(‖z‖) < F(ρ) = 1` (`norm_tsum_le_tsum_norm`), which is absurd. Let
`‖z‖ = ρ`. Taking real parts, `∑ k(s) (ρ⁻ˢ − Re z⁻ˢ) = 1 − 1 = 0`, and every term is nonnegative
since `|z⁻ˢ| = ρ⁻ˢ`. So `Re z⁻ˢ = |z⁻ˢ|`, hence `z⁻ˢ = ρ⁻ˢ` and `ωˢ = 1` for `ω = z/ρ` and every
fertile `s` (`hasSum_zero_iff_of_nonneg`). By Mathlib's `Nat.span_singleton_setGcd` and
`Submodule.mem_span_image_iff_exists_fun`, `d` is an integer combination `∑ cᵢ sᵢ` of finitely many
fertile ages, so `ωᵈ = ∏ ω^(cᵢ sᵢ) = 1`. Conversely, `zᵈ = ρᵈ` gives
`‖z‖ = ρ` because `d ≥ 1`. It also gives `zˢ = ρˢ` for every fertile `s`, a multiple of `d`, while
the other terms vanish, so the complex series is the real series for `ρ`, with sum one.

**Checks.**
- `k(1) = 1`, `k(2) = 2`: the roots of `z² − z − 2` are `2` and `−1`, with `‖−1‖ < 2` and `d = 1`.
- `k(2) = 4`, all other terms zero: `d = 2`, `ρ = 2`, and the roots are `2` and `−2`.
- `k 0 = 0` is needed: for `k 0 = 1` and `k s = 0` otherwise, `d = Nat.setGcd {0} = 0`, and every
  complex `z`, of any modulus, is a root.

*Needs:* §1.1; Mathlib `norm_tsum_le_tsum_norm`, `hasSum_zero_iff_of_nonneg`,
`Nat.span_singleton_setGcd`, `Submodule.mem_span_image_iff_exists_fun`, `Nat.setGcd_dvd_of_mem`,
`Nat.setGcd_eq_zero_iff`.

### Examples

The maternities `k(1) = 1, k(2) = 2` (root 2, `R₀ = 3`, `d = 1`), `k(2) = 4` (root 2, `d = 2`),
and `k(s) = 1/(2 s² 2ˢ)` (no root).

### Dependencies

1.1 uses no other target. 1.2 and 1.3 use 1.1.

## Layer 2: Renewal sequences and Lotka's theorem

### 2.1 The renewal theorem for renewal sequences

Define `renewalSeq` (Conventions). Prove `tendsto_renewalSeq`: let `p s ≥ 0`, `p 0 = 0` and
`∑ p(s) = 1`, let `d` be the gcd of `{s | p s > 0}`, and let `μ = ∑ s p(s) ∈ (0, ∞]`. Then
`0 ≤ u n ≤ 1` for every `n`, `u n = 0` when `d ∤ n`, and `u (d n) → d · (μ⁻¹).toReal`, which is
`d/μ`, or zero for infinite mean ([Als], Theorem 3.1.1, p. 66, with `h = 0`: for a renewal
process with lattice span `d` and mean `μ`, the renewal measure of `{nd}` tends to `d/μ`, read as
zero for `μ = ∞`; and p. 65 for `λλ_d`, `d` times counting measure on `dℤ`).

Route (proved here, from Tau Ceti's lattice renewal theorem). The bounds and the vanishing follow
by strong induction on `n` from `u (n + 1) = ∑_{1 ≤ s ≤ n + 1} p s * u (n + 1 − s)`, a combination
of earlier values with nonnegative weights summing to at most one, in which a fertile `s` is a
multiple of `d`. For the limit, let `F = ∑_s p(s) δ_s`, a probability measure on `ℝ≥0`, and let
`U` be its renewal measure (`MeasureTheory.Measure.renewalMeasure`).

1. `U({m}) = u(m)` for every `m ∈ ℕ`, by strong induction from Tau Ceti's
   `MeasureTheory.Measure.renewalMeasure_eq_dirac_add_conv`, `U = δ₀ + F ∗ U`. Indeed
   `F ∗ U = ∑_s p(s) (δ_s ∗ U)` and `δ_s ∗ U` is `U` translated by `s` (Tau Ceti
   `MeasureTheory.Measure.conv_sum`; Mathlib `MeasureTheory.Measure.conv_comm`,
   `MeasureTheory.Measure.conv_smul_left`, `MeasureTheory.Measure.dirac_conv`), so
   `(F ∗ U)({m}) = ∑_{1 ≤ s ≤ m} p(s) U({m − s})`: no point `x + y = m` with `y ≥ 0` has `x > m`,
   and `F({0}) = 0`.
2. `F` is carried by `ℕ`, so `1` is a span of `F` (`MeasureTheory.Measure.IsLatticeSpan`), and
   `F({0}ᶜ) = 1 ≠ 0`. Since `F({n}) > 0` exactly when `p(n) > 0`, and `p(0) = 0`, Tau Ceti's
   `MeasureTheory.Measure.IsLatticeSpan.isGreatest_setGcd_mul` makes `d` the greatest span of `F`.
3. `∫⁻ x ∂F = ∑ s p(s) = μ`.

Tau Ceti's `MeasureTheory.Measure.IsLatticeSpan.tendsto_renewalMeasure_real_mul`, applied with the
greatest span `d`, gives `U({dn}) → d · (μ⁻¹).toReal` in `ℝ`, and `U({dn}) = u(dn)` by step 1.

**Checks.**
- `p(1) = p(2) = 1/2`: `u = 1, 1/2, 3/4, 5/8, 11/16, …`, which is `2/3 + (1/3)(−1/2)ⁿ`, and
  `d/μ = 1/(3/2) = 2/3`.
- `p(2) = p(4) = 1/2`: `u` vanishes at odd `n`, `u(2n) = 1, 1/2, 3/4, 5/8, … → 2/3`, and `d = 2`,
  `μ = 3`, `d/μ = 2/3`. With the gcd replaced by 1 the prediction would be `1/3`.
- `p 0 = 0` is needed: `p(0) = p(1) = 1/2` gives `u(n) = 2⁻ⁿ → 0`, while `d = Nat.setGcd {0, 1} = 1`
  and `μ = 1/2` give `d/μ = 2`.

*Needs:* Tau Ceti `MeasureTheory.Measure.renewalMeasure`,
`MeasureTheory.Measure.renewalMeasure_eq_dirac_add_conv`, `MeasureTheory.Measure.conv_sum`,
`MeasureTheory.Measure.IsLatticeSpan`, `MeasureTheory.Measure.IsLatticeSpan.isGreatest_setGcd_mul`,
`MeasureTheory.Measure.IsLatticeSpan.tendsto_renewalMeasure_real_mul`; Mathlib
`Nat.setGcd_dvd_of_mem`, `MeasureTheory.Measure.dirac`, `MeasureTheory.Measure.sum`,
`MeasureTheory.Measure.conv_comm`, `MeasureTheory.Measure.conv_smul_left`,
`MeasureTheory.Measure.dirac_conv`.

### 2.2 The discrete Lotka theorem

`tendsto_lotka`: let `k s ≥ 0`, `k 0 = 0`, `ρ > 0` a root of the Euler–Lotka equation, `d` the
gcd of the fertile ages, `μ = ∑ s k(s) ρ⁻ˢ` and `r = (μ⁻¹).toReal`. Let `g` be real with
`∑ g(j) ρ⁻ʲ` absolutely convergent, and let `b` solve
`b(t) = g(t) + ∑_{1 ≤ s ≤ t} k(s) b(t − s)` for every `t`. Then

```text
ρ⁻ᵗ b(t) − d r ∑_{j ≤ t, d | t − j} g(j) ρ⁻ʲ → 0,
```

and for `d = 1`, `ρ⁻ᵗ b(t) → r ∑_j g(j) ρ⁻ʲ` (BDM, Theorem 2.1 (ii)–(iii), p. 6, for `d = 1`,
`g ≥ 0`, `∑ g < ∞` and `ρ ≥ 1`, which it states from Feller, vol. I, §XIII.10).

Route (proved here). Set `p(s) = k(s) ρ⁻ˢ`, a law as in 2.1 with the same fertile ages and with
mean `μ`; set `γ(j) = g(j) ρ⁻ʲ` and `β(t) = ρ⁻ᵗ b(t)`. Multiplying the equation by `ρ⁻ᵗ` gives
`β(t) = γ(t) + ∑_{1 ≤ s ≤ t} p(s) β(t − s)`. The sequence `∑_{j ≤ t} γ(j) u(t − j)`, with `u` the
renewal sequence of `p`, satisfies the same recursion. Exchanging the two sums and using the
recursion of `u` shows this, and strong induction on `t` then gives
`β(t) = ∑_{j ≤ t} γ(j) u(t − j)`. Hence the difference in the statement is
`∑_j 1{j ≤ t} γ(j) (u(t − j) − d r 1{d | t − j})`. For fixed `j` the factor tends to zero as
`t → ∞`, by 2.1: it is `0` when `d ∤ t − j`, and `u(dm) − dr → 0` otherwise. It is bounded by
`2 |γ(j)|`, since `0 ≤ u ≤ 1` and `d r ≤ 1` as a limit of values of `u`. The series `∑ |γ(j)|`
converges by hypothesis; in `ℝ` a summable family is absolutely summable (`Summable.abs`), so the
hypothesis can be stated as summability. Dominated convergence for series
(`tendsto_tsum_of_dominated_convergence`) gives the limit zero. For `d = 1` the subtracted term is
`r ∑_{j ≤ t} γ(j) → r ∑ γ(j)`.

**Checks.**
- `k(1) = 1`, `k(2) = 2`, `ρ = 2`, `g = 1{t = 0}`: `b = 1, 1, 3, 5, 11, 21, …`, which is
  `(2^(t+1) + (−1)ᵗ)/3`, so `2⁻ᵗ b(t) → 2/3`. Here `p(1) = p(2) = 1/2`, `μ = 3/2`, `d = 1`, and
  `r ∑ γ = (2/3) · 1`.
- `k(2) = 4`, `ρ = 2`, `g = 1{t = 0}`: `b(t) = 2ᵗ` for even `t` and `0` for odd `t`, so `2⁻ᵗ b(t)`
  alternates between `1` and `0` and has no limit. Here `d = 2`, `p(2) = 1`, `μ = 2`, `d r = 1`, and
  `∑_{j ≤ t, 2 | t − j} γ(j)` is `1` for even `t` and `0` for odd `t`: the difference is
  identically zero.

*Needs:* §2.1; Mathlib `tendsto_tsum_of_dominated_convergence`, `Summable.abs`,
`Finset.sum_comm`.

### Examples

The renewal sequences of the laws uniform on `{1, 2}` and on `{2, 4}`; the births for the
maternities `k(1) = 1, k(2) = 2` and `k(2) = 4`.

### Dependencies

2.1 uses Tau Ceti's renewal measures and lattice renewal theorem. 2.2 uses 2.1.

## Layer 3: Leslie matrices

### 3.1 The characteristic polynomial

Define `leslie`, `survivorship` and `leslieMaternity` (Conventions). Prove `charpoly_leslie`: for
every `n`, `f` and `s`, `charpoly (leslie n f s) = Xⁿ − ∑_{a < n} C (f a ℓ a) X^(n−1−a)`. So a
nonzero complex `λ` is an eigenvalue exactly when `∑_{a < n} f a ℓ a λ^(−(a+1)) = 1`, the
Euler–Lotka equation of the net maternity of `L` (BDM, Example 3.1, p. 15, for `n = 3`).

Route (proved here). For `n = 0` both sides are `1`. Otherwise expand `det (X − L)` along row `0`
(Mathlib's `Matrix.det_succ_row_zero`). Deleting row `0` and column `j` of `X − L` leaves a block
triangular matrix. Its rows `1, …, j` on columns `0, …, j − 1` have the diagonal entries
`−s 0, …, −s (j − 1)`. Its rows `j + 1, …, n − 1` on columns `j + 1, …, n − 1` are lower
triangular with diagonal `X`. So the minor is `(−1)ʲ ℓ j X^(n−1−j)`, and the cofactor expansion
gives `X · X^(n−1) − ∑_j f j ℓ j X^(n−1−j)`.

**Checks.**
- `n = 2`, `f = (1, 2)`, `s 0 = 1`: `L = [[1, 2], [1, 0]]` has characteristic polynomial
  `X² − X − 2`, and its net maternity is `k(1) = 1`, `k(2) = 2`.
- `n = 3`: `X³ − f 0 X² − f 1 s 0 X − f 2 s 0 s 1`, the Euler–Lotka equation of BDM's Example 3.1
  after the shift of indices from `1, 2, 3` to `0, 1, 2`.

*Needs:* Mathlib `Matrix.charpoly`, `Matrix.det_succ_row_zero`.

### 3.2 The peripheral spectrum

`leslie_peripheral_spectrum`: let `f a ≥ 0` for `a < n`, `s a ≥ 0` for `a + 1 < n`, and let `ρ > 0`
satisfy `∑_{a < n} f a ℓ a ρ^(−(a+1)) = 1`. Let `d` be the gcd of the support of
`leslieMaternity n f s`. Then

- `L w = ρ w` for `w i = ℓ i ρ⁻ⁱ`;
- every complex eigenvalue `λ` of `L` has `‖λ‖ ≤ ρ`;
- the eigenvalues of modulus `ρ` are exactly the `λ` with `λᵈ = ρᵈ`;
- each of these is a simple root of the characteristic polynomial.

No irreducibility is assumed: post-reproductive classes and zero survival probabilities are
allowed (BDM, §3.1, p. 14, item (i) after (3.25), for the dominant eigenvalue `ρ` and the stable
distribution).

Route (proved here). The eigenvector equation is checked row by row: row `0` is
`∑ f j ℓ j ρ⁻ʲ = ρ`, which is the hypothesis, and row `i + 1` is
`s i ℓ i ρ⁻ⁱ = ρ ℓ (i+1) ρ^(−(i+1))`.
A complex eigenvalue is a root of the characteristic polynomial
(`Matrix.mem_spectrum_iff_isRoot_charpoly`, `Matrix.charpoly_map`). Write `k` for the net
maternity of `L`, a net maternity in the sense of the Conventions with `ρ` a root. For `λ ≠ 0`,
3.1 turns `charpoly(λ) = 0` into `∑ k(s) λ⁻ˢ = 1`, a finite sum. So 1.3 gives `‖λ‖ ≤ ρ` and the
description of the roots of modulus `ρ`, and `λ = 0` is neither of modulus `ρ` nor a solution of
`λᵈ = ρᵈ`. For simplicity let `P` be the characteristic polynomial and `λᵈ = ρᵈ`. From 3.1 and
`P(λ) = 0`,

```text
λ P′(λ) = n λⁿ − ∑_a (n−1−a) f a ℓ a λ^(n−1−a) = ∑_a (a+1) f a ℓ a λ^(n−1−a) = λⁿ ∑_s s k(s) λ⁻ˢ.
```

Since `λˢ = ρˢ` for every fertile `s` (a multiple of `d`), this is `λⁿ ∑ s k(s) ρ⁻ˢ ≠ 0`. So `λ` is
a root of `P` but not of `P′`, and its multiplicity is one (`Polynomial.rootMultiplicity_pos`,
`Polynomial.one_lt_rootMultiplicity_iff_isRoot`).

**Checks.**
- `L = [[1, 2], [1, 0]]`: eigenvalues `2` and `−1`, `w = (1, 1/2)`, `L w = (2, 1) = 2w`, `d = 1`.
- `L = [[0, 4], [1, 0]]`: eigenvalues `2` and `−2`, both simple, and `d = 2`.
- `n = 3`, `f = (0, 4, 0)`, `s = (1, 1)`: `L = [[0, 4, 0], [1, 0, 0], [0, 1, 0]]` is not
  irreducible, since no positive entry leads into class `2`. Its characteristic polynomial is
  `X³ − 4X`, the eigenvalues of modulus `2` are `±2`, both simple, and `d = 2`.
- `ρ > 0` is needed: for `f = (0, 4)`, `s 0 = 1`, also `ρ = −2` solves the Euler–Lotka equation,
  and no eigenvalue has modulus `−2`, while `λ² = 4` has two solutions.

*Needs:* §1.3, §3.1; Mathlib `Matrix.mem_spectrum_iff_isRoot_charpoly`, `Matrix.charpoly_map`,
`Polynomial.rootMultiplicity_pos`, `Polynomial.one_lt_rootMultiplicity_iff_isRoot`,
`Polynomial.derivative`.

### 3.3 Fisher's reproductive value

Define `reproductiveValue n f s ρ i = ∑_{i ≤ j < n} f j (∏_{i ≤ m < j} s m) ρ^(−(j−i+1))`, the
expected daughters of an individual now in class `i`, discounted at the rate `ρ`. It needs no
division by the survivorship, so zero survival probabilities are allowed. Prove
`reproductiveValue_vecMul_leslie`: if `∑_{a < n} f a ℓ a ρ^(−(a+1)) = 1`, then

- `v L = ρ v`;
- `v 0 = 1`;
- `v ⬝ w = ∑_{a < n} (a + 1) f a ℓ a ρ^(−(a+1))`;
- `v ⬝ Lᵗ x = ρᵗ (v ⬝ x)` for every `x` and `t`.

The pairing identity holds at every real root `ρ`. When moreover `f a ≥ 0` for `a < n`,
`s a ≥ 0` for `a + 1 < n` and `ρ > 0`, the right side is the `μ` of Layer 2 for the net maternity
of `L`, the mean age of childbearing discounted at the rate `ρ` (BDM, §3.1, (3.25)–(3.28),
pp. 14–15, for the reproductive value as the left eigenvector and for the denominator of (3.28)
as the discounted mean age of the parent of a newborn). Without them the two can differ.

Route (proved here). `v 0 = 1` is the hypothesis, because `∏_{0 ≤ m < j} s m = ℓ j`. The `j`-th
entry of `v L` is `v 0 f j + v (j+1) s j` for `j + 1 < n` and `v 0 f j` for `j = n − 1`. With
`v 0 = 1` and `s j ∏_{j+1 ≤ m < i} s m = ∏_{j ≤ m < i} s m`, both equal
`ρ v j = f j + ∑_{j < i < n} f i (∏_{j ≤ m < i} s m) ρ^(−(i−j))`. This uses `ρ ≠ 0`, which the
hypothesis implies. For the pairing, `ℓ i ∏_{i ≤ m < j} s m = ℓ j`, so
`v ⬝ w = ∑_i ∑_{j ≥ i} f j ℓ j ρ^(−(j+1)) = ∑_j (j + 1) f j ℓ j ρ^(−(j+1))`. The last statement
follows from the first by induction on `t`, with `Matrix.dotProduct_mulVec` and
`Matrix.vecMul_vecMul`.

**Checks.**
- `L = [[1, 2], [1, 0]]`, `ρ = 2`: `v = (1, 1)`, `v L = (2, 2) = 2v`, and
  `v ⬝ w = 1 + 1/2 = 3/2`, which is `1 · 1 · 1/2 + 2 · 2 · 1/4`, the `μ` of 2.2's first Check.
- The same matrix at its other root `ρ = −1`: the discounted terms `f a ℓ a ρ^(−(a+1))` are `−1`
  and `2`, so the pairing is `1 · (−1) + 2 · 2 = 3`, while the `ℝ≥0∞` sum defining the mean in
  the Conventions, which applies `ENNReal.ofReal` to each term, gives `1 · 0 + 2 · 2 = 4`.

*Needs:* §3.1; Mathlib `Matrix.vecMul`, `Matrix.dotProduct_mulVec`, `Matrix.vecMul_vecMul`.

### 3.4 The period of a Leslie matrix

Copy `period` verbatim from PeriodicNonnegativeMatrices §1.1. Prove `period_leslie`: let `n ≥ 1`,
`f a ≥ 0` for `a < n`, `f (n − 1) > 0`, and `s a > 0` for `a + 1 < n`. Then `L` is irreducible,
every index has period `gcd {a | 1 ≤ a ≤ n, f (a − 1) > 0}`, and `L` is primitive exactly when
this gcd is one.

Route (proved here). In the quiver of positive entries the arrows are `0 → j` for `f j > 0` and
`i + 1 → i` for `i + 1 < n`. Every class reaches `0` by descending, and `0 → n − 1` then reaches
every class by descending, so `L` is irreducible. Every path `i → ⋯ → 0 → n − 1 → ⋯ → j` has
length at least one. The cycles are exactly the walks `0 → a − 1 → a − 2 → ⋯ → 0` for
`f (a − 1) > 0`, of length `a`. Such a walk is a cycle, the classes `0, a − 1, …, 1` being
distinct (for `a = 1` it is the loop `f 0 > 0`). Conversely an arrow out of a class `i ≠ 0` goes to
`i − 1`, so a cycle avoiding `0` would decrease forever. A cycle through `0` leaves it for some
`j` with `f j > 0` and is forced to descend to `0`. PeriodicNonnegativeMatrices §1.2,
`TauCetiRoadmap.PeriodicNonnegativeMatrices.period_eq_setGcd_cycleLengths`, turns this into the
period, and its §1.4, `isPrimitive_iff_period_eq_one`, gives the last statement.

**Checks.**
- `n = 4`, `s = (1, 1, 1)`, `f = (0, 1, 0, 1)`: fertile ages `2` and `4`, period 2, not primitive.
  With `f = (0, 0, 1, 1)`: fertile ages `3` and `4`, period 1, primitive.
- A fertile last class is needed: `n = 2`, `f = (1, 0)`, `s 0 = 1` gives `L = [[1, 0], [1, 0]]`. No
  positive entry leads into class `1`, so `L` is not irreducible and `L² = L` is not positive,
  although the gcd of the fertile ages is 1.

*Needs:* §3.1; PeriodicNonnegativeMatrices §§1.1, 1.2, 1.4; Mathlib `Matrix.IsIrreducible`,
`Matrix.toQuiver`, `finRotate`.

### 3.5 The births of a Leslie population

Define `leslieForcing n f s x t`. At `t = 0` it is `x 0`. At `t ≥ 1` it is the sum, over the
classes `1 ≤ a ≤ n − t`, of `x a (∏_{a ≤ m < a+t−1} s m) f (a + t − 1)`: the daughters born at time
`t` to the individuals present at time `0` in the classes `a ≥ 1`. It vanishes for `t ≥ n`. Prove
`leslie_births_renewal`: for `n ≥ 1`, every `f`, `s`, `x`, with `b(t) = (Lᵗ x) 0`,

- `b(t) = g(t) + ∑_{1 ≤ a ≤ t} k(a) b(t − a)`, with `g = leslieForcing n f s x` and `k` the net
  maternity of `L`;
- `(Lᵗ x) i = ℓ i b(t − i)` for `i ≤ t`;
- if `∑_{a < n} f a ℓ a ρ^(−(a+1)) = 1`, then `∑_t g(t) ρ⁻ᵗ = v ⬝ x`, with `v` the reproductive
  value of 3.3.

(BDM, §3.1, (3.18), p. 13, and (3.24), p. 14, for the renewal equation of the births and the
transform of its forcing, in the notation `b(t) = U X(t − 1)`, `k(t) = U Tᵗ⁻¹ V`.)

Route (proved here). Row `i + 1` of `L` gives `(Lᵗ⁺¹ x)(i + 1) = s i (Lᵗ x) i`. By induction,
`(Lᵗ x) i = ℓ i b(t − i)` for `i ≤ t`, and `(Lᵗ x) i = (∏_{i−t ≤ m < i} s m) x (i − t)` for
`i > t`. Row `0` gives `b(t) = ∑_j f j (Lᵗ⁻¹ x) j` for `t ≥ 1`. The terms with `j ≤ t − 1` are
`f j ℓ j b(t − 1 − j) = k(j + 1) b(t − (j + 1))`; the terms with `j ≥ t` are those of `g(t)`, with
`a = j − t + 1`. Ages `a > n` contribute nothing because `k(a) = 0` there. For the transform, the
coefficient of `x a` in `∑_t g(t) ρ⁻ᵗ` is `1 = v 0` for `a = 0` and
`∑_{a ≤ j < n} f j (∏_{a ≤ m < j} s m) ρ^(−(j−a+1)) = v a` for `a ≥ 1`. The sum is finite.

**Checks.**
- `L = [[1, 2], [1, 0]]`, `x = (1, 0)`: `Lᵗ x = (1, 0), (1, 1), (3, 1), (5, 3), (11, 5), …`, so
  `b = 1, 1, 3, 5, 11, …`, the births of 2.2's first Check. Here `g = (1, 0, 0, …)` and
  `∑ g(t) 2⁻ᵗ = 1 = v ⬝ x`.

*Needs:* §3.1, §3.3; Mathlib `Matrix.mulVec_mulVec`, `hasSum_sum_of_ne_finset_zero`.

### 3.6 The asymptotics of every Leslie population

`tendsto_leslie_pow_mulVec`: let `f a ≥ 0` for `a < n`, `s a ≥ 0` for `a + 1 < n`, `ρ > 0` with
`∑_{a < n} f a ℓ a ρ^(−(a+1)) = 1`, `d` the gcd of the support of `leslieMaternity n f s`,
`μ = ∑_{a < n} (a + 1) f a ℓ a ρ^(−(a+1))`, `g = leslieForcing n f s x`, and `w`, `v` as in 3.2 and
3.3. Then, for every class `i` and every `x`,

```text
ρ⁻ᵗ (Lᵗ x) i − w i (d/μ) ∑_{j < n, j ≡ t − i (mod d)} g(j) ρ⁻ʲ → 0,
```

and for `d = 1`, `ρ⁻ᵗ Lᵗ x → ((v ⬝ x)/μ) w`. No irreducibility is assumed. So `ρ⁻ᵗ (Lᵗ x) i` is
asymptotic to `w i` times a `d`-periodic function of `t − i` ([LS], Theorem 2.4, p. 4, for a
primitive projection matrix, where the limit is `(vᵗ x) u` with `vᵗ u = 1`; p. 10, for an
irreducible one of period `d`, where the population at the times `kd + i`, divided by the
matching power of `ρ`, converges for each residue `i`; BDM, §3.1, (3.24)–(3.25),
p. 14, with their Theorem 2.1 (iii), for the contribution of the initial state to the limit
through the renewal equation of the births).

Route (proved here). By 3.5, `ρ⁻ᵗ (Lᵗ x) i = w i · ρ^(−(t−i)) b(t − i)` for `t ≥ i`, and `b` solves
the renewal equation with net maternity `k` and forcing `g`. The hypotheses of 2.2 hold: `k ≥ 0`,
`k 0 = 0`, and `ρ` is a root. `g` vanishes from `n` on, so `∑ g(j) ρ⁻ʲ` converges. The `μ` of 2.2
is the finite positive number `μ` above. For `t − i ≥ n`, the set `{j ≤ t − i | d ∣ t − i − j}`
meets the support of `g` in `{j < n | j ≡ t − i (mod d)}`. So 2.2 applied at `t − i` gives the
first statement. For `d = 1` it gives `ρ⁻ᵗ (Lᵗ x) i → w i (∑ g(j) ρ⁻ʲ)/μ`, and
`∑ g(j) ρ⁻ʲ = v ⬝ x` by 3.5.

**Checks.**
- `L = [[1, 2], [1, 0]]`, `x = (1, 0)`: `ρ = 2`, `μ = 3/2`, `v ⬝ x = 1`, `w = (1, 1/2)`, so
  `2⁻ᵗ Lᵗ x → (2/3, 1/3)`. At `t = 4` the left side is `(11/16, 5/16)`.
- `L = [[0, 4], [1, 0]]`, `x = (1, 0)`: `2⁻ᵗ Lᵗ x` alternates `(1, 0), (0, 1/2)`. With `d = 2`,
  `μ = 2`, `g = (1, 0, 0, …)` and `w = (1, 1/2)`, the periodic term is `(1, 0)` for even `t` and
  `(0, 1/2)` for odd `t`, so the difference is identically zero.

*Needs:* §2.2, §3.5.

### Examples

The matrices `[[1, 2], [1, 0]]` (primitive, `ρ = 2`), `[[0, 4], [1, 0]]` (period 2) and
`[[0, 4, 0], [1, 0, 0], [0, 1, 0]]` (reducible, with a post-reproductive class), and the Leslie
matrices of size 4 of 3.4's Checks.

### Dependencies

3.1 uses no other target. 3.2 uses 1.3 and 3.1. 3.3 uses 3.1. 3.4 uses 3.1 and
PeriodicNonnegativeMatrices §§1.1, 1.2, 1.4. 3.5 uses 3.1 and 3.3. 3.6 uses 2.2 and 3.5.

## Scope and ownership

- **Strong ergodic theorem.** For a primitive Leslie matrix the case `d = 1` of 3.6 is an instance
  of the finite Perron–Frobenius convergence `B^t/ρ^t → v uᵀ/(u ⬝ v)` of ClassicalErgodicTheory
  §8.6 item 1, with the eigenvectors of 3.2 and 3.3, which Tau Ceti proves as
  `Matrix.IsPrimitive.tendsto_inv_pow_smul_pow` for strictly positive eigenvectors `u`, `v`. That
  theorem is not restated here. Target 3.6
  covers every period and reducible Leslie matrices, which that theorem does not.
- **Peripheral spectrum.** For an irreducible matrix of period at least two, the eigenvalues of
  maximal modulus and their simplicity are PeriodicNonnegativeMatrices §2.2. For an irreducible
  Leslie matrix of period at least two, 3.2 is an instance of it through 3.4. Target 3.2 also
  covers reducible Leslie matrices, and its route goes through the Euler–Lotka equation. The open
  roadmap ReducibleNonnegativeMatrices computes the algebraic multiplicity of the spectral radius
  of any nonnegative matrix from its classes (its §3.1); for a Leslie matrix
  this gives the simplicity of `ρ`, one case of the last item of 3.2. It does not treat the other
  eigenvalues of maximal modulus of a reducible matrix, and 3.2 does not depend on it.
- **Renewal theory.** The renewal measure, the renewal equation for measures on `[0, ∞)` and the
  renewal theorems are owned by MarkovChainsAndRenewal and Tau Ceti. This roadmap uses Tau Ceti's
  lattice renewal theorem, the content of MarkovChainsAndRenewal §5.3, and states only the
  sequence form 2.1 that the Lotka theorem needs.
- **Continuous time.** Lotka's renewal equation `B = G + B ∗ m` in continuous time is not treated.
  Its forcing is not monotone in general. MarkovChainsAndRenewal §6.3 states the key renewal
  theorem only for nonincreasing forcings, and a theorem for directly Riemann integrable forcings
  is needed. This roadmap keeps to discrete time, where 2.1 is enough.
- **Not treated.** Weak ergodicity of products of time-varying Leslie matrices in Hilbert's
  projective metric (a public Lean library proves it, see below); sensitivities of `ρ` to the
  matrix entries (the same library proves Hamilton's derivative of the Euler–Lotka root in a
  fecundity, `Domains/Biology/Ecology/HamiltonFecunditySensitivity.lean`,
  `hasDerivAt_root_fecundity`); population momentum; density dependence. PopulationDynamics
  treats populations without age structure and does not overlap.

**Prior formalization.** facebookresearch/atlas-lean (commit `9b10bd32`) has a Leslie matrix with
its first row and subdiagonal and proves, without `sorry`, the following.

- `Domains/Biology/Ecology/Leslie.lean`: `isIrreducible_leslieMatrix`, irreducibility with a fertile
  last class (the first part of 3.4); `sum_fertility_mul_survivorship_div_pow_eq_one` and
  `exists_perron_root_sum_eq_one`, the Euler–Lotka equation for an eigenvalue with a positive
  eigenvector (part of the first item of 3.2).
- `Domains/Biology/Demography/Leslie.lean`: `tendsto_leslieMatrix_pow_mulVec_div_pow` and
  `exists_stable_age_distribution`, the strong ergodic theorem for primitive Leslie matrices.
- `Domains/Biology/Ecology/LotkaCharacteristicRoot.lean`: `existsUnique_charFun_eq_one`, the
  continuous-time Euler–Lotka root.
- `MathlibExt/LinearAlgebra/Matrix/WeakErgodicityHilbertMetricForwardProductLe.lean`:
  `hilbertMetric_forwardProduct_le`, weak ergodicity in Hilbert's projective metric: the distance
  between two populations projected by a product of matrices from an ergodic set decays
  geometrically. The convergence of the normalized age structures is recorded there only as a
  statement without proof (`WantedExt/Biology/Ecology/WeakErgodicityWanted.lean`,
  `tendsto_normalize_sub`).

google-deepmind/formal-papers-2026 (commit `b24c2267`, Apache-2.0),
`arxiv/2606.22001/Papers/arxiv_2606_22001/LeslieFramework.lean`, proves for its own
finite-support Leslie matrix the following.

- `existsUnique_eulerLotka_pos`: the finite-support case of 1.1.
- `one_lt_netReprodNumber_iff_one_lt_lam` and its two companions: the first two statements of 1.2
  for finite support.
- `exists_ne_zero_mulVec_pureLeslieMatrix_iff`: eigenvectors for nonzero eigenvalues.
- `abs_le_of_mulVec_pureLeslieMatrix_eq`: the bound `|λ| ≤ ρ` for real eigenvalues (part of 3.2).

or4nge19/MCMC (commit `581afc0b`, Apache-2.0) defines the period of a vertex of a quiver and the
index of imprimitivity (`MCMC/PF/Combinatorics/Quiver/Cyclic.lean`, `Quiver.period`,
`Quiver.indexOfImprimitivity`) and proves, in
`MCMC/PF/LinearAlgebra/Matrix/PerronFrobenius/Aperiodic.lean`, that an irreducible real matrix is
aperiodic (index of imprimitivity one) exactly when a vertex has period one
(`Matrix.isAperiodic_iff_period_eq_one`) and that a primitive matrix is aperiodic
(`Matrix.primitive_implies_irreducible_and_aperiodic`). Its `Ergodicity.lean` states, with `sorry`,
weak ergodicity of inhomogeneous products through Birkhoff's contraction coefficient
(`Matrix.weaklyErgodicRatio_iff_tendsto_birkhoffContraction_zero`). The period used in 3.4 is
PeriodicNonnegativeMatrices' gcd of the return times, not this one. None of these
libraries is a dependency of Tau Ceti. The definitions here are stated in their own shape, and
the theorems of Layers 1–3 that these libraries prove in special cases stay targets in the
generality stated here.

## Exact supplier contracts

### From Mathlib

- `Nat.setGcd`, `Nat.setGcd_dvd_of_mem`, `Nat.setGcd_eq_zero_iff`, `Nat.span_singleton_setGcd`
  (`Mathlib/NumberTheory/FrobeniusNumber.lean`): the gcd of a set of naturals, and
  `Ideal.span {(setGcd s : ℤ)} = Ideal.span ((↑) '' s)`, which gives Bézout's identity.
- `continuousOn_tsum`, `tendsto_tsum_of_dominated_convergence`, `norm_tsum_le_tsum_norm`,
  `Summable.abs`, `intermediate_value_Icc'`.
- `Matrix.charpoly`, `Matrix.det_succ_row_zero`, `Matrix.charpoly_map`,
  `Matrix.mem_spectrum_iff_isRoot_charpoly`, `Matrix.dotProduct_mulVec`, `Matrix.vecMul_vecMul`,
  `Matrix.mulVec_mulVec`, `Matrix.IsIrreducible`, `Matrix.IsPrimitive`, `Matrix.toQuiver`.
- `Polynomial.rootMultiplicity_pos` (for `p ≠ 0`, `0 < rootMultiplicity x p ↔ IsRoot p x`) and
  `Polynomial.one_lt_rootMultiplicity_iff_isRoot` (over a commutative ring, for `p ≠ 0`,
  `1 < rootMultiplicity t p ↔ IsRoot p t ∧ IsRoot (derivative p) t`).
- `hasSum_sum_of_ne_finset_zero`, `MeasureTheory.Measure.dirac`, `MeasureTheory.Measure.sum`.

### From Tau Ceti

- `MeasureTheory.Measure.renewalMeasure μ = Measure.sum μ.convolutionPower`
  (`TauCeti/Probability/Renewal/Measure.lean`).
- `MeasureTheory.Measure.renewalMeasure_eq_dirac_add_conv` (s-finite `μ`):
  `μ.renewalMeasure = dirac 0 + μ ∗ μ.renewalMeasure`.
- `MeasureTheory.Measure.conv_sum` (`TauCeti/MeasureTheory/Group/Convolution/Power.lean`):
  `μ ∗ Measure.sum ν = Measure.sum (fun i ↦ μ ∗ ν i)` for countably many s-finite `ν i`.
- `MeasureTheory.Measure.IsLatticeSpan μ a` for `μ` on `ℝ≥0`: `0 < a` and `μ`-almost every point is
  a natural multiple of `a` (`TauCeti/Probability/Renewal/Lattice/Basic.lean`).
- `MeasureTheory.Measure.IsLatticeSpan.isGreatest_setGcd_mul` (same file): if `a` is a span of `μ`
  and `μ {0}ᶜ ≠ 0`, the greatest span is `Nat.setGcd {n | 0 < n ∧ 0 < μ {n * a}} * a`.
- `MeasureTheory.Measure.IsLatticeSpan.tendsto_renewalMeasure_real_mul`
  (`TauCeti/Probability/Renewal/Lattice/Blackwell.lean`): for a probability measure `F` on `ℝ≥0`
  and its greatest span `a`, `F.renewalMeasure.real {n * a}` tends to
  `a * ((∫⁻ t, (t : ℝ≥0∞) ∂F)⁻¹).toReal`.

### From TauCetiRoadmap.PeriodicNonnegativeMatrices

- §1.1 `period A i = Nat.setGcd {k | 0 < k ∧ 0 < (A ^ k) i i}` (copied verbatim).
- §1.2 `TauCetiRoadmap.PeriodicNonnegativeMatrices.period_eq_setGcd_cycleLengths`: for
  irreducible `A`, the period is the gcd of the lengths of the cycles of the quiver of positive
  entries.
- §1.4 `isPrimitive_iff_period_eq_one`: `A.IsPrimitive ↔ A.IsIrreducible ∧ period A i = 1`.

## References

- [BDM] B. Boldin, O. Diekmann, J. A. J. Metz, *Population growth in discrete time: a renewal
  equation oriented survey*, J. Difference Equ. Appl. (2023); arXiv:2306.09193v2: §2.1
  ((2.1)–(2.8), Theorem 2.1, pp. 4–6), §3.1 ((3.18)–(3.28) and Example 3.1, pp. 13–15).
- [Als] G. Alsmeyer, *Renewal, Recurrence and Regeneration*, lecture notes, Münster (2010):
  §3.1, Theorem 3.1.1 and the notation before it, pp. 65–66.
- [LS] C.-K. Li, H. Schneider, *Applications of Perron–Frobenius theory to population dynamics*,
  J. Math. Biol. 44 (2002); arXiv:math/0109008v1: Theorem 2.4, p. 4; Theorem 3.1, p. 5; §4, p. 10.
- W. Feller, *An Introduction to Probability Theory and Its Applications*, vol. I, §XIII.10, as
  the source BDM give for their Theorem 2.1.
