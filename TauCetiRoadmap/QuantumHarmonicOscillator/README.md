# Roadmap: the quantum harmonic oscillator

**Summary.** The one-dimensional oscillator `H = ½(−d²/dx² + x²)` is already in place: the
Hermite functions, their Hilbert basis of `L²(ℝ)`, the ladder operators on Schwartz space and the
Fourier eigenrelation are in Tau Ceti, and QuantumFoundations develops the closed oscillator, its
spectrum and its functional calculus. This roadmap adds three things on top of them:
Dirac's ladder theorem in abstract form, the Rellich–Dixmier uniqueness theorem for the canonical
commutation relation, and the integral kernels of the heat semigroup and of the unitary group.

The ladder theorem is stated for two linear maps `a`, `b` of a complex inner product space, not
necessarily complete, that are adjoint to each other (`⟪a x, y⟫ = ⟪x, b y⟫`) and satisfy
`ab − ba = 1`. Every eigenvalue of `N = ba` is then a natural number `n`, and the eigenspace for
`n` is the image of the kernel of `a` under `bⁿ`, which multiplies inner products by `n!`. The
kernel of `a` may be zero, and then `N` has no eigenvectors at all.

The Rellich–Dixmier theorem says when a pair of operators satisfying `PQ − QP = −i` must be the
Schrödinger pair. Suppose `P` and `Q` are symmetric on a dense subspace that they map into itself,
satisfy the relation there, and `P² + Q²` is essentially self-adjoint on that subspace. Then the
closures of their restrictions are self-adjoint, and the Hilbert space has a Hilbert basis `e(k, n)`
(with `k` in an index set) on which they act by the Heisenberg matrices. So the space is a Hilbert
sum of copies of `L²(ℝ)` with `−i d/dx` and `x`.

For `t > 0` the operator `e^{−tH}`, characterised by `e^{−tH} hₙ = e^{−t(n+½)} hₙ`, is the integral
operator with Mehler's kernel `(2π sinh t)^{−1/2} exp(−((x² + y²) cosh t − 2xy)/(2 sinh t))`. It
is trace class, and its trace norm and the integral of its kernel over the diagonal both equal
`1/(2 sinh(t/2))`, the partition function. Up to the factor `e^{t/2}`, the same operator is the
Ornstein–Uhlenbeck semigroup transported to `L²(ℝ)` by the ground-state transform. For
`0 < t < π` the unitary `e^{−itH}` is given on integrable square-integrable functions by Mehler's
kernel
`e^{−iπ/4}(2π sin t)^{−1/2} exp(i((x² + y²) cos t − 2xy)/(2 sin t))`. Finally `e^{−itH}` maps
Schwartz space into itself and rotates position and momentum exactly:
`e^{itH} Q e^{−itH} = Q cos t + P sin t` there.

The roadmap builds on Tau Ceti's Hermite functions and trace-class operators (from the completed
roadmap OrthogonalL2Bases and the operator-ideal library), on UnboundedOperators for common
invariant domains and Nelson's theorem, on QuantumFoundations for the closed oscillator, and on
OrnsteinUhlenbeckSemigroup for the Gaussian side of Mehler's formula.

Layer 1 below is pure algebra on an inner product space. Layer 2 applies it, with the spectral
theory of closed operators, to prove the Rellich–Dixmier theorem. Layer 3 treats the heat
semigroup and Layer 4 the unitary group; both rest on the Hermite basis and not on Layers 1–2.

## Conventions

- **Units and operators.** `ħ = m = ω = 1`, `Q = x`, `P = −i d/dx`, so `PQ − QP = −i` on
  Schwartz space; `a = (Q + iP)/√2 = (x + d/dx)/√2`, `a† = (Q − iP)/√2`, `N = a†a`, and
  `H = ½(P² + Q²) = N + ½`, with eigenvalues `n + ½`. Physical time evolution is `e^{−itH}`, as in
  QuantumFoundations.
- **Halving.** QuantumFoundations §9.2 writes the oscillator as `P² + Q² = 2N + 1` (spectrum
  `{2n + 1}`), and so does Tau Ceti's `TauCeti.hermiteFunction_oscillator`
  (`−hₙ″ + x² hₙ = (2n + 1) hₙ`). Here `H` is half of it: `e^{−tH} = e^{−(t/2)(P²+Q²)}` and
  `e^{−itH} = e^{−i(t/2)(P²+Q²)}`. Tau Ceti's `TauCeti.hermiteOscillatorCLM` is `H`.
- **Hermite functions.** `hₙ = TauCeti.hermiteFunction n`,
  `hₙ(x) = Heₙ(√2 x) e^{−x²/2}/√(n! √π)` with Mathlib's probabilists' `Polynomial.hermite`; these
  are the physicists' `(2ⁿ n! √π)^{−1/2} Hₙ(x) e^{−x²/2}`. `L2` is complex `L²(ℝ)` for Lebesgue
  measure (the same declaration as UnboundedOperators' `L2`), and `TauCeti.hermiteFunctionLp ℂ n`
  is the class of `hₙ` in it. Inner products are conjugate-linear in the first slot, and the
  Hermite coefficients of `f` are `cₙ = ⟪hₙ, f⟫`.
- **The semigroup and the group.** For `t > 0` (resp. real `t`) the targets take a bounded operator
  `T` (resp. `U`) on `L2` with `T hₙ = e^{−t(n+½)} hₙ` (resp. `U hₙ = e^{−it(n+½)} hₙ`) for every
  `n`. Such an operator exists and is unique: it is the diagonal operator `lp.diagonalCLM` of Tau
  Ceti conjugated by the coordinate isometry of `TauCeti.hermiteHilbertBasis ℂ`, and two bounded
  operators that agree on a Hilbert basis are equal. By the functional calculus of
  QuantumFoundations §9.2 (`h(H̄) f = Σ h(2n+1) cₙ hₙ` for the closed oscillator `H̄ = 2N + 1`
  there), `T` is `e^{−(t/2)H̄}` and `U` is `e^{−i(t/2)H̄}` in that roadmap's normalisation.
- **Square roots and junk values.** `(2π sinh t)^{−1/2}` and `(2π sin t)^{−1/2}` are `Real.rpow` of
  a positive base under the stated hypotheses (`0 < t`, resp. `0 < t < π`); at `t = 0` and at
  `t = π` the bases vanish and the kernels are junk, which is why those times are excluded. The
  branch of `(2πi sin t)^{−1/2}` in the unitary kernel is `e^{−iπ/4}(2π sin t)^{−1/2}`.
- **Fourier transform.** Mathlib's `𝓕 f(ξ) = ∫ e^{−2πixξ} f(x) dx`. The unitary
  `F₁ f(ξ) = (2π)^{−1/2} ∫ e^{−ixξ} f(x) dx` equals `(2π)^{−1/2} (𝓕 f)(ξ/(2π))` and has
  `F₁ hₙ = (−i)ⁿ hₙ`.
- **The ground-state transform.** `(W g)(x) = π^{−1/4} e^{−x²/2} g(√2 x)` from functions on the
  one-dimensional Euclidean space (the carrier of OrnsteinUhlenbeckSemigroup at `d = 1`, a point
  `u` being written `EuclideanSpace.single 0 u`) to functions on `ℝ`.

## Layer 1: the ladder theorem on an inner product space

Throughout this layer `V` is a complex inner product space, not necessarily complete and possibly
zero, and `a, b : V → V` are linear with `⟪a x, y⟫ = ⟪x, b y⟫` for all `x, y` and `ab − ba = 1`.
These are the algebraic relations of the annihilation and creation operators; on Schwartz space
they are Tau Ceti's `TauCeti.hermiteAnnihilationCLM` and `TauCeti.hermiteCreationCLM` (stated
there on real Schwartz space). The pair is a representation of Tau Ceti's Heisenberg Lie algebra
`TauCeti.heisenberg` at central charge one; no further Heisenberg object is introduced. The layer
is meant for every later use of the ladder argument where no completeness or closedness is at
hand: Layer 2 applies it to the span of the eigenvectors of a closed operator.

### 1.1 Dirac's ladder theorem

Prove `exists_nat_eigenvalue_eq`: if `b(a x) = μ x` with `x ≠ 0`, then `μ = n` for a natural
number `n`, `aⁿ x ≠ 0` and `aⁿ⁺¹ x = 0`. (Proved here; Teschl, §8.3, p. 213, gives the argument for
the concrete oscillator on the span of the Hermite functions.)

Route. Put `N = ba`. First, `μ‖x‖² = ⟪x, b a x⟫ = ⟪a x, a x⟫ = ‖a x‖²`, so `μ` is real and
`μ ≥ 0`. From `ab = ba + 1` we get `N a = b a a = (a b − 1) a = a(N − 1)`, so by induction on `k`,
`N(aᵏ x) = (μ − k) aᵏ x`. Applying the first computation to `aᵏ x` gives
`‖aᵏ⁺¹ x‖² = (μ − k) ‖aᵏ x‖²` for every `k`. If `aᵏ x ≠ 0` for every `k`, this identity with both
norms positive gives `μ > k` for every `k`, which is impossible.
Let `m` be the least `k` with `aᵏ x = 0`; `m ≥ 1` because `x ≠ 0`. Then
`0 = ‖aᵐ x‖² = (μ − (m − 1))‖aᵐ⁻¹ x‖²` with `aᵐ⁻¹ x ≠ 0`, so `μ = m − 1 =: n`, and `aⁿ x ≠ 0`,
`aⁿ⁺¹ x = 0`.

