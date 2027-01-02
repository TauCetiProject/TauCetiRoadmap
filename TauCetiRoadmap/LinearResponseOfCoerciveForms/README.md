# Roadmap: linear response of coercive forms

**Summary.** Many linear problems in analysis ask for the vector `x` with
`A(x, y) + M(x, y) = ⟨b, y⟩` for all `y`, where `A` is a symmetric coercive form on a Hilbert space
and `M` is skew. The vector `x` is the response to the source `b`, and the numbers `⟨a, x⟩`, for
other sources `a`, are the coefficients of interest. The form `A` describes dissipation and `M` a
transport or a rotation: diffusion with convection, the kinetic equation of a gas linearized at
equilibrium, or conduction in a magnetic field. This roadmap proves the relations and bounds between
these coefficients, and determines how many of them are independent if the problem is symmetric
under rotations. Its main theorems are the following.

- The response operators of `A + M` and `A − M` are adjoint. This is the Onsager–Casimir reciprocity
  of transport coefficients.
- The skew part does not raise any diagonal coefficient, and the diagonal coefficients of `A + M`
  are the greatest values of an explicit concave quadratic functional.
- Without a skew part, trial spaces give lower bounds that increase with the space. With a skew part
  they do not. Elimination of a subspace has the opposite behaviour: a skew part does not lower the
  quadratic form that remains.
- If `εx′ = b(t) − (A + M)x`, and the response `x̄(t)` to `b(t)` has `‖x̄′‖ ≤ K`, then
  `‖x(t) − x̄(t)‖ ≤ e^{−ct/ε}‖x(0) − x̄(0)‖ + εK/c`, with `c` the coercivity constant of `A`.
- In `ℝ³` the linear maps of vectors that commute with the rotations about an axis form a space of
  dimension three, and those of symmetric trace-free matrices one of dimension five. Hence a
  response with this symmetry has three coefficients for sources that are vectors and five for
  sources that are trace-free matrices, with signs, bounds and parities that follow from the first
  two items.

Existence and uniqueness of the response is the Lax–Milgram theorem, which is consumed from the
libraries. Discrete problems with their well-posedness and error estimates belong to
[GalerkinMethodsAndLagrangeFiniteElements](../GalerkinMethodsAndLagrangeFiniteElements/README.md)
and [MixedAndNonconformingFiniteElements](../MixedAndNonconformingFiniteElements/README.md).
Isotropic tensors of rank four belong to
[EllipticSystemsAndElasticity](../EllipticSystemsAndElasticity/README.md) and
[QuasilinearHyperbolicSystems](../QuasilinearHyperbolicSystems/README.md); here the symmetry is that
about an axis.

Layer 1 treats coercive forms on a real Hilbert space: the response operator, reciprocity, the
variational principle, subspaces, and relaxation. Layer 2 treats the maps that commute with
rotations, and combines them with Layer 1 in the transport tensors.

## Conventions

- **Space and forms.** `V` is a real Hilbert space. `A` and `M` are bounded bilinear forms on `V`,
  `A` is symmetric and coercive (Mathlib `IsCoercive`), and `M` is skew, `M(x, x) = 0`. Then `A + M`
  is coercive with the constant of `A`. A form is bounded from below by `c` if `c‖x‖² ≤ B(x, x)` for
  all `x`. Witness: on `ℝ²`, `A(x, y) = ⟨x, y⟩` and `M(x, y) = ⟨Jx, y⟩`.
- **Arguments.** In `B(x, y)` the response is the first argument and the test vector is the second.
  Exchanging them replaces `M` by `−M`.
- **Coefficients.** For vectors `b_i` in `V`, `T_ij(M) = ⟨b_i, 𝓡_{A+M} b_j⟩`, with the response
  operator `𝓡` of §1.1. The coefficient `T_ii` is called diagonal.
- **Rotations.** A rotation of `ℝ^d` is an element of `SO(d)`. `J` is the rotation of `ℝ²` by a
  quarter turn, `J(1, 0) = (0, 1)`. For a unit vector `e` in `ℝ³` the rotations about the axis `e`
  are the rotations that fix `e`. The inner product of symmetric matrices is `tr(VW)`.

