# Roadmap: the rigid body and the Euler top

**Summary.** This roadmap treats the classical dynamics of a rigid body turning about a fixed
point, written in body principal axes: Euler's equations for the angular velocity and, for a
heavy body, Poisson's equation for the vertical as seen from the body. The moments of inertia
are positive throughout. It proves the following.

- The Euler–Poisson equations have exactly one solution on the whole time axis through every
  initial state, and the energy, the vertical component of the angular momentum and the length
  of the vertical are constant along every solution. Kovalevskaya's quartic integral is constant
  for moments in the ratio `2 : 2 : 1` with the centre of mass in the equatorial plane.
- For the free body, a steady rotation about a principal axis whose moment is strictly the
  largest or strictly the smallest is Lyapunov stable. About the middle axis of three distinct
  moments the linearization has a positive eigenvalue and a rotation with nonzero angular
  velocity is unstable (the tennis-racket or Dzhanibekov instability). About an axis whose
  moment equals another, a rotation with nonzero angular velocity is stable exactly when all
  three moments are equal. Together these settle the stability of every steady rotation.
- For moments `I₀ > I₁ > I₂`, energy `h` and squared angular momentum `m`, every solution with
  `2h I₁ < m < 2h I₀` is a time shift of Jacobi's solution in `sn`, `cn`, `dn`, and its least
  period is `4K(k)/r` with an explicit modulus `k` and rate `r`; the same holds for
  `2h I₂ < m < 2h I₁` with the axes `0` and `2` exchanged. The solutions with `m = 2h I₁`, other
  than the steady rotations about the middle axis, are explicit in `tanh` and `sech` and connect
  the two opposite rotations about the middle axis.
- The upright spinning Lagrange top with moments `A, A, C`, spin `Ω` and gravity constant `a`
  is Lyapunov stable when `C² Ω² > 4 A a` and unstable when `C² Ω² < 4 A a` (Maievski's
  criterion).

The roadmap builds on Tau Ceti's real Jacobian elliptic functions and complete elliptic integral,
the real-variable side of the theory whose complex-variable side is
[SpecialFunctionsJacobiElliptic](../SpecialFunctionsJacobiElliptic/README.md), and on
LyapunovStabilityOfODEs for the notion of Lyapunov stability, Lyapunov's stability theorem and
instability from the linearization. The pendulum, the other classical mechanical system solved by
Jacobi's functions, is [EllipticIntegrals](../EllipticIntegrals/README.md) 7.7.

## How to read the build

Layer 1 sets up the Euler–Poisson field and proves well-posedness with the classical integrals,
and Kovalevskaya's integral. Layer 2 settles the Lyapunov stability of
the steady rotations of the free body. Layer 3 solves the free body by Jacobi's functions and
describes the separatrix. Layer 4 proves Maievski's criterion for the sleeping top. Layers 2, 3
and 4 use Layer 1 and are independent of one another.

## Conventions

- Vectors are Mathlib's `Fin 3 → ℝ` with `crossProduct`; `I * ω` is the pointwise product. The
  norm is Mathlib's supremum norm, and `dist` is its distance.
- `I : Fin 3 → ℝ` are the principal moments, `ω` the angular velocity in body axes, `γ` the unit
  upward vertical in body axes, and `c = M g χ` with `χ` the centre of mass in body axes (a
  free body has `c = 0`). The Euler–Poisson equations are `I ω' = (I ω) × ω + γ × c` and
  `γ' = γ × ω` (`eulerPoissonField`); Euler's equations are `I ω' = (I ω) × ω` (`eulerField`).
  Both are solved for the derivative componentwise, `ω' i = (…) i / I i`.
- `rotationalEnergy I ω = ½ ∑ I i ω i²` is the energy `h`, and
  `angularMomentumSq I ω = ∑ (I i ω i)²` is the squared angular momentum `m`. Every `ω` satisfies
  `2h min I ≤ m ≤ 2h max I`.
- The heavy body's energy is `heavyTopEnergy I c (ω, γ) = h + ⟪c, γ⟫`, and its vertical
  momentum is `verticalMomentum I (ω, γ) = ⟪I ω, γ⟫`.
- `e_i = Pi.single i 1`. A steady rotation is `Pi.single i Ω`.
- `TauCeti.Real.jacobiSn k`, `jacobiCn k`, `jacobiDn k` take the modulus `k` (with `k² < 1`) as
  first argument, with `sn′ = cn dn`, `cn′ = −sn dn`, `dn′ = −k² sn cn`; `TauCeti.Real.legendreK k`
  is the quarter period `K(k)`.
- Lyapunov stability and forward solutions are those of LyapunovStabilityOfODEs 1.1–1.2,
  copied verbatim (2.0): from every point near the equilibrium there is a forward solution, and
  every forward solution from such a point stays near it.

## Layer 1: the Euler–Poisson equations

### 1.1 Well-posedness and the classical integrals

Prove `existsUnique_eulerPoisson`: let `I i > 0` for all `i`, and let `c` be arbitrary. For every
initial state `(ω₀, γ₀)` there is exactly one `x : ℝ → (Fin 3 → ℝ) × (Fin 3 → ℝ)` with
`x 0 = (ω₀, γ₀)` and `HasDerivAt x (eulerPoissonField I c (x t)) t` for every `t`. Along every
such solution on `ℝ`, `heavyTopEnergy I c`, `verticalMomentum I` and `∑ i, γ i²` are constant.

