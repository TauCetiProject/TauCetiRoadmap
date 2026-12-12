# Roadmap: Hermite expansions of tempered distributions

**Summary.** The Hermite functions `hₙ` diagonalise the number operator
`N = (x² − 1 − d²/dx²)/2` of the harmonic oscillator, `N hₙ = n hₙ`, and every Schwartz function on
the line is the sum of its Hermite series. This roadmap turns that into a description of Schwartz
space and of its dual by sequences (Simon's N-representation). Write `cₙ(f) = ∫ hₙ f` for the
Hermite coefficients of a complex Schwartz function `f` and `‖f‖₍ₖ₎ = ‖(N + 1)ᵏ f‖₂` for its
`k`-th oscillator seminorm. The headline results are these.

- **Oscillator norms.** `‖f‖₍ₖ₎² = Σₙ (n + 1)^{2k} |cₙ(f)|²`. Each `‖·‖₍ₖ₎` is bounded by a
  constant times the Schwartz seminorms `sup |x|ᵃ |f⁽ᵇ⁾|` with `a ≤ 2k + 2` and `b ≤ 2k`, and the
  family of oscillator seminorms generates the topology of Schwartz space.
- **The N-representation.** Schwartz space is complete, and a complex sequence is the Hermite
  coefficient sequence of a Schwartz function, which is then unique, exactly when it is rapidly
  decreasing (`(n + 1)ᵏ |cₙ|` is bounded for every `k`).
- **Tempered distributions.** A complex sequence is `(T(hₙ))ₙ` for a tempered distribution `T`
  exactly when it is polynomially bounded. For every `T` the series `Σ T(hₙ) hₙ` converges to `T`
  pointwise on Schwartz space and uniformly on its bounded sets.
- **Regularity.** If `|T(hₙ)| ≤ C (n + 1)ʲ` for every `n` and `k ≥ j + 1`, then
  `T(f) = ∫ ((N + 1)ᵏ f) g` for some `g ∈ L²(ℝ)`. Every tempered distribution is a finite-order
  derivative of a continuous function of polynomial growth.

The roadmap builds on Tau Ceti's Hermite functions (their orthonormal basis of `L²(ℝ)`, the ladder
relations and the oscillator equation) and on QuantumHarmonicOscillator, whose growth of the
Schwartz seminorms of `hₙ` and convergence of Hermite expansions in Schwartz space it uses. It
works with Mathlib's tempered distributions `𝓢'(ℝ, ℂ)`. It is meant for consumers of Hermite
expansions of distributions: the fractional Fourier transform on distributions, Gaussian measures
on the dual of Schwartz space, and Sobolev-type scales of the oscillator.

Layer 1 sets up the number operator on complex Schwartz space and the oscillator seminorms. Layer 2
proves that Schwartz space is complete and gives the N-representation. Layer 3 treats tempered
distributions: their coefficients, the convergence of their Hermite series, and the two regularity
theorems.

## Conventions

- **Hermite functions.** `hₙ = TauCeti.hermiteFunction n`,
  `hₙ(x) = Heₙ(x√2) e^{−x²/2} / √(n! √π)` with Mathlib's probabilists' `Polynomial.hermite`; they
  are real, orthonormal and complete in `L²(ℝ)` (`TauCeti.hermiteHilbertBasis`).
  `complexHermiteSchwartzMap n` is `hₙ` as an element of `𝓢(ℝ, ℂ)`: Tau Ceti's real
  `TauCeti.hermiteSchwartzMap n` followed by `Complex.ofRealCLM` (`SchwartzMap.postcompCLM`).
  At the pins Tau Ceti has a definition with this name and body in its own namespace
  (`TauCeti.complexHermiteSchwartzMap`, `.../Function/Schwartz/Complex.lean`); the roadmap keeps
  its own definition here.
- **Coefficients.** For `f ∈ 𝓢(ℝ, ℂ)`, `hermiteCoeff f n = cₙ(f) = ∫ hₙ(x) f(x) dx`, with no
  complex conjugation. As `hₙ` is real, `cₙ(f) = ⟪hₙ, f⟫` for the inner product of `L²(ℝ, ℂ)`,
  which is conjugate-linear in the first slot.
- **Number operator.** `numberOperator f = ((x² − 1) f − f″)/2` on `𝓢(ℝ, ℂ)`, built from
  `SchwartzMap.smulLeftCLM` (the multiplier `x ↦ x² − 1` has temperate growth, so it is the
  multiplication and not the junk value `0`) and `SchwartzMap.derivCLM`. It is the complex form of
  Tau Ceti's real `TauCeti.hermiteNumberCLM`. `numberOperator + 1` is `N + id`.
- **Oscillator seminorms.** `oscillatorSeminorm k f = ‖(N + 1)ᵏ f‖₂`, the norm in `L²(ℝ, ℂ)` of the
  class of `(N + 1)ᵏ f` (`SchwartzMap.toLpCLM`). Written `‖f‖₍ₖ₎` below; `‖f‖₍₀₎ = ‖f‖₂`.
- **Schwartz seminorms.** `p_{a,b}(f) = sup_x |x|ᵃ |f⁽ᵇ⁾(x)|`, Mathlib's
  `SchwartzMap.seminorm ℂ a b` (on the line `‖iteratedFDeriv ℝ b f x‖ = |f⁽ᵇ⁾(x)|`), and
  `schwartzSeminormFamily ℂ ℝ ℂ` is the family `(a, b) ↦ p_{a,b}`.
- **Sequences.** A sequence `c : ℕ → ℂ` is rapidly decreasing when for every `k` there is `C` with
  `(n + 1)ᵏ |c n| ≤ C` for all `n`, and polynomially bounded when there are `C`, `k` with
  `|c n| ≤ C (n + 1)ᵏ` for all `n`. Both are written out as these bounds in the statements; the
  two sequence spaces are not given names.
- **Tempered distributions.** `𝓢'(ℝ, ℂ)` is Mathlib's `TemperedDistribution ℝ ℂ`, the continuous
  `ℂ`-linear functionals on `𝓢(ℝ, ℂ)` with the topology of pointwise convergence. A Schwartz `g`
  is the distribution `f ↦ ∫ f g` (`SchwartzMap.toTemperedDistributionCLM`), an `L²` class `g` is
  `f ↦ ∫ f g` (`MeasureTheory.Lp.toTemperedDistribution`). Bounded subsets of `𝓢(ℝ, ℂ)` are the
  von Neumann bounded ones (`Bornology.IsVonNBounded`); uniform convergence on them is
  convergence in the strong topology of the dual, stated in 3.2 without naming that topology.