## Layer 1: the response of a coercive form

### 1.1 The response operator

For a coercive form `B` and `b ∈ V` let `𝓡_B b` be the vector with `B(𝓡_B b, y) = ⟨b, y⟩` for all
`y`. It is Tau Ceti's `IsCoercive.solutionOfInner`, the inverse of Mathlib's Lax–Milgram equivalence
`IsCoercive.continuousLinearEquivOfBilin`; existence and uniqueness are consumed.

- **Coercivity.** For a coercive `B` the form `B^†(x, y) = B(y, x)` is coercive (`isCoercive_flip`),
  and `A + M` is coercive (`isCoercive_add`). The proofs are given in `Suggested.lean`; they show
  that the constants are those of `B` and `A`.
- **Bounds.** Let `c > 0` and `c‖x‖² ≤ B(x, x)` for all `x`. Then `‖𝓡_B b‖ ≤ ‖b‖/c`, which is Tau
  Ceti's `ContinuousLinearMap.norm_ringInverse_apply_le_of_coercive`, and `⟨b, 𝓡_B b⟩ ≥ c‖𝓡_B b‖²`,
  which is positive for `b ≠ 0`.
- **Dissipation** (`inner_solutionOfInner_add`). For `x = 𝓡_{A+M} b`, `⟨b, x⟩ = A(x, x)`: the skew
  part does not contribute. This is the equation with `y = x`; the proof is given in
  `Suggested.lean`.
- **Dependence on the form** (`norm_solutionOfInner_sub_le`). If `B₁` and `B₂` are coercive with the
  constants `c₁` and `c₂`, then `‖𝓡_{B₁} b − 𝓡_{B₂} b‖ ≤ ‖B₁ − B₂‖‖b‖/(c₁c₂)`. Route:
  `x = 𝓡_{B₁} b − 𝓡_{B₂} b` satisfies `B₁(x, y) = (B₂ − B₁)(𝓡_{B₂} b, y)`; take `y = x`.

*Needs:* Mathlib `IsCoercive`, `IsCoercive.continuousLinearEquivOfBilin`; Tau Ceti
`IsCoercive.solutionOfInner`, `ContinuousLinearMap.norm_ringInverse_apply_le_of_coercive`.

**Checks.**

- `V = ℝ²`, `A = λ⟨·, ·⟩`, `M(x, y) = Ω⟨Jx, y⟩`: the response is `(λ − ΩJ)/(λ² + Ω²)`.
- For `λ = 0` and `Ω ≠ 0` the form is not coercive although its operator is invertible.
- The bound of the difference is attained on `V = ℝ` by `B₁ = c₁` and `B₂ = c₂`:
  `|1/c₁ − 1/c₂| = |c₂ − c₁|/(c₁c₂)`.

### 1.2 Reciprocity

- **Reciprocity** (`inner_response_flip`). For a coercive `B` and `B^†(x, y) = B(y, x)`,
  `⟨a, 𝓡_B b⟩ = ⟨b, 𝓡_{B^†} a⟩`. For `B = A + M`, `B^† = A − M`: the coefficients
  `T_ij(M) = ⟨b_i, 𝓡_{A+M} b_j⟩` satisfy the Onsager relation `T_ij(M) = T_ji(−M)`. The proof is
  given in `Suggested.lean`.
- **Parity.** A corollary of uniqueness: let `R` be a linear isometric involution of `V` that leaves
  `A` and `M` invariant, and let `R b_i = ε_i b_i` with `ε_i = ±1`. Then `T_ij = ε_i ε_j T_ij`, so
  coefficients between sources of opposite parity vanish.
- **Casimir's relation** (`inner_response_comm_of_parity`). Let `R` be a linear isometry of `V` onto
  itself that leaves `A` invariant, with `M(Rx, Ry) = −M(x, y)` and `R b_i = ε_i b_i` for numbers
  `ε_i`. Then `T_ij(M) = ε_i ε_j T_ji(M)`. Route: `R 𝓡_{A+M} b_j = ε_j 𝓡_{A−M} b_j`, and
  reciprocity.

