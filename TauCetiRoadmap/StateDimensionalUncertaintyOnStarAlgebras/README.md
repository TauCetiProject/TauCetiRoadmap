# Roadmap: State dimensional uncertainty on star algebras

**Summary.** This roadmap builds, over `Mathlib`, the covariance matrix `Σ` and the bracket matrix `Ω` of a state `ω` on a unital star-ordered algebra `A` over `ℂ` (for instance a unital C*-algebra, or `M_d(ℂ)` with the Loewner order), and proves `|det Ω| ≤ det Σ` for every finite family of self-adjoint elements. It then adds the invariance of `Σ + iΩ` under a group of `*`-automorphisms fixing `ω`, and Schur's lemma for covariances. It specializes to `A = M_d(ℂ)` and to the cube `M_d(ℂ) ⊗ M_d(ℂ) ⊗ M_d(ℂ)` with its three factors, where `Ω` is block diagonal and Schur's lemma applies once per factor. Finally it takes the geometric input to be the adjacency matrix of the path on `d` points with its whole spectrum: on `M_d(ℂ)` the pair `(P_d, T_d)` (the diagonal matrix of `d` equally spaced points of `[-1, 1]` and the normalized adjacency matrix) gives an explicit ratio `R(d)² = (d - 1)² Σ_PP Σ_TT` in the state of the lowest sine mode, with `R(d) = 1` exactly for `d = 2, 3` (Niven) and `R(d)² → π²/3 - 2`. On the cube, with the pair on each of the three factors, `det Σ = R(d)⁶ |det Ω|`. It closes with states that need no order on the algebra and with positive unital maps of matrices, which do not decrease `Σ + iΩ`.

It sits on QuantumFoundations §4.2, already on Tau Ceti's `main` (Layer 0). Layers 1–3 carry that inequality to states on algebras; Layers 4–7 apply it to `M_d(ℂ)`, to the cube with Schur's lemma once per factor, and to the path; Layer 8 closes with the algebras again, for states without an order and positive unital maps. Most of the material is already formalized in PhyslibAlpha; each section cites its source as *Source:*, and this roadmap asks for it again over `Mathlib` with Mathlib's names, as CONTRIBUTING.md suggests for formalized work. The cube on three factors (5.2, 5.3, Layer 7) and the bridge of 8.1 have no merged source.

## Conventions