## Layer 1: the number operator and the oscillator seminorms

The number operator is symmetric for the bilinear pairing and diagonal on the Hermite functions;
the oscillator seminorms are then read off the coefficients and compared with the Schwartz
seminorms. Every later layer uses these three facts.

### 1.1 The number operator on coefficients

Prove `hermiteCoeff_numberOperator`: for `f ∈ 𝓢(ℝ, ℂ)` and every `n`, `cₙ(N f) = n cₙ(f)`.

(Proved here.) Route. Put `φ = complexHermiteSchwartzMap n`. Two integrations by parts
(`SchwartzMap.integral_mul_deriv_eq_neg_deriv_mul`, applied to `φ, f′` and to `φ′, f`) give
`∫ φ f″ = ∫ φ″ f`, so `∫ φ (N f) = ∫ ((x² − 1) φ − φ″)/2 · f`. The derivatives of `φ` are those of
`hₙ` cast to `ℂ`, and `TauCeti.deriv_deriv_hermiteFunction` gives `hₙ″ = (x² − 2n − 1) hₙ`, so
`((x² − 1) φ − φ″)/2 = n φ`. The pointwise form of `N f` comes from
`SchwartzMap.smulLeftCLM_apply_apply` (the multiplier has temperate growth) and
`SchwartzMap.derivCLM_apply`.

**Checks.**

- From the formula for `hₙ`, `((x² − 1) hₙ − hₙ″)/2 = n hₙ` for `n ≤ 5` (exact, sympy). Without the
  `−1`, the operator `(x² − d²/dx²)/2` sends `h₀` to `h₀/2`: it is `N + ½`, not `N`.
- Iterating, `cₙ((N + 1) f) = (n + 1) cₙ(f)`; for `f = x² e^{−x²}` this holds for `n ≤ 4` by exact
  integration.

*Needs:* Tau Ceti `TauCeti.hermiteSchwartzMap`, `TauCeti.deriv_deriv_hermiteFunction`; Mathlib
`SchwartzMap.integral_mul_deriv_eq_neg_deriv_mul`, `SchwartzMap.smulLeftCLM_apply_apply`,
`SchwartzMap.derivCLM_apply`, `SchwartzMap.postcompCLM`.

### 1.2 Oscillator seminorms in coefficients

Prove `hasSum_sq_oscillatorSeminorm`: for `f ∈ 𝓢(ℝ, ℂ)` and every `k`,
`Σₙ (n + 1)^{2k} |cₙ(f)|² = ‖f‖₍ₖ₎²`, the series converging (`HasSum`).

(Proved here.) Route. By 1.1 and induction on `k`, `cₙ((N + 1)ᵏ f) = (n + 1)ᵏ cₙ(f)`. Since `hₙ` is
real, `cₙ(g) = ⟪hermiteFunctionLp ℂ n, g⟫` for the class of a Schwartz `g` in `L²(ℝ, ℂ)` (the
inner product is `∫ conj(hₙ) g`). Parseval's identity for the Hermite basis
(`TauCeti.summable_norm_sq_inner_hermiteFunctionLp`, `TauCeti.tsum_norm_sq_inner_hermiteFunctionLp`)
applied to the class of `g = (N + 1)ᵏ f` gives the sum `Σ |cₙ(g)|² = ‖g‖₂²`.

**Checks.**

- `f = x² h₀` equals `h₀/2 + h₂/√2`, so the right side is `¼ + 9ᵏ/2`; direct integration of
  `|(N + 1)ᵏ f|²` gives `¼ + 9ᵏ/2` for `k ≤ 3` (exact, sympy).
- `‖hₙ‖₍ₖ₎ = (n + 1)ᵏ`, by orthonormality (`TauCeti.inner_hermiteFunctionLp`).

*Needs:* 1.1; Tau Ceti `TauCeti.hermiteFunctionLp`, `TauCeti.inner_hermiteFunctionLp`,
`TauCeti.summable_norm_sq_inner_hermiteFunctionLp`, `TauCeti.tsum_norm_sq_inner_hermiteFunctionLp`;
Mathlib `SchwartzMap.toLpCLM`, `SchwartzMap.coeFn_toLp`.

### 1.3 Comparison with the Schwartz seminorms

Prove `oscillatorSeminorm_le`: for every `k` there is `C ≥ 0` such that for every `f ∈ 𝓢(ℝ, ℂ)`,
`‖f‖₍ₖ₎ ≤ C max { p_{a,b}(f) : a ≤ 2k + 2, b ≤ 2k }` (the supremum over
`Finset.Iic (2k + 2, 2k)` of `schwartzSeminormFamily ℂ ℝ ℂ`).

