# Roadmap: entire curves and general type, part II

**Summary.** This roadmap is the second of four parts whose goal is a theorem and its variant. Let V be a projective variety of dimension at least 1 over a field k with an embedding k → ℂ. If every holomorphic map from ℂ into the punctured complex cone of V has pairwise proportional values, the function field of V is of general type over k; the same holds when the punctured cone is hyperbolic modulo the zero set of a homogeneous form not vanishing on V. This part proves the analytic estimate at the centre of that argument.

Throughout, C ⊆ ℂ^N is a smooth cone of dimension n (the punctured affine cone over a smooth projective variety) with a curvature field K, δ is a real level, and φ is smooth on ℂ^N ∖ {0} and invariant under nonzero scalars. The objects are holomorphic discs X in the cone, of energy E(X) = ∫ |X′|²/|X|² over the unit disc, with frames along them; supersolutions at level δ, the φ for which every point y has a frame (y, V_1, …, V_n) with Σ_j ω_(δ,φ)(y; V_j) < n and Gram determinant greater than e^(−φ(y))·|y|^(2(n+1)), ω_(δ,φ) being a Hermitian form built from K, the Fubini–Study form FS and the Levi form of φ; two conditions on a point, a derivative bound and the envelope condition; and the functional J_ε(X) = FS(X(0); X′(0)) − I(X) − ε·E(X) on discs through a point, with I the Green integral of ω_(δ,φ).

The headline theorems:

- *Small energy controls the logarithmic derivative.* For every L ≥ 0 there is c(L) > 0 such that for every complex normed space 𝕍, every disc B(a, s) ⊆ ℂ and every holomorphic X : B(a, s) → 𝕍 ∖ {0} with energy E = ∫_(B(a,s)) ‖X′‖²/‖X‖² dA ≤ L, s²·‖X′(a)‖²/‖X(a)‖² ≤ c(L)·E.
- *Factorisation on the circle.* If H is a k × k matrix function, real-analytic at every point of the unit circle and positive definite there, then H = U*U on the circle for some U holomorphic near the closed unit disc with det U nowhere zero on it, unique up to a constant unitary factor on the left.
- *Extremal discs.* If a point x of the cone has a derivative bound D and satisfies the envelope condition at level δ, then for every η > 0 there are ε > 0 and a disc X through x at which J_ε attains its supremum over the discs through x, with ε·(1 + E(X)) ≤ η and I(X) ≤ D.
- *The supersolution bound.* Let δ ≥ 0, let φ be a supersolution at level δ, and let x be a point of the cone that satisfies the envelope condition at level δ and at which every holomorphic disc in the cone centred at x has Fubini–Study derivative at most D. Then φ(x) ≥ −D.

EntireCurvesAndGeneralType, the first part, supplies cones and frames, curvature fields, the forms ω_(δ,φ) with their Green integrals and Jensen identity, calculus on discs and uniform charts; BanachAlgebras the characters of the disc algebra and the similarity of nearby idempotents; Tau Ceti the disc algebra, complexification, separation of singularities and block Toeplitz operators. The family's planned third and fourth parts are to use the supersolutions, the two conditions at a point and the supersolution bound.

## How to read the build

Below, Layer 7 develops function theory on the closed disc and discs in a cone with frames along them; Layer 8 defines supersolutions and the conditions at a point, with the adapted metric and boundary frames of a supersolution; Layer 9 produces extremal discs; Layer 10 bounds the second variations of a deformed disc; Layer 11 proves the supersolution bound.

## Conventions

- **Numbering.** The four parts are numbered continuously: Layer k of this roadmap is §k of the family (k = 7, …, 11), after the Layers 1–6 of EntireCurvesAndGeneralType. Each statement carries, in bold, the label by which the other parts cite it: a clause letter of its layer ((a), (b), …) or the number of the step of the source development it states ((33), …, (53)); the step numbers are unique in the family, so (43)(i) names one statement. The section numbers k.n organise the layers by their mathematics.
- **Standing data.** (C, K) is a cone of dimension n in ℂ^N, N = n + 1 + c, with a curvature field K (EntireCurvesAndGeneralType §§4.1 and 4.4); pts is its set of points, T_y the tangent space at y ∈ pts (of dimension n + 1, containing y), and a frame through y is a basis (y, V_1, …, V_n) of T_y with first vector y. δ is a real number and φ a scale-invariant function (smooth on ℂ^N ∖ {0} with φ(cy) = φ(y) for c ≠ 0) unless more is said. E(X), Φ_(δ,φ), ω_(δ,φ) and the Green integral I(X) = I_(δ,φ)(X) are those of EntireCurvesAndGeneralType §4.5; for a holomorphic X on an open set U ⊆ ℂ with no zero, E(X; U) = ∫_U |X′|²/|X|² dA, so E(X) = E(X; 𝔻).
- **Vectors and norms.** As in EntireCurvesAndGeneralType (Conventions): points and vectors of ℂ^N live in `EuclideanSpace ℂ (Fin N)`, ⟪u, v⟫ = Σ_i conj(u_i)·v_i is conjugate-linear in the first argument, |v| is the Euclidean norm, u·v = Σ_i u_i·v_i the bilinear pairing and ‖v‖_∞ = max_i |v_i|. For a tuple of vectors or a matrix, ‖·‖_∞ is the largest modulus of a coordinate or an entry; it is the norm of every bound "‖f‖ ≤ T" below. M* is the conjugate transpose of a matrix M, and positive definite means Hermitian with positive spectrum (Mathlib `Matrix.PosDef`). For X ≠ 0 and V in ℂ^N, the component of V along X is p·X with p = ⟪X, V⟫/|X|²; witness: for X = (1, 0) and V = (i, 1), p = i, while the opposite order ⟪V, X⟫/|X|² gives −i.
- **Discs.** 𝔻 is the open unit disc (D in EntireCurvesAndGeneralType), 𝔻̄ its closure, 𝕋 the unit circle and B(a, s) the open disc of radius s about a ∈ ℂ. dA is Lebesgue measure on ℂ, m(f) = `Real.circleAverage f 0 1` the circle mean and m_s(f) = `Real.circleAverage f 0 s` the mean over |t| = s. G(z) = (2/π)·log(1/|z|), and Lev_z u = Lev(u; z; 1) = ∂∂̄u for a real function u of one complex variable. X_r(z) = X(rz). "Holomorphic near 𝔻̄" means holomorphic on an open set containing 𝔻̄. FS(y; V) = (|y|²|V|² − |⟪y, V⟫|²)/|y|⁴ carries no factor 1/π (EntireCurvesAndGeneralType, Conventions): it is π times the real part of Tau Ceti's homogeneous Fubini–Study form `TauCeti.fubiniStudyHermitian` at y, evaluated on (V, V), which has that factor.
- **Partial objects.** Logarithms of Gram determinants, ratios and integrals are asserted only under the hypotheses that make them defined; a formalisation may give junk values elsewhere and no statement depends on them.
- **Route status.** As in EntireCurvesAndGeneralType: T1, the route written is complete from Mathlib, Tau Ceti, the cited sections of other roadmaps and earlier statements; T2, the statement is exact and an outline of a route is given, and where the outline leaves a computation or a uniformity to be organised the detailed proof the roadmap points to is the source development's at the file named.
- **Formal statements.** `Suggested.lean` states the four headline theorems of the Summary, (33), (41), (38) and (53), and the two results (35)(i) and (40) on which (37), (41), (42) and (51) rest. A roadmap's Lean file cannot import another's, so it restates from EntireCurvesAndGeneralType §§4.1–4.5 the carriers that (38) and (53) need: cones `Cone` with their points `Cone.pts`, tangent vectors `Cone.IsTangent` and frames `Cone.IsFrame` (a frame at y there is a family of n + 1 independent tangent vectors at y ∈ pts), the Fubini–Study length `fsLength` (π times the real part of `TauCeti.fubiniStudyHermitian`), Gram determinants `gramDet`, the Levi form `lev`, the Hermitian form `hermForm` of a matrix, curvature fields `Cone.IsCurvatureField`, scale-invariant functions `IsScaleInvariant`, the forms `omega` (ω_(δ,φ)) and `potential` (Φ_(δ,φ)), the energy `energy` and the Green integral `greenIntegral`. The other statements of this roadmap are steps toward these six, and stay in this README.
- **Sources.** AAC26 is the readable edition of the Alpöge–Anonymous–Claude Lean development; files are cited relative to its folder projects/04-bombieri-lang-heights-hypersurfaces/src/, with AH = P/ArithmeticHyperbolicity, and "step k" is the k-th field of the structure in AH/AnalyticStepProofs/BirationalData.lean. Files and steps locate the material; apart from the notation pts and the restated structure `Cone` (with `Cone.pts` and its fields for the equations and the smoothness condition), whose names are the development's, none of the development's identifiers is used as a mathematical name.

## Layer 7: Holomorphic discs and their energy

This layer is §7 of the family. It develops the function theory on the closed disc that the later layers use: classes of maps with square-integrable derivative, the control of the logarithmic derivative by small energy, Bezout identities, idempotent and positive definite matrix functions; and then discs in a cone, the frames they carry, their dilations and their normalisation to unit length on the circle.

### 7.1 Function classes on the closed disc

**(a)** Let 𝕍 be a finite-dimensional complex normed space (in the uses below ℂ^m, M_m(ℂ) or (ℂ^N)^k). Define the Dirichlet class 𝒟(𝕍) as the set of maps f : ℂ → 𝕍 that are continuous on 𝔻̄, holomorphic on 𝔻, with ∫_𝔻 ‖f′‖² dA < ∞ (every norm on 𝕍 gives the same class). For real T define 𝒜_T(𝕍) as the set of maps f holomorphic near 𝔻̄ with ‖f(z)‖_∞ ≤ T for z ∈ 𝔻̄ and ∫_𝔻 ‖f′‖_∞² dA ≤ T; it is empty for T < 0. (AAC26, AH/HyperbolicCones/Cone.lean, the two classes of maps on the closed disc.)

- 𝒟 is closed under sums, products (of scalar, vector and matrix functions, whenever the product is defined) and constants: for f, g ∈ 𝒟(ℂ), ∫_𝔻 |(fg)′|² ≤ 2·(sup_𝔻̄ |g|²·∫_𝔻 |f′|² + sup_𝔻̄ |f|²·∫_𝔻 |g′|²).
- 𝒟 is inverse-closed: if f ∈ 𝒟(ℂ) has no zero on 𝔻̄ then 1/f ∈ 𝒟(ℂ), because |f| is bounded below on the compact 𝔻̄ and (1/f)′ = −f′/f²; if P ∈ 𝒟(M_m(ℂ)) has invertible values on 𝔻̄ then z ↦ P(z)⁻¹ lies in 𝒟(M_m(ℂ)), being the adjugate of P divided by det P.
- Dilations: for f ∈ 𝒟(𝕍) and 0 ≤ r ≤ 1, f_r ∈ 𝒟(𝕍) and ∫_𝔻 ‖f_r′‖² dA = ∫_(B(0,r)) ‖f′‖² dA ≤ ∫_𝔻 ‖f′‖² dA; for 0 ≤ r < 1, f_r is holomorphic near 𝔻̄, so f_r ∈ 𝒜_T with T = max(sup_𝔻̄ ‖f‖_∞, ∫_𝔻 ‖f′‖_∞² dA), independent of r; and r ↦ f_r is continuous from [0, 1] to the continuous maps on 𝔻̄ with the supremum norm, f being uniformly continuous on 𝔻̄.
- 𝒜_T(𝕍) ⊆ 𝒟(𝕍), and 𝒜_T(𝕍) ⊆ 𝒜_T′(𝕍) for T ≤ T′.
- Restriction to 𝔻̄ maps 𝒟(ℂ) onto a subalgebra of Tau Ceti's disc algebra `TauCeti.discAlgebra 0 1`, the continuous functions on 𝔻̄ holomorphic on 𝔻 (`TauCeti.mem_discAlgebra_iff`).

*Needs:* Tau Ceti `TauCeti.discAlgebra`, `TauCeti.mem_discAlgebra_iff`; Mathlib `MeasureTheory.IntegrableOn`, `Matrix.adjugate`, `Matrix.mul_adjugate`, `IsCompact.uniformContinuousOn_of_continuous`.

**Checks.**

- For k ≥ 1, z ↦ z^k has ∫_𝔻 |k·z^(k−1)|² dA = 2πk²·∫_0^1 r^(2k−1) dr = πk, so it lies in 𝒜_T exactly for T ≥ max(1, πk).
- The norm of the bounds matters: f(z) = (z, z) ∈ ℂ² has ∫_𝔻 ‖f′‖_∞² dA = π, while the Euclidean norm would give 2π; f ∈ 𝒜_π(ℂ²).
- 𝒟(ℂ) is smaller than the disc algebra: g(z) = Σ_(j≥1) z^(2^j)/j² converges uniformly on 𝔻̄, so g is continuous on 𝔻̄ and holomorphic on 𝔻, but ∫_𝔻 |g′|² dA = π·Σ_j 2^j/j⁴ = ∞ (for a power series Σ a_k z^k, ∫_𝔻 |f′|² dA = π·Σ k|a_k|²), so g ∉ 𝒟(ℂ).

### 7.2 Small energy controls the logarithmic derivative

**(33)** [step 33] Prove: for every L ≥ 0 there is c(L) > 0 such that for every complex normed space 𝕍, every a ∈ ℂ and s > 0, and every X : ℂ → 𝕍 holomorphic on B(a, s) with X(z) ≠ 0 for z ∈ B(a, s), with the energy finite and E(X; B(a, s)) = ∫_(B(a,s)) ‖X′‖²/‖X‖² dA ≤ L,

    s²·‖X′(a)‖²/‖X(a)‖² ≤ c(L)·E(X; B(a, s)).

One may take c(L) = 2π·4^(k+2)/(k·log 2) with k the least integer k ≥ 1 such that k·log 2 ≥ 32πL. (AAC26, AH/HyperbolicCones/Regular.lean, step 33, stated there for ℂ^N with a constant depending on N and L; proof in AH/AnalyticStepProofs/LogLogPos.lean.)

Route (T1). The substitution z ↦ a + sz changes neither side, so let a = 0, s = 1 and E = E(X; 𝔻) ≤ L. For 0 < r < 1 put g(r) = ∫_0^(2π) (‖X′‖²/‖X‖²)(re^(iθ)) dθ and ℓ(r) = ∫_0^(2π) r·‖X′‖/‖X‖(re^(iθ)) dθ; Cauchy–Schwarz gives ℓ(r)² ≤ 2π·r²g(r). Let ρ minimise the continuous function r²g(r) on [2^(−k−1), 1/2]; as ∫ dr/r over that interval is k·log 2 and ∫_0^1 r·g(r) dr = E, ρ²g(ρ)·k·log 2 ≤ E, so ℓ = ℓ(ρ) satisfies ℓ² ≤ 2πE/(k·log 2) ≤ 1/16. On the circle γ of radius ρ let m = max_γ ‖X‖. Along γ, log‖X‖ varies by at most ℓ and ‖X(ζ) − X(ζ′)‖ ≤ m·ℓ for ζ, ζ′ ∈ γ. For a continuous linear functional λ of norm 1, λ∘X is holomorphic on 𝔻, so the Cauchy estimate applied to λ∘X − λ(X(ζ′)) gives ρ·|λ(X′(0))| ≤ m·ℓ, and the mean value property gives |λ(X(0) − X(ζ′))| ≤ m·ℓ; taking λ norming X′(0), respectively X(0) − X(ζ′) (Hahn–Banach), ρ·‖X′(0)‖ ≤ m·ℓ and ‖X(0)‖ ≥ m·(e^(−ℓ) − ℓ) ≥ m/2, since e^(−1/4) − 1/4 > 1/2. Hence ‖X′(0)‖²/‖X(0)‖² ≤ 4ℓ²/ρ² ≤ 4^(k+2)·ℓ² ≤ c(L)·E. Nothing in the route depends on the dimension of 𝕍. Lean: `exists_sq_mul_norm_deriv_sq_div_le`.

*Needs:* Mathlib `exists_dual_vector`, `Complex.norm_deriv_le_of_forall_mem_sphere_norm_le`, `DiffContOnCl.circleAverage`, `integral_comp_polarCoord_symm`, `MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg`.

**Checks.**

