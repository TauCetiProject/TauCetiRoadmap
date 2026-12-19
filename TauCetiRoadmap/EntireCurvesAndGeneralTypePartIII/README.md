# Roadmap: entire curves and general type, part III

**Summary.** This roadmap is the third of four parts whose goal is one theorem and its variant: a projective variety over a field with an embedding in ℂ whose punctured complex cone carries no entire curve has function field of general type, and so does one whose punctured cone is hyperbolic modulo the zero set of a homogeneous form not vanishing on the variety. This part turns the supersolutions of the second part into many holomorphic functions with growth bounds on a branched cover of ℂ^n. Its objects are real functions of class P on open subsets of ℂ^n (upper semicontinuous and locally bounded below); the lower bound det ≥ c for the complex Monge–Ampère determinant, at a point and in the viscosity sense; plurisubharmonic functions in disc form and in viscosity form; weighted L² estimates for ∂̄; peak functions and the bump property of a weight; and functions on the points of a branched cover that are holomorphic along its branches.

The headline theorems:

- *The two forms of plurisubharmonicity agree.* For a function w of class P on an open set Ω ⊆ ℂ^n, w(y) is at most the mean of w over the circle y + ζv, |ζ| = 1, whenever the closed disc y + ζv, |ζ| ≤ 1, lies in Ω, exactly when the Levi form of every smooth ψ is nonnegative at every point y ∈ Ω where w − ψ has a local maximum.
- *The viscosity bound of the envelope.* Let (C, K) be a smooth cone of dimension n ≥ 1 with a curvature field and δ real; let χ and g be holomorphic on an open U ⊆ ℂ^n with F_χ(t) = (χ(t), ∂_1χ(t), …, ∂_nχ(t)) a frame through χ(t) and g(t) ≠ 0 for t ∈ U, and suppose that each t ∈ U has a D such that every supersolution at level δ is at least −D at χ(s) for all s near t. Then the infimum of the supersolutions is finite on χ(U), and the weight Φ_(δ,φ)(χ, F_χ) − (1 + δ)·log|g|², with φ that infimum, is of class P on U and satisfies det ≥ c in the viscosity sense on a polydisc about each point of U, for some c > 0.
- *The bump property.* Let n ≥ 1 and let w be of class P and bounded on a polydisc B ⊆ ℂ^n, with det ≥ c > 0 in the viscosity sense on B. For every C ≥ 0 there is τ ∈ (0, 1] such that for all large m there are at least C·τ·m^n smooth functions g on ℂ^n with pairwise disjoint compact supports in B, each supported in the closed polydisc of radius (τm)^(−1/2) about a point of B, with C·∫_B |∂̄g|²·e^(−mw) < τm·∫_B |g|²·e^(−mw).
- *Polynomials with growth bounds.* Let Z = (P, Δ) be branched-cover data in n ≥ 1 variables, X = (Δ^e, X_1, …, X_N) polynomials, a ≥ 0, b ∈ ℕ, and w a weight with local determinant bounds along the branches and w ≤ A + a·log(1 + |ξ|²) − b·log|X/Δ^e|² on the points of Z. For every C ≥ 0 there are τ ∈ (0, 1] and E such that for all large m there are at least C·τ·m^n polynomials S ∈ ℂ[ξ][t], linearly independent over ℂ and of t-degree below that of P, each with a constant B_S such that |S|²·|X/Δ^e|^(2bm) ≤ B_S·(1 + |ξ|²)^(⌈m(a+τ)⌉+E) on the points of Z.

EntireCurvesAndGeneralType, the first part, supplies the disc formulas, pseudoconvex open sets, smooth cones with frames and the forms ω_(δ,φ), and branched-cover data with their branches and a pseudoconvex neighbourhood carrying a holomorphic root. EntireCurvesAndGeneralTypePartII supplies supersolutions at a level, their infimum and their stability. SingularHermitianMetricsAndL2Methods supplies plurisubharmonic functions with values in [−∞, ∞), their regularisation, Skoda's uniform integrability and Hörmander's estimate with the datum measured by the Levi form. Tau Ceti supplies the Levi form, Weyl's lemma, harmonic extension on balls, the Morse–Sard theorem and the Riemann extension theorem. The fourth part of the family uses the viscosity bound of the envelope and the polynomials with growth bounds to prove the family's two theorems, which lie outside this roadmap.

## How to read the build

Below, Layer 12 defines the determinant bounds, reads them through the Levi matrix and proves the viscosity bound of the envelope of supersolutions on a cone; Layer 13 develops plurisubharmonic functions in disc and viscosity form, circled mollifiers and the second-order control of mollifications; Layer 14 proves the L² estimates for ∂̄; Layer 15 builds peak functions and proves the bump property; Layer 16 turns the bump property into holomorphic functions and polynomials on a branched cover. The scope, the supplier contracts and the references follow the layers.

## Conventions

- **Numbering.** The four parts are numbered continuously: Layer k of this roadmap is §k of the family (k = 12, …, 16), after the Layers 1–6 of EntireCurvesAndGeneralType and 7–11 of EntireCurvesAndGeneralTypePartII. Each statement carries, in bold, the label by which the other parts cite it: a clause letter of its layer ((a), (b), …) or the number of the step of the source development it states ((4), …, (29), (54), …, (58)); the step numbers are unique in the family, so (58) names one statement. The section numbers k.n organise the layers by their mathematics. The clause letters (a)–(e) of Layer 12, (a)–(c) of Layer 13 and (a)–(c) of Layer 16 are the family's; 13.1(d), 13.1(e), 14.4(a) and 15.4(a) are this roadmap's own.
- **Points and norms.** As in EntireCurvesAndGeneralType (Conventions): points and vectors of ℂ^n and ℂ^N live in `EuclideanSpace ℂ (Fin n)`, ⟪u, v⟫ = Σ_i conj(u_i)·v_i is conjugate-linear in the first argument, |v| is the Euclidean norm, ‖v‖_∞ = max_i |v_i|, and B(y, s) = {z : ‖z − y‖_∞ < s} is the open polydisc (`polydisc`), B̄(y, s) the closed one. A Euclidean ball is written B_e(y, s). λ is Lebesgue measure on ℂ^n = ℝ^(2n): the volume of `EuclideanSpace ℂ (Fin n)` as a real inner product space (Mathlib `measureSpaceOfInnerProductSpace`), which gives the parallelepiped of every real orthonormal basis, such as (e_1, i·e_1, …, e_n, i·e_n), measure 1 (`OrthonormalBasis.volume_parallelepiped`), so λ(B(y, s)) = (πs²)^n; the product of the Lebesgue measures of the coordinates, the measure of the development's carrier `Fin n → ℂ` (whose norm is ‖·‖_∞), gives the same unit cube measure 1 and so is the same measure. Witness: for v = (1, i) ∈ ℂ², |v|² = 2 and ‖v‖_∞ = 1.
- **Derivatives.** For a complex normed space E, f : E → ℝ and y, v ∈ E, Lev(f; y; v) is the real part of `TauCeti.leviForm f y v v`, equal to (D²f(y)(v, v) + D²f(y)(iv, iv))/4 for f of class C² near y; on ℂ, Lev(u; z; 1) = Δu(z)/4. For g : ℂ^n → ℂ, ∂g(y)(v) = `TauCeti.wirtingerDeriv g y v` and ∂̄g(y)(v) = `TauCeti.conjWirtingerDeriv g y v` are (Dg(y)v ∓ i·Dg(y)(iv))/2; ∂̄g(y) is conjugate-linear in v, ∂_jg = ∂g(·)(e_j), ∂̄_jg = ∂̄g(·)(e_j), and |∂̄g(y)|² = Σ_j |∂̄_jg(y)|². The Levi matrix of f at y is the Hermitian matrix H with Lev(f; y; v) = ⟪v, Hv⟫, H_kj = ∂_j∂̄_kf(y) (`TauCeti.toMatrix₂_leviForm`), and tr Lev f(y) = Σ_j Lev(f; y; e_j) = Δf(y)/4. Witness: for g(z) = conj(z) on ℂ, ∂̄g(y)(v) = conj(v), ∂g = 0, and for f = |z|², Lev(f; y; v) = |v|², tr Lev f = n. "Smooth" means C^∞; a test function is a smooth ψ : ℂ^n → ℝ (or E → ℝ).
- **Discs and means.** 𝔻 is the open unit disc, 𝕋 the unit circle, m(u) = `Real.circleAverage u 0 1` and G(z) = (2/π)·log(1/|z|), so ∫_𝔻 G dA = 1. The Green formula of EntireCurvesAndGeneralType §3.1(b)(i) reads m(u) − u(0) = ∫_𝔻 G·Lev(u; z; 1) dA.
- **Integrals.** A weighted integral ∫_Ω f·e^(−w) of f ≥ 0 is the lower Lebesgue integral of `ENNReal.ofReal (f·exp(−w))` over Ω (Mathlib `MeasureTheory.lintegral`), with values in [0, ∞]; it needs no measurability. Lebesgue measure of an arbitrary set is its outer measure. A mollification w_s (13.4) is a Bochner integral, used only where w is bounded and Borel. Witness: ∫_ℂ e^(−|z|²) dλ = π.
- **Cones and supersolutions.** (C, K) is a cone of dimension n in ℂ^N with a curvature field (EntireCurvesAndGeneralType §§4.1 and 4.4); pts, T_y, frames, F_χ(t) = (χ(t), ∂_1χ(t), …, ∂_nχ(t)), Gram, FS, scale-invariant functions, Φ_(δ,φ) and ω_(δ,φ) are those of EntireCurvesAndGeneralType §§4.1, 4.2 and 4.5, and FS carries no factor 1/π. Supersolutions at level δ, at a point and on the cone, and their infimum φ_min,δ ∈ [−∞, +∞] are those of EntireCurvesAndGeneralTypePartII §8.2. The formula for Φ_(δ,φ)(y, B) is used for any real function φ.
- **Branched covers.** Z = (P, Δ) is branched-cover data in n variables (EntireCurvesAndGeneralType §6.1), with points Z.pts, the radii ρ_a and the values S/Δ^e. A branch is written (U, β), where EntireCurvesAndGeneralType writes (U, τ); τ is the parameter of the bump property. For h : ℂ^n × ℂ → ℂ, h∘β is ξ ↦ h(ξ, β(ξ)); likewise for weights. ℓ(ξ) = log(1 + |ξ|²).
- **Formal statements.** `Suggested.lean` states the four headline theorems of the Summary, (4), (58), (21) and (29), and the peak functions with Gaussian decay (19), the L² step on which the bump property (21) rests, each with the definitions of this roadmap it needs: class P (`IsClassP`), the bound det ≥ c at a point and in the viscosity sense (`DetGeAt`, `DetGeViscosity`), the two forms of plurisubharmonicity (`IsPshDisc`, `IsPshViscosity`), the bump property (`HasBumpProperty`, with |∂̄g|² as `dbarNormSq`), local determinant bounds along the branches (`BranchedCoverData.HasLocalDetBounds`), the weight of (58) (`Cone.envelopeWeight`) and the polydisc. A roadmap's Lean file cannot import another's, so it restates, with real bodies, the carriers of the earlier parts that these statements use: from EntireCurvesAndGeneralType §§4.1–4.5 the cones `Cone` with their points `Cone.pts`, tangent vectors `Cone.IsTangent` and frames `Cone.IsFrame` (a frame at y there is a family of n + 1 independent tangent vectors at y ∈ pts), the family F_χ (`frameOf`), the Fubini–Study length `fsLength`, Gram determinants `gramDet`, the Levi form `lev`, the Hermitian form `hermForm` of a matrix, curvature fields `Cone.IsCurvatureField`, scale-invariant functions `IsScaleInvariant`, and the forms `omega` (ω_(δ,φ)) and `potential` (Φ_(δ,φ)); from EntireCurvesAndGeneralTypePartII §8.2 supersolutions `Cone.IsSupersolutionAt`, `Cone.IsSupersolution` and their infimum `Cone.phiMin`, with values in [−∞, +∞]; from EntireCurvesAndGeneralType §6.1 branched-cover data `BranchedCoverData` with the values `evalAt` of polynomials, the points `BranchedCoverData.pts`, branches `BranchedCoverData.IsBranch` and |X/Δ^e|² (`BranchedCoverData.quotNormSq`). The other statements of this roadmap are steps toward these five and stay in this README.
- **Partial objects.** Logarithms of Gram determinants, φ_min,δ where it is infinite, ratios and integrals are asserted only under the hypotheses that make them defined; a formalisation may give junk values elsewhere and no statement depends on them. Lev of a function at a point where it is not twice differentiable is Tau Ceti's junk value and is used by no statement: the determinant condition at a point is applied to functions of class C² there.
- **Route status.** As in EntireCurvesAndGeneralType: T1, the route written is complete from Mathlib, Tau Ceti, the cited sections of other roadmaps and earlier statements; T2, the statement is exact and an outline of a route is given, and where the outline leaves a computation or a uniformity to be organised the detailed proof the roadmap points to is the source development's at the file named.
- **Sources.** AAC26 is the readable edition of the Alpöge–Anonymous–Claude Lean development; files are cited relative to its folder projects/04-bombieri-lang-heights-hypersurfaces/src/, with AH = P/ArithmeticHyperbolicity, and "step k" is the k-th field of the structure in AH/AnalyticStepProofs/BirationalData.lean. Files and steps locate the material; apart from the notation pts, the restated structure `Cone` (with `Cone.pts` and its fields for the equations and the smoothness condition) and the field of `BranchedCoverData` saying that P is monic, whose names are the development's, none of the development's identifiers is used as a mathematical name.

## Layer 12: Monge–Ampère bounds in the viscosity sense and the envelope of supersolutions

This layer is §12 of the family. It defines the lower bound det ≥ c for the complex Monge–Ampère determinant, at a point and in the viscosity sense, reads it through the Levi matrix, and proves that the infimum of the supersolutions of EntireCurvesAndGeneralTypePartII, read in a holomorphic chart of the cone, satisfies such a bound. The envelope needs three constructions on the cone first: level sets made regular by a small constant, smooth minima of supersolutions, and the bump below a scale-invariant function.

### 12.1 Functions of class P and determinant bounds

**(a)** Let E be a topological space (in this roadmap, a complex normed space) and Ω ⊆ E. Define: w : E → ℝ is of class P on Ω if w is upper semicontinuous on Ω (Mathlib `UpperSemicontinuousOn`) and every y ∈ Ω has b ∈ ℝ with w ≥ b on a neighbourhood of y. (AAC26, AH/HolomorphicPeakFunctions/Space.lean, the class of upper semicontinuous functions locally bounded below.) Lean: `IsClassP`.

- Class P on Ω is kept by sums, by multiples c·w with c ≥ 0, by finite maxima and minima, and by restriction to subsets; if g : E′ → E is continuous with g(Ω′) ⊆ Ω, then w∘g is of class P on Ω′.
- If Ω is open and K ⊆ Ω is compact, a function of class P on Ω is bounded on K: above by upper semicontinuity (Mathlib `UpperSemicontinuousOn.exists_isMaxOn`), below by a finite cover of K by the neighbourhoods of the definition. Its restriction to Ω is Borel measurable.

**(b)** For n ≥ 0, c ∈ ℝ, f : ℂ^n → ℝ and y ∈ ℂ^n, define: f satisfies det ≥ c at y if

    Σ_j Lev(f; y; M_j) ≥ n   for every M ∈ M_n(ℂ) with c·|det M|² > 1,

where M_j ∈ ℂ^n is the j-th row of M. (AAC26, Space.lean, the determinant condition at a point.) Lean: `DetGeAt`.

- For c ≤ 0 no matrix qualifies, and every f satisfies det ≥ c at y; for n = 0 the only matrix has determinant 1 and the sum is empty, so the condition holds.
- det ≥ c at y implies det ≥ c′ at y for c′ ≤ c. The condition involves f only through its Levi form at y; for f of class C² near y it is a condition on the Levi matrix (12.2(d)).

**(c)** For Ω ⊆ ℂ^n and c ∈ ℝ, define: w : ℂ^n → ℝ satisfies det ≥ c in the viscosity sense on Ω if every test function ψ such that w − ψ has a local maximum at a point y ∈ Ω satisfies det ≥ c at y. (AAC26, Space.lean, the viscosity form of the determinant condition.) Lean: `DetGeViscosity`.

- Test functions touch w from above: this is the subsolution side of the equation det(Lev w) = c. The condition passes to subsets of Ω and to c′ ≤ c, and it holds on a union of open sets on each of which it holds.
- On an open Ω, read as an open subset of ℝ^(2n), the condition says that w is a viscosity subsolution on Ω, in the sense of FiniteDifferenceStabilityAndMethodOfLines §8.1, of the operator F_c that takes the value 0 at a real Hessian X when the form v ↦ (X(v, v) + X(iv, iv))/4 satisfies the condition of (b) and the value 1 otherwise. F_c is degenerate elliptic (nonincreasing in X): enlarging X enlarges every sum of (b). A local maximum relative to an open Ω is a local maximum, so the two definitions agree; viscosity sub- and supersolutions of general second-order equations are that roadmap's, and this layer owns the particular condition det ≥ c.
- For w of class C² on an open Ω, w satisfies det ≥ c in the viscosity sense on Ω exactly when it satisfies det ≥ c at every point of Ω. If w − ψ has a local maximum at y, the second-order condition at a maximum gives Lev(ψ; y; v) ≥ Lev(w; y; v) for every v, so the sums of the definition only increase. Conversely, ψ = (the second-order Taylor polynomial of w at y) + ε·|z − y|² is a test function with w − ψ maximal at y and Σ_j Lev(ψ; y; M_j) = Σ_j Lev(w; y; M_j) + ε·Σ_j |M_j|²; let ε → 0.

*Needs:* FiniteDifferenceStabilityAndMethodOfLines §8.1; Tau Ceti `TauCeti.leviForm`, `TauCeti.re_leviForm_apply`; Mathlib `UpperSemicontinuousOn`, `UpperSemicontinuousOn.exists_isMaxOn`, `IsLocalMax`, `Matrix.det`.

**Checks.**

- n = 1 and c > 0: the matrices are the numbers m with |m|² > 1/c, and |m|²·Lev(f; y; 1) ≥ 1 for all of them says Lev(f; y; 1) ≥ c, that is Δf(y) ≥ 4c.
- The side of contact. Let w(z) = |z| on ℂ and c > 0. Off 0, w is smooth with Lev(w; z; 1) = Δ|z|/4 = 1/(4|z|), so the pointwise condition holds exactly where |z| ≤ 1/(4c); at 0 no test function touches w from above, since ψ ≥ |z| near 0 with ψ(0) = 0 would force Dψ(0)(x) ≥ |x| and Dψ(0)(−x) ≥ |x|. So w satisfies det ≥ c in the viscosity sense on B(0, 1/(4c)). With test functions touching from below, ψ = 0 would touch at 0 with Lev = 0 < c, and the same w would be rejected.

### 12.2 The matrix reading

**(d)** Prove:

- (i) let n ≥ 1, c > 0 and W a Hermitian n × n matrix. Then tr(M*WM) ≥ n for every M ∈ M_n(ℂ) with c·|det M|² > 1 exactly when W is positive semidefinite and det W ≥ c;
- (ii) consequently, for n ≥ 1, c > 0 and f of class C² near y, f satisfies det ≥ c at y exactly when the Levi matrix H of f at y is positive semidefinite with det H ≥ c.

(AAC26, Space.lean, the determinant condition at a point. The lemma (i) is the argument inside the route of EntireCurvesAndGeneralTypePartII §8.2(e), which states it for the form ω_(δ,φ) on 𝒯_y and not as a lemma; it is stated once here.)

Route (T1). (ii) from (i): Σ_j Lev(f; y; M_j) = Σ_j ⟪M_j, HM_j⟫ = tr(N*HN) with N = Mᵀ, whose columns are the rows of M, and |det N| = |det M|; transposition is a bijection of M_n(ℂ). (i), "if": for c·|det M|² > 1, M*WM is positive semidefinite with det(M*WM) = |det M|²·det W > 1, so by the inequality of arithmetic and geometric means on its eigenvalues tr(M*WM) ≥ n·det(M*WM)^(1/n) > n. "Only if", in three cases. If ⟪e, We⟫ < 0 for a unit vector e, complete it to an orthonormal basis (e, u_2, …, u_n) and take M with columns t·e, u_2, …, u_n: |det M|² = t² and tr(M*WM) = t²·⟪e, We⟫ + Σ_(j≥2) ⟪u_j, Wu_j⟫ → −∞ as t → ∞. If W is positive definite with det W < c, take in an orthonormal eigenbasis (eigenvalues λ_j) the columns μ_j·u_j with μ_j² = κ/λ_j: tr(M*WM) = nκ and |det M|² = κ^n/det W, and any κ with (det W/c)^(1/n) < κ < 1 gives a witness. If W ≥ 0 has an eigenvalue λ_1 = 0, take μ_j = s for j ≥ 2 with s²·Σ_(j≥2) λ_j < n and μ_1 large: tr(M*WM) = s²·Σ_(j≥2) λ_j < n while |det M|² = μ_1²·s^(2(n−1)) → ∞.