(Proved here.) Route. Induction on
`k` gives constants `q_{a,b}` with `(N + 1)ᵏ f = Σ_{a + b ≤ 2k} q_{a,b} xᵃ f⁽ᵇ⁾`: the operator
`N + 1 = (x² + 1 − d²/dx²)/2` sends `xᵃ f⁽ᵇ⁾` to a combination of `x^{a+2} f⁽ᵇ⁾`, `xᵃ f⁽ᵇ⁾`,
`x^{a−2} f⁽ᵇ⁾`, `x^{a−1} f⁽ᵇ⁺¹⁾` and `xᵃ f⁽ᵇ⁺²⁾`, raising `a + b` by at most two. For any Schwartz
`g`, `‖g‖₂² ≤ sup |(1 + x²) g|² ∫ (1 + x²)^{−2} dx ≤ π sup |(1 + x²) g|²` (as
`(1 + x²)^{−2} ≤ (1 + x²)^{−1}`, whose integral is `π`), and
`sup |(1 + x²) xᵃ f⁽ᵇ⁾| ≤ p_{a,b}(f) + p_{a+2,b}(f)`; with `a ≤ 2k`, `b ≤ 2k` every index lies in
the box. So `C = 2 π^{1/2} Σ |q_{a,b}|` works.

**Checks.**

- `∫ (1 + x²)^{−2} dx = π/2` and `∫ (1 + x²)^{−1} dx = π` (exact). At `k = 0` the bound reads
  `‖f‖₂ ≤ C max(p_{0,0}, p_{1,0}, p_{2,0})(f)`.
- At `k = 1`, `(1 + x²)(N + 1) f = (x⁴ + 2x² + 1) f/2 − (1 + x²) f″/2`: the seminorms used are
  `p_{a,b}` with `a ≤ 4`, `b ≤ 2`.

*Needs:* 1.2; Mathlib `SchwartzMap.seminorm`, `schwartzSeminormFamily`,
`norm_iteratedFDeriv_eq_norm_iteratedDeriv`, `SchwartzMap.smulLeftCLM_apply_apply`,
`SchwartzMap.derivCLM_apply`, `integral_univ_inv_one_add_sq`.

### Examples

- One term of the sum of 1.2 gives `(n + 1)ᵏ |cₙ(f)| ≤ ‖f‖₍ₖ₎` for every `n` and `k`: the
  coefficients of a Schwartz function decay faster than every power of `n + 1`. The later layers
  use this bound as "1.2".
- `‖h₀ + 2h₁‖₍₁₎² = 1 + 4 · 2² = 17`, from 1.2.
- The Gaussian `e^{−x²/2} = π^{1/4} h₀` has `‖·‖₍ₖ₎ = π^{1/4}` for every `k`.

### Dependencies

Tau Ceti's Hermite functions (`Function/Basic`, `Function/Schwartz/Basic`, `Function/Oscillator`,
`Function/Lp`, `Function/Orthonormal`, `Function/Parseval`); Mathlib's Schwartz space and its
derivative and multiplication operators.

## Layer 2: completeness and the N-representation

Schwartz space is complete; with the convergence of Hermite expansions in Schwartz space this
makes the oscillator seminorms a defining family, and identifies Schwartz space with the rapidly
decreasing sequences. Layer 3 uses all three results.

### 2.1 Schwartz space is complete

Prove `completeSpace_schwartzMap`: for a real normed space `E` and a real Banach space `F`, the
Schwartz space `𝓢(E, F)`, with Mathlib's uniform structure, is complete.

(Proved here.) Route. The uniformity is that of the topological additive group
(`SchwartzMap.instIsUniformAddGroup`) and is countably generated
(`SchwartzMap.instFirstCountableTopology`), so it suffices that every Cauchy sequence `(fᵢ)`
converges (`UniformSpace.complete_of_cauchySeq_tendsto`). A Cauchy sequence is Cauchy for every
seminorm `p_{k,m}`, so for every `m` the derivatives `iteratedFDeriv ℝ m fᵢ` converge uniformly on
`E` (the case `k = 0`) to some `gₘ`, the target `E [×m]→L[ℝ] F` being complete. The derivative of
`iteratedFDeriv ℝ m fᵢ` is `iteratedFDeriv ℝ (m + 1) fᵢ` up to the currying isometry, so
`hasFDerivAt_of_tendstoUniformly` gives that `gₘ` is differentiable with derivative the curried
`gₘ₊₁`; by induction `f = g₀` is smooth with `iteratedFDeriv ℝ m f = gₘ`
(`contDiff_of_differentiable_iteratedFDeriv`). The Cauchy sequence is bounded in each `p_{k,m}`, so
`‖x‖ᵏ ‖gₘ(x)‖ ≤ supᵢ p_{k,m}(fᵢ)` and `f` is a Schwartz function; finally
`p_{k,m}(fᵢ − f) ≤ sup_{l ≥ i} p_{k,m}(fᵢ − f_l)`, which tends to `0`.

*Needs:* Mathlib `SchwartzMap.instUniformSpace`, `SchwartzMap.instIsUniformAddGroup`,
`SchwartzMap.instFirstCountableTopology`, `UniformSpace.complete_of_cauchySeq_tendsto`,
`hasFDerivAt_of_tendstoUniformly`, `contDiff_of_differentiable_iteratedFDeriv`,
`SchwartzMap.seminorm`.

### 2.2 The oscillator seminorms generate the topology

Prove `withSeminorms_oscillatorSeminorm`: the topology of `𝓢(ℝ, ℂ)` is the one generated by the
oscillator seminorms `‖·‖₍ₖ₎`, `k ∈ ℕ` (`WithSeminorms`).

