# Roadmap: State dimensional uncertainty on star algebras

**Summary.** This roadmap builds, over `Mathlib`, the covariance matrix `Σ` and the bracket matrix `Ω` of a state `ω` on a unital star-ordered algebra `A` over `ℂ` (for instance a unital C*-algebra, or `M_d(ℂ)` with the Loewner order), and proves `|det Ω| ≤ det Σ` for every finite family of self-adjoint elements. It then adds the invariance of `Σ + iΩ` under a group of `*`-automorphisms fixing `ω`, and Schur's lemma for covariances. It specializes to `A = M_d(ℂ)` and to the cube `M_d(ℂ) ⊗ M_d(ℂ) ⊗ M_d(ℂ)` with its three factors, where `Ω` is block diagonal and Schur's lemma applies once per factor.

## Conventions

- **Algebras.** `A` is a unital ring with `[PartialOrder A] [StarRing A] [StarOrderedRing A] [Algebra ℂ A] [StarModule ℂ A]`. `ℂ` carries the order of the scoped `ComplexOrder`, and matrix algebras the Loewner order of the scoped `MatrixOrder` (`Matrix.instStarOrderedRing`).
- **State.** A state on `A` is a positive linear functional `ω : A →ₚ[ℂ] ℂ` (Mathlib's `PositiveLinearMap`) with `ω 1 = 1`. Since `0 ≤ star x * x` (`star_mul_self_nonneg`), `0 ≤ ω (star x * x)` for all `x`. On a unital C*-algebra these are exactly the states of VonNeumannAlgebras Layer 0, which proves the equivalence of `ω 1 = 1` with operator norm one. Witness: on `A = ℂ`, the identity.
- **Fluctuation.** `fluctuation ω x = x - ω x • 1`. Witness: `fluctuation ω 1 = 0`.
- **Covariance and bracket matrices.** For `a : ι → A`, `covarianceMatrix ω a i j = (ω (star (fluctuation ω (a i)) * fluctuation ω (a j))).re` and `bracketMatrix ω a i j = (ω (star (fluctuation ω (a i)) * fluctuation ω (a j))).im`, both `Matrix ι ι ℝ`. Witness: for `A = ℂ` and `a = fun _ => 1` both are `0`.
- **Cube.** `Cube d = Fin d × Fin d × Fin d`, `MatAlg d = Matrix (Fin d) (Fin d) ℂ`, and `alongX x = x ⊗ₖ (1 ⊗ₖ 1)`, `alongY x = 1 ⊗ₖ (x ⊗ₖ 1)`, `alongZ x = 1 ⊗ₖ (1 ⊗ₖ x)`, using `Matrix.kroneckerMap` (`⊗ₖ`). Witness: `alongX 1 = 1`.

## Layer 1: A matrix lemma

### 1.1 `|det W| ≤ det S` (`abs_det_le_det_of_posSemidef`)

For `S W : Matrix n n ℝ` with `S + i W` positive semidefinite (`Matrix.PosSemidef`, entries mapped to `ℂ`), prove `|W.det| ≤ S.det`.
*Proof sketch:* `S` is positive semidefinite and `W` is antisymmetric. If `S v = 0` for a real `v ≠ 0`, then `(S + i W) v = 0` by positivity, so `W v = 0` and `W.det = 0`. Otherwise `S` is positive definite; `K = S^(-1/2) W S^(-1/2)` is real antisymmetric with `1 + i K` positive semidefinite, so its eigenvalues `i μ` satisfy `|μ| ≤ 1`, and `W.det = S.det * K.det` with `|K.det| ≤ 1`. This is the route of the Ostrowski–Taussky inequality (`re_det_le_norm_det_of_posSemidef`) in EigenvalueAndSingularValueInequalities §4.2, which bounds `det` of the Hermitian part from above by `|det|` of the matrix, the opposite comparison.
*Needs:* Mathlib `Matrix.PosSemidef`, `Matrix.PosDef`, `Matrix.IsHermitian`, `Matrix.det`.

## Layer 2: Covariance and bracket matrices of a state

### 2.1 The Gram matrix (`posSemidef_covarianceMatrix_add_bracketMatrix`)

For a state `ω`, prove that `covarianceMatrix ω a + i • bracketMatrix ω a` is positive semidefinite for every `a : ι → A` with `ι` finite.
*Proof sketch:* it is the matrix of `ω (star x * y)`, the Gram matrix of the fluctuations for the positive semidefinite sesquilinear form `(x, y) ↦ ω (star x * y)`; positivity is `0 ≤ ω (star x * x)` with `x = ∑ c_i • fluctuation ω (a i)`.
*Needs:* the definition of state; Mathlib `Matrix.PosSemidef`, `PositiveLinearMap`, `star_mul_self_nonneg`.

### 2.2 Robertson's relation (`abs_det_bracketMatrix_le_det_covarianceMatrix`)

For self-adjoint `a i`, prove `|(bracketMatrix ω a).det| ≤ (covarianceMatrix ω a).det`.
*Needs:* 1.1 and 2.1.

### 2.3 Two elements (`covariance_sq_add_bracket_sq_le`)

For self-adjoint `a`, `b`, prove `Σ_ab² + Ω_ab² ≤ Σ_aa Σ_bb` for the family `![a, b]`.
*Proof sketch:* Cauchy–Schwarz for the semi-inner product `(x, y) ↦ ω (star x * y)`; or the case `ι = Fin 2` of 2.1.
*Needs:* 2.1; Mathlib `Matrix.PosSemidef.det_nonneg`.

## Layer 3: Invariance under a symmetry and Schur's lemma

### 3.1 Invariance of the covariance form

For `α : Γ → A ≃⋆ₐ[ℂ] A` with `ω (α g x) = ω x`, prove `ω (star (fluctuation ω (α g a)) * fluctuation ω (α g b)) = ω (star (fluctuation ω a) * fluctuation ω b)`.
*Needs:* the definitions of Layer 2.

### 3.2 Different characters (`covariance_eq_zero_of_character`)

If `α g a = χ g • a`, `α g b = χ' g • b` with `‖χ g‖ = 1` and `χ ≠ χ'`, prove `ω (star (fluctuation ω a) * fluctuation ω b) = 0`.
*Needs:* 3.1.

### 3.3 Schur's lemma for covariances (`covariance_eq_zero_of_irreducible`)

If families `a : ι → A` and `b : κ → A` transform under the irreducible representations `ρ`, `π` (unitary for `ρ`) of `Γ` via `α g (a i) = ∑ j, (ρ g)ⱼᵢ • a j`, `α g (b k) = ∑ l, (π g)ₗₖ • b l`, and `π`, `ρ` are not equivalent, prove that all `ω (star (fluctuation ω (a i)) * fluctuation ω (b k))` vanish.
*Proof sketch:* the matrix `M` of these entries satisfies `ρ(g)ᴴ M π(g) = M`, hence `M` intertwines `π` and `ρ`; Schur's lemma (`Representation.IsIrreducible` in Mathlib) gives `M = 0`.
*Needs:* 3.1; Mathlib `Representation.IsIrreducible`, `Representation.Equiv`.

## Layer 4: Matrices of size `d`

### 4.1 States on `M_d(ℂ)` (`nonneg_and_map_one_iff_exists_density`)

Prove that a linear functional `ω : MatAlg d →ₗ[ℂ] ℂ` is nonnegative on positive semidefinite matrices with `ω 1 = 1` if and only if `ω x = (D * x).trace` for a positive semidefinite `D` of trace `1`.
*Proof sketch:* Tau Ceti's trace duality `LinearMap.existsUnique_trace_mul_eq` (`TauCeti/LinearAlgebra/Matrix/Trace/Duality.lean`) gives the unique `D` with `ω x = (D * x).trace`. Positivity of `D` is positivity of `ω` on the rank-one matrices `vecMulVec v (star v)`, and `D.trace = ω 1`. Conversely `(D * x).trace` is nonnegative for positive semidefinite `D` and `x`.
*Needs:* `LinearMap.existsUnique_trace_mul_eq`; Mathlib `Matrix.trace`, `Matrix.PosSemidef`, `Matrix.vecMulVec`.

### 4.2 Layer 2 on `M_d(ℂ)`

Restate 2.1–2.3 for `A = MatAlg d` with Hermitian `a i`, with `ω` given by a density matrix `D`.
*Needs:* 2.1–2.3, 4.1.

## Layer 5: The cube `d × d × d`

### 5.1 Different factors commute (`alongX_comm_alongY`, `alongX_comm_alongZ`, `alongY_comm_alongZ`)

Prove `Commute (alongX x) (alongY y)`, `Commute (alongX x) (alongZ y)`, and `Commute (alongY x) (alongZ y)` for `x y : MatAlg d`. Prove also that each of `alongX`, `alongY`, `alongZ` is an injective `*`-algebra homomorphism `MatAlg d → Matrix (Cube d) (Cube d) ℂ`.
*Source:* `Matrix.mul_kronecker_mul` in `Mathlib`.
*Needs:* Mathlib `Matrix.mul_kronecker_mul`, `Matrix.one_kronecker_one`.

### 5.2 The six elements (`det_bracketMatrix_sixElements`)

For Hermitian `p q : MatAlg d` and any state `ω` on `Matrix (Cube d) (Cube d) ℂ`, take the six elements `sixElements p q = (alongX p, alongX q, alongY p, alongY q, alongZ p, alongZ q)`. Prove that `bracketMatrix ω (sixElements p q)` is block diagonal with three `2 × 2` blocks, and `|det| = ∏ i, (bracketMatrix ω (sixElements p q) (i, 0) (i, 1)) ^ 2`. Conclude Robertson's relation for the six elements from 2.2.
*Needs:* 2.2, 5.1.

### 5.3 Schur's lemma on three factors (`covariance_eq_zero_alongX_alongY`)

Let `G₁ × G₂ × G₃` act on `Matrix (Cube d) (Cube d) ℂ` by conjugation with `alongX (U₁ g₁) * alongY (U₂ g₂) * alongZ (U₃ g₃)` for unitary representations `U₁`, `U₂`, `U₃` into `Matrix.unitaryGroup (Fin d) ℂ`, fixing `ω`. A family along the first factor transforming under an irreducible unitary representation of `G₁`, and a family along the second factor under an irreducible unitary representation of `G₂`, not both trivial, have covariance form zero. Prove the same for the pairs `(X, Z)` and `(Y, Z)`.
*Proof sketch:* extend `ρ` to `G₁ × G₂ × G₃` through the first projection and `π` through the second; the two extensions are irreducible and inequivalent unless both are trivial one-dimensional; apply 3.3.
*Needs:* 3.3, 5.1; Mathlib `Representation.IsIrreducible`.

## Scope and ownership

- This roadmap owns `fluctuation`, `covarianceMatrix`, `bracketMatrix`, `MatAlg`, `Cube`, `alongX`, `alongY`, `alongZ`, `sixElements`, and `cubeConj`.
- The state space of a C*-algebra, its topology and the GNS construction are VonNeumannAlgebras Layer 0.
- Vector states of unbounded operators on a Hilbert space, with the Robertson–Schrödinger inequality for formally self-adjoint `LinearPMap`s, are QuantumFoundations §4.2.

## References

- H. P. Robertson, *The uncertainty principle*, Phys. Rev. 34 (1929) 163.
- E. Wigner, *Group Theory and its Application to the Quantum Mechanics of Atomic Spectra*, Chapter 21 (Schur's lemma for matrices intertwining irreducible representations).
- `Mathlib` modules `Mathlib/LinearAlgebra/Matrix/PosDef.lean`, `Mathlib/LinearAlgebra/Matrix/Kronecker.lean`, `Mathlib/RepresentationTheory/Irreducible.lean`, `Mathlib/Algebra/Order/Module/PositiveLinearMap.lean`, `Mathlib/Analysis/Matrix/Order.lean`.
