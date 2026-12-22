# Roadmap: periodic points of hyperbolic toral automorphisms

**Summary.** An integer `d × d` matrix `A` induces an endomorphism `f_A` of the torus
`𝕋^d = ℝ^d / ℤ^d`, an automorphism when `det A = ±1`; `A` is hyperbolic when none of its complex
eigenvalues has modulus `1`. Starting from the exact count of the fixed points of the iterates
of `f_A`, this roadmap identifies the periodic points and derives their growth, the zeta
function, the orbits of each least period, the homoclinic points and the rigidity of topological
conjugacy.

The headline theorems are these.

- If `det A = ±1` and no positive power of `A` has eigenvalue `1`, the periodic points of `f_A`
  are exactly the points with rational coordinates.
- For every hyperbolic integer matrix `A`, `(1/m) log #Fix(f_A^m)` tends to `Σ log |λ|` over the
  eigenvalues of modulus greater than `1`, counted with multiplicity, the logarithmic Mahler
  measure of the characteristic polynomial of `A`.
- For a hyperbolic `A` with `det A = δ = ±1` in dimension `2`, trace `τ` and `σ` the sign of `τ`,
  the dynamical zeta function `exp Σ_{m≥1} #Fix(f_A^m) t^m / m` is
  `(1 − σt)(1 − σδt) / (1 − |τ|t + δt²)`.
- If `m ≥ 1` and `det(A^k − 1) ≠ 0` for every divisor `k` of `m`, the number of points of least
  period `m` is `Σ_{k∣m} μ(m/k) |det(A^k − 1)|`, and `m` divides it.
- For a hyperbolic `A` with `det A = ±1`, the points whose orbits converge to `0` in both time
  directions form a subgroup isomorphic to `ℤ^d`. A homeomorphism `h` of the torus with
  `h ∘ f_A = f_B ∘ h`, where `B` is hyperbolic with `det B ≠ 0`, is affine: `h = f_C + h(0)` for
  an integer matrix `C` with `det C = ±1` and `CA = BC`.

The ergodic theory of `f_A` (ergodicity, mixing, expansiveness, entropy, the Anosov property)
belongs to the roadmaps ClassicalErgodicTheory and HyperbolicDynamicsAndThermodynamicFormalism,
whose map `toralEndomorphism` this roadmap uses. The exact count of the fixed points of every
iterate, `|det(A^m − 1)|` when this is nonzero and infinitely many otherwise, comes from Tau Ceti,
and every later layer rests on it. Layer 0 fixes the map, hyperbolicity, the expansion rate, the
zeta function and the homoclinic set; Layer 1 recalls the count and identifies the periodic
points; Layer 2 gives growth and the zeta function; Layer 3 counts points of least period `m`;
Layer 4 treats homoclinic points and conjugacy.

## Conventions

- `𝕋^d` is Mathlib's `UnitAddTorus (Fin d)`, the functions `Fin d → AddCircle (1 : ℝ)`, with its
  product topology and pointwise addition; `π : ℝ^d → 𝕋^d` is the coordinatewise quotient map.
  `f_A = toralEndomorphism A`, `(f_A x)_i = Σ_j A_ij • x_j`, so `f_A (π y) = π (A y)`.
- `#Fix(g)` is `Nat.card (Function.fixedPoints g)`, which is `0` for an infinite set; every
  theorem that uses the count either assumes or proves that the set is finite.
- The eigenvalues of `A` are the roots, with multiplicity, of the characteristic polynomial of `A`
  over `ℂ` (`(A.map (Int.castRingHom ℂ)).charpoly.roots`). `A` is hyperbolic when none has
  modulus `1`; an eigenvalue `0` is allowed, so a hyperbolic matrix may be singular. This is
  not Mathlib's `Matrix.IsHyperbolic` (a `2 × 2` matrix with positive discriminant), under which
  `!![0, 1; 1, 0]`, with eigenvalues `±1`, would count as hyperbolic; in `Suggested.lean` the
  name `IsHyperbolic` resolves to this roadmap's definition.
- For `d = 0` the torus is a point, every `0 × 0` matrix has determinant `1` and no eigenvalues,
  and every statement below holds with counts `1`.
- `A⁻¹` is Mathlib's `Matrix.inv`, the integer matrix `A⁻¹` when `det A = ±1`; `f_{A⁻¹}` is then
  the inverse of `f_A`.
- Power series are over `ℚ`; `exp` is `PowerSeries.exp ℚ` and composition with a series of zero
  constant term is `PowerSeries.subst`.
- "Proved here" means that the route below is written out in full; it claims no novelty.

## Layer 0: Toral endomorphisms and their invariants

### 0.1 The toral endomorphism

`toralEndomorphism A : UnitAddTorus (Fin d) → UnitAddTorus (Fin d)`,
`x ↦ (i ↦ Σ_j A i j • x j)`, copied verbatim from ClassicalErgodicTheory §0.3, which owns it.
It is additive and continuous, `f_{AA'} = f_A ∘ f_{A'}` (so `f_{A^m} = f_A^m`),
`f_{A + A'} = f_A + f_{A'}` pointwise, and `f_1` is the identity; these short facts are used in
the routes below.

### 0.2 Hyperbolic matrices

`IsHyperbolic A`: no root of `(A.map (Int.castRingHom ℂ)).charpoly` has norm `1`.

### 0.3 The expansion rate