Route. *Integrals.* Write `L = I * ω`, so that `L' = L × ω + γ × c`. The derivative of `h` along
the field is `⟪L', ω⟫ = ⟪L × ω, ω⟫ + ⟪γ × c, ω⟫ = ⟪γ × c, ω⟫`, and that of `⟪c, γ⟫` is
`⟪c, γ × ω⟫`; the two triple products cancel. The derivative of `⟪L, γ⟫` is
`⟪L × ω + γ × c, γ⟫ + ⟪L, γ × ω⟫ = ⟪L × ω, γ⟫ + ⟪L, γ × ω⟫ = 0`. The derivative of `|γ|²` is
`2 ⟪γ, γ × ω⟫ = 0` (Mathlib
`dot_self_cross`, `dot_cross_self`, `cross_anticomm` and the cyclic triple product
`triple_product_permutation`). A function on `ℝ` with zero derivative is constant
(`is_const_of_deriv_eq_zero`). *Uniqueness.* The field is a polynomial map, hence `C¹` and
Lipschitz on every bounded set; two solutions with the same initial state agree on every bounded
time interval (`ODE_solution_unique_of_mem_Icc` on a ball containing both), hence everywhere.
*Existence.* Picard–Lindelöf (`IsPicardLindelof.exists_forall_hasDerivWithinAt_Icc_eq` on a
ball) gives a local solution whose existence time depends only on the radius of the ball and on
the bound and Lipschitz constant of the field there. Along a local solution `|γ|² = |γ₀|²`, and
`h = heavyTopEnergy − ⟪c, γ⟫ ≤ heavyTopEnergy I c (ω₀, γ₀) + |c| |γ₀|`, so `ω` stays in a fixed
bounded set; with a ball containing all these states, local solutions of uniform length glue, by
uniqueness, into one solution on `ℝ` in both time directions.

**Checks.**
- `c = 0`, `ω₀ = Ω e_i`, any `γ₀`: `ω` is constant and `γ' = γ × Ω e_i` rotates `γ` about
  `e_i` with angular speed `|Ω|`; `|γ|²` and `⟪I ω, γ⟫ = I i Ω γ i` are constant.
- With gravity the length of the angular momentum is not an integral: for `I = (1, 1, 1)`,
  `c = e₀`, `ω = 0`, `γ = e₁`, the field gives `ω′ = γ × c = −e₂ ≠ 0`, so `|ω|²` is `0` at
  `t = 0` and positive for small `t ≠ 0`.

*Needs:* Mathlib `crossProduct`, `dot_self_cross`, `dot_cross_self`, `cross_anticomm`,
`triple_product_permutation`, `is_const_of_deriv_eq_zero`, `ODE_solution_unique_of_mem_Icc`,
`IsPicardLindelof`. (Proved here.)

### 1.2 Kovalevskaya's integral

Prove `kovalevskayaIntegral_eq`: let `C > 0` and `c₀` be real. Along every solution on `ℝ` of
`eulerPoissonField ![2 * C, 2 * C, C] ![c₀, 0, 0]` the quantity
`kovalevskayaIntegral C c₀ (ω, γ) = (ω₀² − ω₁² − (c₀/C) γ₀)² + (2 ω₀ ω₁ − (c₀/C) γ₁)²`, which
is `|(ω₀ + i ω₁)² − (c₀/C)(γ₀ + i γ₁)|²`, is constant.

Route. Write `z = ω₀ + i ω₁`,
`g = γ₀ + i γ₁` and `κ = c₀/C`. The field gives `2C ω₀′ = C ω₁ ω₂`, `2C ω₁′ = −C ω₀ ω₂ + c₀ γ₂`,
`γ₀′ = γ₁ ω₂ − γ₂ ω₁`, `γ₁′ = γ₂ ω₀ − γ₀ ω₂`, so `z′ = −(i/2) ω₂ z + (i/2) κ γ₂` and
`g′ = −i ω₂ g + i γ₂ z`. Hence
`(z² − κ g)′ = −i ω₂ z² + i κ γ₂ z + i κ ω₂ g − i κ γ₂ z = −i ω₂ (z² − κ g)`, and
`|z² − κ g|²` has derivative `2 Re((z² − κ g)‾ · (−i ω₂)(z² − κ g)) = 0`.
In the real form of the statement this is a polynomial identity in the six variables.
(Kowalevski 1889; Whittaker, §74, pp. 164–166, in Euler angles.)

**Checks.**
- The signs matter: with `+ (c₀/C) γ₀` and `+ (c₀/C) γ₁` in place of the minus signs, the
  derivative along the field is `4 c₀ γ₂ (C ω₁ (ω₀² + ω₁²) − c₀ γ₀ ω₁ + c₀ γ₁ ω₀)/C²`, not
  identically zero. So does the position of the centre of mass: with `c = ![0, c₀, 0]` the
  quantity is not an integral.
- The ratio `2 : 2 : 1` matters: for the moments `(1, 1, 1)`, `c = (1, 0, 0)`, and the
  quantity `kovalevskayaIntegral 1 1` at the state `ω = (1, 1, 1)`, `γ = (0, 0, 1)`: its value is
  `(1 − 1 − 0)² + (2 − 0)² = 4`. Along that field `ω′ = γ × c = (0, 1, 0)` and
  `γ′ = γ × ω = (−1, 1, 0)`, so its derivative is
  `2 (0)(…) + 2 (2 ω₀ ω₁ − γ₁)(2 ω₀′ ω₁ + 2 ω₀ ω₁′ − γ₁′) = 2 · 2 · (0 + 2 − 1) = 4 ≠ 0`.

*Needs:* 1.1 (the field). (Proved here.)