*Needs:* 12.1(b); Tau Ceti `TauCeti.toMatrix₂_leviForm`; Mathlib `Matrix.IsHermitian.eigenvalues`, `Matrix.IsHermitian.det_eq_prod_eigenvalues`, `Matrix.PosSemidef`, `Real.geom_mean_le_arith_mean_weighted`.

**Checks.**

- n = 2, c = 1, W = diag(2, 1/4): W ≥ 0 and tr W = 9/4 ≥ 2, but det W = 1/2 < 1. M = diag(μ_1, μ_2) with μ_1² = 0.4 and μ_2² = 3.2 has |det M|² = 1.28 > 1 and tr(M*WM) = 0.8 + 0.8 = 1.6 < 2, as (i) predicts; a reading by the trace alone would accept W.
- W = I_n, c = 1: tr(M*M) = Σ_j σ_j² over the singular values, at least n·|det M|^(2/n) > n when |det M|² > 1, and indeed det I_n = 1.
- (i) needs c > 0: for c = 0 no M qualifies, so the left side holds for every W, W = −I_n included.

### 12.3 The envelope of supersolutions

**(e)** Prove: let n ≥ 1. Then φ_min,δ is upper semicontinuous on ℂ^N ∖ {0} as a function with values in [−∞, +∞). By EntireCurvesAndGeneralTypePartII §8.2(b), φ_min,δ(ay) = φ_min,δ(y) for a ≠ 0, and by (43)(i) of EntireCurvesAndGeneralTypePartII §8.3, φ_min,δ < +∞. (AAC26, AH/HyperbolicCones/Cone.lean, the infimum of supersolutions, taken there in ℝ with the value 0 where it is not finite, a value no statement uses; its semicontinuity enters the proof of step 58, AH/AnalyticStepProofs/SpaceField.lean.)

Route (T1). Every supersolution at level δ is smooth, hence continuous, on ℂ^N ∖ {0}, and an infimum of continuous functions is upper semicontinuous. The value +∞ does not occur: by (43)(i) of EntireCurvesAndGeneralTypePartII §8.3 some constant is a supersolution at level δ, and φ_min,δ is at most that constant.

*Needs:* EntireCurvesAndGeneralTypePartII §§8.2(a), 8.2(b) and 8.3; Mathlib `upperSemicontinuousOn_iInf`.

**Checks.**

- C = ℂ², K = 0, δ = 0: every constant is a supersolution at level 0 (EntireCurvesAndGeneralTypePartII §8.2, Checks: a constant γ is one exactly when δ < 2 + e^γ), so φ_min,0 ≡ −∞, which is upper semicontinuous; the bound φ_min,δ > −∞ in (58)(i) comes from its lower-bound hypothesis, not from (e), which gives only φ_min,δ < +∞.

### 12.4 Regular zero sets on a cone

**(54)** [step 54] Prove: let C be a cone of any dimension n, f : ℂ^N → ℝ scale-invariant and η > 0. There is a scale-invariant g with |g(y)| ≤ η and |Lev(g; y; V)| ≤ η·FS(y; V) for all y ≠ 0 and V ∈ ℂ^N, such that every y ∈ pts with f(y) + g(y) = 0 has a V ∈ T_y with D(f + g)(y)V ≠ 0, D the real derivative. A constant g works. (AAC26, AH/HyperbolicCones/Brody.lean, step 54; proof in AH/HyperbolicCones/Shift.lean.)

Route (T1). Let S = {y ∈ pts : |y| = 1}, compact by EntireCurvesAndGeneralType §4.3(b)(i). At each y ∈ S choose a frame through y (EntireCurvesAndGeneralType §4.3(b)(iv)) and, by EntireCurvesAndGeneralType §4.3(b)(v), χ_y : ℂ^n → ℂ^N analytic at 0 with F_(χ_y)(t) a frame through χ_y(t) for t in an open W_y ∋ 0; by EntireCurvesAndGeneralType §4.3(b)(vi), every point of pts near y is a·χ_y(t) with t ∈ W_y and a ∈ ℂ. By compactness finitely many y_1, …, y_q serve, every point of pts being a multiple of a point near some y_i. The maps f∘χ_(y_i) : W_(y_i) → ℝ are smooth, so by the Morse–Sard theorem their critical values form a null set (`TauCeti.addHaar_image_criticalPoints_eq_zero`, with E = ℂ^n of real dimension 2n and F = ℝ). Choose c ∈ [−η, η] with −c outside the union of these q null sets (x ↦ −x sends null sets to null sets) and put g = c, which is scale-invariant with Lev(g) = 0. If y′ ∈ pts has f(y′) = −c, write y′ = a·χ_(y_i)(t); then f(χ_(y_i)(t)) = −c by scale invariance, so t is not critical and some u ∈ ℂ^n has D f(χ_(y_i)(t))(V) ≠ 0 for V = Σ_j u_j·∂_jχ_(y_i)(t) ∈ T_(χ_(y_i)(t)). Differentiating f(az) = f(z) gives Df(y′)(aV) = Df(χ_(y_i)(t))(V), and aV ∈ T_(y′) by EntireCurvesAndGeneralType §4.3(b)(iii). For n = 0 every point of W_(y_i) is critical, the critical values are the q values f(y_i), and the conclusion says that f + c has no zero on pts.

*Needs:* EntireCurvesAndGeneralType §§4.3(b)(i), 4.3(b)(iii), 4.3(b)(iv), 4.3(b)(v), 4.3(b)(vi) and 4.5; Tau Ceti `TauCeti.addHaar_image_criticalPoints_eq_zero`; Mathlib `IsCompact.elim_nhds_subcover`.

**Checks.**

- C = ℂ², f(y) = |y_1|²/|y|²: f maps pts onto [0, 1], and Df(y) vanishes on T_y = ℂ² exactly where y_1 = 0 or y_2 = 0 (values 0 and 1). So g = 0 fails at y = (0, 1), while every constant c ∈ [−η, η] ∖ {0, −1} works.
- n = 0: the cone G = y_1·y_2 of EntireCurvesAndGeneralType §4.1 has pts the two punctured axes, T_y = ℂ·y, and a scale-invariant f is constant on each axis, with values a_1, a_2; Df(y) vanishes on T_y, so the conclusion requires c ∉ {−a_1, −a_2}, which the route provides.

### 12.5 Smooth minima and bumps of supersolutions

Throughout this section n ≥ 1.

**(55)** [step 55] Prove: let η > 0, φ a supersolution at level δ and ψ scale-invariant, such that ψ is a supersolution at level δ at every y ∈ pts with ψ(y) ≤ φ(y) + η. There is a supersolution χ at level δ with χ ≤ φ and χ ≤ ψ + η on pts. In particular, for supersolutions φ and ψ at level δ and η > 0 there is a supersolution at level δ below min(φ, ψ + η) on pts. (AAC26, Brody.lean, step 55; proof in AH/AnalyticStepProofs/FormHeightToCone.lean.)

Route (T1). Let S = {y ∈ pts : |y| = 1}.

1. Stability: (43)(iv) of EntireCurvesAndGeneralTypePartII §8.3, applied to φ on S, gives ε_1 > 0 such that every function χ′ of class C² near a point y of a neighbourhood of S with χ′(y) ≥ φ(y) − ε_1 and Lev(χ′; y; V) ≤ Lev(φ; y; V) + ε_1·FS(y; V) on T_y is a supersolution at y. The set K = {y ∈ S : ψ(y) − φ(y) ≤ η/2} is compact and ψ is a supersolution at each of its points, so (43)(iv) gives ε_2 for ψ on K likewise.
2. Regular crossing: (54), applied to ψ − φ with η_1 = min(ε_2/2, η/4), gives a constant g with |g| ≤ η_1; put ψ_1 = ψ + g and t = φ − ψ_1, scale-invariant, so that at every y ∈ pts with t(y) = 0 some V ∈ T_y has Dt(y)V = 2·Re ∂t(y)(V) ≠ 0.
3. With the polynomial fields σ_1, …, σ_R spanning every T_y (EntireCurvesAndGeneralType §4.3(b)(ii)), P(y) = Σ_i |∂t(y)(σ_i(y))|² is continuous and positive where t = 0 on S, so by compactness there are τ_0, m_0 > 0 with P ≥ m_0 on S ∩ {|t| < τ_0}. EntireCurvesAndGeneralType §4.5(d)(ii), applied to φ and to ψ_1, gives B with |Lev(φ; y; V)|, |Lev(ψ_1; y; V)|, |ω_(δ,φ)(y; V)| and |ω_(δ,ψ_1)(y; V)| at most B·FS(y; V) on pts, and F_0 = max over S of Σ_i FS(y; σ_i(y)) is finite.
4. Smooth minimum: with κ_w(s) = w·log(1 + e^(s/w)) put χ = φ − κ_w∘t. Since 0 ≤ κ_w(s) and s ≤ κ_w(s), χ ≤ φ and χ ≤ ψ_1 ≤ ψ + η. With λ = κ_w′(t(y)) = e^(t/w)/(1 + e^(t/w)) ∈ (0, 1) and κ_w″ = λ(1 − λ)/w, `TauCeti.leviForm_scalar_comp_apply` gives ω_(δ,χ)(y; V) = (1 − λ)·ω_(δ,φ)(y; V) + λ·ω_(δ,ψ_1)(y; V) − (λ(1 − λ)/w)·|∂t(y)(V)|².
5. Fix ε = min(1/4, min(ε_1, ε_2)/(2(B + 1))) and then w ≤ min(ε_1, ε_2)/4 so small that w·log((1 − ε)/ε) < τ_0 and B·F_0 < ε·m_0/(2w). Where λ ≤ ε: t ≤ 0, χ ≥ φ − w·log 2 and Lev(χ) ≤ Lev(φ) + λ·|Lev(φ) − Lev(ψ_1)| ≤ Lev(φ) + 2εB·FS, so χ is a supersolution by step 1 for φ. Where λ ≥ 1 − ε: t ≥ 0, so ψ − φ ≤ −g ≤ η_1 and y ∈ K; χ ≥ ψ_1 − w·log 2 ≥ ψ − ε_2 and, g being constant, Lev(χ) ≤ Lev(ψ) + 2εB·FS, so step 1 for ψ applies. Where ε < λ < 1 − ε: |t(y)| < w·log((1 − ε)/ε) < τ_0, so P(y) ≥ m_0, λ(1 − λ) ≥ ε/2 and Σ_i ω_(δ,χ)(y; σ_i(y)) ≤ B·F_0 − (ε/(2w))·m_0 < 0; some ω_(δ,χ)(y; σ_i(y)) is negative and χ is a supersolution at y by (43)(iii) of EntireCurvesAndGeneralTypePartII §8.3. The first part of (43)(iii) extends the conclusion from S to pts.

*Needs:* (54); EntireCurvesAndGeneralTypePartII §§8.2(a) and 8.3; EntireCurvesAndGeneralType §§4.3(b)(i), 4.3(b)(ii), 4.3(b)(iii) and 4.5(d)(ii); Tau Ceti `TauCeti.leviForm_scalar_comp_apply`; Mathlib `IsCompact.exists_isMinOn`.

**Checks.**

- C = ℂ², K = 0, δ = 3, where exactly the constants γ > 0 are constant supersolutions (EntireCurvesAndGeneralTypePartII §8.2, Checks): for φ = 2, ψ = 1 the smooth minimum is χ = 2 − w·log(1 + e^(1/w)) = 1 − w·log(1 + e^(−1/w)), which lies in (1 − w·log 2, 1), below both and positive for w < 1/log 2.
- The softplus κ_w has κ_w′(0) = 1/2 and κ_w″(0) = 1/(4w): the concave correction −(λ(1 − λ)/w)·|∂t(V)|² is largest where φ and ψ_1 cross, which is where step 2 makes |∂t| bounded below.

**(56)** [step 56] Prove: let ψ be scale-invariant and y ∈ pts such that ψ is a supersolution at level δ at y and φ_min,δ ≤ ψ on pts ∩ V for a neighbourhood V of y. Then some supersolution φ at level δ has φ(y) < ψ(y). (AAC26, Brody.lean, step 56; proof in AH/AnalyticStepProofs/FormHeightPts.lean.)

Route (T1). Let d(z) = 1 − |⟪y, z⟫|²/(|y|²|z|²), scale-invariant, smooth on ℂ^N ∖ {0}, zero exactly on ℂ*·y; by EntireCurvesAndGeneralType §4.5(d)(ii), |Lev(d; z; V)| ≤ b_d·FS(z; V) on pts.

1. By the first part of (43)(iii) and by (43)(iv) of EntireCurvesAndGeneralTypePartII §8.3, applied to ψ at y/|y|, there are η_0 > 0 and an open U_0 ∋ y/|y| on which every C² function χ′ with χ′ ≥ ψ − η_0 at the point and Lev(χ′) ≤ Lev(ψ) + η_0·FS there is a supersolution. Choose r_2 ∈ (0, 1/2] so small that every unit vector z ∈ pts with d(z) ≤ r_2 has a unit scalar a with az ∈ U_0 and a scalar a′ ≠ 0 with a′z ∈ V, and put r_1 = r_2/2, σ = min(1, η_0/(b_d + 1)) and ε = min(σr_1/8, η_0/4).
2. The set K = {z ∈ pts : |z| = 1, r_1 ≤ d(z) ≤ r_2} is compact (EntireCurvesAndGeneralType §4.3(b)(i)), and φ_min,δ(z) ≤ ψ(z) on K by scale invariance, so each z ∈ K has a supersolution Φ_z with Φ_z < ψ + ε near z. Finitely many cover K, and (55), applied repeatedly to two supersolutions, gives one supersolution χ_0 with χ_0 < ψ + 2ε on K.
3. Put ψ′ = ψ + σ·d + M·θ((d − r_1)/(r_2 − r_1)) − 4ε, with θ = `Real.smoothTransition` (0 on (−∞, 0], 1 on [1, ∞)) and M ≥ max_S |ψ| + max_S |χ_0| + 5ε + 1, S the unit slice. Where d < r_1, θ = 0, ψ′ ≥ ψ − η_0 and Lev(ψ′) ≤ Lev(ψ) + η_0·FS, so ψ′ is a supersolution there by step 1. Where r_1 ≤ d ≤ r_2, ψ′ ≥ ψ + σr_1 − 4ε ≥ ψ + 4ε > χ_0 + ε; where d > r_2, ψ′ ≥ ψ + M − 4ε > χ_0 + ε. So ψ′ is a supersolution wherever ψ′ ≤ χ_0 + ε.
4. (55), with φ = χ_0, ψ′ and ε, gives a supersolution φ ≤ ψ′ + ε; at y, d(y) = 0 and φ(y) ≤ ψ(y) − 3ε < ψ(y).

*Needs:* (55); EntireCurvesAndGeneralTypePartII §§8.2(a), 8.2(b) and 8.3; EntireCurvesAndGeneralType §§4.3(b)(i), 4.3(b)(iii) and 4.5(d)(ii); Mathlib `Real.smoothTransition`, `IsCompact.elim_nhds_subcover`.

**Checks.**

- The function d for y = e_1 in ℂ²: d(z) = |z_2|²/|z|², zero exactly on ℂ*·e_1 and equal to 1 exactly on ℂ*·e_2.
- C = ℂ², K = 0, δ = 3, ψ = γ > 0 constant: ψ is a supersolution everywhere and φ_min,3 ≤ γ; the constant γ/2 is a supersolution below ψ, as (56) asserts.

### 12.6 The viscosity bound of the envelope

**(58)** [step 58] Prove: let n ≥ 1, U ⊆ ℂ^n open, and χ : ℂ^n → ℂ^N and g : ℂ^n → ℂ holomorphic on U, such that for every t ∈ U: F_χ(t) is a frame through χ(t), g(t) ≠ 0, and there is D with φ(χ(s)) ≥ −D for every supersolution φ at level δ and every s near t. Then:

- (i) φ_min,δ is finite on χ(U);
- (ii) w(t) = Φ_(δ, φ_min,δ)(χ(t), F_χ(t)) − (1 + δ)·log|g(t)|² is of class P on U;
- (iii) every t ∈ U has r > 0 with B(t, r) ⊆ U and c > 0 such that w satisfies det ≥ c in the viscosity sense on B(t, r).