The expansion rate of `A` is Mathlib's logarithmic Mahler measure
`Polynomial.logMahlerMeasure χ_A` of the characteristic polynomial `χ_A` of `A` over `ℂ`. Since
`χ_A` is monic, Mathlib `Polynomial.logMahlerMeasure_eq_log_leadingCoeff_add_sum_log_roots`
writes it as `Σ log⁺ |λ| = Σ log (max 1 |λ|)` over the eigenvalues `λ` of `A` with multiplicity
(`Real.posLog_eq_log_max_one`), that is, `Σ_{|λ|>1} log |λ|`. No definition is added.

### 0.4 The dynamical zeta function

For a self-map `f` of a type, `artinMazurZeta f = exp ∘ g` with
`g = Σ_m (#Fix(f^m) / m) t^m`; the coefficient at `m = 0` is `#Fix(f^0)/0 = 0`, so `g` has zero
constant term and the composition is that of formal power series. This is the dynamical zeta
function `exp Σ_{m≥1} N_m t^m / m` of [BRW, (9)], with `N_m` set to `0` when `f^m` has infinitely
many fixed points; the theorems below use it only where every `N_m` is finite.

### 0.5 The homoclinic set

`homoclinicSet A`: the `x` with `f_A^k x → 0` and `f_{A⁻¹}^k x → 0` as `k → ∞` [LSV, §3,
for the homoclinic group of an algebraic action].

### Examples

- `f_catMap` with `TauCeti.catMap = !![2, 1; 1, 1]` is the cat map; its eigenvalues are
  `(3 ± √5)/2`, so it is hyperbolic, and its expansion rate is `log((3 + √5)/2)`.
- For the cat map and `m ≥ 1`, `P^m = !![F_{2m+1}, F_{2m}; F_{2m}, F_{2m−1}]` with `F` the
  Fibonacci numbers, so `det(P^m − 1) = 2 − F_{2m+1} − F_{2m−1}` and `f_P^m` has
  `F_{2m+1} + F_{2m−1} − 2` fixed points (1.1): `1, 5, 16, 45, 121, 320, 841, 2205` for
  `m = 1, …, 8`. `P` is conjugate, by the swap of the two coordinates, to the square
  `!![1, 1; 1, 2]` of the golden map `!![0, 1; 1, 1]`, so the two have the same fixed-point
  counts, and the first seven counts are the entries `a_2, a_4, …, a_14` of
  [BRW, Example 2, Table 1].
- `!![1, 1; 0, 1]` (the shear) and `!![0, -1; 1, 0]` (the rotation) are not hyperbolic.

### Dependencies

ClassicalErgodicTheory §0.3 (`toralEndomorphism`, copied); Tau Ceti `TauCeti.catMap`; Mathlib
`UnitAddTorus`, `Matrix.charpoly`, `Polynomial.roots`, `Polynomial.logMahlerMeasure`,
`Polynomial.logMahlerMeasure_eq_log_leadingCoeff_add_sum_log_roots`, `Real.posLog_eq_log_max_one`,
`PowerSeries.exp`, `PowerSeries.subst`.

## Layer 1: Fixed points of the iterates

### 1.1 The number of fixed points (supplied by Tau Ceti)

For every integer matrix `A` and `m : ℕ` with `det(A^m − 1) ≠ 0`, `#Fix(f_A^m) = |det(A^m − 1)|`.
This is not a target: Tau Ceti main, after the pinned commit (at c1e702b), proves that for every
square integer matrix `B` the kernel of the map `x ↦ B x` of the torus has `Nat.card` equal to
`|det B|`, that is `|det B|` elements when `det B ≠ 0` and infinitely many (`Nat.card` `0`)
otherwise (`Matrix.natCard_ker_smulVecHom`, `Matrix.infinite_ker_smulVecHom`,
`Matrix.finite_ker_smulVecHom_iff`, in `TauCeti/Topology/Instances/AddCircle/Torus.lean`), and
defines `TauCeti.toralEndomorphism A = A.smulVecHom UnitAddCircle`, which agrees pointwise with
0.1 (`TauCeti.toralEndomorphism_apply`). For `A ∈ GL(d, ℤ)` it also states the count for the
points of period `m` directly (`AddCircle.nat_card_fixedPoints_generalLinearGroup_smul`,
`AddCircle.ptsOfPeriod_generalLinearGroup_smul_eq_ker`). The fixed points of `f_A^m` are the
kernel of `f_{A^m − 1}`, by `f_{AA'} = f_A ∘ f_{A'}` (`TauCeti.toralEndomorphism_mul`) and
additivity, which gives the count for every `A`. The two-dimensional case is [BRW, Fact 4].

**Checks.**

- The cat map: `det(P − 1) = det !![1, 1; 1, 0] = −1`, so `0` is its only fixed point; for
  `m = 2`, `P² − 1 = !![4, 3; 3, 1]` has determinant `−5`, and the five fixed points of `f_P²`
  all have coordinates in `(1/5)ℤ`.
- `A = 2 · 1` in dimension `2`, `m = 2`: `A² − 1 = 3 · 1`, and the `9` fixed points of
  `x ↦ 4x` are the points of `((1/3)ℤ / ℤ)²`.
- The singular `A = !![0, 0, 0; 1, 0, 0; 0, 1, 2]`, `m = 1`: `A − 1` is lower triangular with
  diagonal `−1, −1, 1`, so `det(A − 1) = 1` and `0` is the only fixed point.

### 1.2 Infinitely many fixed points (supplied by Tau Ceti)

For every integer matrix `A` and `m : ℕ` with `det(A^m − 1) = 0`, `f_A^m` has infinitely many
fixed points (Tau Ceti `Matrix.infinite_ker_smulVecHom`, after the pinned commit, applied to
`A^m − 1`; [BRW, §3.1, for `d = 2`]). Together with 1.1, the fixed set of `f_A^m` is finite
exactly when `det(A^m − 1) ≠ 0`, and in all cases `#Fix(f_A^m) = |det(A^m − 1)|`.