### Examples

The free body (`c = 0`), whose length of angular momentum `|I ω|²` is a further integral (its
derivative is `2 ⟪L, L × ω⟫ = 0`); the Lagrange top `![A, A, C]`, `![0, 0, a]`, whose spin `ω₂`
is a further integral because the third component of its field is
`((A − A) ω₀ ω₁ + γ₀ · 0 − γ₁ · 0)/C = 0`; and the Kovalevskaya top `![2C, 2C, C]`,
`![c₀, 0, 0]`.

### Dependencies

Layer 1 uses Mathlib's cross product, the uniqueness and Picard–Lindelöf theorems for ODEs, and
the mean value theorem.

## Layer 2: stability of steady rotations

### 2.0 Lyapunov stability (copied)

`forwardSolutions f x` and `IsLyapunovStable f x₀` are copied verbatim from
LyapunovStabilityOfODEs 1.1 and 1.2: a forward solution from `x` is `γ` with `γ 0 = x` and
`IsIntegralCurveOn γ (fun _ ↦ f) (Ici 0)`, and `x₀` is Lyapunov stable when for every `ε > 0`
there is `δ > 0` such that from every `x` with `dist x x₀ < δ` there is a forward solution and
every forward solution from `x` stays at distance `< ε` from `x₀` for `t ≥ 0`.

### 2.1 The major and minor axes are stable

Prove `isLyapunovStable_eulerField_of_extreme`: let `I i > 0` for all `i`, and let `I i` be
strictly larger than both other moments, or strictly smaller than both. Then the steady rotation
`Pi.single i Ω` is Lyapunov stable for `eulerField I`, for every real `Ω`.

Route (energy–Casimir). Let `σ = 1` if `I i` is the largest moment and `σ = −1` if it is the
smallest, `D ω = 2 rotationalEnergy I ω` and `M ω = angularMomentumSq I ω`, and
`V ω = σ (I i D ω − M ω) + (M ω − I i² Ω²)²`. Since
`I i D − M = ∑_{j ≠ i} I j (I i − I j) ω j²`, the first term is a sum of nonnegative terms that
vanishes only when `ω j = 0` for `j ≠ i`; the second then forces `I i² ω i² = I i² Ω²`. So
`V ≥ 0`, `V (Ω e_i) = 0`, and on the ball of radius `r = 2|Ω|` (radius `1` if `Ω = 0`) the only
zero of `V` is `Ω e_i`: the other candidate `−Ω e_i` is at distance `2|Ω|`. `V` is a polynomial,
and its derivative along the field is `0` because `D` and `M` are integrals of Euler's equations
(`⟪L × ω, ω⟫ = 0` and `⟪L, L × ω⟫ = 0` with `L = I * ω`, as in 1.1 and the Examples of Layer 1). LyapunovStabilityOfODEs 3.1 applies, with `f = eulerField I`, which is
`C^∞` because it is polynomial in `ω` for fixed `I`. (Marsden, *Lectures on Mechanics*, §1.3,
pp. 10–11, and §1.5, p. 16, for the energy–Casimir method; proved here.)

**Checks.**
- `I = (5, 3, 2)`, `i = 0`, `Ω = 3/2`: `V` has gradient `0` at `Ω e₀` and Hessian with
  eigenvalues `11250, 12, 12`; its derivative along the field is the zero polynomial.
- `I = (7, 7, 2)`, `i = 2`: the moment `2` is strictly the smallest, so the theorem applies,
  although the body is symmetric; for `i = 0` it does not, and 2.3 applies.
- `Ω = 0`: the origin is stable for every positive `I`, since `M` is an integral.

*Needs:* 1.1; LyapunovStabilityOfODEs 1.2, 3.1. (Proved here.)

### 2.2 The middle axis is unstable

Prove `not_isLyapunovStable_eulerField_of_middle`: let `I > 0`, `I j < I i < I l` and `Ω ≠ 0`.
Then the derivative of `eulerField I` at `Ω e_i` has an eigenvector `v ≠ 0` with the positive
eigenvalue `|Ω| √((I l − I i)(I i − I j)/(I j I l))`, and `Ω e_i` is not Lyapunov stable.

Route. At `Ω e_i` the derivative sends `e_i` to `0` and acts on the plane of `e_j`, `e_l` by a
matrix with zero diagonal and off-diagonal entries `σ (I l − I i) Ω / I j` and
`σ (I i − I j) Ω / I l`, with one sign `σ = ±1` fixed by the orientation of `(i, j, l)`; their
product is `Ω² (I l − I i)(I i − I j)/(I j I l) > 0`, so the eigenvalues of this block are the
two real square roots `±μ`, and `μ` has an eigenvector in the plane. LyapunovStabilityOfODEs 5.3
with the matrix of the derivative (`fderiv ℝ (eulerField I) (Ω e_i) v = A *ᵥ v`) and the eigenvalue
`μ > 0` gives instability. (Marsden, *Lectures on Mechanics*, §1.3, pp. 10–11; proved here.)

**Checks.**
- `I = (5, 3, 2)`, `i = 1`, `Ω = 2`: the derivative at `2 e₁` is
  `[[0, 0, 2/5], [0, 0, 0], [2, 0, 0]]`, whose characteristic polynomial is
  `−λ (λ² − 4/5)`, and `μ = 2 √((5 − 3)(3 − 2)/(2 · 5)) = √(4/5)`.
- For each of the six orderings of the moments `2, 3, 5` and `Ω ∈ {2, −3}`, `det (J − μ) = 0`
  exactly with `μ = |Ω| √(1/5)`.