Onsager's principle for the thermal conductivity and the viscosity of a gas is Lifshitz–Pitaevskii
§9, pp. 27–28; in a magnetic field it is their (13.11) and (13.16), §13, pp. 44–45.

*Needs:* §1.1; Mathlib `ContinuousLinearMap.flip`.

**Checks.**

- In §1.1's first Check, `T_12(Ω) = −T_12(−Ω) = T_21(−Ω)`.
- With `R` the reflection `(x₁, x₂) ↦ (x₁, −x₂)` there, `M(Rx, Ry) = −M(x, y)`, `ε₁ = 1`, `ε₂ = −1`,
  and `T_12 = −T_21`.
- If `M ≠ 0` then `T` is not symmetric in general: `T_12 = Ω/(λ² + Ω²) = −T_21` there.

### 1.3 The effect of the skew part and the variational principle

- **Monotonicity** (`inner_response_add_le`). `⟨b, 𝓡_{A+M} b⟩ ≤ ⟨b, 𝓡_A b⟩`. Route: for
  `x = 𝓡_{A+M} b`, `⟨b, x⟩² ≤ ⟨b, 𝓡_A b⟩ A(x, x)` by the Cauchy–Schwarz inequality of `A`, and
  `A(x, x) = ⟨b, x⟩`.
- **Equality.** `⟨b, 𝓡_{A+M} b⟩ = ⟨b, 𝓡_A b⟩` if and only if `M(𝓡_A b, ·) = 0`: equality in the
  Cauchy–Schwarz inequality gives `𝓡_{A+M} b = 𝓡_A b`.
- **The variational principle** (`isGreatest_inner_response`). For `x ∈ V` let `y(x)` be the vector
  with `A(y(x), ·) = M(x, ·)`. Then `⟨b, 𝓡_{A+M} b⟩` is the greatest value of
  `2⟨b, x⟩ − A(x, x) − A(y(x), y(x))`. Route: the value is attained at
  `x = ½(𝓡_{A+M} b + 𝓡_{A−M} b)`; as operators, the symmetric part of `(A + M)^{−1}` is
  `(A + M)^{−1}A(A − M)^{−1} = (A − MA^{−1}M)^{−1}`, the inverse of the coercive symmetric operator
  of the quadratic form `A(x, x) + A(y(x), y(x))`. The symmetrization is that of
  Fannjiang–Papanicolaou §3.1, (3.11)–(3.22), pp. 340–341, for the effective diffusivity of a
  periodic flow. A related principle in two variables, whose minimum value is zero, is
  Armstrong–Kuusi–Mourrat, Proposition 10.3, p. 396, with (10.7), p. 394.
- **No skew part** (consumed). For `M = 0` it is the principle that the exact solution maximizes
  `2⟨b, x⟩ − A(x, x)`, which is Tau Ceti's
  `IsCoercive.isMinOn_quadraticEnergy_toDual_iff_eq_solutionOfInner` with the value
  `IsCoercive.quadraticEnergy_toDual_solutionOfInner`. It is equivalent to the constrained form used
  for transport coefficients in Lifshitz–Pitaevskii §10, pp. 33–34. Each trial vector `x ≠ 0` gives
  the lower bound `⟨b, x⟩²/A(x, x)`.

*Needs:* §§1.1 and 1.2; Tau Ceti `IsCoercive.isMinOn_quadraticEnergy_toDual_iff_eq_solutionOfInner`,
`IsCoercive.quadraticEnergy_toDual_solutionOfInner`.


**Checks.**

- In §1.1's first Check the values are `λ/(λ² + Ω²) ≤ 1/λ`, and the quadratic form of the principle
  is `(λ + Ω²/λ)|x|²`.
- Off-diagonal coefficients are not lowered: `T_12` is `0` for `Ω = 0` and not for `Ω ≠ 0`.

### 1.4 Constraints and subspaces

- **Degenerate forms.** Let `A` be symmetric and nonnegative and coercive on a closed subspace `U`,
  and `M` skew. For `b ∈ V` there is a unique `x ∈ U` with `(A + M)(x, y) = ⟨b, y⟩` for all `y ∈ U`,
  and §§1.1–1.3 apply to the forms restricted to `U` with the source `P_U b`, `P_U` the orthogonal
  projection onto `U`. If `U = N^⊥` with `N = ker A` and `M(N, U) = 0`, then for `b ∈ U` the
  equation holds for all `y ∈ V`, and it has no solution in `V` for `b ∉ U` when `M(N, V) = 0`.