**Checks.**

- `m = 0`, `d ≥ 1`: `A⁰ − 1 = 0` and `f_A⁰` is the identity.
- `A = !![2, 0; 0, 1]`, `m = 1`: `A − 1 = !![1, 0; 0, 0]`, and the fixed points are the circle
  `{0} × 𝕋`.

### 1.3 Periodic points are the rational points

If `det A = ±1` and `det(A^m − 1) ≠ 0` for every `m ≥ 1` (no eigenvalue of `A` is a root of
unity), then `x` is a periodic point of `f_A` iff `x` has finite order in `𝕋^d`, that is, iff its
coordinates are rational (`mem_periodicPts_iff_isOfFinAddOrder`).

Proved here. If `N • x = 0` with `N ≥ 1`, then `x` lies in the finite subgroup `T_N` of points
killed by `N`, which `f_A` maps into itself since `f_A` is additive. Since `det A = ±1`, `A⁻¹` is
an integer matrix and `f_{A⁻¹} ∘ f_A` is the identity (0.1), so `f_A` is injective, hence
bijective on the finite set `T_N`; a bijection of a finite set is a permutation of finite order,
so `x` is periodic (Mathlib `Function.Injective.mem_periodicPts`). Conversely, if `f_A^m x = x`
with `m ≥ 1`, then `x` lies in the kernel of `f_{A^m − 1}`, a finite group of order
`|det(A^m − 1)|` by 1.1, so `|det(A^m − 1)| • x = 0` (Mathlib `addOrderOf_dvd_natCard`). The
"only if" direction is [BRW, Fact 2] for hyperbolic `A`, `d = 2`.

**Checks.**

- `A = 1`, `d ≥ 1`: every point is fixed, the second hypothesis fails at `m = 1`, and points with
  irrational coordinates are periodic.
- `A = (2)`, `d = 1`: `det A = 2`; the point `1/2` has order `2` but `f_A (1/2) = 0 = f_A 0`, and
  `1/2` is not periodic, since `0` is fixed and `f_A^k (1/2) = 0 ≠ 1/2` for every `k ≥ 1`.

*Needs:* 1.1; Mathlib `Function.Injective.mem_periodicPts`, `addOrderOf_dvd_natCard`,
`IsOfFinAddOrder`.

### Examples

The cat map and `2 · 1` (1.1); the identity and `(2)` as the boundary cases of 1.3.

### Dependencies

Layer 0; Tau Ceti, after the pinned commit, `Matrix.natCard_ker_smulVecHom`,
`Matrix.infinite_ker_smulVecHom`, `TauCeti.toralEndomorphism_apply`,
`TauCeti.toralEndomorphism_mul` (1.1, 1.2); Mathlib `Function.Injective.mem_periodicPts`,
`addOrderOf_dvd_natCard`.

## Layer 2: Growth and the zeta function

### 2.1 Exponential growth of the fixed-point counts

For every hyperbolic integer matrix `A`,
`(1/m) log #Fix(f_A^m)` tends, as `m → ∞`, to the logarithmic Mahler measure of the
characteristic polynomial of `A` over `ℂ`, which is `Σ_{|λ|>1} log |λ|` (0.3)
(`tendsto_log_natCard_fixedPoints`).

Proved here. Let `M` be `A` over `ℂ` and `χ` its characteristic polynomial, so
`χ = Π_i (X − λ_i)` (`IsAlgClosed.splits`, `Polynomial.Splits.eq_prod_roots_of_monic`) and
`det(ζ − M) = χ(ζ)` (`Matrix.eval_charpoly`). For `m ≥ 1` and `ζ` a primitive `m`-th root of
unity (`Complex.isPrimitiveRoot_exp`), `X^m − 1 = Π_{j<m} (X − ζ^j)`
(`Polynomial.X_pow_sub_one_eq_prod`); substituting the commuting matrices `M` and `ζ^j`,
`M^m − 1 = Π_j (M − ζ^j)`, and `Matrix.det_mul` gives
`det(M^m − 1) = Π_j (−1)^d χ(ζ^j) = Π_i Π_j (λ_i − ζ^j) = Π_i (λ_i^m − 1)`. So
`|det(A^m − 1)| = Π_i |λ_i^m − 1|`. No `λ_i^m` equals `1`, since `|λ_i| ≠ 1`; so 1.1 gives
`#Fix(f_A^m) = Π_i |λ_i^m − 1|` for every `m ≥ 1`, and
`(1/m) log #Fix(f_A^m) = Σ_i (1/m) log |λ_i^m − 1|`. For `|λ| > 1`,
`|λ|^m − 1 ≤ |λ^m − 1| ≤ |λ|^m + 1`, so `(1/m) log |λ^m − 1| → log |λ|`. For `|λ| < 1`
(including `λ = 0`), `1 − |λ|^m ≤ |λ^m − 1| ≤ 2`, so `(1/m) log |λ^m − 1| → 0`. Summing the
finitely many limits gives `Σ log (max 1 |λ_i|)`, the logarithmic Mahler measure by 0.3.

The limit is the eigenvalue sum that ClassicalErgodicTheory §6.4 gives as the entropy of `f_A`;
the theorem here is about counts and uses no entropy.

**Checks.**

- The cat map: `#Fix(f_P^m) = λ^m + λ^{−m} − 2` with `λ = (3 + √5)/2`, and the limit is
  `log((3 + √5)/2) ≈ 0.9624`.