- X(z) = (1, z) in ℂ² on 𝔻: E = 2π·∫_0^1 r/(1 + r²) dr = π·log 2 and ‖X′(0)‖²/‖X(0)‖² = 1 (Euclidean norm); with L = π·log 2 the bound reads 1 ≤ c(L)·π·log 2, true since c(L) ≥ 2π·4³/log 2 for every L.
- The constant must grow with L: for X_R(z) = (1, Rz), E(X_R; 𝔻) = π·log(1 + R²) while the left side is R², and R²/(π·log(1 + R²)) is unbounded as R → ∞.
- A constant X gives 0 on both sides; replacing X by λ·X (λ ≠ 0) changes neither side.

### 7.3 Bezout identities on the closed disc

**(35)** [step 35] Prove:

- (i) if f_1, …, f_m ∈ `TauCeti.discAlgebra 0 1` have no common zero on 𝔻̄, there are c_1, …, c_m in the disc algebra with Σ_i c_i·f_i = 1;
- (ii) if f ∈ 𝒟(ℂ^m) and f(z) ≠ 0 for every z ∈ 𝔻̄, there is g ∈ 𝒟(ℂ^m) with g(z)·f(z) = Σ_i g_i(z)·f_i(z) = 1 for z ∈ 𝔻̄.

(AAC26, AH/HyperbolicCones/Regular.lean, step 35 (the statement (ii)); proof in AH/AnalyticStepProofs/EvalSumGt.lean.)

Route (T1). (i) The disc algebra is a commutative unital complex Banach algebra (`TauCeti.isClosed_discAlgebra` and its completeness). If the ideal generated by the f_i were proper it would lie in a maximal ideal M (`Ideal.exists_le_maximal`), and `Ideal.toCharacterSpace M` would be a character vanishing at every f_i (`Ideal.toCharacterSpace_apply_eq_zero_of_mem`). By BanachAlgebras §3.1 that character is the evaluation at a point z_0 ∈ 𝔻̄, where all f_i vanish. (ii) The f_i lie in the disc algebra (7.1), so (i) gives c_i. The dilations c_(i,r)(z) = c_i(rz) tend to c_i uniformly on 𝔻̄ as r → 1, c_i being uniformly continuous there, so for some r < 1, h = Σ_i c_(i,r)·f_i satisfies |h − 1| ≤ 1/2 on 𝔻̄; each c_(i,r) is holomorphic near 𝔻̄, so h ∈ 𝒟(ℂ) has no zero on 𝔻̄, and g_i = c_(i,r)/h lies in 𝒟(ℂ) by 7.1. Lean: `exists_sum_mul_eq_one` states (i).

*Needs:* 7.1; BanachAlgebras §3.1; Tau Ceti `TauCeti.discAlgebra`, `TauCeti.isClosed_discAlgebra`; Mathlib `Ideal.exists_le_maximal`, `Ideal.toCharacterSpace`, `Ideal.toCharacterSpace_apply_eq_zero_of_mem`.

**Checks.**

- f = (z, 1 − z): g = (1, 1) works, since z + (1 − z) = 1.
- The hypothesis must cover the circle: f = (1 − z) has no zero on 𝔻 but vanishes at 1 ∈ 𝕋, and g·(1 − z) = 1 fails at z = 1 for every g continuous on 𝔻̄.
- m = 1 in (i): z − λ is invertible in the disc algebra exactly when |λ| > 1, in agreement with BanachAlgebras §3.1, where the coordinate has spectrum the closed unit disc.

### 7.4 Idempotent matrix functions

**(36)** [step 36] (i) The Banach-algebra form is BanachAlgebras §2.3: in a unital complex Banach algebra, idempotents p, q with ‖(p − q)(2p − 1)‖ < 1 are conjugate by their intertwiner u = qp + (1 − q)(1 − p) (Tau Ceti `TauCeti.intertwiner p q`, which satisfies up = qu by `IsIdempotentElem.intertwiner_mul`), invertible under that bound; and the two ends of a continuous path of idempotents are conjugate by a finite product of such elements, which lies in the subalgebra generated by the path. (ii) Prove: if P ∈ 𝒟(M_m(ℂ)) and P(z)² = P(z) for every z ∈ 𝔻̄, there are U, W ∈ 𝒟(M_m(ℂ)) with W(z)·U(z) = 1 and P(z)·U(z) = U(z)·P(0) for z ∈ 𝔻̄. (AAC26, AH/HyperbolicCones/Regular.lean, step 36 (the statement (ii)); proof in AH/AnalyticStepProofs/NormedRingMatrix.lean.)

Route of (ii) (T1). Work in the unital Banach algebra of continuous maps from 𝔻̄ to M_m(ℂ) with the supremum of an operator norm. t ↦ P_t, t ∈ [0, 1], is a continuous path of idempotents from the constant P(0) to P (7.1, dilations). BanachAlgebras §2.3 gives t_0 = 0 < t_1 < ⋯ < t_l = 1 such that each u_i = P_(t_(i+1))·P_(t_i) + (1 − P_(t_(i+1)))(1 − P_(t_i)) is invertible with P_(t_(i+1))·u_i = u_i·P_(t_i). Each u_i lies in 𝒟(M_m(ℂ)) (7.1, products and dilations), so U = u_(l−1)⋯u_0 does; P·U = U·P(0) by telescoping, and W = U⁻¹ lies in 𝒟(M_m(ℂ)) by the inverse-closedness of 7.1.

*Needs:* 7.1; BanachAlgebras §2.3; Tau Ceti `TauCeti.intertwiner`, `IsIdempotentElem.intertwiner_mul`; Mathlib `ContinuousMap`.

**Checks.**

- For idempotents p, q: qu = q·qp = qp = up, and u = 1 − p − q + 2qp = 1 − (p − q)(2p − 1).
- P(z) = [[1, z], [0, 0]] is idempotent on 𝔻̄ with P(0) = [[1, 0], [0, 0]]; one step gives u = P(z)P(0) + (1 − P(z))(1 − P(0)) = [[1, −z], [0, 1]], and indeed P(z)·u = [[1, 0], [0, 0]] = u·P(0), with W = [[1, z], [0, 1]].
- The rank of P(z) equals its trace, a continuous integer-valued function on 𝔻̄, so it is constant, as the conjugacy to P(0) requires; for the example above the trace is 1 at every z.

### 7.5 Splitting and factorisation on the circle