- **Nested subspaces, no skew part** (`inner_sub_inner_eq_of_le`). For subspaces `U₁ ⊆ U₂` with
  solutions `x₁ ∈ U₁`, `x₂ ∈ U₂` of `A(x_i, y) = ⟨b, y⟩` for all `y ∈ U_i`,
  `⟨b, x₂⟩ − ⟨b, x₁⟩ = A(x₂ − x₁, x₂ − x₁)`. The proof is given in `Suggested.lean`; Tau Ceti's
  `ContinuousLinearMap.quadraticEnergy_add_of_forall_apply_eq` gives another. For a nonnegative `A`
  it follows that the lower bounds of §1.3 increase with the trial space.
- **Elimination** (`schur_le_schur_add`). Let `A` be symmetric and nonnegative, let `U` be a
  subspace and `x ∈ V`, and let `p, q ∈ U` satisfy `(A + M)(x + p, y) = 0` and `A(x + q, y) = 0` for
  all `y ∈ U`. Then `A(x + q, x) ≤ (A + M)(x + p, x)`. The proof is given in `Suggested.lean`: the
  two numbers are `A(x + q, x + q)` and `A(x + p, x + p)`, and `x + q` minimizes `A` on `x + U`.
- **Schur complements.** If `U` is closed and `A` is coercive on it, there is exactly one such `p`
  and one such `q`, by the Lax–Milgram theorem on `U`. The two numbers are then quadratic forms in
  `x`, those of the Schur complements of `A + M` and `A`. So a skew part does not lower a Schur
  complement, while it does not raise the response. An example is the effective diffusivity of a
  periodic flow without mean drift, which is at least the molecular diffusivity:
  Fannjiang–Papanicolaou, (3.18)–(3.20), p. 341. There `V` is the space of square-integrable
  periodic vector fields, `U` that of the gradients of periodic functions, `x` a constant unit
  vector, `A` the `L²` inner product, for the molecular diffusivity one, and `M(F, G) = ⟨HF, G⟩`
  with the skew matrix `H` of the flow; the two numbers are `1` and the effective diffusivity.

*Needs:* §§1.1 and 1.3; Tau Ceti `ContinuousLinearMap.quadraticEnergy_add_of_forall_apply_eq`.


**Checks.**

- *With a skew part the bounds are not monotone.* On `ℝ²` with `A` the identity,
  `M(x, y) = 2⟨Jx, y⟩` and `b = e₁`, the coefficient is `1` for the subspace `ℝe₁` and `1/5` for
  `ℝ²`.
- Elimination, same example: the Schur complement on `ℝe₁` is `1 + 4 = 5`, while that of `A` is `1`.

### 1.5 Relaxation to the response

- **Relaxation** (`norm_sub_solutionOfInner_le`). Let `B` be a form with `c‖x‖² ≤ B(x, x)`, `c > 0`,
  let `ε > 0`, and let `x : [0, ∞) → V` be differentiable with
  `ε⟨x′(t), y⟩ = ⟨b(t), y⟩ − B(x(t), y)` for all `y`. If `x̄(t) = 𝓡_B b(t)` is differentiable with
  `‖x̄′(t)‖ ≤ K`, then `‖x(t) − x̄(t)‖ ≤ e^{−ct/ε}‖x(0) − x̄(0)‖ + εK/c`. For a constant `b` one
  takes `K = 0`. Route: let `z = x − x̄` and `v_δ = (‖z‖² + δ²)^{1/2}` for `δ > 0`. Then
  `⟨εz′, y⟩ = −B(z, y) − ε⟨x̄′, y⟩` gives `v_δ′ ≤ −(c/ε)v_δ + cδ/ε + K`; apply Grönwall's inequality
  in the form that admits the negative constant `−c/ε`, and let `δ → 0`.

*Needs:* §1.1; Mathlib `le_gronwallBound_of_liminf_deriv_right_le`.