- `A = (2)`, `d = 1`: `#Fix = 2^m − 1` and the limit is `log 2`.
- Hyperbolicity is needed: for `A = !![2, 0; 0, -1]`, `#Fix(f_A^m) = 2(2^m − 1)` for odd `m` and
  the fixed set is infinite for even `m` (count `0`, logarithm `0`), so the sequence has no limit.

*Needs:* 0.3, 1.1; Mathlib `IsAlgClosed.splits`, `Polynomial.Splits.eq_prod_roots_of_monic`,
`Matrix.eval_charpoly`, `Complex.isPrimitiveRoot_exp`, `Polynomial.X_pow_sub_one_eq_prod`,
`Matrix.det_mul`, `tendsto_multiset_sum`, `Matrix.charpoly_monic`,
`Polynomial.logMahlerMeasure_eq_log_leadingCoeff_add_sum_log_roots`,
`Real.posLog_eq_log_max_one`.

### 2.2 The zeta function in dimension two

For a hyperbolic `A` in `GL(2, ℤ)` (`det A = δ = ±1`), with trace `τ` and `σ` the sign of `τ`,
`artinMazurZeta f_A · (1 − |τ| t + δ t²) = (1 − σ t)(1 − σ δ t)`
(`artinMazurZeta_toralEndomorphism_mul`) [BRW, Proposition 1].

Proved here, along the route of [BRW, Proposition 1], in formal power series. Hyperbolicity forces
`τ ≠ 0` (for `δ = 1` the eigenvalues have modulus `1` iff `|τ| ≤ 2`; for `δ = −1` they are real
with product `−1`, of modulus `1` iff `τ = 0`). Let `λ, μ` be the eigenvalues, `|λ| > 1 > |μ|`,
`λμ = δ`; both are real with the sign of `σ` when `δ = 1`, and of opposite signs when `δ = −1`
with `λ` of sign `σ`. Then `det(A^m − 1) = (λ^m − 1)(μ^m − 1)` and, checking the four sign cases,
`N_m := #Fix(f_A^m) = σ^m (tr(A^m) − 1 − δ^m)` for `m ≥ 1` (1.1). Let
`q(t) = det(1 − σtA) = 1 − |τ| t + δ t²` and `R = (1 − σt)(1 − σδt)`. Write `Z` for
`artinMazurZeta f_A` and `G = Σ_{m≥1} N_m t^m`. The derivative of `exp ∘ g` is
`(exp ∘ g) · g'`, so `t Z' = Z · G` with `Z(0) = 1`, and a power series with constant term `1`
over `ℚ` is determined by this equation. The series `R/q` (with `q` invertible, constant term `1`)
satisfies it: `t R'/R = −Σ_{m≥1} (σ^m + (σδ)^m) t^m` and
`−t q'/q = Σ_{m≥1} σ^m tr(A^m) t^m` (Newton's identity for `q(t) = (1 − σλt)(1 − σμt)`,
with `tr(A^m) = λ^m + μ^m` satisfying `p_{m+2} = τ p_{m+1} − δ p_m`), so
`t(R/q)'/(R/q) = G`. Hence `Z = R/q`. Equivalently, `N_m = −σ^m det(1 − A^m)`, so `Z(t)` is
the reciprocal of the signed (Lefschetz) zeta function `det(1 − tA)/((1 − t)(1 − δt))` evaluated
at `σt`; Tau Ceti main, after the pinned commit, proves that signed formula for `GL(2, ℤ)`
(`AddCircle.subst_exp_finsum_sign_det_id_sub_fixedPointDerivative_iterate_generalLinearGroup_smul_mul`),
which gives a second route once it reaches the pin.

**Checks.**

- The cat map (`τ = 3`, `δ = 1`): `ζ(t) = (1 − t)² / (1 − 3t + t²) = 1 + t + 3t² + 8t³ + 21t⁴ + ⋯`,
  the reciprocal of the signed Lefschetz series `(1 − 3t + t²)/(1 − t)²` recorded for the same
  map in TaubesGromov §11.2.
- The golden map `!![0, 1; 1, 1]` (`τ = 1`, `δ = −1`): `ζ(t) = (1 − t²)/(1 − t − t²)`, as in
  [BRW, Example 2]; `!![-3, 1; -1, 0]` (`τ = −3`, `δ = 1`):
  `ζ(t) = (1 + t)²/(1 − 3t + t²) = 1 + 5t + 15t² + ⋯`.
- `!![3, 1; 1, 0]` (`τ = 3`, `δ = −1`): `N_1, N_2, N_3 = 3, 9, 36`, and
  `ζ(t) = (1 − t²)/(1 − 3t − t²) = 1 + 3t + 9t² + 30t³ + ⋯`; `!![-2, 1; 1, 0]` (`τ = −2`,
  `δ = −1`): `ζ(t) = (1 + t)(1 − t)/(1 − 2t − t²) = 1 + 2t + 4t² + 10t³ + ⋯`.
- `det A = ±1` is needed: `A = !![2, 0; 0, 3]` is hyperbolic with `N_m = (2^m − 1)(3^m − 1)`, and
  its zeta function is `(1 − 2t)(1 − 3t)/((1 − t)(1 − 6t))`, while the formula would give
  `(1 − t)(1 − 6t)/(1 − 5t + 6t²)`.

*Needs:* 0.4, 1.1; Mathlib `PowerSeries.exp`, `PowerSeries.subst`,
`PowerSeries.HasSubst.of_constantCoeff_zero'`, `PowerSeries.derivative_subst`,
`PowerSeries.derivative_exp`, `Matrix.trace_fin_two`, `Matrix.det_fin_two`.

### Examples