Route. By `WithSeminorms.congr` from `schwartz_withSeminorms` it suffices to bound each family by
finite sups of the other. One direction is 1.3. For the other, fix `(k, m)`. (a) The complex
expansion: for `f ∈ 𝓢(ℝ, ℂ)` let `u`, `v ∈ 𝓢(ℝ, ℝ)` be its real and imaginary parts
(`SchwartzMap.postcompCLM` with `Complex.reCLM`, `Complex.imCLM`); then `f = ι u + i ι v` with
`ι = SchwartzMap.postcompCLM Complex.ofRealCLM`, `cₙ(f) = ∫ hₙ u + i ∫ hₙ v`, and
QuantumHarmonicOscillator 4.0 (`hasSum_hermiteSchwartzMap_expansion`) for `u` and `v`, pushed
through the continuous `ℝ`-linear map `ι`, gives `Σₙ cₙ(f) complexHermiteSchwartzMap n = f` in
`𝓢(ℝ, ℂ)`. (b) `p_{k,m}` of `complexHermiteSchwartzMap n` equals `p_{k,m}(hₙ)`, since `ofReal` is a
linear isometry (`LinearIsometry.norm_iteratedFDeriv_comp_left`), and QuantumHarmonicOscillator 4.0
(`exists_seminorm_hermiteSchwartzMap_le`) gives `C`, `M` with `p_{k,m}(hₙ) ≤ C (1 + n)^M`. (c) As
`p_{k,m}` is continuous, (a) gives `p_{k,m}(f) ≤ Σ |cₙ(f)| p_{k,m}(hₙ) ≤ C Σ (1 + n)^M |cₙ(f)|`,
and the Cauchy–Schwarz inequality with 1.2 at `M + 1` bounds this by
`C (Σ (n + 1)^{−2})^{1/2} ‖f‖₍M+1₎ = C (π/√6) ‖f‖₍M+1₎`.

**Checks.**

- The constant `Σ (n + 1)^{−2} = π²/6` of (c) is also the sum `Σₙ ‖hₙ‖₍ₖ₎ (n + 1)^{−(k+2)}`, the
  norm `‖hₙ‖₍ₖ₎ = (n + 1)ᵏ` against the bound `|cₙ(f)| ≤ (n + 1)^{−(k+2)} ‖f‖₍ₖ₊₂₎` of 1.2: the
  expansion `f = Σ cₙ(f) hₙ` converges absolutely from `‖·‖₍ₖ₊₂₎` into `‖·‖₍ₖ₎`, which is the
  nuclearity of Schwartz space in these norms.

*Needs:* 1.2, 1.3; QuantumHarmonicOscillator 4.0 `exists_seminorm_hermiteSchwartzMap_le`,
`hasSum_hermiteSchwartzMap_expansion`; Mathlib `schwartz_withSeminorms`, `WithSeminorms.congr`,
`SchwartzMap.postcompCLM`, `Complex.reCLM`, `Complex.imCLM`, `Complex.ofRealCLM`,
`LinearIsometry.norm_iteratedFDeriv_comp_left`.

### 2.3 The N-representation

Prove `existsUnique_hermiteCoeff_iff`: a sequence `c : ℕ → ℂ` is the coefficient sequence
`(cₙ(f))ₙ` of exactly one `f ∈ 𝓢(ℝ, ℂ)` if and only if it is rapidly decreasing, that is, for every
`k` there is `C` with `(n + 1)ᵏ |c n| ≤ C` for all `n`.

Route. If `cₙ(f) = c n` for all `n`, one term of the sum of 1.2 gives `(n + 1)ᵏ |c n| ≤ ‖f‖₍ₖ₎`.
Conversely let `c` be rapidly decreasing. Uniqueness: if `cₙ(f) = cₙ(g)` for all `n` then
`‖f − g‖₂ = 0` by 1.2 at `k = 0`, so `f = g` almost everywhere, hence everywhere, both being
continuous (`Continuous.ae_eq_iff_eq`). Existence: put
`S_M = Σ_{n<M} c n complexHermiteSchwartzMap n`.
By orthonormality `cₘ(S_M) = c m` for `m < M` and `0` otherwise, so 1.2 gives
`‖S_M − S_{M′}‖₍ₖ₎² = Σ_{M′ ≤ n < M} (n + 1)^{2k} |c n|² ≤ C² Σ_{n ≥ M′} (n + 1)^{−2}` for
`M′ ≤ M`, where `(n + 1)^{k+1} |c n| ≤ C`. So `(S_M)` is Cauchy for every oscillator seminorm,
hence for the uniformity of `𝓢(ℝ, ℂ)` (2.2, and `WithSeminorms.hasBasis` for the neighbourhoods of
`0`), and converges to some `f` by 2.1. Each `cₘ` is continuous (`|cₘ(g)| ≤ ‖g‖₍₀₎` by 1.2, and
`‖·‖₍₀₎` is continuous by 2.2), so `cₘ(f) = lim_M cₘ(S_M) = c m`.

**Checks.**

- `c n = 2^{−n}` is rapidly decreasing; the corresponding `f` is `Σ 2^{−n} hₙ`.
- `c n = (n + 1)^{−1}` is square summable but not rapidly decreasing (`k = 2` fails): `Σ c n hₙ` is
  an `L²` function which is not (almost everywhere equal to) a Schwartz function.
- `c n = 1` for `n = 3`, else `0`, gives `f = h₃`.

*Needs:* 1.2, 2.1, 2.2; Tau Ceti `TauCeti.inner_hermiteFunctionLp`; Mathlib
`WithSeminorms.hasBasis`, `Continuous.ae_eq_iff_eq`.

### Examples