**Checks.**

- `V = ℝ`, `A = c`, `b(t) = ct`: `x̄(t) = t`, `K = 1`, and the solution with `x(0) = 0` is
  `t − (ε/c)(1 − e^{−ct/ε})`, which approaches the bound `ε/c`.
- For `B = A + M` the rate does not depend on `M`.

## Layer 2: rotations and transport tensors

### 2.1 Maps of vectors

- **Rotations about an axis in `ℝ³`** (`commute_rotations_iff`). For a unit vector `e`, a linear map
  `L` of `ℝ³` commutes with every rotation that fixes `e` if and only if
  `Lv = κ₀⟨e, v⟩e + κ₁(v − ⟨e, v⟩e) + κ₂ e × v` for numbers `κ_i`, which are unique.
- **All rotations** (consumed). For `d ≥ 3` a linear map of `ℝ^d` that commutes with every rotation
  is a multiple of the identity. This is Tau Ceti's
  `Matrix.mem_range_scalar_of_commute_specialOrthogonalGroup`.
- **The plane, and reflections.** For `d = 2` the maps that commute with the rotations are
  `κ₁ + κ₂J`, and for every `d ≥ 1` a linear map that commutes with `O(d)` is a multiple of the
  identity.
- **An axis in higher dimension.** For `d ≥ 4` the maps that commute with the rotations that fix `e`
  are `κ₀P + κ₁(1 − P)`, `P` the projection onto `ℝe`.

The proofs are elementary. In `ℝ³` apply `L` to `e` and to a vector orthogonal to `e`, and use the
half-turn and the quarter-turn about `e`. For `O(d)` use the reflections in the hyperplanes
orthogonal to `v`: `L` commutes with each, so every `v` is an eigenvector. For an axis in `d ≥ 4`,
`Le` is fixed by the rotations that fix `e`, so it is a multiple of `e`; the same argument for the
transpose shows that `L` preserves the complement of `e`, to which the case of all rotations in
dimension `d − 1 ≥ 3` applies. The form of a tensor of rank two that depends on one vector is
Lifshitz–Pitaevskii §13, (13.10), p. 44.

*Needs:* Mathlib `LinearIsometryEquiv`, `crossProduct`; Tau Ceti
`Matrix.mem_range_scalar_of_commute_specialOrthogonalGroup`.

**Checks.**

- For `d = 2` and a fixed `e` the only rotation is the identity, and every map commutes: this is why
  the statements for an axis have `d ≥ 3`.
- For all rotations of the plane the additional map is `J`.
- Adding the reflections that fix `e` removes `κ₂`.

### 2.2 Maps of symmetric trace-free matrices

Let `W` be a symmetric trace-free matrix, `P = e ⊗ e`, `P′ = I − P`, and `K` the matrix of
`v ↦ e × v`. Its parts of weight `0`, `1` and `2` are `W₀ = (3/2)⟨e, We⟩(P − I/3)`,
`W₁ = PWP′ + P′WP` and `W₂ = P′WP′ + ½⟨e, We⟩P′`.

- `W = W₀ + W₁ + W₂`; the parts are symmetric, trace-free and mutually orthogonal for `tr(VW)`, and
  span spaces of dimension `1`, `2` and `2`. The generator `W ↦ KW − WK` of the rotations about `e`
  is `0` on `W₀`, a quarter turn on the parts `W₁`, and twice the quarter turn `W₂ ↦ KW₂` on the
  parts `W₂`.
- **The five coefficients** (`commute_rotations_symm_iff`). A linear map `L` of the symmetric
  trace-free `3 × 3` matrices commutes with `W ↦ QWQᵀ` for every rotation `Q` that fixes `e` if and
  only if `LW = η₀W₀ + η₁W₁ + η₂W₂ + η₃(KW₁ − W₁K) + η₄KW₂` for numbers `η₀, …, η₄`, which are
  unique. Route: `L` commutes with the generator, hence preserves the three parts, on which the
  rotations act through distinct characters.
- **Dissipation.** `tr(W LW) = η₀ tr W₀² + η₁ tr W₁² + η₂ tr W₂²`. So `L` is nonnegative if and only
  if `η₀, η₁, η₂ ≥ 0`, and `L` is symmetric if and only if `η₃ = η₄ = 0`.