- **Algebras.** `A` is a unital ring with `[PartialOrder A] [StarRing A] [StarOrderedRing A] [Algebra ℂ A] [StarModule ℂ A]`. `ℂ` carries the order of the scoped `ComplexOrder`, and matrix algebras the Loewner order of the scoped `MatrixOrder` (`Matrix.instStarOrderedRing`).
- **State.** A state on `A` is a positive linear functional `ω : A →ₚ[ℂ] ℂ` (Mathlib's `PositiveLinearMap`) with `ω 1 = 1`. Since `0 ≤ star x * x` (`star_mul_self_nonneg`), `0 ≤ ω (star x * x)` for all `x`. On a unital C*-algebra these are exactly the states of VonNeumannAlgebras Layer 0, which proves the equivalence of `ω 1 = 1` with operator norm one. Witness: on `A = ℂ`, the identity.
- **Fluctuation.** `fluctuation ω x = x - ω x • 1`. Witness: `fluctuation ω 1 = 0`.
- **Covariance and bracket matrices.** For `a : ι → A`, `covarianceMatrix ω a i j = (ω (star (fluctuation ω (a i)) * fluctuation ω (a j))).re` and `bracketMatrix ω a i j = (ω (star (fluctuation ω (a i)) * fluctuation ω (a j))).im`, both `Matrix ι ι ℝ`. Witness: for `A = ℂ` and `a = fun _ => 1` both are `0`.
- **Cube.** `Cube d = Fin d × Fin d × Fin d`, `MatAlg d = Matrix (Fin d) (Fin d) ℂ`, and `alongX x = x ⊗ₖ (1 ⊗ₖ 1)`, `alongY x = 1 ⊗ₖ (x ⊗ₖ 1)`, `alongZ x = 1 ⊗ₖ (1 ⊗ₖ x)`, using `Matrix.kroneckerMap` (`⊗ₖ`). Witness: `alongX 1 = 1`.
- **The path.** `θ = π / (d + 1)`. `pathAdjNormalized d = (2 cos θ)⁻¹ • A_d` with `A_d = (SimpleGraph.pathGraph d).adjMatrix`, `pathRamp d = diag(p_j)` with `p_j = (2j - (d + 1))/(d - 1)`, `pathSineVector d j = (-i)^(j-1) √(2/(d + 1)) sin(jθ)` for `j = 1, …, d`, and `pathRatioSq d = 2(d - 1)/((d + 1) cos²θ) · (((d + 1)² + 2)/6 · sin²θ - 1)`. Witness: `pathRamp 3 = diag(-1, 0, 1)`, `pathRatioSq 2 = pathRatioSq 3 = 1`.

## Layer 0: What this roadmap consumes

QuantumFoundations §4.2 is partly on Tau Ceti's `main` ([`TauCeti/Analysis/InnerProductSpace/LinearPMap/Uncertainty.lean`](https://github.com/TauCetiProject/TauCeti/blob/main/TauCeti/Analysis/InnerProductSpace/LinearPMap/Uncertainty.lean), [TauCeti #54659](https://github.com/TauCetiProject/TauCeti/pull/54659), [TauCeti #59370](https://github.com/TauCetiProject/TauCeti/pull/59370)), in vector form for formally self-adjoint `LinearPMap`s:

- `LinearPMap.IsFormalAdjoint.commutator_uncertainty`: `½|⟪ψ, [A,B]ψ⟫| ≤ ‖(A − a)ψ‖·‖(B − b)ψ‖` (Teschl, Theorem 8.2).
- `LinearPMap.IsFormalAdjoint.not_eigenvector_left_and_right_of_canonical_commutator`: eigenvector exclusion for canonical pairs.
- `LinearPMap.IsFormalAdjoint.robertson_schrodinger_le`, `LinearPMap.IsFormalAdjoint.robertson_schrodinger_expectation_le`: the Robertson–Schrödinger inequality.

Layers 1–3 are the same inequality for a state on an algebra, where the Hilbert space is not given; on `M_d(ℂ)` with a vector state (6.4) they reduce to the vector form above.
*Needs:* QuantumFoundations §4.2.

## Layer 1: A matrix lemma

### 1.1 `|det W| ≤ det S` (`abs_det_le_det_of_posSemidef`)

For `S W : Matrix n n ℝ` with `S + i W` positive semidefinite (`Matrix.PosSemidef`, entries mapped to `ℂ`), prove `|W.det| ≤ S.det`.
*Proof sketch:* `S` is positive semidefinite and `W` is antisymmetric. If `S v = 0` for a real `v ≠ 0`, then `(S + i W) v = 0` by positivity, so `W v = 0` and `W.det = 0`. Otherwise `S` is positive definite; `K = S^(-1/2) W S^(-1/2)` is real antisymmetric with `1 + i K` positive semidefinite, so its eigenvalues `i μ` satisfy `|μ| ≤ 1`, and `W.det = S.det * K.det` with `|K.det| ≤ 1`. This is the route of the Ostrowski–Taussky inequality (`Matrix.PosSemidef.norm_det_le_norm_det_of_two_smul_eq`, on Tau Ceti's `main`) in EigenvalueAndSingularValueInequalities §4.2, which bounds `det` of the Hermitian part from above by `|det|` of the matrix, the opposite comparison.
*Needs:* Mathlib `Matrix.PosSemidef`, `Matrix.PosDef`, `Matrix.IsHermitian`, `Matrix.det`.

## Layer 2: Covariance and bracket matrices of a state

### 2.1 The Gram matrix (`posSemidef_covarianceMatrix_add_bracketMatrix`)

For a state `ω`, prove that `covarianceMatrix ω a + i • bracketMatrix ω a` is positive semidefinite for every `a : ι → A` with `ι` finite.
*Proof sketch:* it is the matrix of `ω (star x * y)`, the Gram matrix of the fluctuations for the positive semidefinite sesquilinear form `(x, y) ↦ ω (star x * y)`; positivity is `0 ≤ ω (star x * x)` with `x = ∑ c_i • fluctuation ω (a i)`.
*Needs:* the definition of state; Mathlib `Matrix.PosSemidef`, `PositiveLinearMap`, `star_mul_self_nonneg`.
*Source:* `AlgState.gram_fluctuation` in PhyslibAlpha `ProbabilisticTheory/StarAlgebra/StateUncertainty.lean` ([physlib #1803](https://github.com/leanprover-community/physlib/pull/1803)).

### 2.2 Robertson's relation (`abs_det_bracketMatrix_le_det_covarianceMatrix`)

For self-adjoint `a i`, prove `|(bracketMatrix ω a).det| ≤ (covarianceMatrix ω a).det`.
*Needs:* 1.1 and 2.1.
*Source:* `AlgState.robertson_det` ([physlib #1803](https://github.com/leanprover-community/physlib/pull/1803)); for C*-algebras `UnitalPositiveLinearMap.robertson_det` in PhyslibAlpha `ProbabilisticTheory/CStarAlgebra/Uncertainty.lean` ([physlib #1730](https://github.com/leanprover-community/physlib/pull/1730)).

### 2.3 Two elements (`covariance_sq_add_bracket_sq_le`)

For self-adjoint `a`, `b`, prove `Σ_ab² + Ω_ab² ≤ Σ_aa Σ_bb` for the family `![a, b]`.
*Proof sketch:* Cauchy–Schwarz for the semi-inner product `(x, y) ↦ ω (star x * y)`; or the case `ι = Fin 2` of 2.1.
*Needs:* 2.1; Mathlib `Matrix.PosSemidef.det_nonneg`.
*Source:* `AlgState.robertson_schrodinger` ([physlib #1803](https://github.com/leanprover-community/physlib/pull/1803)).

## Layer 3: Invariance under a symmetry and Schur's lemma

### 3.1 Invariance of the covariance form

For `α : Γ → A ≃⋆ₐ[ℂ] A` with `ω (α g x) = ω x`, prove `ω (star (fluctuation ω (α g a)) * fluctuation ω (α g b)) = ω (star (fluctuation ω a) * fluctuation ω b)`.
*Needs:* the definitions of Layer 2.
*Source:* `AlgState.covarianceForm_map` in PhyslibAlpha `ProbabilisticTheory/StarAlgebra/CovarianceForm.lean` ([physlib #1822](https://github.com/leanprover-community/physlib/pull/1822)).

### 3.2 Different characters (`covariance_eq_zero_of_character`)

If `α g a = χ g • a`, `α g b = χ' g • b` with `‖χ g‖ = 1` and `χ ≠ χ'`, prove `ω (star (fluctuation ω a) * fluctuation ω b) = 0`.
*Needs:* 3.1.
*Source:* `AlgState.covarianceForm_eq_zero_of_character` ([physlib #1822](https://github.com/leanprover-community/physlib/pull/1822)).

### 3.3 Schur's lemma for covariances (`covariance_eq_zero_of_irreducible`)

If families `a : ι → A` and `b : κ → A` transform under the irreducible representations `ρ`, `π` (unitary for `ρ`) of `Γ` via `α g (a i) = ∑ j, (ρ g)ⱼᵢ • a j`, `α g (b k) = ∑ l, (π g)ₗₖ • b l`, and `π`, `ρ` are not equivalent, prove that all `ω (star (fluctuation ω (a i)) * fluctuation ω (b k))` vanish.
*Proof sketch:* the matrix `M` of these entries satisfies `ρ(g)ᴴ M π(g) = M`, hence `M` intertwines `π` and `ρ`; Schur's lemma (`Representation.IsIrreducible` in Mathlib) gives `M = 0`.
*Needs:* 3.1; Mathlib `Representation.IsIrreducible`, `Representation.Equiv`.
*Source:* `AlgState.covarianceMatrixForm_eq_zero_of_irreducible` ([physlib #1822](https://github.com/leanprover-community/physlib/pull/1822)).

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
*Source:* `Matrix.mul_kronecker_mul` in `Mathlib`; on Tau Ceti's `main`, the Kronecker sum of a box product ([TauCeti #57802](https://github.com/TauCetiProject/TauCeti/pull/57802)) and the sine modes of the open cube, `openCubeAdj_mulVec_cubeSinVec` ([TauCeti #59938](https://github.com/TauCetiProject/TauCeti/pull/59938)).
*Needs:* Mathlib `Matrix.mul_kronecker_mul`, `Matrix.one_kronecker_one`.

### 5.2 The six elements (`det_bracketMatrix_sixElements`)

For Hermitian `p q : MatAlg d` and any state `ω` on `Matrix (Cube d) (Cube d) ℂ`, take the six elements `sixElements p q = (alongX p, alongX q, alongY p, alongY q, alongZ p, alongZ q)`. Prove that `bracketMatrix ω (sixElements p q)` is block diagonal with three `2 × 2` blocks, and `|det| = ∏ i, (bracketMatrix ω (sixElements p q) (i, 0) (i, 1)) ^ 2`. Conclude Robertson's relation for the six elements from 2.2.
*Needs:* 2.2, 5.1.

### 5.3 Schur's lemma on three factors (`covariance_eq_zero_alongX_alongY`)

Let `G₁ × G₂ × G₃` act on `Matrix (Cube d) (Cube d) ℂ` by conjugation with `alongX (U₁ g₁) * alongY (U₂ g₂) * alongZ (U₃ g₃)` for unitary representations `U₁`, `U₂`, `U₃` into `Matrix.unitaryGroup (Fin d) ℂ`, fixing `ω`. A family along the first factor transforming under an irreducible unitary representation of `G₁`, and a family along the second factor under an irreducible unitary representation of `G₂`, not both trivial, have covariance form zero. Prove the same for the pairs `(X, Z)` and `(Y, Z)`.
*Proof sketch:* extend `ρ` to `G₁ × G₂ × G₃` through the first projection and `π` through the second; the two extensions are irreducible and inequivalent unless both are trivial one-dimensional; apply 3.3.
*Needs:* 3.3, 5.1; Mathlib `Representation.IsIrreducible`.
*New:* no merged source; Schur's lemma once per factor is the part of this roadmap not formalized elsewhere.

## Layer 6: The path on `d` points

The spectrum of `A_d` is on Tau Ceti's `main`: `SimpleGraph.adjSpectrum_pathGraph` (`TauCeti/Combinatorics/SimpleGraph/PathGraph/AdjSpectrum.lean`) gives the `d` simple eigenvalues `2 cos(kθ)`, `k = 1, …, d`, with eigenvectors `pathSinVec`, and `largestEigenvalue_pathGraph` gives `2 cos θ`. This layer uses that spectrum, on `M_d(ℂ)` with the states of Layer 4.

### 6.1 Riemann sums over the spectrum (`tendsto_sum_cos_pathSpectrum`)

For continuous `g`, prove `(1/d) ∑_{k=1}^d g(2 cos(kθ)) → (1/π) ∫₀^π g(2 cos x) dx`.
*Proof sketch:* the points `kπ/(d + 1)` are a uniform partition of `[0, π]`; Riemann sums of the continuous function `x ↦ g(2 cos x)`.
*Needs:* `adjSpectrum_pathGraph`; Mathlib `intervalIntegral`.

### 6.2 The commutator (`pathAdjNormalized_commutator_apply`)

For `d ≥ 2`, prove `[T_d, P_d]_{jk} = (T_d)_{jk}(p_k - p_j)`: the commutator is tridiagonal, antisymmetric and Toeplitz, with entries `±2/((d - 1) · 2 cos θ)`.
*Proof sketch:* `P_d` is diagonal and `p_{j+1} - p_j = 2/(d - 1)`.
*Needs:* Mathlib `Matrix.diagonal`, `SimpleGraph.pathGraph`.

### 6.3 The lowest sine mode (`pathSineVector_eigenvector`)

For `d ≥ 2`, prove that `ψ_d` is a unit vector and `i[T_d, P_d] ψ_d = (2/(d - 1)) ψ_d`.
*Proof sketch:* conjugating `i[T_d, P_d]` by `diag((-i)^(j-1))` gives `(2/((d - 1) 2 cos θ)) A_d`, whose eigenvector for `2 cos θ` is the sine vector `pathSinVec d 1`.
*Needs:* 6.2, `adjMatrix_pathGraph_mulVec_pathSinVec`.

### 6.4 Covariances in the vector state (`covarianceMatrix_pathSineVector`)

Let `ω x = ⟨ψ_d, x ψ_d⟩`, a state by 4.1 with `D = ψ_d ψ_d*`. For the family `![P_d, T_d]` prove `Σ_PT = 0`, `Ω_PT = 1/(d - 1)`, `Σ_TT = (d - 1) tan²θ/(d + 1)`, and `(d - 1)² Σ_PP Σ_TT = pathRatioSq d`. By 2.3 this is `≥ 1`.
*Proof sketch:* `ω(P_d) = ω(T_d) = 0` since `|ψ_d(j)|² = |ψ_d(d + 1 - j)|²` and `p_{d+1-j} = -p_j`; `Ω_PT` from 6.3; `Σ_TT` from the spectral decomposition of 6.1 in the basis `pathSinVec`; `Σ_PP = ∑ p_j² (2/(d + 1)) sin²(jθ)` by the closed sums of `j² sin²(jθ)`.
*Needs:* 2.3, 4.1, 6.3.
*Source:* the closed form is `coherenceConstantSq_def` on Tau Ceti's `main` ([TauCeti #55909](https://github.com/TauCetiProject/TauCeti/pull/55909)), with `coherenceConstantSq_four_eq` and `coherenceConstantSq_five` as checks.

### 6.5 Saturation (`pathRatioSq_eq_one_iff`, `one_lt_pathRatioSq`)

For `d ≥ 2`, prove `pathRatioSq d = 1 ↔ d = 2 ∨ d = 3`, and `1 < pathRatioSq d` for `d ≥ 4`.
*Proof sketch:* equality in 2.3 forces `p_j tan(jθ)` to be constant in `j`; `j = 1, 2` give `cos(2θ) = (d - 3)/2`, rational, so by Niven's theorem `cos(2θ) ∈ {0, ±1/2, ±1}`, which leaves `d = 2, 3`.
*Needs:* 6.4; Mathlib `niven` (`Mathlib/NumberTheory/Niven.lean`).
*Source:* `coherenceConstantSq_two`, `coherenceConstantSq_three`, `one_lt_coherenceConstantSq` on Tau Ceti's `main` ([TauCeti #55909](https://github.com/TauCetiProject/TauCeti/pull/55909)).

### 6.6 Monotonicity and limit (`pathRatioSq_strictMonoOn`, `tendsto_pathRatioSq`)

Prove that `pathRatioSq` is strictly increasing on `{d | 3 ≤ d}` and tends to `π²/3 - 2`.
*Proof sketch:* `(d + 1)² sin²θ → π²` and `cos θ → 1` in the closed form.
*Needs:* the closed form `pathRatioSq`; Mathlib `Filter.Tendsto` for `sin` and `cos` at `0`.
*Source:* the real-variable closed form `uncertaintyRatioSqForm`, with `uncertaintyRatioSqForm_strictMonoOn` ([physlib #1735](https://github.com/leanprover-community/physlib/pull/1735)) and `tendsto_uncertaintyRatioSqForm` ([physlib #1734](https://github.com/leanprover-community/physlib/pull/1734)).

### 6.7 The hyperbola off the spectrum (`det_two_cosh_smul_one_sub_adjMatrix_pathGraph`, `sinh_mul_eq_zero_iff`, `cosh_mul_periodic_iff`)

For `φ : ℂ` with `sinh φ ≠ 0`, prove `det(2 cosh φ • 1 - A_d) = sinh((d + 1)φ)/sinh φ`, the Chebyshev polynomial `U_d(cosh φ)`. Prove that the zeros of `sinh((d + 1)φ)` are `φ = k (π/(d + 1)) i`, `k : ℤ`, and that the positive imaginary periods of `τ ↦ cosh((d + 1)τ)` are exactly the multiples of `(2π/(d + 1)) i`. So the spectrum `2 cos(kθ) = 2 cosh(kθ i)`, `k = 1, …, d`, of `A_d` is the image under `2 cosh` of the zeros in one period strip, spaced by the imaginary antiperiod `θ i` of `τ ↦ sinh((d + 1)τ)`, and off the spectrum (`|λ| > 2`, `φ` real) the determinant is a ratio of hyperbolic sines.
*Proof sketch:* expansion along the last row gives `D_{d+1} = 2 cosh φ D_d - D_{d-1}`, `D_0 = 1`, `D_1 = 2 cosh φ`, solved by `sinh((d + 1)φ)/sinh φ` from `sinh((n + 2)φ) + sinh(nφ) = 2 cosh φ sinh((n + 1)φ)`. The zeros and periods come from `Complex.sin_eq_zero_iff` through `sinh(iz) = i sin z`, `cosh(iz) = cos z`; minimality of the period is `cos(aβ) = 1 ⇒ aβ ∈ 2πℤ`.
*Needs:* `adjSpectrum_pathGraph`; Mathlib `Complex.sinh_antiperiodic`, `Complex.cosh_antiperiodic`, `Complex.cosh_mul_I`, `Complex.sinh_mul_I`, `Complex.sin_eq_zero_iff`, `Real.cos_eq_one_iff`, `Matrix.det_succ_row`.

**Checks.** `d = 3`, `φ = 0.3`: both sides `4.956849…`; `d = 4`, `φ = 1.1`: both sides `91.598962…`; `d = 4`: `2 cosh(iπ/5) = (1 + √5)/2`.

**Checks.** `pathRatioSq 4 = 1.017029…`, `pathRatioSq 5 = 1.037037…`, `pathRatioSq 6 = 1.056223…`, `pathRatioSq 10 = 1.114727…`, below `π²/3 - 2 = 1.289868…`.

## Layer 7: The path on each factor of the cube

`cubeSineVector d (x, y, z) = ψ_d(x) ψ_d(y) ψ_d(z)`, the product of three sine vectors as in `cubeSinVec` ([TauCeti #59938](https://github.com/TauCetiProject/TauCeti/pull/59938)).

### 7.1 Product states (`covariance_eq_zero_alongX_alongY_of_product`)

In the vector state of `φ₁ ⊗ φ₂ ⊗ φ₃` with unit `φ_i`, prove `ω(star(fluctuation ω (alongX a)) * fluctuation ω (alongY b)) = 0`, and likewise for `(X, Z)` and `(Y, Z)`.
*Proof sketch:* the expectation factorizes, and each fluctuation has expectation `0`.
*Needs:* 5.1.

### 7.2 Robertson's relation on the cube (`det_covarianceMatrix_sixElements_path`)

For `d ≥ 2` and `ω` the vector state of `cubeSineVector d`, prove `det Σ = (pathRatioSq d)³ |det Ω|` for `sixElements (pathRamp d) (pathAdjNormalized d)`.
*Proof sketch:* by 7.1 and 5.2, `Σ` and `Ω` are block diagonal with the three blocks of 6.4; each block has `det Σ_i = Σ_PP Σ_TT` and `|det Ω_i| = (d - 1)⁻²`.
*Needs:* 5.2, 6.4, 7.1.

### 7.3 Saturation on the cube (`det_covarianceMatrix_sixElements_path_eq_iff`)

Prove that `det Σ = |det Ω|` in 7.2 exactly for `d = 2` and `d = 3`.
*Needs:* 6.5, 7.2.

**Checks.** `det Σ / |det Ω| = 1.051962…` for `d = 4`, `1.115277…` for `d = 5`, `1.385178…` for `d = 10`.

## Layer 8: States without an order, and positive unital maps

### 8.1 Positivity on `star x * x` (`monotone_of_nonneg_star_mul_self`)

For `A` as in the conventions and `ω : A →ₗ[ℂ] ℂ`, prove that `0 ≤ ω (star x * x)` for all `x` implies `0 ≤ ω x` whenever `0 ≤ x`, so `ω` is a `PositiveLinearMap` (`PositiveLinearMap.mk₀`). Layers 2 and 3 then apply to a functional given only by positivity on `star x * x`, the form used on algebras that are not complete, such as a quasi-local algebra.
*Proof sketch:* in a `StarOrderedRing` the nonnegative elements are the additive closure of the `star x * x` (`StarOrderedRing.nonneg_iff`); `ω` is additive. The converse is `star_mul_self_nonneg`.
*Needs:* the conventions; Mathlib `StarOrderedRing.nonneg_iff`, `PositiveLinearMap.mk₀`.
*Source:* `AlgState.toState`, `AlgState.ofState` in `PhyslibAlpha/ProbabilisticTheory/StarAlgebra/StateOrder.lean`, and `UnitalPositiveLinearMap.robertson_det_of_algState` in `PhyslibAlpha/ProbabilisticTheory/CStarAlgebra/StateOrderUncertainty.lean`, branch [`feat-algstate-bridge`](https://github.com/naype888-cloud/physlib/tree/feat-algstate-bridge) of `naype888-cloud/physlib` (not on Physlib's `master`).

### 8.2 Kadison's inequality (`conjTranspose_mul_le_of_posSemidef_unital`)

For a positive linear map `Φ : Matrix n n ℂ →ₚ[ℂ] Matrix m m ℂ` with `Φ 1 = 1` and Hermitian `x`, prove `(Φ x)ᴴ * Φ x ≤ Φ (xᴴ * x)` in the Loewner order.
*Proof sketch:* diagonalize `x = ∑ λ_k P_k` with orthogonal projections; the block matrix with entries `Φ(P_k)` is positive, and a Schur complement gives the inequality.
*Needs:* Mathlib `Matrix.IsHermitian.spectral_theorem`, `Matrix.PosSemidef`, `Matrix.fromBlocks`.
*Source:* `Matrix.kadison` in PhyslibAlpha `ProbabilisticTheory/StarAlgebra/CovarianceFormUnitalMap.lean` ([physlib #1844](https://github.com/leanprover-community/physlib/pull/1844)).

### 8.3 Positive unital maps do not decrease `Σ + iΩ` (`covarianceMatrix_comp_le`)

With `Φ` as in 8.2, a state `ω` on `Matrix m m ℂ`, and Hermitian `a : ι → Matrix n n ℂ`, prove that `Σ + iΩ` of `Φ ∘ a` in `ω` is at most `Σ + iΩ` of `a` in `ω ∘ Φ`, in the Loewner order of `Matrix ι ι ℂ`. Uncertainty does not decrease under positive unital maps.
*Proof sketch:* for `c : ι → ℝ`, the quadratic form at `c` is the variance of `∑ c_i a_i`; apply 8.2 to it.
*Needs:* 2.1, 8.2.
*Source:* `AlgState.covarianceMatrixForm_map_le_of_positive` ([physlib #1844](https://github.com/leanprover-community/physlib/pull/1844)); `Matrix.transposeMap_gap` there shows the inequality can be strict.

## Scope and ownership

- This roadmap owns `fluctuation`, `covarianceMatrix`, `bracketMatrix`, `MatAlg`, `Cube`, `alongX`, `alongY`, `alongZ`, `sixElements`, `cubeConj`, `pathAdjNormalized`, `pathRamp`, `pathSineVector`, `pathRatioSq`, and `cubeSineVector`.
- The spectrum of the path is GraphSpectra §2.6 (on `main`).
- The state space of a C*-algebra, its topology and the GNS construction are VonNeumannAlgebras Layer 0.
- Vector states of unbounded operators on a Hilbert space, with the Robertson–Schrödinger inequality for formally self-adjoint `LinearPMap`s, are QuantumFoundations §4.2; this roadmap consumes them (Layer 0) and does not restate them.

## References

- Tau Ceti's `main`, the sources cited per section: [TauCeti #54659](https://github.com/TauCetiProject/TauCeti/pull/54659), [#55909](https://github.com/TauCetiProject/TauCeti/pull/55909), [#57802](https://github.com/TauCetiProject/TauCeti/pull/57802), [#59370](https://github.com/TauCetiProject/TauCeti/pull/59370), [#59938](https://github.com/TauCetiProject/TauCeti/pull/59938).
- QuantumFoundations §4.2 and EigenvalueAndSingularValueInequalities §4.2 (this repository).
- PhyslibAlpha (`leanprover-community/physlib`), the sources cited per section: [physlib #1730](https://github.com/leanprover-community/physlib/pull/1730), [#1734](https://github.com/leanprover-community/physlib/pull/1734), [#1735](https://github.com/leanprover-community/physlib/pull/1735), [#1803](https://github.com/leanprover-community/physlib/pull/1803), [#1822](https://github.com/leanprover-community/physlib/pull/1822), [#1844](https://github.com/leanprover-community/physlib/pull/1844).
- H. P. Robertson, *The uncertainty principle*, Phys. Rev. 34 (1929) 163.
- E. Wigner, *Group Theory and its Application to the Quantum Mechanics of Atomic Spectra*, Chapter 21 (Schur's lemma for matrices intertwining irreducible representations).
- I. Niven, *Irrational Numbers*, Carus Mathematical Monographs 11 (1956); formalized as `niven` in `Mathlib/NumberTheory/Niven.lean`.
- `Mathlib` modules `Mathlib/NumberTheory/Niven.lean`, `Mathlib/LinearAlgebra/Matrix/PosDef.lean`, `Mathlib/LinearAlgebra/Matrix/Kronecker.lean`, `Mathlib/RepresentationTheory/Irreducible.lean`, `Mathlib/Algebra/Order/Module/PositiveLinearMap.lean`, `Mathlib/Analysis/Matrix/Order.lean`.