*Needs:* Mathlib inner product spaces and `Module.End`.

**Checks.**

- `μ = 0`: then `‖a x‖² = 0`, `n = 0`, `a⁰ x = x ≠ 0` and `a x = 0`.
- The adjoint relation cannot be dropped. Let `V` have orthonormal basis `e_k`, `k ∈ ℤ` (finite
  linear combinations), `a e_k = (½ + k) e_(k−1)`, `b e_k = e_(k+1)`. Then
  `(ab − ba) e_k = (½ + k + 1 − ½ − k) e_k = e_k` and `b a e₀ = ½ e₀`, a non-natural eigenvalue;
  the adjoint relation fails, `⟪a e₁, e₀⟫ = 3/2` while `⟪e₁, b e₀⟫ = 1`.
- No finite-dimensional nonzero `V` satisfies the hypotheses (the trace of `ab − ba` is `0`, of the
  identity `dim V`); on the cutoff Fock space `ℂᴹ` with `a e_k = √k e_(k−1)` one has
  `ab − ba = 1 − M |M−1⟩⟨M−1|`, so the cutoff oscillator of QuantumFoundations §6.7 is excluded.

### 1.2 Vacuum towers

Prove `vacuum_tower`: for every `n`,
- `⟪bⁿ y, bⁿ y′⟫ = n! ⟪y, y′⟫` for `y, y′ ∈ ker a`;
- `a bⁿ⁺¹ = bⁿ⁺¹ a + (n + 1) bⁿ` as linear maps;
- `bⁿ aⁿ = N(N − 1)⋯(N − n + 1)` with `N = ba` (the empty product for `n = 0`);
- the eigenspace of `N` for the eigenvalue `n` is `bⁿ(ker a)`.
(Proved here.)