- **All rotations.** For `d ≥ 3` a linear map `L` of the symmetric trace-free `d × d` matrices that
  commutes with `SO(d)` is a multiple of the identity; for `d = 2` the space of such maps has
  dimension two, and for `O(2)` one. Route for `d ≥ 3`: for a unit vector `e` the symmetric
  trace-free matrices that are fixed by the rotations that fix `e` are the multiples of
  `e ⊗ e − I/d`. So `L` multiplies `e ⊗ e − I/d` by a number, which does not depend on `e`, as the
  rotations act transitively on the unit vectors; and these matrices span.
- **An axis in higher dimension.** For `d ≥ 4` the maps that commute with the rotations that fix `e`
  are `W ↦ η₀W₀ + η₁W₁ + η₂W₂`, with `W₀ = (d/(d − 1))⟨e, We⟩(P − I/d)`, `W₁ = PWP′ + P′WP` and
  `W₂ = P′WP′ + (⟨e, We⟩/(d − 1))P′`. Route: the three parts are, for the rotations of the
  complement of `e`, the trivial representation, the vectors and the symmetric trace-free matrices
  of dimension `d − 1 ≥ 3`, which are irreducible with scalar commutants and pairwise inequivalent.

The count agrees with Lifshitz–Pitaevskii §13, p. 46, (13.17)–(13.18): of the seven coefficients
there, `η, η₁, …, η₄` belong to trace-free stresses and two to the trace. The basis there is a
different one.

*Needs:* §2.1; Mathlib `Matrix.specialOrthogonalGroup`, `Matrix.trace`.

**Checks.**

- `e = (0, 0, 1)`: `W₀` is `W₃₃` times `diag(−1/2, −1/2, 1)`, `W₁` contains `W₁₃` and `W₂₃`, and
  `W₂` contains `W₁₂` and `(W₁₁ − W₂₂)/2`.
- For `W₁ ≠ 0` the matrix `KW₁` alone is not symmetric; `KW₂` is.
- `W₀ + W₁ + W₂ = W` in every dimension `d ≥ 2`; with `½⟨e, We⟩P′` in place of `(⟨e, We⟩/(d − 1))P′`
  the part `W₂` is trace-free for `d = 3` only.
- For `d = 2` the extra map is `W ↦ JW`. In a fluid its coefficient is called the odd, or Hall,
  viscosity.

### 2.3 The response to equivariant sources

Let a group `G` act on `V` by linear isometries that leave `A` and `M` invariant, let `S` be a real
Hilbert space on which `G` acts by linear isometries, and let `s : S → V` be linear, bounded and
equivariant. For a coercive form `B` the *transport tensor* `T_B : S → S` (`transportTensor`) is
`s*𝓡_B s`, with `s*` the adjoint of `s`; it is characterized by `⟨p, T_B q⟩ = ⟨s(p), 𝓡_B s(q)⟩`
(`inner_transportTensor`, proved in `Suggested.lean`). Let `T(M) = T_{A+M}`.

- **Equivariance** (`transportTensor_commute`). If a linear isometry `U` of `V` onto itself leaves
  `B` invariant and `s(gp) = U s(p)` for a linear isometry `g` of `S` onto itself and all `p`, then
  `T_B` commutes with `g`. The proof is given in `Suggested.lean`. So `T(M)` commutes with `G`.
- **Bounds.** By §§1.2 and 1.3, `T(−M)` is the adjoint of `T(M)`, `⟨p, T(M)p⟩ ≥ 0`, and
  `⟨p, T(M)p⟩ ≤ ⟨p, T(0)p⟩`.
- **Vectors** (`exists_transport_coefficients`). For `S = ℝ³` and `G` the rotations about `e`,
  `T(M)` has the form of §2.1 with `0 ≤ κ_i(M) ≤ κ_i(0)` for `i = 0, 1`; under `M ↦ −M` the
  coefficients `κ₀` and `κ₁` are even and `κ₂` is odd, and `κ₂(0) = 0`.
