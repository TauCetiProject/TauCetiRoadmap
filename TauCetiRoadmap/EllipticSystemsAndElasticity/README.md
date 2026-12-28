# Roadmap: elliptic systems and linear elasticity

**Summary.** Build the linear theory of second-order elliptic systems in divergence form,
`−∂_α(A^{αβ}_{ij} ∂_β u^j) + (lower order) = f_i` for `N` unknown functions of `d` variables, and
the linear elasticity models that are its main examples. Scalar equations satisfy a maximum
principle and De Giorgi–Nash–Moser regularity; systems do not, and the roadmap builds what replaces
them: the Legendre–Hadamard condition, Gårding's inequality and energy methods, Korn's inequalities,
perturbation from constant coefficients, and the explicit solutions that show where the theory
stops.

The headline theorems are these.

- **Gårding's inequality.** If the coefficients are uniformly continuous on a bounded open set `Ω`
  and satisfy the Legendre–Hadamard condition `A(ζ⊗η):(ζ⊗η) ≥ λ|ζ|²|η|²`, then for every `ε > 0`
  the energy form satisfies `B(u,u) ≥ (λ − ε)‖∇u‖²_{L²} − β‖u‖²_{L²}` on `H¹₀(Ω)^N`; for constant
  coefficients without lower-order terms it holds with `ε = β = 0` on every open set, and on a
  nonempty one the constant `λ` is optimal. The weak Dirichlet problem obeys the Fredholm
  alternative. Hadamard's theorem: at a `C¹` minimizer of `∫F(∇u)`, the Hessian `D²F(∇u(x))`
  satisfies the Legendre–Hadamard inequality with `λ = 0`.
- **Bogovskiĭ's operator.** On a bounded connected Lipschitz domain `Ω ⊆ ℝ^d` there is a linear
  operator `B` with `div Bf = f` for every `f` of mean zero, bounded from
  `W^{k,p}_0(Ω) ∩ L^p_0(Ω)` to `W^{k+1,p}_0(Ω)^d` for every `k ≥ 0` and `1 < p < ∞`.
  Consequences: Nečas' inequality `‖q − q_Ω‖_p ≤ C‖∇q‖_{W^{−1,p}}` and de Rham's theorem in
  `W^{−1,p}`.
- **Korn's inequalities.** `‖∇u‖_p ≤ C‖e(u)‖_p` on `W^{1,p}_0(Ω)^d` for every open `Ω`, where
  `e(u) = (∇u + ∇uᵀ)/2`, and `‖u‖_{W^{1,p}} ≤ C(‖u‖_p + ‖e(u)‖_p)` on bounded connected Lipschitz
  domains, for `1 < p < ∞`; the kernel of `e` is the rigid motions.
- **Linear elasticity.** The displacement, traction and mixed problems for an elasticity tensor
  that is positive definite on symmetric matrices are well posed, the traction problem exactly when
  the load annihilates the rigid motions; Betti's reciprocity theorem; Kelvin's fundamental solution
  of the Lamé system; linear Cosserat elasticity; plane elasticity and the Kolosov–Muskhelishvili
  representation.
- **Regularity and its limits.** Interior `H^{k+2}`, Schauder and `Lᵖ` estimates; `H²` up to the
  boundary for the Dirichlet and traction problems. De Giorgi's example: for `d ≥ 3` and an
  explicit `γ ∈ (1, d/2)`, the map `u(x) = x|x|^{−γ}` is an unbounded weak solution of a system
  with bounded measurable coefficients satisfying the Legendre condition. What survives: Meyers'
  higher integrability, and Hölder continuity of weak solutions in the plane.
- **The stationary Stokes system.** Weak solutions with their pressure in `Lᵖ`, the Stokeslet as
  the incompressible limit of Kelvin's solution, and interior regularity.

The roadmap rests on the [PDE](../PDE/README.md) roadmap, whose scalar energy method and
regularity theory it extends to systems and whose Lipschitz domains, functions vanishing on a
boundary part, Calderón–Zygmund and Mihlin–Hörmander theory, Gehring's lemma and Campanato spaces
it uses, and on Tau Ceti's Sobolev spaces, Lax–Milgram theorem, Fredholm theory and Morrey
embedding. From
[MixedAndNonconformingFiniteElements](../MixedAndNonconformingFiniteElements/README.md) it takes the
Babuška–Brezzi theorem with its a priori bounds; its own Bogovskiĭ operator implies that roadmap's
continuous inf-sup condition and extends it to all `p` and all orders.
[PseudodifferentialOperators](../PseudodifferentialOperators/README.md)' regularity for systems with
smooth coefficients is the smooth case of its interior regularity, and the Schrödinger operators
`∇*∇ + K` on vector bundles of [RiemannianGeometry](../RiemannianGeometry/README.md), read in a
chart, are its weakly coupled case `A = a ⊗ I_N`.

Layer 1 sets up the ellipticity conditions, Gårding's inequality and the weak Dirichlet problem.
Layer 2 builds Bogovskiĭ's operator and Layer 3 Nečas' inequality, de Rham's theorem and Korn's
inequalities. Layers 4 and 5 treat linear elasticity: the Lamé system, anisotropic and Cosserat
materials, and plane elasticity. Layers 6–8 prove interior regularity, `H²` regularity up to the
boundary and interior `Lᵖ` estimates. Layer 9 gives De Giorgi's counterexample, Meyers' theorem
and the planar Hölder theorem. Layer 10 treats the stationary Stokes system.

## Conventions

- **Space and unknowns.** `d ≥ 1` is the dimension, `E = ℝ^d` with Lebesgue measure; in Lean `E`
  is `EuclideanSpace ℝ ι` for a finite type `ι` of coordinates, and on domains with a boundary
  `ι = Fin (n + 1)`, `d = n + 1`, as in the PDE roadmap. An unknown is a map `u = (u^1, …, u^N)`
  into `ℝ^N`, `N ≥ 1`, indexed in Lean by a finite type `κ`; Latin indices `i, j, k` run over
  components and Greek indices `α, β` over coordinates, with summation over repeated indices.
  `∇u` is the `N × d` matrix `(∂_α u^i)`, and `ζ ⊗ η` is the rank-one matrix `(ζ_i η_α)`. Balls
  `B_R = B(x₀, R)` are open (`openBall`).
- **Sobolev spaces of maps.** `W^{1,p}(Ω)^N`, `W^{k,p}(Ω)^N`, `W^{1,p}_0(Ω)^N` and `W^{k,p}_0(Ω)^N`
  are families `κ → W1p volume Ω p`, `κ → Wkp volume Ω p k`, `κ → W1p0 volume Ω p` and
  `κ → Wkp0 volume Ω p k` of Tau Ceti's scalar spaces, normed by the sum of the component norms.
  Lean's product carries the sup norm, which is equivalent: bounds are written in Lean with explicit
  sums, and the dual norms `‖ℓ‖`, `‖f‖` of Lean statements are those of the sup norm.
  `H¹ = W^{1,2}`. `L^p_0(Ω)` is the space of `f ∈ L^p(Ω)` with `∫_Ω f = 0` on a set of finite
  measure, `q_Ω = ⨍_Ω q` the mean, and `W^{−1,p}(Ω)` the dual of `W^{1,p′}_0(Ω)`, `1/p + 1/p′ = 1`.
  The divergence of `v ∈ W^{1,p}(Ω)^d` is `div v = ∂_α v^α`. In Lean the gradient matrix, the value
  vector and the divergence are read pointwise from the weak gradients (`gradMatrix`, `valueVec`,
  `w1pDiv`), and `partialLp u α` is `∂_α u` as an element of `Lᵖ(Ω)`.
- **Coefficients.** `A^{αβ}_{ij}` is a real `(N d) × (N d)` matrix, in Lean
  `A : E → Matrix (κ × ι) (κ × ι) ℝ` with `A x (i, α) (j, β) = A^{αβ}_{ij}(x)`, acting on gradients
  by `A∇u : ∇v = A^{αβ}_{ij} ∂_β u^j ∂_α v^i`. No symmetry is assumed unless stated. Lower-order
  coefficients are `b^β_{ij}` and `c_{ij}`, in Lean `b : E → Matrix κ (κ × ι) ℝ` and
  `c : E → Matrix κ κ ℝ`. The energy form (`systemEnergyForm`) is
  `B(u, v) = ∫_Ω (A∇u : ∇v + b^β_{ij} ∂_β u^j v^i + c_{ij} u^j v^i)`, and `u` is a weak solution of
  `−∂_α(A^{αβ}_{ij}∂_β u^j) + b^β_{ij}∂_β u^j + c_{ij}u^j = f_i` when `B(u, v) = ⟨f, v⟩` for every
  `v ∈ H¹₀(Ω)^N`. Coefficients are measurable and bounded entrywise, `|A^{αβ}_{ij}| ≤ Λ`,
  `|b^β_{ij}|, |c_{ij}| ≤ M`; bounds are written inline, never wrapped in a predicate.
- **Ellipticity.** `A` satisfies the **Legendre condition** with constant `λ > 0` when
  `Aξ : ξ ≥ λ|ξ|²` for every `ξ ∈ ℝ^{N×d}`, and the **Legendre–Hadamard condition** when
  `A(ζ⊗η) : (ζ⊗η) ≥ λ|ζ|²|η|²` for every `ζ ∈ ℝ^N`, `η ∈ ℝ^d`; `|·|` is the Euclidean (Frobenius)
  norm. Both are written inline, the second as
  `λ (Σ_i ζ_i²)(Σ_α η_α²) ≤ Σ A^{αβ}_{ij} ζ_j η_β ζ_i η_α`. The **symbol** is the `N × N` matrix
  `A(η)_{ij} = A^{αβ}_{ij} η_α η_β`. For variable coefficients a condition holds at every point of
  the set named.
- **Elasticity.** For `N = d`, `e(u) = (∇u + ∇uᵀ)/2` is the strain (`strainLp` gives its entries in
  `Lᵖ`), and a **rigid motion** is a map `x ↦ a + Wx` with `a ∈ ℝ^d` and `Wᵀ = −W`. An elasticity
  tensor `C` (written `C_{iαjβ} = A^{αβ}_{ij}`) has the minor symmetries
  `C_{iαjβ} = C_{αijβ} = C_{iαβj}`; the major symmetry `C_{iαjβ} = C_{jβiα}` is stated when assumed.
  The isotropic tensor with Lamé constants `λ, μ` is `C S = λ (tr S) I + 2μ S`, and the Lamé
  operator (`lameOperator`) is `Lu = μΔu + (λ + μ)∇ div u`, so that `−div(C e(u)) = −Lu`.
- **Fourier transform.** Mathlib's `𝓕f(ξ) = ∫ e^{−2πi⟨x, ξ⟩} f(x) dx`, unitary on `L²`.
- **Boundary measure.** `H^{d−1}` is PDE §1.6's boundary measure, Mathlib's normalized Euclidean
  Hausdorff measure `μHE[d − 1]`.
- **Reused letters.** A few letters have a second meaning, fixed by the layer: `λ, μ` are also the
  Lamé constants of the isotropic tensor, whose ellipticity constants are then written out (such as
  `min(μ, λ + 2μ)`); `ν` is Poisson's ratio in Layers 4 and 5 and the viscosity in Layer 10; `Γ` is
  a boundary part in Layers 3 and 4 and Kelvin's matrix in §4.4 and §10.2; `κ` indexes the
  components in Lean and is Kolosov's constant in §5.2 and §5.3; `B` is the energy form, and also
  Bogovskiĭ's operator in Layers 2 and 3 and De Giorgi's matrix in §9.1, while `B_R` is a ball; `β`
  is also Gårding's constant in §1.3 and §1.4 and the inf-sup constant in Layer 2; `ω` is
  Bogovskiĭ's weight in Layer 2, `ω_d` the area of the unit sphere, a rotation vector in §3.3 and
  §5.1 and the vorticity in §10.3; `γ` is a multi-index in Layers 2 and 6, the Cosserat strain in
  §5.1 and De Giorgi's exponent in §9.1. Where `C` is an elasticity tensor, constants are written
  `K`.
- **Constants** depend only on the data listed with them, and are quantified before the functions.

## Layer 1: ellipticity and Gårding's inequality

### 1.1 The Legendre and Legendre–Hadamard conditions

Define both conditions as in the Conventions and the symbol `A(η)`. Prove:

- The Legendre condition with constant `λ` implies the Legendre–Hadamard condition with the same
  constant, since `|ζ⊗η| = |ζ||η|`. For `N = 1` or `d = 1` the two coincide, since every `1 × d`
  and every `N × 1` matrix has rank at most one.
- The Legendre–Hadamard condition with constant `λ` is equivalent to `ζ · A(η)ζ ≥ λ|ζ|²|η|²`, that
  is, to the symmetric part of the symbol being at least `λ|η|²` times the identity. In particular
  `A(η)` is invertible for `η ≠ 0`, with `‖A(η)^{−1}‖ ≤ (λ|η|²)^{−1}`.
- Both conditions depend only on the symmetric part `(A + Aᵀ)/2` of `A` as a matrix on `ℝ^{N×d}`.
- **Null Lagrangians.** If `T` is constant and `T^{αβ}_{ij} = −T^{βα}_{ij}`, then
  `T(ζ⊗η) : (ζ⊗η) = 0` and `∫_Ω T∇u : ∇v = 0` for `u ∈ H¹(Ω)^N` and `v ∈ H¹₀(Ω)^N`, because
  `∫ ∂_α f ∂_β g = ∫ ∂_β f ∂_α g` for `f ∈ H¹(Ω)` and `g ∈ H¹₀(Ω)` (both sides equal
  `−∫ f ∂_α∂_β g` for a test function `g`). So `A` and `A + T` define the same form on
  `H¹(Ω)^N × H¹₀(Ω)^N` and have the same Legendre–Hadamard constants, while their Legendre
  constants may differ: the Legendre–Hadamard condition is a property of the operator, the
  Legendre condition of the tensor that represents it. For a variable `T ∈ W^{1,∞}` the pointwise
  identity still holds, but the form of `T` is the first-order term
  `−∫ (∂_α T^{αβ}_{ij}) ∂_β u^j v^i`.
- **Change of variables.** If `Φ` is a `C¹` diffeomorphism and `u = v ∘ Φ`, the form of `A` in the
  variable `x` is the form of the tensor `A′ξ : ξ′ = |det DΦ|^{−1} A(ξ DΦ) : (ξ′ DΦ)` in the
  variable `y = Φ(x)`, evaluated at `x = Φ^{−1}(y)`. Since `(ζ⊗η)DΦ = ζ ⊗ (DΦᵀη)`, `A′` satisfies
  the Legendre–Hadamard condition with constant `λ σ_min(DΦ)² / |det DΦ|`, `σ_min` the least
  singular value, and Lipschitz coefficients stay Lipschitz under `C^{1,1}` changes of variables.
- **The isotropic tensor.** For `N = d` and `Aξ : ξ = λ(tr ξ)² + 2μ|(ξ + ξᵀ)/2|²`,
  `A(ζ⊗η) : (ζ⊗η) = (λ + μ)(ζ·η)² + μ|ζ|²|η|²` and `A(η) = μ|η|² I + (λ + μ) η ηᵀ`, with eigenvalues
  `μ|η|²` and `(λ + 2μ)|η|²`. So for `d ≥ 2`, `A` satisfies the Legendre–Hadamard condition exactly
  when `μ > 0` and `λ + 2μ > 0`, with best constant `min(μ, λ + 2μ)`, and it never satisfies the
  Legendre condition, since `Aξ : ξ = 0` for antisymmetric `ξ`. For `d = 1`, `Aξ : ξ = (λ + 2μ)ξ²`,
  and both conditions say `λ + 2μ > 0`.