Route. The commutator identity is induction on `n` from `ab = ba + 1`:
`a bⁿ⁺² = (a bⁿ⁺¹) b = bⁿ⁺¹ a b + (n + 1) bⁿ⁺¹ = bⁿ⁺¹(ba + 1) + (n + 1)bⁿ⁺¹`. For `y, y′ ∈ ker a`
it gives `a bⁿ⁺¹ y′ = (n + 1) bⁿ y′`, so
`⟪bⁿ⁺¹ y, bⁿ⁺¹ y′⟫ = ⟪bⁿ y, a bⁿ⁺¹ y′⟫ = (n + 1)⟪bⁿ y, bⁿ y′⟫` by the adjoint relation
(conjugate-linearity in the first slot is harmless, `n + 1` being real), and induction gives
`n!`. The falling factorial is induction too: `bⁿ⁺¹ aⁿ⁺¹ = b (bⁿ aⁿ) a`, and `N a = a(N − 1)`
(from 1.1's route) gives `(bⁿ aⁿ) a = a ∏_(k<n) (N − 1 − k)`, so
`bⁿ⁺¹aⁿ⁺¹ = (ba)∏_(k<n)(N − 1 − k) = ∏_(k≤n)(N − k)`; all factors are polynomials in `N` and
commute. For the eigenspace: if `y ∈ ker a` then `N bⁿ y = b (a bⁿ y) = b(n bⁿ⁻¹ y) = n bⁿ y`
(commutator identity at `n − 1`; for `n = 0`, `N y = b a y = 0`). Conversely, if `N x = n x` and
`x ≠ 0`, 1.1 gives `aⁿ x ≠ 0 = aⁿ⁺¹ x`, so `y := aⁿ x / n!` lies in `ker a`, and the falling
factorial gives `bⁿ aⁿ x = n(n − 1)⋯1 · x = n! x`, so `x = bⁿ y`.

*Needs:* 1.1.

**Checks.**

- On the Fock basis (`a e_m = √m e_(m−1)`, `b e_m = √(m+1) e_(m+1)`) one has
  `bⁿ aⁿ e_m = m!/(m−n)! e_m = m(m−1)⋯(m−n+1) e_m` (`0` for `m < n`),
  `a bⁿ⁺¹ e_m = bⁿ⁺¹ a e_m + (n + 1) bⁿ e_m` and `‖bⁿ e₀‖² = n!`.
- `ker a` can be zero, and then every eigenspace is zero. On the subspace `C_c^∞(ℝ)` of `L²(ℝ)`
  with `a = (x + d/dx)/√2`, `b = (x − d/dx)/√2` both hypotheses hold (integration by parts), the
  solutions of `a ψ = 0` are the multiples of `e^{−x²/2}`, none compactly supported except `0`, and
  indeed no compactly supported function is an eigenvector of `N` (the eigenvectors in `L²` are the
  multiples of the `hₙ`).
- `n = 0`: the eigenspace for `0` is `ker a`, since `⟪x, N x⟫ = ‖a x‖²`.

### Examples

- The Schrödinger model: `V` the span of the Hermite functions, `a`, `b` the ladder operators;
  `ker a = ℂ h₀` and the towers are `bⁿ h₀ = √(n!) hₙ` (QuantumFoundations §9.2,
  `hₙ = (a†)ⁿ h₀/√(n!)`).
- If `V` is spanned by eigenvectors of `N`, then by 1.2 `V` is the orthogonal algebraic direct
  sum of the eigenspaces `bⁿ(ker a)` (eigenspaces of the symmetric `N` for distinct eigenvalues
  are orthogonal). Let `F` be the span of the Hermite functions with its ladder operators `a_F`,
  `b_F` (the first Example), and give the algebraic tensor product `ker a ⊗ F` the inner product
  `⟪y ⊗ f, y′ ⊗ f′⟫ = ⟪y, y′⟫⟪f, f′⟫`. Then `y ⊗ hₙ ↦ bⁿ y/√(n!)` is an isometric isomorphism of
  `ker a ⊗ F` onto `V` carrying `1 ⊗ a_F`, `1 ⊗ b_F` to `a`, `b`: it preserves inner products by
  the first clause of 1.2 and the orthogonality of the eigenspaces, it is onto by the last
  clause, and `a bⁿ y = n bⁿ⁻¹ y` for `y ∈ ker a` is the commutator identity. So two such spaces
  are isometrically intertwined exactly when their kernels of `a` are isometrically isomorphic
  (an intertwiner maps one kernel onto the other). `V` is the orthogonal direct sum of the towers
  spanned by `bⁿ ε_k/√(n!)` over an orthonormal family `(ε_k)` of `ker a` exactly when the family
  is an algebraic basis of `ker a`; one exists in countable dimension (Gram–Schmidt), but not for
  `V = ℓ² ⊗ F` with `a = 1 ⊗ a_F`, where `ker a ≅ ℓ²` and, for an infinite orthonormal family,
  `Σ 2^{−k} ε_k` is not a finite combination. Nor are `ℓ² ⊗ F` and `c₀₀ ⊗ F` intertwined,
  although a maximal orthonormal family in either kernel is countable. Step 3 of 2.1 uses the same
  facts on a Hilbert space, with a Hilbert basis of the closed kernel `ker A`.

### Dependencies

1.1 needs Mathlib only; 1.2 needs 1.1.

## Layer 2: the Rellich–Dixmier theorem

The canonical commutation relation `PQ − QP = −i` on a dense invariant domain does not determine
the pair `(P, Q)`, even for irreducible pairs of self-adjoint operators: on `L²(0, 1)` the
momentum `−i d/dx` with periodic boundary condition and the bounded `Q = x` satisfy it on
`C_c^∞(0, 1)`. Rellich (1946) proved uniqueness when `P² + Q²` restricted to the domain is
decomposable, a stronger hypothesis; Dixmier (1958) showed that essential self-adjointness of
`P² + Q²` on the domain suffices (Dixmier, p. 264, describes both). The theorem is meant for
uniqueness arguments where only the commutation relation on a domain is known (the Weyl form,
consumed by QuantumFoundations §6.6 through MetaplecticAutomorphicForms §1.2, needs the unitary
groups instead). The common invariant domain is UnboundedOperators' `CommonInvariantDomain` (§5.3),
with its `CommonInvariantDomain.action` and `CommonInvariantDomain.restricted`, copied verbatim;
operator `0` is `P` and operator `1` is `Q`.

### 2.1 The theorem

Prove `rellich_dixmier`: let `H` be a complex Hilbert space and `D` a common invariant domain for
two partial operators, with carrier `X`, such that the restrictions of `P` and `Q` to `X` are
symmetric, `PQξ − QPξ = −iξ` for `ξ ∈ X`, and the restriction of `P² + Q²` to `X` is essentially
self-adjoint. Then the closures `P̄`, `Q̄` of the restrictions are self-adjoint, and there are a
type `κ` and a Hilbert basis `e(k, n)`, `(k, n) ∈ κ × ℕ`, of `H` with every `e(k, n)` in the domains
of `P̄` and `Q̄` and

    Q̄ e(k, n) = √(n/2) e(k, n−1) + √((n+1)/2) e(k, n+1),
    P̄ e(k, n) = i√((n+1)/2) e(k, n+1) − i√(n/2) e(k, n−1)

(the coefficient `√(n/2)` is `0` for `n = 0`). These are the matrices of `x` and `−i d/dx` in the
Hermite basis, so `H` is a Hilbert sum over `κ` of copies of the Schrödinger pair (Dixmier, 1958,
Théorème 1, p. 265; his conclusion also says that `P` and `Q` themselves are self-adjoint when they
are closed and symmetric, which follows from the statement here because a closed symmetric
extension of a self-adjoint operator equals it).

Route (following Dixmier, pp. 265–267, for the first two steps).

1. On `X` put `R = P − iQ` and `S = P + iQ`. Symmetry gives `⟪Rξ, η⟫ = ⟪ξ, Sη⟫` on `X`, so `R` is
   closable; let `T` be its closure, so `T* ⊇ S`. On `X` the relation gives
   `SR = P² + Q² − 1` and `RS = P² + Q² + 1`. Both are essentially self-adjoint by hypothesis.
   `T*T` and `TT*` are self-adjoint (von Neumann's theorem for a closed densely defined operator,
   VonNeumannAlgebras V10.ClosedOperators) and extend `SR` and `RS` (for `ξ ∈ X`, `Rξ ∈ X` and
   `T*Rξ = SRξ`; likewise `TSξ = RSξ`). A self-adjoint extension of an essentially self-adjoint
   operator is its closure, so `T*T = closure(SR)` and
   `TT* = closure(RS) = closure(SR + 2) = T*T + 2`, with equal domains.
2. Spectrum. From `TT* ≥ 2`, `ker T* = 0`, so the range of `T` is dense. Let `T = U|T|` be the
   polar decomposition (VonNeumannAlgebras V10.ClosedOperators): `U` maps `M = (ker T)^⊥`
   isometrically onto `H`. Taking adjoints, `T* = |T|U*`, so `TT* = U|T||T|U* = U(T*T)U*`: the
   part of `T*T` in `M`, which `M` reduces, is unitarily equivalent to `TT*` (Teschl, Theorem 8.6,
   pp. 214–215, whose proof is this computation; `ker T* = 0` here).
   Let `σ ⊆ [0, ∞)` be the spectrum of `T*T` (SelfAdjointSpectralTheory SA-E01, SA-E08). Then
   `σ = σ_0 ∪ (σ + 2)` where `σ_0 = {0}` if `ker T ≠ 0` and `σ_0 = ∅` otherwise. If `H = 0` take
   `κ` empty and stop. Otherwise `σ` is nonempty and has a least element `s`; `ker T = 0` would give
   `s ∈ σ + 2`, `s − 2 ∈ σ`, a contradiction, so `σ = {0} ∪ (σ + 2)`. By induction on `m`,
   `σ ∩ [0, 2m) = {0, 2, …, 2m − 2}`, so `σ = {0, 2, 4, …}`. Write `E` for the spectral projections
   (SA-E03). `E({2j}) ≠ 0`: the punctured interval `(2j − 1, 2j + 1) ∖ {2j}` consists of resolvent
   points, so `E` of it is `0` (SA-E08); if also `E({2j}) = 0`, the spectral subspace of
   `ℝ ∖ (2j − 1, 2j + 1)` is `H`, and SA-E10 puts `2j` in the resolvent set, a contradiction. On
   `range E({2j})` the restriction of `T*T` (SA-E09, self-adjoint) has quadratic form `2j‖x‖²`
   (SA-E13 with `β = α = 2j`), so this restriction minus `2j` is symmetric with zero quadratic form,
   hence zero on its domain (polarization), and, being closed and densely defined in
   `range E({2j})`, it is defined on all of it: `range E({2j}) ⊆ ker(T*T − 2j)`. Since
   `E(σ) = 1` (SA-E08) and `σ` is countable, `H` is the Hilbert sum of the `range E({2j})`; as
   eigenvectors of a self-adjoint operator for distinct eigenvalues are orthogonal, `ker(T*T − 2j)`
   is orthogonal to every `range E({2i})`, `i ≠ j`, and so equals `range E({2j})`. Thus `H` is the
   Hilbert sum of the eigenspaces `M_j = ker(T*T − 2j)`, `j ≥ 0`.
3. Towers. Put `A = (i/√2) T`, the closure of `(Q + iP)/√2` on `X`; then `A*A = ½ T*T`,
   `AA* = A*A + 1`, and `M_j` is the eigenspace of `A*A` for `j`. If `ξ ∈ M_j` then `Aξ ∈ M_(j−1)`
   (`Aξ = 0` for `j = 0`) and `A*ξ ∈ M_(j+1)`: for instance `A*Aξ = jξ` lies in the domain of `A`,
   so `Aξ` lies in the domain of `AA*` and `A*A(Aξ) = (AA* − 1)Aξ = A(A*Aξ) − Aξ = (j − 1)Aξ`. So
   the algebraic sum `V` of the `M_j` is invariant under `A` and `A*`; on `V` the restrictions
   `a = A|V`, `b = A*|V` satisfy the hypotheses of Layer 1 (`⟪Aξ, η⟫ = ⟪ξ, A*η⟫` and `AA* − A*A = 1`
   on `V`). By 1.2 the eigenspace `M_n` is `bⁿ(M₀)` and `bⁿ` multiplies inner products on
   `M₀ = ker A` by `n!`. Choose a Hilbert basis `(ε_k)_(k∈κ)` of the closed subspace `M₀` and put
   `f(k, n) = bⁿ ε_k/√(n!)`. Orthonormality within one `M_n` is 1.2, across different `n` it is
   orthogonality of eigenspaces; for fixed `n` the `f(k, n)` form a Hilbert basis of `M_n` because
   `bⁿ/√(n!)` is an isometry of `M₀` onto `M_n`. So `f` is a Hilbert basis of `H`, and by the
   commutator identity of 1.2, `A f(k, n) = √n f(k, n−1)` and `A* f(k, n) = √(n+1) f(k, n+1)`.
4. Position and momentum (Dixmier, p. 267). For `ξ` in the domain of `T`, choose `ξ_m ∈ X` with
   `ξ_m → ξ` and `Rξ_m → Tξ`. On `X`, `‖Sη‖² = ‖Rη‖² + 2‖η‖²` (from `RS − SR = 2`), so `Sξ_m`
   converges, to `T*ξ` since `T*` is closed and extends `S`. Hence `Pξ_m = (Rξ_m + Sξ_m)/2` and
   `Qξ_m = (Sξ_m − Rξ_m)/(2i)` converge: `ξ` lies in the domains of `P̄` and `Q̄`, with
   `Q̄ξ = (Aξ + A*ξ)/√2` and `P̄ξ = (i/√2)(A*ξ − Aξ)`. With `e(k, n) = f(k, n)` this gives the two
   displayed formulas.
5. Self-adjointness. Let `X₀` be the span of the `e(k, n)`. It is dense, contained in the domains of
   `P̄`, `Q̄`, invariant under both by step 4, and `P̄`, `Q̄` are symmetric on it (closures of
   symmetric operators). So `(P̄, Q̄)` with carrier `X₀` is a `CommonInvariantDomain`. Each of `P̄`
   and `Q̄` maps the span of `e(·, j)`, `j ≤ L`, into the span of `j ≤ L + 1` with norm at most
   `√(2(L + 1))`: by the displayed formulas it is the sum of a lowering and a raising part, each of
   norm at most `√((L + 1)/2)` there. Applying this to the letters one at a time, a word of length
   `m` maps `e(k, n)` into the span of `j ≤ n + m`, to a vector of norm at most
   `∏_(i<m) √(2(n + i + 1)) = 2^(m/2) √((n + m)!/n!) ≤ 2^(n/2) 2ᵐ m!` (using
   `(n + m)!/(n! m!) ≤ 2^(n+m)`). Summing over the
   finitely many basis vectors of an `x ∈ X₀` gives the mixed-word bound with `R = 2` and a constant
   `C > 0` depending on `x`. UnboundedOperators' `nelson_essential_selfAdjoint` (§5.3) makes the
   closures of `P̄|X₀` and `Q̄|X₀` self-adjoint. `P̄` is a symmetric extension of the self-adjoint
   operator `closure(P̄|X₀)`, hence equal to it; so `P̄` is self-adjoint, and likewise `Q̄`.

*Needs:* 1.2; UnboundedOperators §5.3 (`CommonInvariantDomain`, `nelson_essential_selfAdjoint`);
VonNeumannAlgebras V10.ClosedOperators (self-adjointness of `T*T` and `TT*`, polar decomposition of
a closed densely defined operator); Teschl, Theorem 8.6, pp. 214–215 (step 2);
SelfAdjointSpectralTheory SA-E01, SA-E03, SA-E08, SA-E09, SA-E10, SA-E13 (spectral measure and
projections, support on the spectrum, spectral restriction, gap resolvent, form bounds); Mathlib
`LinearPMap.closure`, `LinearPMap.adjoint`, `IsSelfAdjoint`, `HilbertBasis`, `exists_hilbertBasis`.

**Checks.**

- The Schrödinger pair satisfies the hypotheses with `X` the Schwartz space: `−i d/dx` and `x` are
  symmetric there, `PQ − QP = −i`, and `P² + Q² = 2H` is essentially self-adjoint on Schwartz space
  (UnboundedOperators §5.6, UO-E05). The conclusion holds with `κ` a one-point type and
  `e(·, n) = hₙ`: `x hₙ = √(n/2) hₙ₋₁ + √((n+1)/2) hₙ₊₁` is Tau Ceti's
  `TauCeti.mul_hermiteFunction`, and `−i hₙ′ = i√((n+1)/2) hₙ₊₁ − i√(n/2) hₙ₋₁` follows from
  `TauCeti.deriv_hermiteFunction`.
- The hypothesis on `P² + Q²` cannot be dropped. On `L²(0, 1)` with `X = C_c^∞(0, 1)`, `P = −i d/dx`
  and `Q = x`, the subspace is dense and invariant, both operators are symmetric on it
  (integration by parts with compact support) and `PQ − QP = −i`. But `Q̄` is bounded with norm at
  most `1`, while the conclusion would give `‖Q̄ e(k, n)‖² = n/2 + (n + 1)/2 = n + ½` for every `n`
  (and `κ` is nonempty since the space is nonzero). So `P² + Q²`, which is `−d²/dx² + x²` there, is
  not essentially self-adjoint on `C_c^∞(0, 1)`, as also follows from both endpoints being regular.
- The commutation relation cannot be dropped: on `H = ℂ` with `X = ℂ`, `P = Q = 0`, the operators
  are symmetric and `P² + Q² = 0` is self-adjoint, but the conclusion would give
  `‖Q̄ e(k, 0)‖² = ½ ≠ 0`.
- Bookkeeping of phases: Dixmier's basis `ε` satisfies `T ε_j = √(2j) ε_(j−1)`, hence
  `A ε_j = i√j ε_(j−1)`; the basis `(−i)ʲ ε_j` has the real coefficients above, because
  `(−i)ʲ · i = (−i)^(j−1)`.

### Examples

- In the route `κ` indexes a Hilbert basis of `ker A`. When `κ` is a one-point type, `e(·, n) ↦ hₙ`
  is a unitary map onto `L²(ℝ)` carrying `P̄`, `Q̄` to the closures of `−i d/dx` and `x` on the span
  of the Hermite functions (the uniqueness of the Schrödinger pair in this form).
- Two copies of the Schrödinger pair on `L²(ℝ) ⊕ L²(ℝ)` give `κ` with two points.

### Dependencies

2.1 needs 1.2, UnboundedOperators §5.3, VonNeumannAlgebras V10.ClosedOperators and
SelfAdjointSpectralTheory Part E; its first Check uses UnboundedOperators §5.6.

## Layer 3: the heat semigroup

This layer identifies `e^{−tH}` as an integral operator and computes its trace. It is meant for
consumers that need the oscillator's heat kernel or partition function as a closed formula (heat
kernel bounds, the trace formula, the thermal state of a mode) and for passing between the
Gaussian picture of OrnsteinUhlenbeckSemigroup and the Lebesgue picture of `L²(ℝ)`. The
Ornstein–Uhlenbeck kernel and semigroup are Tau Ceti's `TauCeti.Probability.ouKernel` and
`TauCeti.Probability.ouSemigroup` on `EuclideanSpace ℝ (Fin 1)`, written `P_t`; they are the
objects of OrnsteinUhlenbeckSemigroup §1.1 (its definitions coincide with them by definition).
Mehler's kernel `mehlerKernel` is copied verbatim from OrnsteinUhlenbeckSemigroup §1.2, at
dimension `d = 1` in the statements.