- With 1.2, 2.3 says that `f ↦ (cₙ(f))ₙ` is a linear bijection from `𝓢(ℝ, ℂ)` onto the rapidly
  decreasing sequences, continuous with continuous inverse for the seminorms
  `sup_n (n + 1)ᵏ |cₙ|`: `sup_n (n + 1)ᵏ |cₙ(f)| ≤ ‖f‖₍ₖ₎` and
  `‖f‖₍ₖ₎ ≤ (π/√6) sup_n (n + 1)^{k+1} |cₙ(f)|` by 1.2.

### Dependencies

Layer 1; QuantumHarmonicOscillator 4.0; Mathlib's uniform structure on Schwartz space and
`schwartz_withSeminorms`.

## Layer 3: tempered distributions

A tempered distribution is determined by its values on the Hermite functions, those values are
exactly the polynomially bounded sequences, and the Hermite series converges. The two regularity
theorems follow.

### 3.1 Coefficients of tempered distributions

Prove `exists_temperedDistribution_iff`: a sequence `a : ℕ → ℂ` is `(T(hₙ))ₙ` for some
`T ∈ 𝓢'(ℝ, ℂ)` if and only if there are `C`, `k` with `|a n| ≤ C (n + 1)ᵏ` for all `n`. Such a
`T` is unique by 3.2.

Route. If `a n = T(hₙ)`: `f ↦ |T f|` is a continuous seminorm, so by 2.2 and
`Seminorm.bound_of_continuous` it is at most a constant times a finite maximum of oscillator
seminorms; these increase with the index (1.2), so `|T f| ≤ C ‖f‖₍ₖ₎` for one `k`, and
`‖hₙ‖₍ₖ₎ = (n + 1)ᵏ` (1.2 and orthonormality). Conversely put `L f = Σₙ cₙ(f) a n`. By 1.2,
`|cₙ(f) a n| ≤ C (n + 1)^{−2} ‖f‖₍ₖ₊₂₎`, so the series converges absolutely, `L` is linear and
`|L f| ≤ C (π²/6) ‖f‖₍ₖ₊₂₎`; by 2.2 `L` is continuous, and it is an element of `𝓢'(ℝ, ℂ)`
(`ContinuousLinearMap.toPointwiseConvergenceCLM`). By orthonormality `cₙ(hₘ) = 1` for `n = m` and
`0` otherwise, so `L(hₘ) = a m`.

**Checks.**

- The Dirac distribution at `0` has `δ₀(hₙ) = hₙ(0)`, which is `0` for odd `n`, and
  `h_{2m}(0)² = C(2m, m) 4^{−m} π^{−1/2} ≤ π^{−1/2}` (exact for `m ≤ 7`; in general
  `C(2m, m) ≤ 4ᵐ`): bounded, `k = 0`.
- `a n = 2ⁿ` is not polynomially bounded and is the sequence of no tempered distribution; the
  series `Σ 2ⁿ cₙ(f)` diverges for `f = Σ e^{−√n} hₙ`, which is a Schwartz function by 2.3.

*Needs:* 1.2, 2.2; Mathlib `Seminorm.bound_of_continuous`,
`ContinuousLinearMap.toPointwiseConvergenceCLM`, `TemperedDistribution`.

### 3.2 Convergence of the Hermite series

Prove `hasSum_temperedDistribution`: for `T ∈ 𝓢'(ℝ, ℂ)`, the series `Σₙ T(hₙ) hₙ`, with `hₙ` the
distribution `f ↦ cₙ(f)`, converges unconditionally to `T` in `𝓢'(ℝ, ℂ)`; and for every bounded set
`B ⊆ 𝓢(ℝ, ℂ)`, the partial sums `Σ_{n<M} T(hₙ) cₙ(f)` converge to `T f` uniformly in `f ∈ B`.

Route. The distribution of `hₙ` sends `f` to `∫ f hₙ = cₙ(f)`
(`SchwartzMap.toTemperedDistributionCLM_apply_apply`). By the complex expansion
`f = Σ cₙ(f) complexHermiteSchwartzMap n` in `𝓢(ℝ, ℂ)` (route of 2.2, step (a), from
QuantumHarmonicOscillator 4.0) and the continuity of `T`, `Σ cₙ(f) T(hₙ) = T f` for every `f`;
convergence in `𝓢'(ℝ, ℂ)` is convergence at every `f`
(`PointwiseConvergenceCLM.tendsto_iff_forall_tendsto`,
applied to the net of finite partial sums). For the second statement, 3.1 gives `C`, `k` with
`|T(hₙ)| ≤ C (n + 1)ᵏ`, and a bounded set is bounded by every continuous seminorm
(`WithSeminorms.isVonNBounded_iff_seminorm_bounded` with 2.2), so `‖f‖₍ₖ₊₂₎ ≤ R` on `B`. By 1.2,
`|T f − Σ_{n<M} T(hₙ) cₙ(f)| ≤ Σ_{n ≥ M} C (n + 1)^{−2} R` for `f ∈ B`, which tends to `0`.

**Checks.**

- Let `T(hₙ) = n + 1` (a tempered distribution by 3.1). At `f = hₘ` the remainder
  `T f − Σ_{n<M} T(hₙ) cₙ(f)` is `m + 1` for `M ≤ m` and `0` otherwise, so the convergence is not
  uniform on `{hₘ : m ∈ ℕ}`, which is not bounded (`‖hₘ‖₍₁₎ = m + 1`). The set `{e^{−m} hₘ}` is
  bounded (`‖e^{−m} hₘ‖₍ₖ₎ = e^{−m} (m + 1)ᵏ`), and on it the remainders are at most
  `sup_{m ≥ M} e^{−m} (m + 1)`, which tends to `0`.