- **Trace-free matrices.** For `S` the symmetric trace-free matrices, `T(M)` has the form of §2.2
  with `0 ≤ η_i(M) ≤ η_i(0)` for `i = 0, 1, 2`, these even and `η₃, η₄` odd under `M ↦ −M`.
- **Isotropic `A`.** If `A` and `s` are equivariant for all of `SO(3)`, then `κ₀(0) = κ₁(0)`, and
  `η₀(0) = η₁(0) = η₂(0)`, `η₃(0) = η₄(0) = 0`.
- **The coefficients along the axis.** Let `A`, `M` and `s` be equivariant for the rotations about
  `e`. If `M(x, ·) = 0` for every `x ∈ V` that these rotations fix, then `κ₀(M) = κ₀(0)` and
  `η₀(M) = η₀(0)`: `𝓡_A s(e)` and `𝓡_A s(P − I/3)` are fixed by these rotations, so they also solve
  the equations with `M`.

These are corollaries of Layer 1 and of §§2.1 and 2.2. For a gas in a magnetic field, where `M` is
odd in the field, the form of the tensors and their symmetry under reversal of the field are
Lifshitz–Pitaevskii §13, (13.10)–(13.12), pp. 44–45, and (13.16)–(13.18), pp. 45–46.

*Needs:* §§1.1–1.3, 2.1 and 2.2; Mathlib `ContinuousLinearMap.adjoint`.

**Checks.**

- `V = S = ℝ³`, `A = λ`, `M(x, y) = Ω⟨e × x, y⟩`, `s` the identity: `κ₀ = 1/λ`, `κ₁ = λ/(λ² + Ω²)`,
  `κ₂ = −Ω/(λ² + Ω²)`.
- `V = S` the trace-free matrices, `M(W, W′) = Ω tr((KW − WK)W′)`: `η₀ = 1/λ`, `η₁ = λ/(λ² + Ω²)`,
  `η₂ = λ/(λ² + 4Ω²)`, `η₃ = −Ω/(λ² + Ω²)`, `η₄ = −2Ω/(λ² + 4Ω²)`. For `λ = 12`, `Ω = 5`:
  `η₁ = 12/169`, `η₂ = 12/244`, `η₃ = −5/169`, `η₄ = −10/244`.
- The invariance of `M` is needed for the form of `T(M)`: on `V = S = ℝ³` with `s` the identity,
  `A = 1` and `M(x, y) = ⟨a × x, y⟩`, `a` not a multiple of `e`, `T(M)a = a`, and `T(M)` does not
  commute with the rotations about `e`.

## Worked examples

1. **The plane.** `V = ℝ²`, `A = λ⟨·, ·⟩` and `M = Ω⟨J·, ·⟩`: response, reciprocity, bounds and the
   variational principle, in the Checks of Layer 1.
2. **An axis in `ℝ³`.** `V = S = ℝ³`, and `V = S` the trace-free matrices, with the generator of the
   rotations as skew part: the three and the five coefficients in closed form (§2.3).

## Downstream consumers

- Kinetic theory: the heat conductivities and viscosities of a gas in a magnetic field, from the
  linearized Boltzmann and Landau operators on the Hilbert space of functions of finite energy (both
  layers).
- Homogenization of convection and diffusion: the reciprocity of the effective matrix (§1.2), the
  symmetrized variational principle (§1.3), and the enhancement of the diffusivity by convection
  (§1.4).
- Moment methods for kinetic equations, in which a finite system with a small relaxation time is
  replaced by its response (§§1.4 and 1.5).

## Scope and ownership

Owned here: the response of a coercive form with a skew part, with reciprocity, Casimir's relation,
monotonicity, the variational principle, the comparison of subspaces and of Schur complements, and
the relaxation estimate; the linear maps of vectors and of symmetric trace-free matrices that
commute with the rotations about an axis, and the maps of these matrices that commute with all
rotations; transport tensors of equivariant sources.

Boundaries with other roadmaps:

- [GalerkinMethodsAndLagrangeFiniteElements](../GalerkinMethodsAndLagrangeFiniteElements/README.md)
  (Layer 1) and
  [MixedAndNonconformingFiniteElements](../MixedAndNonconformingFiniteElements/README.md) (Layer 1)
  own discrete well-posedness, quasi-optimality and saddle-point problems. §1.4 concerns the value
  `⟨b, x⟩` and the skew part only.