One may take c = Gram(F_χ(t))/(2e^D·|χ(t)|^(2(n+1))) with D the constant at t. (AAC26, Brody.lean, step 58, which states (ii) and (iii), the latter without the condition B(t, r) ⊆ U, which shrinking r provides; clause (i) is this roadmap's; proof in AH/AnalyticStepProofs/SpaceField.lean.) Lean: `Cone.envelope_viscosity_bound`, with the weight w as `Cone.envelopeWeight`, in which φ_min,δ enters through its real values on χ(U).

Route (T1). Write w = L + φ_min,δ∘χ with L(t) = (1 + δ)·log Gram(F_χ(t)) − (n + 1 − δ)·log|χ(t)|² − (1 + δ)·log|g(t)|², smooth on U. (i): φ_min,δ(χ(t)) ≥ −D, and φ_min,δ < +∞ by (e). (ii): φ_min,δ∘χ is upper semicontinuous by (e), and ≥ −D near each t. (iii): choose r with B(t, r) ⊆ U, the bound −D valid on B(t, r), and c·e^D·|χ(s)|^(2(n+1)) < Gram(F_χ(s)) for s ∈ B(t, r). Let s ∈ B(t, r), ψ a test function with w − ψ maximal at s, and suppose Σ_j Lev(ψ; s; M_j) < n for some M with c·|det M|² > 1.

1. Put ψ′ = ψ + w(s) − ψ(s) ≥ w near s, and Ψ = ψ′ − L. By EntireCurvesAndGeneralType §4.6(f) there is a scale-invariant φ′ with φ′(χ(σ)) = Ψ(σ) for σ near s. Then φ′(χ(s)) = φ_min,δ(χ(s)) and φ′(χ(σ)) ≥ φ_min,δ(χ(σ)) for σ near s; by EntireCurvesAndGeneralType §4.3(b)(vi) every point of pts near y = χ(s) is a multiple of such a χ(σ), and both functions are scale-invariant, so φ_min,δ ≤ φ′ on pts near y.
2. φ′ is a supersolution at level δ at y, with the frame (y, V_1, …, V_n), V_j = Σ_k M_jk·∂_kχ(s). Its Gram determinant is |det M|²·Gram(F_χ(s)) (EntireCurvesAndGeneralType §4.2(a), `Matrix.det_gram_sum_smul`), which exceeds Gram(F_χ(s))/c > e^D·|y|^(2(n+1)) ≥ e^(−φ′(y))·|y|^(2(n+1)). Near s, Φ_(δ,φ′)(χ, F_χ) = ψ′ + (1 + δ)·log|g|², and log|g|² has vanishing Levi form (`TauCeti.leviForm_re_eq_zero` on a local logarithm of g); EntireCurvesAndGeneralType §4.5(d)(iii) along the lines ζ ↦ s + ζM_j, with `TauCeti.leviForm_comp_apply`, gives ω_(δ,φ′)(y; V_j) = Lev(ψ; s; M_j), so Σ_j ω_(δ,φ′)(y; V_j) < n.
3. (56) then gives a supersolution φ with φ(y) < φ′(y) = φ_min,δ(y), which is impossible.

*Needs:* 12.1(a), 12.1(b), 12.1(c), (e), (56); EntireCurvesAndGeneralTypePartII §§8.2(a) and 8.2(b); EntireCurvesAndGeneralType §§4.1, 4.2(a), 4.3(b)(vi), 4.5(d)(iii) and 4.6(f); Tau Ceti `TauCeti.leviForm_comp_apply`, `TauCeti.leviForm_re_eq_zero`, `Matrix.det_gram_sum_smul`.

**Checks.**

- n = 1, C = ℂ², χ(t) = (1, t), g = 1: F_χ(t) = ((1, t), (0, 1)) has Gram(F_χ(t)) = (1 + |t|²) − |t|² = 1, so the constant at t is c = 1/(2e^D·(1 + |t|²)²). For a 1 × 1 matrix M = (m) the witness frame of step 2 is ((1, s), (0, m)), with Gram determinant |m|², and ω(χ(s); (0, m)) = |m|²·ω(χ(s); χ′(s)).

Remark (a classical reading, used in no statement). For the cone over a smooth projective Y ⊆ ℙ^(N−1)(ℂ), in the reading of the Remark of EntireCurvesAndGeneralType §4.5, (58) says that θ_δ + i∂∂̄φ_min,δ satisfies (θ_δ + i∂∂̄φ_min,δ)^n ≥ e^(−D)·FS^n in the viscosity sense in a holomorphic chart, θ_δ = −Ric(FS|_Y) + δ·(K + FS).

### Examples

- On C = ℂ² with K = 0: the constant supersolutions and their smooth minima (12.5), the regular constants of (54) for f = |y_1|²/|y|², and the chart χ(t) = (1, t) of (58).
- The weight |z| on a disc, which satisfies det ≥ c in the viscosity sense and not with test functions from below (12.1), and the matrix diag(2, 1/4), which has a large trace and a small determinant (12.2).

### Dependencies

EntireCurvesAndGeneralType §§4.1, 4.2(a), 4.3(b)(i)–(vi), 4.4, 4.5 and 4.6(f); EntireCurvesAndGeneralTypePartII §§8.2 and 8.3; FiniteDifferenceStabilityAndMethodOfLines §8.1; Tau Ceti (Levi form, Gram determinants, the Morse–Sard theorem); Mathlib (eigenvalues of Hermitian matrices, the inequality of arithmetic and geometric means, compactness).

## Layer 13: Plurisubharmonic functions in disc form and in viscosity form

This layer is §13 of the family. A real function of class P can be plurisubharmonic in two ways: by the sub-mean-value inequality on affine discs, or by the nonnegativity of the Levi form of every smooth function touching it from above. The layer proves that the two agree and agree with the plurisubharmonic functions of SingularHermitianMetricsAndL2Methods, proves the sub-mean-value inequality for viscosity subharmonic functions on balls, regularises by circled mollifiers, and controls the mollifications: their determinant bounds and, at small scales on a set of positive measure, their distance to the function and their Levi form.

### 13.1 Two forms of plurisubharmonicity

**(a)** Let E be a complex normed space and Ω ⊆ E (open wherever the notion is used). Define: w : E → ℝ is plurisubharmonic in disc form on Ω if w is of class P on Ω and w(y) ≤ m(ζ ↦ w(y + ζv)) for all y, v ∈ E with y + ζv ∈ Ω for every |ζ| ≤ 1. (AAC26, AH/HolomorphicPeakFunctions/Space.lean, the disc form.) Lean: `IsPshDisc`.

- On the compact circle, ζ ↦ w(y + ζv) is upper semicontinuous and bounded (12.1(a)), so the circle mean is the Lebesgue integral of a bounded Borel function.
- The disc form is kept by sums, nonnegative multiples, finite maxima and composition with complex-affine maps E′ → E; with (4) below it is a local property on open subsets of ℂ^n.

**(b)** Let Ω ⊆ E (open wherever the notion is used). Define: w : E → ℝ is plurisubharmonic in viscosity form on Ω if Lev(ψ; y; v) ≥ 0 for every v ∈ E whenever ψ : E → ℝ is smooth and w − ψ has a local maximum at y ∈ Ω. (AAC26, Space.lean, the viscosity form.) Lean: `IsPshViscosity`.

- The viscosity form is local and passes to open subsets.
- For E = ℂ^n and Ω open it says that w is a viscosity subsolution on Ω, in the sense of FiniteDifferenceStabilityAndMethodOfLines §8.1, of the degenerate elliptic operator that is 0 at a real Hessian X when (X(v, v) + X(iv, iv))/4 ≥ 0 for every v and 1 otherwise, as in the second bullet of 12.1(c).
- For n ≥ 1 and c > 0, a function satisfying det ≥ c in the viscosity sense on Ω ⊆ ℂ^n is plurisubharmonic in viscosity form there, since by 12.2(d)(ii) the Levi matrix of each test function at a point of contact is positive semidefinite.

*Needs:* 12.1(a), 12.1(c), 12.2(d); FiniteDifferenceStabilityAndMethodOfLines §8.1; Tau Ceti `TauCeti.leviForm`; Mathlib `Real.circleAverage`, `IsLocalMax`.

**(d)** Prove: let Ω ⊆ ℂ^n be open and w of class P on Ω. Then w is plurisubharmonic in disc form on Ω exactly when the function z ↦ (w(z) : EReal) is plurisubharmonic on Ω in the sense of SingularHermitianMetricsAndL2Methods §0.1. (AAC26, Space.lean, the disc form; the comparison is this roadmap's own.)

Route (T1). "If": each affine disc ζ ↦ y + ζv with the closed disc in Ω extends, Ω being open and the closed disc compact, to a holomorphic map from a neighbourhood of the closed disc into Ω, and the mean of SingularHermitianMetricsAndL2Methods (Conventions) of a bounded Borel function is its integral mean. "Only if": by SingularHermitianMetricsAndL2Methods §0.1 it suffices that the restriction of w to every complex line be subharmonic on each component of its intersection with Ω; the disc form gives on that line the sub-mean-value inequality on every circle whose closed disc lies in Ω, which is subharmonicity in the sense of PDE §3.2a.

*Needs:* 13.1(a); SingularHermitianMetricsAndL2Methods §0.1; PDE §3.2a.

**(e)** Prove: let Ω ⊆ ℂ^n be open and w of class C² on Ω. The following are equivalent: (i) w is plurisubharmonic in disc form on Ω; (ii) w is plurisubharmonic in viscosity form on Ω; (iii) Lev(w; y; v) ≥ 0 for all y ∈ Ω and v ∈ ℂ^n. (This roadmap's own clause; for the notion of SingularHermitianMetricsAndL2Methods §0.1 the same criterion is stated there.)

Route (T1). (iii) ⇒ (i): for the closed disc y + ζv, |ζ| ≤ 1, in Ω, u(ζ) = w(y + ζv) is of class C² near the closed disc and Lev(u; ζ; 1) = Lev(w; y + ζv; v) ≥ 0 (`TauCeti.leviForm_comp_apply`), so the Green formula of EntireCurvesAndGeneralType §3.1(b)(i) gives m(u) − u(0) = ∫_𝔻 G·Lev(u; ·; 1) dA ≥ 0. (i) ⇒ (iii): the same formula on the disc of radius r gives m(w(y + r·v)) − w(y) = r²·∫_𝔻 G(ζ)·Lev(w; y + rζv; v) dA(ζ) = r²·(Lev(w; y; v) + o(1)), since ∫_𝔻 G dA = 1. (iii) ⇒ (ii): if w − ψ has a local maximum at y, the real Hessian of w − ψ at y is negative semidefinite, so Lev(ψ; y; v) ≥ Lev(w; y; v) ≥ 0. (ii) ⇒ (iii): ψ = (the second-order Taylor polynomial of w at y) + ε·|z − y|² is smooth, w − ψ has a local maximum at y, and Lev(ψ; y; v) = Lev(w; y; v) + ε|v|²; let ε → 0.

*Needs:* 13.1(a), 13.1(b); EntireCurvesAndGeneralType §3.1(b); Tau Ceti `TauCeti.leviForm_comp_apply`, `TauCeti.re_leviForm_apply`.

**Checks.**

- w = |z_1|² − ½|z_2|² on ℂ²: its real Laplacian is 4 − 2 = 2 > 0, yet Lev(w; y; e_2) = −½, so w fails (iii) and both forms; along y + ζe_2 the circle mean is w(y) − ½ < w(y). A definition testing only the Laplacian would admit w.
- log|z_1| is plurisubharmonic on ℂ² in the sense of SingularHermitianMetricsAndL2Methods §0.1, takes the value −∞ on {z_1 = 0} and is not of class P; (d) concerns class P only. The truncation max(log|z_1|, −k) is of class P and plurisubharmonic in both forms.
- w = |z_1| on ℂ² (of class P, not C²): the disc form holds, ζ ↦ |y_1 + ζv_1| being subharmonic; the viscosity form holds, since off {z_1 = 0}, Lev(w; z; v) = |v_1|²/(4|z_1|) ≥ 0 and on {z_1 = 0} no test function touches w from above.

### 13.2 The two forms agree

**(4)** [step 4] Prove: let Ω ⊆ ℂ^n be open and w of class P on Ω. Then w is plurisubharmonic in viscosity form on Ω exactly when it is plurisubharmonic in disc form on Ω. (AAC26, Space.lean, step 4; proof in AH/HolomorphicPeakFunctions/EqOrNeCircleAverageConst.lean.) Lean: `isPshViscosity_iff_isPshDisc`.

Route (T2).

1. Disc form ⇒ viscosity form. Let w − ψ have a local maximum at y ∈ Ω and v ∈ ℂ^n. For small r, ψ(y + rζv) − ψ(y) ≥ w(y + rζv) − w(y) for |ζ| ≤ 1, so m(ψ(y + r·v)) − ψ(y) ≥ m(w(y + r·v)) − w(y) ≥ 0. By the Green formula, as in 13.1(e), the left side is r²·(Lev(ψ; y; v) + o(1)); hence Lev(ψ; y; v) ≥ 0.
2. Viscosity form ⇒ disc form. Let the closed disc y + ζv, |ζ| ≤ 1, v ≠ 0, lie in Ω; write points near it as y + ζv + u with u ⊥ v, and let ρ > 0 be such that the compact tube T = {y + ζv + u : |ζ| ≤ 1, |u| ≤ ρ} lies in Ω.
3. Boundary data. The functions h_k(ζ) = max over ξ ∈ 𝕋 of (w(y + ξv) − k·|ζ − ξ|) are Lipschitz on 𝕋 and decrease to ζ ↦ w(y + ζv), which is upper semicontinuous, so m(h_k) tends to m(w(y + ·v)) by monotone convergence. Trigonometric polynomials are dense in the continuous functions on 𝕋 (Mathlib `AddCircle.span_fourier_closure_eq_top`), and on 𝕋 a real trigonometric polynomial is Re p for a polynomial p, so for every ε > 0 there is a polynomial p with Re p ≥ w(y + ·v) on 𝕋 and Re p(0) = m(Re p) ≤ m(w(y + ·v)) + ε (`DiffContOnCl.circleAverage`).
4. Comparison. With ζ(z) = ⟪v, z − y⟫/|v|², complex-linear with ζ(y + v) = 1, and u(z) the component of z − y orthogonal to v, ψ_K(z) = Re p(ζ(z)) − ε|ζ(z)|² + K|u(z)|² is a real polynomial on ℂ^n, and Lev(ψ_K; z; v) = −ε at every z: the first term is pluriharmonic, the second contributes −ε·|ζ(y + v) − ζ(y)|² = −ε, and the last has zero Levi form in the direction v, along which u is constant. By the viscosity form, w − ψ_K has no local maximum in the interior of T; as it is upper semicontinuous it attains its maximum over T (Mathlib `UpperSemicontinuousOn.exists_isMaxOn`) on the boundary. On |u| = ρ it is below w(y) − Re p(0) once K is large; so the maximum is at a point y + ζ_Kv + u_K with |ζ_K| = 1, and K·|u_K|² stays bounded. Along a subsequence ζ_K → ζ* ∈ 𝕋 and u_K → 0, and upper semicontinuity gives w(y) − Re p(0) ≤ lim sup (w − ψ_K)(y + ζ_Kv + u_K) ≤ w(y + ζ*v) − Re p(ζ*) + ε ≤ ε.
5. Hence w(y) ≤ Re p(0) + ε ≤ m(w(y + ·v)) + 2ε for every ε > 0.

*Needs:* 13.1(a), 13.1(b), 13.1(e); EntireCurvesAndGeneralType §3.1(b); Mathlib `AddCircle.span_fourier_closure_eq_top`, `DiffContOnCl.circleAverage`, `UpperSemicontinuousOn.exists_isMaxOn`.

**Checks.**

- The test function of step 4 for n = 2, y = 0, v = e_1, p = 0: ψ_K(z) = −ε|z_1|² + K|z_2|² has Levi matrix diag(−ε, K), so Lev(ψ_K; z; e_1) = −ε < 0 at every point, while its real Laplacian 4(K − ε) is positive for K > ε: a contradiction is drawn from the direction v, not from the trace.
- w = max(Re z_1, 0) on ℂ²: on {Re z_1 = 0} no test function touches w from above (the kink is convex), elsewhere w is pluriharmonic; and the disc means satisfy m(max(Re(y_1 + ζv_1), 0)) ≥ max(Re y_1, 0) by convexity, so both forms hold.

### 13.3 Viscosity subharmonic functions

**(6)** [step 6] Prove: let E be a finite-dimensional real inner product space, c ∈ E, r > 0, and w : E → ℝ upper semicontinuous on B̄_e(c, r) and bounded below there, such that Δψ(y) ≥ 0 for every y ∈ B_e(c, r) and every smooth ψ : E → ℝ for which w − ψ has a local maximum at y (Δ the Laplacian). Then w(c) ≤ ⨍_(B_e(c,r)) w dλ; and, when dim E ≥ 1, w(x) is at most the mean of w over the sphere ∂B_e(x, t) for every closed ball B̄_e(x, t) ⊆ B̄_e(c, r), t > 0: the restriction of w to B_e(c, r) is subharmonic in the sense of PDE §3.2a. (AAC26, Space.lean, step 6, which states the ball mean at the centre of the unit ball of ℝ^d; the sphere means and the comparison with PDE §3.2a are this roadmap's; proof in AH/PlurisubharmonicWeights/VolumeBall.lean.) The hypothesis on test functions says that w is a viscosity subsolution of −Δu = 0 on B_e(c, r) in the sense of FiniteDifferenceStabilityAndMethodOfLines §8.1.

Route (T2). Let B̄_e(x, t) ⊆ B̄_e(c, r). On the sphere ∂B_e(x, t), w is upper semicontinuous and bounded, so Lipschitz functions g_k decrease to it, as in step 3 of (4). Tau Ceti's `TauCeti.exists_harmonicOnNhd_ball_continuousOn_closedBall_eqOn_sphere` gives H_k harmonic on B_e(x, t), continuous on B̄_e(x, t) and equal to g_k on the sphere. For ε > 0 the upper semicontinuous w − H_k + ε|z − x|² attains its maximum over B̄_e(x, t). Not at an interior point z_0: there ψ = H_k − ε|z − x|², made smooth on all of E by a cut-off away from z_0 (Mathlib `ContDiffBump`), would touch w from above with Δψ(z_0) = −2ε·dim E < 0. So the maximum is on the sphere, where w − g_k ≤ 0, and w(x) ≤ H_k(x) + εt². H_k(x) is the sphere mean of g_k (`InnerProductSpace.HarmonicOnNhd.integral_toSphere_eq_of_continuousOn`); let ε → 0 and k → ∞ by monotone convergence. Averaging the sphere means over the radii (polar coordinates) gives the ball mean. For dim E = 0 the ball B_e(c, r) is the point c and both sides of the ball-mean inequality are w(c); the spheres ∂B_e(x, t) are then empty, and the sphere clause is asserted only for dim E ≥ 1.

*Needs:* PDE §3.2a; Tau Ceti `TauCeti.exists_harmonicOnNhd_ball_continuousOn_closedBall_eqOn_sphere`, `InnerProductSpace.HarmonicOnNhd.integral_toSphere_eq_of_continuousOn`; Mathlib `ContDiffBump`, `MeasureTheory.Measure.toSphere`, `UpperSemicontinuousOn.exists_isMaxOn`.

**Checks.**

- E = ℝ, c = 0, r = 1: w(x) = |x| is convex and satisfies the hypothesis (no test function touches it from above at 0), and w(0) = 0 ≤ 1/2, its average. w(x) = −|x| fails it: ψ(x) = −Kx² touches from above at 0 (−|x| + Kx² ≤ 0 near 0) with Δψ = −2K < 0; and indeed −|0| = 0 > −1/2.
- w = |x|² on ℝ^d: Δw = 2d ≥ 0, and w(0) = 0 ≤ ⨍_(B_e(0,1)) |x|² = d/(d + 2).
- The development's form is the case E = ℝ^d, c = 0, r = 1, with Δψ written as the trace of the Hessian in the standard basis.

### 13.4 Circled mollifiers

**(c)** Define a circled mollifier on ℂ^n as a smooth ρ : ℂ^n → ℝ with ρ ≥ 0, support compact and contained in B(0, 1), ∫ρ dλ = 1 and ρ(aζ) = ρ(ζ) for |a| = 1. For w : ℂ^n → ℝ and s > 0 the mollification is w_s(y) = ∫ρ(ζ)·w(y + sζ) dλ(ζ). (AAC26, Space.lean, circled mollifiers and the mollification.)

- Every mollifier depending only on |ζ| with support in B_e(0, 1) ⊆ B(0, 1) is circled; one is obtained from Mathlib's `ContDiffBump`, normalised.
- ρ(−ζ) = ρ(ζ), so ∫ρ(ζ)·ζ dλ(ζ) = 0. The value w_s(y) depends only on w on B(y, s), and w_s(y) = s^(−2n)·∫ρ((x − y)/s)·w(x) dλ(x) is a convolution with a smooth compactly supported kernel.

**(5)** [step 5] Prove: for every n there is a circled mollifier on ℂ^n. Let ρ be one, Ω ⊆ ℂ^n open and w plurisubharmonic in disc form on Ω. Then:

- (i) w_s(y) → w(y) as s → 0⁺, for y ∈ Ω;
- (ii) if s > 0 and B̄(y, s) ⊆ Ω, then w_s is smooth near y, w(y) ≤ w_s(y), and Lev(w_s; y; v) ≥ 0 for every v.

No monotonicity in s is asserted. (AAC26, Space.lean, step 5; proof in AH/AnalyticStepProofs/ExistsSpaceHball.lean.)

Route (T1). Existence: a normalised radial bump. (ii): B̄(y, s) is compact in Ω, so B̄(y, s′) ⊆ Ω for some s′ > s, w is bounded and Borel there (12.1(a)), and for z near y, w_s(z) is a convolution of w restricted to B̄(y, s′) with a smooth compactly supported kernel, smooth in z (Mathlib `HasCompactSupport.contDiff_convolution_left`). As ρ and λ are invariant under ζ ↦ e^(iθ)ζ, Fubini gives w_s(y) = ∫ρ(ζ)·m(ξ ↦ w(y + sξζ)) dλ(ζ), and for ζ in the support the closed disc y + sξζ, |ξ| ≤ 1, lies in B̄(y, s) ⊆ Ω, so each circle mean is ≥ w(y). For z near y, w_s is the average over ζ of the translates z ↦ w(z + sζ), each plurisubharmonic in disc form near y, so w_s is plurisubharmonic in disc form near y, and 13.1(e) gives Lev(w_s; y; ·) ≥ 0. (i): lim inf ≥ w(y) by (ii) for small s; for ε > 0, upper semicontinuity gives w ≤ w(y) + ε on B(y, s) for small s, so w_s(y) ≤ w(y) + ε.

*Needs:* 12.1(a), 13.1(a), 13.1(e); Mathlib `ContDiffBump`, `HasCompactSupport.contDiff_convolution_left`, `MeasureTheory.integral_integral_swap`.

**Checks.**

- w = |z|² on ℂ: w_s(y) = |y|² + s²·m_2 with m_2 = ∫ρ(ζ)|ζ|² dλ ∈ (0, 1), the cross term vanishing because ∫ρ(ζ)·ζ dλ = 0; so w ≤ w_s, w_s → w, and Lev(w_s; y; 1) = 1.
- Circling is needed: for a smooth ρ ≥ 0 with ∫ρ = 1 and first moment a = ∫ρ(ζ)·ζ dλ ≠ 0, w_s(y) − w(y) = 2s·Re(conj(y)·a) + s²·m_2, which at y = −a equals −2s|a|² + s²·m_2 < 0 for s < 2|a|²/m_2: the inequality w ≤ w_s fails.

### 13.5 Determinant bounds after mollification

**(7)** [step 7] Prove: let Ω ⊆ ℂ^n be open, c ∈ ℝ, w of class P on Ω satisfying det ≥ c in the viscosity sense on Ω, ρ a circled mollifier, s > 0 and y with B̄(y, s) ⊆ Ω. Then w_s satisfies det ≥ c at y. (AAC26, Space.lean, step 7; proof in AH/PlurisubharmonicWeights/EqZeroOrPosBBound.lean.)

Route (T2). Only c > 0 and n ≥ 1 need proof. Let c·|det M|² > 1, so M is invertible, and let L(ξ) = Σ_j ξ_j·M_j, a complex-linear isomorphism of ℂ^n. Put u(ξ) = w(y + Lξ) − |ξ|² on L^(−1)(Ω − y).

1. u satisfies the hypothesis of (6) on every closed ball inside L^(−1)(Ω − y): if u − φ has a local maximum at ξ_0, then w − ψ with ψ(z) = φ(L^(−1)(z − y)) + |L^(−1)(z − y)|² has a local maximum at y + Lξ_0, so Σ_j Lev(ψ; y + Lξ_0; M_j) ≥ n; by `TauCeti.leviForm_comp_apply`, Lev(ψ; y + Lξ_0; M_j) = Lev(φ; ξ_0; e_j) + 1, and Σ_j Lev(φ; ξ_0; e_j) = Δφ(ξ_0)/4. So Δφ(ξ_0) ≥ 0, and by (6) u and its translates satisfy the ball sub-mean-value inequality on small balls.
2. w_s(y + Lξ) = ∫ρ(ζ)·[u(ξ + sL^(−1)ζ) + |ξ + sL^(−1)ζ|²] dλ(ζ) = U(ξ) + Q(ξ), with Q a quadratic polynomial with ΔQ = 4n. U is of class C² near 0, since w_s is smooth near y: B̄(y, s′) ⊆ Ω for some s′ > s, w is bounded and Borel there (12.1(a)), and near y, w_s is the convolution of w restricted to B̄(y, s′), extended by 0, with a smooth compactly supported kernel (13.4(c), Mathlib `HasCompactSupport.contDiff_convolution_left`). U satisfies the ball sub-mean-value inequality on small balls about 0 (Fubini). For a C² function on ℝ^(2n), ⨍_(B_e(0,t)) U − U(0) = t²·ΔU(0)/(4n + 4) + o(t²), so ΔU(0) ≥ 0.
3. Σ_j Lev(w_s; y; M_j) = Δ(w_s∘(y + L·))(0)/4 = ΔU(0)/4 + n ≥ n.

*Needs:* (6), 12.1(a), 12.1(b), 12.1(c), 13.4(c); Tau Ceti `TauCeti.leviForm_comp_apply`, `TauCeti.re_leviForm_apply`; Mathlib `HasCompactSupport.contDiff_convolution_left`.

**Checks.**

- w = c^(1/n)·|z|² on ℂ^n, c > 0: its Levi matrix is c^(1/n)·I with determinant c, and w_s = w + c^(1/n)·s²·m_2 has the same Levi matrix, so the conclusion of (7) holds with equality of determinants.
- n = 1: det ≥ c at y for w_s reads Δw_s(y) ≥ 4c; for w = c|z|² both sides are 4c.

**(8)** [step 8] Prove: let n ≥ 1, c > 0 and f of class C² near y satisfying det ≥ c at y. Then 0 ≤ Lev(f; y; v) ≤ tr Lev f(y)·|v|² for every v, and every Λ ≥ tr Lev f(y) is positive and satisfies Lev(f; y; v) ≥ (c/Λ^(n−1))·|v|². (AAC26, Space.lean, step 8; proof in AH/AnalyticStepProofs/HdetMatrix.lean.)

Route (T1). By 12.2(d)(ii) the Levi matrix H is positive semidefinite with det H ≥ c > 0, so its eigenvalues λ_1 ≤ … ≤ λ_n are positive. λ_n ≤ tr H ≤ Λ gives the upper bound; tr H ≥ n·(det H)^(1/n) ≥ n·c^(1/n) > 0 gives Λ > 0; and λ_1 = det H/(λ_2⋯λ_n) ≥ c/λ_n^(n−1) ≥ c/Λ^(n−1).

*Needs:* 12.2(d); Mathlib `Matrix.IsHermitian.eigenvalues`, `Matrix.IsHermitian.det_eq_prod_eigenvalues`.

**Checks.**

- n = 2, c = 1, H = diag(t, 1/t) with t ≥ 1: Λ = t + 1/t, and the bound λ_1 ≥ 1/Λ = t/(t² + 1) holds since λ_1 = 1/t; the plausible exponent 0 in place of n − 1 (λ_1 ≥ c) fails for t > 1.
- n = 1: Lev(f; y; v) = H·|v|² with H ≥ c, and Λ^0 = 1.

### 13.6 Second-order control at small scales

**(9)** [step 9] Prove: let y_0 ∈ ℂ^n, r > 0, b ≥ 0, w plurisubharmonic in disc form on B(y_0, r) with |w| ≤ b there, and ρ a circled mollifier. There is Λ such that the set of y ∈ B(y_0, r/2) with

    w_s(y) ≤ w(y) + Λs²   and   tr Lev w_s(z) ≤ Λ for every z ∈ B(y, 10s),   for every s ∈ (0, r/100),

has positive Lebesgue outer measure. (AAC26, Space.lean, step 9; proof in AH/HolomorphicCurveEstimates/HconvBall.lean.)

Route (T2).

1. Regularisations: v_k = w_(ε_k) with ε_k → 0 are smooth near B̄(y_0, 9r/10) with Lev(v_k) ≥ 0, w ≤ v_k ≤ b and v_k → w pointwise ((5)).
2. Mass bound: for a cut-off χ equal to 1 on B(y_0, 4r/5) with support in B(y_0, 9r/10), ∫_(B(y_0,4r/5)) tr Lev v_k dλ ≤ ∫χ·Δv_k/4 = ∫v_k·Δχ/4 ≤ C_2·b, with C_2 depending on n and r (integration by parts, Mathlib `integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable`).
3. Maximal estimate: by the Vitali covering lemma for polydiscs (Mathlib `Vitali.exists_disjoint_subfamily_covering_enlargement_ball`, for the metric of ‖·‖_∞ on ℂ^n, in which balls are polydiscs), the set S_k of y ∈ B(y_0, r/2) for which some τ ∈ (0, 11r/100] has ∫_(B(y,τ)) tr Lev v_k > Λ·λ(B(y, τ)) has measure at most t^(2n)·C_2·b/Λ for every factor t > 3 by which the lemma enlarges the disjoint subfamily, hence, letting t decrease to 3, at most 3^(2n)·C_2·b/Λ. Fix Λ_0 with 3^(2n)·C_2·b/Λ_0 < λ(B(y_0, r/2)).
4. At y ∉ S_k and s < r/100: by the Green formula on the complex lines y + ξsζ, |ξ| ≤ 1, Lev(v_k; ·; sζ) ≤ n·s²·tr Lev v_k for ζ ∈ B(0, 1), and the bound on averages at the scale |ξ|s,

       (v_k)_s(y) − v_k(y) = ∫ρ(ζ)∫_𝔻 G(ξ)·Lev(v_k; y + ξsζ; sζ) dA(ξ) dλ(ζ) ≤ n·π^n·‖ρ‖_∞·Λ_0·s²,

   and for z ∈ B(y, 10s), tr Lev (v_k)_s(z) ≤ ‖ρ‖_∞·s^(−2n)·∫_(B(y,11s)) tr Lev v_k ≤ ‖ρ‖_∞·(11²π)^n·Λ_0.
5. Limit: (v_k)_s = (w_s)_(ε_k) → w_s with its second derivatives, w_s being smooth, and v_k(y) → w(y). A point outside S_k for infinitely many k satisfies the two bounds with Λ = max(n·π^n, (11²π)^n)·‖ρ‖_∞·Λ_0. The set of y ∈ B(y_0, r/2) lying in S_k for all large k has outer measure at most lim inf λ(S_k) < λ(B(y_0, r/2)) (continuity from below, Mathlib `MeasureTheory.tendsto_measure_iUnion_atTop`), so its complement in B(y_0, r/2) has positive outer measure.

*Needs:* (5), 13.1(e); EntireCurvesAndGeneralType §3.1(b); Mathlib `Vitali.exists_disjoint_subfamily_covering_enlargement_ball`, `MeasureTheory.tendsto_measure_iUnion_atTop`, `integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable`.

**Checks.**

- w = |z|² on B(0, 1) ⊆ ℂ: w_s − w = m_2·s² ≤ s² and tr Lev w_s = 1, so Λ = 1 puts every y ∈ B(0, 1/2) in the set.
- w = |z| on B(0, 1) ⊆ ℂ: w_s(0) − w(0) = s·m_1 with m_1 = ∫ρ(ζ)|ζ| dλ > 0, which exceeds Λs² for s < m_1/Λ, so 0 is in the set for no Λ; the statement asks for a set of positive measure, not for every point.

### Examples

- |z|², |z_1| and max(Re z_1, 0), plurisubharmonic in both forms; |z_1|² − ½|z_2|², in neither (13.1, 13.2).
- The circled mollifications of |z|² and the failure of w ≤ w_s for a mollifier with nonzero first moment (13.4); the weight c^(1/n)|z|² for (7).

### Dependencies

Layer 12 (12.1, 12.2(d)); EntireCurvesAndGeneralType §3.1(b); SingularHermitianMetricsAndL2Methods §0.1; PDE §3.2a; FiniteDifferenceStabilityAndMethodOfLines §8.1; Tau Ceti (Levi form, harmonic extension and mean values on balls); Mathlib (density of trigonometric polynomials, upper semicontinuity, convolution, the Vitali covering lemma).

## Layer 14: L² estimates for ∂̄

This layer is §14 of the family. It proves the uniform integrability of e^(−k) for normalised plurisubharmonic k, the weighted a priori inequality for ∂̄ on (0,1)-forms in coordinates, Weyl's lemma for ∂̄ in n variables, and three existence theorems for ∂̄u = ∂̄g: with cut-offs on an arbitrary open set, on a pseudoconvex open set, and with an extra plurisubharmonic weight. A (0,1)-form is written as its coefficient vector α = (α_1, …, α_n), standing for Σ_j α_j dz̄_j.

### 14.1 Uniform integrability

**(10)** [step 10] Prove: there are κ > 0 and C, depending only on n, such that ∫_(B(0,1)) e^(−k) dλ ≤ C for every k plurisubharmonic in disc form on B(0, 4) with k ≤ 0 on B(0, 4) and k(0) ≥ −κ. (AAC26, AH/HolomorphicPeakFunctions/Space.lean, step 10; proof in AH/PlurisubharmonicWeights/BallBoundToNNReal.lean.)

Route (T1). Iterating the circle sub-mean inequality in each coordinate and averaging over the radii gives k(0) ≤ ⨍_(B(0,3)) k, so ∫_(B(0,3)) (−k) ≤ (9π)^n·κ. By 13.1(d), k is plurisubharmonic in the sense of SingularHermitianMetricsAndL2Methods §0.1. SingularHermitianMetricsAndL2Methods §1.2, with A = 1, gives α = α(n, 1) > 0 and C_1 with ∫_(B_e(0,1)) e^(−αu) ≤ C_1 for every plurisubharmonic u ≤ 0 on B_e(0, 2) with ∫_(B_e(0,2)) (−u) ≤ 1. For y with ‖y‖_∞ ≤ 1, B_e(y, 1) ⊆ B(y, 1) ⊆ B(0, 3), and u_y(x) = k(y + x/2)/α satisfies these hypotheses as soon as 4^n·(9π)^n·κ ≤ α; then ∫_(B_e(y,1/2)) e^(−k) = 4^(−n)·∫_(B_e(0,1)) e^(−αu_y) ≤ 4^(−n)·C_1. Cover B̄(0, 1) by N_n Euclidean balls of radius 1/2 centred in it, N_n depending on n; take κ = α/(36π)^n and C = N_n·4^(−n)·C_1. This is the case n ≥ 1, where SingularHermitianMetricsAndL2Methods §1.2 is stated. For n = 0, ℂ^0 is a point of measure 1 and B(0, 1) = {0}, so the statement reads e^(−k(0)) ≤ C, which holds for every κ > 0 with C = e^κ.

*Needs:* 13.1(a), 13.1(d); SingularHermitianMetricsAndL2Methods §1.2.

**Checks.**

- n = 1, k = κ·(|z|²/16 − 1): k ≤ 0 on B(0, 4), k(0) = −κ, and ∫_(B(0,1)) e^(−k) ≤ π·e^κ.
- The normalisation k(0) ≥ −κ with κ small is needed: the constants k = −M give π·e^M, and k_κ = max(log(|z|²/16), −κ), plurisubharmonic with k_κ(0) = −κ, gives ∫_(B(0,1)) e^(−k_κ) = 16π·(1 + κ − 2·log 4) for κ ≥ 2·log 4, unbounded in κ.

### 14.2 The weighted a priori inequality

**(11)** [step 11] Prove: for φ : ℂ^n → ℝ smooth and α_1, …, α_n : ℂ^n → ℂ smooth with compact support,

    ∫ Lev(φ; y; α(y))·e^(−φ) dλ ≤ ∫ ( |Σ_j (∂_jα_j − ∂_jφ·α_j)|² + ½·Σ_(j,k) |∂̄_jα_k − ∂̄_kα_j|² )·e^(−φ) dλ.

(AAC26, Space.lean, step 11; proof in AH/HolomorphicPeakFunctions/ContDiffHasCompactSupport.lean. The classical statement is the Bochner–Kodaira–Nakano identity and inequality, DemaillyCADG, Chapter VII, Theorem 1.2 and (2.1), pp. 330–332, and Chapter VIII, (4.2), p. 370, read in bidegree (n, 1) on ℂ^n with the Euclidean metric and the trivial line bundle with the metric e^(−φ).)

Route (T2). Put δ_jf = e^φ·∂_j(e^(−φ)f) = ∂_jf − ∂_jφ·f, the formal adjoint of −∂̄_j in L²(e^(−φ)dλ): ∫ ∂̄_jf·conj(g)·e^(−φ) = −∫ f·conj(δ_jg)·e^(−φ) for compactly supported smooth f, g (Mathlib `integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable`). Expanding the squares, integrating by parts twice and using the commutator δ_j∂̄_k − ∂̄_kδ_j = ∂_j∂̄_kφ gives the Morrey–Kohn–Hörmander identity

    ∫ |Σ_j δ_jα_j|²e^(−φ) + ½·Σ_(j,k) ∫ |∂̄_jα_k − ∂̄_kα_j|²e^(−φ) = Σ_(j,k) ∫ ∂_j∂̄_kφ·α_j·conj(α_k)·e^(−φ) + Σ_(j,k) ∫ |∂̄_kα_j|²e^(−φ),

whose first term on the right is ∫ Lev(φ; y; α(y))e^(−φ) (Conventions); drop the last sum.

Remark (used in no statement). This is the flat, trivial-bundle case, read on (0,1)-forms, of the twisted Bochner–Kodaira–Nakano inequality of SingularHermitianMetricsAndL2Methods §3.2 with η ≡ 1, in the limit λ → 0; it is stated here in coordinates because (12) and (14) use it in this form.

*Needs:* Tau Ceti `TauCeti.wirtingerDeriv`, `TauCeti.conjWirtingerDeriv`, `TauCeti.toMatrix₂_leviForm`; Mathlib `integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable`.

**Checks.**

- φ = 0, n = 1: the identity reads ∫|∂α|² = ∫|∂̄α|² for compactly supported α, and the inequality 0 ≤ ∫|∂α|².
- The sign of the correction term. For n = 1, φ = a|z|² and the rapidly decreasing α = e^((a−c)|z|²) with c > a/2 (the identity extends to such α by cut-offs), the left side is a·π/(2c − a) and the right side c²·π/(2c − a)²; the inequality is a(2c − a) ≤ c², that is (c − a)² ≥ 0. With ∂α + ∂φ·α in place of ∂α − ∂φ·α the right side would be (2a − c)²·π/(2c − a)², which vanishes at c = 2a while the left side is a·π/(3a) = π/3 > 0. (The identity of the route checks here too: ∫|∂̄α|²e^(−φ) = (a − c)²·π/(2c − a)², and a(2c − a) + (a − c)² = c².)

**(12)** [step 12] Prove: let φ : ℂ^n → ℝ be smooth, R > 0, and α_1, …, α_n, β, γ_jk ∈ L²(λ) vanishing where ‖y‖_∞ > R, with β = Σ_j ∂_jα_j and γ_jk = ∂̄_jα_k − ∂̄_kα_j weakly: ∫βθ = −∫Σ_j α_j·∂_jθ and ∫γ_jkθ = −∫(α_k·∂̄_jθ − α_j·∂̄_kθ) for every smooth θ with compact support. Then

    ∫ Lev(φ; y; α(y))·e^(−φ) dλ ≤ ∫ ( |β − Σ_j ∂_jφ·α_j|² + ½·Σ_(j,k) |γ_jk|² )·e^(−φ) dλ.

(AAC26, Space.lean, step 12; proof in AH/HolomorphicCurveEstimates/HbasicHsupp.lean.)

Route (T2). Mollify: α^ε = α ∗ ρ_ε, with ρ_ε a standard mollifier, is smooth with support in ‖y‖_∞ ≤ R + ε, and Σ_j ∂_jα_j^ε = β ∗ ρ_ε, ∂̄_jα_k^ε − ∂̄_kα_j^ε = γ_jk ∗ ρ_ε. Apply (11) to α^ε and let ε → 0: all terms converge in L² on the bounded set ‖y‖_∞ ≤ R + 1, where e^(−φ), ∂φ and the Levi matrix of φ are bounded.

*Needs:* (11); Mathlib `MeasureTheory.Lp`, `ContDiffBump`, `MeasureTheory.convolution`.

### 14.3 Weyl's lemma for ∂̄

**(13)** [step 13] Prove: let Ω ⊆ ℂ^n be open and u : ℂ^n → ℂ locally integrable on Ω with ∫_Ω u·∂̄_jθ dλ = 0 for every smooth θ with compact support in Ω and every j. Then u agrees almost everywhere on Ω with a function holomorphic on Ω. (AAC26, Space.lean, step 13; proof in AH/PlurisubharmonicWeights/IndicatorClosedBall.lean.)

Route (T1). For a real test function φ, Δφ = 4·Σ_j ∂̄_j(∂_jφ), so ∫_Ω Δφ·u = 0: u is weakly harmonic on Ω, ℂ^n being read as the real inner product space ℝ^(2n). Tau Ceti's Weyl lemma `TauCeti.WeaklyHarmonicOn.exists_harmonicOnNhd_ae_eq` gives v harmonic on Ω, hence smooth, with u = v almost everywhere. Then ∫ ∂̄_jv·θ = −∫ v·∂̄_jθ = 0 for every θ, so ∂̄_jv = 0 on Ω for every j: the real derivative of v is complex-linear, and v is holomorphic (Mathlib `differentiableAt_iff_restrictScalars`).

*Needs:* Tau Ceti `TauCeti.WeaklyHarmonicOn.exists_harmonicOnNhd_ae_eq`, `TauCeti.conjWirtingerDeriv`; Mathlib `differentiableAt_iff_restrictScalars`.

**Checks.**

- n = 1 is Tau Ceti's `TauCeti.HasWeakConjWirtingerDerivOn.exists_differentiableOn_ae_eq`.
- All j are needed: u(z) = conj(z_2) on ℂ² has ∂̄_1u = 0 and ∂̄_2u = 1, and agrees almost everywhere with no holomorphic function.

### 14.4 Admissible triples and the cut-off existence theorem

**(a)** Let Ω ⊆ ℂ^n be open. Define: (g, F, φ) is an admissible triple on Ω if g : ℂ^n → ℂ and φ : ℂ^n → ℝ are smooth on Ω, F : ℂ^n → ℝ is continuous and nonnegative on Ω, and for y ∈ Ω and v ∈ ℂ^n, Lev(φ; y; v) ≥ 0 and |∂̄g(y)(v)|² ≤ F(y)·Lev(φ; y; v). (AAC26, Space.lean, admissible data.)

- F(y) bounds the norm |∂̄g(y)|²_(i∂∂̄φ) = sup over v of |∂̄g(y)(v)|²/Lev(φ; y; v) of SingularHermitianMetricsAndL2Methods §3.8, with 0/0 = 0: the triple is admissible exactly when F is at least that norm. If Lev(φ; y; ·) ≥ λ(y)·|·|² with λ > 0 continuous, F = |∂̄g|²/λ is admissible.
- (g, F, φ) admissible implies (g, F, φ + φ′) admissible for smooth φ′ with Lev(φ′) ≥ 0, and (g, F/t, tφ) admissible for t > 0.

*Needs:* SingularHermitianMetricsAndL2Methods §3.8; Tau Ceti `TauCeti.leviForm`, `TauCeti.conjWirtingerDeriv`.

**Checks.**

- g = conj(z), φ = |z|² on ℂ: |∂̄g(y)(v)|² = |v|² = Lev(φ; y; v), so F = 1 is admissible and F = 1/2 is not.

**(14)** [step 14] Prove: let Ω ⊆ ℂ^n be open, (g, F, φ_0) an admissible triple on Ω, and φ, ψ : ℂ^n → ℝ smooth on Ω with

    Lev(φ_0; y; v) + 2·|∂ψ(y)|²·|v|² ≤ Lev(φ; y; v)   for y ∈ Ω, v ∈ ℂ^n,   |∂ψ|² = Σ_j |∂_jψ|².

Suppose there are b and functions η_k : ℂ^n → [0, 1] (k ∈ ℕ), smooth with compact support in Ω, with ‖Dη_k(y)‖² ≤ b·e^(ψ(y)) for y ∈ Ω and every k, the norm of Dη_k(y) being the operator norm for ‖·‖_∞ on ℂ^n, and such that every y ∈ Ω has k_0 with η_k = 1 near y for k ≥ k_0. If ∫_Ω |g|²e^(−(φ−2ψ)) < ∞ and ∫_Ω |∂̄g|²e^(−(φ−ψ)) < ∞, there is h holomorphic on Ω with

    ∫_Ω |g − h|²·e^(−(φ−2ψ)) ≤ 2·∫_Ω F·e^(−(φ−2ψ)).

(AAC26, Space.lean, step 14; proof in AH/PlurisubharmonicWeights/DifferentiableOnConstHM.lean.)

Route (T2), Hörmander's three-weight method (named, and attributed to Hörmander, in DemaillyCADG, Chapter VIII, §6, p. 376, which proves its estimates by complete metrics instead); steps 3 and 4 are the abstract existence theorem for T and S with S∘T = 0, DemaillyCADG, Chapter VIII, Theorem 1.2, p. 364, in the form of the proof of Theorem 4.5 there, p. 371. Let H_1 = L²(Ω, e^(−(φ−2ψ))), H_2 the (0,1)-forms in L²(Ω, e^(−(φ−ψ))), H_3 the (0,2)-forms in L²(Ω, e^(−φ)), and T : H_1 → H_2, S : H_2 → H_3 the weak ∂̄, closed and densely defined.

1. Cut-offs: for f ∈ Dom T* ∩ Dom S, η_k·f lies in Dom T* ∩ Dom S and has compact support in Ω, and η_k·f → f, T*(η_k·f) → T*f, S(η_k·f) → Sf as k → ∞. The differences T*(η_k·f) − η_k·T*f and S(η_k·f) − η_k·Sf are products of f with first derivatives of η_k, with squared norms at most n·b·∫_(supp Dη_k) |f|²·e^(−(φ−ψ)), which tends to 0 by dominated convergence, every point of Ω lying outside supp Dη_k for large k; the bound ‖Dη_k‖² ≤ b·e^ψ is exactly what the weights φ − 2ψ, φ − ψ, φ absorb.
2. Let f ∈ Dom T* ∩ Dom S have compact support in Ω. Then T*f = −e^(−ψ)·(Σ_j δ_jf_j + Σ_j ∂_jψ·f_j) weakly, with δ_j for the weight φ, so ‖T*f‖² = ∫|Σ_j δ_jf_j + Σ_j ∂_jψ·f_j|²e^(−φ). The weights being bounded above and below on the support of f, the components f_j, their weak divergence Σ_j ∂_jf_j and the components of Sf lie in L²(λ) and vanish outside a bounded set, so (12) applies to them, with φ replaced by a smooth function on ℂ^n equal to φ near the support of f (its integrands see φ only there); for smooth f this is (11). With (a + b)² ≤ 2a² + 2b² and the hypothesis on Lev(φ), it gives ∫ Lev(φ_0; y; f(y))e^(−φ) ≤ 2‖T*f‖² + ‖Sf‖². For any f ∈ Dom T* ∩ Dom S, apply this to η_k·f: as Lev(φ_0; y; η_k(y)·f(y)) = η_k(y)²·Lev(φ_0; y; f(y)) ≥ 0, Fatou's lemma and 1 give the same inequality for f.
3. For f ∈ Dom T* write f = f_1 + f_2 with f_1 ∈ ker S and f_2 ⊥ ker S, so f_2 ∈ ker T* (∂̄g ∈ ker S); admissibility and Cauchy–Schwarz give |⟨∂̄g, f⟩_(H_2)|² ≤ (∫F·e^(−(φ−2ψ)))·∫ Lev(φ_0; ·; f_1)e^(−φ) ≤ 2(∫F·e^(−(φ−2ψ)))·‖T*f‖².
4. The Riesz representation theorem (Mathlib `InnerProductSpace.toDual`) gives u ∈ H_1 with Tu = ∂̄g and ‖u‖² ≤ 2∫F·e^(−(φ−2ψ)). Then g − u is locally integrable with ∂̄(g − u) = 0 weakly, and (13) gives h holomorphic with h = g − u almost everywhere.

*Needs:* (a), (11), (12), (13); Mathlib `InnerProductSpace.toDual`, `MeasureTheory.Lp`.

**Checks.**

- Ω = ℂ, ψ = 0, η_k(z) = θ(z/k) with θ a fixed cut-off (‖Dη_k‖ ≤ ‖Dθ‖), φ = φ_0 = |z|², g = conj(z), F = 1: the conclusion asks ∫|conj(z) − h|²e^(−|z|²) ≤ 2π, and h = 0 gives π.

### 14.5 Pseudoconvex open sets

**(15)** [step 15] Prove: let Ω ⊆ ℂ^n be pseudoconvex (EntireCurvesAndGeneralType §3.3(d)) and (g, F, φ) an admissible triple on Ω. There is h holomorphic on Ω with

    ∫_Ω |g − h|²·e^(−φ) ≤ ∫_Ω F·e^(−φ).

In particular, for every compact Q ⊆ Ω, h is holomorphic on the interior of Q and the integral over the interior of Q is at most 2·∫_Ω F·e^(−φ), the form the development states. (AAC26, Space.lean, step 15; proof in AH/PlurisubharmonicWeights/ContDiffOnDetIdentity.lean.)

Route (T1). If ∫_Ω F·e^(−φ) = ∞, h = 0 works. Otherwise: a smooth exhaustion with nonnegative Levi form is a continuous plurisubharmonic exhaustion, so Ω is pseudoconvex in the sense of SingularHermitianMetricsAndL2Methods §3.1; φ is plurisubharmonic of class C² (SingularHermitianMetricsAndL2Methods §0.1, the C² criterion); and the (0,1)-form ∂̄g has L²_loc coefficients, ∂̄(∂̄g) = 0, and |∂̄g|²_(i∂∂̄φ) ≤ F (14.4(a)). SingularHermitianMetricsAndL2Methods §3.8 gives u with ∂̄u = ∂̄g and ∫_Ω |u|²e^(−φ) ≤ ∫_Ω F·e^(−φ), and (13) gives h holomorphic with h = g − u almost everywhere.

*Needs:* (13), 14.4(a); EntireCurvesAndGeneralType §3.3(d); SingularHermitianMetricsAndL2Methods §§0.1, 3.1 and 3.8.

**(16)** [step 16] Prove: let Ω ⊆ ℂ^n be pseudoconvex, w plurisubharmonic in disc form on Ω and (g, F, φ) an admissible triple on Ω. There is h holomorphic on Ω with

    ∫_Ω |g − h|²·e^(−(w+φ)) ≤ ∫_Ω F·e^(−(w+φ)).

(AAC26, Space.lean, step 16, with the constant 2; proof in AH/AnalyticStepProofs/DifferentiableOnConstENNReal.lean.)

Route (T2). Let ρ_Ω be the exhaustion of EntireCurvesAndGeneralType §3.3(d); for a real c, Ω_c = {ρ_Ω < c} is relatively compact in Ω and pseudoconvex, with the exhaustion ρ_Ω − log(c − ρ_Ω), hence pseudoconvex in the sense of SingularHermitianMetricsAndL2Methods §3.1, as in the route of (15). By 13.1(d) and SingularHermitianMetricsAndL2Methods §0.3(a), the radial regularisations w_ε are smooth and plurisubharmonic on a neighbourhood of the closure of Ω_c for small ε and decrease to w as ε ↓ 0. The weight w_ε + φ is plurisubharmonic of class C² (SingularHermitianMetricsAndL2Methods §0.1, the C² criterion) with Lev(w_ε + φ) ≥ Lev(φ), so |∂̄g|²_(i∂∂̄(w_ε+φ)) ≤ F, and SingularHermitianMetricsAndL2Methods §3.8 on Ω_c gives u_ε with ∂̄u_ε = ∂̄g and ∫_(Ω_c) |u_ε|²e^(−(w_ε+φ)) ≤ ∫_(Ω_c) F·e^(−(w_ε+φ)) ≤ ∫_Ω F·e^(−(w+φ)). For ε ≤ ε_1, e^(−w_ε) ≥ e^(−w_(ε_1)), so the u_ε are bounded in L²(Ω_c, e^(−(w_(ε_1)+φ))); a weak limit u_c solves ∂̄u_c = ∂̄g with ∫_(Ω_c) |u_c|²e^(−(w_(ε_1)+φ)) at most the same bound for every ε_1, hence, by monotone convergence as ε_1 → 0, with the weight e^(−(w+φ)). A diagonal weak limit as c → ∞ gives u on Ω, and (13) gives h = g − u holomorphic.

*Needs:* (13), 13.1(d), 14.4(a); EntireCurvesAndGeneralType §3.3(d); SingularHermitianMetricsAndL2Methods §§0.1, 0.3, 3.1 and 3.8; Mathlib `MeasureTheory.lintegral_liminf_le`.

**Checks.**

- Ω = ℂ, φ = |z|², g = conj(z), F = 1, w = 0: conj(z) is orthogonal in L²(e^(−|z|²)) to the holomorphic functions (∫ conj(z)·conj(z^k)·e^(−|z|²) dλ = 0 by rotation), so ∫|conj(z) − h|²e^(−|z|²) ≥ ∫|z|²e^(−|z|²) = π for every holomorphic h, and h = 0 attains π = ∫F·e^(−φ): the constant 1 of (15) and (16) cannot be lowered.
- (16) with w = 0 is (15).

### Examples

- The weight |z|² on ℂ with g = conj(z), for which (14), (15) and (16) are sharp up to the factor 2 of (14).
- The polydisc B(0, R), pseudoconvex by the exhaustion Σ_i −log(R² − |z_i|²) (EntireCurvesAndGeneralType §3.3, Checks), on which the route of (19) applies the estimate of SingularHermitianMetricsAndL2Methods §3.8; (16) is used in (25).

### Dependencies

Layer 13 (13.1(a), 13.1(d)); EntireCurvesAndGeneralType §3.3(d); SingularHermitianMetricsAndL2Methods §§0.1, 0.3, 1.2, 3.1 and 3.8; Tau Ceti (Weyl's lemma, Wirtinger derivatives, Levi form); Mathlib (integration by parts, L² spaces, the Riesz representation theorem, convolution).

## Layer 15: Peak functions and the bump property

This layer is §15 of the family. A weight w has the bump property on a polydisc when, for every C, about C·τ·m^n smooth functions with disjoint small supports have ∂̄ small against the weight m·w. The layer builds holomorphic peak functions with Gaussian decay for smooth weights with a two-sided Levi bound, finds many disjoint small polydiscs near a set of positive measure, and proves the bump property for every bounded weight satisfying det ≥ c > 0 in the viscosity sense; a smooth twist of the weight keeps it.

### 15.1 Holomorphic approximation of a weight

**(17)** [step 17] Prove: let r > 0 and v : ℂ^n → ℝ smooth on B(0, r) with |Lev(v; y; u)| ≤ Λ·|u|² for y ∈ B(0, r) and u ∈ ℂ^n. Then

    P(y) = v(0) + 2·Σ_j y_j·∫_0^1 ∂_jv(ty) dt

is smooth on B(0, r), Re P = v on B(0, r), and |∂̄P(y)(u)| ≤ Λ·|y|·|u| ≤ n·Λ·‖y‖_∞·‖u‖_∞ for y ∈ B(0, r) and u ∈ ℂ^n. (AAC26, Space.lean, step 17, which asserts for v smooth on B(0, 3) a smooth P on B(0, 1) with |Re P − v| ≤ C·Λ·‖y‖_∞² and |∂̄P(y)(u)| ≤ C·Λ·‖y‖_∞·‖u‖_∞, C depending on n; proof in AH/PlurisubharmonicWeights/ContDiffFderiv.lean.)

Route (T1). B(0, r) is star-shaped about 0. For real v, Dv(x)(h) = 2·Re Σ_j ∂_jv(x)·h_j, so Re P(y) = v(0) + ∫_0^1 Dv(ty)(y) dt = v(y). The y_j are holomorphic, so ∂̄P(y)(u) = 2·∫_0^1 t·Σ_(j,k) conj(u_k)·∂_j∂̄_kv(ty)·y_j dt = 2·∫_0^1 t·⟪u, H(ty)y⟫ dt, with H(x) the Levi matrix of v at x, Hermitian with operator norm at most Λ; so |∂̄P(y)(u)| ≤ Λ·|y|·|u|·2·∫_0^1 t dt = Λ·|y|·|u|. Finally |y| ≤ √n·‖y‖_∞. Smoothness: differentiation under the integral sign.

*Needs:* Tau Ceti `TauCeti.wirtingerDeriv`, `TauCeti.conjWirtingerDeriv`, `TauCeti.toMatrix₂_leviForm`; Mathlib `hasFDerivAt_integral_of_dominated_of_fderiv_le`.

**Checks.**

- v = |z|² on ℂ (Λ = 1): ∂v(ty) = t·conj(y), P(y) = |y|², ∂̄P(y)(u) = y·conj(u), and the bound |y|·|u| is attained. Without the factor 2, Re P = (v + v(0))/2 ≠ v.
- v = (Re z)² on ℂ: Lev(v; y; u) = |u|²/2, so Λ = 1/2; ∂v(ty) = t·Re y, P(y) = y·Re y, Re P = (Re y)², and |∂̄P(y)(u)| = |y|·|u|/2.

### 15.2 Peak functions with Gaussian decay

**(19)** [step 19] Prove: for n ≥ 1, l > 0 and Λ there is C such that for every R ≥ 3 and every v : ℂ^n → ℝ smooth on B(0, R) with l·|u|² ≤ Lev(v; y; u) ≤ Λ·|u|² for y ∈ B(0, R) and u ∈ ℂ^n, there is h holomorphic on B(0, R) with

    ∫_(B(0,1)) |h|²·e^(−v) dλ ≥ 1   and   |h(y)|²·e^(−v(y)) ≤ C·e^(−(l/8)·‖y‖_∞²) for y ∈ B(0, R − 1).

The order of the quantifiers is part of the statement: C depends on n, l and Λ only. (AAC26, Space.lean, step 19; proof in AH/AnalyticStepProofs/ExpENNReal.lean.) Lean: `exists_peak_function`.

Route (T2), a local form with Gaussian decay of the peak-section construction.

1. (17) gives P on B(0, 1) with Re P = v and |∂̄P(y)| ≤ nΛ·‖y‖_∞. With a cut-off θ, equal to 1 on B(0, 1/4) and supported in B(0, 1/2), put h_0 = θ·e^(P/2); then |h_0|²e^(−v) = θ² and ∂̄h_0 = e^(P/2)·(∂̄θ + θ·∂̄P/2).
2. The polydisc B(0, R) is pseudoconvex (EntireCurvesAndGeneralType §3.3(d), with the exhaustion Σ_i −log(R² − |z_i|²)). For ε > 0 the weight Ψ_ε = v − (l/2)|z|² + n·log(|z|² + ε²) is plurisubharmonic of class C² with Lev(Ψ_ε) ≥ (l/2)·|·|², so |∂̄h_0|²_(i∂∂̄Ψ_ε) ≤ (2/l)·|∂̄h_0|², and SingularHermitianMetricsAndL2Methods §3.8 gives u_ε with ∂̄u_ε = ∂̄h_0 and ∫|u_ε|²e^(−Ψ_ε) ≤ (2/l)·∫|∂̄θ + θ·∂̄P/2|²·e^((l/2)|z|²)·|z|^(−2n) dλ =: A. A is finite and depends on n, l, Λ only, since |θ·∂̄P|² ≤ (nΛ)²·|z|² near 0, where |z|^(2−2n) is integrable on ℂ^n, and ∂̄θ vanishes near 0. A weak limit as ε → 0 gives u with ∂̄u = ∂̄h_0 and ∫|u|²e^(−v)·e^((l/2)|z|²)·|z|^(−2n) ≤ A.
3. h = h_0 − u is holomorphic on B(0, R) by (13). Near 0, u = h_0 − h is smooth and |u|²·|z|^(−2n) is integrable, so u(0) = 0 and |h(0)|²e^(−v(0)) = 1. By the sub-mean-value inequality with a weight, SingularHermitianMetricsAndL2Methods §3.7(a) on the Euclidean ball B_e(0, 1) ⊆ B(0, 1) with A = Λ, 1 ≤ C_1·∫_(B(0,1)) |h|²e^(−v) with C_1 depending on n and Λ; replace h by C_1^(1/2)·h.
4. Decay: let y ∈ B(0, R − 1), so B_e(y, 1/4) ⊆ B(0, R). If ‖y‖_∞ < 1, SingularHermitianMetricsAndL2Methods §3.7(a) on B_e(y, 1/4) with the weight v and A = Λ bounds |h(y)|²e^(−v(y)) by a constant times ∫|h|²e^(−v) over that ball, which is at most 2∫|h_0|²e^(−v) + 2∫|u|²e^(−v), bounded by step 2 since e^(−v) ≤ e^(−Ψ_0)·max(e^(−(l/2)|z|²)·|z|^(2n)) with Ψ_0 = v − (l/2)|z|² + n·log|z|². If ‖y‖_∞ ≥ 1, h = −u on B_e(y, 1/4), where θ vanishes, and SingularHermitianMetricsAndL2Methods §3.7(a) with the weight Ψ_0, whose Levi form is at most (Λ + 2n)·|·|² there, bounds |u(y)|²e^(−Ψ_0(y)) by a constant; so |h(y)|²e^(−v(y)) ≤ C′·e^(−(l/2)|y|²)·|y|^(2n) ≤ C·e^(−(l/4)|y|²) ≤ C·e^(−(l/8)‖y‖_∞²).

*Needs:* (13), (17); EntireCurvesAndGeneralType §3.3(d); SingularHermitianMetricsAndL2Methods §§3.7 and 3.8; for the second Check only, EntireCurvesAndGeneralType §3.2(c).

**Checks.**

- v = l|z|² on ℂ (n = 1): the constant h = c with c² = l/(π(1 − e^(−l))) has ∫_(B(0,1)) |h|²e^(−v) = c²·π(1 − e^(−l))/l = 1 and |h(y)|²e^(−v(y)) = c²·e^(−l|y|²) ≤ c²·e^(−(l/8)|y|²).
- The decay rate cannot exceed l: for n = 1 (where ‖y‖_∞ = |y|), v = l|z|² and a rate β > l in place of l/8, the h obtained for R → ∞ would have, by normal families (EntireCurvesAndGeneralType §3.2(c)), a limit h_∞ entire with |h_∞(y)|² ≤ C·e^((l−β)|y|²) → 0 at infinity, so h_∞ = 0 by Liouville's theorem, against ∫_(B(0,1)) |h_∞|²e^(−v) ≥ 1. For n ≥ 2 the bound is C·e^(l|y|² − β‖y‖_∞²), which tends to 0 as y_1 → ∞ with the other coordinates fixed, and Liouville's theorem in y_1 gives h_∞ = 0 again.

### 15.3 Packing near a set of positive outer measure

**(20)** [step 20] Prove: for G ⊆ ℂ^n with λ(G) > 0 (outer measure) there is c > 0 such that for every ε > 0 and every sufficiently small s > 0 there are y_1, …, y_k ∈ G with

- k·s^(2n) ≥ c;
- the polydiscs B(y_i, s) pairwise disjoint;
- every point of each B(y_i, s) at ‖·‖_∞-distance less than ε·s from G.

(AAC26, Space.lean, step 20; proof in AH/AnalyticStepProofs/EqZeroOrPosNonemptyOfMeasureNeZero.lean.)

Route (T1). Replace G by G ∩ B(0, R) with R so large that its outer measure μ_0 is positive and finite, and let G′ = `MeasureTheory.toMeasurable` of it: a measurable set with λ(G′) = μ_0 and λ(G′ ∩ A) = λ(G ∩ A) for every measurable A (`MeasureTheory.measure_toMeasurable`, `MeasureTheory.Measure.measure_toMeasurable_inter_of_sfinite`). Put c = μ_0/(2·9^n). Given ε ≤ 1/2, let θ = (ε/(12√n))^(2n)/(1 + λ(B_e(0, 1))). By the Lebesgue density theorem (`IsUnifLocDoublingMeasure.ae_tendsto_measure_inter_div`, for Euclidean balls) and Egorov's theorem (`MeasureTheory.tendstoUniformlyOn_of_ae_tendsto`) along the radii 2^(−j), there are a measurable A ⊆ G′ with λ(A) ≥ μ_0/2 and t_0 > 0 with λ(B_e(x, t) ∖ G′) ≤ θ·λ(B_e(x, t)) for x ∈ A and t < t_0. For s < t_0/(6√n), partition ℂ^n = ℝ^(2n) into the cubes of side 3s centred on the lattice 3s·ℤ^(2n), and call a lattice point q good if its cube meets A. The cubes that meet A cover A and each has measure (3s)^(2n), so at least λ(A)/(3s)^(2n) ≥ μ_0/(2·9^n·s^(2n)) of them meet A: there are at least that many good points. For good q, a point x ∈ A in its cube has B(q, 3s) ⊆ B_e(x, 6√n·s); if some z ∈ B(q, 2s) had no point of G within ε·s, then B(z, εs) ⊆ B_e(x, 6√n·s) would meet G′ in a null set, so λ(B_e(x, 6√n·s) ∖ G′) ≥ (π·ε²s²)^n, contradicting the choice of θ. So G is εs-dense in B(q, 2s); choose y_q ∈ G with ‖y_q − q‖_∞ < εs. The polydiscs B(y_q, s) ⊆ B(q, 3s/2) are pairwise disjoint and every point of B(y_q, s) ⊆ B(q, 2s) is within εs of G. For ε > 1/2 use the points for ε = 1/2. This is the case n ≥ 1, where θ is defined. For n = 0, ℂ^0 is a point of measure 1, G is that point, and k = 1 with y_1 that point and c = 1 serves for every ε and s.

*Needs:* Mathlib `MeasureTheory.toMeasurable`, `MeasureTheory.measure_toMeasurable`, `MeasureTheory.Measure.measure_toMeasurable_inter_of_sfinite`, `IsUnifLocDoublingMeasure.ae_tendsto_measure_inter_div`, `MeasureTheory.tendstoUniformlyOn_of_ae_tendsto`.

**Checks.**

- n = 1, G the closed unit disc: the lattice points of 3s·ℤ[i] in the disc of radius 1/2 number about π/(36s²), their polydiscs of radius s lie in G, and k·s² is about π/36 for every ε.
- A set of outer measure 0 has no such c: for G a point, k = 1 and k·s² → 0.
- c does not depend on ε: the route's c = μ_0/(2·9^n) is fixed before ε, which only shrinks the range of s.

### 15.4 The bump property

**(a)** Let U ⊆ ℂ^n be open and w, ψ : ℂ^n → ℝ. Define: (U, w, ψ) has the bump property if for every C ≥ 0 there is τ ∈ (0, 1] such that for all large m ∈ ℕ there are k ≥ C·τ·m^n functions g_1, …, g_k : ℂ^n → ℂ with:

- each g_i smooth with compact support in U, and a point y_i ∈ U with τm·‖z − y_i‖_∞² ≤ 1 on the support of g_i;
- the (closed) supports of the g_i pairwise disjoint;
- C·∫_U |∂̄g_i|²·e^(−m(w+τψ)) < τm·∫_U |g_i|²·e^(−m(w+τψ)) for every i, in [0, ∞].

(AAC26, Space.lean, the bump property.) Lean: `HasBumpProperty`, with |∂̄g|² as `dbarNormSq`.

- The property is unchanged when a constant is added to w or to ψ, both integrals being multiplied by the same factor; and it passes from U to every open U′ ⊇ U.
- The order of the quantifiers is part of the definition: τ depends on C, and the g_i on m.

**Checks.**

- w = 0 on B(0, r) ⊆ ℂ (n = 1) fails for C = 1. For g with compact support in a disc of radius ρ ≤ (τm)^(−1/2), ∫|∂̄g|² = (1/4)·∫|∇g|² ≥ (j²/(4ρ²))·∫|g|² ≥ (j²/4)·τm·∫|g|², with j ≈ 2.405 the first zero of the Bessel function J_0, so C·∫|∂̄g|² < τm·∫|g|² forces C < 4/j² ≈ 0.69.

**(21)** [step 21] Prove: let n ≥ 1, y_0 ∈ ℂ^n, r > 0, c > 0 and w of class P on B(y_0, r) with |w| ≤ b there for some b, satisfying det ≥ c in the viscosity sense on B(y_0, r). Then (B(y_0, r), w, 0) has the bump property. (AAC26, Space.lean, step 21; proof in AH/PlurisubharmonicWeights/HlengthBall.lean.) Lean: `hasBumpProperty_of_detGeViscosity`.

Route (T2).

1. Plurisubharmonicity: by 13.1(b) (through 12.2(d)(ii), as its last bullet says) and (4), w is plurisubharmonic in disc form on B(y_0, r); fix a circled mollifier ρ ((5)).
2. Good centres: (9) gives Λ_0 and a set G ⊆ B(y_0, r/2) of positive outer measure such that, for y ∈ G and s < r/100, w_s(y) ≤ w(y) + Λ_0s² and tr Lev w_s ≤ Λ_0 on B(y, 10s); put Λ = max(Λ_0, 1). By (7) and (8), for y ∈ G, s < r/100 and z ∈ B(y, 10s), l·|v|² ≤ Lev(w_s; z; v) ≤ Λ·|v|² with l = c/Λ^(n−1); such z have B̄(z, s) ⊆ B(y_0, r), because ‖y − y_0‖_∞ < r/2 and 11s < r/2.
3. Peak functions: let κ and C_10 be the constants of (10), σ = min(1, κ/(Λ(1 + 64n))), R ≥ 4 (chosen in step 5), and put s = σ/√m, so that m·s² = σ². (20), applied to G at the scale R·s with ε = 1/(2R), gives c_0 and, for large m, at least c_0·(R·s)^(−2n) centres y_i ∈ G with disjoint polydiscs B(y_i, R·s) in which every point is within s/2 of G, so that the Levi bounds of step 2 for w_s hold on them. Rescaled by z = y_i + s·x = y_i + σx/√m, the weight x ↦ m·w_s(y_i + s·x) has Levi form m·s²·Lev(w_s) between σ²·l and σ²·Λ on B(0, R), and (19), with the constant C_1 for (σ²l, σ²Λ), gives h holomorphic on B(0, R) with ∫_(B(0,1)) |h|²e^(−m·w_s(y_i + s·x)) dλ(x) ≥ 1 and Gaussian decay at the rate σ²l/8. With a cut-off θ equal to 1 on B(0, 1/4) and supported in B(0, 1/2), g_i(y_i + s·x) = θ(x/R)·h(x) is supported in B(y_i, R·s/2), and its ∂̄ is supported where ‖x‖_∞ ≥ R/4, so where the Gaussian factor is at most e^(−σ²lR²/128).
4. Comparison of the weights: w ≤ w_s gives ∫|g_i|²e^(−mw) ≥ ∫|g_i|²e^(−mw_s) ≥ s^(2n), by (19) and the change of variables. For the numerator, B(y_i, R·s) is covered by N polydiscs of radius s/2, N depending only on n and R and polynomial in R, each inside B(a, 2s) for some a ∈ G, since every point of B(y_i, R·s) is within s/2 of G. For a ∈ G, k(z) = m·w(z) − m·w_s(z) + mΛ·|z − a|² − 64n·Λσ² is plurisubharmonic in disc form on B(a, 8s) (13.1(a), 13.1(e) and the Levi bound of step 2), is at most 0 there because w ≤ w_s and mΛ·|z − a|² ≤ 64n·mΛs² = 64n·Λσ², and has k(a) ≥ −mΛs² − 64n·Λσ² = −(1 + 64n)·Λσ² ≥ −κ, because a ∈ G and σ² ≤ σ ≤ κ/(Λ(1 + 64n)). The uniform integrability (10), applied to ζ ↦ k(a + 2s·ζ), gives ∫_(B(a,2s)) e^(m(w_s − w)) dλ ≤ ∫_(B(a,2s)) e^(−k) dλ ≤ C_10·(2s)^(2n). As ∂̄ in z is s^(−1) = √m/σ times ∂̄ in x, the outcome is ∫|∂̄g_i|²e^(−mw) ≤ m·C′·e^(−σ²lR²/C′)·∫|g_i|²e^(−mw), with C′ independent of m, R and i (the factor N, polynomial in R, is absorbed by the exponential).
5. Constants: given C, put τ(R) = min(1, (σR)^(−2), c_0/((C + 1)·(σR)^(2n))) and choose R ≥ 4 with C·C′·e^(−σ²lR²/C′) < τ(R), which is possible because C′ does not depend on R and the left side decays exponentially in R² while τ(R) decays only like a power of R; put τ = τ(R). For large m the support condition holds, τm·‖z − y_i‖_∞² ≤ τm·(R·s/2)² ≤ τ·(σR)² ≤ 1; the number of centres is at least c_0·(R·s)^(−2n) = c_0·m^n/(σR)^(2n) ≥ (C + 1)·τ·m^n ≥ C·τ·m^n; and by step 4, C·∫|∂̄g_i|²e^(−mw) ≤ m·C·C′·e^(−σ²lR²/C′)·∫|g_i|²e^(−mw) < τm·∫|g_i|²e^(−mw), the last integral being positive and finite. The bookkeeping of the constants, and the comparison of the weights m·w and m·w_s on the supports in step 4, are the development's (AH/PlurisubharmonicWeights/HlengthBall.lean).

*Needs:* (4), (5), (7), (8), (9), (10), (19), (20), 12.1(a), 12.1(c), 12.2(d), 13.1(a), 13.1(b), 13.1(e), 15.4(a).

**Checks.**

- The two-sided Levi bound of step 2 holds near the good centres only. For n = 1 and w(z) = |z| + |z|² on B(0, r), w is of class P and bounded, and satisfies det ≥ 1 in the viscosity sense (off 0, Lev(w; z; 1) = 1/(4|z|) + 1; at 0 no test function touches w from above, as in the second Check of 12.1). Yet Lev(w_s; 0; 1) = 1 + (1/(4s))·∫ρ(ζ)/|ζ| dλ(ζ) → ∞ as s → 0, and 0 ∉ G, since w_s(0) − w(0) = s·m_1 + s²·m_2, with m_k = ∫ρ(ζ)|ζ|^k dλ(ζ) and m_1 > 0, exceeds Λs² for small s.
- The scale of step 3, for n = 1, c = 1 and w = |z|² (with Λ_0 = 1 in (9), so Λ = l = 1, and w_s = |z|² + s²·m_2): with s = σ/√m the rescaled weight x ↦ m·w_s(y + s·x) at y ∈ G has Levi form m·s² = σ², in [σ²·l, σ²·Λ], and m·(w_s(y) − w(y)) = σ²·m_2 ≤ Λσ², as step 4 needs. The rescaling z = y + x/(σ√m) would give Levi form 1/σ², which for σ = 1/2 is 4, outside [σ²·l, σ²·Λ] = {1/4}.

**(22)** [step 22] Prove: let y_0 ∈ ℂ^n, r > 0, w : ℂ^n → ℝ and ψ : ℂ^n → ℝ smooth. If (B(y_0, r), w, 0) has the bump property, so does (B(y_0, r), w, ψ). (AAC26, Space.lean, step 22; proof in AH/AnalyticStepProofs/BallNonnegToNNReal.lean.)

Route (T1). Let K bound the real Hessian of ψ on B̄(y_0, r). Given C, take τ and, for large m, the g_i given by the bump property for ψ = 0 with C·e^(nK) in place of C. Put g̃_i = e^(mτ·∂ψ(y_i)(z − y_i))·g_i, where ∂ψ(y_i) is complex-linear, so the factor is holomorphic: ∂̄g̃_i = e^(mτ·∂ψ(y_i)(z − y_i))·∂̄g_i and |e^(mτ·∂ψ(y_i)(z−y_i))|² = e^(mτ·Dψ(y_i)(z − y_i)). On the support, Taylor's formula gives |ψ(z) − ψ(y_i) − Dψ(y_i)(z − y_i)| ≤ (K/2)·|z − y_i|² ≤ (nK/2)·‖z − y_i‖_∞² ≤ nK/(2τm), so the densities |g̃_i|²e^(−m(w+τψ)) and |∂̄g̃_i|²e^(−m(w+τψ)) are those of g_i and ∂̄g_i for the weight m·w times e^(−mτψ(y_i)) times a factor in [e^(−nK/2), e^(nK/2)]. The ratio of the two integrals grows at most by e^(nK); supports, centres, disjointness and the count k ≥ C·e^(nK)·τ·m^n ≥ C·τ·m^n are unchanged.

*Needs:* 15.4(a); Tau Ceti `TauCeti.wirtingerDeriv`; Mathlib `taylor_mean_remainder_lagrange`, applied along segments.

**Checks.**

- ψ = Re(a·z) on ℂ (n = 1): ∂ψ(y)(h) = a·h/2, the remainder vanishes, and the twisted functions e^(mτ·a(z − y_i)/2)·g_i give exactly the ratios of the g_i.
- ψ constant: the weight changes by a constant factor and the same g_i serve.

### Examples

- For w = |z|² on the unit disc (n = 1) and y in it, g(z) = θ(√(Am)·|z − y|)·e^(m·conj(y)·(z − y)), with θ a cut-off equal to 1 on [0, 1/2] and to 0 on [1, ∞), has |g|²e^(−m|z|²) = θ²·e^(−m|y|²)·e^(−m|z−y|²): a Gaussian of width m^(−1/2) cut off at radius (Am)^(−1/2), whose ∂̄ lives where the Gaussian factor is at most e^(−1/(4A)). With centres on a grid of spacing 3(Am)^(−1/2), so that the closed supports, discs of radius (Am)^(−1/2), are disjoint (at spacing 2(Am)^(−1/2) neighbouring ones would touch), the ratio of the two integrals of 15.4(a) is of order m·e^(−1/(4A)) and the number of centres of order A·m, so A small in terms of C and then τ ≤ A chosen in terms of A and C realise the bump property with these functions.
- The weights |z|² and (Re z)² for (17), and the Gaussian weight l|z|² for (19).

### Dependencies

Layers 12–14 ((4), (5), (7)–(10), (13), 12.2(d), 13.1(a), 13.1(b), 13.1(e)); EntireCurvesAndGeneralType §§3.2(c) and 3.3(d); SingularHermitianMetricsAndL2Methods §§3.7 and 3.8; Mathlib (Lebesgue density, Egorov's theorem, measurable hulls, differentiation under the integral sign).

## Layer 16: Holomorphic functions on a branched cover

This layer is §16 of the family. Throughout, Z = (P, Δ) is branched-cover data in n variables (EntireCurvesAndGeneralType §6.1), d = deg_t P ≥ 1, and branches are written (U, β). The layer defines functions holomorphic on Z, weights with determinant bounds along the branches and L² bounds along the branches; corrects compactly supported functions on a branch to functions holomorphic on Z, with L² control uniform in the weight; shows that functions holomorphic on Z with polynomial growth are polynomials divided by a power of Δ; and from the bump property produces many independent functions and then many independent polynomials with growth bounds.

### 16.1 Functions on the cover

**(a)** Define: h : ℂ^n × ℂ → ℂ is holomorphic on Z if h∘β is holomorphic on U for every branch (U, β). (AAC26, AH/HyperbolicCones/EqnRoot.lean, functions holomorphic along the branches.)

- Polynomials S(ξ, t) and the functions S/Δ^e are holomorphic on Z, Δ being nonzero on U for every branch; the functions holomorphic on Z form a ring.
- Only the values on Z.pts matter, and by EntireCurvesAndGeneralType §6.2(a)(ii) a function holomorphic on Z is given near each point of Z.pts by one branch.

**(b)** Let w : ℂ^n × ℂ → ℝ. Define: (i) w is plurisubharmonic along the branches if for every branch (U, β), w∘β is of class P and plurisubharmonic in viscosity form on U; (ii) w has local determinant bounds along the branches if for every branch (U, β), w∘β is of class P on U and every ξ ∈ U has r > 0 with B(ξ, r) ⊆ U and c > 0 such that w∘β satisfies det ≥ c in the viscosity sense on B(ξ, r). (AAC26, EqnRoot.lean, the two branch conditions; the development omits B(ξ, r) ⊆ U, which shrinking r provides.) Lean: `BranchedCoverData.HasLocalDetBounds` states (ii).

- For n ≥ 1, (ii) implies (i), by 13.1(b) (12.2(d)(ii)). By (4), (i) says that w∘β is plurisubharmonic in disc form on U for every branch.
- (i) is kept by positive multiples and sums; (ii) by multiplication by m > 0 (c becoming m^n·c) and by adding a·ℓ with a ≥ 0, whose Levi matrix is positive semidefinite.

**(c)** For a ∈ ℕ, W : ℂ^n × ℂ → ℝ and h : ℂ^n × ℂ → ℂ, define: h is L² for (a, W) if there is B with ∫_U ρ_a(ξ)·|h∘β(ξ)|²·e^(−W∘β(ξ)) dλ(ξ) ≤ B for every branch (U, β). (AAC26, EqnRoot.lean, the L² condition along the branches.)

- The bound B is one for all branches. If W ≤ W′ on Z.pts and h is L² for (a, W), it is L² for (a, W′).

*Needs:* (4), 12.1(a), 12.1(c), 12.2(d), 13.1(b); EntireCurvesAndGeneralType §§6.1 and 6.2(a).

**Checks.**

- The trivial cover P = t, Δ = 1: Z.pts = {(ξ, 0)}, the branches are (U, 0), a function is holomorphic on Z exactly when ξ ↦ h(ξ, 0) is entire, and ρ_a(ξ) = (2 + |ξ|²)^(−a²).
- P = t² − ξ with Δ = 4ξ (n = 1, EntireCurvesAndGeneralType §6.1, Checks): h(ξ, t) = t is holomorphic on Z, a square root of ξ on each branch, and is not a function of ξ alone.

### 16.2 Correction to functions holomorphic on the cover

**(25)** [step 25] Prove: for every Z there is a ∈ ℕ such that for every branch (U, β) and every closed polydisc B̄(ξ_0, r) ⊆ U there is C ≥ 0 such that for every w plurisubharmonic along the branches, every l > 0 and every smooth g : ℂ^n → ℂ with compact support in B(ξ_0, r), there is h holomorphic on Z and L² for (a, w + l·ℓ) with

    l·∫_(B(ξ_0,r)) |g − h∘β|²·e^(−(w∘β + l·ℓ)) dλ ≤ C·∫_(B(ξ_0,r)) |∂̄g|²·e^(−(w∘β + l·ℓ)) dλ.

The order of the quantifiers is part of the statement: a depends on Z only, and C on Z, the branch and the polydisc, not on w, l or g. (AAC26, EqnRoot.lean, step 25; proof in AH/HolomorphicCurveEstimates/RootHdisc.lean.)

Route (T1).

1. EntireCurvesAndGeneralType §6.2(b) gives a pseudoconvex Ω ⊆ ℂ × ℂ^n, a holomorphic r : Ω → ℂ and a ∈ ℕ with (ξ, r(s, ξ)) ∈ Z.pts and |s − r(s, ξ)| ≤ 1 on Ω, and with (s, ξ) ∈ Ω and r(s, ξ) = t whenever (ξ, t) ∈ Z.pts and |s − t|² < ρ_a(ξ). Given the branch and the polydisc, let ρ_min > 0 be the minimum of ρ_a on B̄(ξ_0, r) (Δ has no zero on U) and c_1 the maximum of (1 + |ξ|²)² there; C = c_1/ρ_min.
2. The set Ω_β = {(s, ξ) ∈ Ω : ξ ∈ U, r(s, ξ) = β(ξ)} is open and closed in Ω ∩ (ℂ × U), by continuity and by the uniqueness of branches (EntireCurvesAndGeneralType §6.2(a)(ii)). So g̃ = g(ξ) on Ω_β and g̃ = 0 elsewhere on Ω is smooth on Ω, with ∂̄g̃(σ, v) = ∂̄g(ξ)(v) on Ω_β.
3. W(s, ξ) = w(ξ, r(s, ξ)) is of class P and plurisubharmonic in disc form on Ω: near each point, r(s, ξ) = β_1(ξ) for a branch β_1 (EntireCurvesAndGeneralType §6.2(a)), so W = (w∘β_1)∘pr there, plurisubharmonic in disc form by (4) and composition with the projection pr, hence in viscosity form by (4); the viscosity form is local, and (4) on Ω gives the disc form.
4. φ(s, ξ) = l·ℓ(ξ) has Lev(φ; (s, ξ); (σ, v)) = l·FS((1, ξ); (0, v)) ≥ l·|v|²/(1 + |ξ|²)² (EntireCurvesAndGeneralType §4.2(a)), so (g̃, F, φ) with F = |∂̄g(ξ)|²·(1 + |ξ|²)²/l on Ω_β and F = 0 elsewhere is an admissible triple on Ω (14.4(a)). (16) gives h̃ holomorphic on Ω with ∫_Ω |g̃ − h̃|²e^(−(W+φ)) ≤ ∫_Ω F·e^(−(W+φ)).
5. Put h(ξ, t) = h̃(t, ξ) where (t, ξ) ∈ Ω and h = 0 elsewhere. For a branch (U′, β′) and ξ ∈ U′, the disc D_ξ = {s : |s − β′(ξ)|² < ρ_a(ξ)} has D_ξ × {ξ} ⊆ Ω with r = β′(ξ) on it, so h∘β′(ξ) = h̃(β′(ξ), ξ) is holomorphic, and W(s, ξ) = w∘β′(ξ) for s ∈ D_ξ. The sub-mean-value inequality in s (EntireCurvesAndGeneralType §3.2(c)(ii) with n = 1) gives π·ρ_a(ξ)·|h∘β′(ξ)|² ≤ ∫_(D_ξ) |h̃(s, ξ)|² dA(s); multiplying by e^(−(w∘β′ + lℓ)(ξ)) and integrating over U′ bounds ∫_(U′) ρ_a·|h∘β′|²·e^(−(w∘β′+lℓ)) by π^(−1)·∫_Ω |h̃|²e^(−(W+φ)), which is finite: the fibres of Ω_β over ξ lie in the disc |s − β(ξ)| ≤ 1, of area π, w∘β is bounded below on the support of g, and ∫_Ω |g̃|²e^(−(W+φ)) and ∫_Ω F·e^(−(W+φ)) are finite. So h is L² for (a, w + l·ℓ).
6. On D_ξ, for ξ ∈ B(ξ_0, r), g̃(s, ξ) = g(ξ), so the same inequality applied to g(ξ) − h̃(s, ξ) gives ρ_min·∫_(B(ξ_0,r)) |g − h∘β|²e^(−(w∘β+lℓ)) ≤ π^(−1)·∫_Ω F·e^(−(W+φ)) ≤ (c_1/l)·∫_(B(ξ_0,r)) |∂̄g|²e^(−(w∘β+lℓ)).

*Needs:* (4), (16), 13.1(a), 13.1(b), 14.4(a), 16.1; EntireCurvesAndGeneralType §§3.2(c), 4.2(a), 6.1, 6.2(a) and 6.2(b).

**Checks.**

- The constant of step 4: Lev(ℓ; ξ; v) = ((1 + |ξ|²)|v|² − |⟪ξ, v⟫|²)/(1 + |ξ|²)²; at ξ = (1, 0) ∈ ℂ² and v = e_1 it is 1/4 = |v|²/(1 + |ξ|²)², the lower bound being attained along ξ, and for v = e_2 it is 1/2.
- The factor ρ_a in 16.1(c) is the area of the disc D_ξ of step 5 divided by π: for the trivial cover P = t, D_ξ = {s : |s|² < ρ_a(ξ)}, on which r = 0, of area π·ρ_a(ξ).

### 16.3 Polynomial growth gives polynomials

**(26)** [step 26] Prove: for every Z there is e ∈ ℕ (e = d works) such that every h holomorphic on Z with |h(p)| ≤ B·(1 + |ξ|²)^a for p = (ξ, t) ∈ Z.pts, for some B and a ∈ ℕ, agrees on Z.pts with S/Δ^e for some S ∈ ℂ[ξ][t] with deg_t S < d. (AAC26, EqnRoot.lean, step 26; proof in AH/PlurisubharmonicWeights/NormIdentityKey.lean.)

Route (T1).

1. For ξ with Δ(ξ) ≠ 0, P(ξ, ·) has d distinct roots t_1(ξ), …, t_d(ξ), given near each such ξ by branches (EntireCurvesAndGeneralType §§6.1 and 6.2(a)). Let V(ξ) = (t_i^j)_(i,j) be the Vandermonde matrix (0 ≤ j < d) and H(ξ) = (h(ξ, t_i))_i. The functions A_j = (adj V·H)_j·det V, j < d, are symmetric in the roots, hence well defined, and holomorphic on {Δ ≠ 0}; and D_0 = (det V)² is the discriminant of P(ξ, ·), a polynomial in ξ (`Matrix.det_vandermonde`). On Z.pts, D_0(ξ)·h(ξ, t) = Σ_j A_j(ξ)·t^j.
2. The roots are bounded by a polynomial in |ξ| (EntireCurvesAndGeneralType §6.2(a)(iii)), so |A_j| is bounded on bounded subsets of {Δ ≠ 0} by a polynomial in |ξ|. The Riemann extension theorem across the zero set of the single polynomial Δ (`TauCeti.exists_analyticOnNhd_eqOn_sdiff_setOf_forall_eq_zero`) extends A_j to an entire function, with the same bound by density of {Δ ≠ 0}.
3. An entire function on ℂ^n bounded by a polynomial in |ξ| is a polynomial: by induction on n, for fixed (ξ_1, …, ξ_(n−1)) it is a polynomial in ξ_n of bounded degree (Mathlib `Differentiable.exists_eq_polynomial_eval_of_isBigO_pow`), whose coefficients are fixed linear combinations of its values at finitely many ξ_n (Lagrange interpolation), entire in the other variables with polynomial bounds.
4. With Δ = a_P·P + b·∂_tP, at the roots Δ(ξ) = b(ξ, t_i)·∂_tP(ξ, t_i), so Δ^d = N(b)·Π_i ∂_tP(ξ, t_i) = ±N(b)·D_0, with N(b) the norm of the class of b in the free ℂ[ξ]-module ℂ[ξ][t]/(P) (Mathlib `Algebra.norm`), a polynomial in ξ equal to Π_i b(ξ, t_i). So Δ^d·h = ±N(b)·Σ_j A_j·t^j on Z.pts: S = ±N(b)·Σ_j A_j·t^j and e = d.

*Needs:* 16.1(a); EntireCurvesAndGeneralType §§6.1 and 6.2(a); Tau Ceti `TauCeti.exists_analyticOnNhd_eqOn_sdiff_setOf_forall_eq_zero`; Mathlib `Differentiable.exists_eq_polynomial_eval_of_isBigO_pow`, `Matrix.det_vandermonde`, `Algebra.norm`, `Polynomial.Monic`.

**Checks.**

- e cannot be 0 in general. Take n = 1 and P = t(t − ξ): (2t − ξ)² = 4P + ξ², so Δ = ξ² is admissible, and Z.pts = {(ξ, 0), (ξ, ξ) : ξ ≠ 0}. The function h = t/ξ is 0 on the first sheet and 1 on the second, holomorphic on Z and bounded. A polynomial s_0(ξ) + s_1(ξ)·t equal to h on Z.pts would need s_0 = 0 and s_1 = 1/ξ; but Δ·h = ξ·t, so e = 1 works.
- The trivial cover P = t, Δ = 1: (26) says that an entire function with polynomial growth is a polynomial, Liouville's theorem with growth.

### 16.4 Many independent functions

**(27)** [step 27] Prove: let n ≥ 1 and w have local determinant bounds along the branches. There is a ∈ ℕ such that for every C ≥ 0 there is τ ∈ (0, 1] such that for all large m there are k ≥ C·τ·m^n functions h_1, …, h_k holomorphic on Z, each L² for (a, m·w + τm·ℓ), linearly independent as functions on Z.pts. (AAC26, EqnRoot.lean, step 27; proof in AH/AnalyticStepProofs/ArithmeticHyperbolic2.lean.)

Route (T1).

1. Let a be given by (25). Choose p_0 = (ξ_0, t_0) ∈ Z.pts (EntireCurvesAndGeneralType §6.2(a)(i)) and a branch (U, β) through it (EntireCurvesAndGeneralType §6.2(a)(iii)), and r > 0 with B̄(ξ_0, r) ⊆ U such that w∘β is bounded on B(ξ_0, r) and satisfies det ≥ c > 0 in the viscosity sense there (16.1(b)(ii), 12.1(a)). By (21) and (22) with ψ = ℓ, (B(ξ_0, r), w∘β, ℓ) has the bump property; (25) gives C_25 for this branch and polydisc.
2. Given C, apply the bump property with C′ = max(C, 4C_25): τ, and for large m functions g_1, …, g_k with k ≥ C′·τ·m^n. Put W_m = m·w + τm·ℓ, plurisubharmonic along the branches (16.1(b), whose first bullet rests on 12.2(d)(ii)), and write ‖·‖ for the norm of L²(B(ξ_0, r), e^(−W_m∘β)). For g = Σ_i c_i·g_i, the supports being disjoint, ∫|∂̄g|²e^(−W_m∘β) < (τm/C′)·‖g‖², so (25) with l = τm gives h_g holomorphic on Z, L² for (a, W_m), with ‖g − h_g∘β‖² ≤ (C_25/C′)·‖g‖² ≤ ‖g‖²/4.
3. Let H be the space of functions holomorphic on Z and L² for (a, W_m), and R : H → L²(B(ξ_0, r), e^(−W_m∘β)) the restriction h ↦ h∘β, defined since ρ_a is bounded below on B(ξ_0, r). If R(H) had dimension below k, the orthogonal projection of span(g_1, …, g_k) onto R(H) would have a nonzero kernel (Mathlib `LinearMap.ker_ne_bot_of_finrank_lt`), and a nonzero g in it would satisfy ‖g − R(h)‖ ≥ ‖g‖ for every h ∈ H, against step 2. So some h_1, …, h_k ∈ H have linearly independent restrictions, and they are linearly independent on Z.pts.

*Needs:* (21), (22), (25), 12.1(a), 12.2(d), 16.1; EntireCurvesAndGeneralType §6.2(a); Mathlib `LinearMap.ker_ne_bot_of_finrank_lt`.

**Checks.**

- The trivial cover with n = 1 and w = |ξ|²: the monomials ξ^j are holomorphic on Z and L² for (a, m|ξ|² + τm·ℓ) for every j, so the number of independent such functions is unbounded; (27) asks for C·τ·m of them.

### 16.5 Sup bounds from L² bounds

**(28)** [step 28] Prove: for all n, N, e, a ∈ ℕ, every Z and every X = (X_0, …, X_N) ∈ ℂ[ξ][t]^(N+1) with X_0 = Δ^e, there are E, E′ ∈ ℕ such that for every w : ℂ^n × ℂ → ℝ, every h holomorphic on Z and L² for (a, w), and all i, j ∈ ℕ and A ∈ ℝ with w(p) ≤ A + j·ℓ(ξ) − i·log|(X/Δ^e)(p)|² on Z.pts, there is B with

    |Δ(ξ)^E·h(p)|²·|(X/Δ^e)(p)|^(2i) ≤ B·(1 + |ξ|²)^(j+E′)   for p = (ξ, t) ∈ Z.pts.

The order of the quantifiers is part of the statement: E and E′ do not depend on h, w, i, j or A. No plurisubharmonicity of w is assumed. (AAC26, EqnRoot.lean, step 28; proof in AH/AnalyticStepProofs/AndEventuallyGeAtTop.lean.)

Route (T1). Since X_0/Δ^e = 1, |X/Δ^e|² ≥ 1, and |X/Δ^e|^(2i) = Σ_(|α|=i) (i choose α)·|(X/Δ^e)^α|², each (X/Δ^e)^α being holomorphic on Z. Fix a″ ≥ a admissible in EntireCurvesAndGeneralType §6.2(a)(iii). For p = (ξ_0, t_0) ∈ Z.pts that clause gives a branch β on B(ξ_0, s), s = ρ_(a″)(ξ_0) ≤ 1, with |Δ(ξ_0)| ≤ 2|Δ(ξ)| there. The sub-mean-value inequality on the polydisc (EntireCurvesAndGeneralType §3.2(c)(ii)), applied to each holomorphic (h·(X/Δ^e)^α)∘β and summed, gives

    |h(p)|²·|(X/Δ^e)(p)|^(2i)·(πs²)^n ≤ ∫_(B(ξ_0,s)) |h∘β|²·|(X/Δ^e)∘β|^(2i) ≤ e^A·∫_(B(ξ_0,s)) |h∘β|²·e^(−w∘β)·(1 + |ξ|²)^j,

which is at most e^A·(2n + 2)^j·(1 + |ξ_0|²)^j·B_h/min over B(ξ_0, s) of ρ_a. Here ρ_a ≥ (|Δ(ξ_0)|/2)^a·((2n + 2)(2 + |ξ_0|²))^(−a²) on B(ξ_0, s), and s^(−2n) = (2 + |ξ_0|²)^(2na″²)·|Δ(ξ_0)|^(−2na″). Multiplying by |Δ(ξ_0)|^(2E) with 2E ≥ a + 2na″ and bounding |Δ|^(2E−a−2na″) by a power of 2 + |ξ_0|² gives the bound with E′ = a² + 2na″² + E·deg Δ, deg the total degree; B depends on h, j and A.

*Needs:* 16.1(a), 16.1(c); EntireCurvesAndGeneralType §§3.2(c), 6.1 and 6.2(a).

**Checks.**

- The trivial cover, n = 1, X = (1), a = 0: for h = ξ^q and w = j·ℓ, h is L² for (0, w) exactly when j ≥ q + 2 (∫|ξ|^(2q)(1 + |ξ|²)^(−j) dλ < ∞ iff j > q + 1), and the conclusion |ξ|^(2q) ≤ B·(1 + |ξ|²)^(j+E′) holds.

### 16.6 Polynomials with growth bounds

**(29)** [step 29] Prove: let n ≥ 1, N, e, b ∈ ℕ, X = (X_0, …, X_N) ∈ ℂ[ξ][t]^(N+1) with X_0 = Δ^e, a ≥ 0 and A real, and let w have local determinant bounds along the branches with w(p) ≤ A + a·ℓ(ξ) − b·log|(X/Δ^e)(p)|² on Z.pts. For every C ≥ 0 there are τ ∈ (0, 1] and E ∈ ℕ such that for all large m there are k ≥ C·τ·m^n polynomials S_1, …, S_k ∈ ℂ[ξ][t], linearly independent over ℂ, with deg_t S_i < d and, for some B_i,

    |S_i(p)|²·|(X/Δ^e)(p)|^(2bm) ≤ B_i·(1 + |ξ|²)^(⌈m(a+τ)⌉+E)   for p = (ξ, t) ∈ Z.pts.

The order of the quantifiers is part of the statement: τ and E come after C and before m. (AAC26, EqnRoot.lean, step 29; the implication in AH/PlurisubharmonicWeights/ConeConditionPtsConditionCondition.lean; proof in AH/AnalyticStepProofs/TotalDegr.lean.) Lean: `BranchedCoverData.exists_linearIndependent_growth`, with |X/Δ^e|² as `BranchedCoverData.quotNormSq` and the values S(p) as `evalAt`.

Route (T1). Let a′ ∈ ℕ be given by (27), E_28 and E′_28 by (28) for (n, N, e, a′, Z, X), and e_26 by (26). Given C, (27) gives τ, and for large m functions h_1, …, h_k holomorphic on Z, L² for (a′, W_m) with W_m = m·w + τm·ℓ, linearly independent on Z.pts, k ≥ C·τ·m^n. As ℓ ≥ 0, W_m ≤ mA + j·ℓ − i·log|X/Δ^e|² with i = bm and j = ⌈m(a + τ)⌉, so (28) gives |Δ^(E_28)·h_i|²·|X/Δ^e|^(2bm) ≤ B·(1 + |ξ|²)^(j+E′_28). As |X/Δ^e| ≥ 1, Δ^(E_28)·h_i has polynomial growth, and (26) gives S_i with deg_t S_i < d and S_i = Δ^(e_26+E_28)·h_i on Z.pts. With |Δ(ξ)|² ≤ c_Δ·(1 + |ξ|²)^(deg Δ), the bound holds with E = E′_28 + e_26·deg Δ, independent of m. A relation Σ c_i·S_i = 0 gives Σ c_i·h_i = 0 on Z.pts, where Δ ≠ 0, so c = 0.

*Needs:* (26), (27), (28), 16.1.

**Checks.**

- The trivial cover P = t, Δ = 1, X = (1), b = 0, w = a·ℓ with a > 0: w has local determinant bounds (its Levi matrix has determinant a^n·(1 + |ξ|²)^(−(n+1)) > 0), and the conclusion asks for C·τ·m^n independent polynomials of degree at most D = ⌈m(a + τ)⌉ + E. There are binom(D + n, n) ≥ (m·a)^n/n! of them, which is at least C·τ·m^n once τ ≤ a^n/(C·n!).
- The growth a·ℓ is necessary: on the trivial cover a weight w ≤ A with local determinant bounds would be plurisubharmonic and bounded above on ℂ^n (16.1(b), (4)), hence constant on every complex line by Liouville's theorem for subharmonic functions, hence constant; but a constant has det ≥ c > 0 at no point. So the hypothesis cannot hold with a = 0 and b = 0, consistently with the count above.

### Examples

- The trivial cover P = t, Δ = 1, on which (26) is Liouville's theorem with polynomial growth and (29) counts polynomials of degree about m(a + τ) in n variables.
- The double cover P = t² − ξ with Δ = 4ξ, on which t is holomorphic on Z and not a function of ξ (16.1) and on which (26) holds with e = 0; and the crossing cover P = t(t − ξ) with Δ = ξ², on which e = 0 fails (16.3).

### Dependencies

Layers 12–15 ((4), (16), (21), (22), 12.1(a), 12.2(d), 13.1(a), 13.1(b), 14.4(a)); EntireCurvesAndGeneralType §§3.2(c), 4.2(a), 6.1, 6.2(a) and 6.2(b); Tau Ceti (the Riemann extension theorem); Mathlib (Liouville's theorem with polynomial growth, Vandermonde determinants, norms of finite free algebras).

## Downstream consumers

- EntireCurvesAndGeneralTypePartIV (the fourth part of the family: the derivative bound from the absence of entire curves, the envelope condition from sections, the weight at the threshold and the family's two theorems) uses 12.1(a)–(c) (class P and the bound det ≥ c in the viscosity sense), (58) for the weight at the threshold, 16.1(b) (local determinant bounds along the branches) and (29) for the count of sections.
- Through EntireCurvesAndGeneralTypePartIV, every consumer of the family's two theorems.
- Several statements of Layers 12–16 are general facts outside the family. The viscosity bounds of 12.1–12.2, the equivalence (4), the viscosity sub-mean-value inequality (6), the mollification bounds (7) and (9) (Layers 12 and 13) and the bump property (21) (Layer 15) belong to the theory of viscosity solutions of complex Monge–Ampère equations; (20) (Layer 15) is a packing lemma for sets of positive outer measure; (26) and (28) (Layer 16) are statements about analytic covers of ℂ^n.

## Scope and ownership

This roadmap owns:

- functions of class P, the bound det ≥ c at a point and in the viscosity sense, and the matrix reading of the bound (Layer 12, 12.1–12.2);
- the upper semicontinuity of the infimum of supersolutions, the regular level sets of scale-invariant functions on a cone, the smooth minimum and the bump of supersolutions, and the viscosity bound of the envelope (Layer 12, 12.3–12.6);
- plurisubharmonic functions in disc form and in viscosity form on open subsets of ℂ^n, their equivalence and their comparison with SingularHermitianMetricsAndL2Methods §0.1, the C² criterion for both, the sub-mean-value inequality of viscosity subharmonic functions on balls, circled mollifiers, and the determinant and second-order bounds of mollifications (Layer 13);
- the uniform integrability (10), the weighted a priori inequality for ∂̄ in coordinates, Weyl's lemma for ∂̄ in n variables, admissible triples, the cut-off existence theorem on arbitrary open sets, and the L² existence theorems on pseudoconvex open sets with a smooth weight and with an extra plurisubharmonic weight (Layer 14);
- the holomorphic approximation of a smooth weight, peak functions with Gaussian decay, the packing near a set of positive outer measure, the bump property and its twist (Layer 15);
- functions holomorphic on branched-cover data, the branch conditions on weights, L² bounds along the branches, the correction to functions holomorphic on the cover, polynomiality under polynomial growth, many independent functions, sup bounds from L² bounds and many independent polynomials with growth bounds (Layer 16).

Stated elsewhere and used here, not restated:

- EntireCurvesAndGeneralType, the base of the family: §3.1(b) (the Green formula on the disc), §3.2(c) (the polydisc sub-mean-value inequality and normal families), §3.3(d) (pseudoconvex open sets of ℂ^n), §4.1 (cones, frames, F_χ), §4.2(a) (the Levi form of log|·|² and Gram(MB) = |det M|²·Gram(B)), §4.3(b) (the geometry of a cone), §4.4 (curvature fields), §4.5 (scale-invariant functions, Φ, ω and the clauses (d)(ii) and (d)(iii)), §4.6(f) (invariant extensions), §6.1 (branched-cover data) and §6.2 (branches and the pseudoconvex neighbourhood with a holomorphic root).
- EntireCurvesAndGeneralTypePartII §8.2 (supersolutions at a level and their infimum) and §8.3 ((43): constant supersolutions, scaling and stability).
- SingularHermitianMetricsAndL2Methods §0.1 (plurisubharmonic functions with values in [−∞, ∞) and the C² criterion), §0.3(a) (radial regularisation), §1.2 (Skoda's uniform integrability), §3.1 (the pseudoconvexity it uses), §3.7(a) (the sub-mean-value inequality with a weight) and §3.8 (Hörmander's estimate with the datum measured by the Levi form).
- PDE §3.2a (subharmonic functions with values in [−∞, ∞)), whose class (6) reaches from the viscosity side.
- FiniteDifferenceStabilityAndMethodOfLines §8.1 (viscosity sub- and supersolutions of second-order equations F(x, u, Du, D²u) = 0 on a set), of which the bound det ≥ c in the viscosity sense (12.1(c)), the viscosity form of plurisubharmonicity (13.1(b)) and the hypothesis of (6) are particular equations.
- The Tau Ceti Levi form and Wirtinger derivatives, Weyl's lemma, harmonic extension and mean values on balls, the Morse–Sard theorem, the Riemann extension theorem across the common zero set of holomorphic functions, and the Gram-determinant calculus (Exact supplier contracts, below).

Boundaries with neighbours:

- *Plurisubharmonic functions and L² methods.* SingularHermitianMetricsAndL2Methods owns plurisubharmonic functions with values in [−∞, ∞), their radial regularisation, the Riesz representation on balls, Skoda's theorem, Hörmander's estimates, the twisted Bochner–Kodaira–Nakano inequality and peak sections on Kähler manifolds, in SingularHermitianMetricsAndL2Methods §§0.1, 0.3(a), 0.3a, 1.2, 3.1, 3.8, 3.2 and 9.1. Of the last two, (11) is the flat, trivial-bundle case read on (0,1)-forms, with η ≡ 1 and in the limit λ → 0, and (19) a local form with Gaussian decay on polydiscs, uniform in the radius. It excludes Monge–Ampère operators on singular weights. SingularHermitianMetricsAndL2Methods §3.8a, the solution of least norm against a second weight of bounded gradient, is an estimate on pseudoconvex sets of the type of Donnelly–Fefferman and Berndtsson; (14) is an existence theorem on an arbitrary open set, with cut-off functions whose gradients the second weight controls, and is not that estimate. This roadmap states the real-valued forms its consumers use: the disc and viscosity forms, circled mollifiers, the polydisc normalisations, and the weights of the bump property, and it compares its plurisubharmonic functions with SingularHermitianMetricsAndL2Methods §0.1 in 13.1(d).
- *Complex Monge–Ampère equations.* ComplexHessianEquations excludes viscosity solutions and Bedford–Taylor theory; OptimalTransport has viscosity solutions of the real Monge–Ampère equation with convex test functions (Tau Ceti `TauCeti.IsMongeAmpereViscositySolution`), a different equation and a different test class. HamiltonJacobiAndConservationLaws excludes second-order equations in the viscosity sense. FiniteDifferenceStabilityAndMethodOfLines §8.1 owns viscosity sub- and supersolutions of general second-order equations, relative to a set, which it uses for the convergence of monotone schemes. The bound det ≥ c in the viscosity sense, read as that roadmap's subsolutions of one degenerate elliptic operator (12.1(c)), and its consequences are owned here.
- *Subharmonic functions.* PDE §3.2a owns upper semicontinuous subharmonic functions defined by sphere means and excludes viscosity solutions; (6) proves that a function subharmonic in the viscosity sense on a ball is subharmonic in the sense of PDE §3.2a. The pinned `TauCeti.SubharmonicOn` concerns continuous functions with the local sub-mean-value inequality on balls; (6) concerns upper semicontinuous functions, which that notion does not cover.
- *Weyl's lemma for ∂̄.* PseudoholomorphicCurveAnalysis §3.2 has the one-variable regularity of ∂̄ on planar domains, and Tau Ceti has its case ∂̄u = 0 (`TauCeti.HasWeakConjWirtingerDerivOn.exists_differentiableOn_ae_eq`); (13) is the n-variable statement.
- *The ∂̄ equation on polydiscs.* Tau Ceti solves a smooth ∂̄-closed (0,q)-form on a polydisc by a smooth form, the Dolbeault–Grothendieck lemma in coordinates (`TauCeti.exists_contDiffOn_delBarCoeff_eq_of_polydisc`), with no estimate; the existence theorems (14), (15) and (16) are weighted L² estimates and are not that lemma.
- *The Riemann extension theorem.* ComplexKahlerGeometry §3.5 states the local Riemann extension theorem on open subsets of ℂ^n; its local form is the pinned `TauCeti.exists_analyticOnNhd_eqOn_sdiff_setOf_forall_eq_zero`, which (26) uses.
- *Supersolutions.* EntireCurvesAndGeneralTypePartII defines supersolutions and their infimum and proves only the finiteness of the infimum from above; the matrix lemma 12.2(d)(i) is the argument inside the route of EntireCurvesAndGeneralTypePartII §8.2(e), stated once here.
- *The later part.* EntireCurvesAndGeneralTypePartIV, the fourth part, applies (58) along the branches of a cover at the threshold weight and (29) to count sections, and proves the family's two theorems, which are outside this roadmap; no statement here depends on them.

## Exact supplier contracts

### From Mathlib

- Semicontinuity and compactness: `UpperSemicontinuousOn`, `UpperSemicontinuousOn.exists_isMaxOn`, `upperSemicontinuousOn_iInf` (`Mathlib/Topology/Semicontinuity/Basic.lean`), `IsCompact.elim_nhds_subcover`, `IsCompact.exists_isMinOn`; used in Layers 12, 13 and 15.
- Matrices: `Matrix.IsHermitian.eigenvalues`, `Matrix.IsHermitian.det_eq_prod_eigenvalues` (`Mathlib/Analysis/Matrix/Spectrum.lean`), `Matrix.PosSemidef`, `Matrix.det_vandermonde` (`Mathlib/LinearAlgebra/Vandermonde.lean`), `Real.geom_mean_le_arith_mean_weighted` (`Mathlib/Analysis/MeanInequalities.lean`), `LinearMap.ker_ne_bot_of_finrank_lt`; used in 12.2, (8), (26) and (27).
- Measure and integration: `MeasureTheory.lintegral`, `MeasureTheory.lintegral_liminf_le`, `MeasureTheory.toMeasurable`, `MeasureTheory.measure_toMeasurable`, `MeasureTheory.Measure.measure_toMeasurable_inter_of_sfinite` (`Mathlib/MeasureTheory/Measure/Typeclasses/SFinite.lean`), `MeasureTheory.tendsto_measure_iUnion_atTop` (`Mathlib/MeasureTheory/Measure/Continuity.lean`), `IsUnifLocDoublingMeasure.ae_tendsto_measure_inter_div` (`Mathlib/MeasureTheory/Covering/DensityTheorem.lean`), `MeasureTheory.tendstoUniformlyOn_of_ae_tendsto` (`Mathlib/MeasureTheory/Function/Egorov.lean`), `Vitali.exists_disjoint_subfamily_covering_enlargement_ball` (`Mathlib/MeasureTheory/Covering/Vitali.lean`), `MeasureTheory.integral_integral_swap`, `MeasureTheory.Measure.toSphere`, `MeasureTheory.Lp`, `MeasureTheory.convolution`, `HasCompactSupport.contDiff_convolution_left` (`Mathlib/Analysis/Calculus/ContDiff/Convolution.lean`), `integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable` (`Mathlib/Analysis/Calculus/LineDeriv/IntegrationByParts.lean`), `hasFDerivAt_integral_of_dominated_of_fderiv_le`; the volume of `EuclideanSpace ℂ (Fin n)` (`measureSpaceOfInnerProductSpace`, `Mathlib/MeasureTheory/Measure/Haar/OfBasis.lean`; `OrthonormalBasis.volume_parallelepiped`, `Mathlib/MeasureTheory/Measure/Haar/InnerProductSpace.lean`); used in Layers 13–15 and in the statements of (19), (21) and 15.4(a).
- Analysis: `Real.circleAverage` (`Mathlib/MeasureTheory/Integral/CircleAverage.lean`), `DiffContOnCl.circleAverage` (`Mathlib/Analysis/Complex/MeanValue.lean`), `AddCircle.span_fourier_closure_eq_top` (`Mathlib/Analysis/Fourier/AddCircle.lean`), `Differentiable.exists_eq_polynomial_eval_of_isBigO_pow` (`Mathlib/Analysis/Complex/Liouville.lean`: an entire function of ℂ that is O(z^n) is a polynomial of degree at most n), `differentiableAt_iff_restrictScalars`, `ContDiffBump`, `Real.smoothTransition`, `taylor_mean_remainder_lagrange`, `InnerProductSpace.toDual` (the Riesz representation theorem); used in Layers 12–16.
- Algebra: `Algebra.norm`, `Polynomial.Monic`; used in (26).

### From Tau Ceti

- `TauCeti.leviForm`, `TauCeti.re_leviForm_apply`, `TauCeti.leviForm_comp_apply`, `TauCeti.leviForm_scalar_comp_apply`, `TauCeti.leviForm_re_eq_zero` (`TauCeti/Analysis/Complex/LeviForm/Basic.lean`), `TauCeti.toMatrix₂_leviForm` (`TauCeti/Analysis/Complex/Wirtinger/LeviForm.lean`), `TauCeti.wirtingerDeriv`, `TauCeti.conjWirtingerDeriv` (`TauCeti/Analysis/Complex/Wirtinger/Basic.lean`), with the conventions of EntireCurvesAndGeneralType; used throughout.
- `TauCeti.WeaklyHarmonicOn.exists_harmonicOnNhd_ae_eq` (`TauCeti/Analysis/InnerProductSpace/Harmonic/Weyl.lean`: a weakly harmonic function with values in a finite-dimensional real normed space on an open subset of a finite-dimensional real inner product space agrees almost everywhere with a harmonic function), and its one-variable ∂̄ form `TauCeti.HasWeakConjWirtingerDerivOn.exists_differentiableOn_ae_eq` (`TauCeti/Analysis/Complex/Wirtinger/Weyl.lean`); used in (13).
- `TauCeti.exists_harmonicOnNhd_ball_continuousOn_closedBall_eqOn_sphere` (`TauCeti/Analysis/PDE/PoissonIntegral/Ball.lean`: continuous data on a sphere of a finite-dimensional real inner product space have a harmonic extension continuous on the closed ball) and `InnerProductSpace.HarmonicOnNhd.integral_toSphere_eq_of_continuousOn` (`TauCeti/Analysis/InnerProductSpace/Harmonic/MeanValue/Basic.lean`: the mean-value property on the boundary sphere); used in (6).
- `TauCeti.addHaar_image_criticalPoints_eq_zero` (`TauCeti/Analysis/Calculus/Sard/OutermostStratum.lean`: the Morse–Sard theorem on a set, for maps of class C^k at each point with k > dim E − dim F); used in (54).
- `TauCeti.exists_analyticOnNhd_eqOn_sdiff_setOf_forall_eq_zero` (`TauCeti/Analysis/Complex/RiemannExtension.lean`: a holomorphic function bounded near the common zero set of a family of analytic functions on an open subset of a finite-dimensional complex space extends analytically across it); used in (26).
- `Matrix.det_gram_sum_smul` (`TauCeti/Analysis/InnerProductSpace/Gram/ChangeOfFamily.lean`: Gram(MB) = |det M|²·Gram(B)); used in (58).
- `TauCeti.fubiniStudyHermitian` (`TauCeti/Analysis/InnerProductSpace/FubiniStudy.lean`: the homogeneous Fubini–Study form H_z(v, w) = (|z|²·⟪v, w⟫ − ⟪v, z⟫·⟪z, w⟫)/(π·|z|⁴), zero at z = 0); FS(y; V) is π times the real part of H_y(V, V), that is (|y|²·|V|² − |⟪y, V⟫|²)/|y|⁴, with no factor 1/π as the Conventions say; used in the statement of (58), through the forms ω_(δ,φ).
- For comparison only: `TauCeti.IsMongeAmpereViscositySolution` (`TauCeti/Analysis/Convex/MongeAmpere/Viscosity.lean`), the real Monge–Ampère notion with convex test functions; `TauCeti.SubharmonicOn` (`TauCeti/Analysis/InnerProductSpace/Harmonic/Subharmonic.lean`), continuous subharmonic functions; `TauCeti.exists_contDiffOn_delBarCoeff_eq_of_polydisc` (`TauCeti/Analysis/Complex/Wirtinger/Polydisc.lean`), the smooth Dolbeault–Grothendieck lemma on polydiscs.

### From TauCetiRoadmap.EntireCurvesAndGeneralType

- §3.1(b)(i): m(u) − u(0) = ∫_𝔻 G·Lev(u; z; 1) dA for u of class C² near the closed disc. Used in 13.1(e), (4), (9).
- §3.2(c): (ii) for h holomorphic on Ω and B(y, s) ⊆ Ω, |h(y)|²·λ(B(y, s)) ≤ ∫_(B(y,s)) |h|² dλ; (iii) normal families in eventual form. Used in (19), (25), (28).
- §3.3(d): an open Ω ⊆ ℂ^n is pseudoconvex if it has a smooth exhaustion with nonnegative Levi form; the Checks of §3.3 give the exhaustion Σ_i −log(R² − |z_i|²) of the polydisc B(0, R). Used in (15), (16), (19).
- §4.1, §4.2(a), §4.3(b)(i)–(vi), §4.4, §4.5 with (d)(ii), (d)(iii), §4.6(f): cones, frames and F_χ; Lev(log|·|²; y; V) = FS(y; V) and Gram(MB) = |det M|²·Gram(B); the compact unit slice, polynomial fields σ_1, …, σ_R spanning every T_y, scaling, a frame through every point, charts through frames and their local surjectivity; curvature fields; scale-invariant functions with the bound |ω_(δ,φ)|, |Lev(φ)| ≤ b·FS and the Levi form of Φ_(δ,φ) along framed curves; invariant extensions of functions on a chart. Used in Layer 12 and in (25).
- §6.1, §6.2(a)(i)–(iii), §6.2(b): branched-cover data, branches, their existence on polydiscs of radius ρ_a with |Δ(ξ_0)| ≤ 2|Δ(ξ)|, polynomial bounds on the roots, and a pseudoconvex Ω ⊆ ℂ × ℂ^n with a holomorphic root r and a ∈ ℕ. Used in Layer 16.

### From TauCetiRoadmap.EntireCurvesAndGeneralTypePartII

- §8.2: (a) supersolutions at level δ at a point (for functions of class C² near it) and on the cone (scale-invariant functions that are supersolutions at every point of pts); (b) their infimum φ_min,δ ∈ [−∞, +∞], invariant under nonzero scalars and at most every supersolution. Used in Layer 12.
- §8.3, (43): (i) constant supersolutions, so that φ_min,δ < +∞ for n ≥ 1; (iii) scaling, and supersolutions at a point from a negative value of ω_(δ,φ) on T_y; (iv) stability on compact sets under small C² perturbations. Used in (e), (55), (56).

### From TauCetiRoadmap.SingularHermitianMetricsAndL2Methods

- §0.1: plurisubharmonic functions on open sets with values in [−∞, ∞), characterised on open subsets of ℂ^n by subharmonicity on complex lines, with the C² criterion. Used in 13.1(d), (15).
- §0.3(a): for u plurisubharmonic and a radial mollifier, u ∗ ρ_ε is smooth and plurisubharmonic where defined and decreases to u. Used in (16).
- §1.2, the uniform statement: for A > 0 there are α(n, A) > 0 and C with ∫_(B(0,1)) e^(−αu) ≤ C for plurisubharmonic u ≤ 0 on B(0, 2) with ∫_(B(0,2)) (−u) ≤ A (Euclidean balls). Used in (10).
- §3.1: pseudoconvexity as a continuous plurisubharmonic exhaustion. Used in (15).
- §3.7(a): |f(a)|²e^(−φ(a)) ≤ (n!/(π^n r^(2n)))·e^(Ar²)·∫_(B(a,r)) |f|²e^(−φ) when A|z − a|² − φ is plurisubharmonic. Used in (19).
- §3.8: on a pseudoconvex Ω ⊆ ℂ^n with φ plurisubharmonic of class C², every ∂̄-closed (0,1)-form v with L²_loc coefficients and ∫|v|²_(i∂∂̄φ)e^(−φ) < ∞ is ∂̄u with ∫|u|²e^(−φ) ≤ ∫|v|²_(i∂∂̄φ)e^(−φ). Used in (15), (16), (19).

### From TauCetiRoadmap.PDE

- §3.2a: subharmonic functions with values in [−∞, ∞) on open subsets of ℝ^n, defined by the sub-mean-value inequality on spheres, with local integrability and the mean-value inequalities on balls. Used in 13.1(d) and (6).

### From TauCetiRoadmap.FiniteDifferenceStabilityAndMethodOfLines

- §8.1: for a real inner product space E, F : E × ℝ × E* × (bilinear forms on E) → ℝ and K ⊆ E, u is a viscosity subsolution of F(x, u, Du, D²u) = 0 on K when F(x_0, u(x_0), Dφ(x_0), D²φ(x_0)) ≤ 0 at every x_0 ∈ K at which u − φ has a local maximum relative to K, φ smooth. Used in 12.1(c), 13.1(b) and the reading of the hypothesis of (6), with K open, where the local maximum relative to K is a local maximum.

## References

- [AAC26] Levent Alpöge (original release); Andrew V. Sutherland (readable edition), *Readable edition of the Alpöge–Anonymous–Claude Lean proofs*, project 04-bombieri-lang-heights-hypersurfaces, 2026, GitHub repository AndrewVSutherland/alpoge-anon-claude at commit 91ea0fd, Apache-2.0. A machine-written Lean development over Mathlib, unrefereed; cited by file and by the step numbering of AH/AnalyticStepProofs/BirationalData.lean for definitions, statements and proof routes in Layers 12–16.
- [DemaillyCADG] Jean-Pierre Demailly, *Complex Analytic and Differential Geometry*, author's version of 21 June 2012 (Institut Fourier, Grenoble): Chapter VII, Theorem 1.2 and (2.1) (the Bochner–Kodaira–Nakano identity and inequality), Chapter VIII, Theorem 1.2 (the abstract existence theorem for L² estimates), (4.2) and Theorem 4.5, and §6 (Hörmander's estimates); cited for the classical forms of (11) and (14).