*Needs:* 1.2, 2.2, 3.1; QuantumHarmonicOscillator 4.0 `hasSum_hermiteSchwartzMap_expansion`;
Mathlib `SchwartzMap.toTemperedDistributionCLM_apply_apply`,
`PointwiseConvergenceCLM.tendsto_iff_forall_tendsto`,
`WithSeminorms.isVonNBounded_iff_seminorm_bounded`, `TendstoUniformlyOn`.

### 3.3 Regularity in Hilbert form

Prove `exists_Lp_eq_comp_numberOperator`: let `T ∈ 𝓢'(ℝ, ℂ)` satisfy `|T(hₙ)| ≤ C (n + 1)ʲ` for all
`n`, and let `k ≥ j + 1`. Then there is `g ∈ L²(ℝ, ℂ)` with `T f = ∫ ((N + 1)ᵏ f) g` for every
`f ∈ 𝓢(ℝ, ℂ)`. As `N` is symmetric, this says `T = (N + 1)ᵏ g` as distributions.

(Proved here.) Route. Put `bₙ = T(hₙ) (n + 1)^{−k}`; then
`Σ |bₙ|² ≤ C² Σ (n + 1)^{2j−2k} ≤ C² π²/6`, and `g = Σ bₙ hermiteFunctionLp ℂ n` converges in `L²`
(`HilbertBasis.hasSum_repr_symm`
for `TauCeti.hermiteHilbertBasis ℂ`). For a Schwartz `φ`, `∫ φ g = ⟪φ̄, g⟫` with `φ̄` the complex
conjugate, and `⟪φ̄, hₙ⟫ = cₙ(φ)`; continuity of the inner product gives `∫ φ g = Σ bₙ cₙ(φ)`. With
`φ = (N + 1)ᵏ f`, `cₙ(φ) = (n + 1)ᵏ cₙ(f)` (1.1 iterated), so `∫ φ g = Σ T(hₙ) cₙ(f) = T f` by 3.2.

**Checks.**

- `T = δ₀`, `j = 0`, `C = π^{−1/4}` (3.1, Checks), `k = 1`: `g = Σ hₙ(0) (n + 1)^{−1} hₙ`.
- The hypothesis `k ≥ j + 1` cannot be weakened to `k ≥ j`: for `δ₀` and `k = 0`, a `g` with
  `δ₀(f) = ∫ f g` would give `hₙ(0) = cₙ(g)`, a square-summable sequence, but
  `h_{2m}(0)² = C(2m, m) 4^{−m} π^{−1/2} ≥ (4πm)^{−1/2}` for `m ≥ 1`, so `Σ hₙ(0)²` diverges
  (`C(2m, m) 4^{−m} ≥ 1/(2√m)`, exact for `m ≤ 200` and true for all `m ≥ 1`).

*Needs:* 1.1, 3.2; Tau Ceti `TauCeti.hermiteHilbertBasis`, `TauCeti.hermiteFunctionLp`; Mathlib
`HilbertBasis.hasSum_repr_symm`, `MeasureTheory.Lp.toTemperedDistribution_apply`.

### 3.4 The structure theorem

Prove `exists_continuous_iteratedDeriv`: for every `T ∈ 𝓢'(ℝ, ℂ)` there are `m ∈ ℕ` and a continuous
`F : ℝ → ℂ` with `|F(x)| ≤ C (1 + |x|)ᵏ` for some `C`, `k`, such that
`T f = (−1)ᵐ ∫ F(x) f⁽ᵐ⁾(x) dx` for every `f ∈ 𝓢(ℝ, ℂ)`: `T` is the `m`-th distributional
derivative of `F`.

(Proved here.) Route. (a) By 3.1, `|T(hₙ)| ≤ C (n + 1)ʲ`; by 3.3 with `k = j + 1`,
`T f = ∫ ((N + 1)ᵏ f) g` with `g ∈ L²`. By induction on `k`, since
`N + 1 = (x² + 1 − d²/dx²)/2` raises the total degree `a + b` of `xᵃ f⁽ᵇ⁾` by at most two,
`(N + 1)ᵏ f = Σ_{a+b ≤ 2k} q_{a,b} xᵃ f⁽ᵇ⁾` with constants `q_{a,b}`, so
`T f = Σ q_{a,b} ∫ xᵃ g(x) f⁽ᵇ⁾(x) dx`.
(b) Put `Gₐ(x) = ∫₀ˣ tᵃ g(t) dt`. It is continuous (`intervalIntegral.continuous_primitive`) and
`|Gₐ(x)| ≤ ‖g‖₂ |x|^{a+1/2} (2a + 1)^{−1/2} ≤ ‖g‖₂ (1 + |x|)^{a+1}` by Cauchy–Schwarz. For Schwartz
`ψ`, `∫ tᵃ g(t) ψ(t) dt = −∫ Gₐ ψ′`: split at `0`, write `Gₐ(x) = ∫ 1_{0<t<x} tᵃ g(t) dt` for
`x > 0` and `−∫ 1_{x<t<0} tᵃ g(t) dt` for `x < 0`, and exchange the integrals (Fubini); the
inner integrals are `∫_{x>t} ψ′ = −ψ(t)` and `∫_{x<t} ψ′ = ψ(t)`, and the exchange is justified
by `∫_{x>t} |ψ′| ≤ C′ (1 + |t|)^{−a−2}`, which makes `|tᵃ g(t)| (1 + |t|)^{−a−2}` integrable.
So `T f = −Σ q_{a,b} ∫ Gₐ f⁽ᵇ⁺¹⁾`. (c) For continuous `H` with `|H| ≤ C (1 + |x|)ʳ` and
`H₁(x) = ∫₀ˣ H`, `H₁` is continuous, `|H₁(x)| ≤ C (1 + |x|)^{r+1}`, and
`∫ H ψ = −∫ H₁ ψ′` for Schwartz `ψ` (`integral_mul_deriv_eq_deriv_mul_of_integrable`, with
`H₁′ = H`). Applying (c) `2k − b` times to the term with `b` raises every derivative to the order
`m = 2k + 1`, and `F` is `(−1)ᵐ` times the resulting signed sum of iterated primitives of the `Gₐ`.

