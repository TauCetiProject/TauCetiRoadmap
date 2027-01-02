# Roadmap: prime orbit theorem for suspension flows

**Summary.** Let `A` be a relation on a finite alphabet, with one-sided subshift of finite type
`Σ_A` and shift `σ`, and let `r` be a roof function read at the first two symbols,
`r(x) = r(x₀, x₁)`, positive on admissible pairs. The suspension semiflow under `r` moves a
point `(x, y)` with `0 ≤ y < r(x₀, x₁)` upwards at unit speed and returns it to the base through
`σ`. Its closed orbits are the periodic orbits `τ` of `σ`, and the least period of the closed
orbit over `τ` is the length `ℓ(τ) = rⁿ(x)`, the Birkhoff sum of `r` over one period. Everything
is finite linear algebra in the weighted matrix `M(s)`, with entries `e^{−s r(i, j)}` on
admissible pairs, and its determinant `D(s) = det(1 − M(s))`.

The headlines, for irreducible `A` on a nonempty alphabet:

- for `Re s > h`, where `h` is the unique real number at which `M(h)` has spectral radius `1`,
  the zeta function `ζ(s) = exp Σ_{n ≥ 1} (1/n) Σ_{σⁿx = x} e^{−s rⁿ(x)}` equals `1/D(s)` and
  the Euler product `Π_τ (1 − e^{−s ℓ(τ)})⁻¹`;
- `D` has a simple zero at `h`, and a zero at `h + it` exactly when `t` times every periodic sum
  of `r` lies in `2πℤ`;
- the prime orbit theorem: if the periodic sums of `r` lie in no lattice `aℤ`, the number `π(T)`
  of prime orbits with `ℓ(τ) ≤ T` satisfies `π(T) ~ e^{hT}/(hT)`;
- if they generate the lattice `aℤ` and some symbol has two successors, the number of prime
  orbits of length `am` is asymptotic to `e^{ham}/m`, and `π(T)` to
  `(e^{ha}/(e^{ha} − 1)) e^{haM}/M` with `M = ⌊T/a⌋`.

The base and its transition matrices come from Tau Ceti's symbolic dynamics, the spectral facts
from Tau Ceti's Perron–Frobenius theory, and the passage from the pole of `−ζ′/ζ` to the count
from Delange's Tauberian theorem of ArithmeticDirichletSeriesPartII. The graph-theoretic zeta
functions of IharaZetaFunction and ExpanderGraphs are the neighbours in combinatorics.

## Conventions

- The alphabet `α` is a finite type; `A : α → α → Bool`; a pair `(i, j)` is admissible when
  `A i j` holds. `Σ_A = TauCeti.sftOneSided A`, the sequences `x : ℕ → α` with `A (x k) (x (k+1))`
  for every `k`, and `σ = SymbolicDynamics.FullShift.shift 1`, so `(σx)_k = x_{k+1}`.
  `A` is irreducible when its `0`-`1` matrix `TauCeti.sftTransitionMatrix ℝ A` satisfies
  `Matrix.IsIrreducible` (every symbol reaches every symbol by a path of positive length).
- "Some symbol has two successors" means: there are `i` and `j ≠ k` with `A i j` and `A i k`.
- The roof is `r : α → α → ℝ`; the standing hypothesis "`r > 0`" means `r i j > 0` for every
  admissible pair. Values of `r` at other pairs never matter. `r₀` and `R` are the least and
  largest values of `r` on admissible pairs, when there is one.