### 3.1 The Ornstein–Uhlenbeck semigroup and the oscillator

Define `groundStateTransform`, `(W g)(x) = π^{−1/4} e^{−x²/2} g(√2 x)`, for real functions `g` on
the one-dimensional Euclidean space. Prove `hasSum_groundStateTransform_ouSemigroup`: for `t ≥ 0`
and `g ∈ L²(γ)`, `γ` the standard Gaussian, the functions `W g` and `W(P_t g)` are square integrable
on `ℝ`, `‖W g‖₂ = ‖g‖_(L²(γ))`, and

    W(P_t g) = Σₙ e^{−nt} ⟪hₙ, W g⟫ hₙ    in L²(ℝ),

that is, `W P_t W⁻¹ = e^{−t(H − ½)}`. (Proved here.)

Route. (i) `x ↦ (x 0)` is measure preserving from `γ` to `gaussianReal 0 1`
(`ProbabilityTheory.measurePreserving_eval_multivariateGaussian` with
`ProbabilityTheory.multivariateGaussian_zero_one`); the substitution `u = √2 x` turns
`∫ |W g|² dx = π^{−1/2} ∫ e^{−x²} g(√2x)² dx` into `(2π)^{−1/2} ∫ e^{−u²/2} g(u)² du`, the norm in
`L²(γ)`. So `W` is a linear isometry from real `L²(γ)` into `L2`; it is Tau Ceti's
`TauCeti.weightL2Isometry` for the Gaussian density followed by the unitary dilation by `√2`. (ii)
`W(Heₙ/√(n!)) = hₙ`, directly from the definition of `TauCeti.hermiteFunction`. (iii)
OrnsteinUhlenbeckSemigroup's `TauCetiRoadmap.OrnsteinUhlenbeckSemigroup.ouSemigroup_hermiteProd` at
`d = 1` gives `P_t Heₙ = e^{−nt} Heₙ` for `t ≥ 0`. (iv) Tau Ceti's
`TauCeti.Probability.eLpNorm_ouSemigroup_le_eLpNorm` at `p = 2` (for `t ≥ 0`) makes `P_t` a
contraction of `L²(γ)`; `P_t g` is defined at every
point (for `t > 0`, `TauCetiRoadmap.OrnsteinUhlenbeckSemigroup.ouKernel_eq_withDensity` gives the
kernel a density in `L²(γ)`, so `g` is integrable against it by Cauchy–Schwarz; for `t = 0` the
kernel is the point mass at `x`), and `P_t` is linear on `L²(γ)`. (v) Tau Ceti's
`TauCeti.gaussianHermiteHilbertBasis` (basis `Heₙ/√(n!)`) expands `g = Σ bₙ Heₙ/√(n!)` in `L²(γ)`;
continuity of `P_t` gives `P_t g = Σ e^{−nt} bₙ Heₙ/√(n!)`, and applying the isometry `W` with (ii),
`W(P_t g) = Σ e^{−nt} bₙ hₙ` with `bₙ = ⟪hₙ, W g⟫`.

*Needs:* OrnsteinUhlenbeckSemigroup §1.2
(`TauCetiRoadmap.OrnsteinUhlenbeckSemigroup.ouKernel_eq_withDensity`),
OrnsteinUhlenbeckSemigroup §2.4
(`TauCetiRoadmap.OrnsteinUhlenbeckSemigroup.ouSemigroup_hermiteProd`); Tau Ceti
`TauCeti.Probability.ouKernel`, `TauCeti.Probability.ouSemigroup`,
`TauCeti.Probability.eLpNorm_ouSemigroup_le_eLpNorm`, `TauCeti.gaussianHermiteHilbertBasis`,
`TauCeti.hermiteFunctionLp`, `TauCeti.weightL2Isometry`; Mathlib
`ProbabilityTheory.measurePreserving_eval_multivariateGaussian`,
`ProbabilityTheory.multivariateGaussian_zero_one`.

**Checks.**

- `W(Heₙ/√(n!)) = hₙ` and `‖W Heₙ‖₂² = ‖Heₙ‖²_(L²(γ)) = n!`; a transform without the dilation
  by `√2` sends `He₂` to a multiple of `(x² − 1) e^{−x²/2}`, which is not proportional to `h₂`, a
  multiple of `(2x² − 1) e^{−x²/2}`.
- Eigenvalue bookkeeping: `e^{−t(n+½)} = e^{−t/2} e^{−nt}`, so the right side is
  `e^{t/2} e^{−tH} W g`; the generator relation `W(L g) = −(H − ½) W g` for `L g = g″ − u g′` holds
  pointwise for `C²` functions.
- `t ≥ 0` is needed: for `t = −1` the noise level `1 − e²` is negative, its real square root is
  `0`, so the kernel at `x` is the point mass at `e·x`, and
  `P_(−1) He₂ (x) = e² x² − 1` while `e² He₂(x) = e² x² − e²`.

### 3.2 Mehler's heat kernel and the partition function

Define `mehlerHeatKernel t x y = (2π sinh t)^{−1/2} exp(−((x² + y²) cosh t − 2xy)/(2 sinh t))`.
Prove `heat_eq_mehlerHeatKernel`: for `t > 0` and a bounded operator `T` on `L2` with
`T hₙ = e^{−t(n+½)} hₙ` for every `n`,

- for every `f ∈ L2` and every `x`, `y ↦ K_t(x, y) f(y)` is integrable, `x ↦ ∫ K_t(x, y) f(y) dy`
  is square integrable, and its class is `T f`;
- `T` is trace class: its nuclear norm `T.nuclearENorm` (Tau Ceti's trace-class gauge, the sum of
  its approximation numbers) is `1/(2 sinh(t/2))`;
- `∫ K_t(x, x) dx = 1/(2 sinh(t/2))`;
- `K_t(x, y) = e^{−t/2} π^{−1/2} e^{−(x²+y²)/2} M_t(√2 x, √2 y)` for all `x, y`, where `M_t` is
  OrnsteinUhlenbeckSemigroup's `mehlerKernel` at `d = 1`.