The cat map and the golden map in 2.1 and 2.2; `!![2, 0; 0, -1]` and `!![2, 0; 0, 3]` as the
boundary cases.

### Dependencies

Layers 0–1; Mathlib `IsAlgClosed.splits`, `Polynomial.Splits.eq_prod_roots_of_monic`,
`Matrix.eval_charpoly`, `Complex.isPrimitiveRoot_exp`, `Polynomial.X_pow_sub_one_eq_prod`,
`Matrix.det_mul`, `tendsto_multiset_sum`, `Matrix.charpoly_monic`,
`Polynomial.logMahlerMeasure_eq_log_leadingCoeff_add_sum_log_roots`,
`Real.posLog_eq_log_max_one`, `PowerSeries.exp`, `PowerSeries.subst`,
`PowerSeries.HasSubst.of_constantCoeff_zero'`, `PowerSeries.derivative_subst`,
`PowerSeries.derivative_exp`, `Matrix.trace_fin_two`, `Matrix.det_fin_two`.

## Layer 3: Points of least period `m`

### 3.1 Möbius inversion and the divisibility of orbit counts

If `m ≥ 1` and `det(A^k − 1) ≠ 0` for every divisor `k` of `m`, the number of points `x` with
least period `Function.minimalPeriod f_A x = m` is `Σ_{k∣m} μ(m/k) |det(A^k − 1)|`, and `m`
divides this integer (`natCard_minimalPeriod_eq_sum_moebius`) [BRW, (2), (3)].

Proved here. For `k ∣ m` let `P_k` be the set of points of least period `k`. For `n ≥ 1`, a point
is fixed by `f_A^n` iff its least period is positive and divides `n`
(`Function.isPeriodicPt_iff_minimalPeriod_dvd`), so `Fix(f_A^n)` is the disjoint union of the
`P_k`, `k ∣ n`, and each `P_k` is finite, being contained in `Fix(f_A^k)` (1.1). Hence
`|det(A^n − 1)| = Σ_{k∣n} #P_k` for every `n ∣ m` (1.1), and Möbius inversion on the divisors of
`m` (Mathlib `ArithmeticFunction.sum_eq_iff_sum_smul_moebius_eq_on`, on the divisor-closed set of
divisors of `m`) gives `#P_m = Σ_{k∣m} μ(m/k) |det(A^k − 1)|`. The set `P_m` is mapped into
itself by `f_A` and is the disjoint union of the orbits `{x, f_A x, …, f_A^{m−1} x}` of its
points, each with exactly `m` elements (Mathlib `Function.periodicOrbit_length`), so `m ∣ #P_m`.

**Checks.**

- The cat map: the numbers of points of least period `1, …, 8` are
  `1, 4, 15, 40, 120, 300, 840, 2160`, and the numbers of orbits `1, 2, 5, 10, 24, 50, 120, 270`.
- `A = !![2, 0; 0, 3]` (`det A = 6`), `m = 2`: `|det(A − 1)| = 2` and `|det(A² − 1)| = 24`, so
  `22` points have least period `2`, forming `11` orbits.
- At `m = 0` the left set is the set of non-periodic points, which is not counted by the formula;
  the hypothesis `m ≥ 1` is needed.

*Needs:* 1.1; Mathlib `Function.minimalPeriod`, `Function.isPeriodicPt_iff_minimalPeriod_dvd`,
`Function.periodicOrbit_length`, `ArithmeticFunction.sum_eq_iff_sum_smul_moebius_eq_on`.

### Examples

The cat map (3.1, Checks).

### Dependencies

Layer 1; Mathlib `Function.isPeriodicPt_iff_minimalPeriod_dvd`, `Function.periodicOrbit_length`,
`ArithmeticFunction.sum_eq_iff_sum_smul_moebius_eq_on`.

## Layer 4: Homoclinic points and topological rigidity

The routes of this layer use the splitting `ℝ^d = E^s ⊕ E^u` of a hyperbolic real matrix into the
sums of its real generalised eigenspaces for eigenvalues of modulus less than and greater than
`1`, with projections `P_s, P_u` commuting with the matrix, and constants `K ≥ 1`, `0 < κ < 1`
with `|A^k v| ≤ K κ^k |v|` on `E^s` and `|A^{−k} v| ≤ K κ^k |v|` on `E^u` for `k ≥ 0` (Mathlib
`Module.End.iSup_maxGenEigenspace_eq_top` over `ℂ` and Gelfand's formula
`spectrum.gelfand_formula` for the restrictions). The same splitting is the hyperbolic splitting
of HyperbolicDynamicsAndThermodynamicFormalism §9.1, which is stated there only for `det A = ±1`.

### 4.1 The homoclinic group is `ℤ^d`

For a hyperbolic `A` with `det A = ±1`, there is an injective additive map `φ : ℤ^d → 𝕋^d` whose
range is `homoclinicSet A` (`exists_injective_addMonoidHom_range_eq_homoclinicSet`).

Proved here; for the golden automorphism of `𝕋²` it is the description in [LSV, Example 4.1] of
the homoclinic group as the intersection of the stable and unstable lines of `0`. Take `φ(v) = π(P_s v)`.

- Range in the homoclinic set: `f_A^k (π P_s v) = π(A^k P_s v) → 0`; and
  `π(P_s v) = π(−P_u v)` because `v ∈ ℤ^d`, so `f_{A⁻¹}^k (π P_s v) = π(−A^{−k} P_u v) → 0`.