*Needs:* LyapunovStabilityOfODEs 5.3. (Proved here.)

### 2.3 An axis of a repeated moment

Prove `isLyapunovStable_eulerField_iff_of_eq`: let `I > 0`, `Ω ≠ 0`, and `I j = I i` for some
`j ≠ i`. Then `Pi.single i Ω` is Lyapunov stable for `eulerField I` if and only if all three
moments are equal.

With 2.1 and 2.2 this settles every case: for `Ω ≠ 0` the steady rotation `Ω e_i` is stable
exactly when `I i` is strictly the largest moment, strictly the smallest, or all three moments
are equal.

Route. *All equal:* `I * ω = I i • ω`, so the field is `0`; every forward solution is constant
on `[0, ∞)` (zero derivative within `Ici 0`), and stability is immediate. *Otherwise* the third
moment `I l` (`l ≠ i, j`) differs from `I i = I j = A`; write `B = I l`. For `ε ≠ 0`, the curve
with `ω l = ε`, `ω i = Ω cos (ν t)`, `ω j = ±Ω sin (ν t)` and `ν = (B − A) ε / A`, the sign fixed by
the orientation of `(i, j, l)`, solves Euler's equations (the equation for `ω l` has the factor
`I i − I j = 0`). It starts at distance `|ε|` from `Ω e_i` and at time `π/|ν|` reaches
`−Ω e_i + ε e_l`, at distance `2|Ω|`. So for `ε₀ = |Ω|` no `δ` works, and `Ω e_i` is not stable.
(The precession of a symmetric body; proved here.)

**Checks.**
- `I = (7, 7, 2)`, `i = 0`, `Ω = 1`, `ε = 1/10`: `ν = (2 − 7)/70 = −1/14`, and at `t = 14π` the
  first component is `cos π = −1`.
- `Ω ≠ 0` is needed: the origin is stable for every positive `I`, since `M` is an integral
  (2.1, Checks).
- `I = (7, 7, 2)`, `i = 2`: no other moment equals `2`, so 2.3 does not apply; 2.1 does.

*Needs:* LyapunovStabilityOfODEs 1.1, 1.2. (Proved here.)

### Examples

Rotations of a book (three distinct moments) about its three axes; the symmetric top
`I = (A, A, B)`, stable about its symmetry axis and unstable about the axes of the equal moments.

### Dependencies

Layer 2 uses 1.1 and LyapunovStabilityOfODEs 1.1, 1.2, 3.1 and 5.3.

## Layer 3: the explicit solution

Throughout this layer `0 < I 2 < I 1 < I 0`, and `h`, `m` are the energy and squared angular
momentum.

### 3.1 Jacobi's solution

The definitions are, with `k² = eulerModulusSq I h m`, `r = eulerRate I h m` and `k = √(k²)`,

    k² = (I₁ − I₂)(2h I₀ − m) / ((I₀ − I₁)(m − 2h I₂)),
    r  = √((I₀ − I₁)(m − 2h I₂) / (I₀ I₁ I₂)),
    eulerJacobi I h m s t = ( s √((m − 2h I₂)/(I₀ (I₀ − I₂))) dn(r t, k),
                             −s √((2h I₀ − m)/(I₁ (I₀ − I₁))) sn(r t, k),
                                √((2h I₀ − m)/(I₂ (I₀ − I₂))) cn(r t, k) ),
    eulerPeriod I h m = 4 K(k) / r.

Prove `eulerJacobi_solution`: if `2h I₁ < m < 2h I₀` and `s = 1` or `s = −1`, then
`0 ≤ k² < 1`, and for every `t` the curve `eulerJacobi I h m s` has derivative
`eulerField I (eulerJacobi I h m s t)` at `t`, energy `h` and squared angular momentum `m`.

Route. The hypotheses give `2h (I₀ − I₁) > 0`, so `h > 0`, and `m − 2h I₂ > 2h (I₁ − I₂) > 0`;
all radicands are positive, and `k² ≥ 0`. Further `k² < 1` is equivalent, after multiplying by the
positive `(I₀ − I₁)(m − 2h I₂)`, to `2h I₁ (I₀ − I₂) < m (I₀ − I₂)`. Write `a₀, a₁, a₂` for the
three amplitudes. With Tau Ceti's derivatives of `sn`, `cn`, `dn` and the chain rule, the three
components of Euler's equations reduce to `a₀ k² r = (I₁ − I₂) a₁ a₂ / I₀`,
`a₁ r = (I₀ − I₂) a₀ a₂ / I₁` and `a₂ r = (I₀ − I₁) a₀ a₁ / I₂` (using `s² = 1`); both sides of
each are positive and their squares agree as rational functions of `I, h, m`. The energy and
`m` follow from `cn² = 1 − sn²` and `dn² = 1 − k² sn²` (`TauCeti.Real.jacobiSn_sq_add_jacobiCn_sq`,
`TauCeti.Real.jacobiDn_sq_add_sq_mul_jacobiSn_sq`): `∑ I i a_i² (…)` is identically `2h`, and
likewise for `m`. (Whittaker, §69, pp. 144–147, for the angular-momentum components in `cn`,
`sn`, `dn`; proved here.)

**Checks.**
- `I = (5, 3, 2)`, `h = 7/2`, `m = 23`: `k² = 2/3`, `r² = 3/5`; the three residuals of Euler's
  equations vanish identically in `sn` after `cn² = 1 − sn²`, `dn² = 1 − k² sn²` for `s = ±1`,
  and do not vanish if the sign of the second component is flipped.