**Checks.**

- The isotropic tensor and `Ãξ : ξ = μ|ξ|² + (λ + μ)(tr ξ)²` differ by `μ(ξ : ξᵀ − (tr ξ)²)`, a
  null Lagrangian (`T^{αβ}_{ij} = μ(δ_{iβ}δ_{jα} − δ_{iα}δ_{jβ})`), so they define the same form on
  `H¹₀`. For `μ > 0` and `λ + μ ≥ 0`, `Ã` satisfies the Legendre condition with constant `μ`, while
  for `d ≥ 2` the isotropic tensor satisfies none: the Legendre constant is not a property of the
  form.
- For `d = N = 2` and `Q_t(ξ) = |ξ|² + 2t det ξ`, `Q_t(ζ⊗η) = |ζ|²|η|²` for every `t`, while the
  eigenvalues of `Q_t` as a quadratic form on `ℝ^{2×2}` are `1 + t` and `1 − t` (each twice). So
  `Q_t` satisfies the Legendre–Hadamard condition with constant `1` for every `t` and the Legendre
  condition exactly for `|t| < 1`, with constant `1 − |t|`.
- At `η = e₁` the isotropic symbol is `diag(λ + 2μ, μ, …, μ)`: with `λ = −μ` it is `μ I`, positive,
  although `C I : I / |I|² = dλ + 2μ = (2 − d)μ` is not positive for `d ≥ 2`.

*Needs:* Mathlib's matrices (`Matrix.mulVec`, `dotProduct`); for the null Lagrangians: Tau Ceti's
weak derivatives and the density of test functions in `W1p0`; for the change of variables: Tau
Ceti's change of variables for `W1p` (`W1p.compL`).

### 1.2 Hadamard's necessary condition

Let `F : ℝ^{N×d} → ℝ` be `C²` and `u ∈ C¹(Ω; ℝ^N)` with `∫_K F(∇u) ≤ ∫_K F(∇u + ∇φ)` for every
`φ ∈ C_c^∞(Ω; ℝ^N)` and every compact `K ⊆ Ω` containing its support. Prove
(`hadamard_legendreHadamard`) that for every `x ∈ Ω`, `ζ ∈ ℝ^N` and `η ∈ ℝ^d`,
`D²F(∇u(x))(ζ⊗η, ζ⊗η) ≥ 0` (Giaquinta–Martinazzi, Chapter 3). Route: the second variation
`∫ D²F(∇u)(∇φ, ∇φ) ≥ 0`, then the test maps `φ_ε(y) = ε χ(y) sin(η · y / ε) ζ` with
`χ ∈ C_c^∞(Ω)`: `∇φ_ε = χ cos(η·y/ε) ζ⊗η + O(ε)`, and `cos²(η·y/ε) → 1/2` weakly, give
`∫ χ² D²F(∇u)(ζ⊗η, ζ⊗η) ≥ 0` for every `χ`. The one-variable case `d = 1` is Legendre's condition of
ClassicalCalculusOfVariations §2.2 (for curves in `ℝ^N`); the scalar case `N = 1` says that
`D²F(∇u(x))` is positive semidefinite.

**Checks.**

- For `Q_t` of §1.1 and any harmonic `u`, `∫ Q_t(∇u + ∇φ) − Q_t(∇u) = ∫|∇φ|²` for every
  `φ ∈ C_c^∞`: the cross terms are `2∫∇u : ∇φ = 0` and `2t∫cof(∇u) : ∇φ = 0` (Piola), and
  `∫ det ∇φ = 0`. So every harmonic map minimizes `∫Q_t(∇u)` for every `t`, also for `t > 1`, when
  `D²Q_t` fails the Legendre condition: the necessary condition is Legendre–Hadamard, not Legendre.
- `F(ξ) = det ξ` (`d = N = 2`) is a null Lagrangian: every `u` is a critical point, and
  `D²F(ζ⊗η, ζ⊗η) = 2 det(ζ⊗η) = 0`, so the condition holds with equality.

*Needs:* §1.1; Mathlib's second derivative and differentiation under the integral sign, and
Mathlib's Riemann–Lebesgue lemma (`tendsto_integral_exp_inner_smul_cocompact`) with
`cos² = (1 + cos 2·)/2`, for `cos²(η·y/ε) → 1/2` against `L¹` functions.

### 1.3 Gårding's inequality

Prove, for `u ∈ H¹₀(Ω)^N`:

- **Constant coefficients** (`garding_of_constant`). If `A` is constant and satisfies the
  Legendre–Hadamard condition with constant `λ`, then `∫_Ω A∇u : ∇u ≥ λ‖∇u‖²_{L²}` on every open
  `Ω ⊆ ℝ^d`. Route: extend `u` by zero, apply Plancherel componentwise and use that for
  `ζ = a + ib`, `Re(A(ξ)ζ · ζ̄) = A(ξ)a · a + A(ξ)b · b ≥ λ|ξ|²|ζ|²`. On a nonempty `Ω` the
  constant is optimal (`legendreHadamard_of_garding`): with `φ_k(x) = k^{−1}χ(x) cos(k η·x) ζ`,
  `∫A∇φ_k : ∇φ_k → ½∫χ² A(ζ⊗η):(ζ⊗η)` and `∫|∇φ_k|² → ½∫χ²|ζ|²|η|²`.
- **Uniformly continuous coefficients** (`exists_garding_of_uniformContinuousOn`). If `Ω` is
  bounded, `A` is uniformly continuous on `Ω` and satisfies the Legendre–Hadamard condition with
  constant `λ` there, and `b, c` are measurable and bounded by `M` as in the Conventions, then for
  every `ε > 0` there is `β` with `B(u, u) ≥ (λ − ε)‖∇u‖²_{L²} − β‖u‖²_{L²}` (Giaquinta–Martinazzi,
  Chapter 3; McLean, Theorem 4.6). Route: finitely many smooth cutoffs `χ_k` with `Σ_k χ_k² = 1` on
  `Ω` (bump functions `ψ_k` divided by `(Σ_j ψ_j²)^{1/2}`), each supported in a ball on which the
  oscillation of `A` is small, the constant-coefficient inequality for `χ_k u` with `A` frozen at a
  point of the ball, and absorption of the commutator and lower-order terms.
- **The Legendre condition** (`exists_garding_of_legendre`, which states it with some `β` depending
  on `λ`, `M`, `N` and `d`). If `A` is measurable, bounded, and satisfies the Legendre condition
  with constant `λ` almost everywhere, then `B(u, u) ≥ (λ/2)‖∇u‖²_{L²} − β‖u‖²_{L²}` with
  `β = ‖b‖²_∞/(2λ) + ‖c‖_∞`, where `‖b‖_∞` and `‖c‖_∞` are the essential suprema of the operator
  norms of `b(x) : ℝ^{N×d} → ℝ^N` and `c(x)`, for every `u ∈ H¹(Ω)^N`, not only on `H¹₀`. This is
  PDE §4.1's computation for systems.

**Checks.**

- `Q_t` of §1.1 defines the Dirichlet form `∫|∇u|²` on `H¹₀` for every `t`, as the
  constant-coefficient inequality with `λ = 1` requires, and the inequality fails on `H¹`: on
  `Ω = (0,1)²`, the antiholomorphic map `v_k = √k (cos kx₁, −sin kx₁) e^{−kx₂}/k` has
  `Q_t(∇v_k) = 2k(1 − t)e^{−2kx₂}`, so `B(v_k, v_k) = (1 − t)‖∇v_k‖²`, `‖∇v_k‖² = 1 − e^{−2k}` and
  `‖v_k‖² = (1 − e^{−2k})/(2k²)`. For `t ≥ 1`, `B(v_k, v_k) ≤ 0` while `‖∇v_k‖² → 1` and
  `‖v_k‖ → 0`, so no inequality `B(u,u) ≥ C₀‖∇u‖² − β‖u‖²` with `C₀ > 0` holds on `H¹((0,1)²)²`.
- For the isotropic tensor with `μ > 0`, `λ + 2μ > 0`, the constant-coefficient inequality gives
  `∫(λ(div u)² + 2μ|e(u)|²) ≥ min(μ, λ + 2μ)‖∇u‖²` on `H¹₀`; at `λ = −μ` it is `μ‖∇u‖²`, which
  matches `∫(μ|∇u|² + (λ + μ)(div u)²) = μ‖∇u‖²`.

*Needs:* §1.1; Mathlib's Plancherel theorem on `L²` and smooth bump functions (`ContDiffBump`);
Tau Ceti's `W1p0`, its density of test functions and its extension by zero (`W1p0.extendByZeroL`);
PDE §4.1 (the absorption of the lower-order terms).

### 1.4 The weak Dirichlet problem

Let `Ω` be bounded, `A`, `b`, `c` as in the second or third item of §1.3, and `H¹₀(Ω)^N` with
the Hilbert structure of the sum of the component inner products (Lean's product
`κ → W1p0 volume Ω 2` carries an equivalent norm, as in the Conventions). Prove:

- `B` is bounded on `H¹(Ω)^N`, with a bound depending only on `N`, `d`, `Λ` and `M`.
- **The coercive case.** If `B(u, u) ≥ C₀‖u‖²_{H¹}` on `H¹₀(Ω)^N`, then for every
  `ℓ ∈ (H¹₀(Ω)^N)*` there is exactly one `u ∈ H¹₀(Ω)^N` with `B(u, ·) = ℓ`, and
  `‖u‖ ≤ C₀^{−1}‖ℓ‖`, by Tau Ceti's `IsCoercive.solutionOfFunctional`. This holds for constant
  coefficients satisfying the Legendre–Hadamard condition with `b = 0` and `c` positive
  semidefinite, by §1.3 and Tau Ceti's zero-boundary Poincaré inequality
  (`W1p.norm_value_le_mul_norm_gradient_of_subset_ball`).
- **The Fredholm alternative** (`fredholm_compatibility_system`, which states the solvability
  criterion). `B(u, ·) = ℓ` is solvable in `H¹₀(Ω)^N` exactly when `ℓ(w) = 0` for every `w` in
  the adjoint kernel `{w : B(v, w) = 0 for all v}`; the kernel and the adjoint kernel have the
  same finite dimension.
  Route: PDE §4.3's route for systems, with Gårding's inequality of §1.3, the compact embedding
  `H¹₀(Ω) → L²(Ω)` (Tau Ceti's `W1p0.isCompactOperator_valueL`) componentwise, and Tau Ceti's
  `isFredholm_one_sub`.
- **Boundary data.** For `g ∈ H¹(Ω)^N`, the problem `u − g ∈ H¹₀(Ω)^N`, `B(u, ·) = ℓ` is the
  problem for `u − g` with `ℓ − B(g, ·)`.

**Checks.**

- PDE §4.3's resonance example on `(0, π)` transfers: for `−u″ − u = f` on `(0, π)` with `N`
  components and zero boundary values, the kernel is `{sin x · ζ : ζ ∈ ℝ^N}`, of dimension `N`, and
  `f = ζ₀` (constant) is solvable exactly when `ζ₀ = 0`, since `∫_0^π sin x = 2`.
- For `Q_t` with `t > 1` the Dirichlet problem is uniquely solvable on every bounded `Ω` (its form
  on `H¹₀` is the Dirichlet form), although `Q_t` fails the Legendre condition.

*Needs:* §1.3; Tau Ceti's `IsCoercive.solutionOfFunctional`, `W1p0.isCompactOperator_valueL`,
`isFredholm_one_sub` and the zero-boundary Poincaré inequality; PDE §4.3 (the route).

### Dependencies

PDE §4.1 and §4.3; Tau Ceti's Sobolev spaces with weak derivatives, the density of test functions,
extension by zero, changes of variables and the zero-boundary Poincaré inequality, Lax–Milgram and
Fredholm theory; Mathlib's matrices, second derivative, differentiation under the integral sign,
Riemann–Lebesgue lemma, Plancherel theorem and smooth bump functions.

## Layer 2: Bogovskiĭ's operator

### 2.1 The formula on star-shaped domains

Let `Ω ⊆ ℝ^d` be a bounded open set that is star-shaped with respect to every point of an open
ball `D` with `closure D ⊆ Ω`, and let `ω ∈ C_c^∞(D)`. For `f ∈ C_c^∞(Ω)` define
(`bogovskiiField`)

`B_ω f(x) = ∫_Ω f(y) (x − y) ∫_1^∞ ω(y + s(x − y)) s^{d−1} ds dy`,

which, after the substitution `r = s|x − y|`, is Bogovskiĭ's
`∫_Ω f(y) (x − y)|x − y|^{−d} ∫_{|x−y|}^∞ ω(y + r(x − y)/|x − y|) r^{d−1} dr dy` (Bogovskiĭ (1979);
Galdi, §III.3). Prove (Galdi, Lemma III.3.1):

- `B_ω f ∈ C_c^∞(Ω)^d`, and `B_ω f(x) = 0` unless `x` lies in the convex hull of `{y} ∪ supp ω`
  for some `y ∈ supp f`; this set is compact and contained in `Ω`, because `Ω` is star-shaped with
  respect to each point of `supp ω`.
- If `∫ ω = 1` and `∫ f = 0`, then `div B_ω f = f` (`bogovskiiField_div`, stated for smooth
  compactly supported `ω` and `f` on `ℝ^d`).
- **Derivatives commute into the weight.** Writing `y = x − z`,
  `∂_k B_ω f = B_ω(∂_k f) + B_{∂_k ω} f`, so `∂^γ B_ω f` is a sum of `B_{∂^{γ−γ′}ω}(∂^{γ′} f)` over
  `γ′ ≤ γ` with binomial coefficients.

**Checks.**

- `d = 1`, `Ω = (a, b)`: for `x > y` the kernel is `∫_x^∞ ω` and for `x < y` it is `−∫_{−∞}^x ω`, so
  for `∫ω = 1` and `∫f = 0`, `B_ω f(x) = ∫_a^x f`, independently of `ω`, and `(B_ω f)′ = f`.
- The mean-zero condition is necessary: `∫_Ω div v = 0` for every `v ∈ C_c^∞(Ω)^d`, so `f = 1` is
  not a divergence of a compactly supported field.

*Needs:* Mathlib's differentiation under the integral sign and convex hulls.

### 2.2 Estimates

With `Ω`, `D` as in §2.1, prove (`exists_bogovskiiField_wkp0`, which states the bound with an
unspecified constant) for every `ω ∈ C_c^∞(D)`, without normalization, every `k ≥ 0` and every
`1 < p < ∞` that `‖B_ω f‖_{W^{k+1,p}(Ω)} ≤ C‖f‖_{W^{k,p}(Ω)}` for `f ∈ C_c^∞(Ω)`, with `C`
depending on `d`, `k`, `p`, `ω` and the diameter of `Ω` (Galdi, §III.3). Route:

- `|B_ω f(x)| ≤ C ∫ k(x − y)|f(y)| dy` with `k(z) = |z|^{1−d}` for `|z| ≤ diam Ω` and `0` otherwise,
  an integrable kernel, so `‖B_ω f‖_p ≤ C‖k‖₁‖f‖_p` by Hölder's inequality for the splitting
  `k|f| = k^{1/p′} · k^{1/p}|f|` and Tonelli's theorem (Schur's test).
- **`L²`.** `‖∇B_ω f‖₂ ≤ C‖f‖₂`, by Durán's elementary proof through the Fourier transform
  (Durán (2012)). Every `ω ∈ C_c^∞(D)` is a linear combination of two weights of integral `1`, so
  the normalization of the source costs nothing.