(Mehler's formula is DLMF 18.18.28; the transport, the trace and the route are proved here.)

Route. The last clause is algebra: with `ρ = e^{−t}`, `sinh t = (ρ⁻¹ − ρ)/2`,
`cosh t = (ρ⁻¹ + ρ)/2`, both sides equal
`ρ^{1/2}(π(1 − ρ²))^{−1/2} exp(−((x² + y²)(1 + ρ²) − 4ρxy)/(2(1 − ρ²)))`. For the first clause,
`K_t(x, ·)` is a Gaussian in `y`, hence in `L²`, so the integral converges absolutely for `f ∈ L2`.
Both sides are complex-linear in `f`, so take `f` real-valued and put
`g(u) = π^{1/4} e^{u²/4} f(u/√2)` on the one-dimensional Euclidean space, so that `W g = f` and
`g ∈ L²(γ)` by the change of variables (i) of 3.1's route, which holds for every measurable `g`.
By `TauCetiRoadmap.OrnsteinUhlenbeckSemigroup.ouKernel_eq_withDensity` (`t > 0`) and Mathlib's
`integral_withDensity_eq_integral_smul`, `P_t g(v) = ∫ g(w) M_t(v, w) dγ(w)`; the substitution
`w = √2 y` (`dγ(w) = π^{−1/2} e^{−y²} dy`) and the last clause give
`W(P_t g)(x) = e^{t/2} ∫ K_t(x, y) f(y) dy`. By 3.1 the left side is `e^{t/2} T f` in `L2`. For the
trace: `T` agrees on the basis `TauCeti.hermiteHilbertBasis ℂ` with the conjugate of
`lp.diagonalCLM d`, `dₙ = e^{−t(n+½)}`, by the coordinate isometry, so the two bounded operators are
equal; approximation numbers are invariant under such conjugation
(`ContinuousLinearMap.singularValue_comp_linearIsometryEquiv`) and those of the diagonal operator
with decreasing `|dₙ|` are `|dₙ|` (`lp.singularValue_diagonalCLM`); so
`T.nuclearENorm = Σ e^{−t(n+½)} = e^{−t/2}/(1 − e^{−t}) = 1/(2 sinh(t/2))`. On the diagonal,
`K_t(x, x) = ρ^{1/2}(π(1 − ρ²))^{−1/2} e^{−x²(1−ρ)/(1+ρ)}`, whose integral is `ρ^{1/2}/(1 − ρ)`, the
same number.

*Needs:* 3.1; OrnsteinUhlenbeckSemigroup §1.2 (`mehlerKernel`,
`TauCetiRoadmap.OrnsteinUhlenbeckSemigroup.ouKernel_eq_withDensity`); Tau Ceti
`TauCeti.hermiteHilbertBasis`, `lp.diagonalCLM`, `lp.singularValue_diagonalCLM`,
`ContinuousLinearMap.singularValue_comp_linearIsometryEquiv`, `ContinuousLinearMap.nuclearENorm`;
Mathlib `integral_withDensity_eq_integral_smul`, `integral_gaussian`.

**Checks.**

- The power series in `ρ` of `ρ^{−1/2} e^{(x²+y²)/2} K_t(x, y)` agrees with
  `Σ ρⁿ hₙ(x) hₙ(y) e^{(x²+y²)/2}` through `ρ⁶`, as polynomials in `x, y`.
- The trace: `∫ e^{−c x²} dx = √(π/c)` with `c = (1 − ρ)/(1 + ρ)` gives `ρ^{1/2}/(1 − ρ)`, and
  `(e^{t/2} − e^{−t/2}) e^{−t/2} = 1 − e^{−t}` gives `1/(2 sinh(t/2))`. Halving matters: the
  operator `e^{−t(P²+Q²)}` of QuantumFoundations' normalisation would have trace `1/(2 sinh t)`.
- Without the dilation by `√2` the transport identity fails, already at `t = 1`, `x = 1`,
  `y = 0`.
- `t = 0` is excluded: `T` is then the identity, which is not trace class
  (`ContinuousLinearMap.nuclearENorm_id_eq_top`), while `1/(2 sinh 0)` is `0` in Lean and
  `mehlerHeatKernel 0` is identically `0`.

### Examples

- The partition function of one mode at inverse temperature `β` is `Z(β) = 1/(2 sinh(β/2))`, and
  its mean energy `−d log Z/dβ = ½ coth(β/2)` is Planck's formula with the zero-point energy `½`.
- At `x = y = 0`, `K_t(0, 0) = (2π sinh t)^{−1/2}`, which tends to `∞` as `t → 0⁺` and behaves like
  `π^{−1/2} e^{−t/2}` for large `t`, the ground-state contribution `e^{−t/2} h₀(0)²`.

### Dependencies

3.1 needs OrnsteinUhlenbeckSemigroup §§1.2 and 2.4, Tau Ceti's Ornstein–Uhlenbeck semigroup and
its Gaussian Hermite basis; 3.2 needs 3.1, OrnsteinUhlenbeckSemigroup §1.2 and Tau Ceti's
trace-class gauge.

## Layer 4: the unitary group

This layer gives `e^{−itH}` as an integral operator on `(0, π)` and the exact rotation of position
and momentum. It is meant for consumers working with the oscillator propagator (fractional Fourier
transforms, the metaplectic action of rotations at the Archimedean place) and for coherent-state
dynamics. It begins with the convergence of Hermite expansions in Schwartz space, which rests on
the polynomial growth of the Schwartz seminorms of the Hermite functions proved in Tau Ceti; 4.2
uses both, and other consumers need the convergence on its own.

### 4.0 Hermite functions in Schwartz space

Here `hₙ` is `TauCeti.hermiteSchwartzMap n`, the `n`-th Hermite function as an element of the real
Schwartz space `𝓢(ℝ, ℝ)`, and `p_{k,m}(f) = sup_x |x|ᵏ |f⁽ᵐ⁾(x)|` is Mathlib's
`SchwartzMap.seminorm ℝ k m`.

The polynomial growth of the seminorms along the Hermite functions is in Tau Ceti, in
`TauCeti/Analysis/SpecialFunctions/Hermite/Function/Schwartz/Seminorm.lean`, and is cited here,
not restated: `TauCeti.exists_seminorm_hermiteSchwartzMap_le` says that for all natural numbers
`k`, `m` there are a real `C ≥ 0` and a natural number `N` with `p_{k,m}(hₙ) ≤ C (1 + n)ᴺ` for
every `n`, and `TauCeti.exists_hermiteSchwartzMap_le_of_continuous` says the same of every seminorm
`p` on `𝓢(ℝ, ℝ)` that is continuous. The same file has the uniform bound
`TauCeti.hermiteFunction_sq_le`, `hₙ(x)² ≤ 2(n + 1)` for every `x`.

Prove `hasSum_hermiteSchwartzMap_expansion`: for every `f ∈ 𝓢(ℝ, ℝ)`, the series
`Σₙ (∫ hₙ f) hₙ` converges to `f` in the topology of `𝓢(ℝ, ℝ)`, unconditionally. (Proved here.)

Route. Let `cₙ = ∫ hₙ f`. The operator `N = (−d²/dx² + x² − 1)/2` maps Schwartz space into
itself, is symmetric there, and `N hₙ = n hₙ`,
so `(n + 1)ʲ cₙ = ∫ hₙ (N + 1)ʲ f` and `|cₙ| ≤ ‖(N + 1)ʲ f‖₂ (n + 1)^(−j)` for every `j`; hence
`Σₙ (1 + n)ʲ cₙ² < ∞` for every `j`. No completeness of Schwartz space is used: the remainder is
bounded directly. Fix `k`, `m`, a finite set `F` of indices, and let `u = f − Σ_{n ∈ F} cₙ hₙ`, a
Schwartz function with `∫ hₙ u = cₙ` for `n ∉ F` and `0` for `n ∈ F`. Let `T` be a word of length
`ℓ` in `x` and `d/dx`, and `T*` the reversed word with the sign `(−1)^(number of d/dx)`, so that
`∫ hⱼ T u = ∫ (T* hⱼ) u` by integration by parts. By the ladder relations
`x hₙ = √(n/2) hₙ₋₁ + √((n+1)/2) hₙ₊₁` and `hₙ′ = √(n/2) hₙ₋₁ − √((n+1)/2) hₙ₊₁`
(`TauCeti.mul_hermiteFunction`, `TauCeti.deriv_hermiteFunction`; the first term is absent for
`n = 0`), whose square roots are at most `1 + n`, `T* hⱼ` is a sum of at most `2^ℓ` terms
`a hᵢ` with `|i − j| ≤ ℓ` and `|a| ≤ (1 + j + ℓ)^ℓ`, so
`|∫ hⱼ T u|² ≤ 4^ℓ (1 + j + ℓ)^(2ℓ) Σ_{|i − j| ≤ ℓ, i ∉ F} cᵢ²`. Summing over `j`, by Parseval's
identity for the Hermite basis of `L²(ℝ)` (`TauCeti.hasSum_hermiteFunctionLp_expansion`), each
`i` occurring for at most `2ℓ + 1` values of `j`, all at most `i + ℓ`,
`‖T u‖₂² ≤ (2ℓ + 1) 4^ℓ Σ_{i ∉ F} (1 + i + 2ℓ)^(2ℓ) cᵢ²`. Now `v = xᵏ u⁽ᵐ⁾` is a Schwartz function,
and, as in the proof of `TauCeti.hermiteFunction_sq_le` (`v²` tends to `0` at `−∞`, so
`v(x)² = ∫_(−∞)^x 2vv′`, and `2|vv′| ≤ v² + v′²`), `sup v² ≤ ‖v‖₂² + ‖v′‖₂²`, where `v = T₁ u`
and `v′ = T₂ u` for words of lengths `k + m` and `k + m + 1`. So `p_{k,m}(u)²` is at most a
constant, depending on `k` and `m` only, times `Σ_{i ∉ F} (1 + i)^(2(k + m + 1)) cᵢ²`, the sum
over the complement of `F` of a
summable family, which tends to `0` along the finite sets `F` (`tendsto_tsum_compl_atTop_zero`).
As the `p_{k,m}` give the topology of `𝓢(ℝ, ℝ)` (`schwartz_withSeminorms`,
`WithSeminorms.tendsto_nhds`), the partial sums over finite sets converge to `f`, which is the
statement.

*Needs:* Tau Ceti `TauCeti.hermiteSchwartzMap`, `TauCeti.exists_seminorm_hermiteSchwartzMap_le`,
`TauCeti.exists_hermiteSchwartzMap_le_of_continuous`, `TauCeti.hermiteFunction_sq_le`,
`TauCeti.mul_hermiteFunction`, `TauCeti.deriv_hermiteFunction`,
`TauCeti.hermiteFunction_oscillator`, `TauCeti.hasSum_hermiteFunctionLp_expansion`; Mathlib
`SchwartzMap.seminorm`, `schwartz_withSeminorms`, `WithSeminorms.tendsto_nhds`,
`tendsto_tsum_compl_atTop_zero`.

**Checks.**

The first three Checks concern the cited growth bounds.

- `n = 0`: `h₀(x)² = π^(−1/2) e^{−x²} ≤ π^(−1/2) < 2`, and
  `p_{1,0}(h₀) = π^(−1/4) e^{−1/2}`, attained at `x = ±1`.
- Polynomial growth cannot be replaced by a bound uniform in `n`: `‖x hₙ‖₂² = n + ½` by the
  three-term relation, and `‖x hₙ‖₂ ≤ (π/2)^(1/2) (p_{1,0}(hₙ) + p_{3,0}(hₙ))`, so
  `p_{1,0}(hₙ) + p_{3,0}(hₙ) ≥ (2/π)^(1/2) (n + ½)^(1/2)`.
- The bound `TauCeti.hermiteFunction_sq_le` is not sharp (Cramér's inequality gives
  `|hₙ| ≤ π^(−1/4)`), and nothing here needs a sharp one.
- In `hasSum_hermiteSchwartzMap_expansion`, `f = h₃` has `cₙ = 0` for `n ≠ 3` and `c₃ = 1`.

### 4.1 Mehler's kernel for the unitary group

Define `mehlerPropagatorKernel`, the kernel `K(x, y)` given by
`e^{−iπ/4} (2π sin t)^{−1/2} exp(i((x² + y²) cos t − 2xy)/(2 sin t))`.
Prove `propagator_eq_mehlerPropagatorKernel`: for `0 < t < π`, a bounded operator `U` on `L2` with
`U hₙ = e^{−it(n+½)} hₙ` for every `n`, and `f ∈ L2` that is integrable, `y ↦ K(x, y) f(y)` is
integrable for every `x`, `x ↦ ∫ K(x, y) f(y) dy` is square integrable, and its class is `U f`.
(Proved here, from DLMF 18.18.28.)

Route. For `|z| < 1` DLMF 18.18.28, multiplied by `π^{−1/2} e^{−(x²+y²)/2}`, reads
`Σ zⁿ hₙ(x) hₙ(y) = (π(1 − z²))^{−1/2} exp((2xyz − (x² + y²) z²)/(1 − z²) − (x² + y²)/2)`, with the
principal square root (`Re(1 − z²) > 0` on the disc). Take `z = e^{−(ε + it)}`, `ε > 0`, and call
`K_ε(x, y)` the right side times `e^{−(ε+it)/2}`. (a) The series converges absolutely: at the
point `(x, x)` with `|z|` in place of `z` its terms `|z|ⁿ hₙ(x)²` are nonnegative with finite
sum, and Cauchy–Schwarz bounds `Σ |z|ⁿ |hₙ(x) hₙ(y)|` by the geometric mean of the sums at `(x, x)`
and `(y, y)`. For fixed `x` it also converges in `L²(dy)` (its coefficients `zⁿ hₙ(x)` are square
summable), so `∫ K_ε(x, y) f(y) dy = Σ e^{−(ε+it)(n+½)} cₙ hₙ(x)` for every `x`, and the right
side, as a function of `x`, is the `L²` sum `Σ e^{−(ε+it)(n+½)} cₙ hₙ`. (b) The real part of the
quadratic form in the exponent is `≤ 0`: in the coordinates `(x ± y)/√2` its coefficients are
`(1 − z)/(2(1 + z))` and `(1 + z)/(2(1 − z))`, whose real parts are `(1 − |z|²)/(2|1 ± z|²) ≥ 0`.
Since `|1 − z²|` stays away from `0` for `ε ∈ (0, 1]` (its limit is `2 sin t > 0`), `|K_ε(x, y)|` is
bounded uniformly in `ε, x, y`. (c) As `ε → 0⁺`, `1 − z² → 2 sin t · e^{i(π/2 − t)}` with argument
in `(−π/2, π/2)`, so the principal root tends to `(2 sin t)^{1/2} e^{i(π/4 − t/2)}`, and
`K_ε(x, y) → mehlerPropagatorKernel t x y` pointwise. Dominated convergence with `f ∈ L¹` gives
pointwise convergence of the integrals; dominated convergence in `ℓ²` gives
`Σ e^{−(ε+it)(n+½)} cₙ hₙ → U f` in `L2` (`U` is determined by `hU` and
`TauCeti.hasSum_hermiteFunctionLp_expansion`). A subsequence converges almost everywhere, so the two
limits agree almost everywhere, and the pointwise limit, being measurable and equal a.e. to `U f`,
is square integrable.

*Needs:* Tau Ceti `TauCeti.hasSum_hermiteFunctionLp_expansion`, `TauCeti.hermiteHilbertBasis`;
DLMF 18.18.28 for complex `z`; Mathlib dominated convergence. The second Check uses
`TauCeti.fourier_twoPiHermiteFunctionLp` and `TauCeti.twoPiHermiteFunction_def`.

**Checks.**

- The exact Gaussian integrals `∫ K(t, x, y) hₙ(y) dy = e^{−it(n+½)} hₙ(x)` for `n ≤ 2` and
  `t ∈ {π/3, π/2, 2π/3}` (evaluated at `x ∈ {0, 3/10, −6/5}`). The phase is pinned: at `t = π/2`
  the prefactor `e^{+iπ/4}` instead of `e^{−iπ/4}` gives `i e^{−iπ/4} h₀` instead of `e^{−iπ/4} h₀`.
- `t = π/2`: the kernel is `e^{−iπ/4}(2π)^{−1/2} e^{−ixy}`, so `e^{−iπH/2} = e^{−iπ/4} F₁`. With the
  unitary dilation `(D f)(x) = (2π)^{1/4} f(√(2π) x)`, `D hₙ` is Tau Ceti's `twoPiHermiteFunction n`
  (`TauCeti.twoPiHermiteFunction_def`), and `TauCeti.fourier_twoPiHermiteFunctionLp` gives
  `𝓕 = D F₁ D⁻¹` on `L2`; so `e^{−iπH/2} = e^{−iπ/4} D⁻¹ 𝓕 D` in Mathlib's convention.
- `L¹` is needed for the pointwise integral: `|K(x, y)| = (2π sin t)^{−1/2}` does not decay in `y`,
  so for `f(y) = (1 + |y|)^{−1}`, which is in `L²` but not `L¹`, `y ↦ K(x, y) f(y)` is integrable at
  no `x`.

### 4.2 The exact Heisenberg evolution

Prove `heisenberg_rotation`: for real `t`, a bounded operator `U` on `L2` with
`U hₙ = e^{−it(n+½)} hₙ`, and a Schwartz function `ψ`, there is a Schwartz function `φ` with
`U ψ = φ` in `L2`, and with `Q = x` and `P = −i d/dx` on Schwartz space (`SchwartzMap.smulLeftCLM`
for the multiplier `x ↦ (x : ℂ)`, which has temperate growth, and `−i SchwartzMap.derivCLM`),

    Q φ = U(cos t · Q ψ + sin t · P ψ),    P φ = U(cos t · P ψ − sin t · Q ψ).

So `U*QU = Q cos t + P sin t` and `U*PU = P cos t − Q sin t` on Schwartz space, which `U` maps into
itself. (Proved here.)

Relation to the metaplectic representation. MetaplecticAutomorphicForms §1.3 defines the group of
pairs `(g, A)`, `A` unitary on `L²(X)`, with `A ρ(h) A⁻¹ = ρ(g·h)` for the Weyl (Schrödinger)
operators `ρ(h)`, and §2.4c restricts it to the Weil representation; §0.18 identifies the smooth
vectors over `ℝ` with Schwartz space. ThetaKernelsForUnitaryDualPairs §3.45(ii) states that the
lift of `exp(θJ)` acts in the Fock model, for `N = 1`, on the polynomials of degree `k` by
`e^{−i(k+½)θ}`. Reaching 4.2 from these statements takes at least four steps: identify `U` with that
operator (the Bargmann transform of 3.45(i) carries the Hermite functions to the monomials, a
dilation converts the character `x ↦ e^{2πix}` used there to the units here, and the orientation
of `J` fixes the sign of `t`); show that `U` preserves Schwartz space (covariance and §0.18);
differentiate the covariance on smooth vectors to pass from the Weyl operators to `Q` and `P`;
and convert the normalisations back. The statement here is that unbounded form for `Q = x`,
`P = −i d/dx`, proved directly from the Hermite expansion.

Route. Throughout, `hₙ` is taken in the complex Schwartz space `𝓢(ℝ, ℂ)` as Tau Ceti's
`TauCeti.complexHermiteSchwartzMap n`, the image of `TauCeti.hermiteSchwartzMap n ∈ 𝓢(ℝ, ℝ)` under
`SchwartzMap.postcompCLM Complex.ofRealCLM` (composition with the inclusion `ℝ → ℂ`). Its
Schwartz seminorms are those of the real `hₙ` (`TauCeti.seminorm_complexHermiteSchwartzMap`), and
its class in `L2` is `TauCeti.hermiteFunctionLp ℂ n` (`TauCeti.toLp_complexHermiteSchwartzMap`).
(Tau Ceti's
`TauCeti.twoPiHermiteSchwartzMap` is a complex Schwartz Hermite function with a different scaling
and is not used.) (i) Coefficients of a Schwartz function decay rapidly.
`N = (−d²/dx² + x² − 1)/2` maps Schwartz space into itself and is symmetric there, and
`N hₙ = n hₙ` (`TauCeti.hermiteFunction_oscillator`), so `(n + 1)ᵏ cₙ = ⟪hₙ, (N + 1)ᵏ ψ⟫` and
`|cₙ| ≤ ‖(N + 1)ᵏ ψ‖₂ (n + 1)^(−k)` for every `k`. (ii) Schwartz seminorms of `hₙ` grow
polynomially: this is `TauCeti.exists_seminorm_complexHermiteSchwartzMap_le`, the transfer of
`TauCeti.exists_seminorm_hermiteSchwartzMap_le` (cited in 4.0) to the complex `hₙ`. (iii) Hence,
with `|cₙ|` decaying faster than every power, `Σ e^{−it(n+½)} cₙ hₙ` converges absolutely in every
Schwartz seminorm. Its sum `φ`, defined pointwise, is smooth with termwise derivatives (uniform
convergence of every derivative series) and is a Schwartz function, and the partial sums tend to `φ`
in every seminorm. As `‖g‖₂ ≤ (π/2)^(1/2) sup |(1 + x²) g(x)|`, they also tend to `φ` in `L2`, while
they tend to `U ψ` there by `TauCeti.hasSum_hermiteFunctionLp_expansion` and continuity of `U`; so
the class of `φ` is `U ψ`. (At `t = 0`, applied to the real and imaginary parts of `ψ`, steps
(i)–(iii) are `hasSum_hermiteSchwartzMap_expansion` of 4.0, the convergence of Hermite expansions in
the Schwartz topology, which ThetaKernelsForUnitaryDualPairs uses in the route of §3.45; for `t ≠ 0`
the same steps are run with the phases `e^{−it(n+½)}`, of modulus `1`.) (iv) `Q` and `P` are
continuous on Schwartz space, so `Q φ` and `P φ` are the termwise series.
Their `hₘ`-coefficients are `√((m+1)/2) e^{−it(m+3/2)} c_(m+1) + √(m/2) e^{−it(m−½)} c_(m−1)` and
the analogous ones for `P`. The coefficients of `cos t · Qψ + sin t · Pψ` are
`⟪Q hₘ, ψ⟫ cos t + ⟪P hₘ, ψ⟫ sin t` (both operators are symmetric on Schwartz space), and
multiplying by `e^{−it(m+½)}` gives the same numbers, because `cos t − i sin t = e^{−it}` and
`cos t + i sin t = e^{it}`. Two elements of `L2` with the same Hermite coefficients are equal.

*Needs:* 4.0; Tau Ceti `TauCeti.hermiteFunction_oscillator`, `TauCeti.mul_hermiteFunction`,
`TauCeti.deriv_hermiteFunction`, `TauCeti.hasSum_hermiteFunctionLp_expansion`,
`TauCeti.hermiteSchwartzMap` (`hₙ` as a real Schwartz function),
`TauCeti.exists_seminorm_hermiteSchwartzMap_le`, `TauCeti.complexHermiteSchwartzMap`,
`TauCeti.seminorm_complexHermiteSchwartzMap`, `TauCeti.toLp_complexHermiteSchwartzMap`,
`TauCeti.exists_seminorm_complexHermiteSchwartzMap_le`; Mathlib
`SchwartzMap.postcompCLM` (with `Complex.ofRealCLM`, to pass to `𝓢(ℝ, ℂ)`),
`SchwartzMap.smulLeftCLM`, `SchwartzMap.derivCLM`, `SchwartzMap.toLp`. The third Check uses
`TauCeti.hermiteFunction_neg`.

**Checks.**

- `ψ = hₖ`, `k ≤ 2`: `x e^{−it(k+½)} hₖ` and `U(cos t · x hₖ − i sin t · hₖ′)` agree, and so do the
  momentum sides; replacing `+ sin t · P` by `− sin t · P` fails
  already for `h₀`.
- On the truncated Fock matrices (size 12, `t = 7/10`), `U*aU = e^{−it} a`,
  `U*QU = Q cos t + P sin t` and `U*PU = P cos t − Q sin t`, with `Q = (a + a†)/√2`,
  `P = (a − a†)/(i√2)`.
- `t = π`: `U f(x) = −i f(−x)` (from `e^{−iπ(n+½)} = −i(−1)ⁿ` and `TauCeti.hermiteFunction_neg`),
  and the rotation reads `U*QU = −Q`, `U*PU = −P`.

### Examples

- Parity and its square: `e^{−iπH} f(x) = −i f(−x)` and `e^{−2πiH} = −1`, from
  `e^{−2πi(n+½)} = −1`; the formula of 4.1 on `(π, 2π)` follows by composing with parity.
- Expectations follow the classical orbit: for a unit Schwartz vector `ψ`, the expectations
  `q(t) = ⟪U ψ, Q U ψ⟫` and `p(t) = ⟪U ψ, P U ψ⟫` satisfy `q(t) = q(0) cos t + p(0) sin t` and
  `p(t) = p(0) cos t − q(0) sin t`.

### Dependencies

4.0 and 4.1 need Tau Ceti's Hermite basis, its ladder identities and (4.0) its seminorm bounds
for the Hermite functions only; 4.2 needs 4.0; none of them needs Layers 1–3.

## Scope and ownership

Owned here: Dirac's ladder theorem and the vacuum towers on an inner product space (Layer 1), the
Rellich–Dixmier theorem in Hilbert-basis form (Layer 2), the equivalence of the
Ornstein–Uhlenbeck semigroup with `e^{−t(H − ½)}` under the ground-state transform, Mehler's heat
kernel with the trace norm and diagonal integral of `e^{−tH}` (Layer 3), Mehler's kernel of
`e^{−itH}` on `(0, π)`, the exact rotation of position and momentum on Schwartz space, and the
convergence of Hermite expansions in Schwartz space (Layer 4). None of these is stated by a
roadmap on main or by a pinned library.
The metaplectic operator of a rotation, covariant with the Weyl operators, belongs to
MetaplecticAutomorphicForms (§§1.3, 2.4c),
and ThetaKernelsForUnitaryDualPairs §3.45(ii) gives its action in the Fock model; 4.2 states how
its own statement relates to them.

Already in the library or on main, and used rather than restated:

- Tau Ceti (from the completed roadmap OrthogonalL2Bases): the Hermite functions, their
  orthonormality, Hilbert basis and Parseval identity, the ladder, number and oscillator operators
  on real Schwartz space with the commutation relation, `H hₙ = (n + ½) hₙ`, and the Fourier
  eigenrelation; the Gaussian Hermite basis of `L²(γ)`; trace-class operators through the nuclear
  gauge.
- Tau Ceti: the Ornstein–Uhlenbeck kernel and semigroup on `EuclideanSpace ℝ ι` and its
  contraction of `Lᵖ(γ)` (used in 3.1 and 3.2).
- Tau Ceti: the polynomial growth of the Schwartz seminorms of the Hermite functions, in
  `𝓢(ℝ, ℝ)` and in `𝓢(ℝ, ℂ)`, and the uniform bound `hₙ(x)² ≤ 2(n + 1)` (cited in 4.0 and 4.2).
- QuantumFoundations §9.2: the closures of the ladder operators with their domains, the closed
  oscillator `2N + 1`, its pure point spectrum, resolvent and functional calculus, and Nelson's
  theorem for `Q`, `P`; §4.2 the uncertainty relations and their Gaussian minimisers; §6.4 Fock
  space and `‖(a†)ⁿΩ‖² = n!`; §6.7 the cutoff oscillator. The ground state as the unique solution of
  `aψ = 0`, the zero-point energy `½ = min ⟪ψ, Hψ⟫` and the virial identity
  `⟪hₙ, x² hₙ⟫ = ⟪hₙ, p² hₙ⟫ = n + ½` follow in one or two steps from these and are not targets.
- UnboundedOperators: common invariant domains and Nelson's theorem (§5.3), the theorem that no
  bounded `P`, `Q` satisfy `PQ − QP = c` with `c ≠ 0` (§5.1, UO-E01), and the oscillator cores
  (§5.6, UO-E05).
- MetaplecticAutomorphicForms §1.2: the Stone–von Neumann theorem for Weyl pairs, which is a
  different hypothesis from that of 2.1.
- OrnsteinUhlenbeckSemigroup: Mehler's formula for the Ornstein–Uhlenbeck semigroup with respect to
  the Gaussian measure and the Hermite eigenfunctions of its generator; 3.1 and 3.2 transport them,
  and its `mehlerKernel` relates to `mehlerHeatKernel` by the last clause of 3.2.

Not treated here: the Segal–Bargmann transform and coherent states, which
SpecialFunctionsAffineHeisenbergGroups (§3.4) and ThetaKernelsForUnitaryDualPairs (§3.45) treat,
and which the roadmap SegalBargmannSpaceAndCoherentStates develops, with the ladder theorem here
instantiated on the Fock space as an Example;
Cramér's inequality `|hₙ(x)| ≤ π^{−1/4}` (DLMF 18.14.9); Plancherel–Rotach asymptotics and the
classical (arcsine) limit of `|hₙ|²`; multidimensional and anisotropic oscillators; anharmonic
perturbations; the metaplectic representation.

Related formal work. The physlib library (leanprover-community/physlib, formerly PhysLean) has a
harmonic oscillator development on Schwartz space with eigenstates, ladder operators and a
one-dimensional completeness proof, and an algebraic ladder system over a field with vacuum words
and an occupation basis. Nothing here is taken from it.

## Exact supplier contracts

### From Mathlib

- `LinearPMap`, `LinearPMap.closure`, `LinearPMap.adjoint`, `LinearPMap.IsFormalAdjoint`,
  `IsSelfAdjoint` (the unbounded adjoint on a complete space), `HilbertBasis`,
  `exists_hilbertBasis`, `Module.End.eigenspace`.
- `ProbabilityTheory.stdGaussian`, `ProbabilityTheory.measurePreserving_eval_multivariateGaussian`,
  `ProbabilityTheory.multivariateGaussian_zero_one`, `integral_withDensity_eq_integral_smul`,
  `integral_gaussian`.
- `SchwartzMap.smulLeftCLM` (multiplication by a function of temperate growth),
  `SchwartzMap.derivCLM`, `SchwartzMap.toLp`; `MemLp`, `eLpNorm`, `Lp`.
- `SchwartzMap.seminorm`, `schwartz_withSeminorms`, `WithSeminorms.tendsto_nhds`,
  `tendsto_tsum_compl_atTop_zero` (4.0), `SchwartzMap.postcompCLM`, `Complex.ofRealCLM` (4.2).

### From Tau Ceti

- `TauCeti.hermiteFunction`, `TauCeti.hermiteFunctionLp`, `TauCeti.hermiteHilbertBasis`,
  `TauCeti.hasSum_hermiteFunctionLp_expansion`
  (`Analysis/SpecialFunctions/Hermite/Function/{Basic,Lp,HilbertBasis,Parseval}.lean`).
- `TauCeti.mul_hermiteFunction`, `TauCeti.deriv_hermiteFunction` (`.../Function/Ladder.lean`),
  `TauCeti.hermiteFunction_oscillator` (`.../Function/Oscillator.lean`),
  `TauCeti.hermiteFunction_neg` (`.../Function/Basic.lean`), `TauCeti.hermiteAnnihilationCLM`,
  `TauCeti.hermiteCreationCLM`, `TauCeti.hermiteOscillatorCLM` (`.../Function/Operator.lean`),
  `TauCeti.hermiteSchwartzMap` (`.../Function/Schwartz/Basic.lean`).
- `TauCeti.exists_seminorm_hermiteSchwartzMap_le`,
  `TauCeti.exists_hermiteSchwartzMap_le_of_continuous`, `TauCeti.hermiteFunction_sq_le`
  (`.../Function/Schwartz/Seminorm.lean`), cited in 4.0; `TauCeti.complexHermiteSchwartzMap`,
  `TauCeti.seminorm_complexHermiteSchwartzMap`, `TauCeti.toLp_complexHermiteSchwartzMap`,
  `TauCeti.exists_seminorm_complexHermiteSchwartzMap_le` (`.../Function/Schwartz/Complex.lean`),
  used in 4.2.
- `TauCeti.twoPiHermiteFunction_def` (`.../Function/Fourier/Basic.lean`),
  `TauCeti.fourier_twoPiHermiteFunctionLp` (`.../Function/Fourier/HilbertBasis.lean`).
- `TauCeti.Probability.noiseKernel` (`Probability/DenoisingDiffusion/NoiseKernel.lean`): at
  signal level `a` it sends `x` to the law of `√a • x + √(1 − a) • e`, `e` standard Gaussian on
  `EuclideanSpace ℝ ι`. `TauCeti.Probability.ouKernel` at time `t` is the noising kernel at signal
  level `e^{−2t}`, and `TauCeti.Probability.ouSemigroup` at time `t` sends `f` to the function
  whose value at `x` is the integral of `f` against that kernel at `x`, `0` where `f` is not
  integrable (`Probability/OrnsteinUhlenbeck/Basic.lean`); used at `ι = Fin 1` in the statement of
  3.1 and in the routes of 3.1 and 3.2.
- `TauCeti.Probability.eLpNorm_ouSemigroup_le_eLpNorm` (`Probability/OrnsteinUhlenbeck/Basic.lean`):
  for `t ≥ 0` and `1 ≤ p`, `‖P_t f‖_(Lᵖ(γ)) ≤ ‖f‖_(Lᵖ(γ))` for every `f`; used at `p = 2` in
  3.1 (iv).
- `TauCeti.gaussianHermiteHilbertBasis` (`Probability/Distributions/Gaussian/Hermite/Basis.lean`),
  `TauCeti.weightL2Isometry` (`MeasureTheory/Function/WeightL2Isometry.lean`).
- `ContinuousLinearMap.nuclearENorm`, `ContinuousLinearMap.nuclearENorm_id_eq_top`
  (`Analysis/OperatorIdeal/Nuclear/Basic.lean`), the trace-class family
  `TauCeti.OperatorIdealFamily.traceClass` whose gauge it is (`.../Family/TraceClass.lean`),
  `ContinuousLinearMap.singularValue_comp_linearIsometryEquiv`
  (`.../ApproximationNumber/Isometry.lean`), `lp.diagonalCLM`
  (`Analysis/Normed/Lp/Diagonal/Basic.lean`), `lp.singularValue_diagonalCLM`
  (`.../ApproximationNumber/Diagonal.lean`).
- `TauCeti.heisenberg` (named in Layer 1 only).

### From TauCetiRoadmap.UnboundedOperators

- §5.3 (UO-E03): `CommonInvariantDomain`, `CommonInvariantDomain.action`,
  `CommonInvariantDomain.restricted`, copied verbatim; `nelson_essential_selfAdjoint` (symmetric
  restrictions with a mixed-word factorial bound on a common dense invariant domain have
  self-adjoint closures), used in step 5 of 2.1. §5.6 (UO-E05), used in a Check of 2.1; §5.1
  (UO-E01), cited in the scope section.

### From TauCetiRoadmap.VonNeumannAlgebras

- V10.ClosedOperators: for a densely defined closed operator `T`, `T*T` and `TT*` are self-adjoint
  and positive, and the polar decomposition `T = U|T|` with `U` a partial isometry from the closure
  of the range of `|T|` onto the closure of the range of `T`; used in steps 1–2 of 2.1.

### From TauCetiRoadmap.SelfAdjointSpectralTheory

- SA-E01 (spectral measure of a self-adjoint operator), SA-E03 (spectral projection), SA-E08
  (support on the spectrum), SA-E09 (self-adjoint spectral restriction), SA-E10 (gap resolvent),
  SA-E13 (form bounds on a spectral range); used in step 2 of 2.1.

### From TauCetiRoadmap.QuantumFoundations

- §9.2: the functional calculus of the closed oscillator `2N + 1`, which identifies the operators
  `T` and `U` of the Conventions with `e^{−tH}` and `e^{−itH}`. Nothing in a target's route rests
  on it.

### From TauCetiRoadmap.OrnsteinUhlenbeckSemigroup

- OrnsteinUhlenbeckSemigroup §1.2 `mehlerKernel`, copied verbatim, on `EuclideanSpace ℝ (Fin d)`.
  The kernel and semigroup of its §1.1 coincide by definition with Tau Ceti's
  `TauCeti.Probability.ouKernel` and `TauCeti.Probability.ouSemigroup` at `ι = Fin d`, so the two
  statements below apply to the Tau Ceti objects.
- OrnsteinUhlenbeckSemigroup §1.2
  `TauCetiRoadmap.OrnsteinUhlenbeckSemigroup.ouKernel_eq_withDensity`: for `t > 0`,
  the Ornstein–Uhlenbeck kernel at `t` and `x` is the standard Gaussian with density
  `mehlerKernel t x ·`; used in 3.1 (iv) and 3.2.
- OrnsteinUhlenbeckSemigroup §2.4
  `TauCetiRoadmap.OrnsteinUhlenbeckSemigroup.ouSemigroup_hermiteProd`: for `t ≥ 0`,
  `P_t H_α = e^{−|α|t} H_α`; used in 3.1 (iii) at `d = 1`.

## References

- J. Dixmier, *Sur la relation i(PQ − QP) = 1*, Compositio Math. 13 (1956–1958), 263–269 (Numdam);
  Théorème 1, p. 265, proof pp. 265–267.
- F. Rellich, *Der Eindeutigkeitssatz für die Lösungen der quantenmechanischen
  Vertauschungsrelationen*, Nachr. Akad. Wiss. Göttingen, Math.-Phys. Kl. (1946), 107–115 (cited
  through Dixmier).
- G. Teschl, *Mathematical Methods in Quantum Mechanics*, 2nd ed., Graduate Studies in Mathematics
  157, AMS, 2014 (author's PDF); §8.3, pp. 212–214 (the ladder argument on p. 213); §8.4,
  Theorem 8.6, pp. 214–215.
- NIST Digital Library of Mathematical Functions, §18.18, equation 18.18.28 (Mehler's formula for
  `|z| < 1`); §18.14, equation 18.14.9 (the bound in the scope section).