- `s` must be a sign: the third equation reads `a₂ r = s² (I₀ − I₁) a₀ a₁ / I₂`, which fails
  for `s = 2`, and the energy is `(s² I₀ a₀² dn² + …)/2`.

*Needs:* Tau Ceti `TauCeti.Real.hasDerivAt_jacobiSn`, `TauCeti.Real.hasDerivAt_jacobiCn`,
`TauCeti.Real.hasDerivAt_jacobiDn`, `TauCeti.Real.jacobiSn_sq_add_jacobiCn_sq`,
`TauCeti.Real.jacobiDn_sq_add_sq_mul_jacobiSn_sq`. (Proved here.)

### 3.2 Every rotating solution is Jacobi's

Prove `eq_eulerJacobi`: let `γ` solve Euler's equations on `ℝ`, with `h`, `m` its energy and
squared angular momentum at `0`.

- If `2h I₁ < m < 2h I₀`, there are `s = ±1` and `t₀` with `γ t = eulerJacobi I h m s (t − t₀)`
  for all `t`; `eulerPeriod I h m > 0`, `γ` has period `eulerPeriod I h m`, and every positive
  period of `γ` is at least `eulerPeriod I h m`.
- If `2h I₂ < m < 2h I₁`, the same holds with `eulerJacobi (I ∘ Fin.rev) h m s (t − t₀) ∘ Fin.rev`
  and `eulerPeriod (I ∘ Fin.rev) h m` (the axes `0` and `2` exchanged).

Route. *First regime.* By 1.1, `h` and `m` are constant along `γ`. Let `a₀, a₁, a₂` be as in
3.1. From `2h = ∑ I i γ i²` and `m = ∑ I i² γ i²` eliminate `γ 0`: the point
`(γ₁(0)/a₁, γ₂(0)/a₂)` lies on the unit circle, and `γ₀(0)² = a₀² dn²` at the corresponding
amplitude. Choose `φ` with `cos φ = γ₂(0)/a₂` and `sin φ = −γ₁(0)/(s a₁)`, where `s` is the sign
of `γ₀(0)` (nonzero, since `γ₀(0)² ≥ a₀² (1 − k²) > 0`); put `u₀ = F(φ, k)`, so that
`TauCeti.Real.jacobiAm k u₀ = φ` (`TauCeti.Real.jacobiAm_legendreF`), and `t₀ = −u₀/r`. Then
`eulerJacobi I h m s (· − t₀)` and `γ` agree at `0`, both solve Euler's equations on `ℝ` (3.1 and
time translation), and coincide by uniqueness (1.1). *Period.* `sn`, `cn` have period `4K` and
`dn` has period `2K` (`TauCeti.Real.jacobiSn_periodic`, `jacobiCn_periodic`, `jacobiDn_periodic`),
so `4K/r` is a period, positive by `TauCeti.Real.legendreK_pos`. If `T > 0` is a period of `γ`,
it is one of `sn(r ·, k)` since `a₁ > 0`; `sn` vanishes exactly at `2Kℤ` (`jacobiAm k u ∈ πℤ`
iff `u ∈ 2Kℤ`, by `TauCeti.Real.jacobiAm_add_two_mul_int_mul_legendreK` and strict monotonicity),
so `r T ∈ 2Kℤ`, and `r T = 2K` is excluded because `sn(K + 2K) = −1 ≠ 1 = sn K`
(`TauCeti.Real.jacobiSn_antiperiodic`, `TauCeti.Real.jacobiSn_legendreK`). *Second regime.*
With `J = I ∘ Fin.rev`, so `J₀ < J₁ < J₂`, the radicands of `eulerJacobi J h m s` and `r`, `k²`
are again positive and `k² < 1` is `m < 2h J₁`; the three identities of 3.1 hold with the signs
that this order gives, and the curve `t ↦ eulerJacobi J h m s t ∘ Fin.rev` solves Euler's
equations for `I`, with energy `h` and squared momentum `m`. The rest is as in the first regime.
(Whittaker, §69, pp. 144–147; proved here.)

**Checks.**
- `I = (5, 3, 2)`, `h = 7/2`, `m = 17`: for `s = ±1` the curve
  `eulerJacobi (2, 3, 5) (7/2) 17 s t ∘ Fin.rev` solves Euler's equations for `I`, with `k² = 1/3`
  and `r² = 3/5` of the reversed moments (the residuals vanish identically in `sn` after
  `cn² = 1 − sn²`, `dn² = 1 − k² sn²`); the same expression with the time reversed does not.
- The strict inequalities are needed: at `m = 2h I₀` the solution is the steady rotation about
  axis `0`, which has every positive period; at `m = 2h I₁` the solution is either a steady
  rotation or on the separatrix (3.3), and neither is periodic with a least period.

*Needs:* 1.1, 3.1; Tau Ceti `TauCeti.Real.jacobiAm_legendreF`,
`TauCeti.Real.jacobiAm_add_two_mul_int_mul_legendreK`, `TauCeti.Real.strictMono_jacobiAm`,
`TauCeti.Real.jacobiSn_periodic`, `TauCeti.Real.jacobiCn_periodic`,
`TauCeti.Real.jacobiDn_periodic`, `TauCeti.Real.jacobiSn_antiperiodic`,
`TauCeti.Real.jacobiSn_legendreK`, `TauCeti.Real.legendreK_pos`. (Proved here.)

### 3.3 The separatrix