- **Standard kernel.** Off the diagonal, `∂_{x_j}(B_ω f)_i(x) = ∫ K_{ij}(x, y) f(y) dy` with
  `K_{ij}(x, y) = ∂_{x_j}[(x_i − y_i) ∫_1^∞ ω(y + s(x − y)) s^{d−1} ds]`, which vanishes unless `x`
  lies in a fixed compact set and is smooth off the diagonal with
  `|K(x, y)| ≤ C|x − y|^{−d}` and `|∇_x K| + |∇_y K| ≤ C|x − y|^{−d−1}`. With a cutoff `χ` equal to
  `1` on `Ω` and supported in a dilate of `Ω` about the centre of `D` (still star-shaped with
  respect to `D`, so the `L²` bound applies there), `f ↦ ∂_j(B_ω(χf))_i` is a Calderón–Zygmund
  operator on `ℝ^d` in the sense of PDE §2.3, with kernel `K_{ij}(x, y)χ(y)`, and is bounded on
  `Lᵖ` for `1 < p < ∞` by PDE §2.3. This is an own route: Galdi proves the `Lᵖ` bound
  with the Calderón–Zygmund theorem for kernels of variable type instead.
- **Higher order.** By the commutation of §2.1, `‖∇^{k+1}B_ω f‖_p ≤ C‖f‖_{W^{k,p}}`.

By density, `B_ω` extends to a bounded operator from `W^{k,p}_0(Ω)` to `W^{k+1,p}_0(Ω)^d`, which
maps `W^{k,p}_0(Ω) ∩ L^p_0(Ω)` to fields with `div B_ω f = f` when `∫ω = 1`; the mean-zero test
functions are dense in `W^{k,p}_0(Ω) ∩ L^p_0(Ω)` (subtract `(∫ f_m)ψ` for a fixed `ψ` with
`∫ψ = 1`).

**Checks.**

- For `p = 2`, `k = 0` and `Ω` a ball, the estimate implies the inf-sup condition of
  MixedAndNonconformingFiniteElements §7.1 on that ball, with `β = C^{−1}`.
- In `d = 1`, with `∫ω = 1` and `∫f = 0`, `(B_ω f)′ = f` by the first Check of §2.1, so
  `‖(B_ω f)′‖_p = ‖f‖_p` in every `Lᵖ`, also for `p = 1` and `p = ∞`; the restriction to
  `1 < p < ∞` comes from the Calderón–Zygmund step, which is empty in `d = 1`.

*Needs:* §2.1; PDE §2.3 (`CalderonZygmundOperator.eLpNorm_le`); Mathlib's Fourier transform on
`L²`, Hölder's inequality (`integral_mul_le_Lp_mul_Lq_of_nonneg`) and Tonelli's theorem; Tau Ceti's
`Wkp0` and the density of test functions (`Wkp0.denseRange_ofTestFunctionₗ`).

### 2.3 Lipschitz domains

Prove (`exists_bogovskii_wkp0`, which states the operator on test functions, and
`exists_bogovskii_rightInverse`, which states for each `p` the case `k = 0` on `Lᵖ(Ω)`): on a
bounded connected Lipschitz domain `Ω ⊆ ℝ^d` there is a linear operator `B` from the mean-zero test
functions to `C_c^∞(Ω)^d` with `div Bf = f` and `‖Bf‖_{W^{k+1,p}} ≤ C_{k,p}‖f‖_{W^{k,p}}` for every
`k ≥ 0` and `1 < p < ∞`; so `B` extends to a bounded right inverse of the divergence from
`W^{k,p}_0(Ω) ∩ L^p_0(Ω)` to `W^{k+1,p}_0(Ω)^d`, the same operator for every `k` and `p` (Galdi,
§III.3). Route:

- A bounded Lipschitz domain is a finite union of pieces `Ω_l = Ω ∩ U_l`, `l = 1, …, m`, with
  open sets `U_l` covering `closure Ω`, each `Ω_l` star-shaped with respect to every point of a
  ball with closure in it (Galdi, §III.3), from the Lipschitz charts of PDE §1.6.
- On a connected `Ω`, every mean-zero `f ∈ C_c^∞(Ω)` decomposes linearly as `f = Σ f_l` with
  `f_l ∈ C_c^∞(Ω_l)`, `∫ f_l = 0` and `‖f_l‖_{W^{k,p}} ≤ C‖f‖_{W^{k,p}}`: multiply by smooth cutoffs
  `θ_l` with `Σ_l θ_l = 1` on `Ω` and `supp θ_l ⊆ U_l` (bump functions in the `U_l` divided by
  their sum), and correct the means by multiples of fixed bumps in
  the overlaps, along a chain of overlapping pieces.
- `Bf = Σ_l B_{ω_l} f_l` with the operators of §2.2. For `d = 1`, `Ω = (a, b)` and
  `Bf(x) = ∫_a^x f`, as in the first Check of §2.1.

MixedAndNonconformingFiniteElements §7.1 owns the surjectivity of the divergence onto `L²_0(Ω)`
with a bound, the continuous inf-sup condition (`exists_divergence_rightInverse`); the case
`p = 2`, `k = 0` here implies it, with a linear operator, and this section owns every `p` and `k`
and the explicit operator.

**Checks.**

- Connectedness is needed: on `Ω = Ω₁ ∪ Ω₂` with disjoint components,
  `f = 1_{Ω₁}/|Ω₁| − 1_{Ω₂}/|Ω₂|` has mean zero but `∫_{Ω₁} div v = 0` for every
  `v ∈ W^{1,p}_0(Ω)^d`, so `f ≠ div v`.
- `div B` is the identity on `L^p_0`, so `B` is injective and `div : W^{1,p}_0(Ω)^d → L^p_0(Ω)` is
  onto with the closed complement `range B` of its kernel.

*Needs:* §2.1, §2.2; PDE §1.6 (`IsLipschitzDomain`); Mathlib's smooth bump functions.

### Dependencies

PDE §1.6 and §2.3; Tau Ceti's Sobolev spaces `W1p0` and `Wkp0` with the density of test
functions; Mathlib's Fourier transform, differentiation under the integral sign, convex hulls,
Hölder's inequality, Tonelli's theorem and smooth bump functions.

## Layer 3: Nečas' inequality, de Rham's theorem and Korn's inequalities

Throughout this layer `1 < p < ∞`, `1/p + 1/p′ = 1`, and, except in §3.2, `Ω ⊆ ℝ^d` is a bounded
connected Lipschitz domain.

### 3.1 Nečas' inequality and de Rham's theorem

Prove:

- **Nečas' inequality** (`necas_inequality`). For `q ∈ Lᵖ(Ω)`,
  `‖q − q_Ω‖_p ≤ C sup{∫_Ω q div v : v ∈ W^{1,p′}_0(Ω)^d, Σ_α ‖∇v^α‖_{p′} ≤ 1}`, the right
  side being `C‖∇q‖_{W^{−1,p}}`. Route: for `g ∈ L^{p′}` with `‖g‖_{p′} ≤ 1`,
  `∫(q − q_Ω)g = ∫ q (g − g_Ω) = ∫ q div B(g − g_Ω)` with Bogovskiĭ's operator of §2.3 for `p′`
  (Nečas, Chapter 3; Galdi, §III.3), and the norming of `Lᵖ` by pairings with simple functions.
- The two-sided form `‖q‖_p ≤ C(‖q‖_{W^{−1,p}} + ‖∇q‖_{W^{−1,p}})`, where
  `‖q‖_{W^{−1,p}} = sup{∫ qφ : ‖φ‖_{W^{1,p′}_0} ≤ 1}`: test against a fixed `φ ∈ C_c^∞(Ω)` with
  `∫φ = 1` to bound `q_Ω = ∫ qφ − ∫(q − q_Ω)φ` (Amrouche–Girault (1994), Theorem 2.3 with
  `m = 0`).
- **De Rham's theorem in `W^{−1,p}`** (`exists_pressure_of_forall_div_eq_zero`). If
  `ℓ ∈ W^{−1,p}(Ω)^d` vanishes on every `v ∈ W^{1,p′}_0(Ω)^d` with `div v = 0`, there is exactly
  one `q ∈ L^p_0(Ω)` with `ℓ(v) = ∫_Ω q div v` for every `v`, that is `ℓ = −∇q`, and
  `‖q‖_p ≤ C‖ℓ‖`. Route: `g ↦ ℓ(B(g − g_Ω))` is a bounded functional on `L^{p′}(Ω)`, represented
  by BanachSpaceTheory §5.6 by some `q ∈ Lᵖ(Ω)`, of mean zero because the functional vanishes on
  constants; and `v − B(div v)` is divergence free, so `ℓ(v) = ℓ(B div v) = ∫ q div v`
  (Amrouche–Girault (1994), Lemma 2.7 with `m = 1`; Galdi, §III.5).

**Checks.**

- `d = 1`, `Ω = (0, 1)`, `p = 2`: as `v` ranges over `H¹₀(0, 1)`, `v′` ranges over all of
  `L²_0(0, 1)`, so with the norm `‖v′‖₂` on `H¹₀(0, 1)` the supremum is exactly `‖q − q_Ω‖₂` and
  `C = 1`.
- On two disjoint balls the inequality fails: `q = 1_{Ω₁} − 1_{Ω₂}·|Ω₁|/|Ω₂|` has `∫ q div v = 0`
  for every `v`, because `∫_{Ω_l} div v = 0` on each component, yet `q ≠ q_Ω = 0`.

*Needs:* §2.3; PDE §1.6 (the Lipschitz-domain predicate); BanachSpaceTheory §5.6 (the duality
`(L^{p′})* ≅ Lᵖ`); Tau Ceti's norming of `Lᵖ` by simple functions
(`MemLp.eLpNorm_le_of_forall_enorm_integral_mul_le`).

### 3.2 Korn's first inequality

Prove (`korn_first`, which states the inequality; the `p = 2` identity is in the README only): for
every open `Ω ⊆ ℝ^d` and `1 < p < ∞` there is `C = C(d, p)` with
`‖∇u‖_p ≤ C‖e(u)‖_p` for every `u ∈ W^{1,p}_0(Ω)^d`. Route: extend by zero and use test maps;
from `∂_j∂_k u_i = ∂_j e_{ik} + ∂_k e_{ij} − ∂_i e_{jk}`,
`∂_k u_i = e_{ik} + Σ_j (M_{jk} e_{ij} − M_{ji} e_{jk})`, where `M_{jm}` is the Fourier multiplier
`ξ_jξ_m/|ξ|²`, bounded on `Lᵖ` by the Mihlin–Hörmander theorem of PDE §2.3. For `p = 2` (Ciarlet,
§6.3; Oleinik–Shamaev–Yosifian, Chapter I) prove the identity
`‖∇u‖²₂ = 2‖e(u)‖²₂ − ‖div u‖²₂` on `H¹₀(Ω)^d` (from `∫ ∂_j u_i ∂_i u_j = ∫ (div u)²`, a null
Lagrangian of §1.1), so `C = √2`, with equality for divergence-free `u`; in `d = 1`,
`e(u) = u′` and `C = 1`.

**Checks.**

- For `p = 2` and `d ≥ 2` the constant `√2` is optimal: a divergence-free `u ∈ C_c^∞(ℝ²)²`, such as
  `u = (∂₂ψ, −∂₁ψ)` for a bump `ψ`, has `‖∇u‖² = 2‖e(u)‖²`.
- `p = ∞` is excluded: on the unit disc, `u = log|x| (x₂, −x₁)` has `|e(u)| = 1/√2` at every
  `x ≠ 0`, while the antisymmetric part of `∇u` is `(log|x| + 1/2)` times the rotation by `−π/2`,
  unbounded; multiplied by a cutoff equal to `1` near `0` it is a `W^{1,q}_0` map for every `q < ∞`
  with bounded strain and unbounded gradient.

*Needs:* §1.1 (the null Lagrangian); PDE §2.3 (the Mihlin–Hörmander theorem and the Riesz
transforms); Tau Ceti's `W1p0`, the density of test functions and extension by zero.

### 3.3 Rigid motions and Korn's second inequality

Prove:

- **Rigid motions** (`strainLp_eq_zero_iff`, which states the second sentence). The rigid motions
  form a space of dimension `d(d + 1)/2`. For a connected open `Ω` and `u ∈ W^{1,p}(Ω)^d`,
  `e(u) = 0` almost everywhere exactly when `u` agrees almost everywhere with a rigid motion:
  `∂_j∂_k u_i = 0` in the sense of distributions makes `u` affine, and `e(u) = 0` makes its linear
  part antisymmetric.
- **Korn's second inequality** (`korn_second`). `‖u‖_{W^{1,p}} ≤ C(‖u‖_p + ‖e(u)‖_p)` for
  `u ∈ W^{1,p}(Ω)^d`, also when `Ω` is not connected. Route: apply the two-sided Nečas inequality
  of §3.1 to `q = ∂_k u_i`, with `‖∂_k u_i‖_{W^{−1,p}} ≤ ‖u_i‖_p` and
  `‖∇∂_k u_i‖_{W^{−1,p}} ≤ C‖e(u)‖_p` by the identity of §3.2 (for `p = 2`: Ciarlet, §6.3;
  Nitsche (1981)). A bounded Lipschitz domain has finitely many components, each a bounded
  connected Lipschitz domain (each chart of PDE §1.6 meets one component, and finitely many charts
  cover the boundary), so the inequality on each component gives it on `Ω`.
- **Modulo rigid motions** (`korn_rigid`). `inf_r ‖u − r‖_{W^{1,p}} ≤ C‖e(u)‖_p`, the infimum over
  rigid motions `r`. Route: by contradiction, with Korn's second inequality and the compactness of
  `W^{1,p}(Ω) → Lᵖ(Ω)` of PDE §1.6.
- **Displacement on a boundary part** (`korn_vanishingOn`). For `Γ ⊆ ∂Ω` with
  `H^{d−1}(Γ) > 0`, `‖u‖_{W^{1,p}} ≤ C‖e(u)‖_p` on `W^{1,p}_Γ(Ω)^d` (PDE §1.8). Route: by
  contradiction as above; a rigid motion in `W^{1,p}_Γ(Ω)^d` has trace zero on `Γ`, and a nonzero
  rigid motion vanishes only on an affine subspace of dimension at most `d − 2` (the rank of a
  nonzero antisymmetric `W` is at least `2`), of zero `H^{d−1}` measure.

The identification of `{u ∈ Lᵖ(Ω)^d : e(u) ∈ Lᵖ}` with `W^{1,p}(Ω)^d`, which needs Lions' lemma
for distributions, is outside this roadmap; the inequalities are stated on `W^{1,p}(Ω)^d`.

**Checks.**

- `d = 3`: the rotation `r(x) = ω × (x − a)` with `ω ≠ 0` vanishes exactly on the line `a + ℝω`,
  which has zero surface measure. If `Γ` is contained in that line, `r ∈ W^{1,p}_Γ(Ω)^3`: since
  `|r| ≤ |ω| dist(·, Γ)`, the maps `r(1 − ψ(dist(·, Γ)/ε))`, with `ψ = 1` near `0`, vanish near `Γ`
  and tend to `r` in `W^{1,p}` as `ε → 0`. So a boundary part of zero surface measure need not
  remove the rigid motions; positivity of `H^{d−1}(Γ)` is sufficient, not necessary.
- The dimensions: `3` rigid motions in the plane (`(1, 0)`, `(0, 1)`, `(−x₂, x₁)`) and `6` in space.
- `u = (x₂, −x₁)` on the unit disc has `e(u) = 0` and `|∇u| = √2` everywhere, so
  `‖∇u‖_p = √2 π^{1/p} ≠ 0` and `‖∇u‖_p ≤ C‖e(u)‖_p` fails without the boundary condition or the
  quotient by rigid motions.