- Homoclinic points are in the range. Let `x = π y` be homoclinic. Choose `n_k ∈ ℤ^d` with
  `e_k = A^k y − n_k → 0`. Then `n_{k+1} − A n_k = A e_k − e_{k+1}` is an integer vector of norm
  tending to `0`, so it vanishes for `k ≥ k_0`, and `e_{k_0 + j} = A^j e_{k_0} → 0`, which forces
  `e_{k_0} ∈ E^s` (its `E^u`-part would grow). So `y = A^{−k_0} n_{k_0} + A^{−k_0} e_{k_0}`, with
  `A^{−k_0} n_{k_0} ∈ ℤ^d` (`A⁻¹` is an integer matrix), and `x = π s` with `s ∈ E^s`. The same
  argument for `A⁻¹` gives `x = π u` with `u ∈ E^u`. Then `v = s − u ∈ ℤ^d` and, the splitting
  being direct, `s = P_s v`, so `x = φ(v)`.
- Injectivity. If `π(P_s v) = 0` then `w = P_s v ∈ ℤ^d ∩ E^s` and `v − w = P_u v ∈ ℤ^d ∩ E^u`. The
  group `L = ℤ^d ∩ E^s` is free of some rank `r` and mapped onto itself by `A` (as `A` and `A⁻¹`
  are integer matrices preserving `E^s`), so `A|_L` has determinant `±1` in a basis of `L`; that
  determinant is the product of `r` eigenvalues of `A` on `E^s`, all of modulus `< 1`, so `r = 0`
  and `w = 0`. Likewise `ℤ^d ∩ E^u = 0`. So `v = 0`.

**Checks.**

- `d = 2`, the cat map: `φ(e_1)` is the image of the projection of `(1, 0)` onto the stable line
  `ℝ (1, −(1 + √5)/2)` along the unstable line `ℝ (1, (√5 − 1)/2)`, a point on both lines through
  `0` in `𝕋²`.
- `det A = ±1` is needed: for `A = (2)`, `d = 1`, `A⁻¹` is Mathlib's junk inverse `0`, and the
  homoclinic set is the group of dyadic rationals modulo `1`, which is torsion and not the
  range of an injective map from `ℤ`.
- Hyperbolicity is needed: for the shear `!![1, 1; 0, 1]`, `f_A^k (a, b) = (a + k b, b)`, and the
  homoclinic set is `{0}`.

*Needs:* 0.5; Mathlib `Matrix.inv`, `Module.End.iSup_maxGenEigenspace_eq_top`,
`spectrum.gelfand_formula`, `Module.free_of_finite_type_torsion_free'`.

### 4.2 Topological conjugacies are affine

Let `A, B` be integer matrices with `B` hyperbolic and `det B ≠ 0`, and `h` a homeomorphism of
`𝕋^d` with `h ∘ f_A = f_B ∘ h`. Then there is an integer matrix `C` with `det C = ±1`, `CA = BC`
and `h x = f_C x + h 0` for every `x` (`exists_eq_toralEndomorphism_add_of_comp_eq`). For
automorphisms this is the theorem of R. L. Adler and R. Palais, *Homeomorphic conjugacy of
automorphisms on the torus*, Proc. Amer. Math. Soc. 16 (1965), 1222–1225.

Proved here.

- Lift. `π` is a covering map (Mathlib `AddCircle.isCoveringMap_coe` in each coordinate and Tau
  Ceti `IsCoveringMap.prodMap`, by induction on `d`), and `ℝ^d` is simply connected, so
  `h ∘ π` lifts to a continuous `H : ℝ^d → ℝ^d` with `π ∘ H = h ∘ π` (Mathlib
  `IsCoveringMap.existsUnique_continuousMap_lifts`). For `v ∈ ℤ^d`, `H(y + v) − H(y)` is a
  continuous `ℤ^d`-valued function of `y`, hence constant (`ℝ^d` is connected), and additive in
  `v`: it is `C v` for an integer matrix `C`. The same applies to `h⁻¹` with a matrix `D`; the
  lift of `h⁻¹ ∘ h = id` composed from the two lifts is `y ↦ y + c` with `c ∈ ℤ^d` (a lift of the
  identity differs from `y` by a constant integer vector), so `D C = 1` and `det C = ±1`.
- `Φ(y) = H(y) − C y` is `ℤ^d`-periodic and continuous, hence bounded.
- Conjugacy. `π(H(A y)) = h(f_A (π y)) = f_B(h(π y)) = π(B H(y))`, so `H(A y) − B H(y)` is a
  continuous `ℤ^d`-valued function, a constant `w`. Thus
  `C A y + Φ(A y) − B C y − B Φ(y) = w`; replacing `y` by `y + v`, `v ∈ ℤ^d`, and using
  `Φ(A y + A v) = Φ(A y)` gives `(CA − BC) v = 0`, so `CA = BC`, and `Φ(A y) = B Φ(y) + w`.
- Bounded solutions vanish. `1 − B` is invertible over `ℝ` (no eigenvalue `1`); with
  `p = (1 − B)⁻¹ w`, `Ψ = Φ − p` is bounded and `Ψ(A y) = B Ψ(y)`. Since `A = C⁻¹ B C`, `A` is
  invertible over `ℝ`. Then `P_s Ψ(y) = B^k P_s Ψ(A^{−k} y)` has norm at most `K κ^k sup |Ψ|`, and
  `P_u Ψ(y) = B^{−k} P_u Ψ(A^k y)` likewise, for every `k`; so `Ψ = 0`.
- So `H(y) = C y + p`, and `h(π y) = π(C y) + π(p) = f_C(π y) + h(0)`, since `π(p) = π(H 0) =
  h(π 0)`.

**Checks.**