With `ρ = √(2h (I₀ − I₁)(I₁ − I₂)/(I₀ I₁ I₂))`, `eulerSeparatrix I h s₀ s₂ t` is

    ( s₀ √(2h (I₁ − I₂)/(I₀ (I₀ − I₂))) / cosh (ρ t),
      −s₀ s₂ √(2h/I₁) tanh (ρ t),
      s₂ √(2h (I₀ − I₁)/(I₂ (I₀ − I₂))) / cosh (ρ t) ).

Prove `eq_eulerSeparatrix`: let `γ` solve Euler's equations on `ℝ` with `m = 2h I₁` at `0`, and
`γ₀(0) ≠ 0` or `γ₂(0) ≠ 0`. Then there are signs `s₀`, `s₂` and `t₀` with
`γ t = eulerSeparatrix I h s₀ s₂ (t − t₀)` for all `t`; `γ` tends to `s₀ s₂ √(2h/I₁) e₁` as
`t → −∞` and to `−s₀ s₂ √(2h/I₁) e₁` as `t → +∞`.

Route. `m − 2h I₁ = I₀ (I₀ − I₁) γ₀² − I₂ (I₁ − I₂) γ₂² = 0`, so `γ₀(0)`, `γ₂(0)` are both nonzero
and `h > 0`. Take `s₀`, `s₂` their signs. Differentiating with `tanh′ = sech²` and
`sech′ = −tanh sech` shows that `eulerSeparatrix I h s₀ s₂` solves Euler's equations, the three
identities being those of 3.1 at `k = 1`, `m = 2h I₁`; its energy is `h` and its squared momentum
`2h I₁`. Since `2h = ∑ I i γ i²` with `γ₀ ≠ 0`, `I₁ γ₁(0)² < 2h`, so
`τ = −γ₁(0)/(s₀ s₂ √(2h/I₁)) ∈ (−1, 1)`; put `t₀ = −artanh(τ)/ρ`. The two remaining components at
`0` are then fixed in absolute value by `h`, `m` and in sign by `s₀`, `s₂`, so the curves agree at
`0`, and 1.1 gives equality. The limits follow from `tanh → ±1` and `sech → 0` at `±∞`.
(Proved here.)

**Checks.**
- `I = (5, 3, 2)`, `h = 7/2`, so `m = 21`: for each of the four sign pairs the residuals of
  Euler's equations vanish identically in `t`, the energy is `7/2` and `m = 21`; with the middle
  sign `+s₀ s₂` instead of `−s₀ s₂` they do not.
- The solution connects the two opposite middle-axis rotations; it is heteroclinic, not
  homoclinic.
- The hypothesis `γ₀(0) ≠ 0` or `γ₂(0) ≠ 0` is needed: the steady rotations `±√(2h/I₁) e₁`
  also have `m = 2h I₁`.

*Needs:* 1.1, 3.1; Mathlib `Real.tanh_eq_sinh_div_cosh`, `Real.hasDerivAt_sinh`,
`Real.hasDerivAt_cosh`, `Real.tendsto_exp_atTop`. (Proved here.)

### Examples

A book thrown spinning about its middle axis: its angular velocity starts near `Ω e₁` but not on
the line of `e₁`, so its level lies near the separatrix level `m = 2h I₁`, and by 3.2 or 3.3 the
component along the middle axis changes sign.

### Dependencies

Layer 3 uses 1.1 and Tau Ceti's real Jacobian functions, amplitude and `legendreK`.

## Layer 4: the sleeping top

The Lagrange top has moments `![A, A, C]` with `A, C > 0` and `c = ![0, 0, a]`, `a = M g ℓ`
(`a > 0` when the centre of mass lies above the fixed point in the upright position). The upright
spinning state is `x₀ = (Ω e₂, e₂)`, an equilibrium of the Euler–Poisson field.

### 4.1 Stability above the threshold

Prove `isLyapunovStable_sleepingTop`: if `4 A a < C² Ω²`, then `x₀` is Lyapunov stable for
`eulerPoissonField ![A, A, C] ![0, 0, a]`.

Route (energy–Casimir). Let `H`, `J`, `G` be the energy, vertical momentum and `|γ|²` (1.1), and
`ω 2` the spin, also an integral because the third component of the field is `0` (Examples of
Layer 1). Since the discriminant `C² Ω² − 4 A a` is positive, there is `λ₁`
with `A λ₁² + C Ω λ₁ + a < 0` (take `λ₁ = −C Ω/(2A)`). Put `λ₂ = −(a + λ₁ C Ω)/2`,
`λ₃ = −C (Ω + λ₁)`, a constant `K > 0`, and

    V = H + λ₁ J + λ₂ G + λ₃ ω₂ + K ((ω₂ − Ω)² + (J − C Ω)² + (G − 1)²) − const,

the constant making `V x₀ = 0`. `V` is a polynomial whose derivative along the field is `0`
(1.1 and the spin), its gradient at `x₀` is `0` by the choice of `λ₂`, `λ₃`, and its Hessian at `x₀`
splits into the two transverse blocks in `(ω_i, γ_i)`, `i = 0, 1`, each
`[[A, λ₁ A], [λ₁ A, 2 λ₂]]`, positive definite because `2 λ₂ − λ₁² A = −(A λ₁² + C Ω λ₁ + a) > 0`,
and the block in `(ω₂, γ₂)`, positive definite for `K` large. So `x₀` is a strict local minimum
with positive definite Hessian, `V > 0` on a punctured ball, and LyapunovStabilityOfODEs 3.1
applies (the field is polynomial). (Whittaker, §85 (iv), pp. 206–207, for the linearized
criterion; Marsden, *Lectures on Mechanics*, §10.1, pp. 193–194, for the threshold; the
nonlinear statement is proved here.)