*Needs:* §3.1, §3.2; PDE §1.6 and §1.8 (the compactness of `W^{1,p}(Ω) → Lᵖ(Ω)`
`isCompactOperator_valueL_of_isLipschitzDomain`, the trace, and `w1pVanishingOnSubmodule`).

### Dependencies

§1.1 and §2.3; PDE §1.6, §1.8 and §2.3; BanachSpaceTheory §5.6; Tau Ceti's Sobolev spaces with the
density of test functions and extension by zero, and the norming of `Lᵖ` by simple functions.

## Layer 4: linear elasticity

Throughout this layer `N = d`, and `Ω ⊆ ℝ^d` is a bounded connected Lipschitz domain unless stated
otherwise.

### 4.1 Elasticity tensors

Define elasticity tensors with the minor symmetries, the major symmetry, and positive definiteness
on symmetric matrices with constant `c > 0`: `C S : S ≥ c|S|²` for `Sᵀ = S`. Prove:

- With the minor symmetries, `C ξ : ξ′ = C e(ξ) : e(ξ′)` with `e(ξ) = (ξ + ξᵀ)/2`, so
  `∫ C∇u : ∇v = ∫ C e(u) : e(v)`; positive definiteness on symmetric matrices with constant `c`
  implies the Legendre–Hadamard condition with constant `c/2`, since
  `|e(ζ⊗η)|² = (|ζ|²|η|² + (ζ·η)²)/2 ≥ |ζ|²|η|²/2`.
- **Isotropy.** For `d ≥ 2` the isotropic tensor is positive definite on symmetric matrices exactly
  when `μ > 0` and `dλ + 2μ > 0`, with best constant `min(2μ, dλ + 2μ)`, and satisfies the
  Legendre–Hadamard condition exactly when `μ > 0` and `λ + 2μ > 0` (§1.1); for `d = 1` both
  conditions say `λ + 2μ > 0`. In `d = 3`, with Poisson's ratio
  `ν = λ/(2(λ + μ))`, `μ > 0` and `λ + μ ≠ 0`, the first holds exactly when `−1 < ν < 1/2` and the
  second exactly when `ν < 1/2` or `ν > 1`.
- **Cubic symmetry** (`d = 3`). For
  `C S : S = C₁₁ Σ_i S_ii² + 2C₁₂ Σ_{i<j} S_ii S_jj + 4C₄₄ Σ_{i<j} S_ij²` the tensor is positive
  definite on symmetric matrices exactly when `C₁₁ − C₁₂ > 0`, `C₁₁ + 2C₁₂ > 0` and `C₄₄ > 0`: the
  diagonal block has eigenvalues `C₁₁ + 2C₁₂` (once) and `C₁₁ − C₁₂` (twice), and the off-diagonal
  entries contribute `2C₄₄` per unit of `|S|²`.

**Checks.**

- `d = 3`, `λ = −μ`: `λ + 2μ = μ > 0` but `3λ + 2μ = −μ < 0`; the tensor is strongly elliptic but
  not positive definite on symmetric matrices, and the dilation `S = I` has `C I : I = −3μ`.
- Isotropy is cubic symmetry with `C₁₁ = λ + 2μ`, `C₁₂ = λ`, `C₄₄ = μ`, and the cubic conditions
  become `2μ > 0`, `3λ + 2μ > 0`, `μ > 0`, the isotropic ones.

*Needs:* §1.1.

### 4.2 The displacement, traction and mixed problems

Let `C` be measurable with the minor symmetries, `|C_{iαjβ}| ≤ Λ`, and positive definite on
symmetric matrices with constant `c` almost everywhere, and `a(u, v) = ∫_Ω C e(u) : e(v)`, which by
the minor symmetries is the energy form `∫ C∇u : ∇v` of Layer 1 (`systemEnergyForm` with `A = C`).
Prove:

- **Displacement** (`existsUnique_displacement`). For `g ∈ H¹(Ω)^d` and `ℓ ∈ (H¹₀(Ω)^d)*` there is
  exactly one `u` with `u − g ∈ H¹₀(Ω)^d` and `a(u, v) = ℓ(v)` for `v ∈ H¹₀(Ω)^d`, by Korn's first
  inequality (§3.2), the zero-boundary Poincaré inequality and Lax–Milgram; on every bounded open
  `Ω`, without regularity.
- **Mixed** (`existsUnique_mixed`, which states it for the restrictions of `ℓ ∈ (H¹(Ω)^d)*`). For
  `Γ ⊆ ∂Ω` with `H^{d−1}(Γ) > 0` and `ℓ ∈ (H¹_Γ(Ω)^d)*` there is exactly one `u ∈ H¹_Γ(Ω)^d` with
  `a(u, ·) = ℓ`, by §3.3 and Lax–Milgram.
- **Traction** (`traction_solvable_iff`, which states the solvability criterion). For
  `ℓ ∈ (H¹(Ω)^d)*`, `a(u, ·) = ℓ` has a solution in `H¹(Ω)^d` exactly when `ℓ(r) = 0` for every
  rigid motion `r`, and then the solution is unique up to a rigid motion, with
  `inf_r ‖u − r‖_{H¹} ≤ K‖ℓ‖` (Ciarlet, Chapter 6). For a load
  `ℓ(v) = ∫_Ω f · v + ∫_{∂Ω} g · Tv dH^{d−1}`, `T` the trace of PDE §1.6, the condition says that
  the total force `∫_Ω f + ∫_{∂Ω} g` vanishes and that the total torque
  `∫_Ω (x_j f_i − x_i f_j) + ∫_{∂Ω} (x_j g_i − x_i g_j)` vanishes for every `i < j`.
- **Minimum energy.** With the major symmetry, the solution of each problem minimizes
  `½a(v, v) − ℓ(v)` over the admissible set, and only it does, up to a rigid motion in the traction
  case.
- **Strong ellipticity suffices for displacement data with constant coefficients.** If `C` is
  constant and satisfies the Legendre–Hadamard condition, the displacement problem is uniquely
  solvable on every bounded open set, by §1.3's constant-coefficient inequality, also when `C` is
  not positive definite on symmetric matrices; for variable uniformly continuous `C` the
  Fredholm alternative of §1.4 holds.

**Checks.**

- In the plane the compatibility conditions of the traction problem with `ℓ(v) = ∫ f · v` are
  `∫ f₁ = ∫ f₂ = 0` and `∫ (x₁ f₂ − x₂ f₁) = 0`, one for each of the three rigid motions of §3.3.
- `d = 3`, isotropic `λ = −μ`: the displacement problem is uniquely solvable (Legendre–Hadamard
  with constant `μ`), but the traction energy is negative on `u = x`: `a(x, x) = −3μ|Ω|`, so the
  traction form is not coercive modulo rigid motions.

*Needs:* §1.3, §1.4, §3.2, §3.3; PDE §1.6 (trace) and §1.8; Tau Ceti's
`IsCoercive.solutionOfFunctional` and the zero-boundary Poincaré inequality
(`W1p.norm_value_le_mul_norm_gradient_of_subset_ball`).

### 4.3 Betti's reciprocity theorem

Let `C` have the major symmetry. Prove **Betti's theorem** (`systemEnergyForm_comm` states the
symmetry `a(u, v) = a(v, u)`, a check on the definition that holds by unfolding it): if `u₁, u₂`
solve the traction or the mixed problem with loads `ℓ₁, ℓ₂`, then `ℓ₁(u₂) = ℓ₂(u₁)`, both being
`a(u₁, u₂) = a(u₂, u₁)`; and
**Clapeyron's theorem** `ℓ(u) = a(u, u)`, twice the stored energy (Ciarlet, Chapter 6). For the
loads of §4.2, Betti's identity reads
`∫_Ω f₁ · u₂ + ∫_{∂Ω} g₁ · Tu₂ = ∫_Ω f₂ · u₁ + ∫_{∂Ω} g₂ · Tu₁`.

**Checks.**

- Without the major symmetry Betti fails: for constant `C` and the linear fields `u_k = S_k x`,
  `a(u₁, u₂) − a(u₂, u₁) = |Ω|(C S₁ : S₂ − C S₂ : S₁)`, nonzero for `d = 2`,
  `C S : S′ = S₁₁S′₂₂ + 2S₁₂S′₁₂ + S₂₂S′₁₁ + S₁₁S′₁₂` (minor symmetries hold, major fails),
  `S₁ = e₁ ⊗ e₁`, `S₂ = e₁ ⊗ e₂ + e₂ ⊗ e₁`: `C S₁ : S₂ = 1`, `C S₂ : S₁ = 0`.

*Needs:* §4.2.

### 4.4 Kelvin's fundamental solution

For isotropic `λ, μ` with `μ ≠ 0` and `λ + 2μ ≠ 0` define `Γ : ℝ^d ∖ {0} → ℝ^{d×d}`
(`kelvinMatrix`) by

`Γ_ij(x) = ((λ + 3μ)δ_ij |x|^{2−d}/(d − 2) + (λ + μ) x_i x_j |x|^{−d}) / (2μ(λ + 2μ)ω_d)` for
`d ≥ 3`,

`Γ_ij(x) = (−(λ + 3μ)δ_ij log|x| + (λ + μ) x_i x_j |x|^{−2}) / (4πμ(λ + 2μ))` for `d = 2`,

where `ω_d` (`sphereArea`) is the area of the unit sphere `S^{d−1}`, `d` times the volume of the
unit ball. Prove (`kelvin_fundamentalSolution`, which states the distributional identity):
`−L(Γ e_j) = δ₀ e_j` in the sense of distributions, that is
`∫ Γ e_j · Lφ = −φ_j(0)` for `φ ∈ C_c^∞(ℝ^d)^d`; `Γ` is smooth off `0`, symmetric, even, and
homogeneous of degree `2 − d` (for `d ≥ 3`); and for `f ∈ C_c^∞(ℝ^d)^d`, `u = Γ * f` is smooth with
`−Lu = f` (McLean, Chapter 10; Love, §§130–132). Route: `LΓ e_j = 0` off `0` by differentiation,
and the traction flux `∫_{|x|=r} σ(Γ e_j) x/r dH^{d−1} = −e_j` for every `r > 0`, with
`σ(u) = λ(div u)I + 2μ e(u)`.

Ellipticity, `μ > 0` and `λ + 2μ > 0`, is the natural setting, but the identity needs only `μ ≠ 0`
and `λ + 2μ ≠ 0`, and the route above does not use positivity. Alternatively, for a fixed `φ` the
left side, a sum of integrals of the locally integrable kernels `|x|^{2−d}`, `log|x|` and
`x_ix_j|x|^{−d}` against test functions, is `P(λ, μ)/(μ(λ + 2μ))` for a polynomial `P`, and
`P(λ, μ) = −μ(λ + 2μ)φ_j(0)` on the open set where both are positive, hence everywhere. For `d = 3`,
`Γ e_j` is Kelvin's displacement of HalfSpaceElasticityAndHertzContact §1.2 for the force `e_j`, and
the identity is its distributional identity, under the same hypotheses; this section adds the other
dimensions, the matrix form, the symmetry and homogeneity of `Γ`, and `u = Γ * f` (Scope and
ownership).

**Checks.**

- `d = 3` in Poisson's ratio, for `λ + μ ≠ 0`:
  `Γ_ij = ((3 − 4ν)δ_ij/|x| + x_i x_j/|x|³)/(16πμ(1 − ν))`.
- The traction flux over the unit sphere: for `d = 3`, `λ = 2`, `μ = 1`, `j = 1`, the flux density
  is `−(9 sin²θ cos²φ + 1)/(16π)` in spherical coordinates (with `x₁ = sin θ cos φ`), whose
  integral is `−(12π + 4π)/(16π) = −1`; for `d = 2` the same normalization gives `−1`.

*Needs:* §1.1; Mathlib's integration by parts on the whole space (the equation is a pairing with
test functions), polar coordinates and the volume of the unit ball.

### Dependencies

Layers 1 and 3; PDE §1.6 and §1.8; Tau Ceti's Lax–Milgram theorem and zero-boundary Poincaré
inequality; Mathlib's integration by parts, polar coordinates and the volume of the unit ball.

## Layer 5: Cosserat and plane elasticity

### 5.1 Linear Cosserat elasticity

In `d = 3` a Cosserat (micropolar) body has a displacement `u` and an independent microrotation
`φ`, both `ℝ³`-valued. Write `[φ]` for the antisymmetric matrix with `[φ]v = φ × v`; the strain is
`γ = ∇u − [φ]` and the curvature `χ = ∇φ`. For the isotropic energy density

`W(γ, χ) = μ|sym γ|² + (λ/2)(tr γ)² + μ_c|skew γ|² + α₁|dev sym χ|² + α₂|skew χ|² + (α₃/2)(tr χ)²`,

with `dev S = S − (tr S/3)I`, the weak form is
`a((u, φ), (v, ψ)) = ∫ (∂_γW(γ(u, φ)) : γ(v, ψ) + ∂_χW(χ(φ)) : ∇ψ)` on `H¹(Ω)³ × H¹(Ω)³`
(Nowacki, Chapter 1). Prove, on a bounded connected Lipschitz domain `Ω ⊆ ℝ³` and for
`μ > 0`, `3λ + 2μ > 0`, `μ_c ≥ 0` and `α₁, α₂, α₃ > 0`:

- **Dirichlet data for both fields.** `a` is coercive on `H¹₀(Ω)³ × H¹₀(Ω)³`: the curvature terms
  control `‖∇φ‖²`, hence `‖φ‖²_{H¹}` by Poincaré, and `sym γ = e(u)` because `[φ]` is
  antisymmetric, so Korn's first inequality (§3.2) controls `‖∇u‖²` even when `μ_c = 0`. The
  problem has exactly one solution for every load.
- **Traction problem** (`μ_c > 0`). The kernel of `a` on `H¹(Ω)³ × H¹(Ω)³` is
  `{(a + ω × x, ω) : a, ω ∈ ℝ³}`, of dimension `6`: `χ = 0` makes `φ` a constant `ω` and `γ = 0`
  makes `∇u = [ω]`. The traction problem is solvable exactly when the load annihilates this kernel,
  uniquely up to it, by the argument of §4.2 with Korn's second inequality.
- With `μ_c = 0` and `φ` decoupled, the displacement equations are the Lamé system of Layer 4.

**Checks.**

- `(u, φ) = (ω × x, ω)` has `γ = [ω] − [ω] = 0` and `χ = 0`: an infinitesimal rotation with the
  matching microrotation stores no energy; with `φ = 0` instead, `γ = [ω]` and the energy density is
  `μ_c|[ω]|² = 2μ_c|ω|²`, positive for `μ_c > 0`.

*Needs:* §3.2, §3.3, §4.2; PDE §1.6 (the Lipschitz-domain predicate); Tau Ceti's Lax–Milgram theorem
and zero-boundary Poincaré inequality (`W1p.norm_value_le_mul_norm_gradient_of_subset_ball`).

### 5.2 Plane strain and plane stress

Let `μ > 0` and `3λ + 2μ > 0`, the positive definiteness of §4.1 in `d = 3`. Then `λ + μ`,
`λ + 2μ`, `λ* + μ = μ(3λ + 2μ)/(λ + 2μ)` and `λ* + 2μ = 4μ(λ + μ)/(λ + 2μ)` are positive, for the
`λ*` below. Prove:

- **Plane strain.** If `u = (u₁(x₁, x₂), u₂(x₁, x₂), 0)`, then `u` solves the three-dimensional
  Lamé system with constants `λ, μ` exactly when `(u₁, u₂)` solves the two-dimensional one with the
  same constants, and `σ₃₃ = λ(∂₁u₁ + ∂₂u₂)`, which is `ν(σ₁₁ + σ₂₂)` when `λ + μ ≠ 0`.