- `det B ≠ 0` is needed: for `d = 1`, `A = B = (0)` (hyperbolic, eigenvalue `0`) and
  `h(x) = x + sin(2πx)/(4π)`, a homeomorphism of the circle fixing `0` (its derivative
  `1 + cos(2πx)/2` is positive), `h ∘ f_A = h(0) = 0 = f_B ∘ h`, but `h` is not affine.
- Hyperbolicity is needed: for `A = B = 1`, every homeomorphism `h` satisfies the hypothesis.
- For the cat map, `h = f_P` itself conjugates `f_P` to `f_P`, with `C = P` and `h 0 = 0`.

*Needs:* 0.1; Mathlib `AddCircle.isCoveringMap_coe`,
`IsCoveringMap.existsUnique_continuousMap_lifts`, `Module.End.iSup_maxGenEigenspace_eq_top`,
`spectrum.gelfand_formula`; Tau Ceti `IsCoveringMap.prodMap`.

### Examples

The cat map in 4.1 and 4.2; the doubling map, the shear, `(0)` with a non-affine circle
homeomorphism, and the identity as the boundary cases.

### Dependencies

Layer 0; Mathlib `AddCircle.isCoveringMap_coe`, `IsCoveringMap.existsUnique_continuousMap_lifts`,
`Module.End.iSup_maxGenEigenspace_eq_top`,
`spectrum.gelfand_formula`, `Module.free_of_finite_type_torsion_free'`; Tau Ceti
`IsCoveringMap.prodMap`.

## Scope and ownership

This roadmap owns the consequences of the fixed-point counts of toral endomorphisms for periodic
points, growth, the zeta function and least periods, the homoclinic group and the rigidity of
conjugacies. Already owned elsewhere, and therefore not targets:

- the map `toralEndomorphism` (ClassicalErgodicTheory §0.3, copied verbatim here); ergodicity iff
  no eigenvalue is a root of unity, and mixing (§1.4); the entropy bound (§5.2), expansiveness of
  hyperbolic automorphisms (§5.3) and the entropy `Σ_{|λ|>1} log |λ|` (§6.4), all in
  ClassicalErgodicTheory;
- the Anosov property, the stable and unstable sets and topological mixing of hyperbolic toral
  automorphisms (HyperbolicDynamicsAndThermodynamicFormalism §9.1), and the finiteness of the
  points of each period of an expansive homeomorphism (its §1.2);
- the fixed-point counts themselves (1.1, 1.2), the signed Lefschetz zeta function
  `det(1 − tA)/((1 − t)(1 − det A · t))` of `A ∈ GL(2, ℤ)` and its refinement by torsion labels
  (Tau Ceti main after the pinned commit: `TauCeti/Topology/Instances/AddCircle/Torus.lean`,
  `TauCeti/Dynamics/TorusAutomorphism.lean`, `TauCeti/Dynamics/TorusAutomorphism/Torsion/`); the
  numerical data of the cat map, `det P = 1`, `det(1 − tP) = 1 − 3t + t²` and `det(1 − P^m) < 0`
  (pinned Tau Ceti: `TauCeti.det_catMap`, `TauCeti.charpolyRev_catMap`,
  `TauCeti.det_one_sub_catMap_pow_neg`); and the signed Lefschetz zeta function of
  symplectic surface maps (TaubesGromov §11.2). The signed zeta functions differ from the zeta
  function of 2.2 by the signs of the fixed-point indices.

Density of the periodic points of an automorphism follows from the first half of the route of
1.3 (for `det A = ±1` every point of finite order is periodic), since the points with rational
coordinates are dense; it is not stated separately. Markov partitions, the measure of maximal
entropy, equidistribution of periodic orbits, the higher-dimensional zeta function (an
alternating product over exterior powers), the growth of the counts when some eigenvalue has
modulus `1` without being a root of unity, and conjugacy classes in `GL(d, ℤ)` are not treated here.

**Prior formalization.** Tau Ceti main, after the pinned commit (at c1e702b), proves the
fixed-point counts that this roadmap takes as 1.1 and 1.2, for every square integer matrix
(`Matrix.natCard_ker_smulVecHom`, `Matrix.infinite_ker_smulVecHom`) and, for `GL(ι, ℤ)`, for the
points of each period; it also proves the Lefschetz fixed-point formula for toral automorphisms
and the signed zeta function of `GL(2, ℤ)` acting on the 2-torus (2.2 is its unsigned
counterpart), and defines `TauCeti.toralEndomorphism`. These are cited above and are not targets.
No other public Lean development proves a target of this roadmap. The repositories searched by
object (file names and contents), at the commits read, were facebookresearch/atlas-lean
(d0ca6d18f), LeanPool/lean-pool (9f6270bf), math-proof/lemma (eb705e14d),
Arthur742Ramos/Math-Formalization (713ee0f), google-deepmind/formal-conjectures (2ece089),
leanprover/cslib (474b002), leanprover-community/physlib (924dde1), bjbraams/lean-CA (bf70bd0),
lean-CKMA (a3d5c53) and lean-NASC (609a366), or4nge19/MCMC (main 581afc0 and Dynamics 5389741)
and SpinGlass (dc1d382), and mkaratarakis/HopfieldNet (0bbb8999). Three nearby developments
concern other questions:

- [atlas-lean](https://github.com/facebookresearch/atlas-lean) (Apache-2.0, with a notice
  restricting use for training models; commit d0ca6d18f):
  `MathlibExt/Dynamics/HyperbolicShadowing.lean` proves the Anosov–Bowen shadowing lemma for a
  homeomorphism of Euclidean space with a pointwise hyperbolic splitting, and
  `MathlibExt/Dynamics/LaxApproximation.lean` proves Lax's approximation of volume-preserving
  toral homeomorphisms by cyclic cube exchanges; both without `sorry`. Neither counts periodic
  points.