**Checks.**

- `δ₀ f = ∫ x₊ f″(x) dx` with `x₊ = max(x, 0)`, continuous and at most `1 + |x|`: `m = 2`; exact
  for `f = e^{−x²}` and `f = (x + 1) e^{−x²}`.
- The function `F` is not unique: adding a polynomial of degree `< m` to `F` does not change
  `∫ F f⁽ᵐ⁾`.

*Needs:* 3.1, 3.3; Mathlib `intervalIntegral.continuous_primitive`,
`MeasureTheory.integral_mul_deriv_eq_deriv_mul_of_integrable`,
`MeasureTheory.integral_integral_swap`, `iteratedDeriv`.

### Examples

- `T = δ₀` throughout: coefficients `hₙ(0)` (3.1), the Hermite series `δ₀ = Σ hₙ(0) hₙ` (3.2), the
  `L²` form with `k = 1` (3.3) and `δ₀ = (x₊)″` (3.4).
- An `L²` class `u` is a tempered distribution with `T(hₙ) = cₙ(u)` square summable: 3.3 applies
  with `j = 0`, and with `k = 0` directly (`g = u`).

### Dependencies

Layers 1 and 2; QuantumHarmonicOscillator 4.0; Mathlib's `TemperedDistribution`, `Lp`, interval
integrals and Fubini's theorem.

## Scope and ownership

Owned here: the complex number operator and the oscillator seminorms on `𝓢(ℝ, ℂ)` with their
coefficient formula and comparison with the Schwartz seminorms (Layer 1); the completeness of
Schwartz space, the generation of its topology by the oscillator seminorms and the N-representation
(Layer 2); the characterisation of tempered distributions on the line by polynomially bounded
Hermite coefficients, the convergence of their Hermite series pointwise and uniformly on bounded
sets, regularity in Hilbert form and the structure theorem (Layer 3). No roadmap on main and no
pinned library states these.

Used and not restated:

- Tau Ceti (from the completed roadmap OrthogonalL2Bases): the Hermite functions, their
  orthonormality, Hilbert basis and Parseval identity, the oscillator equation, the real Schwartz
  Hermite functions and the real number operator `TauCeti.hermiteNumberCLM`.
- QuantumHarmonicOscillator 4.0: the polynomial growth of the Schwartz seminorms of `hₙ` and the
  convergence of the Hermite expansion of a real Schwartz function in Schwartz space. 2.2 and 3.2
  pass from these to complex Schwartz functions.
- Mathlib: Schwartz space, its seminorms, uniform structure and `schwartz_withSeminorms`, the
  integration by parts on Schwartz space, and tempered distributions with the pointwise topology.

Related roadmaps. QuantumFoundations §9.2 treats the closed oscillator on `L²(ℝ)` with its domains
`{Σ (2n + 1)² |cₙ|² < ∞}`; 1.2 is the Schwartz-space counterpart for every power. The rapid decay of
Hermite coefficients enters the route of QuantumHarmonicOscillator 4.0 and follows here from 1.2.
PseudodifferentialOperators §3.1 owns the
Schwartz kernel theorem for distributional kernels on manifolds; ComplexKahlerGeometry §5.2 owns the
local structure of distributions on compact sets, of which 3.4 is a global tempered form on `ℝ`.

Not treated here: the Schwartz kernel theorem for `𝓢(ℝ) × 𝓢(ℝ)`, Hermite expansions in several
variables, the strong topology on `𝓢'` as a topology, nuclearity of Schwartz space as an abstract
property (beyond the Check of 2.2), Gelfand–Shilov spaces, Hermite expansions of specific
distributions beyond `δ₀`, the fractional Fourier transform of distributions, and Sobolev spaces
of the oscillator as Hilbert spaces.

Related formal work. The `gaussian-field` library of M. R. Douglas (Apache-2.0) proves, for real
Schwartz functions on the line, the rapid decay of Hermite coefficients, the convergence of the
Hermite expansion in the Schwartz topology and a topological isomorphism of Schwartz space with a
space of rapidly decreasing sequences; on this basis it proves the nuclearity of Schwartz space,
the existence and uniqueness of a continuous real functional with prescribed polynomially bounded
values on the Hermite basis, and a Schwartz kernel theorem for continuous multilinear
functionals. The project `countably-infinite-dimension-strong-meyer-spaces` (MIT) works on
Mathlib's tempered distributions with the Hermite functions in the `2π` normalisation
(Gaussian `e^{−πx²}`): it proves the polynomial growth of the values of a tempered distribution
on the Hermite functions, the convergence of complex Hermite partial sums in `𝓢(ℝ, ℂ)`, the
expansion `T f = Σ T(hₙ) cₙ(f)`, and that every tempered distribution is given by a vector of a
negative weighted-`ℓ²` Hermite scale. The files of these results that were read contain no
`sorry` and no axiom. In content they cover, in their own normalisations and encodings, the
rapid-decay bound of Layer 1, the real-line form of 2.3, the forward implication of 3.1 and,
for real functionals, its converse, the pointwise part of 3.2, and a sequence-space form of 3.3.
physlib has the eigenfunctions of the harmonic oscillator in any dimension as complex Schwartz
functions, with ladder and number operators on them. The definitions here are on Mathlib's and
Tau Ceti's objects in the unit normalisation, and nothing is taken from these developments.