- **Plane stress.** For the three-dimensional isotropic law, `σ₃₃ = 0` holds exactly when
  `e₃₃ = −λ(e₁₁ + e₂₂)/(λ + 2μ)`, and then the in-plane stresses are the two-dimensional isotropic
  law with constants `λ* = 2λμ/(λ + 2μ)` and `μ`. The plane-stress model is the two-dimensional Lamé
  system with `λ*, μ`; its derivation as a limit of thin three-dimensional plates is outside this
  roadmap.
- **Airy's stress function.** On a connected open set on which every closed `1`-form is exact (for
  example, a convex one), a symmetric `C¹` stress field with `div σ = 0` is
  `σ = (∂₂²Φ, −∂₁∂₂Φ; −∂₁∂₂Φ, ∂₁²Φ)` for a `C³` function `Φ`, unique up to affine functions. It
  comes from a displacement of the two-dimensional isotropic law with constants `Λ, μ` (`Λ = λ` for
  plane strain, `Λ = λ*` for plane stress) exactly when `Δ²Φ = 0` in the sense of distributions:
  the compatibility condition of its strain is `(Λ + 2μ)/(4μ(Λ + μ)) · Δ²Φ = 0`, and the factor is
  positive.

**Checks.**

- With `κ = 3 − 4ν` for plane strain and `κ = (3 − ν)/(1 + ν)` for plane stress
  (`ν = λ/(2(λ + μ))`), `(λ + 3μ)/(λ + μ) = 3 − 4ν` and `(λ* + 3μ)/(λ* + μ) = (3 − ν)/(1 + ν)`.
- The factor matters: for `Λ = −2μ`, which the hypotheses exclude, `Φ = x₁⁴` has `Δ²Φ = 24`, yet
  its stress `diag(0, 12x₁²)` is that of the displacement `u = (−2x₁³/μ, 0)`.

*Needs:* §4.1.

### 5.3 The Kolosov–Muskhelishvili representation

Let `λ, μ` satisfy `μ > 0` and `λ + μ > 0`, `κ = (λ + 3μ)/(λ + μ)`, and identify `ℝ²` with `ℂ`
(`z = x₁ + ix₂`), with `conj` the complex conjugation. Prove:

- **Kolosov's formulas** (`planeLameOperator_kolosov`, which states the first part). For
  holomorphic `φ, ψ` on an open `Ω ⊆ ℂ`,
  `2μ(u₁ + iu₂) = κφ(z) − z conj(φ′(z)) − conj(ψ(z))` solves the two-dimensional Lamé system
  (`planeLameOperator`, with the divergence `planeDiv`), with stresses `σ₁₁ + σ₂₂ = 4 Re φ′(z)` and
  `σ₂₂ − σ₁₁ + 2iσ₁₂ = 2(z̄ φ″(z) + ψ′(z))` (Muskhelishvili, Chapter 5).
- **Completeness** (`kolosov_muskhelishvili`, which states the existence of `φ, ψ`). If every
  holomorphic function on `Ω` has a primitive (for example, `Ω` a disc), every `C²` solution of the
  homogeneous Lamé system on `Ω` has this form, and on a connected `Ω` the pair `(φ, ψ)` is unique
  up to `(φ + a, ψ + κā)`, `a ∈ ℂ`. Route: `G = (λ + 2μ) div u + iμ(∂₁u₂ − ∂₂u₁)` is `C¹` with
  `(∂₁ + i∂₂)G = (Lu)₁ + i(Lu)₂ = 0`, so it is holomorphic; `φ′ = (λ + μ)G/(2(λ + 2μ))` has real
  part `(λ + μ) div u / 2` and the imaginary part that the rotation requires, and `ψ` is then
  determined.

**Checks.**

- **Kirsch's hole** (Kirsch (1898)). On `|z| > a` with `φ(z) = (T/4)(z + 2a²/z)` and
  `ψ(z) = −(T/2)(z + a²/z − a⁴/z³)`: `σ_rr = σ_rθ = 0` on `|z| = a`, `σ_θθ = T(1 − 2 cos 2θ)` there,
  and the stresses tend to the uniaxial tension `σ₁₁ = T`, `σ₂₂ = σ₁₂ = 0` at infinity. The maximum
  `3T` at `θ = ±π/2` is the stress concentration factor `3` of a circular hole; the representation
  is not restricted to simply connected sets, only its completeness is.
- The gauge: replacing `φ` by `φ + iεz + a` with `ε ∈ ℝ` and `ψ` by `ψ + b` changes
  `2μ(u₁ + iu₂)` by `(κ + 1)iεz + κa − b̄`, an infinitesimal rotation plus a translation, and leaves
  the stresses unchanged; the displacement is unchanged exactly when `ε = 0` and `b = κā`, since
  `κ > 1`.

*Needs:* §5.2; Mathlib's holomorphic functions and primitives of holomorphic
functions on discs.

### Dependencies

Layers 3 and 4; PDE §1.6; Tau Ceti's Lax–Milgram theorem and zero-boundary Poincaré inequality;
Mathlib's holomorphic functions and primitives of holomorphic functions.

## Layer 6: interior regularity

Throughout this layer `B_R` is a ball of radius `R` in `ℝ^d`, `u ∈ H¹(B_R)^N` is a weak solution
in `B_R`, and the constants depend on `d`, `N`, `λ`, `Λ` and the data named.

### 6.1 Caccioppoli's inequality

Prove, for every `ξ ∈ ℝ^N` (Giaquinta–Martinazzi, Chapter 4):

- **Constant coefficients** (`caccioppoli_of_constant`). If `A` is constant and satisfies the
  Legendre–Hadamard condition and `−div(A∇u) = 0`, then
  `∫_{B_{R/2}} |∇u|² ≤ C R^{−2} ∫_{B_R} |u − ξ|²`. Route: apply §1.3's
  constant-coefficient inequality to `η(u − ξ) ∈ H¹₀(B_R)^N` for a cutoff `η`, and absorb the terms
  with `∇η`.
- **The Legendre condition.** If `A` is measurable, satisfies the Legendre condition and
  `|A^{αβ}_{ij}| ≤ Λ`, and `−div(A∇u) = f − div F` with `f ∈ L²`, `F ∈ L²`, then
  `∫_{B_{R/2}} |∇u|² ≤ C(R^{−2}∫_{B_R}|u − ξ|² + R²∫_{B_R}|f|² + ∫_{B_R}|F|²)`.
- **Continuous coefficients.** If `A` is uniformly continuous on `B_R` with modulus `ϖ` and
  satisfies the Legendre–Hadamard condition, the same inequality holds on balls of radius at most
  `R₀(d, N, λ, Λ, ϖ)`, by freezing as in §1.3.

**Checks.**

- The coefficient field `A = a(x) ⊗ I_N`, `A^{αβ}_{ij} = a^{αβ}(x)δ_{ij}`, of a weakly coupled
  system satisfies the Legendre condition with the scalar constant of `a`, and the inequality is
  the scalar one of the PDE roadmap applied componentwise.
- Linear maps `u = Mx` solve every constant-coefficient system, and
  `∫_{B_{R/2}}|∇u|² = 2^{−d}|M|²|B_R|` while `min_ξ R^{−2}∫_{B_R}|Mx − ξ|² = |M|²|B_R|/(d + 2)`
  (at `ξ = 0`); so the constant is at least `(d + 2)2^{−d}`.

*Needs:* §1.3; Tau Ceti's `W1p0` and products with smooth cutoffs (`W1p.contDiffSMul`).

### 6.2 Difference quotients and interior `H^k` regularity

Prove (Giaquinta–Martinazzi, Chapter 4):

- If `A` is Lipschitz on `B_R` and satisfies the Legendre–Hadamard condition, `f ∈ L²(B_R)^N`, and
  `−div(A∇u) = f`, then `u ∈ H²(B_{R/2})^N` (`exists_h2_interior`, which states this without the
  bound) with `‖∇²u‖_{L²(B_{R/2})} ≤ C(‖f‖_{L²(B_R)} + R^{−1}‖∇u‖_{L²(B_R)})`, `C` depending on `d`,
  `N`, `λ`, `Λ`, `R` and the Lipschitz constant of `A`. Route: Tau Ceti's difference quotients of
  `W1p` functions (`W1p.differenceQuotient`), §6.1 for the difference quotients of `u`, which solve
  a system with coefficients `A(· + he_k)` and a right side controlled by the Lipschitz constant,
  and Tau Ceti's `L²` difference-quotient criterion, which turns their bound into weak second
  derivatives in `L²`.
- **Higher order.** If `A ∈ C^{k,1}(B_R)` and `f ∈ H^k(B_R)^N`, then `u ∈ H^{k+2}(B_{R/2})^N`, by
  induction, differentiating the system.
- **Smooth coefficients.** For `A` and `f` smooth, `u` is smooth: every order holds,
  and PDE §1.4's higher-order embeddings give `C^∞`. This is the weak-solution form, for
  divergence-form systems satisfying the Legendre–Hadamard condition, of
  PseudodifferentialOperators §6.2's regularity for square systems with invertible principal
  symbol; this section owns the comparison of the two notions of solution.

**Checks.**

- For `A = a ⊗ I_N` the system decouples into `N` scalar equations, and the statements reduce to PDE
  §5.1's interior estimates applied componentwise.
- For constant coefficients every derivative `∂^γ u` solves the same system, so §6.1 applied to
  `∂^γ u` gives `‖∇^{m}u‖_{L²(B_{R/2})} ≤ C_m R^{−m}‖u‖_{L²(B_R)}` for every `m`; for
  `A = I` (the Laplacian, componentwise) and `u` harmonic this is the classical interior estimate
  for harmonic functions.

*Needs:* §6.1; PDE §1.4 (higher-order Sobolev embeddings); Tau Ceti's difference quotients
(`W1p.differenceQuotient`), the `L²` difference-quotient criterion and `Wkp`.

### 6.3 Campanato decay and Schauder estimates

Prove (Giaquinta–Martinazzi, Chapter 5):

- **Decay for constant coefficients.** If `A` is constant and satisfies the Legendre–Hadamard
  condition and `−div(A∇u) = 0` in `B_R`, then for `0 < ρ ≤ R`
  `∫_{B_ρ}|u|² ≤ C(ρ/R)^d ∫_{B_R}|u|²` and
  `∫_{B_ρ}|∇u − (∇u)_ρ|² ≤ C(ρ/R)^{d+2} ∫_{B_R}|∇u − (∇u)_R|²`, from the sup bounds that §6.2's
  estimates of order `m > d/2` give through PDE §1.4's embeddings.
- **Schauder** (`exists_holder_gradient`, which states the regularity without the bound). If
  `A ∈ C^{0,α}(B_R)` satisfies the Legendre–Hadamard condition, `0 < α < 1`, and
  `−div(A∇u) = −div F` with `F ∈ C^{0,α}(B_R)`, then `∇u ∈ C^{0,α}(B_{R/2})` with
  `[∇u]_{α, B_{R/2}} ≤ C(R^{−d/2−α}‖∇u‖_{L²(B_R)} + [F]_{α, B_R})`, `C` depending on `d`, `N`,
  `λ`, `Λ`, `α`, `R` and `[A]_{α, B_R}`. Route: freeze the coefficients
  at the centre of each small ball, compare with the solution of the frozen system with the same
  boundary values (§1.4), iterate the decay, and conclude with the Campanato characterization of
  PDE §1.7.
- **Higher order.** If `A, F ∈ C^{k,α}`, then `∇u ∈ C^{k,α}` locally.

**Checks.**

- `d = 1`: `(a u′)′ = F′` gives `a u′ = F + c`, so `u′ = (F + c)/a` is exactly as Hölder continuous
  as `a` and `F` allow; for `a = 1`, `F(x) = |x|^α`, `u′ = |x|^α + c` and the exponent `α` is not
  improved.

*Needs:* §1.4, §6.1, §6.2; PDE §1.4 (higher-order Sobolev embeddings) and §1.7 (the Campanato
spaces and characterization).

### Dependencies

Layer 1; PDE §1.4 and §1.7; Tau Ceti's `W1p0`, products with smooth cutoffs, difference
quotients, the `L²` difference-quotient criterion and `Wkp`.

## Layer 7: `H²` regularity up to the boundary

Throughout this layer `Ω ⊆ ℝ^d` is a bounded `C^{1,1}` domain: PDE §1.6's Lipschitz-domain
predicate with graph functions whose gradients are Lipschitz, as in PDE §9.1. Domains of higher
order are defined in §7.1.

### 7.1 The Dirichlet problem

Define `C^{k+1,1}` domains for `k ≥ 1`: PDE §1.6's Lipschitz-domain predicate with graph functions
in `C^{k+1,1}`. For `k = 0` the same words give PDE §9.1's `C^{1,1}` domains, which are not restated
here.

Prove: if `A` is Lipschitz on `closure Ω` and satisfies the Legendre–Hadamard condition there,
`f ∈ L²(Ω)^N`, `g ∈ H²(Ω)^N`, and `u ∈ H¹(Ω)^N` is a weak solution of `−div(A∇u) = f` with
`u − g ∈ H¹₀(Ω)^N`, then `u ∈ H²(Ω)^N` and
`‖u‖_{H²} ≤ C(‖f‖_{L²} + ‖g‖_{H²} + ‖u‖_{L²})` (Giaquinta–Martinazzi, Chapter 4; McLean,
Theorem 4.18). Route:

- Flatten the boundary by a `C^{1,1}` change of variables; by §1.1 the transformed coefficients
  are Lipschitz and satisfy the Legendre–Hadamard condition.
- Tangential difference quotients of `u − g` lie in `H¹₀` of a half ball, on which §1.3's
  inequality for frozen coefficients holds (extension by zero), and are bounded as in §6.2.
- The normal second derivative comes from the equation: for the transformed tensor `A′` and
  right side `f̃`, `A′(e_d)∂_d²u = −(tangential terms) − f̃`, and `A′(e_d)` is invertible with
  `‖A′(e_d)^{−1}‖ ≤ λ′^{−1}` by §1.1, `λ′` the Legendre–Hadamard constant of `A′`.
- **Higher order.** For a `C^{k+1,1}` domain, `A ∈ C^{k,1}(closure Ω)`, `f ∈ H^k` and
  `g ∈ H^{k+2}`, `u ∈ H^{k+2}(Ω)^N`.

**Checks.**

- A ball is a `C^{k+1,1}` domain for every `k`; a square is a Lipschitz domain but not a `C^{1,1}`
  one, since at a corner the boundary is the graph of no `C¹` function.
- The normal step uses only the Legendre–Hadamard condition: for `Q_t` of §1.1 with `t > 1`, which
  fails the Legendre condition, `A(e_d) = I` because `Q_t(ζ⊗e_d) = |ζ|²`, and the equation gives
  `∂_d²u = −f − Σ_{α<d} ∂_α²u` exactly as for the Laplacian; consistently, `Q_t` defines the
  Dirichlet form on `H¹₀`.

*Needs:* §1.1, §1.3, §6.2; PDE §1.6 (the Lipschitz charts) and §9.1 (`C^{1,1}` domains); Tau Ceti's
difference quotients, the `L²` difference-quotient criterion, changes of variables (`W1p.compL`),
extension by zero for `W1p`, and `Wkp`.

### 7.2 The traction problem