**(40)** [step 40] Prove: if f : ℂ → ℂ is real-analytic at every point of 𝕋 (Mathlib `AnalyticOnNhd ℝ f` on the unit circle, ℂ read as a real normed space), there are a, b : ℂ → ℂ holomorphic near 𝔻̄ with f(z) = a(z) + conj(b(z)) for z ∈ 𝕋. The pair is unique up to (a + κ, b − conj(κ)) for a constant κ. (AAC26, AH/HyperbolicCones/Regular.lean, step 40, which states existence; the uniqueness is this roadmap's addition; proof of existence in AH/AnalyticStepProofs/SphereContinuousOn.lean.)

Route (T1). The set where f is real-analytic is open (`isOpen_analyticAt`) and contains 𝕋. Read (Re f, Im f) as a real-analytic map on an open subset of ℝ² containing the unit circle; `AnalyticOnNhd.exists_complexification_pi` extends it to a holomorphic F on an open W ⊆ ℂ² containing those real points. The map Ψ(z) = ((z + 1/z)/2, (z − 1/z)/(2i)) is holomorphic on ℂ ∖ {0} and sends z ∈ 𝕋 to the real point (Re z, Im z), so F̃ = F_1∘Ψ + i·F_2∘Ψ is holomorphic on the open set Ψ⁻¹(W) ∖ {0}, which contains 𝕋 and hence (compactness of 𝕋) an annulus r < |z| < R with r < 1 < R; and F̃ = f on 𝕋. `IsCompact.exists_eqOn_add_tendsto_cocompact`, with K = the closed disc of radius r′ ∈ (r, 1) and V = B(0, R), writes F̃ = g + h on r′ < |z| < R with g holomorphic on B(0, R) and h holomorphic on |z| > r′, tending to 0 at infinity. Put a = g and b(w) = conj(h(1/conj(w))) for w ≠ 0, b(0) = 0: b is holomorphic on 0 < |w| < 1/r′ and continuous at 0, hence holomorphic there (removable singularity), and conj(b(z)) = h(z) on 𝕋, where 1/conj(z) = z. Uniqueness: if a + conj(b) = 0 on 𝕋, then Re(a + b) and Re(−i(a − b)) are real parts of functions holomorphic near 𝔻̄ that vanish on 𝕋; by the maximum modulus principle applied to their exponentials both vanish on 𝔻̄, so a + b and a − b are constant. Lean: `exists_add_conj_eq_on_sphere` states existence and uniqueness.

*Needs:* Tau Ceti `AnalyticOnNhd.exists_complexification_pi`, `IsCompact.exists_eqOn_add_tendsto_cocompact`; Mathlib `isOpen_analyticAt`, `IsCompact.exists_cthickening_subset_open`, `Complex.differentiableOn_compl_singleton_and_continuousAt_iff`, `Complex.norm_le_of_forall_mem_frontier_norm_le`.

**Checks.**

- f = Re z: a(z) = z/2 and b(z) = z/2, since conj(z) = z̄ on 𝕋.
- f(z) = 1/(z − 1/2), holomorphic near 𝕋 but with a pole inside: a = 0 and b(w) = 2w/(2 − w), holomorphic on |w| < 2; on 𝕋, conj(b(z)) = 2z̄/(2 − z̄) = 2/(2z − 1) = f(z). No a holomorphic near 𝔻̄ alone agrees with f on 𝕋, since a − f would vanish on 𝕋 and so a = f near 𝕋, forcing the pole.
- Uniqueness up to κ: (z/2 + 1, z/2 − 1) also splits Re z.

**(41)** [step 41] Prove: if H : ℂ → M_k(ℂ) is real-analytic at every point of 𝕋 with H(z) positive definite for z ∈ 𝕋, there is U : ℂ → M_k(ℂ) holomorphic near 𝔻̄ with det U(z) ≠ 0 for z ∈ 𝔻̄ and U(z)*·U(z) = H(z) for z ∈ 𝕋. U is unique up to U ↦ QU with Q a constant unitary matrix. For k = 0 there is nothing to prove (the empty matrix). (AAC26, AH/HyperbolicCones/Regular.lean, step 41, which states existence; the uniqueness is this roadmap's addition; proof of existence in AH/HolomorphicCurveEstimates/SphereMatrix.lean.)

Route. k = 1 (T1): log H is real-analytic near 𝕋 and real, so (40) gives log H = a + conj(b) = Re(a + b) on 𝕋, and U = exp((a + b)/2). k ≥ 2 (T2), a Wiener–Hopf argument:

1. As in (40), applied entrywise, H agrees on 𝕋 with a map G holomorphic on an annulus r < |z| < R, r < 1 < R.
2. On 𝕋 the eigenvalues of H lie in [λ, Λ] with 0 < λ ≤ Λ, so with κ = 2/(λ + Λ) the operator norm of 1 − κH(z) is at most (Λ − λ)/(Λ + λ) < 1. By continuity there are ρ ∈ (1, R) and q < 1 with ‖1 − κG(ρz)‖ ≤ q for z ∈ 𝕋.
3. On the block Hardy space of ℂ^k-valued functions, the block Toeplitz operator of the continuous symbol Σ(z) = κG(ρz) is 1 minus the Toeplitz operator of 1 − Σ, of norm at most q (`TauCeti.blockToeplitz`, `TauCeti.norm_blockToeplitz_le`), hence invertible. Let V_ρ be the matrix whose j-th column is its inverse applied to the constant e_j, and V(z) = V_ρ(z/ρ), holomorphic on |z| < ρ.
4. The Laurent coefficients of κGV − 1 of nonnegative index vanish (they are the Fourier modes on |z| = ρ annihilated by the Toeplitz equation), so κGV − 1 = Y with Y holomorphic on |z| > r and Y(∞) = 0. Entrywise: `IsCompact.exists_eqOn_add_tendsto_cocompact` splits κGV − 1 on the annulus into a part holomorphic on |z| < ρ and a part Y holomorphic on |z| > r′ with Y(∞) = 0, for each r′ ∈ (r, 1), and the uniqueness of such a splitting (`IsCompact.eqOn_zero_of_eqOn_of_tendsto_cocompact`) identifies the first part with the Laurent part of nonnegative index, which is 0, and makes Y independent of r′.
5. On 𝕋, V*·κH·V = V*·(1 + Y) has only Fourier modes of index ≤ 0 and is Hermitian, so it is the constant V(0)*. Hence V(0) is Hermitian and positive semidefinite; it is positive definite, since V(0)ξ = 0 would give V(z)ξ = 0 on 𝕋, so Vξ = 0, while the Toeplitz equation gives the value ξ. So V(z) is invertible on 𝕋.
6. If V(z_0)ξ = 0 with |z_0| < 1 and ξ ≠ 0, then v(z) = V(z)ξ/(z − z_0) is a nonzero Hardy function with κHv = (1 + Y)ξ/(z − z_0) having only negative Fourier modes, so the block Toeplitz operator of the positive definite symbol κH annihilates v, contradicting ⟪v, T v⟫ = ∫_𝕋 ⟪v, κHv⟫ > 0 (`TauCeti.inner_blockToeplitz_apply`). So V is invertible on 𝔻̄, hence near it.
7. U = κ^(−1/2)·V(0)^(1/2)·V⁻¹ satisfies U*U = κ⁻¹·(V*)⁻¹·V(0)·V⁻¹ = H on 𝕋.

Uniqueness: if U*U = Ũ*Ũ on 𝕋, Q = ŨU⁻¹ is holomorphic near 𝔻̄ and unitary on 𝕋; Q and Q⁻¹ have operator norm at most 1 on 𝔻̄ by the maximum modulus principle, so Q is unitary on 𝔻̄, and Σ_(i,j) |Q_ij|² = k forces Q′ = 0. Lean: `exists_conjTranspose_mul_self_eq_on_sphere` states existence and uniqueness.

*Needs:* (40); Tau Ceti `TauCeti.BlockHardySpace`, `TauCeti.blockToeplitz`, `TauCeti.norm_blockToeplitz_le`, `TauCeti.inner_blockToeplitz_apply`, `IsCompact.exists_eqOn_add_tendsto_cocompact`, `IsCompact.eqOn_zero_of_eqOn_of_tendsto_cocompact`; Mathlib `Matrix.PosDef`, `Matrix.IsHermitian.eigenvalues`, `Units.oneSub`, `Complex.norm_le_of_forall_mem_frontier_norm_le`.

**Checks.**

- k = 1, H(z) = |1 + z/2|² on 𝕋: U = 1 + z/2. The plausible wrong factor z + 1/2 has the same modulus on 𝕋 (|z + 1/2| = |1 + z̄/2|) but vanishes at −1/2 ∈ 𝔻; the invertibility on 𝔻̄ excludes it.
- k = 2, H(z) = [[1 + |z|², z̄], [z, 1]], real-analytic on ℂ and equal to [[2, z̄], [z, 1]] on 𝕋 (positive definite there: trace 3, determinant 1): U(z) = [[1, 0], [z, 1]] has det U = 1 and U*U = H. The other order gives UU* = [[1, z̄], [z, 2]] ≠ H on 𝕋, so the statement fixes U*U.

### 7.6 Discs in a cone

**(b)** Define T-bounded data as a triple (X, B, L) of maps holomorphic near 𝔻̄, X into ℂ^N, B = (B_1, …, B_n) into (ℂ^N)^n and L = (L_0, …, L_n) into (ℂ^N)^(n+1), lying in 𝒜_T, such that for every z ∈ 𝔻̄ the tuple F(z) = (X(z), B_1(z), …, B_n(z)) is a frame through X(z) (so X(z) ∈ pts) and L_a(z)·F_b(z) = 1 for a = b and 0 otherwise (a, b = 0, …, n, F_0 = X, bilinear pairing). (AAC26, AH/HyperbolicCones/Cone.lean, framed discs with bounded duals.)

- For z ∈ 𝔻̄, |X(z)| ≥ ‖X(z)‖_∞ ≥ 1/(N·T), since 1 = L_0·X ≤ N·‖L_0‖_∞·‖X‖_∞, and |X(z)| ≤ √N·T.
- The restrictions of v ↦ L_a(z)·v to T_(X(z)) are the dual basis of F(z) (EntireCurvesAndGeneralType §4.3(b)(iv)); for V ∈ T_(X(z)), V = Σ_a (L_a(z)·V)·F_a(z).
- For h holomorphic near 𝔻̄, (e^h·X, B, (e^(−h)·L_0, L_1, …, L_n)) satisfies the frame and duality conditions (EntireCurvesAndGeneralType §4.3(b)(iii)), with bounds depending on h.

*Needs:* 7.1; EntireCurvesAndGeneralType §§4.1, 4.3(b)(iii) and 4.3(b)(iv).

**(c)** For x ∈ ℂ^N define Adm(x), the admissible discs through x, as the set of X : ℂ → ℂ^N holomorphic on 𝔻 with X(z) ∈ pts for z ∈ 𝔻, X(0) = c·x for some c ∈ ℂ, and E(X) < ∞. (AAC26, AH/HyperbolicCones/Cone.lean, admissible discs.) Lean: `Cone.IsAdmissible`.

- Then c ≠ 0, since X(0) ∈ pts; Adm(x) = Adm(c′x) for c′ ≠ 0; Adm(x) is stable under X ↦ λX, λ ≠ 0, which changes neither E nor I.
- For X ∈ Adm(x), z ↦ G(z)·ω_(δ,φ)(X(z); X′(z)) is integrable on 𝔻: |ω_(δ,φ)(y; V)| ≤ b·FS(y; V) ≤ b·|V|²/|y|² (EntireCurvesAndGeneralType §§4.5(d)(ii) and 4.2(a)), |X′|/|X| is bounded on |z| ≤ 1/2, where G is integrable, and G ≤ (2/π)·log 2 on 1/2 ≤ |z| < 1, where |X′|²/|X|² is integrable. So I(X) converges absolutely.

*Needs:* EntireCurvesAndGeneralType §§4.1, 4.2(a) and 4.5(d)(ii).

**Checks.**

- C = ℂ² (n = 1, c = 0): X(z) = (1, z), B_1 = (0, 1), L_0 = (1, 0), L_1 = (−z, 1) are T-bounded data for T = π: L_0·X = 1, L_0·B_1 = 0, L_1·X = 0, L_1·B_1 = 1, every coordinate has modulus at most 1 on 𝔻̄, and ∫_𝔻 ‖X′‖_∞² dA = ∫_𝔻 ‖L_1′‖_∞² dA = π. The lower bound gives |X| ≥ 1/(2π); in fact |X| ≥ 1.
- Finite energy is a condition: X(z) = (1, 1/(1 − z)) is holomorphic on 𝔻 with values in ℂ² ∖ {0}, but |X′|²/|X|² = 1/(|1 − z|²·(1 + |1 − z|²)) is not integrable near z = 1, so X ∉ Adm((1, 1)).

### 7.7 Shrinking a disc

**(34)** [step 34] Prove: let b be the constant of EntireCurvesAndGeneralType §4.5(d)(ii) for (C, K, δ, φ) and c_φ = 2b/π. For every x, X ∈ Adm(x) and 0 < r < 1: X_r ∈ Adm(x), E(X_r) = E(X; B(0, r)), and |I(X) − I(X_r)| ≤ c_φ·E(X)·log(1/r). (AAC26, AH/HyperbolicCones/Regular.lean, step 34; proof in AH/AnalyticStepProofs/MaxHdiff.lean.)

Route (T1). X_r is holomorphic near 𝔻̄ with values in pts and X_r(0) = X(0). The substitution w = rz gives E(X_r) = E(X; B(0, r)) and, since ω_(δ,φ)(y; rV) = r²·ω_(δ,φ)(y; V) (a Hermitian form, EntireCurvesAndGeneralType §4.5(d)(i)) and G(w/r) = G(w) − (2/π)·log(1/r), I(X_r) = ∫_(|w|<r) (G(w) − (2/π)·log(1/r))·ω_(δ,φ)(X; X′) dA(w). Hence I(X) − I(X_r) = ∫_(r<|w|<1) G·ω_(δ,φ)(X; X′) dA + (2/π)·log(1/r)·∫_(|w|<r) ω_(δ,φ)(X; X′) dA, and G ≤ (2/π)·log(1/r) on |w| > r with |ω_(δ,φ)(X; X′)| ≤ b·|X′|²/|X|² (7.6(c)).

*Needs:* 7.6(c); EntireCurvesAndGeneralType §§4.2(a), 4.5(d)(i) and 4.5(d)(ii); Mathlib `MeasureTheory.Measure.integral_comp_smul`, `Complex.volume_preserving_equiv_real_prod`.

**Checks.**

- C = ℂ², K = 0, δ = 0, φ = 0, X(z) = (1, z): here b = 2 (ω_(0,0) = −2·FS), so c_φ = 4/π and E(X) = π·log 2. The Jensen identity with the frame (X_r, X_r′) gives I(X_r) = −2·log(1 + r²), and E(X; B(0, r)) = π·log(1 + r²). At r = 1/2: |I(X) − I(X_r)| = 2·log(8/5) ≈ 0.940 against c_φ·E(X)·log 2 = 4·(log 2)² ≈ 1.922.
- r → 1: the left side is 2·log(2/(1 + r²)) ≈ 2(1 − r), the right side ≈ 4·log 2·(1 − r) ≈ 2.77(1 − r).

### 7.8 Holomorphic frames along discs

**(d)** Prove: for every cone C there are finitely many polynomials m_1, …, m_P ∈ ℂ[y_1, …, y_N] and N × N matrices Q_1, …, Q_P with polynomial entries such that for every y ∈ pts: some m_i(y) ≠ 0; Q_i(y)·V ∈ T_y for every V ∈ ℂ^N and every i; and Q_i(y)·V = m_i(y)·V for every V ∈ T_y and every i. (AAC26, AH/HyperbolicCones/Matrix.lean, the projector family of a cone.)

Route (T1). Index i by a c-tuple j of the equations G_1, …, G_r of C and a set I of c coordinates. Let J(y) be the c × N matrix with rows ∇G_(j_1)(y), …, ∇G_(j_c)(y), J_I(y) its c × c submatrix on the columns I, μ = det J_I, E_I the N × c matrix of the coordinate inclusion of I, and Q = μ·(μ·1 − E_I·adj(J_I)·J), m_i = μ². Then J·Q = μ·(μ·J − J_I·adj(J_I)·J) = 0, so Q(y) maps into ker J(y); Q = μ²·1 on ker J; and Q(y) = 0 where μ(y) = 0. Where μ(y) ≠ 0 the rows of J(y) are independent, and since all gradients of the equations at y lie in the span of any c independent ones (the route of EntireCurvesAndGeneralType §4.3(b)(iv)), ker J(y) = T_y. At every y ∈ pts some c-tuple has independent gradients (EntireCurvesAndGeneralType §4.1), and some c × c minor of it is nonzero. For c = 0, μ = 1 and Q = 1.

*Needs:* EntireCurvesAndGeneralType §§4.1 and 4.3(b)(iv); Mathlib `Matrix.adjugate`, `Matrix.mul_adjugate`, `MvPolynomial.pderiv`.

**(37)** [step 37] Prove: if X ∈ 𝒟(ℂ^N) and X(z) ∈ pts for every z ∈ 𝔻̄, there is T such that for every r ∈ (0, 1) there are B, L with (X_r, B, L) T-bounded data. (AAC26, AH/HyperbolicCones/Regular.lean, step 37; proof in AH/HyperbolicCones/ClosedBallEqnCondition.lean.)

Route (T1). The functions m_i(X) lie in 𝒟(ℂ) and have no common zero on 𝔻̄ ((d), 7.1), so (35)(ii) gives g with Σ_i g_i·m_i(X) = 1; R = Σ_i g_i·Q_i(X) ∈ 𝒟(M_N(ℂ)) and R(z) is an idempotent of ℂ^N with image T_(X(z)). (35)(ii) applied to X gives a ∈ 𝒟(ℂ^N) with a·X = 1; P(z)V = R(z)V − (a(z)·R(z)V)·X(z) defines an idempotent P ∈ 𝒟(M_N(ℂ)) with P·X = 0 and image T_X ∩ {a·V = 0}, of dimension n. Let U, W be given by (36)(ii) for P, let (X(0), V_1, …, V_n) be a frame through X(0) with V_j in the image of P(0), with dual (ℓ_0, …, ℓ_n), and put B_j = U·V_j, L_0 = a·R and L_j = ℓ_j·W·P (row vectors). Then P·B_j = B_j, so B_j(z) ∈ T_(X(z)), the B_j(z) are independent and lie in {a(z)·V = 0}, which X(z) does not; L_0·X = 1, L_0·B_j = a·B_j = 0, L_j·X = 0 and L_j·B_k = ℓ_j·W·U·P(0)·V_k = δ_jk. All of X, B, L lie in 𝒟, and 7.1 (dilations) bounds X_r, B_r, L_r in 𝒜_T with T independent of r.

*Needs:* (d), 7.1, (35), (36), 7.6(b); EntireCurvesAndGeneralType §4.3(b)(iv).

**Checks.**

- The conic cone G = y_1y_3 − y_2² of EntireCurvesAndGeneralType §4.1 (c = 1) with I = {3}: J = (y_3, −2y_2, y_1), μ = y_1 and Q = y_1·(y_1·1 − e_3·J). At y = (1, 0, 0), J = (0, 0, 1) and Q = diag(1, 1, 0), the projection onto T_y = {V_3 = 0}.
- C = ℂ², X(z) = (1, z): Q = 1, R = 1, a = (1, 0), P = [[0, 0], [−z, 1]] (idempotent, P·X = 0), U = [[1, 0], [z, 1]] satisfies P·U = U·P(0) = [[0, 0], [0, 1]], and the route returns B_1 = (0, 1), L_0 = (1, 0), L_1 = (−z, 1), the data of 7.6, Checks.

### 7.9 Normalisation on the circle

**(42)** [step 42] Prove: for every T there is T′, depending on N and T, such that for all T-bounded data (X, B, L) there are h : ℂ → ℂ holomorphic near 𝔻̄ and L′ with (e^h·X, B, L′) T′-bounded data, |e^h·X| = 1 on 𝕋, and

    E(e^h·X) = E(X) − ∫_𝔻 |∂H|² dA ≤ E(X),   H = 2·Re h.

(AAC26, AH/HyperbolicCones/Regular.lean, step 42, which states the inequality; proof in AH/AnalyticStepProofs/SqrtMax.lean.)

Route (T1). w = log|X|² is real-analytic near 𝔻̄, so (40) gives w = a + conj(b) on 𝕋, and w = Re(a + b) there since w is real; h = −(a + b)/2 gives 2·Re h = −w on 𝕋, so |e^h·X| = 1 there. Take L′ = (e^(−h)·L_0, L_1, …, L_n) (7.6(b)). Energy: |(e^hX)′|²/|e^hX|² = |X′ + h′X|²/|X|² = |X′|²/|X|² + 2·Re(conj(∂H)·∂w) + |∂H|², since ∂w = ⟪X, X′⟫/|X|² and ∂H = h′. With u = w + H, which vanishes on 𝕋, conj(∂H)·∂w = ∂(u·∂̄H) − |∂H|² because ∂∂̄H = 0, and ∫_𝔻 ∂(u·∂̄H) dA = π·m(z ↦ conj(z)·u·∂̄H) = 0 by EntireCurvesAndGeneralType §3.1(b)(iii). Bounds: H is harmonic near 𝔻̄ and equals −w on 𝕋, where 1/(NT)² ≤ |X|² ≤ N·T², so the maximum principle bounds |H| on 𝔻̄ in terms of N and T, hence |e^(±h)|; and ∫_𝔻 |h′|² dA = ∫_𝔻 |∂H|² dA ≤ E(X) ≤ N³T³, since |X| ≥ 1/(NT) and |X′|² ≤ N·‖X′‖_∞².

*Needs:* (40), 7.1, 7.6(b); EntireCurvesAndGeneralType §§3.1(b)(iii) and 4.3(b)(iii); Mathlib `Complex.norm_le_of_forall_mem_frontier_norm_le`.

**Checks.**

- N = 1 (the cone ℂ, n = 0): w = 2·Re(log X) for a holomorphic logarithm of X, h = −log X, e^h·X = 1 has energy 0, and ∫_𝔻 |∂H|² dA = ∫_𝔻 |X′/X|² dA = E(X): the identity is exact.
- C = ℂ², X(z) = (1, 1 + z) with B_1 = (0, 1), L_0 = (1, 0), L_1 = (−(1 + z), 1): on 𝕋, |X|² = 3 + 2·Re z = |g + z/g|² with g = (1 + √5)/2, so e^h = 1/(g + z/g), which has no zero on 𝔻̄; ∂H = −1/(g² + z), and ∫_𝔻 |∂H|² dA = π·log(g⁴/(g⁴ − 1)) ≈ 0.495 is the loss of energy.

### Examples

- The cone ℂ² with the disc (1, z), its frame and dual (7.6), its dilations (7.7) and its frames from the projector family (7.8).
- The scalar and 2 × 2 factorisations of 7.5 and the idempotent [[1, z], [0, 0]] of 7.4.

### Dependencies

EntireCurvesAndGeneralType §§3.1(b), 4.1, 4.2(a), 4.3(b)(iii), 4.3(b)(iv), 4.5(d)(i) and 4.5(d)(ii); BanachAlgebras §§2.3 and 3.1; Tau Ceti (disc algebra, intertwiner of two idempotents, complexification, separation of singularities, block Toeplitz operators); Mathlib (characters of Banach algebras, Cauchy estimates, maximum modulus, removable singularities).

## Layer 8: Supersolutions and conditions at a point

This layer is §8 of the family. A supersolution at level δ is the cone form of a strict supersolution of a complex Monge–Ampère equation; the derivative bound and the envelope condition are the two hypotheses on a point that the supersolution bound of Layer 11 needs. The layer ends with the adapted metric of a supersolution and the frames along a disc that are orthonormal for it on the circle.

### 8.1 The quotient of a tangent space

For y ∈ pts define 𝒯_y = T_y/ℂy, of dimension n. For scale-invariant φ the Hermitian forms FS(y; ·) and ω_(δ,φ)(y; ·) on T_y are unchanged by adding multiples of y (EntireCurvesAndGeneralType §§4.2(a) and 4.5(d)(ii)), so they are Hermitian forms on 𝒯_y. Write FS(y; V, V′) for the polarisation of FS(y; ·); for v_1, …, v_n ∈ 𝒯_y, det_FS(v_1, …, v_n) = det(FS(y; v_i, v_j))_(i,j), and det_FS ω_(δ,φ)(y) is the determinant of the matrix of ω_(δ,φ)(y; ·) in an FS-orthonormal basis of 𝒯_y. (AAC26, AH/HyperbolicCones/Cone.lean, the Gram determinant and the Fubini–Study length.)

- FS(y; V) = |V − p·y|²/|y|² with p = ⟪y, V⟫/|y|², so FS(y; ·) is positive definite on 𝒯_y (for π·FS these are Tau Ceti's `TauCeti.fubiniStudyHermitian_apply_self` and `TauCeti.re_fubiniStudyHermitian_apply_self_pos_iff`), and det_FS ω_(δ,φ)(y) does not depend on the orthonormal basis.
- For all V_1, …, V_n ∈ ℂ^N, Gram(y, V_1, …, V_n) = |y|^(2(n+1))·det_FS(V_1, …, V_n): with p_i = ⟪y, V_i⟫/|y|², Gram(y, V_1, …, V_n) = |y|²·Gram(V_1 − p_1y, …, V_n − p_ny) (`Matrix.det_gram_sumElim_eq_mul_det_gram_starProjection`) and ⟪V_i − p_iy, V_j − p_jy⟫ = |y|²·FS(y; V_i, V_j).
- For V_1, …, V_n ∈ T_y, (y, V_1, …, V_n) is a frame through y exactly when det_FS(V_1, …, V_n) ≠ 0.

*Needs:* EntireCurvesAndGeneralType §§4.2(a) and 4.5(d)(ii); Tau Ceti `Matrix.det_gram_sumElim_eq_mul_det_gram_starProjection`, `TauCeti.fubiniStudyHermitian_apply_self`, `TauCeti.re_fubiniStudyHermitian_apply_self_pos_iff`; Mathlib `Matrix.gram`.

**(f)** Prove: the orthogonal projection π_y of ℂ^N onto T_y depends continuously on y ∈ pts. This property of cones belongs with EntireCurvesAndGeneralType Layer 4, beside EntireCurvesAndGeneralType §4.3 on the geometry of a cone, and is stated here in a clause of its own.

Route (T1). Near y_0 ∈ pts choose n + 1 of the polynomial fields σ_i of EntireCurvesAndGeneralType §4.3(b)(ii) that are independent at y_0. They stay independent at nearby y, lie in T_y and so span it (dimension n + 1, EntireCurvesAndGeneralType §4.3(b)(iv)); with F(y) the N × (n + 1) matrix of these fields, π_y = F(F*F)⁻¹F* near y_0, a continuous expression.

*Needs:* EntireCurvesAndGeneralType §§4.3(b)(ii) and 4.3(b)(iv).

**Checks.**

- C = ℂ², y = 2e_1, V_1 = e_2: Gram(y, V_1) = 4 and |y|⁴·FS(y; e_2) = 16·(1/4) = 4.
- The conic cone at y = (1, 0, 0): T_y = {V : V_3 = 0}, 𝒯_y is spanned by the image of e_2, FS(y; e_2) = 1, and π_y = diag(1, 1, 0).

### 8.2 Supersolutions at a level

**(a)** Let y ∈ pts and let φ : ℂ^N → ℝ be of class C² on a neighbourhood of y; ω_(δ,φ)(y; ·) is given by the formula of EntireCurvesAndGeneralType §4.5, which uses φ only near y. Define: φ is a supersolution at level δ at y if there is a frame (y, V_1, …, V_n) through y with

    Σ_j ω_(δ,φ)(y; V_j) < n   and   Gram(y, V_1, …, V_n) > e^(−φ(y))·|y|^(2(n+1)).

A supersolution at level δ is a scale-invariant φ that is a supersolution at level δ at every point of pts. (AAC26, AH/HyperbolicCones/Cone.lean, supersolutions at a point and on the cone.) Lean: `Cone.IsSupersolutionAt` and `Cone.IsSupersolution`.

- For n = 0 no function is a supersolution at level δ at any point: the condition reads 0 < 0.
- The condition at y involves φ only through φ(y) and Lev(φ; y; ·) on T_y.

*Needs:* EntireCurvesAndGeneralType §§4.1 and 4.5.

**(b)** Define the infimum of supersolutions at level δ, φ_min,δ(y) = inf{ψ(y) : ψ a supersolution at level δ} ∈ [−∞, +∞] for y ∈ ℂ^N (+∞ when there is none). (AAC26, AH/HyperbolicCones/Cone.lean, the infimum of supersolutions, which the development takes in ℝ with the value 0 when it is not finite; no statement uses that value.)

- φ_min,δ(cy) = φ_min,δ(y) for c ≠ 0, and φ_min,δ ≤ ψ for every supersolution ψ at level δ.

*Needs:* (a).

**(e)** Prove: let n ≥ 1, φ scale-invariant and y ∈ pts. φ is a supersolution at level δ at y exactly when it is not the case that ω_(δ,φ)(y; ·) ≥ 0 on 𝒯_y and det_FS ω_(δ,φ)(y) ≥ e^(φ(y)). For n = 1 this reads: ω_(δ,φ)(y; V) < e^(φ(y))·FS(y; V) for every V ∈ T_y ∖ ℂy. (AAC26, AH/HyperbolicCones/Cone.lean, the definition of supersolutions; the pointwise reading is this roadmap's own.)

Route (T1). In an FS-orthonormal basis of 𝒯_y let W be the Hermitian matrix of ω_(δ,φ)(y; ·) and, for V_1, …, V_n ∈ T_y, M the matrix of their images. Then Σ_j ω_(δ,φ)(y; V_j) = tr(M*WM), and by 8.1, Gram(y, V)/|y|^(2(n+1)) = |det M|², nonzero exactly for frames. If W ≥ 0 and det W ≥ e^φ, every M with |det M|² > e^(−φ) has M*WM ≥ 0 with determinant > 1, so tr(M*WM) > n by the inequality of arithmetic and geometric means on its eigenvalues: there is no witness. Conversely: if W(e_1, e_1) < 0 for a unit vector e_1, complete it to an orthonormal basis and take M = diag(t, 1, …, 1) with t large; if W ≥ 0 with eigenvalues λ_j > 0 and ∏λ_j < e^φ, take M = diag(μ_j) in an eigenbasis with μ_j² = κ/λ_j and (e^(−φ)·∏λ_j)^(1/n) < κ < 1; if W ≥ 0 has an eigenvalue λ_1 = 0, take μ_1 large and μ_j = s small for j ≥ 2. For n = 1, ω ≥ e^φ·FS implies ω ≥ 0.

*Needs:* 8.1, (a); Mathlib `Matrix.IsHermitian.eigenvalues`, `Matrix.IsHermitian.det_eq_prod_eigenvalues`, `Real.geom_mean_le_arith_mean_weighted`.

**Checks.**

- (e) needs n ≥ 1: for n = 0 the left side is always false while the right side, ¬(1 ≥ e^(φ(y))), holds where φ(y) > 0.
- C = ℂ² (n = 1), K = 0, φ = γ constant: ω_(δ,γ) = −(2 − δ)·FS, so by (e) γ is a supersolution at level δ exactly when δ < 2 + e^γ. At δ = 0 every constant is one, so φ_min,0 = −∞ and supersolutions can be unbounded below; at δ = 3 exactly the constants γ > 0 are.
- The conic cone at y = (1, 0, 0): K(y)(e_2) = 4 and FS(y; e_2) = 1 (EntireCurvesAndGeneralType §4.4, Checks), so ω_(δ,0)(y; e_2) = (1 + δ)·4 − (2 − δ) = 2 + 5δ, and a constant γ is a supersolution at level δ at y exactly when 2 + 5δ < e^γ.

Remark (a classical reading, used in no statement). For the cone over a smooth projective Y ⊆ ℙ^(N−1)(ℂ), with the reading of the Remark of EntireCurvesAndGeneralType §4.5, ω_(δ,φ)(y; ·) on 𝒯_y is θ_δ + i∂∂̄φ on the tangent space of Y at [y], with θ_δ = −Ric(FS|_Y) + δ·(K + FS); by (e) a supersolution at level δ is a smooth function φ on Y such that at no point both θ_δ + i∂∂̄φ ≥ 0 and (θ_δ + i∂∂̄φ)^n ≥ e^φ·ω_FS^n, a strict supersolution of (θ_δ + i∂∂̄φ)^n = e^φ·ω_FS^n.

### 8.3 Stability of supersolutions

**(43)** [step 43] Let n ≥ 1. Prove:

- (i) some constant is a supersolution at level δ: every γ with e^γ > max(b, 1)^n does, b the constant of EntireCurvesAndGeneralType §4.5(d)(ii) for φ = 0;
- (ii) if φ is a supersolution at level δ, there is ε > 0 such that φ is a supersolution at every level δ′ with |δ′ − δ| < ε;
- (iii) for scale-invariant φ: if φ is a supersolution at level δ at y, it is one at cy for every c ≠ 0; and if ω_(δ,φ)(y; V) < 0 for some V ∈ T_y, then φ is a supersolution at level δ at y;
- (iv) if φ is scale-invariant, S ⊆ pts is compact and φ is a supersolution at level δ at every point of S, there are η > 0 and an open U ⊇ S such that for every y ∈ U ∩ pts and every ψ : ℂ^N → ℝ of class C² near y with ψ(y) ≥ φ(y) − η and Lev(ψ; y; V) ≤ Lev(φ; y; V) + η·FS(y; V) for every V ∈ T_y, ψ is a supersolution at level δ at y.

(AAC26, AH/HyperbolicCones/Brody.lean, step 43, stated there for arbitrary real functions with derivatives read as 0 where they do not exist; the components are proved in AH/LogGeneralType/PtsCondition.lean from the statements of EntireCurvesAndGeneralType §4 alone.)

Route (T1). (i) Lev of a constant vanishes, so ω_(δ,γ) = ω_(δ,0), whose FS-eigenvalues lie in [−b, b]; where ω_(δ,0) ≥ 0, det_FS ω_(δ,0) ≤ b^n < e^γ, and (e) applies at every point. In particular the infimum φ_min,δ of 8.2(b) is < +∞ everywhere when n ≥ 1. (iii) The first part: T_(cy) = T_y (EntireCurvesAndGeneralType §4.3(b)(iii)), ω_(δ,φ)(cy; cV) = ω_(δ,φ)(y; V) (EntireCurvesAndGeneralType §4.5(d)(ii)) and Gram(cy, cV_1, …, cV_n) = |c|^(2(n+1))·Gram(y, V), so (cy, cV) is a witness at cy. The second part is the negative case of the route of (e). (ii) At y in the unit slice S_1 = {y ∈ pts : |y| = 1}, take a witness (y, V) with its strict inequalities. For y′ ∈ pts near y and δ′ near δ, (y′, π_(y′)V_1, …, π_(y′)V_n) is a frame through y′ ((f), independence being open), and both inequalities hold for it at level δ′, since ω_(δ′,φ) = ω_(δ,φ) + (δ′ − δ)·(K + FS), and K, FS, ω_(δ,φ) (EntireCurvesAndGeneralType §4.5(d)(i)), Gram and φ are continuous on pts. Compactness of S_1 (EntireCurvesAndGeneralType §4.3(b)(i)) gives one ε for all of S_1, and the first part of (iii) extends it to pts. (iv) For ψ as stated and V ∈ T_(y′), ω_(δ,ψ)(y′; V) ≤ ω_(δ,φ)(y′; V) + η·FS(y′; V) and e^(−ψ(y′)) ≤ e^(η)·e^(−φ(y′)); the witnesses at points of S, moved by (f) as in (ii), keep their strict inequalities for y′ near y and η small, and compactness of S gives η and U.

*Needs:* 8.1, 8.2(a), 8.2(b), (e), (f); EntireCurvesAndGeneralType §§4.2(a), 4.3(b)(i), 4.3(b)(iii), 4.4, 4.5(d)(i) and 4.5(d)(ii); Mathlib `IsCompact.elim_finite_subcover`.

**Checks.**

- C = ℂ², K = 0, δ = 3: ω_(3,0) = FS, so b = 1 and (i) gives the constants γ > 0, exactly the constant supersolutions at level 3 found in 8.2, Checks: the bound of (i) is sharp here.
- (ii) at δ = 3, γ = 1: the constant 1 is a supersolution exactly at the levels δ′ < 2 + e ≈ 4.72, an open set of levels around 3; at δ′ = 2 + e it fails, so ε cannot be taken arbitrary.
- (iv) can fail for a large η. Take C = ℂ², K = 0, δ = 3, φ = 1 (a supersolution at level 3, since 3 < 2 + e) and S the unit sphere. At y ∈ S, the function ψ(w) = 1 − η + η·log(|w|²/|y|²) has ψ(y) = φ(y) − η and Lev(ψ; y; ·) = η·FS(y; ·) = Lev(φ; y; ·) + η·FS(y; ·), so it satisfies both hypotheses of (iv). Here ω_(3,ψ)(y; ·) = (1 + η)·FS(y; ·). ψ is not scale-invariant, but (e) applies to it at y: the route of (e) uses scale invariance only to make ω(y; ·) a form on 𝒯_y, and Lev(ψ; y; ·) = η·FS(y; ·) is unchanged by adding multiples of y to its argument. By (e), ψ is a supersolution at y exactly when 1 + η < e^(1−η), that is η + log(1 + η) < 1. This holds for η ≤ 0.557 (0.557 + log 1.557 ≈ 0.9998) and fails for η = 0.6 (0.6 + log 1.6 ≈ 1.070). So (iv) holds here with η = 1/2 and no larger than about 0.557, and a variant with η = 1 is false.

### 8.4 Conditions at a point

**(c)** Define: x ∈ pts has derivative bound D if FS(x; X′(0)) ≤ D for every X : ℂ → ℂ^N holomorphic on 𝔻 with X(z) ∈ pts for z ∈ 𝔻 and X(0) = x. (AAC26, AH/HyperbolicCones/Cone.lean, the derivative bound at a point.) Lean: `Cone.HasDerivativeBound`.

- Then D ≥ 0 (the constant disc); FS(X(0); X′(0)) ≤ D for every X ∈ Adm(x), applying the definition to c⁻¹·X and FS(cy; cV) = FS(y; V); and x has derivative bound D exactly when cx does, c ≠ 0.

*Needs:* 7.6(c); EntireCurvesAndGeneralType §4.2(a).

**(d)** Define: x ∈ pts satisfies the envelope condition at level δ if there is A ∈ ℝ with Φ_(δ,0)(x, B(0)) − A ≤ m(Φ_(δ,0)(X, B)) for all X, B holomorphic near 𝔻̄ with X(0) = x and B(z) a frame at X(z) for every z ∈ 𝔻̄. (AAC26, AH/HyperbolicCones/Cone.lean, the envelope condition.) Lean: `Cone.EnvelopeCondition`.

- By the Jensen identity (EntireCurvesAndGeneralType §4.5(d)(iv) with φ = 0) the condition says I_(δ,0)(X) ≥ −A for all such X.
- If it holds at level δ it holds at every level δ′ ≥ δ with the same A, since I_(δ′,0) − I_(δ,0) = (δ′ − δ)·∫_𝔻 G·(K + FS)(X; X′) dA ≥ 0.

*Needs:* EntireCurvesAndGeneralType §§4.4 and 4.5(d)(iv).

**Checks.**

- C = ℂ²: no point has a derivative bound, since for x ≠ 0 and v ⊥ x, X(z) = x + Rz·v avoids 0 and FS(x; Rv) = R²|v|²/|x|².
- C = ℂ², K = 0: ω_(2,0) = 0, so I_(2,0) = 0 and every point satisfies the envelope condition at level 2 with A = 0; at level 0, the disc (1, Rz) with the frame ((1, Rz), (0, R)) has I_(0,0) = −2·log(1 + R²), unbounded below, so no point satisfies it at level 0.

### 8.5 Hermitian lengths along holomorphic curves

**(45)** [step 45] Prove: let c : ℂ^N → M_R(ℂ) be smooth on ℂ^N ∖ {0} with c(ay) = c(y) for every a ∈ ℂ ∖ {0}, and let S ⊆ ℂ^N ∖ {0} be compact with c(y) positive definite for y ∈ S. There is β ≥ 0 such that for every z ∈ ℂ and all X : ℂ → ℂ^N and η : ℂ → ℂ^R analytic at z with η(z) ≠ 0 and a·X(z) ∈ S for some a ∈ ℂ, the function f(t) = Re(η(t)*·c(X(t))·η(t)) is positive near z and

    Lev(log f; z; 1) ≥ −β·FS(X(z); X′(z)).

(AAC26, AH/HyperbolicCones/Regular.lean, step 45; proof in AH/HolomorphicCurveEstimates/UnfoldContDiffOn.lean.)

Route (T2). Replace c by its Hermitian part c_h = (c + c*)/2: it is smooth and scale-invariant, f = η*·c_h(X)·η, and c_h = c is positive definite on the cone ℂ*·S, hence f > 0 near z. Invariance under complex scalars gives ∂c_h(y)(y) = 0 and ∂̄c_h(y)(y) = 0, and differentiating these, the mixed second derivatives of c_h at y vanish when one argument is y; invariance under real scalars makes the first and second derivatives homogeneous of degrees −1 and −2. So with h(t) = c_h(X(t)), the derivatives ∂_t h, ∂̄_t h and ∂_t∂̄_t h at z involve only the component of X′(z) orthogonal to X(z), and on ℂ*·S they are bounded by C·FS(X; X′)^(1/2) and C·FS(X; X′), with C from the compactness of S. For holomorphic η and f = η*hη > 0, ∂∂̄f = |D′η|²_h + η*h·Θ·η with D′η = η′ + h⁻¹(∂h)η and Θ = ∂̄(h⁻¹∂h), the connection and curvature of the Chern connection of h; as ∂f = ⟨η, D′η⟩_h, Cauchy–Schwarz gives ∂∂̄ log f = (f·∂∂̄f − |∂f|²)/f² ≥ η*hΘη/f ≥ −‖Θ‖_h, and the bounds on h, its derivatives and its least eigenvalue on ℂ*·S give ‖Θ‖_h ≤ β·FS(X; X′).

*Needs:* Tau Ceti `TauCeti.leviForm_comp_apply`, `TauCeti.leviForm_scalar_comp_apply`, `TauCeti.wirtingerDeriv`, `TauCeti.conjWirtingerDeriv`; Mathlib `ContDiffOn`, `Matrix.PosDef`, `IsCompact.exists_isMinOn`.

**Checks.**

- c = 1 (the identity of M_R(ℂ)): f = |η|² and Lev(log f; z; 1) = FS(η(z); η′(z)) ≥ 0, so β = 0 works.
- N = 2, R = 1, c(y) = |y_1|²/|y|², S = {y : |y| = 1, |y_1|² ≥ 1/2}, X(t) = (1, t), η = 1, |z| ≤ 1: f(t) = 1/(1 + |t|²) and Lev(log f; z; 1) = −1/(1 + |z|²)² = −FS(X(z); X′(z)). So β ≥ 1 is needed: the plausible bound with β = 0 (log f subharmonic) fails.

### 8.6 The adapted metric

**(44)** [step 44] Prove: let φ be a supersolution at level δ. There are an integer e ≥ 0, maps σ_1, …, σ_R : ℂ^N → ℂ^N whose coordinates are homogeneous polynomials of degree e, and an R × R matrix c(y) whose entries are polynomials in the products y_p·conj(y_q), such that for every y ∈ pts with |y| = 1:

- (i) σ_1(y), …, σ_R(y) lie in T_y and span it;
- (ii) c(y) is positive definite;
- (iii) if (y, b_1, …, b_n) is a frame through y with Σ_j |ξ·b_j|² = Σ_(i,k) conj(ξ·σ_i(y))·c_ik(y)·(ξ·σ_k(y)) for every ξ ∈ ℂ^N with ξ·y = 0, then Σ_j ω_(δ,φ)(y; b_j) ≤ n and Gram(y, b_1, …, b_n) ≥ e^(−φ(y)).

The right side of (iii) is a positive definite Hermitian form g* on the dual of 𝒯_y (the ξ with ξ·y = 0, restricted to T_y), and (iii) asks that the images of b_1, …, b_n be orthonormal for the dual metric g on 𝒯_y. (AAC26, AH/HyperbolicCones/Regular.lean, step 44, with the adapted metric of AH/HyperbolicCones/Cone.lean; proof in AH/HolomorphicCurveEstimates/FormHeightHspan.lean.)

Route (T2). Take σ_i from EntireCurvesAndGeneralType §4.3(b)(ii). At y in the unit slice, for a metric g on 𝒯_y with orthonormal basis b, Σ_j ω_(δ,φ)(y; b_j) is the contraction of ω_(δ,φ)(y; ·) with g*, linear in g*, and det_FS(b) = det(FS)·det(g*) in dual bases, with log det concave; so the g* whose orthonormal bases satisfy the two strict inequalities of (a) form an open convex set Γ_y, nonempty because φ is a supersolution at y (the metric making a witness orthonormal), and open in (y, g*) by (f) and continuity. Local choices of c realising points of Γ_y, glued by a partition of unity (convexity), and averaged over y ↦ e^(iθ)y, under which Γ_y does not change, give a continuous phase-invariant c; approximating it uniformly on the compact unit slice by polynomials in y and conj(y) (Stone–Weierstrass) and averaging again over the phase leaves polynomials in the y_p·conj(y_q) and keeps the strict inequalities, which become the inequalities of (iii).

*Needs:* 8.1, (a), (f); EntireCurvesAndGeneralType §§4.3(b)(i) and 4.3(b)(ii); Mathlib `PartitionOfUnity.exists_isSubordinate`, `ContinuousMap.starSubalgebra_topologicalClosure_eq_top_of_separatesPoints`, `Matrix.PosDef`.

**Checks.**

- C = ℂ², K = 0, δ = 0, φ = γ constant: e = 0, σ_1 = e_1, σ_2 = e_2 and c = e^(−γ)·1 work. For |y| = 1 and a frame (y, b_1), the condition of (iii) says that the component of b_1 orthogonal to y has squared length e^(−γ); then ω_(0,γ)(y; b_1) = −2e^(−γ) ≤ 1 and Gram(y, b_1) = e^(−γ).

### 8.7 Boundary frames

**(46)** [step 46] Prove: let φ be a supersolution at level δ. There is A₄₆ such that for every T there is T′ with the following property. For all T-bounded data (X, B, L) with |X| = 1 on 𝕋 there is b = (b_1, …, b_n) ∈ 𝒜_T′((ℂ^N)^n) such that (X(z), b_1(z), …, b_n(z)) is a frame through X(z) for every z ∈ 𝔻̄, and

- on 𝕋: Σ_j ω_(δ,φ)(X; b_j) ≤ n, Σ_j FS(X; b_j) ≤ A₄₆ and e^(−φ(X)) ≤ Gram(X, b_1, …, b_n);
- Σ_j ∫_𝔻 Lev(t ↦ FS(X(t); t·b_j(t)); z; 1) dA(z) ≤ A₄₆·(1 + E(X)).

The order of the quantifiers is part of the statement: A₄₆ depends only on (C, K, δ, φ), and T′ only on these and T. (AAC26, AH/HyperbolicCones/Regular.lean, step 46; proof in AH/FrameWeightBounds/WeightBoundToCone.lean, with DetIdentityBound.lean, BallBound2.lean, SpaceLeAdd.lean and SphereEqAnalyticOnNhd.lean in the same folder.)

Route (T2). Let g be the metric of (44) made scale-invariant along the cone. In the frame (B_1, …, B_n) of 𝒯_X along X, the matrix (g(B_i, B_j)) is real-analytic near 𝕋 and positive definite on 𝕋, so (41) writes it there as U*U with U holomorphic near 𝔻̄ and invertible on 𝔻̄. Then b_j = Σ_i (U⁻¹)_ij·B_i is holomorphic near 𝔻̄, (X, b) is a frame on 𝔻̄, and b is g-orthonormal on 𝕋, where |X| = 1; (44)(iii) gives the first and third conditions on 𝕋, and the second holds because FS(y; ·) is bounded by a multiple of g on the compact unit slice. The interior bound: (45) applied to the dual metric makes log(|X|^(2β)·g*(η)) subharmonic along X for holomorphic η; for η the constant combinations of the dual frame of b, the maximum principle gives Σ_j FS(X; b_j) ≥ |X|^(2β)·tr_g FS(X; ·) on 𝔻 with equality on 𝕋, so the outward normal derivatives on 𝕋 compare the other way; EntireCurvesAndGeneralType §3.1(b), in the form ∫_𝔻 Lev_z u dA = (π/2)·m(∂_r u) for u of class C² near 𝔻̄, converts the integrals into these normal derivatives, and |X| ≤ 1 on 𝔻 (maximum modulus) bounds the right side by A₄₆·(1 + E(X)). This outline does not derive the uniformity of T′ over all T-bounded data, which (41) alone does not give; the development draws it from the interior inequality (AH/FrameWeightBounds/SphereEqAnalyticOnNhd.lean).

*Needs:* 8.1, 8.2(a), (41), (44), (45), 7.1, 7.6(b); EntireCurvesAndGeneralType §§3.1(b) and 4.3(b)(i); Mathlib `Complex.norm_le_of_forall_mem_frontier_norm_le`.

### Examples

- On C = ℂ² with K = 0: the constant supersolutions at each level (8.2, 8.3), the absence of derivative bounds and the envelope condition at level 2 (8.4), and the adapted metric of a constant (8.6).
- (46) for C = ℂ², K = 0, δ = 0, φ = γ constant and the datum X(z) = (1, z)/√2 (with B_1 = (0, 1), |X| = 1 on 𝕋): b_1 = (0, s) with s² = 2e^(−γ) has Gram(X, b_1) = s²/2 = e^(−γ) at every z, FS(X; b_1) = e^(−γ) and ω_(0,γ)(X; b_1) = −2e^(−γ) on 𝕋, and FS(X(z); z·b_1) = 2s²|z|²/(1 + |z|²)², whose Levi form integrates to (π/2)·(its radial derivative at 1) = 0 over 𝔻.
- The conic cone at (1, 0, 0), where constants γ with e^γ > 2 + 5δ are supersolutions at that point (8.2).

### Dependencies

Layer 7 (7.1, 7.6, (41)); EntireCurvesAndGeneralType §§3.1(b), 4.1, 4.2(a), 4.3(b)(i), 4.3(b)(ii), 4.3(b)(iii), 4.3(b)(iv), 4.4, 4.5 and 4.5(d)(i)–(iv); Tau Ceti (Levi form, Wirtinger derivatives, Gram determinants); Mathlib (eigenvalues of Hermitian matrices, the inequality of arithmetic and geometric means, partitions of unity, Stone–Weierstrass).

## Layer 9: Extremal discs

This layer is §9 of the family. At a point with a derivative bound and the envelope condition, the functional J_ε, the Fubini–Study derivative at the centre minus the Green integral minus ε times the energy, is bounded on the discs through the point; it has maximisers, they cost little energy for suitable ε, and they extend continuously to the closed disc.

### 9.1 The functional J_ε

For x ∈ pts, ε > 0 and X ∈ Adm(x) define J_ε(X) = FS(X(0); X′(0)) − I_(δ,φ)(X) − ε·E(X), finite by 7.6(c), and M(ε) = sup{J_ε(X) : X ∈ Adm(x)} ∈ (−∞, +∞]. A maximiser of J_ε through x is an X ∈ Adm(x) with J_ε(Y) ≤ J_ε(X) for every Y ∈ Adm(x); for θ > 0, a θ-near-maximiser of J_ε through x is an X ∈ Adm(x) with J_ε(Y) ≤ J_ε(X) + θ for every Y ∈ Adm(x). (AAC26, AH/HyperbolicCones/Cone.lean, the functional on admissible discs and its maximisers.) Lean: `functionalJ` and `Cone.IsMaximiser`.

- For X ∈ Adm(x) and g holomorphic on 𝔻 without zeros such that gX ∈ Adm(x), FS((gX)(0); (gX)′(0)) = FS(X(0); X′(0)) and I(gX) = I(X) (EntireCurvesAndGeneralType §§4.2(a) and 4.5(d)(ii), with c = g(z) and a = g′(z)); only the energy changes.
- The constant disc X = x has J_ε(X) = 0, so M(ε) ≥ 0; M is nonincreasing in ε, and M(ε′) ≥ M(ε) + (ε − ε′)·E(X) for ε′ < ε and a maximiser X of J_ε.

*Needs:* 7.6(c); EntireCurvesAndGeneralType §§4.2(a) and 4.5(d)(ii).

**Checks.**

- C = ℂ², K = 0, δ = 0, φ = 0, x = e_1: the disc X_R(z) = (1, Rz) has FS(X_R(0); X_R′(0)) = R², I(X_R) = −2·log(1 + R²) and E(X_R) = π·log(1 + R²), so J_ε(X_R) = R² + (2 − επ)·log(1 + R²) → ∞ and M(ε) = ∞ for every ε > 0; no point of ℂ² has a derivative bound (8.4, Checks), which is the hypothesis that (38) needs.

### 9.2 Existence of extremal discs

**(38)** [step 38] Prove: if x ∈ pts has derivative bound D and satisfies the envelope condition at level δ, then for every η > 0 there are ε > 0 and a maximiser X of J_ε through x with ε·(1 + E(X)) ≤ η and I(X) ≤ D. (AAC26, AH/HyperbolicCones/Regular.lean, step 38; proof in AH/HolomorphicCurveEstimates/HlowerEqExistsHXCDistinct.lean.) Lean: `Cone.exists_isMaximiser`.

Route (T1). Let b be the constant of EntireCurvesAndGeneralType §4.5(d)(ii) and A that of the envelope condition.

1. Upper bound: FS(X(0); X′(0)) ≤ D for X ∈ Adm(x) (8.4(c)).
2. Lower bound for I: let X ∈ Adm(x), scaled so that X(0) = x. For r < r′ < 1, X_(r′) ∈ 𝒟(ℂ^N) has values in pts on 𝔻̄, so (37) gives a frame along X_r = (X_(r′))_(r/r′) holomorphic near 𝔻̄; the Jensen identity for φ and for 0 gives I(X_r) = I_(δ,0)(X_r) + m(φ(X_r)) − φ(x) ≥ −A − 2b, and (34) with r → 1 gives I(X) ≥ −A − 2b =: −A₁. So J_ε ≤ D + A₁ on Adm(x) and 0 ≤ M(ε) ≤ D + A₁.
3. Existence: take X_k ∈ Adm(x) with X_k(0) = x, J_ε(X_k) ≥ −1 and J_ε(X_k) → M(ε); then E(X_k) ≤ L = (D + A₁ + 1)/ε. For |a| ≤ r < 1, (33) on B(a, 1 − r) gives |X_k′(a)|/|X_k(a)| ≤ γ(r) = (c(L)·L)^(1/2)/(1 − r), and integration along radii gives e^(−2rγ(r))·|x|² ≤ |X_k|² ≤ e^(2rγ(r))·|x|² on |z| ≤ r. By normal families (EntireCurvesAndGeneralType §3.2(c)(iii), coordinatewise) a subsequence converges locally uniformly on 𝔻, with its derivatives, to a holomorphic Y with no zero, satisfying the equations of the cone, with Y(0) = x and E(Y) ≤ L by Fatou's lemma. FS(x; X_k′(0)) → FS(x; Y′(0)). For the Green integrals split 𝔻 at radius r: on |z| ≤ r the integrands converge and are dominated by b·γ(r)²·G; on r < |z| < 1 they are bounded by (2/π)·log(1/r)·b·|X′|²/|X|², of integral at most (2/π)·b·L·log(1/r) for every X_k and for Y. So I(X_k) → I(Y), and with Fatou's lemma J_ε(Y) ≥ lim J_ε(X_k) = M(ε): Y is a maximiser.
4. Small energy cost: with ε_k = η·2^(−k−1) and maximisers X_k of J_(ε_k), M(ε_(k+1)) ≥ M(ε_k) + (ε_k/2)·E(X_k) (9.1); as M stays in [0, D + A₁], Σ_k ε_k·E(X_k) ≤ 2(D + A₁), so ε_k·E(X_k) ≤ η/2 for some k, and then ε_k·(1 + E(X_k)) ≤ η.
5. As J_ε(X) = M(ε) ≥ 0, I(X) ≤ FS(X(0); X′(0)) − ε·E(X) ≤ D.

*Needs:* 9.1, 7.6(c), (33), (34), (37), 8.4(c), 8.4(d); EntireCurvesAndGeneralType §§3.2(c)(iii), 4.5(d)(i), 4.5(d)(ii) and 4.5(d)(iv); Mathlib `TendstoLocallyUniformlyOn.deriv`, `MeasureTheory.lintegral_liminf_le`, `MeasureTheory.tendsto_integral_of_dominated_convergence`.

**Checks.**

- Without the derivative bound step 1 fails: on ℂ² (9.1, Checks) M(ε) = ∞ for every ε, and no maximiser exists.
- The bookkeeping of step 4: ε_k − ε_(k+1) = ε_k/2, so the inequality of 9.1 gives M(ε_(k+1)) − M(ε_k) ≥ (ε_k/2)·E(X_k); if ε_k·E(X_k) > η/2 for every k the left sides would sum to more than any bound, contradicting M ≤ D + A₁.

### 9.3 Continuity up to the circle

**(39)** [step 39] Prove: if ε > 0 and X is a maximiser of J_ε through x, then X is the restriction to 𝔻 of a map in 𝒟(ℂ^N) with all values on 𝔻̄ in pts. (AAC26, AH/HyperbolicCones/Regular.lean, step 39; proof in AH/AnalyticStepProofs/IsClosedSpace.lean.)

Route (T1). Let F₀ = FS(X(0); X′(0)) and c_φ be the constant of (34). For 1/2 ≤ r < 1, J_ε(X_r) ≤ J_ε(X), FS(X_r(0); X_r′(0)) = r²·F₀ and (34) give ε·E(X; {r < |z| < 1}) = ε·(E(X) − E(X_r)) ≤ (1 − r²)·F₀ + c_φ·E(X)·log(1/r) ≤ ε·κ·(1 − r) with κ = 2(F₀ + c_φ·E(X))/ε. For 2/3 ≤ |a| < 1 the disc B(a, (1 − |a|)/2) lies in {|z| > (3|a| − 1)/2}, so (33) with L = E(X) gives |X′(a)|²/|X(a)|² ≤ μ/(1 − |a|) with μ = 6·c(E(X))·κ. Integrating along radii, log|X| is bounded on 𝔻: 0 < c₁ ≤ |X| ≤ c₂. Then |X′(a)| ≤ c₂·(μ/(1 − |a|))^(1/2) near 𝕋, and joining z, w ∈ 𝔻 by radial segments to the circle of radius 1 − |z − w| and an arc of it gives |X(z) − X(w)| ≤ C′·|z − w|^(1/2). So X is uniformly continuous on 𝔻 and extends continuously to 𝔻̄ with |X| ≥ c₁ and the equations of the cone holding on 𝕋, and ∫_𝔻 |X′|² dA ≤ c₂²·E(X) < ∞.

*Needs:* 9.1, (33), (34), 7.1; Mathlib `UniformContinuousOn`, `uniformly_extend_spec`.

**Checks.**

- The maximising property is needed: in ℂ², X(z) = (1, log(1 − z)) has finite energy (near z = 1, with ρ = |1 − z|, the density is at most 1/(ρ²·(1 + log²ρ)) and ∫ dρ/(ρ·(1 + log²ρ)) < ∞), so X ∈ Adm((1, 0)), but X is unbounded near 1 and does not extend continuously to 𝔻̄. Its logarithmic derivative along the radius to 1 is of order 1/((1 − a)·log(1/(1 − a))), far above the bound (μ/(1 − a))^(1/2) that the route derives for maximisers.

### Examples

- The family X_R(z) = (1, Rz) on ℂ², for which J_ε is unbounded (9.1).
- For the n = 1 local model of 11.2 (Remark), the maximiser z ↦ rz with 1 − r² = 2/λ.

### Dependencies

Layer 7 ((33), (34), (37), 7.1, 7.6); Layer 8 (8.4); EntireCurvesAndGeneralType §§3.2(c)(iii), 4.2(a), 4.5(d)(i), 4.5(d)(ii) and 4.5(d)(iv); Mathlib (Fatou's lemma, dominated convergence, locally uniform limits of holomorphic maps).

## Layer 10: Second variation

This layer is §10 of the family. A disc X carrying T-bounded data is deformed inside the cone along a tangent field V vanishing at the centre; the means over a small circle of parameters of the Green integral and of the energy (after a gauge e^(−ta)) exceed their values at X by at most s² times explicit second-order terms, uniformly in the data, and the gauge a can be chosen so that the energy term is controlled by the Levi form of FS(X; V).

### 10.1 Deformations of a disc and the form Q

Let ρ > 0, T ∈ ℝ, and X, V : ℂ → ℂ^N holomorphic near 𝔻̄. Define a deformation of X along V with bounds (ρ, T) as a map (t, z) ↦ Y_t(z), analytic in (t, z) at every point of {|t| < ρ} × 𝔻̄ with Y_t(z) ∈ pts there, such that there are W ∈ 𝒜_T(ℂ^N) and, for each |t| < ρ, R_t ∈ 𝒜_T(ℂ^N) with Y_t = X + tV + t²W + t³R_t on 𝔻̄, Y_t(0) = X(0) and Y_t′(0) = X′(0) + t·V′(0). For X without zero on 𝔻̄ and V, a holomorphic near 𝔻̄ (a scalar) put p = ⟪X, V⟫/|X|² and

    Q(X, V, a) = ∫_𝔻 (|V′ − a′X − pX′|² − FS(X; V)·|X′|²)/|X|² dA.

(AAC26, AH/HyperbolicCones/Cone.lean, deformations of a framed disc; AH/HyperbolicCones/Regular.lean, the form Q.)

- Gauge invariance: for g holomorphic near 𝔻̄, Q(X, V + gX, a) = Q(X, V, a − g); in particular Q(X, V + λX, a) = Q(X, V, a) for a constant λ.
- Pointwise identity: with F = FS(X; V), w = log|X|² and V^⊥ = V − pX, ∂̄p = ⟪X′, V^⊥⟫/|X|², |∂̄p|² ≤ F·FS(X; X′), and the integrand of Q equals Lev_z F + |∂̄p|² + |∂p − a′|² + 2·Re(∂F·∂̄w) at every point. Route: V′ − a′X − pX′ = (∂p − a′)·X + ∂V^⊥ with ⟪X, ∂V^⊥⟫ = 0 (differentiate ⟪X, V^⊥⟫ = 0) and ∂̄V^⊥ = −(∂̄p)·X; then ∂∂̄|V^⊥|² = |∂V^⊥|² − |∂̄p|²·|X|², and expanding ∂∂̄(|V^⊥|²·e^(−w)) with |∂w|² + ∂∂̄w = |X′|²/|X|² gives the identity.
- Every deformation satisfies ∂_tY_t(z)|_(t=0) = V(z), so V(z) ∈ T_(X(z)) for z ∈ 𝔻̄; and |Y_t − X − tV − t²W| = |t|³·|R_t| ≤ √N·T·|t|³ on 𝔻̄.
- For |t| < ρ/2 and z ∈ 𝔻̄, |∂_tY_t(z) − V(z)| ≤ √N·T·(2 + 4ρ)·|t|. Route: g(t) = t³·R_t(z) = Y_t(z) − X(z) − tV(z) − t²W(z) is holomorphic in t on |t| < ρ with |g(τ)| ≤ √N·T·|τ|³, so the Cauchy estimate on the circle of radius |t| about t, which lies in |τ| ≤ 2|t| < ρ, gives |g′(t)| ≤ √N·T·(2|t|)³/|t| = 8√N·T·|t|² ≤ 4ρ·√N·T·|t|; and ∂_tY_t − V = 2t·W + g′(t) with |W| ≤ √N·T.

*Needs:* 7.1; EntireCurvesAndGeneralType §4.1; Tau Ceti `TauCeti.wirtingerDeriv`, `TauCeti.conjWirtingerDeriv`; Mathlib `Complex.norm_deriv_le_of_forall_mem_sphere_norm_le`.

**Checks.**

- N = 1: FS = 0, p = V/X is holomorphic and Q(X, V, a) = ∫_𝔻 |(V/X)′ − a′|² dA, which vanishes for a = V/X.
- The pointwise identity at X = (1, z), V = (1, 0), a = 0, with s = |z|²: p = 1/(1 + s), F = s/(1 + s)², the left side is (1 − s)/(1 + s)³, and on the right Lev_z F = (1 − 4s + s²)/(1 + s)⁴, |∂̄p|² = |∂p|² = s/(1 + s)⁴ and 2·Re(∂F·∂̄w) = 2s(1 − s)/(1 + s)⁴, of sum (1 − s²)/(1 + s)⁴ = (1 − s)/(1 + s)³.
- The order of the inner product in p matters. For V = g·X with g holomorphic, the stated p is g, and with a = g the integrand of Q vanishes identically (gauge invariance with V = 0). With ⟪V, X⟫/|X|² in place of p one gets conj(g) instead; for X = (1, z) and g(z) = i·z the integrand with a = g becomes |(g − conj(g))·X′|²/|X|² = 4(Re z)²/(1 + |z|²), not 0.

### 10.2 Deformations exist

**(48)** [step 48] Prove: for every T there are ρ > 0 and T′ such that for all T-bounded data (X, B, L) and V ∈ 𝒜_T(ℂ^N) with V(0) = 0 and V(z) ∈ T_(X(z)) for z ∈ 𝔻̄, there is a deformation of X along V with bounds (ρ, T′). (AAC26, AH/HyperbolicCones/Regular.lean, step 48; proof in AH/HyperbolicCones/SpaceField.lean.)

Route (T2). Let Ξ and ρ_Ξ be the map and radius of the uniform charts of EntireCurvesAndGeneralType §4.6(e) (written E there) for the bound N·T (T-bounded data have N·T·‖X‖_∞ ≥ 1, 7.6(b)), and put Y_t(z) = Ξ(X(z), L(z), t·L(z)V(z)), with L(z)V(z) = (L_a(z)·V(z))_a ∈ ℂ^(n+1). As |L_a·V| ≤ N·T², for |t| < ρ = ρ_Ξ/(N·T²) the argument is admissible, so Y is analytic in (t, z) at the points of {|t| < ρ} × 𝔻̄ with values in pts. Y_0 = X. The derivative of v ↦ Ξ(y, L, v) at 0 is tangent at y with L-coordinates the identity, so it is w ↦ Σ_a w_a·F_a (7.6(b)); with w = L(z)V(z) it is V(z), since V(z) ∈ T_(X(z)). At z = 0, V(0) = 0 gives Y_t(0) = X(0), and differentiating Ξ(X(z), L(z), 0) = X(z) gives Y_t′(0) = X′(0) + t·V′(0), V′(0) being tangent at X(0). W = (1/2)·∂_t²Y|_(t=0) and R_t = (Y_t − X − tV − t²W)/t³ are given by Cauchy integrals in t over |t| = ρ/2 (after halving ρ); Ξ is analytic on a neighbourhood of the compact set of admissible (y, L, v), so it and its derivatives are bounded there, which bounds W, R_t and their z-derivatives by multiples of 1 + ‖X′‖_∞ + ‖L′‖_∞ + ‖V′‖_∞ pointwise and so gives T′ depending only on T. The route leaves to the development the bookkeeping of these Cauchy estimates (AH/HyperbolicCones/SpaceField.lean).

*Needs:* 7.1, 7.6(b), 10.1; EntireCurvesAndGeneralType §§4.3(b)(iv) and 4.6(e); Mathlib `AnalyticAt.comp`, `HasFPowerSeriesOnBall`, `Complex.norm_deriv_le_of_forall_mem_sphere_norm_le`.

**Checks.**

- C = ℂ^(n+1): Y_t = X + tV is a deformation with W = 0 and R_t = 0 as long as X + tV has no zero on 𝔻̄, which holds for |t| < 1/(N^(3/2)·T²) since |X| ≥ 1/(NT) and |V| ≤ √N·T.

### 10.3 Second variation of the Green integral

**(49)** [step 49] Prove: for every ρ > 0, T and η > 0 there is s₀ ∈ (0, ρ] such that for every s ∈ (0, s₀), all T-bounded data (X, B, L), V ∈ 𝒜_T(ℂ^N) and deformations Y of X along V with bounds (ρ, T): t ↦ I(Y_t) is integrable on |t| = s and

    m_s(t ↦ I(Y_t)) ≤ I(X) + s²·(m(ω_(δ,φ)(X; V)) + η).

s₀ depends on (C, K, δ, φ), ρ, T and η only. (AAC26, AH/HyperbolicCones/Regular.lean, step 49; proof in AH/LogGeneralType/ToConeHform.lean, with SpaceIdentity.lean and SphereLeAdd.lean in the same folder.)

Route (T1). Near each point (t_0, z_0) of {|t| < ρ} × 𝔻̄, a frame field F = (σ_(i_0), …, σ_(i_n)) of polynomial fields independent at Y_(t_0)(z_0) (EntireCurvesAndGeneralType §4.3(b)(ii)) gives the local potential u(t, z) = Φ_(δ,φ)(Y_t(z), F(Y_t(z))). By EntireCurvesAndGeneralType §4.5(d)(iii) on complex lines through (t_0, z_0) and `TauCeti.leviForm_comp_apply`, the Levi form of u at (t, z) in the direction (α, β) is ω_(δ,φ)(Y_t(z); α·∂_tY_t(z) + β·∂_zY_t(z)). Hence v(t, z) = ω_(δ,φ)(Y_t(z); ∂_tY_t(z)) and ω_(δ,φ)(Y_t(z); ∂_zY_t(z)) are smooth functions on the whole domain, and ∂_z∂̄_z v = ∂_t∂̄_t ω_(δ,φ)(Y_t; ∂_zY_t), both being the mixed fourth derivative of u. Differentiating under the integral sign, t ↦ I(Y_t) is C² with Lev_t I(Y_t) = ∫_𝔻 G·Lev_z v(t, ·) dA = m(v(t, ·)) − v(t, 0) by EntireCurvesAndGeneralType §3.1(b)(i), and v(t, 0) = 0 because Y_t(0) = X(0) does not depend on t. The Green formula on |t| < s, with ∫_(|t|<s) (2/π)·log(s/|t|) dA(t) = s², gives m_s(I(Y_t)) − I(X) ≤ s²·sup_(|t|<s) m(v(t, ·)). Finally v(t, z) ≤ ω_(δ,φ)(X(z); V(z)) + η for |t| < s₀ and z ∈ 𝕋: ω_(δ,φ)(y; V) = H(y)(V) with H continuous on pts (EntireCurvesAndGeneralType §4.5(d)(i)), the points X(z) and Y_t(z) lie in the compact set {y ∈ pts : 1/(2NT) ≤ |y| ≤ 2√N·T} for |t| small, and |∂_tY_t − V| ≤ √N·T·(2 + 4ρ)·|t| for |t| < ρ/2 (10.1), so s₀ ≤ ρ/2 is taken small enough in terms of ρ, T and η.

*Needs:* 7.6(b), 7.6(c), 10.1; EntireCurvesAndGeneralType §§3.1(b), 4.3(b)(ii), 4.5(d)(i) and 4.5(d)(iii); Tau Ceti `TauCeti.leviForm_comp_apply`; Mathlib `hasFDerivAt_integral_of_dominated_of_fderiv_le`, `Real.circleAverage`.

**Checks.**

- C = ℂ², K = 0, δ = 0, φ = 0, X = (1, 0) with B_1 = (0, 1), V = (0, z), Y_t = (1, tz): I(Y_t) = −2·log(1 + |t|²), so m_s(I(Y_t)) = −2·log(1 + s²), I(X) = 0 and m(ω_(0,0)(X; V)) = −2·m(|z|²) = −2. The inequality −2·log(1 + s²) ≤ s²·(−2 + η) holds for s² ≤ η, so s₀ = √η works here; for η = 0 it fails for every s > 0, so η cannot be dropped.

### 10.4 Second variation of the energy

**(50)** [step 50] Prove: for every ρ > 0, T and η > 0 there is s₀ ∈ (0, ρ] such that for every s ∈ (0, s₀), all (X, B, L), V and Y as in (49) and every a : ℂ → ℂ holomorphic near 𝔻̄ with ∫_𝔻 |a′|² dA ≤ T: t ↦ E(e^(−ta)·Y_t) is integrable on |t| = s and

    m_s(t ↦ E(e^(−ta)·Y_t)) ≤ E(X) + s²·(Q(X, V, a) + η).

s₀ depends on the cone, ρ, T and η only. (AAC26, AH/HyperbolicCones/Regular.lean, step 50; proof in AH/HolomorphicCurveEstimates/MaxMulPos.lean.)

Route (T2). The energy density of e^(−ta)·Y_t is f_z(t) = |N_t|²/|Y_t|² with N_t = Y_t′ − t·a′·Y_t = X′ + t(V′ − a′X) + t²(W′ − a′V) + t³(R_t′ − a′W) − t⁴·a′·R_t. Expanding 1/|Y_t|² around 1/|X|², f_z(t) = f_z(0) + 2·Re(t·A₁(z) + t²·A₂(z)) + |t|²·q(z) + r_z(t), where q is the integrand of Q(X, V, a): the coefficient of t·t̄ is |N₁|² − 2·Re(conj(p)·⟪X′, N₁⟫) + |p|²|X′|² + |X′|²·(|p|² − |V|²/|X|²) divided by |X|², with N₁ = V′ − a′X, which is (|N₁ − pX′|² − FS(X; V)·|X′|²)/|X|². The mean over |t| = s of the terms 2·Re(t·A₁ + t²·A₂) vanishes, and |r_z(t)| ≤ C·|t|³·(‖X′‖² + ‖V′‖² + ‖W′‖² + ‖R_t′‖² + |a′|²)(z) for |t| ≤ s₁, with C and s₁ depending on N, ρ and T (sup bounds of 𝒜_T and |X| ≥ 1/(NT)). Integrating over 𝔻 and averaging over |t| = s gives m_s E(e^(−ta)·Y_t) ≤ E(X) + s²·Q(X, V, a) + 5C·T·s³, and s₀ = min(s₁, η/(5CT)). The route leaves to the development the explicit expansion of the remainder (AH/HolomorphicCurveEstimates/MaxMulPos.lean).

*Needs:* 7.1, 7.6(b), 10.1; Mathlib `Real.circleAverage`, `MeasureTheory.integral_mono`.

**Checks.**

- With the data of 10.3, Checks, and a = 0: E(Y_t) = π·log(1 + |t|²), so m_s E(Y_t) = π·log(1 + s²), E(X) = 0 and Q(X, V, 0) = ∫_𝔻 1 dA = π; indeed π·log(1 + s²) ≤ s²·(π + η) for every s.
- N = 1, Y_t = X + tV: the mean over |t| = s of ∫_𝔻 |X′/X + t((V/X)′ − a′) + O(t²)|² is E(X) + s²·Q(X, V, a) + O(s³), as the route says.

### 10.5 The gauge

**(51)** [step 51] Prove: for every N and T there is T′ such that for all X, V ∈ 𝒜_T(ℂ^N) and A ∈ ℝ with T·‖X(z)‖_∞ ≥ 1 for z ∈ 𝔻̄, |X| = 1 and FS(X; V) ≤ A on 𝕋, there is a : ℂ → ℂ holomorphic near 𝔻̄ with ∫_𝔻 |a′|² dA ≤ T′ and

    Q(X, V, a) ≤ ∫_𝔻 Lev_z FS(X; V) dA + 2A·E(X).

(AAC26, AH/HyperbolicCones/Regular.lean, step 51; proof in AH/PlurisubharmonicWeights/ClosedBall.lean.)

Route (T1). Put F = FS(X; V), e = FS(X; X′) = Lev_z w with w = log|X|² (EntireCurvesAndGeneralType §4.2(a)). By the pointwise identity of 10.1, Q(X, V, a) = ∫_𝔻 (Lev_z F + |∂̄p|² + |∂p − a′|² + 2·Re(∂F·∂̄w)) dA. Choice of a: p is real-analytic near 𝔻̄, so (40) gives p = a + conj(b) on 𝕋 with a, b holomorphic near 𝔻̄. Then u = p − a − conj(b) vanishes on 𝕋, ∂u = ∂p − a′ and ∂̄u = ∂̄p − conj(b′); EntireCurvesAndGeneralType §3.1(b)(ii)–(iii) give ∫_𝔻 |∂u|² = ∫_𝔻 |∂̄u|² and ∫_𝔻 ∂̄u·b′ dA = 0, hence ∫_𝔻 |∂p − a′|² = ∫_𝔻 |∂̄p|² − ∫_𝔻 |b′|² ≤ ∫_𝔻 F·e, using |∂̄p|² ≤ F·e. Cross term: |X| = 1 on 𝕋 and the maximum modulus principle give w ≤ 0 on 𝔻 and w = 0 on 𝕋, so ∂̄w = (1/2)·(∂_r w)·z with ∂_r w ≥ 0 on 𝕋; EntireCurvesAndGeneralType §3.1(b)(iii) gives ∫_𝔻 ∂F·∂̄w = (π/2)·m(F·∂_r w) − ∫_𝔻 F·e ≤ A·(π/2)·m(∂_r w) − ∫_𝔻 F·e = A·∫_𝔻 e − ∫_𝔻 F·e, the last step by the same formula for ∂̄w. Adding, Q(X, V, a) ≤ ∫_𝔻 Lev_z F + 2A·∫_𝔻 e ≤ ∫_𝔻 Lev_z F + 2A·E(X), since e ≤ |X′|²/|X|² and A ≥ F ≥ 0 on 𝕋. Bound: ∫_𝔻 |a′|² ≤ 2∫_𝔻 |∂p|² + 2∫_𝔻 |∂p − a′|², and |∂p|, |∂̄p| ≤ C(N, T)·(‖X′‖_∞ + ‖V′‖_∞) since |X| ≥ ‖X‖_∞ ≥ 1/T.

*Needs:* (40), 7.1, 10.1; EntireCurvesAndGeneralType §§3.1(b)(ii), 3.1(b)(iii) and 4.2(a); Mathlib `Complex.norm_le_of_forall_mem_frontier_norm_le`.

**Checks.**

- N = 1: FS = 0 and a = V/X gives Q = 0 ≤ 2A·E(X) for A ≥ 0; for A < 0 no X satisfies the hypothesis (F ≥ 0 on 𝕋).
- X = (1, z)/√2, V = (1, 0) in ℂ², s = |z|²: |X| = 1 on 𝕋, FS(X; V) = 2s/(1 + s)², which is 1/2 on 𝕋, so A = 1/2 is admissible, and p = √2/(1 + s) is the constant 1/√2 on 𝕋, so the route takes a constant a (a′ = 0). Then Q(X, V, a) = ∫_𝔻 2(1 − s)/(1 + s)³ dA = π/2, which the pointwise identity of 10.1 splits as ∫ Lev_z F + ∫ (|∂̄p|² + |∂p|²) + 2·Re ∫ ∂F·∂̄w = 0 + π/3 + π/6; the bound reads π/2 ≤ 0 + 2·(1/2)·π·log 2 ≈ 2.18.

### Examples

- The deformation (1, tz) of the constant disc (1, 0) in ℂ², with its Green-integral and energy means (10.3, 10.4).
- The pointwise identity of 10.1 at X = (1, z), V = (1, 0).

### Dependencies

Layer 7 ((40), 7.1, 7.6); EntireCurvesAndGeneralType §§3.1(b), 4.1, 4.2(a), 4.3(b)(ii), 4.3(b)(iv), 4.5(d)(i), 4.5(d)(iii) and 4.6(e); Tau Ceti (Levi form, Wirtinger derivatives); Mathlib (differentiation under the integral sign, circle averages, maximum modulus).

## Layer 11: The supersolution bound

This layer is §11 of the family. A near-maximiser of J_ε that carries T-bounded data is compared with its second variations along the boundary frame of the supersolution; the Jensen identity and the inequality of arithmetic and geometric means turn the comparison into a lower bound for φ at the centre, and extremal discs give the supersolution bound.

### 11.1 Near-maximisers

**(52)** [step 52] Prove: let δ ≥ 0 and φ a supersolution at level δ. There is A ≥ 0, namely A = (2n + 1)·max(A₄₆, 0) with A₄₆ from (46), such that for all T, ε > 0 and η > 0 there is θ > 0 with the following property: for every x ∈ ℂ^N and all T-bounded data (X, B, L) with X ∈ Adm(x) a θ-near-maximiser of J_ε through x,

    φ(x) ≥ −I(X) − A·ε·(1 + E(X)) − η.

(AAC26, AH/HyperbolicCones/Regular.lean, step 52, with A existential; proof in AH/LogGeneralType/FormHeightMax.lean, with SpaceLeBallLog.lean, CircleAverageLeN.lean and PowLeAdd.lean in the same folder.)

Route (T1). Fix T, ε, η; for n = 0 there is no supersolution on a cone with a point and nothing is to prove.

1. Normalisation: (42) gives X̂ = e^h·X with (X̂, B, L′) T₁-bounded, |X̂| = 1 on 𝕋 and E(X̂) ≤ E(X). FS(X̂(0); X̂′(0)) = FS(X(0); X′(0)) and I(X̂) = I(X) (9.1), so X̂ ∈ Adm(x) is again a θ-near-maximiser, and the conclusion for X̂ gives it for X (A ≥ 0).
2. Boundary frame: (46) gives b = (b_1, …, b_n) ∈ 𝒜_(T₂) with, on 𝕋, Σ_j ω_(δ,φ)(X̂; b_j) ≤ n, Σ_j FS(X̂; b_j) ≤ A₄₆ and e^(−φ(X̂)) ≤ Gram(X̂, b), and Σ_j ∫_𝔻 Lev_z FS(X̂; z·b_j) ≤ A₄₆·(1 + E(X̂)).
3. Choices: V_j(z) = z·b_j(z) lies in 𝒜_(T₃), with V_j(0) = 0, V_j′(0) = b_j(0) and V_j(z) ∈ T_(X̂(z)). (48) gives deformations Y^j of X̂ along V_j with bounds (ρ, T₄); (51), applicable since |X̂| = 1, FS(X̂; V_j) = FS(X̂; b_j) ≤ Σ_i FS(X̂; b_i) ≤ max(A₄₆, 0) on 𝕋 (the terms are ≥ 0) and N·T₁·‖X̂‖_∞ ≥ 1, gives a_j with ∫_𝔻 |a_j′|² ≤ T₅ and Q_j = Q(X̂, V_j, a_j) ≤ ∫_𝔻 Lev_z FS(X̂; V_j) + 2·max(A₄₆, 0)·E(X̂). With T₆ the largest of T₁, …, T₅, choose η′ > 0 with n(1 + ε)η′ ≤ η/2, then s ∈ (0, ρ) below the s₀ of (49) and (50) for (ρ, T₆, η′), and θ = s²·η/(2n). All of these depend only on T, ε, η and (C, K, δ, φ).
4. Comparison: for |t| = s, Z_t = e^(−t·a_j)·Y^j_t ∈ Adm(x), so J_ε(Z_t) ≤ J_ε(X̂) + θ. Average over |t| = s. The centre term: FS(Z_t(0); Z_t′(0)) = FS(X̂(0); X̂′(0) + t·b_j(0)) (9.1), and as FS(X̂(0); ·) is a Hermitian form its mean is FS(X̂(0); X̂′(0)) + s²·FS(X̂(0); b_j(0)). The Green integral: I(Z_t) = I(Y^j_t) (9.1) and (49). The energy: (50). As ω_(δ,φ)(X̂; z·b_j) = ω_(δ,φ)(X̂; b_j) on 𝕋, subtracting J_ε(X̂) and dividing by s² gives FS(X̂(0); b_j(0)) ≤ m(ω_(δ,φ)(X̂; b_j)) + ε·Q_j + (1 + ε)η′ + θ/s².
5. Summing over j with steps 2 and 3: S = Σ_j FS(X̂(0); b_j(0)) ≤ n + ε·(A₄₆·(1 + E) + 2n·max(A₄₆, 0)·E) + η ≤ n + A·ε·(1 + E(X̂)) + η, with E = E(X̂).
6. Jensen: with F = (X̂, b_1, …, b_n), Φ_(0,φ)(X̂, F) = log Gram(X̂, b) − (n + 1)·log|X̂|² + φ(X̂) ≥ 0 on 𝕋 by step 2, so the Jensen identity at level 0 (EntireCurvesAndGeneralType §4.5(d)(iv)) gives I_(0,φ)(X̂) ≥ −log(Gram(X̂(0), b(0))/|X̂(0)|^(2(n+1))) − φ(x), as φ(X̂(0)) = φ(x). As ω_(δ,φ) − ω_(0,φ) = δ·(K + FS) ≥ 0 and G ≥ 0, I(X̂) ≥ I_(0,φ)(X̂).
7. By EntireCurvesAndGeneralType §4.2(a), Gram(X̂(0), b(0))/|X̂(0)|^(2(n+1)) ≤ (S/n)^n, and n·log(S/n) ≤ S − n. Hence φ(x) ≥ n − S − I_(0,φ)(X̂) ≥ −I(X̂) − A·ε·(1 + E(X̂)) − η.

*Needs:* 8.2(a), 9.1, (42), (46), (48), (49), (50), (51), 7.6(b); EntireCurvesAndGeneralType §§4.2(a), 4.4 and 4.5(d)(iv).

**Checks.**

- The sum in step 5: ε·(A₄₆·(1 + E) + 2n·max(A₄₆, 0)·E) ≤ (2n + 1)·max(A₄₆, 0)·ε·(1 + E), since A₄₆ ≤ max(A₄₆, 0) and 0 ≤ E ≤ 1 + E, which is where A = (2n + 1)·max(A₄₆, 0) comes from.
- Step 7 at S = n: (S/n)^n = 1 and n·log(S/n) = 0 = S − n, the equality case of log u ≤ u − 1.

### 11.2 The supersolution bound

**(53)** [step 53] Prove: let δ ≥ 0, φ a supersolution at level δ, and x ∈ pts a point with derivative bound D that satisfies the envelope condition at level δ. Then φ(x) ≥ −D. (AAC26, AH/HyperbolicCones/Regular.lean, step 53; proof in AH/AnalyticStepProofs/LeOfForallPosLeAdd.lean.) Lean: `Cone.supersolution_bound`.

Route (T1). Let A be the constant of (52) and c_φ that of (34); fix η > 0. (38) gives ε > 0 and a maximiser X of J_ε through x with ε·(1 + E(X)) ≤ η/(3(A + 1)) and I(X) ≤ D; by (39), X extends to a map in 𝒟(ℂ^N) with values in pts on 𝔻̄, and (37) gives T with (X_r, B, L) T-bounded for every r ∈ (0, 1) and suitable B, L. Let θ be given by (52) for (T, ε, η/3). For 0 < r < 1, X_r ∈ Adm(x), E(X_r) ≤ E(X) and, by (34), J_ε(X_r) ≥ J_ε(X) − (1 − r²)·FS(X(0); X′(0)) − c_φ·E(X)·log(1/r); take r so close to 1 that this loss is at most min(θ, η/3). Then X_r is a θ-near-maximiser, and (52) gives φ(x) ≥ −I(X_r) − A·ε·(1 + E(X_r)) − η/3 ≥ −I(X) − η ≥ −D − η. As η is arbitrary, φ(x) ≥ −D.

*Needs:* 8.2(a), 8.4(c), 8.4(d), (34), (37), (38), (39), (52).

**Checks.**

- C = ℂ², K = 0, δ = 0: every constant is a supersolution at level 0 (8.2, Checks), so a point with a derivative bound D and the envelope condition at level 0 would force γ ≥ −D for every real γ; consistently, no point of ℂ² has a derivative bound (8.4, Checks).
- The hypotheses enter as follows: the derivative bound in steps 1 and 5 of (38), at the single point x; the envelope condition once, in step 2 of (38); δ ≥ 0 once, in step 6 of (52); the supersolution property only through (46).

Remark (a local model, used in no statement). For n = 1, on 𝔻 with coordinate w, let λ(w) be the Fubini–Study density with λ = λ(0), h_P = 2/(1 − |w|²)² and φ = log(h_P/λ(w)), so that the form ω_(0,φ) is h_P, the borderline case of (e). For f holomorphic near 𝔻̄ into 𝔻 with f(0) = 0, the Green formula gives I(f) = −2·m(log(1 − |f|²)) and J_0(f) ≤ λσ + 2·log(1 − σ) with σ = m(|f|²) ≥ |f′(0)|². For λ > 2 the maximum is attained at f(z) = rz with 1 − r² = 2/λ, where I = 2·log(λ/2), J_0 = λ − 2 + 2·log(2/λ) ≥ 0, the derivative bound at 0 is D = λ, I ≤ D, and φ(0) = log(2/λ) ≥ −λ = −D, as (53) predicts.

### Examples

- ℂ² with K = 0 as a negative control of (53) (11.2, Checks).
- The local model of the Remark of 11.2, where every inequality of the chain can be followed in closed form.

### Dependencies

Layer 7 ((34), (37), (42), 7.6); Layer 8 (8.2(a), 8.4, (46)); Layer 9 ((38), (39), 9.1); Layer 10 ((48)–(51)); EntireCurvesAndGeneralType §§4.2(a), 4.4 and 4.5(d)(iv).

## Downstream consumers

- EntireCurvesAndGeneralTypePartIII, the planned third part of the family (§§12–16: the viscosity Monge–Ampère bound for the infimum of supersolutions, and holomorphic functions with growth bounds on a branched cover), is to use 8.2(a) and 8.2(b) with the notation of 8.1, and (43)(i), (43)(iii) and (43)(iv).
- EntireCurvesAndGeneralTypePartIV, the planned fourth part (§§17–21: the derivative bound from the absence of entire curves and its transport, the envelope condition from sections, the weight at the threshold, and the family's two theorems), is to use 8.2(b), 8.2(e), 8.4(c) and 8.4(d), (43)(i) and (43)(ii), and (53), applied at levels slightly above a threshold.
- Through EntireCurvesAndGeneralTypePartIV, every consumer of the family's two theorems.
- The function theory of Layer 7 is general: (35) and (36) are statements about the closed disc, (41) is the matrix analogue, for real-analytic symbols with a factor invertible on the closed disc, of the Fejér–Riesz factorisation of PositiveDefiniteSequencesAndToeplitzForms §4.1, and (33) is an ε-regularity statement for holomorphic discs in any complex normed space.

## Scope and ownership

This roadmap owns:

- the Dirichlet class 𝒟 and the bounded classes 𝒜_T of maps on the closed disc, the control of the logarithmic derivative by small energy in any complex normed space, the Bezout identities on the closed disc, the conjugation of idempotent matrix functions in 𝒟 to their value at 0, the splitting of real-analytic functions on the circle and the factorisation H = U*U of real-analytic positive definite matrix functions on the circle (Layer 7, 7.1–7.5);
- T-bounded framed discs, admissible discs and the convergence of their Green integrals, dilations of discs, the projector family of a cone, frames along discs and the normalisation to unit length on the circle (Layer 7, 7.6–7.9);
- supersolutions at a level, their infimum, their pointwise reading and stability, the derivative bound and the envelope condition at a point, the lower bound for the Levi form of the logarithm of a Hermitian length along holomorphic curves, the adapted metric and the boundary frames of a supersolution (Layer 8), with the continuity of the projection onto the tangent spaces of a cone (8.1(f)), a property of cones that belongs with EntireCurvesAndGeneralType §4.3 and is stated here in a clause of its own;
- the functional J_ε, its maximisers and their continuity up to the circle (Layer 9);
- deformations of framed discs, the form Q, and the second-variation bounds for the Green integral and the energy with the choice of gauge (Layer 10);
- the near-maximiser inequality and the supersolution bound (Layer 11).

Stated elsewhere and used here, not restated:

- EntireCurvesAndGeneralType, the base of the family: §3.1(b) (the Green formula and the Cauchy–Pompeiu forms on the disc), §3.2(c)(iii) (normal families), §4.1 (cones, points, tangent spaces, frames), §4.2(a) (the Gram inequality, the Levi form of log|·|², FS ≤ |V|²/|y|², and the library clauses: Gram(MB) = |det M|²·Gram(B), FS ≥ 0, FS(cy; cV + ay) = FS(y; V)), §4.3(b) (the geometry of a cone), §4.4 (curvature fields), §4.5 (scale-invariant functions, E, Φ, ω, I and the clauses (d)(i)–(iv), including the Jensen identity) and §4.6(e) (uniform charts).
- BanachAlgebras §3.1 (the disc algebra: its characters are the evaluations at points of the closed disc), in (35).
- BanachAlgebras §2.3 (the similarity of nearby idempotents in a unital Banach algebra by their intertwiner, and of the two ends of a path of idempotents), in (36).
- The Tau Ceti disc algebra, the intertwiner qp + (1 − q)(1 − p) of two idempotents with its relation to p and q, complexification of real-analytic functions, separation of singularities along a compact set, block Toeplitz operators on the Hardy space, and the homogeneous Fubini–Study form with its positivity off the radial line (Exact supplier contracts, below).

Boundaries with neighbours:

- *Idempotents in Banach algebras.* StableHomotopyKTheory §4.29 uses the same conjugation of nearby idempotents inside the route of its theorem on projective modules over function rings and states no separate result. The conjugating element is Tau Ceti's intertwiner, with its algebraic relation; its invertibility under a norm bound and the conjugacy along a path are BanachAlgebras §2.3, in the roadmap of Banach-algebra theory. NoncommutativeGeometry N2, in its proof that the cyclic pairings are invariant under smooth homotopies, conjugates a smooth path of idempotents to its starting point by the solution of a linear differential equation, solvable in every Banach algebra; that argument needs a smooth path, gives no norm criterion and is not stated as a result of its own, while the path of dilations in (36)(ii) is only continuous. OperatorKTheory §1.1 treats self-adjoint projections of C*-algebras: nearby projections are conjugate by a unitary, and the ends of a norm-continuous path of projections are Murray–von Neumann equivalent; its statements concern projections and unitaries, not idempotents of a Banach algebra, and none is used here. Tau Ceti's `TauCeti.isOpen_setOf_isUnit_intertwiner` and `TauCeti.continuousOn_inverse_intertwiner` (`TauCeti/Analysis/Normed/Operator/IdempotentRange.lean`) show, for a continuous family of bounded operators on a Banach space, that the parameters at which the intertwiner with a fixed member is invertible form an open set, on which its inverse is continuous; they concern operator algebras only and give neither the norm criterion nor the conjugacy along a path of BanachAlgebras §2.3.
- *Toeplitz operators.* Block Toeplitz operators with matrix symbols are owned by ToeplitzOperators §2.3 and are in Tau Ceti; (41) uses them in its route and states no Toeplitz theory. PositiveDefiniteSequencesAndToeplitzForms §4.1 owns the scalar Fejér–Riesz theorem and excludes matrix coefficients; (41) is a different statement (real-analytic positive definite matrix functions, a factor holomorphic and invertible on the closed disc) and is owned here.
- *Plurisubharmonicity and Monge–Ampère equations.* SingularHermitianMetricsAndL2Methods owns plurisubharmonic functions and L² estimates; no statement here uses them. The equation (θ_δ + i∂∂̄φ)^n = e^φ·ω_FS^n behind supersolutions enters only the classical reading of 8.2; no roadmap's Monge–Ampère theory is used.
- *The later parts.* The infimum φ_min,δ is defined here (8.2(b)) and nothing is proved about it beyond φ_min,δ < +∞ for n ≥ 1 ((43)(i)); it can be −∞ (8.2, Checks). Its Monge–Ampère bound is outside this roadmap; it is the subject of the family's planned third part, EntireCurvesAndGeneralTypePartIII. The derivative bound and the envelope condition are defined here; their derivation from the absence of entire curves and from sections, and the family's two theorems, are outside this roadmap and are the subject of the planned fourth part, EntireCurvesAndGeneralTypePartIV. No statement here depends on those theorems.

## Exact supplier contracts

### From Mathlib

- Banach algebras and characters: `Ideal.toCharacterSpace` and `Ideal.toCharacterSpace_apply_eq_zero_of_mem` (`Mathlib/Analysis/CStarAlgebra/GelfandDuality.lean`: a maximal ideal of a commutative complex Banach algebra gives a character vanishing on it), `Ideal.exists_le_maximal`, used in 7.3; `Units.oneSub` (`Mathlib/Analysis/SpecificLimits/Normed.lean`: 1 − t is a unit when ‖t‖ < 1, in a complete normed ring), used in (41).
- Complex analysis: `Complex.norm_deriv_le_of_forall_mem_sphere_norm_le` (Cauchy estimate), `DiffContOnCl.circleAverage` (`Mathlib/Analysis/Complex/MeanValue.lean`, mean value property), `Complex.norm_le_of_forall_mem_frontier_norm_le` (`Mathlib/Analysis/Complex/AbsMax.lean`, maximum modulus on bounded sets), `Complex.differentiableOn_compl_singleton_and_continuousAt_iff` (`Mathlib/Analysis/Complex/RemovableSingularity.lean`), `TendstoLocallyUniformlyOn.deriv` (`Mathlib/Analysis/Complex/LocallyUniformLimit.lean`), `isOpen_analyticAt`, `exists_dual_vector` (`Mathlib/Analysis/Normed/Module/HahnBanach.lean`), `Real.circleAverage`; used in Layers 7, 9 and 10.
- Measure and integration: `MeasureTheory.lintegral_liminf_le` (Fatou), `MeasureTheory.tendsto_integral_of_dominated_convergence`, `hasFDerivAt_integral_of_dominated_of_fderiv_le` (differentiation under the integral sign), `integral_comp_polarCoord_symm`, `MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg` (Hölder); used in Layers 7, 9 and 10.
- Matrices and linear algebra: `Matrix.PosDef`, `Matrix.IsHermitian.eigenvalues`, `Matrix.IsHermitian.det_eq_prod_eigenvalues` (`Mathlib/Analysis/Matrix/Spectrum.lean`), `Matrix.adjugate`, `Matrix.mul_adjugate`, `Matrix.gram`, `Real.geom_mean_le_arith_mean_weighted`, `MvPolynomial.pderiv`; used in Layers 7 and 8.
- Topology: `IsCompact.exists_cthickening_subset_open`, `IsCompact.elim_finite_subcover`, `IsCompact.exists_isMinOn`, `IsCompact.uniformContinuousOn_of_continuous`, `uniformly_extend_spec`, `PartitionOfUnity.exists_isSubordinate`, `ContinuousMap.starSubalgebra_topologicalClosure_eq_top_of_separatesPoints` (`Mathlib/Topology/ContinuousMap/StoneWeierstrass.lean`, complex Stone–Weierstrass); used in Layers 7, 8 and 9.

### From Tau Ceti

- `TauCeti.discAlgebra`, `TauCeti.mem_discAlgebra_iff`, `TauCeti.isClosed_discAlgebra` and its completeness instance (`TauCeti/Analysis/Complex/HolomorphicFunctions/DiscAlgebra.lean`): the continuous functions on a closed disc holomorphic inside, a closed subalgebra of the continuous functions with the supremum norm; used in 7.1 and (35).
- `AnalyticOnNhd.exists_complexification_pi` (`TauCeti/Analysis/Analytic/Complexification/Neighborhood.lean`): a real-analytic map on an open subset of ℝ^ι extends to a holomorphic map on an open subset of ℂ^ι whose real points are those of the given set; used in (40) and (41).
- `IsCompact.exists_eqOn_add_tendsto_cocompact` (`TauCeti/Analysis/Complex/SeparationOfSingularities.lean`): for K ⊆ V compact in open, a function holomorphic on V ∖ K is g + h with g holomorphic on V and h holomorphic off K tending to 0 at infinity; used in (40) and (41). `IsCompact.eqOn_zero_of_eqOn_of_tendsto_cocompact` (same file): the decomposition is unique, since g holomorphic on V and h holomorphic off K, tending to 0 at infinity, with g = h on V ∖ K, vanish on V and off K respectively; used in (41).
- `TauCeti.BlockHardySpace`, `TauCeti.blockToeplitz`, `TauCeti.norm_blockToeplitz_le`, `TauCeti.inner_blockToeplitz_apply` (`TauCeti/Analysis/Fourier/Hardy/Block/Basic.lean`, `TauCeti/Analysis/Fourier/Hardy/Block/Toeplitz.lean`): the block Hardy space of ℂ^r-valued functions on the circle and the block Toeplitz operator of an essentially bounded matrix symbol, of norm at most the symbol's; used in (41).
- `TauCeti.leviForm`, `TauCeti.leviForm_comp_apply`, `TauCeti.leviForm_scalar_comp_apply`, `TauCeti.wirtingerDeriv`, `TauCeti.conjWirtingerDeriv` (`TauCeti/Analysis/Complex/LeviForm/Basic.lean`, `TauCeti/Analysis/Complex/Wirtinger/Basic.lean`), as fixed in EntireCurvesAndGeneralType (Conventions): Lev(f; y; v) is the real part of `TauCeti.leviForm f y v v`, which is (D²f(y)(v, v) + D²f(y)(iv, iv))/4 with no smoothness assumption (`TauCeti.re_leviForm_apply`); used in Layers 8 and 10 and in the restated carriers of `Suggested.lean`.
- `TauCeti.intertwiner` and `IsIdempotentElem.intertwiner_mul` (`TauCeti/Algebra/Ring/Idempotent/Pair.lean`): the intertwiner qp + (1 − q)(1 − p) of two elements of a ring, and up = qu when p and q are idempotents; used in 7.4.
- `Matrix.det_gram_sumElim_eq_mul_det_gram_starProjection` (`TauCeti/Analysis/InnerProductSpace/Gram/Projection.lean`): the Gram determinant of (y, V) is |y|² times that of the projections of V off y; used in 8.1.
- `TauCeti.fubiniStudyHermitian` (`TauCeti/Analysis/InnerProductSpace/FubiniStudy.lean`): the homogeneous Fubini–Study Hermitian form at z, (‖z‖²⟪v, w⟫ − ⟪v, z⟫⟪z, w⟫)/(π‖z‖⁴); π times its value on (V, V) at y is FS(y; V) (Conventions); used in the restated carriers of `Suggested.lean`. `TauCeti.fubiniStudyHermitian_apply_self` and `TauCeti.re_fubiniStudyHermitian_apply_self_pos_iff` (same file): its value on (v, v) is ‖Pv‖²/(π‖z‖²), P the orthogonal projection onto the orthogonal complement of z, and for z ≠ 0 it is positive exactly at the v off the line ℂz; used in 8.1.

### From TauCetiRoadmap.EntireCurvesAndGeneralType

- §3.1(b): (i) m(u) − u(0) = ∫_𝔻 G·Lev_z u dA for u of class C² near 𝔻̄; (ii) ∫_𝔻 ∂̄g dA = π·m(z·g) and (iii) ∫_𝔻 ∂g dA = π·m(conj(z)·g) for g of class C¹ near 𝔻̄. Used in (42), (46), (49), (51).
- §3.2(c)(iii): locally bounded sequences of holomorphic functions on an open set, holomorphic from some index on near each point, have locally uniformly convergent subsequences. Used in (38).
- §4.1: a cone of dimension n with its points, tangent spaces and frames, defined by homogeneous equations with c = N − n − 1 independent gradients at each point and a local ideal condition. Used throughout.
- §4.2(a): Gram(y, V_1, …, V_k) ≤ |y|^(2(k+1))·(Σ_j FS(y; V_j)/k)^k, Lev(log|·|²; y; V) = FS(y; V), 0 ≤ FS(y; V) ≤ |V|²/|y|², and FS(cy; cV + ay) = FS(y; V) for c ≠ 0. Used in 7.6, (34), 8.1, (43), 8.4, 9.1, (51), (52).
- §4.3(b): (i) the unit slice of pts is compact; (ii) polynomial fields of one degree span every tangent space; (iii) pts and T_y are invariant under scaling; (iv) T_y has dimension n + 1 and contains y, and every frame spans it. Used in 7.6, 7.8, 8.1, (43), (44), (46), (48), (49).
- §4.4: a curvature field K, continuous on pts, Hermitian positive semidefinite, with K(y)y = 0, K(cy) = |c|⁻²K(y), and Lev(log Gram(B(t)); z; 1) = K(X(z))(X′(z)) along analytic framed curves. Used in (43), 8.4, (52).
- §4.5: E, Φ_(δ,φ), ω_(δ,φ) and I_(δ,φ); (d)(i) ω_(δ,φ)(y; ·) is a Hermitian form H(y) continuous in y ∈ pts; (d)(ii) a constant b with |φ| ≤ b, |ω_(δ,φ)(y; V)| ≤ b·FS(y; V) and |Lev(φ; y; V)| ≤ b·FS(y; V) on pts, and ω_(δ,φ)(cy; cV + ay) = ω_(δ,φ)(y; V); (d)(iii) Lev(t ↦ Φ_(δ,φ)(X(t), B(t)); z; 1) = ω_(δ,φ)(X(z); X′(z)) along analytic framed curves; (d)(iv) the Jensen identity I_(δ,φ)(X) = m(Φ_(δ,φ)(X, B)) − Φ_(δ,φ)(X(0), B(0)) for X, B analytic near 𝔻̄ with B(z) a frame at X(z) on 𝔻̄. Used in Layers 7–11.
- §4.6(e): for every T > 0, uniform charts E(y, L, v) with radius ρ, analytic at every admissible (y, L, v), with values in pts, E(y, L, 0) = y and L_a·(E(y, L, v) − y) = v_a. Used in (48).

### From TauCetiRoadmap.BanachAlgebras

- §3.1: the disc algebra, with the supremum norm on the closed unit disc and holomorphy inside; its characters are the evaluations at points of the closed disc. Used in (35).
- §2.3: in a unital complex Banach algebra, (a) idempotents p, q with ‖(p − q)(2p − 1)‖ < 1 have an invertible intertwiner u = qp + (1 − q)(1 − p), so q = upu⁻¹, since up = qu; (b) the two ends of a continuous path t ↦ p_t, t ∈ [0, 1], of idempotents satisfy p_1·u = u·p_0 for an element u of the subalgebra generated by the p_t that is invertible in the algebra, namely the product of the intertwiners of successive points of a fine enough partition of [0, 1]. Used in (36).

## References

- [AAC26] Levent Alpöge (original release); Andrew V. Sutherland (readable edition), *Readable edition of the Alpöge–Anonymous–Claude Lean proofs*, project 04-bombieri-lang-heights-hypersurfaces, 2026, GitHub repository AndrewVSutherland/alpoge-anon-claude at commit 91ea0fd, Apache-2.0. A machine-written Lean development over Mathlib, unrefereed; cited by file and by the step numbering of AH/AnalyticStepProofs/BirationalData.lean for definitions, statements and proof routes in Layers 7–11.