- [ParabolicAndSpectralGalerkinMethods](../ParabolicAndSpectralGalerkinMethods/README.md) owns the
  discretization of evolution equations. §1.5 has no discretization.
- [EllipticSystemsAndElasticity](../EllipticSystemsAndElasticity/README.md) (§4.1) owns the
  isotropic elasticity tensor, and
  [QuasilinearHyperbolicSystems](../QuasilinearHyperbolicSystems/README.md) (§9.1) a
  characterization of isotropic tensors. §2.2 concerns the symmetry about an axis, and maps of
  trace-free matrices without the symmetries of an elasticity tensor.
- [RiemannianGeometry](../RiemannianGeometry/README.md) owns the irreducibility of the harmonic
  polynomials under rotations, of which the trace-free matrices are the case of degree two. §2.2 has
  a direct argument for this case.
- [FluidMechanicsAndKineticTheoryDictionary](../FluidMechanicsAndKineticTheoryDictionary/README.md)
  (§6.5) defines the linearized Boltzmann operator. No collision operator is treated here.

Not treated: unbounded forms and operators, variational inequalities, sources of higher rank, the
crystallographic groups, and any particular dissipative operator.

## Exact supplier contracts

### From Mathlib

- `IsCoercive`, `IsCoercive.continuousLinearEquivOfBilin`: coercive forms and the Lax–Milgram
  equivalence; `ContinuousLinearMap.flip`: the exchange of arguments;
  `le_gronwallBound_of_liminf_deriv_right_le`: Grönwall's inequality (Layer 1).
- `crossProduct`, `Matrix.specialOrthogonalGroup`, `Matrix.trace`, `LinearIsometryEquiv`,
  `ContinuousLinearMap.adjoint` (Layer 2).

### From Tau Ceti

- `IsCoercive.solutionOfInner`: the Lax–Milgram solution, used as the response operator (Layers 1
  and 2); `ContinuousLinearMap.norm_ringInverse_apply_le_of_coercive`: the bound of its norm (§1.1).
- `IsCoercive.isMinOn_quadraticEnergy_toDual_iff_eq_solutionOfInner`,
  `IsCoercive.quadraticEnergy_toDual_solutionOfInner`: the variational principle without a skew part
  (§1.3); `ContinuousLinearMap.quadraticEnergy_add_of_forall_apply_eq`: the energy of a difference
  (§1.4).
- `Matrix.mem_range_scalar_of_commute_specialOrthogonalGroup`: the matrices that commute with all
  rotations (§2.1).

## Prior formalization

[lean-plasma](https://github.com/bjbraams/lean-plasma) (B. Braams, Apache 2.0), at the commit
`800389f`, proves the following cases without `sorry`. Module names are relative to `Alpha/`.

- In finite dimension: existence of the response, dissipation and positivity (§1.1), reciprocity and
  Casimir's relation for an involution (§1.2), monotonicity for nested subspaces without a skew part
  (§1.4), and a relaxation estimate for the square of a weighted norm with half the rate (§1.5):
  `Mathematics/ForMathlib/SkewResponse`, `Mathematics/ForMathlib/GalerkinBound`,
  `Mathematics/ForMathlib/MomentRelaxation`, `Plasma/Transport/Reciprocity`.
- §2.2 for the axis `e₃`: `Plasma/Transport/ViscosityCoefficients`.

The targets above are more general, and the statements of that project are not prescriptive.

## References

- S. Armstrong, T. Kuusi and J.-C. Mourrat, *Quantitative Stochastic Homogenization and Large-Scale
  Regularity*, Grundlehren der mathematischen Wissenschaften 352, Springer, 2019.
- A. Fannjiang and G. Papanicolaou, *Convection enhanced diffusion for periodic flows*, SIAM Journal
  on Applied Mathematics 54 (1994), 333–408.
- E. M. Lifshitz and L. P. Pitaevskii, *Physical Kinetics*, Course of Theoretical Physics 10,
  Pergamon, 1981.