Let `C` be an elasticity tensor with the minor and major symmetries, Lipschitz on `closure Ω` and
positive definite on symmetric matrices with constant `c`. Prove: if `u ∈ H¹(Ω)^d` satisfies
`∫_Ω C e(u) : e(v) = ∫_Ω f · v + ∫_Ω (H : e(v) + div H · v)` for every `v ∈ H¹(Ω)^d`, with
`f ∈ L²(Ω)^d` and a symmetric `H ∈ H¹(Ω)^{d×d}` (the last integral is a weak form of the traction
datum `Hn̂` on `∂Ω`, `n̂` the outer normal), then `u ∈ H²(Ω)^d` with
`‖u‖_{H²} ≤ K(‖f‖_{L²} + ‖H‖_{H¹} + ‖u‖_{H¹})` (Ciarlet, Chapter 6; McLean, Theorem 4.18). Route:
as in §7.1, with the tangential difference quotients taken in `H¹` instead of `H¹₀` and their
energy controlled by Korn's second inequality (§3.3) in place of §1.3; the normal derivatives come
from the equation, since `C` satisfies the Legendre–Hadamard condition (§4.1). The same holds with
`k` more derivatives for `C^{k+1,1}` domains and `C^{k,1}` tensors.

Mixed problems are not `H²` in general, and their regularity is outside this roadmap: for the
Laplacian on the upper half disc, `u = r^{1/2} sin(θ/2)` vanishes on `θ = 0`, has zero normal
derivative on `θ = π`, and `|∇²u| ≍ r^{−3/2} ∉ L²`.

**Checks.**

- For the isotropic tensor with `f = 0` and `H = S` constant symmetric, `u = C^{−1}S x` (for `C`
  invertible on symmetric matrices) is a smooth solution with constant strain `C^{−1}S`, as the
  theorem predicts.
- The mixed-problem example: `|∇u| ≍ r^{−1/2}` is in `L²` near `0` (`∫ r^{−1} r dr < ∞`), and
  `|∇²u|² ≍ r^{−3}` is not (`∫ r^{−3} r dr = ∞`).

*Needs:* §3.3, §4.1, §4.2, §7.1.

### Dependencies

Layers 1, 3, 4 and 6; PDE §1.6 and §9.1; Tau Ceti's difference quotients, the `L²`
difference-quotient criterion, changes of variables, extension by zero and `Wkp`.

## Layer 8: interior `Lᵖ` theory

### 8.1 Constant coefficients

Let `A` be constant and satisfy the Legendre–Hadamard condition, and `1 < p < ∞`. Prove
(Giaquinta–Martinazzi, Chapter 7):

- For `u ∈ C_c^∞(ℝ^d)^N`, `‖∇²u‖_p ≤ C‖div(A∇u)‖_p` (`exists_eLpNorm_secondDeriv_le`). Route:
  `𝓕(∂_α∂_β u) = ξ_αξ_β A(ξ)^{−1} 𝓕(div(A∇u))`, and each entry of `ξ_αξ_β A(ξ)^{−1}` is smooth on
  `ℝ^d ∖ {0}` and homogeneous of degree `0`, hence a Mihlin–Hörmander multiplier (PDE §2.3); its
  invertibility is §1.1.
- For `u ∈ C_c^∞(ℝ^d)^N` and `F ∈ C_c^∞(ℝ^d)^{N×d}` with `div(A∇u) = div F`, `‖∇u‖_p ≤ C‖F‖_p`, with
  the multipliers `ξ_β A(ξ)^{−1} ξ_γ`.
- **Interpolation.** For `v ∈ C_c^∞(ℝ^d)` and `ε > 0`, `‖∇v‖_p ≤ ε‖∇²v‖_p + Cε^{−1}‖v‖_p` with
  `C = C(d, p)`: with `m_ε(ξ) = 2πiξ_j/(1 + 4π²ε²|ξ|²)`, `∂_j v = 𝓕^{−1}m_ε𝓕(v − ε²Δv)`, and
  `εm_ε(ξ) = m_1(εξ)` is a Mihlin–Hörmander multiplier with bounds independent of `ε` (PDE §2.3).
- **Interior estimates.** For `u ∈ W^{2,p}(B_R)^N` with `div(A∇u) = f`,
  `‖∇²u‖_{L^p(B_{R/2})} ≤ C(‖f‖_{L^p(B_R)} + R^{−2}‖u‖_{L^p(B_R)})`. Route: for `3R/4 ≤ ρ < ρ′ ≤ R`
  and a cutoff `ζ` equal to `1` on `B_ρ`, supported in `B_{ρ′}`, with `|∇^kζ| ≤ C(ρ′ − ρ)^{−k}`,
  apply the interpolation inequality and then the first item to `ζu`, with `ε = δ(ρ′ − ρ)` for a
  small `δ`: `Ψ(ρ) = ‖∇u‖_{L^p(B_ρ)}` satisfies
  `Ψ(ρ) ≤ ½Ψ(ρ′) + C(ρ′ − ρ)^{−1}‖u‖_{L^p(B_R)} + CR‖f‖_{L^p(B_R)}`. The iteration lemma, proved
  here: a bounded `φ` with `φ(ρ) ≤ ½φ(ρ′) + a(ρ′ − ρ)^{−m} + b` for all `r₀ ≤ ρ < ρ′ ≤ r₁` has
  `φ(r₀) ≤ c_m(a(r₁ − r₀)^{−m} + b)`. With `m = 1` it gives
  `Ψ(3R/4) ≤ C(R^{−1}‖u‖_{L^p(B_R)} + R‖f‖_{L^p(B_R)})`, and the first item applied to `ηu`, with
  `η` equal to `1` on `B_{R/2}` and supported in `B_{3R/4}`, concludes.

**Checks.**

- For `A = I` (`N` copies of the Laplacian) the multipliers are the double Riesz transforms
  `−R_αR_β`, and `‖∂_α∂_βu‖₂ ≤ ‖Δu‖₂` with equality summed over `α, β`: `Σ‖∂_α∂_βu‖²₂ = ‖Δu‖²₂`.
- The isotropic symbol inverse: `A(ξ)^{−1} = (μ|ξ|²)^{−1}(I − (λ + μ)/(λ + 2μ) ξξᵀ/|ξ|²)`, smooth
  and homogeneous of degree `−2` away from `0` exactly when `μ ≠ 0 ≠ λ + 2μ` (for `d ≥ 2`; for
  `d = 1`, `A(ξ) = (λ + 2μ)ξ²`).

*Needs:* §1.1; PDE §2.3 (the Mihlin–Hörmander theorem); Tau Ceti's `Wkp`, the density of test
functions and products with smooth cutoffs (`Analysis/Sobolev/Wkp/Multiplication.lean`).

### 8.2 Continuous coefficients

Let `A` be uniformly continuous on `B_R` with modulus `ϖ` and satisfy the Legendre–Hadamard
condition, and `1 < p < ∞`. Prove (Giaquinta–Martinazzi, Chapter 7):

- **Nondivergence form.** If `u ∈ W^{2,p}(B_R)^N` and `A^{αβ}_{ij}∂_α∂_β u^j = f_i ∈ Lᵖ`, then
  `‖u‖_{W^{2,p}(B_{R/2})} ≤ C(‖f‖_{L^p(B_R)} + ‖u‖_{L^p(B_R)})`, `C` depending on `d`, `N`, `p`,
  `λ`, `Λ`, `ϖ` and `R`. Route: freeze the coefficients on small balls, apply §8.1, absorb the
  oscillation, and cover.
- **Gain of integrability.** If `u ∈ W^{2,q}(B_R)^N` for some `1 < q < p` and `f ∈ Lᵖ`, then
  `u ∈ W^{2,p}(B_{R/2})^N`. Route: for `v = ηu` with `η` supported in a small ball `B_r(x₀)`,
  `w = ∇²v` is a fixed point of `w ↦ M[g − χ(A − A(x₀))w]`, where `M` is the matrix of
  Mihlin–Hörmander operators of §8.1's first item for `A(x₀)`, `χ` the indicator of `B_r(x₀)`,
  and `g` collects `ηf` and the terms with `∇η`, which involve only `u` and `∇u`. For `r` small
  the map is a contraction on `L^q` and on `L^s` at once, so if `g ∈ L^s` its `L^q` fixed point
  `∇²v` lies in `L^s`; with `s = min(p, q*)` and the Sobolev embeddings of PDE §1.4, finitely many
  steps reach `s = p`.
- **Divergence form** (`memLp_gradient_of_uniformContinuousOn`, which states `∇u ∈ Lᵖ(B_{R/2})`
  without the bound). If `2 ≤ p < ∞`, `u ∈ H¹(B_R)^N` and `−div(A∇u) = −div F` with
  `F ∈ Lᵖ(B_R)^{N×d}`, then `∇u ∈ Lᵖ(B_{R/2})` with
  `‖∇u‖_{L^p(B_{R/2})} ≤ C(‖F‖_{L^p(B_R)} + R^{d/p−d/2−1}‖u‖_{L²(B_R)})`. Route: the same fixed
  point for `∇(ηu)`, with the operator `F ↦ ∇u` of §8.1's second item on `L² ∩ L^s`; the term of
  order zero, `h = (F − A∇u)·∇η`, is `div G` for `G = −∇(Φ * h)`, minus the gradient of PDE §3.4's
  Newtonian potential of `h` (`Φ` the fundamental solution of `−Δ`), which lies in `L²` because `h`
  has compact support and, for `d ≤ 2`, `∫ h = 0` (the equation tested with `ηe_i`); so `∇G ∈ L^t`
  when `h ∈ L^t` (PDE §2.3) and `G ∈ L^{t*}` (PDE §1.4), and finitely many steps reach `s = p`.

Coefficients in `VMO` for systems are outside this roadmap.

**Checks.**

- `d = 1`: the nondivergence system reads `A(x)u″ = f`, and `ζ·A(x)ζ ≥ λ|ζ|²` gives
  `|A(x)^{−1}| ≤ λ^{−1}`, so `‖u″‖_p ≤ λ^{−1}‖f‖_p` without any continuity of `A`; the divergence
  form `(Au′)′ = F′` gives `Au′ = F + c` for a constant `c ∈ ℝ^N`, so `u′ ∈ Lᵖ(B_{R/2})` as soon as
  `F ∈ Lᵖ`. The modulus `ϖ` enters only through the freezing of the coefficients, which one variable
  does not need.

*Needs:* §6.1 (the energy bound on small balls), §8.1; PDE §1.4 (Sobolev embeddings), §2.3 and §3.4
(the Newtonian potential).

### Dependencies

Layer 1, §6.1; PDE §1.4, §2.3 and §3.4; Tau Ceti's `Wkp`, the density of test functions and
products with smooth cutoffs.

## Layer 9: what fails for systems and what survives

### 9.1 De Giorgi's counterexample

For `d ≥ 3` and `N = d` let `x̂ = x/|x|`, `B_{iα}(x) = (d − 2)δ_{iα} + d x̂_i x̂_α` and
`A^{αβ}_{ij}(x) = δ_{αβ}δ_{ij} + B_{iα}(x)B_{jβ}(x)` for `x ≠ 0` (any value at `0`), so that
`Aξ : ξ = |ξ|² + (B : ξ)²`. Let `γ = (d/2)(1 − (4(d − 1)² + 1)^{−1/2})` and `u(x) = x|x|^{−γ}`.
Prove (`deGiorgi_counterexample`, which states the conclusions for some measurable bounded `A`
satisfying the Legendre condition with constant `1`, and this `u`; De Giorgi (1968);
Giaquinta–Martinazzi, Chapter 9):

- `A` is measurable, symmetric (`A^{αβ}_{ij} = A^{βα}_{ji}`), smooth off `0`, satisfies the Legendre
  condition with constant `1`, and `|Aξ : ξ′| ≤ (1 + d²(d − 1))|ξ||ξ′|`, since `|B|² = d²(d − 1)`.
- `1 < γ < d/2`, so `u ∈ H¹(B₁)^d` (`|∇u| ≍ |x|^{−γ}`) and `|u(x)| = |x|^{1−γ}` is unbounded near
  `0`.
- `u` is a weak solution of `−div(A∇u) = 0` in the unit ball `B₁`: the equation holds classically
  off `0`, and a cutoff `η_ε` vanishing near `0` removes the point, since
  `∫_{B_{2ε}} |∇u||∇η_ε| ≲ ε^{d−1−γ} → 0` because `γ < d − 1`. Since `A` is symmetric, `u` minimizes
  `∫ A∇v : ∇v` among maps with its boundary values.

**Checks.**

- `d = 3`: `γ = (3/2)(1 − 1/√17) ≈ 1.1362`; `d = 4`: `γ = 2(1 − 1/√37) ≈ 1.6712`. Perturbing the
  exponent breaks the equation: at `d = 3` with `γ = 1.1` the residual of `div(A∇u)` at
  `x = (1, 2, 3)` is about `(0.0079, 0.0157, 0.0236)`, while with the exact `γ` it vanishes.
- `d = 2`: the same formula, with `B_{iα} = 2x̂_ix̂_α`, gives `γ = 1 − 1/√5 ≈ 0.553 < 1`, and
  `u = x|x|^{−γ}` is a bounded weak solution, Hölder continuous with exponent `1/√5`.
- Without continuity of the coefficients the divergence-form estimate of §8.2 fails above a
  threshold: these coefficients are smooth off `0`, and `∇u ∉ L^p` near `0` for `p ≥ d/γ`.

*Needs:* §1.1; Mathlib's smoothness of the norm off `0` (`contDiffAt_norm`) and of real powers
(`contDiffAt_rpow_of_ne`).

### 9.2 Meyers' higher integrability

Prove (`meyers_system`, which states the case `F = 0` without the bound; Meyers (1963), Theorem 2,
for `N = 1`; Giaquinta–Martinazzi, Chapter 6): for `0 < λ ≤ Λ` and `q > 2` there is
`δ = δ(d, N, λ, Λ, q) ∈ (0, q − 2)` such that if `A` is measurable, satisfies the Legendre
condition with constant `λ` and `|A^{αβ}_{ij}| ≤ Λ`, and `u ∈ H¹(B_R)^N` solves
`−div(A∇u) = −div F` with `F ∈ L^q(B_R)`, then `∇u ∈ L^{2+δ}(B_{R/2})`, with
`(⨍_{B_{R/2}} |∇u|^{2+δ})^{1/(2+δ)} ≤ C((⨍_{B_R}|∇u|²)^{1/2} + (⨍_{B_R}|F|^{2+δ})^{1/(2+δ)})`; for
`F = 0`, `δ` does not depend on `q`. Route: for `d ≥ 2`, Caccioppoli (§6.1) and the
Sobolev–Poincaré inequality give a reverse Hölder inequality for `|∇u|` with exponent `2d/(d + 2)`
on the right, and Gehring's lemma (PDE §2.4) improves it; for `d = 1`, `Au′ = F + c` gives the
bound directly. The case of uniformly continuous coefficients satisfying only the Legendre–Hadamard
condition is contained in §8.2.

**Checks.**

- De Giorgi's example bounds `δ` from above: `|∇u| ≍ |x|^{−γ}` lies in `L^s` near `0` exactly for
  `s < d/γ`, so for `F = 0`, `d = N = 3`, `λ = 1` and the `Λ` of §9.1, `δ ≤ 3/γ − 2 ≈ 0.640`.