## Exact supplier contracts

### From Mathlib

- `SchwartzMap`, `SchwartzMap.postcompCLM`, `SchwartzMap.smulLeftCLM`,
  `SchwartzMap.smulLeftCLM_apply_apply` (multiplier of temperate growth), `SchwartzMap.derivCLM`,
  `SchwartzMap.derivCLM_apply`, `SchwartzMap.toLpCLM`, `SchwartzMap.coeFn_toLp`
  (`Analysis/Distribution/SchwartzSpace/{Basic,Deriv}.lean`).
- `SchwartzMap.seminorm`, `schwartzSeminormFamily`, `schwartz_withSeminorms`,
  `SchwartzMap.instUniformSpace`, `SchwartzMap.instIsUniformAddGroup`,
  `SchwartzMap.instFirstCountableTopology` (`.../SchwartzSpace/Basic.lean`).
- `SchwartzMap.integral_mul_deriv_eq_neg_deriv_mul` (`.../SchwartzSpace/Deriv.lean`).
- `TemperedDistribution`, `SchwartzMap.toTemperedDistributionCLM`,
  `SchwartzMap.toTemperedDistributionCLM_apply_apply`, `MeasureTheory.Lp.toTemperedDistribution`,
  `MeasureTheory.Lp.toTemperedDistribution_apply`
  (`Analysis/Distribution/TemperedDistribution.lean`);
  `PointwiseConvergenceCLM.tendsto_iff_forall_tendsto`,
  `ContinuousLinearMap.toPointwiseConvergenceCLM`
  (`Topology/Algebra/Module/Spaces/PointwiseConvergenceCLM.lean`).
- `WithSeminorms`, `WithSeminorms.congr`, `WithSeminorms.hasBasis`, `Seminorm.bound_of_continuous`,
  `WithSeminorms.isVonNBounded_iff_seminorm_bounded` (`Analysis/LocallyConvex/WithSeminorms.lean`).
- `UniformSpace.complete_of_cauchySeq_tendsto`, `hasFDerivAt_of_tendstoUniformly`
  (`Analysis/Calculus/UniformLimitsDeriv.lean`), `contDiff_of_differentiable_iteratedFDeriv`,
  `norm_iteratedFDeriv_eq_norm_iteratedDeriv`, `LinearIsometry.norm_iteratedFDeriv_comp_left`.
- `HilbertBasis.hasSum_repr_symm`, `Continuous.ae_eq_iff_eq`, `integral_univ_inv_one_add_sq`,
  `intervalIntegral.continuous_primitive`,
  `MeasureTheory.integral_mul_deriv_eq_deriv_mul_of_integrable`,
  `MeasureTheory.integral_integral_swap`.

### From Tau Ceti

- `TauCeti.hermiteFunction` (`Analysis/SpecialFunctions/Hermite/Function/Basic.lean`),
  `TauCeti.hermiteSchwartzMap` (`.../Function/Schwartz/Basic.lean`),
  `TauCeti.deriv_deriv_hermiteFunction` (`.../Function/Oscillator.lean`), `TauCeti.hermiteNumberCLM`
  (`.../Function/Operator.lean`, named in the Conventions only).
- `TauCeti.hermiteFunctionLp` (`.../Function/Lp.lean`), `TauCeti.inner_hermiteFunctionLp`
  (`.../Function/Orthonormal.lean`), `TauCeti.hermiteHilbertBasis`
  (`.../Function/HilbertBasis.lean`),
  `TauCeti.summable_norm_sq_inner_hermiteFunctionLp`,
  `TauCeti.tsum_norm_sq_inner_hermiteFunctionLp` (`.../Function/Parseval.lean`).

### From TauCetiRoadmap.QuantumHarmonicOscillator

- 4.0 `exists_seminorm_hermiteSchwartzMap_le`: for all `k`, `m` there are `C ≥ 0` and `N` with
  `p_{k,m}(hₙ) ≤ C (1 + n)ᴺ` for every `n` (real Schwartz space); used in 2.2.
- 4.0 `hasSum_hermiteSchwartzMap_expansion`: for every `f ∈ 𝓢(ℝ, ℝ)`,
  `Σₙ (∫ hₙ f) hₙ = f` unconditionally in `𝓢(ℝ, ℝ)`; used in 2.2 and 3.2.

## References

- B. Simon, *Distributions and their Hermite expansions*, J. Math. Phys. 12 (1971), 140–148: the
  N-representation of `𝓢(ℝⁿ)` and `𝓢′(ℝⁿ)`, as stated in Chihara–Furuya–Koshikawa below.
- H. Chihara, T. Furuya, T. Koshikawa, *Hermite expansions of some tempered distributions*,
  arXiv:1702.07067v2 (2017), Theorem 1, pp. 1–2: Simon's four statements (coefficients of Schwartz
  functions are rapidly decreasing in weighted `ℓ²`, such sequences give convergent Hermite series
  in
  `𝓢`, coefficients of tempered distributions are polynomially bounded, and such sequences define
  tempered distributions); the expansion `T = Σ ⟨T, hₐ⟩ hₐ` in `𝓢′`, p. 1. 2.3 and 3.1 are the
  one-dimensional case in sup-weighted form.
- M. Reed, B. Simon, *Methods of Modern Mathematical Physics I: Functional Analysis*, revised ed.,
  Academic Press, 1980, §V.3, p. 143 (the N-representation of `𝓢` and `𝓢′`).