**Checks.**
- `(A, C, a, Ω) = (1, 1, 1, 3)`: `λ₁ = −3/2`, `A λ₁² + C Ω λ₁ + a = 9/4 − 9/2 + 1 = −5/4`; with
  `K = 100` the gradient of `V` at `x₀` is `0` and its derivative along the field is the zero
  polynomial.
- `a < 0` (centre of mass below the fixed point) satisfies the hypothesis for every `Ω`,
  including `Ω = 0`: the hanging top is stable.
- In the same example `λ₂ = −(1 − 9/2)/2 = 7/4`, and each transverse block
  `[[1, −3/2], [−3/2, 7/2]]` has determinant `7/2 − 9/4 = 5/4 > 0`.

*Needs:* 1.1; LyapunovStabilityOfODEs 1.2, 3.1; Mathlib `Matrix.PosDef`. (Proved here.)

### 4.2 Instability below the threshold

Prove `not_isLyapunovStable_sleepingTop`: if `C² Ω² < 4 A a`, then `x₀` is not Lyapunov stable.

Route. The characteristic polynomial of the derivative of the field at `x₀`, a `6 × 6` matrix, is
`λ² (A² λ⁴ + ((2A² − 2AC + C²) Ω² − 2Aa) λ² + ((A − C) Ω² + a)²) / A²`, which vanishes at
`μ = (√(4Aa − C²Ω²) + i (C − 2A) Ω)/(2A)`, whose real part is positive. Transport the field and
`x₀` to `Fin 3 ⊕ Fin 3 → ℝ` by `LinearEquiv.sumArrowLequivProdArrow`, an isometry for the
supremum norms, which preserves forward solutions and Lyapunov stability; there
LyapunovStabilityOfODEs 5.3 gives instability. (Whittaker, §85 (iv), pp. 206–207, for the
linearized equations; proved here.)

**Checks.**
- `(A, C, a, Ω) = (1, 1, 1, 1)`: the nonzero eigenvalues are `±√3/2 ± i/2`.
- `Ω = 0`, `a > 0`: the inverted body; the eigenvalues are `0, 0, ±√(a/A), ±√(a/A)`.
- `(A, C, a, Ω) = (1, 1, 1, 3)`, above the threshold: all eigenvalues are purely imaginary
  (`±i √(7/2 ± 3√5/2)`) or zero.

*Needs:* 1.1; LyapunovStabilityOfODEs 1.2, 5.3; Mathlib `LinearEquiv.sumArrowLequivProdArrow`.
(Proved here.)

### Examples

A top with `a > 0` spinning upright: it sleeps when `|Ω| > 2√(A a)/C` and not when
`|Ω| < 2√(A a)/C`.

### Dependencies

Layer 4 uses 1.1 and LyapunovStabilityOfODEs 1.2, 3.1 and 5.3.

## Scope and ownership

The roadmap is complete when the ten theorems above are proved: 1.1–1.2, 2.1–2.3, 3.1–3.3,
4.1–4.2, with the hypotheses stated there (positive moments throughout; `0 < I₂ < I₁ < I₀` in
Layer 3; `A, C > 0` in Layer 4).

**Inputs, not targets.**
- The real Jacobian functions `TauCeti.Real.jacobiSn`, `jacobiCn`, `jacobiDn` with derivatives,
  periods and values at `K`, and `TauCeti.Real.legendreK` (Tau Ceti,
  `TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Basic.lean` and
  `EllipticIntegral/Legendre.lean`). Their extension to complex arguments, identified with them
  at real arguments, is SpecialFunctionsJacobiElliptic 3.4; this roadmap uses only real time.
- Lyapunov stability, Lyapunov's stability theorem and instability from the linearization:
  LyapunovStabilityOfODEs 1.1–1.2, 3.1 and 5.3, whose definitions are copied verbatim.
- The cross product and the uniqueness and existence theorems for ODEs (Mathlib).

**Bordering statements.** EllipticIntegrals 7.7 owns the pendulum. OneStepMethodsForODEs 6.2
uses the free rigid body in a Check (the implicit midpoint rule preserves its two quadratic
invariants). LieGroupoidsPoisson G4.6 has the Lie–Poisson structure on the dual of `so(3)` and
its leaves; the Hamiltonian, Lie–Poisson description of Euler's equations is not treated here.
SymplecticGeometry/IntegrableSystems owns the Liouville–Arnold theorem. Not treated here: the
attitude `R(t) ∈ SO(3)` and its reconstruction from `ω`, Euler angles, the Poinsot construction,
the general solution of the Lagrange and Kovalevskaya tops by quadratures, nonintegrability of
other heavy tops, and the complex-time (Kovalevskaya) analysis.

**Prior formalization.** Two public Lean 4 developments treat rigid bodies.

- [physlib](https://github.com/leanprover-community/physlib) (Apache-2.0, Lean 4.36.0; read at
  commit d7b2585 of `master`), `Physlib/ClassicalMechanics/RigidBody/`: a rigid body as a mass
  distribution, its mass, centre of mass and inertia tensor (`RigidBody.inertiaTensor`, symmetric,
  with the parallel-axis theorem), the angular momentum `I ω` of a given angular velocity, the
  angular velocity of a moving body, and the kinetic energy with its translational–rotational
  splitting. Euler's equations, steady rotations and the
  stability of the principal axes (`euler_equations`, `steady_rotation_conditions`,
  `intermediate_axis_instability`) appear only as `informal_lemma` entries, without Lean
  statements. No theorem of this roadmap is stated or proved there.