*Needs:* §6.1; PDE §1.5 (Sobolev–Poincaré on balls) and §2.4 (Gehring's lemma).

### 9.3 Hölder continuity in the plane

Prove (`exists_holder_of_plane`): for `d = 2`, every `N`, and `A` as in §9.2, weak solutions of
`−div(A∇u) = 0` in `B_R` are Hölder continuous in `B_{R/2}` with an exponent `α(N, λ, Λ) > 0`
(Giaquinta–Martinazzi, Chapter 9). Route: by §9.2, `∇u ∈ L^{2+δ}(B_{R/2})`, and Morrey's
embedding (Tau Ceti's `W1p.exists_holderOnWith_preciseRepresentative`) gives exponent
`α = δ/(2 + δ)`.

**Checks.**

- The `d = 2` case of the formula of §9.1 is a solution of this kind with `α = 1/√5`.
- For `d = 2`, Morrey's exponent `1 − 2/(2 + δ) = δ/(2 + δ)` tends to `0` as `δ → 0`: the theorem
  needs the strict gain of §9.2, since `W^{1,2}` functions in the plane need not be continuous
  (`log log(1/|x|)` near `0`).

*Needs:* §9.2; Tau Ceti's interior Morrey embedding
(`W1p.exists_holderOnWith_preciseRepresentative`).

### Dependencies

§1.1 and §6.1; PDE §1.5 and §2.4; Tau Ceti's interior Morrey embedding; Mathlib's smoothness of the
norm and of real powers.

## Layer 10: the stationary Stokes system

Throughout this layer `ν > 0` is the viscosity, and `d ≥ 2` in §10.2. The Stokes system is
`−νΔu + ∇p = f`, `div u = g`; the pressure is written `q` where `p` is an exponent.

### 10.1 Weak solutions and the pressure

Let `Ω ⊆ ℝ^d` be a bounded connected Lipschitz domain. Prove:

- **Well-posedness** (`existsUnique_stokes`). For `f ∈ (H¹₀(Ω)^d)*` and `g ∈ L²_0(Ω)` there is
  exactly one `(u, p) ∈ H¹₀(Ω)^d × L²_0(Ω)` with `ν∫∇u : ∇v − ∫ p div v = f(v)` for every
  `v ∈ H¹₀(Ω)^d` and `div u = g`, and `‖∇u‖₂ + ‖p‖₂ ≤ C(‖f‖ + ‖g‖₂)`. By
  MixedAndNonconformingFiniteElements §1.1 (the Babuška–Brezzi theorem) and §1.2 (its a priori
  bounds, `norm_le_of_isMixedSolution`), with the inf-sup condition from §2.3 here at exponent `2`
  and the coercivity of `ν∫∇u : ∇v` on `H¹₀(Ω)^d` from the zero-boundary Poincaré inequality.
- **Leray's formulation.** For `g = 0`, `u` is the unique divergence-free `u ∈ H¹₀(Ω)^d` with
  `ν∫∇u : ∇v = f(v)` for all divergence-free `v ∈ H¹₀(Ω)^d` (Lax–Milgram on that closed subspace),
  and the pressure is recovered from it by §3.1.
- **The pressure in `Lᵖ`** (`exists_stokes_pressure`). For `1 < p < ∞`, if `u ∈ W^{1,p}(Ω)^d` and
  `f ∈ W^{−1,p}(Ω)^d` satisfy `ν∫∇u : ∇v = f(v)` for every divergence-free `v ∈ W^{1,p′}_0(Ω)^d`,
  there is exactly one `q ∈ L^p_0(Ω)` with `ν∫∇u : ∇v − ∫ q div v = f(v)` for every
  `v ∈ W^{1,p′}_0(Ω)^d`, and `‖q‖_p ≤ C(ν‖∇u‖_p + ‖f‖)`, by de Rham's theorem of §3.1 (Galdi,
  §IV.1).

**Checks.**

- **Poiseuille flow.** In the channel `{0 < x₂ < 1}` of the plane, `u = (x₂(1 − x₂)/2, 0)`,
  `p = −x₁` solve the Stokes system with `ν = 1`, `f = 0`, `g = 0`: `−Δu₁ + ∂₁p = 1 − 1 = 0`. On
  the bounded part `(0, L) × (0, 1)` the pressure drop `p(0, x₂) − p(L, x₂) = L` is what drives the
  flow, and the mean-zero normalization fixes `p = L/2 − x₁`.
- The pressure is determined only up to constants without the normalization, since
  `∫ c div v = 0` for `v ∈ H¹₀`.

*Needs:* §2.3, §3.1; PDE §1.6 (the Lipschitz-domain predicate);
MixedAndNonconformingFiniteElements §1.1 and §1.2; Tau Ceti's Lax–Milgram theorem and
zero-boundary Poincaré inequality.

### 10.2 The Stokeslet

Define the Stokeslet `(U, P)` (`stokesletVelocity`, `stokesletPressure`):
`U_ij(x) = (δ_ij|x|^{2−d}/(d − 2) + x_ix_j|x|^{−d})/(2νω_d)` and `P_j(x) = x_j|x|^{−d}/ω_d` for
`d ≥ 3`; `U_ij(x) = (−δ_ij log|x| + x_ix_j|x|^{−2})/(4πν)` and `P_j(x) = x_j|x|^{−2}/(2π)` for
`d = 2`. Prove (`stokeslet_fundamentalSolution`, which states the distributional identities;
Galdi, §IV.2): `−νΔ(Ue_j) + ∇P_j = δ₀e_j` and `div(Ue_j) = 0` in the sense of distributions,
that is `−ν∫ Ue_j · Δφ − ∫ P_j div φ = φ_j(0)` and `∫ Ue_j · ∇ψ = 0` for test maps `φ` and test
functions `ψ`; and for `f ∈ C_c^∞(ℝ^d)^d`, `u = U * f` and `p = Σ_j P_j * f_j` solve the Stokes
system on `ℝ^d`. Here `ν > 0` can be weakened to `ν ≠ 0`, since `νU` does not depend on `ν`.

**Checks.**

- `d = 3`: `U = (δ/|x| + xxᵀ/|x|³)/(8πν)`, `P = x/(4π|x|³)`, and the stress flux
  `∫_{|x|=1} (−P_j I + ν(∇Ue_j + (∇Ue_j)ᵀ)) x dH² = −e_j`.
- **Kelvin's limit.** As `λ → ∞` with `μ = ν`, Kelvin's matrix of §4.4 tends to `U` entrywise,
  and `−λ div(Γe_j)` tends to `P_j`.

*Needs:* §4.4; Mathlib's integration by parts on the whole space (the equations are pairings with
test functions).

### 10.3 Interior regularity

Prove (`exists_stokes_h2_interior`, which states the case `k = 0` without the estimate; Galdi,
§IV.4): if `(u, p) ∈ H¹(B_R)^d × L²(B_R)` is a weak solution with
`f ∈ H^k(B_R)^d` and `g ∈ H^{k+1}(B_R)`, then `u ∈ H^{k+2}(B_{R/2})^d` and
`p ∈ H^{k+1}(B_{R/2})`, with the corresponding estimate; for smooth `f, g` the solution is smooth.
Route: difference quotients in every direction, controlled by the local energy bound and the
pressure estimate of §10.1 on balls, then induction.

**Checks.**

- For `g = 0`, taking the divergence gives `Δp = div f`, and taking the curl in the plane gives
  `νΔ ω = −curl f` for `ω = ∂₁u₂ − ∂₂u₁`: for `f = 0` both `p` and `ω` are harmonic, as the smooth
  regularity predicts.

*Needs:* §6.2 (difference quotients), §10.1; PDE §1.4 (higher-order Sobolev embeddings); Tau Ceti's
`L²` difference-quotient criterion and `Wkp`.

### Dependencies

Layers 2–4 and 6; PDE §1.4 and §1.6; MixedAndNonconformingFiniteElements §1.1 and §1.2; Tau Ceti's
Lax–Milgram theorem, zero-boundary Poincaré inequality, `L²` difference-quotient criterion and
`Wkp`; Mathlib's integration by parts.

## Scope and ownership

This roadmap owns, for linear second-order systems in divergence form with `N ≥ 1` unknowns: the
Legendre and Legendre–Hadamard conditions, the symbol and its invertibility, the null Lagrangians
and the change of variables of the conditions; Hadamard's necessary condition at `C¹` minimizers in
`d` variables; Gårding's inequality for systems with constant, uniformly continuous and Legendre
coefficients, with the optimality of the constant; the boundedness of the energy form of systems,
the coercive Dirichlet problem and the Fredholm alternative for systems; Bogovskiĭ's operator on
domains star-shaped with respect to a ball, its `W^{k,p}` bounds for `1 < p < ∞`, and the right
inverse of the divergence from `W^{k,p}_0 ∩ L^p_0` to `W^{k+1,p}_0` on bounded connected Lipschitz
domains for every `k` and `p`; Nečas' inequality and de Rham's theorem in `W^{−1,p}`; Korn's first
inequality on every open set, the rigid motions, Korn's second inequality, Korn's inequality modulo
rigid motions and on functions vanishing on a part of the boundary; elasticity tensors, isotropic
and cubic, positive definiteness against strong ellipticity; the displacement, traction and mixed
problems of linear elasticity with the compatibility of the traction problem; Betti's and
Clapeyron's theorems; Kelvin's fundamental solution; linear isotropic Cosserat elasticity; plane
strain, plane stress, Airy's stress function and the Kolosov–Muskhelishvili representation; interior
Caccioppoli, `H^k`, Campanato and Schauder estimates for systems; `C^{k+1,1}` domains for `k ≥ 1`,
and `H²` and `H^{k+2}` regularity up to the boundary of the Dirichlet problem for systems and of the
traction problem; interior `Lᵖ` estimates for systems with constant and continuous coefficients; De
Giorgi's counterexample, Meyers' theorem for systems and Hölder continuity of solutions of systems
in the plane; and the stationary Stokes system on bounded Lipschitz domains with its pressure in
`Lᵖ`, the Stokeslet, and interior regularity.

- **PDE** treats scalar equations: its scope states that every statement there is scalar. It owns
  the Sobolev embeddings (§1.4), the Sobolev–Poincaré inequality (§1.5), Lipschitz domains with
  their trace, extension and compactness theorems (§1.6), Hölder and Campanato spaces (§1.7),
  functions vanishing on a boundary part with the Poincaré–Friedrichs inequality (§1.8),
  Calderón–Zygmund operators, the Riesz transforms and the Mihlin–Hörmander theorem (§2.3),
  Gehring's lemma, BMO and VMO (§2.4), the Newtonian potential (§3.4), and `C^{1,1}` domains (§9.1);
  nothing of these is restated here. Layers 1, 6–8 and §9.2 are the system forms of its scalar §4.1,
  §4.3, §5.1–§5.3 and §5.7, and §9.3 is the planar substitute for §5.4: this roadmap proves them for
  systems without consuming the scalar proofs, and follows the routes of PDE §4.1 and §4.3 in §1.3
  and §1.4. §9.1 has no scalar case: for `N = 1`, De Giorgi–Nash–Moser (PDE §5.4) makes weak
  solutions bounded.
- **MixedAndNonconformingFiniteElements** owns the Babuška–Brezzi theorem (§1.1) with its a priori
  bounds (§1.2), which §10.1 consumes, and the continuous inf-sup condition of the Stokes problem,
  the surjectivity of the divergence onto `L²_0(Ω)` with a bound (§7.1). §2.3 here implies the
  latter at `p = 2`, `k = 0` with a linear operator and proves it for every `p` and every order;
  §10.1 takes its inf-sup condition from §2.3, and neither roadmap consumes the other's right
  inverse of the divergence.
- **PseudodifferentialOperators** owns, in §6.2, the regularity of elliptic operators with smooth
  coefficients, including square systems with invertible principal symbol; §6.2 here proves the
  finite-regularity, weak-solution form for divergence-form systems and compares the two.
- **RiemannianGeometry** owns, in R5b and R5c, the Dirichlet problem for symmetric Schrödinger
  operators `∇*∇ + K` on Riemannian vector bundles, with regularity up to the boundary. Read in a
  chart, their principal part is the scalar metric symbol times the identity, the case
  `A = a ⊗ I_N` of Layers 1, 6 and 7; this roadmap is Euclidean and consumes nothing from it.
- **StokesReciprocity** owns the reciprocal identities of classical Stokes flows and leaves Stokes
  existence theory, weak tractions, exterior-domain limits, Stokeslets and slender-body estimates
  outside its scope. Layer 10 owns the Dirichlet existence theory on bounded Lipschitz domains and
  the Stokeslet on `ℝ^d`; the other items are outside this roadmap too.
- **IncompressibleFluids** owns, on the whole space, the weak divergence, the Leray projection and
  the time-dependent theory, and leaves domains with boundary and the periodic setting outside its
  scope. Layer 10 is stationary, and treats bounded Lipschitz domains and the Stokeslet on `ℝ^d`.
- **SobolevDifferentialForms** owns the Hodge theory of differential forms and leaves Bogovskiĭ and
  regularized Poincaré operators on forms outside its scope. Layer 2 builds Bogovskiĭ's operator
  only for the divergence of vector fields, the top degree of the de Rham complex.
- **BanachSpaceTheory** owns the duality `(Lᵖ(μ))* ≅ L^q(μ)` (§5.6), which de Rham's theorem in
  §3.1 consumes.
- **HalfSpaceElasticityAndHertzContact** states, in its §1.2, Kelvin's solution in `ℝ³` for
  `μ ≠ 0`, `λ + 2μ ≠ 0`, with its smoothness and decay; its distributional identity is the case
  `d = 3` of the identity of §4.4. §4.4 states the identity in every dimension `d ≥ 2`, in matrix
  form, with the symmetry and homogeneity of `Γ` and the solution formula `u = Γ * f`, and consumes
  nothing from that roadmap. Either identity gives the other at `d = 3` (take `F = e_j`, or sum over
  `j`, each column being integrable), after identifying `ι` with `Fin 3`, computing `ω₃ = 4π` and
  matching the two forms of the operator. Its point loads on the half-space and Hertz's contact
  theory are outside this roadmap, and it leaves Korn's inequalities, the Lamé system on bounded
  domains and Betti's and Clapeyron's theorems, which Layers 3 and 4 own, outside its scope.
- **ClassicalCalculusOfVariations** owns, in its §2.2, Legendre's necessary condition for curves at
  weak local minima; for a Lagrangian `F(y′)` it implies the case `d = 1` of §1.2, which §1.2 proves
  with the other dimensions without consuming it.
- **Prior formalization.** [PDEAtlas](https://github.com/lean-dojo/PDEAtlas) (Apache-2.0, read at
  commit `bf55108`) proves the Legendre–Hadamard condition at interior points for `C²` maps that
  minimize along every compactly supported smooth direction
  (`lagrangian_hessian_rankOne_nonneg_of_isLocalMin` in
  `PDE/CalculusOfVariations/SecondVariation/Legendre.lean`), the necessary condition of §1.2 for
  `C²` maps and Lagrangians depending also on `u` and `x`; §1.2 is developed independently and
  consumes nothing from it. Google DeepMind's
  [formal-papers](https://github.com/google-deepmind/formal-papers) (Apache-2.0, read at commit
  `91adefe6`), a library built on Tau Ceti, has in `PaperLib/Analysis/EllipticBoundarySystems/`
  Lean proofs (the files named have no `sorry`; the files they import were not read) of: the
  hierarchy of ellipticity conditions for constant coefficients with the thresholds of the isotropic
  tensors (`LegendreHadamard.lean`); for `p = 2`, the identity of §3.2 and Korn's first inequality
  on `H¹₀`, the rigid motions, Korn's inequality for `H¹` maps vanishing on a boundary part of
  positive surface measure of a connected bounded Lipschitz domain, and Korn's second inequality on
  bounded Lipschitz domains (`KornElasticity.lean`, `KornClampedProof.lean`,
  `KornInequalityProof.lean`); the weak displacement and mixed problems for isotropic tensors with
  `μ > 0`, `2μ + dλ > 0` (`KornElasticity.lean`), and the `H^{k+2}` regularity of the mixed problem
  on bounded `C^{k+2,γ}` domains whose Dirichlet and traction parts are separated
  (`MixedLame.lean`, `LameRegularity.lean`); and Bogovskiĭ's right inverse of the divergence in
  `L^q` on bounded connected Lipschitz domains of `ℝ³` (`BogovskiiLipschitzExistence.lean`). This
  roadmap was written without it and consumes nothing from it.