- `rⁿ(x) = Σ_{k < n} r(x_k, x_{k+1})` (`roofSum`, Mathlib's `birkhoffSum`), with `r⁰ = 0`.
- `Fix_n = {x ∈ Σ_A : σⁿx = x}`; for `n = 0` it is all of `Σ_A`. Periodic sums are the numbers
  `rⁿ(x)` with `x ∈ Fix_n`. A prime orbit `τ` is the periodic orbit of a periodic point of `Σ_A`,
  a cycle in Mathlib's sense (`Function.periodicOrbit`); `|τ|` is its number of points, the least
  period. `ℓ(τ)` is `orbitLength r τ`.
- `M(s)` is `weightedMatrix A r s`, `D(s) = flowDet A r s = det(1 − M(s))` for `s ∈ ℂ`. For real
  `σ`, `M(σ)` has real nonnegative entries. `ρ(·)` is Mathlib's `spectralRadius ℂ`, in `ℝ≥0∞`.
  `h = roofEntropy A r`.
- `ζ(s)`, `π(T)`, `ψ(T)` are `flowZeta A r s`, `primeOrbitCount A r T`, `orbitChebyshev A r T`.
- Junk values: `periodicWeightSum A r 0 s` is a sum over the infinite set `Σ_A` when `Σ_A` is
  infinite and is then `0`; `ζ(s) = 1` wherever its defining series is not summable; `π(T) = 0`
  if infinitely many orbits had length at most `T` (this does not happen when `r > 0`); `h = 0`
  when the set `{σ : ρ(M(σ)) ≤ 1}` is all of `ℝ` (for instance when `A` admits no closed path);
  `suspensionSemiflow r t (x, y)` is meaningful only for `t ≥ 0`, `x ∈ Σ_A` and
  `0 ≤ y < r(x₀, x₁)`.
- Lattices: the periodic sums lie in `aℤ` (`PeriodicSumsIn A r a`) when every periodic sum is
  `a·k` for an integer `k`. The roof is non-lattice (`IsNonLattice A r`) when this fails for every
  `a > 0`, and lattice with span `a` (`IsLatticeSpan A r a`) when `a > 0`, the sums lie in `aℤ`,
  and `b ≤ a` for every `b > 0` with the sums in `bℤ`.
- Laplace transforms are ordinary one-sided transforms with convergence included: Tau Ceti's
  predicate `TauCeti.HasLaplace`, with the default measure, Lebesgue measure on `(0, ∞)`.
- Indices: `n, m ≥ 1` in the counts; `k ≥ 1` for multiples of a period; `t, T` real.

## Layer 0: Suspensions over a subshift of finite type

This layer fixes the objects. Every later statement is about these definitions.

### 0.1 Roof sums and the suspension semiflow

`roofSum r n x` is `rⁿ(x)`. `suspensionSemiflow r t (x, y)` is `(σⁿx, y + t − rⁿ(x))` with
`n = sInf {n : ℕ | y + t < r^{n+1}(x)}`: the point climbs to height `y + t`, losing `r` at each
return to the base. (Proved here: definitions.)

- Cocycle: `r^{a+b}(x) = r^a(x) + r^b(σ^a x)`.
- For `x ∈ Σ_A` and `r > 0`, `n ↦ rⁿ(x)` is strictly increasing from `0`.

*Needs:* Mathlib `birkhoffSum`, `birkhoffSum_add`; Tau Ceti `TauCeti.sftOneSided`.

**Checks.**

- Golden mean relation on `{0, 1}` (`A 1 1` false, the other three pairs admissible), `r ≡ 1`,
  `x = 000…`, `y = 1/2`: `suspensionSemiflow r t (x, 1/2) = (x, 1/2 + t − ⌊1/2 + t⌋)` for `t ≥ 0`.
- Same data with `y = 1 = r(x₀, x₁)` and `t = 1`: the set `{n : 2 < n + 1}` has least element
  `2`, and the result is `(x, 0)`, not `(x, 1)`: heights must stay below the roof.

### 0.2 Orbits, counting functions and the zeta function

- `primeOrbits A`: the cycles `periodicOrbit σ x` of periodic points `x ∈ Σ_A`.
- `orbitLength r τ = Σ_{y ∈ τ} r(y₀, y₁)`; for `τ` the orbit of `x` with least period `p` this
  is `r^p(x)`.
- `primeOrbitCount A r T = #{τ ∈ primeOrbits A : ℓ(τ) ≤ T}` (`Set.ncard`).
- `periodicWeightSum A r n s = Σ_{x ∈ Fix_n} e^{−s rⁿ(x)}` (`finsum`).
- `flowZeta A r s = exp(Σ_{n ≥ 1} periodicWeightSum A r n s / n)` (`tsum`).
- `orbitChebyshev A r T = Σ_{n ≥ 1} (1/n) Σ_{x ∈ Fix_n, rⁿ(x) ≤ T} rⁿ(x)`.

(Proved here: definitions.) When `r > 0`, regrouping the points of `Fix_n` by orbits gives
`ψ(T) = Σ_{ℓ(τ) ≤ T} ℓ(τ)·⌊T/ℓ(τ)⌋`; this is shown in the route of §4.3, where it is used.

*Needs:* §0.1; Mathlib `Function.periodicOrbit`, `Cycle.toMultiset`, `finsum`, `tsum`.

**Checks.**

- Golden mean, `r ≡ 1`: the numbers of prime orbits of lengths `1, …, 8` are
  `1, 1, 1, 1, 2, 2, 4, 5` (by enumeration of periodic words), so `π(4) = 4`.
- One symbol with `A` true and `r = L > 0`: one prime orbit, of length `L`; `ψ(T) = L⌊T/L⌋` for
  `T ≥ 0`; `ζ(s) = (1 − e^{−sL})⁻¹` for `Re s > 0`.
- `periodicWeightSum A r 0 s = 0` for the golden mean, since `Fix_0 = Σ_A` is infinite.

### 0.3 The weighted matrix, its determinant and the entropy

- `weightedMatrix A r s`: entry `e^{−s r i j}` if `A i j`, else `0`.
- `flowDet A r s = det(1 − M(s))`, an entire function of `s`.
- `roofEntropy A r = sInf {σ : ℝ | ρ(M(σ)) ≤ 1}`.

(Proved here: definitions.) For irreducible `A`, PP, Prop. 6.1, identifies `h` with the
topological entropy of the flow; that identification is neither stated nor used here.

*Needs:* Mathlib `spectralRadius`, `Matrix.det`.

**Checks.**

- Full shift on `{0, 1}` with `r(i, j) = c_i`: `M(s)` has rows `(e^{−sc₀}, e^{−sc₀})` and
  `(e^{−sc₁}, e^{−sc₁})`, so `D(s) = 1 − e^{−sc₀} − e^{−sc₁}`. For `c = (1, 1)`, `h = log 2`; for
  `c = (1, 2)`, `D(s) = 1 − z − z²` with `z = e^{−s}` and `h = log φ`, `φ = (1 + √5)/2`; for
  `c = (1, √2)`, `h` solves `e^{−h} + e^{−√2 h} = 1`, `h ≈ 0.58019`.
- Two-symbol cycle (`A 0 1`, `A 1 0` only), `r ≡ 1`: `D(s) = 1 − e^{−2s}`, `ρ(M(σ)) = e^{−σ}`,
  `h = 0`.
- One symbol, `A` false: `M ≡ 0`, the set is all of `ℝ`, and `h = 0` is a junk value.

### 0.4 Lattice and non-lattice roofs

`PeriodicSumsIn A r a`, `IsNonLattice A r` and `IsLatticeSpan A r a` are as in the Conventions.
(Proved here: definitions.) PP, Prop. 5.2 and Prop. 6.2, show that for irreducible `A` and a
locally constant roof the suspension flow is weak-mixing exactly when the roof is non-lattice.

*Needs:* §0.1.

**Checks.**

- Full shift, `r(i, j) = c_i`, `c = (1, 2)`: the fixed points give sums `1` and `2`, so the span
  is `1`. With `c = (1, √2)` the sums `1` and `√2` lie in no common `aℤ`: non-lattice.
- Two-symbol cycle, `r ≡ 1`: the periodic sums are `2k`; the span is `2`.

### Examples

- The full shift with `r(i, j) = c_i` is the suspension of Pollicott's example (Po, Example 1.6);
  its zeta function is `(1 − e^{−sc₀} − e^{−sc₁})⁻¹` (Po, Remark 1.9).

### Dependencies

§§0.1–0.4 use Mathlib and Tau Ceti only.

## Layer 1: Closed orbits and the trace formula

### 1.1 Periods of the suspension semiflow

**`suspensionSemiflow_eq_self_iff`.** Let `r > 0`, `x ∈ Σ_A`, `0 ≤ y < r(x₀, x₁)` and `T > 0`.
Then the semiflow returns `(x, y)` to itself at time `T` if and only if `x` is periodic and
`T = k·r^p(x)` for some integer `k ≥ 1`, where `p` is the least period of `x`. So the closed
orbits of the semiflow lie over the periodic orbits of `σ`, and the least period of the closed
orbit over `τ` is `ℓ(τ)` (PP, p. 99, for the suspension of a two-sided shift; Po, Example 1.6).
No finiteness of the alphabet is needed.

*Needs:* §0.1; Mathlib `birkhoffSum_add`, `Function.IsPeriodicPt.minimalPeriod_dvd`.

**Checks.**

- Golden mean, `r ≡ 1`, `x = 0101…`, `y = 0`: the least period of `x` is `2`, and the return
  times are `2, 4, 6, …`; time `1` gives `(10101…, 0)`.
- `y < 0` cannot be allowed: for `x = 000…`, `r ≡ 1`, `y = −1`, `T = 1` the semiflow gives
  `(x, 0) ≠ (x, −1)` although `T = 1·r¹(x)`. Heights `y ≥ r(x₀, x₁)` fail the same way (§0.1).

*Route* (proved here). Let `S = {n : y + T < r^{n+1}(x)}`. (⇒) If `S` is empty the semiflow
gives `(x, y + T) ≠ (x, y)`. Otherwise `n = min S`, and equality says `σⁿx = x` and
`T = rⁿ(x)`; `T > 0` and `r⁰ = 0` force `n ≥ 1`. So `x` is periodic, `p` divides `n`, `n = kp`,
and `r^{kp}(x) = k·r^p(x)` by the cocycle identity and `σ^p x = x`. (⇐) Put `n = kp`, so
`T = rⁿ(x)` and `σⁿx = x`. For `m < n`, `y + T ≥ rⁿ(x) ≥ r^{m+1}(x)`, so `m ∉ S`; and
`y + T < rⁿ(x) + r(x_n, x_{n+1}) = r^{n+1}(x)` because `(x_n, x_{n+1}) = (x₀, x₁)` and
`y < r(x₀, x₁)`. So `n = min S` and the semiflow gives `(σⁿx, y) = (x, y)`.

### 1.2 The weighted trace formula

**`periodicWeightSum_eq_trace`.** For every `n ≥ 1` and `s ∈ ℂ`,
`Σ_{x ∈ Fix_n} e^{−s rⁿ(x)} = tr(M(s)ⁿ)` (PP, pp. 74–75, in the proof of Prop. 5.1). No
hypothesis on `A` or `r` is needed.

*Needs:* §0.2, §0.3; Tau Ceti `SymbolicDynamics.FullShift.wordEquivPeriodicPair`; Mathlib
`Matrix.trace`, `Matrix.mul_apply`.

**Checks.**

- Golden mean, `s = 0`: `|Fix_n| = tr(Aⁿ) = 1, 3, 4, 7, 11, 18, 29` for `n = 1, …, 7` (both
  sides recomputed by enumeration).
- `n = 0` is excluded: for the golden mean the left side is `0` (junk value of an infinite sum)
  and `tr(M(s)⁰) = 2`.
- For the golden mean with four independent symbolic weights `r(i, j)` and `n = 5`, the two
  sides agree as exponential polynomials (sympy).

*Route* (proved here). By `SymbolicDynamics.FullShift.wordEquivPeriodicPair`, `x ↦ (x₀, …, x_{n−1})`
is a bijection from the points of period `n` of `σ` on `ℕ → α` to words of length `n`; the
periodic sequence lies in `Σ_A` exactly when the word is cyclically admissible,
`A(w_k, w_{k+1 mod n})` for all `k`. So `Fix_n` is finite and
`e^{−s rⁿ(x)} = Π_k M(s)_{w_k, w_{k+1 mod n}}`. Expanding the matrix product,
`tr(M(s)ⁿ) = Σ_{w} Π_k M(s)_{w_k, w_{k+1 mod n}}` over all words of length `n`, and the product
vanishes on words that are not cyclically admissible.

### Dependencies

§1.1 uses §0.1; §1.2 uses §§0.2–0.3.

## Layer 2: Entropy and the zeta function

### 2.1 The entropy is nonnegative and bounds the spectral radius

**`roofEntropy_nonneg_and_spectralRadius_lt_one`.** For every relation `A` and `r > 0`:
`h ≥ 0`, and `ρ(M(σ)) < 1` for every real `σ > h`. (Proved here.)

*Needs:* §0.3; Tau Ceti `Matrix.spectralRadius_le_spectralRadius_of_nonneg_of_le`,
`Matrix.ofReal_le_spectralRadius_of_smul_le_mulVec`; Mathlib `spectrum.smul_eq_smul`.

**Checks.**

- `r > 0` cannot be dropped: one symbol, `A` true, `r = −1`. Then `ρ(M(σ)) = e^{σ}`, the set is
  `(−∞, 0]`, unbounded below, so `h = 0`, but `ρ(M(1)) = e > 1`.
- Two-symbol cycle, `r ≡ 1`: `h = 0` and `ρ(M(σ)) = e^{−σ} < 1` exactly for `σ > 0`.

*Route* (proved here). Write `p(σ) = ρ(M(σ))`, a real number. If there is no admissible pair,
`M ≡ 0`, `p ≡ 0`, the set is `ℝ` and `h = 0`. Otherwise, for `σ ≤ σ′`,
`0 ≤ M(σ′) ≤ e^{−(σ′−σ) r₀} M(σ)` entrywise, so by monotonicity of the spectral radius of
nonnegative matrices and `ρ(cB) = cρ(B)` for `c ≥ 0`, `p(σ′) ≤ e^{−(σ′−σ) r₀} p(σ)`. Hence the
set `S = {σ : p(σ) ≤ 1}` is nonempty and upward closed, and for every `σ > h` there is `σ′ < σ`
in `S` (also when `S` is unbounded below and `h = 0`), so `p(σ) ≤ e^{−(σ−σ′) r₀} < 1`.
For `h ≥ 0`: if `A` admits no closed path, `M(σ)` is nilpotent, `p ≡ 0`, `S = ℝ` and `h = 0`.
Otherwise take a simple cycle `C` and its `0`-`1` matrix `B′ ≤ M(0)`; `B′ 1_C = 1_C`, so
`1 ≤ ρ(B′) ≤ p(0)` (Collatz–Wielandt bound and monotonicity). Then `0 ∉ (h, ∞)` by the first
part, so `h ≥ 0`.

### 2.2 The entropy of an irreducible relation

**`roofEntropy_spec`.** Let `A` be irreducible on a nonempty alphabet and `r > 0`. Then
`ρ(M(h)) = 1`; for real `σ`, `ρ(M(σ)) < 1` exactly when `σ > h` and `ρ(M(σ)) > 1` exactly when
`σ < h`, so `h` is the only real `σ` with `ρ(M(σ)) = 1`; and `h > 0` exactly when some
symbol has two successors (PP, Prop. 6.1, in the language of pressure: `h` is the unique zero of
`c ↦ P(−cr)`).

*Needs:* §0.3, §2.1; Tau Ceti `Matrix.IsIrreducible.exists_mulVec_eq_smul`,
`Matrix.spectralRadius_eq_of_mulVec_eq_smul`,
`Matrix.spectralRadius_le_spectralRadius_of_nonneg_of_le`,
`Matrix.spectralRadius_lt_spectralRadius_of_le_of_ne`.

**Checks.**

- Full shift with `r ≡ 1`: `h = log 2`, and `0 → 0`, `0 → 1` are two successors.
- Two-symbol cycle: every symbol has one successor and `h = 0`.
- Irreducibility cannot be dropped: one symbol with `A` false and `r ≡ 1` has `h = 0` (§0.3) and
  `ρ(M(0)) = 0 ≠ 1`.

*Route* (proved here). For real `σ`, `M(σ)` is a real nonnegative matrix with the positive pattern
of `A`, hence irreducible, with Perron root `p(σ) > 0` and `ρ(M(σ)) = p(σ)`. For `δ ≥ 0`,
`e^{−δR} M(σ) ≤ M(σ + δ) ≤ e^{−δ r₀} M(σ)` entrywise, so
`e^{−δR} p(σ) ≤ p(σ + δ) ≤ e^{−δ r₀} p(σ)`: `log p` is continuous, strictly decreasing, and tends
to `−∞` at `+∞` and to `+∞` at `−∞`. It has a unique zero `h*`; `S = [h*, ∞)` and `h = h*`. So
`p(h) = 1`, `p(σ) < 1` exactly for `σ > h`, and `p(σ) > 1` exactly for `σ < h`. If some `i`
has two successors, the matrix `B′` of a simple cycle (§2.1) satisfies `B′ ≤ M(0)`, `B′ ≠ M(0)`
(it has at most one successor per symbol), and by the strict comparison for the irreducible
`M(0)`, `p(0) > ρ(B′) ≥ 1 = p(h)`, so `h > 0`. If every symbol has exactly one successor, `M(0)`
has row sums `1`, the positive vector `1` is an eigenvector for `1`, `p(0) = 1` and `h = 0`.

### 2.3 The zeta function is the reciprocal of a determinant

**`flowZeta_eq_inv_flowDet`.** For every relation `A`, `r > 0` and `Re s > h`: the series
`Σ_{n ≥ 1} (1/n) Σ_{x ∈ Fix_n} e^{−s rⁿ(x)}` converges, `D(s) ≠ 0`, and `ζ(s) = 1/D(s)` (PP,
pp. 75–76, for real weights; Po, Remark 1.9, for `r(i, j) = c_i`). So `ζ` continues
meromorphically to `ℂ` as `1/D`.

*Needs:* §1.2, §2.1; Tau Ceti `Matrix.spectralRadius_le_spectralRadius_of_norm_le`,
`Matrix.hasDerivAt_det_of_entries`; Mathlib
`spectrum.pow_nnNorm_pow_one_div_tendsto_nhds_spectralRadius`.

**Checks.**

- Full shift, `r(i, j) = c_i`, `c = (1, 2)`: for `Re s > log φ`, `ζ(s) = 1/(1 − e^{−s} − e^{−2s})`.
- One symbol, `A` true, `r = L`: the series is `Σ e^{−snL}/n = −log(1 − e^{−sL})` for `Re s > 0`.

*Route* (proved here). Let `N = M(s)`. Since `|N_ij| = M(Re s)_ij`, comparison gives
`ρ(N) ≤ ρ(M(Re s)) < 1` (§2.1). Fix a matrix operator norm and `q′ ∈ (ρ(N), 1)`; Gelfand's formula
gives `‖Nᵏ‖ ≤ C q′ᵏ`, so `|tr Nᵏ| ≤ |α| C q′ᵏ`. On the disc `U = {|w| < 1/q′}`, which contains
`0` and `1`, put `f(w) = Σ_{k ≥ 1} tr(Nᵏ) wᵏ/k` and `g(w) = det(1 − wN)`. For `w ∈ U` the series
`Σ wʲNʲ` converges and inverts `1 − wN`, so `f′(w) = tr(N(1 − wN)⁻¹)`, while Jacobi's formula
gives `g′(w) = −g(w) tr((1 − wN)⁻¹N)`. Hence `(g e^f)′ = 0` on `U`, and `g(0)e^{f(0)} = 1`. At
`w = 1`, `det(1 − N)·exp(Σ tr(Nᵏ)/k) = 1`, and `tr(Nᵏ) = periodicWeightSum A r k s` by §1.2.

### 2.4 The abscissa of convergence

**`summable_periodicSums_iff`.** Let `A` be irreducible on a nonempty alphabet and `r > 0`. For
real `σ`, the series `Σ_{n ≥ 1} (1/n) Σ_{x ∈ Fix_n} e^{−σ rⁿ(x)}` converges if and only if
`σ > h` (PP, Prop. 5.1: the radius of convergence is `e^{−P(f)}`).

*Needs:* §1.2, §2.2, §2.3.

**Checks.**

- One symbol, `A` true, `r = L`: the terms are `e^{−σnL}/n`, summable exactly for `σ > 0 = h`.
- Irreducibility cannot be dropped: two symbols with only `A 0 1`. No point is periodic, all
  terms vanish and the series converges for every `σ`, while `h = 0` (§0.3).

*Route* (proved here). By §1.2 the `n`-th term is `tr(M(σ)ⁿ)/n ≥ 0`. For `σ > h` it is at most
`|α| C q′ⁿ/n` with `q′ < 1`, as in §2.3. For `σ ≤ h`, suppose the series converges with sum `K`.
For real `s > h`, `rⁿ(x) ≥ 0` on `Fix_n` gives term-by-term domination by the series at `σ`, so
by §2.3 `D(s) = exp(−Σ_n …) ≥ e^{−K}` for all `s > h`. But `D(h) = 0`: by §2.2 the Perron root of
`M(h)` is `1`, an eigenvalue. `D` is continuous, so `D(s) → 0` as `s ↓ h`, a contradiction.

### 2.5 The Euler product

**`hasProd_flowZeta`.** For every relation `A`, `r > 0` and `Re s > h`,
`ζ(s) = Π_τ (1 − e^{−s ℓ(τ)})⁻¹`, the product over `primeOrbits A` converging unconditionally
(Mathlib's `HasProd`) (PP, pp. 99–100; Po, Lemma 1.8).

*Needs:* §0.2, §2.1, §2.3; Tau Ceti `Function.finsum_fixedPoints_iterate_eq_finsum_ite`,
`TauCeti.mapsTo_shift_sftOneSided`; Mathlib `Complex.hasSum_taylorSeries_neg_log`, `HasSum.cexp`,
`HasSum.sigma`, `Complex.exp_log`.

**Checks.**

- One symbol, `A` true, `r = L`: one prime orbit, and the product is `(1 − e^{−sL})⁻¹ = ζ(s)`.
- With no periodic point both sides are `1`: the empty product, and `exp 0`.

*Route* (proved here). Restrict `σ` to `Σ_A`. Fix a point `x_τ` on each prime orbit, of least
period `d_τ`; then `ℓ(τ) = r^{d_τ}(x_τ) ≥ r₀ > 0`, and since `Re s > h ≥ 0` (§2.1),
`|e^{−s ℓ(τ)}| < 1`. Points of one orbit have equal sums `r^{k d_τ}(·) = kℓ(τ)`, so sorting
`Fix_n` by orbits (`Function.finsum_fixedPoints_iterate_eq_finsum_ite`) gives
`Σ_{Fix_n} e^{−s rⁿ} = Σ_{d_τ | n} d_τ e^{−s(n/d_τ)ℓ(τ)}`. Dividing by `n`, the `n`-th term of the
series of §2.3 is the sum of `e^{−skℓ(τ)}/k` over the pairs `(τ, k)` with `k d_τ = n`. This
family is absolutely summable (its absolute values regroup into the series of §2.3 at the real
point `Re s`, which converges with nonnegative terms), so its sum is `log ζ(s)` in either order.
Summing over `k` first, `Σ_k wᵏ/k = −log(1 − w)` for `|w| < 1`. So `τ ↦ −log(1 − e^{−sℓ(τ)})`
has sum `log ζ(s)`, and `HasSum.cexp` turns this into the product of
`exp(−log(1 − w_τ)) = (1 − w_τ)⁻¹` with value `ζ(s)`.

### Dependencies

§2.1 uses §0.3; §2.2 uses §0.3 and §2.1; §2.3 uses §1.2 and §2.1; §2.4 uses §1.2, §2.2 and §2.3;
§2.5 uses §0.2, §2.1 and §2.3.

## Layer 3: The determinant on the line Re s = h

### 3.1 The simple zero at the entropy

**`flowDet_roofEntropy`.** Let `A` be irreducible on a nonempty alphabet and `r > 0`. Then
`D(h) = 0` and `D′(h) ≠ 0`; equivalently `ζ` has a simple pole at `h` (PP, Thm 6.3 and its proof,
p. 96, for Hölder roofs; the proof for locally constant roofs is given here).

*Needs:* §0.3, §2.2; Tau Ceti `Matrix.hasDerivAt_det_of_entries_adjugate`,
`Matrix.IsIrreducible.exists_vecMul_eq_smul`,
`Matrix.IsIrreducible.rootMultiplicity_charpoly_eq_one`; Mathlib `Matrix.mul_adjugate`,
`Matrix.adjugate_mul`, `Polynomial.derivative_rootMultiplicity_of_root`.

**Checks.**

- Full shift, `c = (1, 2)`: `D(s) = 1 − e^{−s} − e^{−2s}`, `h = log φ`,
  `D′(h) = 1/φ + 2/φ² = 3 − φ ≈ 1.382`.
- Irreducibility cannot be dropped: two symbols with `A 0 0`, `A 1 1` only and `r ≡ 1` give
  `D(s) = (1 − e^{−s})²`, `h = 0` and `D′(0) = 0`.

*Route* (proved here). `D(h) = 0` because `1 = ρ(M(h))` is the Perron root (§2.2). Jacobi's
formula with adjugate, for `s ↦ 1 − M(s)`, gives `D′(h) = tr(adj(B)·E)` with `B = 1 − M(h)` and
`E_ij = r_ij e^{−h r_ij}` on admissible pairs, `0` elsewhere: `E ≥ 0`, `E ≠ 0`. Let `v, u > 0`
be right and left Perron vectors of `M(h)` for `1`. As `1` is a simple root of the characteristic
polynomial `χ` of `M(h)`, the kernel of `B` is spanned by `v` and its left kernel by `u`; from
`B adj(B) = adj(B) B = det(B)·1 = 0`, `adj(B) = c·v uᵀ`. Jacobi's formula for `x ↦ det(x·1 + B)`
at `0` gives `tr adj(B) = χ′(1) ≠ 0` (a simple root), so `c ≠ 0`, and
`D′(h) = c·uᵀEv` with `uᵀEv > 0`.

### 3.2 Zeros on the line

**`flowDet_eq_zero_iff`.** Let `A` be irreducible on a nonempty alphabet and `r > 0`. For every
real `t`, `D(h + it) = 0` if and only if `t·rⁿ(x) ∈ 2πℤ` for every `n` and every `x ∈ Fix_n`
(PP, Prop. 5.2, Prop. 6.2 and the proof of Thm 6.4, through Ruelle operators; the matrix proof is
given here). In particular, for a non-lattice roof `D(h + it) ≠ 0` for `t ≠ 0`, and for a lattice
roof with span `a` the zeros on the line are the points `h + 2πik/a`, `k ∈ ℤ`.

*Needs:* §2.2; Tau Ceti `Matrix.IsIrreducible.mulVec_eq_smul_of_smul_le_mulVec`,
`Matrix.IsIrreducible.pos_of_mulVec_eq_smul`.

**Checks.**

- Two-symbol cycle, `r ≡ 1`: `D(it) = 1 − e^{−2it}` vanishes exactly for `t ∈ πℤ`; the periodic
  sums are `2k`, and `2kt ∈ 2πℤ` for all `k` exactly when `t ∈ πℤ`.
- Full shift, `c = (1, 2)`: `1 − z − z²` has the roots `1/φ` and `−φ`, and only `1/φ` lies on
  `|z| = e^{−h} = 1/φ`, so the zeros on the line are `h + 2πik`, matching span `1`. With
  `c = (1, √2)` the only zero on the line is `h`.
- Irreducibility cannot be dropped: two symbols with `A 0 0`, `A 1 1` only, `r(0, 0) = 1`,
  `r(1, 1) = √2`: `D(s) = (1 − e^{−s})(1 − e^{−√2 s})`, `h = 0`, `D(2πi) = 0`, but `2π·√2 ∉ 2πℤ`.

*Route* (proved here). Let `C = M(h + it)`; `|C_ij| = M(h)_ij` and
`C_ij = M(h)_ij e^{−it r_ij}`. (⇒) Take `Cz = z`, `z ≠ 0`, and `w = |z|`. Then
`w ≤ M(h) w` entrywise; as `M(h)` is irreducible with Perron root `1`, subinvariance gives
`M(h) w = w` and then `w > 0`. So `|Σ_j C_ij z_j| = Σ_j |C_ij z_j|` for each `i`: equality in the
triangle inequality forces `C_ij z_j = |C_ij z_j| z_i/|z_i|`, i.e. `e^{−it r_ij} u_j = u_i` on
admissible pairs, `u = z/|z|`. Around a periodic point `x ∈ Fix_n` the product of
`e^{−it r(x_k, x_{k+1})}` telescopes to `u_{x₀}/u_{x_n} = 1`, so `t rⁿ(x) ∈ 2πℤ`. (⇐) Fix `i₀`
and for each `j` a path `P_j` from `i₀` to `j`; put `φ_j = e^{−it r(P_j)}`. Two paths to `j`
closed by one path back to `i₀` give two closed paths, i.e. points of some `Fix_n` with the walk
sums as `rⁿ`, so the two values of `φ_j` agree; along an admissible pair `φ_k = φ_j e^{−it r_jk}`.
With `v > 0` the Perron vector of `M(h)`, `z_j = v_j/φ_j` satisfies `Cz = z`, so `D(h + it) = 0`.
The two consequences: if `t ≠ 0` and all `t rⁿ(x) ∈ 2πℤ`, the sums lie in `(2π/|t|)ℤ`; for span
`a`, the sums generate `aℤ` (they lie in `aℤ`, generate some `agℤ`, and maximality of `a` forces
`g = 1`), so the condition is `ta ∈ 2πℤ`.

### Dependencies

§3.1 uses §0.3 and §2.2; §3.2 uses §2.2.

## Layer 4: The prime orbit theorem

### 4.1 The Laplace transform of the orbit Chebyshev function

**`hasLaplace_orbitChebyshev`.** For every relation `A`, `r > 0` and `Re s > h`,
`TauCeti.HasLaplace (fun t ↦ (ψ(t) : ℂ)) s (D′(s)/(s·D(s)))`: the ordinary Laplace integral
`∫₀^∞ e^{−st} ψ(t) dt` converges absolutely and equals `D′(s)/(s D(s))`. (Proved here; PP, p. 106,
write `−ζ′/ζ` as a Laplace–Stieltjes transform instead.)

*Needs:* §0.2, §1.2, §2.1, §2.3; Tau Ceti `TauCeti.HasLaplace`; Mathlib
`MeasureTheory.integral_tsum`, `integral_exp_mul_complex_Ioi`,
`Complex.hasSum_deriv_of_summable_norm`.

**Checks.**

- One symbol, `A` true, `r = L > 0`: `ψ(t) = L⌊t/L⌋` for `t ≥ 0`, with transform
  `Σ_{k ≥ 1} L e^{−skL}/s = L e^{−sL}/(s(1 − e^{−sL}))`, and `D = 1 − e^{−sL}` gives the same
  `D′/(sD)` (sympy).
- With no admissible pair, `ψ ≡ 0` and `D ≡ 1`: both sides are `0`.

*Route* (proved here). `ψ(t) = Σ_n (1/n) Σ_{x ∈ Fix_n} rⁿ(x)·1[rⁿ(x) ≤ t]`, finitely many terms
for each `t` since `rⁿ ≥ n r₀`. Let `σ = Re s > h ≥ 0` (§2.1). By Tonelli, the integral of the
absolute values is `Σ_n Σ_x (1/n) rⁿ(x) e^{−σrⁿ(x)}/σ ≤ (R/σ) Σ_n tr(M(σ)ⁿ)`, finite by §1.2 and
§2.1 (as in §2.3). Integrating term by term with `∫_c^∞ e^{−st} dt = e^{−sc}/s` (`c ≥ 0`) gives
`Φ(s)/s` with `Φ(s) = Σ_n (1/n) Σ_x rⁿ(x) e^{−s rⁿ(x)}`. On `Re s > h` the series
`L(s) = Σ_n (1/n) Σ_x e^{−s rⁿ(x)}` converges locally uniformly (dominated at `Re s ≥ σ₀ > h` by
its value at `σ₀`), so it is holomorphic with `L′ = −Φ`; and `D e^{L} = 1` by §2.3, so
`D′/D = −L′ = Φ`.

### 4.2 The orbit Chebyshev function

**`tendsto_orbitChebyshev`.** Let `A` be irreducible, `r > 0` and the roof non-lattice. Then
`ψ(T) e^{−hT} → 1/h` as `T → ∞` (PP, Cor. 6.3.1 with Thm 6.7, p. 107, where `h` is normalised to
`1`).

*Needs:* §2.2, §2.3, §3.1, §3.2, §4.1; ArithmeticDirichletSeriesPartII §3.2; Tau Ceti
`TauCeti.HigherPoleTauberian.PoleBoundary`.

**Checks.**

- Full shift, `c = (1, √2)`: non-lattice, `h ≈ 0.58019`.
- The non-lattice hypothesis cannot be dropped: for `c = (1, 2)`, `ψ` is constant on each
  `[m, m + 1)`, so `ψ(T) e^{−hT}` falls by the factor `e^{−h} = 1/φ` across each such interval
  and has no limit.
- Irreducibility cannot be dropped: two disjoint copies of the full shift with `c = (1, √2)` have
  the same `h`, twice the orbits, and `ψ(T) e^{−hT} → 2/h`.

*Route* (proved here). Non-lattice forces some symbol to have two successors: otherwise `A` is
the graph of a cyclic permutation of `α`, every periodic point has period a multiple of `|α|`,
and all periodic sums lie in `cℤ`, `c = Σ_i r(i, f(i)) > 0`. It also gives a periodic point, so
`α` is nonempty. By §2.2, `h > 0`. Put `F(s) = D′(s)/(s D(s))`; then
`TauCeti.HigherPoleTauberian.PoleBoundary F h 0 (1/h)` holds. Interior: `D` is entire and nonzero
on `Re s > h` (§2.3), and `s ≠ 0` there. Pole: by §3.1, `D(s) = (s − h)E(s)` with `E` entire,
`E(h) ≠ 0`; on a disc around `h` of radius less than `h` where `E ≠ 0`,
`F = g/(s − h)` with `g(s) = (1 + (s − h)E′(s)/E(s))/s`, analytic, `g(h) = 1/h`. Away: for
`y ≠ 0`, `D(h + iy) ≠ 0` by §3.2 and the non-lattice hypothesis, so `F` is analytic near
`h + iy`. `ψ` is nonnegative and nondecreasing, and §4.1 gives its transform `F` on `Re s > h`.
Delange's theorem, ArithmeticDirichletSeriesPartII §3.2, with `a = h`, `A = 1/h`, `k = 0`, gives
`ψ(t)/(e^{ht} t⁰) → 1/h`.

### 4.3 The prime orbit theorem

**`primeOrbitTheorem`.** Let `A` be irreducible, `r > 0` and the roof non-lattice. Then
`π(T)·hT/e^{hT} → 1`, that is `π(T) ~ e^{hT}/(hT)` (PP, Thm 6.9, for Hölder roofs and
weak-mixing flows).

*Needs:* §0.2, §4.2.

**Checks.**

- Irreducibility cannot be dropped: two disjoint copies of a non-lattice example double `π` and
  the limit is `2`.
- The non-lattice hypothesis cannot be dropped: §5.3 gives a different limit along `T = m` for
  lattice roofs, and the two-symbol cycle has `h = 0` and `π(T) = 1` for `T ≥ 2`.

*Route* (proved here). Sorting the points of `Fix_n` by orbits as in §2.5, with labels
`rⁿ(x)·1[rⁿ(x) ≤ T]`, gives `ψ(T) = Σ_{ℓ(τ) ≤ T} ℓ(τ)⌊T/ℓ(τ)⌋`. Each prime orbit has
`ℓ(τ) ≥ |τ| r₀`, and each period carries finitely many orbits, so `π(T)` is finite, and
`π(T) ≤ ψ(T)/r₀`. Lower bound: `ψ(T) ≤ T·π(T)`, so by §4.2
`liminf π(T) hT e^{−hT} ≥ lim hψ(T) e^{−hT} = 1`. Upper bound: for `0 < γ < 1`,
`π(T) ≤ π(γT) + Σ_{γT < ℓ(τ) ≤ T} ℓ(τ)/(γT) ≤ ψ(γT)/r₀ + ψ(T)/(γT)`. Multiplied by `hT e^{−hT}`,
the first term is `O(T e^{−h(1−γ)T}) → 0` by §4.2 and the second tends to `1/γ`. Let `γ → 1`.

### Dependencies

§4.1 uses §0.2, §1.2, §2.1 and §2.3; §4.2 uses §§2.2–2.3, §§3.1–3.2, §4.1 and
ArithmeticDirichletSeriesPartII §3.2; §4.3 uses §0.2 and §4.2.

## Layer 5: Counting with a lattice of lengths

### 5.1 Prime orbits of a primitive shift

**`tendsto_card_primeOrbits_primitive`.** Let `α` have at least two elements, let the `0`-`1`
matrix of `A` be primitive (`Matrix.IsPrimitive`) with spectral radius `μ`. Then the number
`π_n` of prime orbits with `n` points satisfies `n π_n/μⁿ → 1` (PP, Thm 6.5, proves the
cumulative count `#{τ : |τ| ≤ n} ~ μ^{n+1}/((μ − 1) n)`; the exact count is proved here).

*Needs:* §0.2, §1.2, §2.2; Tau Ceti `Matrix.IsPrimitive.tendsto_inv_pow_smul_pow`,
`Matrix.IsIrreducible.exists_vecMul_eq_smul`; Mathlib
`ArithmeticFunction.sum_eq_iff_sum_mul_moebius_eq`,
`Function.periodicOrbit_length`.

**Checks.**

- Golden mean, `μ = φ`: `π_n = 1, 1, 1, 1, 2, 2, 4, 5, 8, 11` for `n = 1, …, 10`;
  `10 π₁₀/φ¹⁰ ≈ 0.894`, `20 π₂₀/φ²⁰ ≈ 0.9916` (Möbius inversion of `tr Aⁿ`, exact integers).
- Two symbols are needed: one symbol with `A` true is primitive with `μ = 1` and has one prime
  orbit, so `n π_n → 0` for `n ≥ 2`.

*Route* (proved here). `N_n = |Fix_n| = tr(Aⁿ)` by §1.2 at `s = 0`, and `N_n = Σ_{d | n} q_d`
with `q_d` the number of points of least period `d`; by Möbius inversion
`q_n = Σ_{d | n} μ_M(n/d) N_d` (`μ_M` the Möbius function). With Perron vectors `v, u > 0` for
the Perron root, which is `μ` (`μ > 0` since `ρ ≥ 1`), `Aᵏ/μᵏ → v uᵀ/(u·v)`, whose trace is `1`:
`N_k/μᵏ → 1`. Since `α` has two elements and `A` is primitive, some symbol has two successors
(a cyclic permutation matrix on two or more symbols has no positive power), so `μ > 1` by §2.2
at `r ≡ 1`. Then `|q_n − N_n| ≤ Σ_{d ≤ n/2} N_d ≤ C μ^{n/2}`, so `q_n/μⁿ → 1`. Each orbit with
`n` points is the orbit of exactly `n` points of least period `n`, so `π_n = q_n/n`.

### 5.2 Lattice roofs: orbits of a given length

**`tendsto_card_primeOrbits_lattice`.** Let `A` be irreducible, `r > 0`, some symbol have two
successors, and the roof be lattice with span `a`. Then the number `p_m` of prime orbits with
`ℓ(τ) = am` satisfies `m p_m/e^{ham} → 1`. (Proved here; PP, Thm 9.3(b), states the cumulative
count for hyperbolic flows that are not weak-mixing.)

*Needs:* §2.2, §2.3, §2.5, §3.1, §3.2; Mathlib `Matrix.det_apply`,
`ArithmeticFunction.sum_eq_iff_sum_mul_moebius_eq`.

**Checks.**

- Full shift, `c = (1, 2)`, span `1`, `e^h = φ`: `D(s) = Q(e^{−s})` with `Q(z) = 1 − z − z²`, and
  `Σ_{d | m} d p_d` is the coefficient of `z^m` in `−zQ′(z)/Q(z)`, the Lucas number `L_m`
  (`1, 3, 4, 7, 11, 18, 29, 47`); enumeration gives `p_m = 1, 1, 1, 1, 2, 2, 4, 5` for
  `m = 1, …, 8`.
- Two successors are needed: the two-symbol cycle with `r ≡ 1` has span `2`, `h = 0` and one
  prime orbit, so `m p_m → 0`.
- Irreducibility cannot be dropped: two disjoint copies of the example double every `p_m`.

*Route* (proved here). (a) Expanding `det(1 − M(s))` over permutations, every term is `±` a
product over vertex-disjoint cycles `C` of the products of the entries of `M(s)` along `C`, which
vanish unless `C` uses admissible pairs only and then equal `e^{−s r(C)}`. The sum `r(C)` is the
periodic sum of the point going around `C`, so `r(C) = a m_C` with an integer `m_C ≥ 1`. Hence
`D(s) = Q(e^{−sa})` for a polynomial `Q` with `Q(0) = 1`. (b) Put `z₀ = e^{−ha}`. By the regrouping
of §2.5, for `Re s > h` and `z = e^{−sa}`, `log ζ(s) = Σ_{m ≥ 1} c_m z^m` with
`m c_m = Σ_{d | m} d p_d =: S_m`, absolutely convergent for `|z| < z₀`; by §2.3,
`exp(Σ c_m z^m) = 1/Q(z)` there, and so `Σ S_m z^m = −zQ′(z)/Q(z)` on `|z| < z₀`. (c) `Q` has no
zero in `|z| < z₀` (§2.3), and on `|z| = z₀` its only zero is `z₀`, which is simple: by §3.2 the
zeros of `D` on `Re s = h` are `h + 2πik/a`, all mapped to `z₀`, and
`D′(h) = −a z₀ Q′(z₀) ≠ 0` by §3.1. (d) So `Q = (1 − z/z₀)R` with `R ≠ 0` on a disc
`|z| < z₁`, `z₁ > z₀`, and `−zQ′/Q = Σ_m z₀^{−m} z^m + H(z)` with `H` holomorphic there; Cauchy's
estimates give `|S_m − e^{ham}| ≤ C β^m` for some `β < e^{ha}`. (e) Möbius inversion gives
`m p_m = Σ_{d | m} μ_M(m/d) S_d`, and `|m p_m − S_m| ≤ Σ_{d ≤ m/2} S_d = O(m e^{ham/2})`
because `ha > 0` (§2.2). So `m p_m/e^{ham} → 1`.

### 5.3 Lattice roofs: the counting function

**`primeOrbitTheorem_lattice`.** Under the hypotheses of §5.2, with `M = ⌊T/a⌋₊`,
`π(T)·M/e^{haM} → e^{ha}/(e^{ha} − 1)` as `T → ∞`. (Proved here; PP, Thm 9.3(b), for hyperbolic
flows that are not weak-mixing.)

*Needs:* §0.2, §5.2.

**Checks.**

- Full shift, `c = (1, 2)`: the limit is `φ/(φ − 1) = φ² = (3 + √5)/2 ≈ 2.618`; from the exact
  counts, `π(M)·M/φ^M ≈ 2.869, 2.737, 2.674, 2.645, 2.620` for `M = 20, 40, 80, 160, 2000`.
- The factor `e^{ha}/(e^{ha} − 1)` replaces the `1` of §4.3: lattice roofs do not satisfy the
  non-lattice prime orbit theorem.

*Route* (proved here). Lengths are `a d_τ` with integers `d_τ ≥ 1`, so `ℓ(τ) ≤ T` exactly when
`d_τ ≤ M`, and `π(T) = Σ_{m ≤ M} p_m` (both sides `0` when `T < a`). Write `q = e^{ha} > 1`
and `p_m = (q^m/m)(1 + ε_m)` with `ε_m → 0` (§5.2). Then
`Σ_{m ≤ M} q^m/m = (q^M/M) Σ_{j < M} q^{−j} M/(M − j)`; the terms with `j ≤ M/2` are at most
`2q^{−j}` and converge termwise to `q^{−j}`, and the others total at most `M² q^{−M/2}`, so by
dominated convergence `Σ_{m ≤ M} q^m/m ~ (q^M/M)·q/(q − 1)`. The same splitting bounds the
contribution `|Σ_{m ≤ M} (q^m/m) ε_m|` by
`(q^M/M)·(2 sup_{m ≥ M/2} |ε_m|·q/(q − 1) + M² q^{−M/2} sup_m |ε_m|)`, which is `o(q^M/M)`. As
`T → ∞`, `M → ∞`.

### Dependencies

§5.1 uses §0.2, §1.2 and §2.2; §5.2 uses §§2.2–2.3, §2.5 and §§3.1–3.2; §5.3 uses §0.2 and §5.2.

## Scope and ownership

Owned here: the suspension semiflow over a one-sided subshift of finite type under a locally
constant roof and the periods of its closed orbits; the weighted trace formula; the entropy of a
roof as the root of `ρ(M(h)) = 1`; the flow zeta function, its determinant formula, abscissa and
Euler product; the zeros of `D` on `Re s = h`; the prime orbit theorem for non-lattice roofs; the
exact-length prime orbit theorem for primitive shifts; and the prime orbit counts for lattice
roofs.

Used and not restated: Delange's theorem, ArithmeticDirichletSeriesPartII §3.2, in the route of
§4.2; Tau Ceti's Laplace predicate `TauCeti.HasLaplace` and boundary predicate
`TauCeti.HigherPoleTauberian.PoleBoundary`, which are the predicates of
ArithmeticDirichletSeriesPartII §0.1 and §0.2; and the other Tau Ceti and Mathlib declarations
listed under the supplier contracts.

Not treated here:
- Hölder roofs and Hölder weights: they need the complex Ruelle operator on Hölder spaces (PP,
  Ch. 4–5) and are beyond this roadmap.
- Measurable suspension flows over invertible bases, their invariant measures, entropy and
  equilibrium states: ClassicalErgodicTheory §3.3 and §8.5.
- Suspensions of Anosov diffeomorphisms and geodesic flows:
  HyperbolicDynamicsAndThermodynamicFormalism §9.2–9.3.
- The Ihara zeta function and prime cycles of graphs: IharaZetaFunction and ExpanderGraphs
  Layer 6.
- Zeta functions of toral automorphisms: PeriodicPointsOfHyperbolicToralAutomorphisms §0.4.
- Equidistribution and Chebotarev theorems (PP, Ch. 7–8), error terms, and the transfer from
  suspension flows to hyperbolic flows by Markov sections (PP, Ch. 9).

No consumer is recorded.

Prior formalization. google-deepmind/formal-papers (PaperLib, Apache-2.0, commit
`6fbdced1be1cb1154052f19f5ca64052e32dc819`) proves, in
`PaperLib/Dynamics/HyperbolicMarkovCoding/MarkovShift.lean`, that the number of points of period
`p` of a two-sided Markov shift is `tr(Mᵖ)` (`Dynamics.card_isPeriodicPt_twoSidedMarkovShift`),
unweighted and on its own carrier; and, in `PaperLib/LinearAlgebra/Matrix/Wielandt.lean`,
Wielandt's equality case for a complex matrix dominated by an irreducible one
(`Matrix.IsIrreducible.mem_spectrum_and_norm_eq_perronRoot_iff_exists_circle`), of which the
route of §3.2 proves the special case it needs. google-deepmind/formal-papers-2026 (Apache-2.0,
commit `704d409a167f1834d9c4b31e8c03bba27373ed83`) proves, in
`arxiv/2610.19990/Papers/arxiv_2610_19990/ZetaFormula.lean`, for a primitive relation and a real
potential depending on two coordinates, that the reciprocal Perron root is a simple zero of
`z ↦ det(1 − zB)` (`Papers.arxiv_2610_19990.zetaDetDerivZ_zetaRoot_ne_zero`): a zero in the
variable `z` of a real matrix family, not the zero in `s` of §3.1. Pinned Tau Ceti has the orbit
zeta function of the closed words of a full shift as a formal Novikov series
(`TauCeti.NovikovSeries.orbitZeta_shift_mul_one_sub_pow_eq_one`,
`TauCeti/RingTheory/NovikovSeries/OrbitZeta/ReturnWord.lean`), with exponents depending on one
letter; it is not a function of a complex `s` and has no transition relation. At the commits
cited above, no public Lean development proves the determinant formula of a flow zeta
function, a prime orbit theorem for suspension flows or the lattice counts.

## Exact supplier contracts

### From Mathlib

- `birkhoffSum`, `birkhoffSum_add` (`Mathlib/Dynamics/BirkhoffSum/Basic.lean`): roof sums and the
  cocycle identity.
- `Function.periodicOrbit`, `Function.periodicOrbit_length`,
  `Function.IsPeriodicPt.minimalPeriod_dvd` (`Mathlib/Dynamics/PeriodicPts/Defs.lean`).
- `Cycle.toMultiset` (`Mathlib/Data/List/Cycle.lean`).
- `spectralRadius`, `spectrum.smul_eq_smul`,
  `spectrum.pow_nnNorm_pow_one_div_tendsto_nhds_spectralRadius` (Gelfand's formula, in a complete
  normed algebra; used with a matrix operator norm).
- `Matrix.det_apply`, `Matrix.mul_adjugate`, `Matrix.adjugate_mul`, `Matrix.trace`,
  `Matrix.mul_apply`.
- `Polynomial.derivative_rootMultiplicity_of_root` (characteristic zero).
- `ArithmeticFunction.sum_eq_iff_sum_mul_moebius_eq` (Möbius inversion over the divisors).
- `Complex.hasSum_taylorSeries_neg_log` (`‖z‖ < 1`), `HasSum.cexp`, `HasSum.sigma`,
  `Complex.exp_log` (`x ≠ 0`), `Complex.hasSum_deriv_of_summable_norm`.
- `MeasureTheory.integral_tsum`, `integral_exp_mul_complex_Ioi` (`a.re < 0`).

### From Tau Ceti

- `TauCeti.sftOneSided`, `TauCeti.sftTransitionMatrix`, `TauCeti.mapsTo_shift_sftOneSided`
  (`TauCeti/Dynamics/SymbolicDynamics/FiniteType.lean`).
- `SymbolicDynamics.FullShift.wordEquivPeriodicPair`
  (`TauCeti/Dynamics/SymbolicDynamics/Shift.lean`): periodic points of the one-sided shift and
  words.
- `Function.finsum_fixedPoints_iterate_eq_finsum_ite`
  (`TauCeti/Dynamics/PeriodicPts/PeriodicPair.lean`): sums over `Fix_n` sorted by orbits, for
  orbit-constant labels, when `Fix_n` is finite.
- `Matrix.hasDerivAt_det_of_entries_adjugate`, `Matrix.hasDerivAt_det_of_entries`
  (`TauCeti/Analysis/Calculus/Deriv/Matrix.lean`): Jacobi's formula, with adjugate for singular
  values, with the inverse when the determinant is a unit.
- `Matrix.spectralRadius_le_spectralRadius_of_norm_le`,
  `Matrix.spectralRadius_le_spectralRadius_of_nonneg_of_le`,
  `Matrix.spectralRadius_lt_spectralRadius_of_le_of_ne` (the last for an irreducible dominating
  matrix) (`TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Comparison.lean`).
- `Matrix.ofReal_le_spectralRadius_of_smul_le_mulVec`
  (`TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Nonnegative.lean`).
- `Matrix.IsIrreducible.exists_mulVec_eq_smul`, `Matrix.IsIrreducible.exists_vecMul_eq_smul`,
  `Matrix.IsIrreducible.mulVec_eq_smul_of_smul_le_mulVec`,
  `Matrix.IsIrreducible.pos_of_mulVec_eq_smul`,
  `Matrix.IsIrreducible.rootMultiplicity_charpoly_eq_one`
  (`TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Irreducible.lean`).
- `Matrix.spectralRadius_eq_of_mulVec_eq_smul`
  (`TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Positive.lean`).
- `Matrix.IsPrimitive.tendsto_inv_pow_smul_pow`
  (`TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Convergence.lean`).
- `TauCeti.HasLaplace` (`TauCeti/Analysis/LaplaceTransform/Basic.lean`): with the default
  measure, `TauCeti.HasLaplace f s z` says that `t ↦ e^{−st} f(t)` is integrable on `(0, ∞)` with
  integral `z`.
- `TauCeti.HigherPoleTauberian.PoleBoundary`
  (`TauCeti/NumberTheory/LSeries/HigherPole/PoleBoundary.lean`): the predicate says that
  `F` is analytic on `Re s > a`, equals `g(s)/(s − a)^{k+1}` near `a` on that half-plane with `g`
  analytic and `g(a) = A`, and continues analytically across every other point of the line
  `Re s = a`.

### From TauCetiRoadmap.ArithmeticDirichletSeriesPartII

- §3.2 Delange's theorem: for `a > 0`, `A > 0`, `k ∈ ℕ`, `α ≥ 0` nondecreasing on `[0, ∞)` with
  `TauCeti.HasLaplace (α : ℂ) s (F s)` for `Re s > a` and
  `TauCeti.HigherPoleTauberian.PoleBoundary F a k A`, `α(t)/(e^{at} tᵏ) → A/k!`. These two
  predicates are the ones of §0.1 and §0.2 there.

## References

- [PP] W. Parry and M. Pollicott, *Zeta functions and the periodic orbit structure of hyperbolic
  dynamics*, Astérisque 187–188 (1990), Société Mathématique de France; Numdam,
  http://www.numdam.org/item?id=AST_1990__187-188__1_0. Ch. 5: Prop. 5.1 and its proof, pp. 74–76;
  Prop. 5.2, p. 76. Ch. 6: Prop. 6.1, p. 92; Prop. 6.2, pp. 93–95; Thm 6.3 and Cor. 6.3.1,
  pp. 95–96; Thm 6.4, p. 97; the Euler product, pp. 99–100; Thm 6.5, p. 104; Thm 6.7 and its
  application, pp. 106–107; Thm 6.9 with Lemma 6.8, pp. 107–109. Ch. 9: Thm 9.3, p. 145.
- [Po] M. Pollicott, *Hyperbolic systems, zeta functions and their applications*, lecture notes
  (IMPAN, Warsaw), author's page,
  https://warwick.ac.uk/fac/sci/maths/people/staff/mark_pollicott/p3/warsaw-lectures-5may.pdf;
  §1.2, Example 1.6, Definition 1.7, Lemma 1.8, Remark 1.9.
- H. Delange, *Généralisation du théorème de Ikehara*, Ann. Sci. École Norm. Sup. (3) 71 (1954),
  213–242, cited through ArithmeticDirichletSeriesPartII §3.2.