- [atlas-lean](https://github.com/facebookresearch/atlas-lean) (Apache-2.0 with a notice on use
  for training models; Lean 4.36.0; read at commit 841bf7f of `main`),
  `PhyslibExt/Mechanics/RigidMotionPorts.lean`, built on physlib's moving body with a general
  symmetric inertia matrix: Euler's equations as the body form of the angular momentum balance
  law (`Mechanics.RigidMotionPorts.deriv_comAngularMomentum_eq_iff_euler`); conservation of the
  rotational energy and of `|I ω|²` for torque-free motion on an open preconnected time set
  (`Mechanics.RigidMotionPorts.torqueFree_conserved`), the free-body integrals named in the
  Examples of Layer 1 and used in 2.1, which for that reason are not targets here; and the
  precession `(A cos νt, A sin νt, ω₃)` of an axisymmetric body as a
  solution of Euler's equations (`Mechanics.RigidMotionPorts.axisymmetricPrecession_euler`),
  which is the curve used in the route of 2.3. Its blueprint node "Global existence of
  torque-free rigid-body attitude motion" states global existence for `(ω, R)` in prose, with no
  Lean statement. Nothing there treats gravity, stability, the elliptic solution, the separatrix,
  Kovalevskaya's integral or the sleeping top.

An implementer may reuse or adapt these for 2.1 and 2.3;
the definitions here are written independently on `Fin 3 → ℝ` in principal axes.

## Exact supplier contracts

### From Mathlib

- `crossProduct` (`Mathlib/LinearAlgebra/CrossProduct.lean`), with `dot_self_cross`,
  `dot_cross_self`, `cross_anticomm`, `triple_product_permutation`: for 1.1, 1.2.
- `ODE_solution_unique_of_mem_Icc`, `IsPicardLindelof`
  (`Mathlib/Analysis/ODE/Gronwall.lean`, `Mathlib/Analysis/ODE/PicardLindelof.lean`): for 1.1.
- `is_const_of_deriv_eq_zero`: for 1.1.
- `LinearEquiv.sumArrowLequivProdArrow` (`Mathlib/LinearAlgebra/Pi.lean`): for 4.2.
- `Matrix.PosDef`: for 4.1.

### From Tau Ceti

All in `TauCeti/Analysis/SpecialFunctions/JacobiElliptic/Basic.lean`, for a modulus with
`k ^ 2 < 1` where stated, and `TauCeti/Analysis/SpecialFunctions/EllipticIntegral/Legendre.lean`:

- `TauCeti.Real.jacobiSn`, `TauCeti.Real.jacobiCn`, `TauCeti.Real.jacobiDn`,
  `TauCeti.Real.legendreK`: in the definitions of Layer 3.
- `TauCeti.Real.hasDerivAt_jacobiSn`, `TauCeti.Real.hasDerivAt_jacobiCn`,
  `TauCeti.Real.hasDerivAt_jacobiDn` (`k ^ 2 < 1`), `TauCeti.Real.jacobiSn_sq_add_jacobiCn_sq`,
  `TauCeti.Real.jacobiDn_sq_add_sq_mul_jacobiSn_sq` (`k ^ 2 ≤ 1`): for 3.1.
- `TauCeti.Real.jacobiAm_legendreF`, `TauCeti.Real.strictMono_jacobiAm`,
  `TauCeti.Real.jacobiAm_add_two_mul_int_mul_legendreK`, `TauCeti.Real.jacobiSn_periodic`,
  `TauCeti.Real.jacobiCn_periodic`, `TauCeti.Real.jacobiDn_periodic`,
  `TauCeti.Real.jacobiSn_antiperiodic`, `TauCeti.Real.jacobiSn_legendreK`,
  `TauCeti.Real.legendreK_pos` (`k ^ 2 < 1`): for 3.2.

### From TauCetiRoadmap.LyapunovStabilityOfODEs

- `forwardSolutions`, `IsLyapunovStable` (1.1, 1.2): copied verbatim.
- Lyapunov's stability theorem (3.1): `f` of class `C¹` on a finite-dimensional space,
  `r > 0`, `V` differentiable on `ball x₀ r`, `V x₀ = 0`, `V > 0` elsewhere on the ball,
  `fderiv ℝ V x (f x) ≤ 0` on the ball; for 2.1, 4.1.
- Instability from the linearization (5.3): `f : (n → ℝ) → n → ℝ` of class `C¹`,
  `fderiv ℝ f x₀ v = A *ᵥ v`, some `μ ∈ spectrum ℂ (A.map (algebraMap ℝ ℂ))` with `0 < μ.re`;
  for 2.2, 4.2.

## References

- S. Kowalevski, Sur le problème de la rotation d'un corps solide autour d'un point fixe,
  *Acta Mathematica* 12 (1889), 177–232.
- J. E. Marsden, *Lectures on Mechanics*, London Mathematical Society Lecture Note Series 174,
  Cambridge University Press, 1992; §1.3, pp. 5–11; §1.5, pp. 15–16; §10.1, pp. 193–194. Open at
  <http://www.cds.caltech.edu/~marsden/volume/LecturesOnMechanics/lom.pdf>.
- E. T. Whittaker, *A Treatise on the Analytical Dynamics of Particles and Rigid Bodies*, 2nd
  ed., Cambridge University Press, 1917; §§66–67; §69, pp. 144–147; §74, pp. 164–166; §85 (iv),
  pp. 206–207. Open at <https://archive.org/details/cu31924001080294>.