- Not part of this roadmap: Schauder and `Lᵖ` estimates up to the boundary for systems; the
  Lopatinskii–Shapiro condition and the Agmon–Douglis–Nirenberg theory of general boundary
  problems; Stokes regularity up to the boundary (Cattabriga's theorem), and weak tractions,
  exterior-domain limits and slender-body estimates for the Stokes system; systems with `VMO`
  coefficients; the regularity of mixed problems and of problems on domains with corners; Lions'
  lemma for distributions and the identification of `{u ∈ Lᵖ : e(u) ∈ Lᵖ}` with `W^{1,p}`; boundary
  integral equations for systems; nonlinear elasticity, nonlinear Cosserat models, plates, shells
  and rods; elastodynamics; contact problems; and homogenization.

## Exact supplier contracts

### From Mathlib

At the revision `1b1ccf4` pinned by the content repository's `lake-manifest.json`:

- `Matrix`, `Matrix.mulVec` and `dotProduct` (`Mathlib/Data/Matrix/Mul.lean`) and
  `EuclideanSpace.proj` (`Mathlib/Analysis/InnerProductSpace/PiL2.lean`): the coefficient tensors
  acting on gradient matrices, and coordinates; `ContinuousLinearMap.compLp`
  (`Mathlib/MeasureTheory/Function/LpSpace/Basic.lean`), the coordinates of a gradient in `Lᵖ`, used
  in `partialLp` and `strainLp`.
- `MeasureTheory.Lp.fourierTransformₗᵢ` (`Mathlib/Analysis/Fourier/LpSpace.lean`), Plancherel on
  `L²`, used in §1.3 and §2.2.
- `integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable`
  (`Mathlib/Analysis/Calculus/LineDeriv/IntegrationByParts.lean`), integration by parts on the
  whole space, used to prove the equations of §4.4 and §10.2, which are stated as pairings with
  test functions.
- `iteratedFDeriv` (`Mathlib/Analysis/Calculus/ContDiff/FTaylorSeries.lean`) and
  `hasFDerivAt_integral_of_dominated_of_fderiv_le`
  (`Mathlib/Analysis/Calculus/ParametricIntegral.lean`): second derivatives and differentiation
  under the integral sign, used in §1.2 and §2.1.
- `tendsto_integral_exp_inner_smul_cocompact`
  (`Mathlib/Analysis/Fourier/RiemannLebesgueLemma.lean`): the Riemann–Lebesgue lemma, used in §1.2.
- `ContDiffBump` (`Mathlib/Analysis/Calculus/BumpFunction/Basic.lean`): smooth bump functions, from
  which the cutoffs of §1.3 and §2.3 are built.
- `convexHull` (`Mathlib/Analysis/Convex/Hull.lean`): the support of Bogovskiĭ's field in §2.1.
- `integral_mul_le_Lp_mul_Lq_of_nonneg` (`Mathlib/MeasureTheory/Integral/Bochner/Basic.lean`) and
  `MeasureTheory.lintegral_lintegral_swap` (`Mathlib/MeasureTheory/Measure/Prod.lean`): Hölder's
  inequality and Tonelli's theorem, for Schur's test in §2.2.
- `measurePreserving_homeomorphUnitSphereProd`
  (`Mathlib/MeasureTheory/Constructions/HaarToSphere.lean`): polar coordinates, used for the
  fluxes of §4.4.
- `contDiffAt_norm` (`Mathlib/Analysis/InnerProductSpace/Calculus.lean`) and
  `contDiffAt_rpow_of_ne` (`Mathlib/Analysis/SpecialFunctions/Pow/Deriv.lean`): the smoothness of
  `x|x|^{−γ}` off `0`, used in §9.1.
- `EuclideanSpace.volume_ball` (`Mathlib/MeasureTheory/Measure/Lebesgue/VolumeOfBalls.lean`): the
  area of the unit sphere `ω_d = d · vol(B₁)` in the normalizations of §4.4 and §10.2.
- `Complex.IsExactOn` and `DifferentiableOn.isExactOn_ball`
  (`Mathlib/Analysis/Complex/HasPrimitives.lean`): holomorphic functions with a primitive, and
  their existence on discs, used in §5.3.
- `UniformContinuousOn`, `HolderOnWith`, `MeasureTheory.MemLp`, `MeasureTheory.eLpNorm`,
  `StrongDual` and the Bochner integral.
- Mathlib has no Sobolev spaces of maps, no Korn inequality, no Bogovskiĭ operator and no theory of
  elliptic systems.

### From Tau Ceti

At the revision `2fd255d` pinned by the content repository's `lake-manifest.json` (file paths under
`TauCeti/`):

- `W1p`, `W1p0` and `Wkp0` (`Analysis/Sobolev/W1p/Basic.lean`, `Analysis/Sobolev/W1p/Zero.lean`,
  `Analysis/Sobolev/Wkp/Zero.lean`) with `W1p.gradient` and `W1p.value`: the scalar Sobolev spaces
  whose families are the spaces of maps here, and `Wkp` (`Analysis/Sobolev/Wkp/Basic.lean`) with
  `Wkp.value`, used in Layers 6–8 and §10.3.
- `Wkp0.denseRange_ofTestFunctionₗ` (`Analysis/Sobolev/Wkp/Zero.lean`): the density of test
  functions, used in §1.1, §1.3, §2.2, §3.2 and §8.1.
- `W1p0.extendByZeroL` (`Analysis/Sobolev/W1p/Extension.lean`): extension by zero, used in §1.3,
  §3.2 and §7.1.
- `W1p.contDiffSMul` (`Analysis/Sobolev/W1p/Multiplication.lean`) and its `Wkp` analogue
  (`Analysis/Sobolev/Wkp/Multiplication.lean`): products with smooth cutoffs, used in §6.1 and
  §8.1.
- `W1p.norm_value_le_mul_norm_gradient_of_subset_ball` (`Analysis/Sobolev/Poincare/W1p0.lean`): the
  zero-boundary Poincaré inequality on sets contained in a ball, used in §1.4, §4.2, §5.1 and
  §10.1.
- `W1p0.isCompactOperator_valueL` (`Analysis/Sobolev/RellichKondrachov.lean`): the compact embedding
  `H¹₀(Ω) → L²(Ω)` on a bounded open set, used in §1.4.
- `IsCoercive.solutionOfFunctional` (`Analysis/InnerProductSpace/LaxMilgram.lean`): the
  Lax–Milgram theorem, used in §1.4, §4.2, §5.1 and §10.1.
- `TauCeti.isFredholm_one_sub` (`Analysis/Fredholm/CompactPerturbation.lean`): `1 − K` is
  Fredholm for compact `K`, used in §1.4.
- `TauCeti.exists_eLpNorm_fourierMultiplierCLM_le_of_norm_iteratedFDeriv_le`
  (`Analysis/Fourier/MihlinHormander.lean`): the Mihlin–Hörmander theorem of PDE §2.3, which Tau
  Ceti has at this revision; §3.2 and §8.1 cite it as PDE §2.3.
- `MeasureTheory.MemLp.eLpNorm_le_of_forall_enorm_integral_mul_le`
  (`MeasureTheory/Function/Lp/Duality.lean`): the `L^q` norm as a supremum of pairings with simple
  functions, used in §3.1 for Nečas' inequality.
- `W1p.differenceQuotient` (`Analysis/Sobolev/W1p/DifferenceQuotient.lean`), `W1p.translate`
  (`Analysis/Sobolev/W1p/Translation.lean`) and `W1p.compL`
  (`Analysis/Sobolev/W1p/ChangeOfVariables.lean`): difference quotients, translations and changes of
  variables, used in §1.1, §6.2 and Layer 7.
- `TauCeti.exists_norm_le_hasWeakLineDerivOn_of_frequently_eLpNorm_inv_mul_sub_le`
  (`Analysis/Sobolev/DifferenceQuotient.lean`): the `L²` difference-quotient criterion, a function
  whose difference quotients in a direction stay bounded in `L²` on compact sets has a weak
  derivative in that direction in `L²`, used in §6.2, Layer 7 and §10.3.
- `W1p.morreyRepresentative` with `W1p.holderWith_morreyRepresentative`
  (`Analysis/Sobolev/W1p/Morrey.lean`) and the interior version
  `W1p.exists_holderOnWith_preciseRepresentative` (`Analysis/Sobolev/W1p/InteriorMorrey.lean`):
  Morrey's embedding, used in §9.3.

### From TauCetiRoadmap.PDE

`Suggested.lean` imports `TauCetiRoadmap.PDE.Suggested` for `TauCetiRoadmap.PDE.IsLipschitzDomain`
and `TauCetiRoadmap.PDE.w1pVanishingOnSubmodule`.

- §1.4 (A4): the higher-order Sobolev embeddings, consumed in §6.2, §6.3, §8.2 and §10.3.
- §1.5 (A5): the Sobolev–Poincaré inequality on balls, consumed in §9.2.
- §1.6 (A6): the Lipschitz-domain predicate `IsLipschitzDomain`, the trace, and the compactness of
  `W^{1,p}(Ω) → Lᵖ(Ω)` (`isCompactOperator_valueL_of_isLipschitzDomain`), consumed in §2.3, §3.1,
  §3.3, §4.2, §5.1, Layer 7 and §10.1.
- §1.7 (A7): the Campanato spaces, which Tau Ceti has at this revision
  (`MeasureTheory/Function/Campanato.lean`), and the Campanato characterization of Hölder spaces,
  consumed in §6.3.
- §1.8 (A8): the space `W^{1,p}_Γ(Ω)` of functions with vanishing trace on `Γ`
  (`w1pVanishingOnSubmodule`), consumed in §3.3 and §4.2.
- §2.3 (B10): Calderón–Zygmund operators with their `Lᵖ` bound (`CalderonZygmundOperator`,
  `CalderonZygmundOperator.eLpNorm_le`), the Riesz transforms and the Mihlin–Hörmander theorem,
  consumed in §2.2, §3.2, §8.1 and §8.2.
- §2.4 (B11): Gehring's lemma with a right side `h`, consumed in §9.2 in the form of
  Giaquinta–Martinazzi, Theorem 6.38, which PDE §2.4 cites: for `h ∈ L^r` with `r > q`,
  `g ∈ L^s_loc` with its estimate for every `s ∈ [q, q + ε)`, `ε` depending also on `r`.
- §3.4 (C15): the Newtonian potential, consumed in §8.2.
- §4.1 (D16): the absorption of lower-order terms in Gårding's inequality, followed in §1.3.
- §4.3 (D18): the route of the Fredholm alternative through a compact perturbation, followed in
  §1.4.
- §5.1 (E20): interior `H²` and `Hᵏ` estimates for scalar equations, compared in §6.2.
- §9.1 (X2.1): `C^{1,1}` domains, the Lipschitz predicate of §1.6 with `C^{1,1}` graph functions,
  consumed in Layer 7.

### From TauCetiRoadmap.MixedAndNonconformingFiniteElements

- §1.1: the Babuška–Brezzi theorem, existence and uniqueness of the mixed problem under the inf-sup
  condition and coercivity on the kernel (`existsUnique_mixedSolution_of_infSup`), consumed in
  §10.1.
- §1.2: the a priori bounds of the mixed problem (`norm_le_of_isMixedSolution`), consumed in §10.1.
- §7.1: the continuous inf-sup condition of the Stokes problem on bounded connected Lipschitz
  domains, compared in §2.2 and §2.3. It is stated for Tau Ceti's `Set.IsLipschitzDomain` and that
  roadmap's own `w1pDiv`, and §10.1 takes the inf-sup condition from §2.3 instead.

### From TauCetiRoadmap.BanachSpaceTheory

- §5.6: the isometric duality `(Lᵖ(μ))* ≅ L^q(μ)` for `1 < p < ∞` by `φ_g(f) = ∫ f g`
  (`exists_lpDualEquiv`), consumed in §3.1 for de Rham's theorem.

### From TauCetiRoadmap.PseudodifferentialOperators

- §6.2: elliptic regularity for operators with smooth coefficients, including square systems with
  invertible principal symbol, compared in §6.2.

## References

- C. Amrouche, V. Girault, *Decomposition of vector spaces and application to the Stokes problem in
  arbitrary dimension*, Czechoslovak Math. J. 44 (1994), 109–140 (§3.1).
- M. E. Bogovskiĭ, *Solution of the first boundary value problem for an equation of continuity of
  an incompressible medium*, Soviet Math. Dokl. 20 (1979), 1094–1098 (§2.1).
- P. G. Ciarlet, *Mathematical Elasticity, Vol. I: Three-Dimensional Elasticity*, Studies in
  Mathematics and its Applications 20, North-Holland, 1988: Chapter 6 (Layer 4, §7.2), with §6.3
  (§3.2, §3.3).
- E. De Giorgi, *Un esempio di estremali discontinue per un problema variazionale di tipo
  ellittico*, Boll. Un. Mat. Ital. (4) 1 (1968), 135–137 (§9.1).
- R. G. Durán, *An elementary proof of the continuity from `L²_0(Ω)` to `H¹_0(Ω)^n` of Bogovskii's
  right inverse of the divergence*, Rev. Un. Mat. Argentina 53 (2012), no. 2, 59–78 (§2.2).
- G. P. Galdi, *An Introduction to the Mathematical Theory of the Navier–Stokes Equations:
  Steady-State Problems*, 2nd ed., Springer Monographs in Mathematics, Springer, 2011: §III.3 with
  Lemma III.3.1 (Layer 2, §3.1), §III.5 (§3.1), §§IV.1, IV.2, IV.4 (Layer 10).
- M. Giaquinta, L. Martinazzi, *An Introduction to the Regularity Theory for Elliptic Systems,
  Harmonic Maps and Minimal Graphs*, 2nd ed., Lecture Notes Scuola Normale Superiore di Pisa 11,
  Edizioni della Normale, 2012: Chapters 3–7 and 9 (Layers 1, 6–9), Theorem 6.38 (§9.2).
- G. Kirsch, *Die Theorie der Elastizität und die Bedürfnisse der Festigkeitslehre*, Zeitschrift
  des Vereines deutscher Ingenieure 42 (1898), 797–807 (§5.3).
- A. E. H. Love, *A Treatise on the Mathematical Theory of Elasticity*, 4th ed., Cambridge
  University Press, 1927: §§130–132 (§4.4).
- W. McLean, *Strongly Elliptic Systems and Boundary Integral Equations*, Cambridge University
  Press, 2000: Theorem 4.6 (§1.3), Theorem 4.18 (Layer 7), Chapter 10 (§4.4).
- N. G. Meyers, *An `Lᵖ`-estimate for the gradient of solutions of second order elliptic divergence
  equations*, Ann. Scuola Norm. Sup. Pisa (3) 17 (1963), 189–206 (§9.2).
- N. I. Muskhelishvili, *Some Basic Problems of the Mathematical Theory of Elasticity*, Noordhoff,
  Groningen, 1953: Chapter 5 (§5.3).
- J. Nečas, *Direct Methods in the Theory of Elliptic Equations*, Springer Monographs in
  Mathematics, Springer, 2012: Chapter 3 (§3.1).
- J. A. Nitsche, *On Korn's second inequality*, RAIRO Anal. Numér. 15 (1981), 237–248 (§3.3).
- W. Nowacki, *Theory of Asymmetric Elasticity*, Pergamon Press, 1986: Chapter 1 (§5.1).
- O. A. Oleinik, A. S. Shamaev, G. A. Yosifian, *Mathematical Problems in Elasticity and
  Homogenization*, Studies in Mathematics and its Applications 26, North-Holland, 1992: Chapter I
  (§3.2).