- In the same repository, `MathlibExt/Dynamics/Periodic/BinaryRecurrenceRealizableDimension.lean`
  studies integer binary recurrences that are sequences of fixed-point counts of some self-map,
  and proves, for an arbitrary map, congruences of such counts modulo primes; it treats no toral
  map.
- [lean-pool](https://github.com/LeanPool/lean-pool) (Apache-2.0; commit 9f6270bf):
  `LeanPool/LehmerE10/Ergodic.lean` proves that no cyclotomic polynomial divides the
  characteristic polynomial of the Coxeter matrix of `E₁₀` (Lehmer's polynomial), which by the
  criterion of ClassicalErgodicTheory §1.4, quoted there in a comment and not formalized, makes
  the induced toral automorphism ergodic; `LeanPool/LehmerE10/Mahler.lean` computes the Mahler
  measure of Lehmer's polynomial with Mathlib's `Polynomial.mahlerMeasure`.

Nothing in this roadmap is taken from these, and no route here needs them; the shadowing file
is the place to start for a later account of Markov partitions of these maps.

## Exact supplier contracts

### From Mathlib

- `UnitAddTorus` (`Mathlib/Analysis/Fourier/AddCircleMulti.lean`): `ι → UnitAddCircle`.
- `Polynomial.logMahlerMeasure`, `Polynomial.logMahlerMeasure_eq_log_leadingCoeff_add_sum_log_roots`
  (`Mathlib/Analysis/Polynomial/MahlerMeasure.lean`): for `p : ℂ[X]`, the logarithmic Mahler
  measure is `log ‖lead p‖ + Σ log⁺ |α|` over the roots `α` of `p`; `Real.posLog_eq_log_max_one`,
  `Matrix.charpoly_monic`.
- `Function.isPeriodicPt_iff_minimalPeriod_dvd`, `Function.periodicOrbit_length`,
  `Function.Injective.mem_periodicPts` (`Mathlib/Dynamics/PeriodicPts/`).
- `ArithmeticFunction.sum_eq_iff_sum_smul_moebius_eq_on`
  (`Mathlib/NumberTheory/ArithmeticFunction/Moebius.lean`): Möbius inversion on a
  divisor-closed set.
- `PowerSeries.exp`, `PowerSeries.subst`, `PowerSeries.HasSubst.of_constantCoeff_zero'`
  (`Mathlib/RingTheory/PowerSeries/`).
- `IsAlgClosed.splits`, `Polynomial.Splits.eq_prod_roots_of_monic`, `Matrix.eval_charpoly`
  (`eval t A.charpoly = det(t − A)`), `Complex.isPrimitiveRoot_exp`,
  `Polynomial.X_pow_sub_one_eq_prod` (`X^n − 1 = Π_{ζ ∈ nthRootsFinset} (X − ζ)` for a primitive
  `n`-th root of unity), `Matrix.det_mul`, `Matrix.det_fin_two`, `Matrix.trace_fin_two`,
  `tendsto_multiset_sum`.
- `PowerSeries.derivative_subst`, `PowerSeries.derivative_exp`: the chain rule for substitution
  and `exp' = exp`.
- `AddCircle.isCoveringMap_coe` (`Mathlib/Topology/Covering/AddCircle.lean`) and
  `IsCoveringMap.existsUnique_continuousMap_lifts` (`Mathlib/Topology/Homotopy/Lifting.lean`): a
  continuous map from a simply connected, locally path-connected space lifts uniquely through a
  covering map once a base point is lifted.
- `Module.End.iSup_maxGenEigenspace_eq_top`, `spectrum.gelfand_formula`,
  `Module.free_of_finite_type_torsion_free'` (a finitely generated torsion-free module over a
  principal ideal domain is free).
- `addOrderOf_dvd_natCard`.

### From Tau Ceti

- `TauCeti.catMap` (`TauCeti/Dynamics/CatMap.lean`): `catMap = !![2, 1; 1, 1]`.
- `IsCoveringMap.prodMap` (`TauCeti/Topology/Covering/Prod.lean`): a product of covering maps is a
  covering map.
- After the pinned commit (Tau Ceti main at c1e702b): `Matrix.natCard_ker_smulVecHom`,
  `Matrix.infinite_ker_smulVecHom`, `Matrix.finite_ker_smulVecHom_iff`
  (`TauCeti/Topology/Instances/AddCircle/Torus.lean`): for a square integer matrix `B`, the kernel
  of `x ↦ B x` on `ι → AddCircle p`, `p ≠ 0`, has `Nat.card` `|det B|`, is infinite iff
  `det B = 0`; `TauCeti.toralEndomorphism`, `TauCeti.toralEndomorphism_apply`,
  `TauCeti.toralEndomorphism_mul` (`TauCeti/Dynamics/Ergodic/ToralEndomorphism.lean`).

### From TauCetiRoadmap.ClassicalErgodicTheory

- §0.3 `toralEndomorphism {d : ℕ} (A : Matrix (Fin d) (Fin d) ℤ)`, copied verbatim.

## References

- [BRW] M. Baake, J. A. G. Roberts and A. Weiss, *Periodic orbits of linear endomorphisms on the
  2-torus and its lattices*, arXiv:0808.3489v1 (2008).
- [LSV] D. Lind, K. Schmidt and E. Verbitskiy, *Homoclinic points, atoral polynomials, and
  periodic points of algebraic `ℤ^d`-actions*, arXiv:1108.4989.
