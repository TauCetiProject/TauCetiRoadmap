# Roadmap: entire curves and general type, part IV

**Summary.** This roadmap is the fourth and last part of a four-part family about a field k with a ring homomorphism ι : k → ℂ. A projective variety V over k is a homogeneous prime ideal I of k[X_0, …, X_M], not containing every X_i, with its function field k(V); its punctured complex cone S(V) ⊆ ℂ^(M+1) is the set of nonzero common zeros of the images of the elements of I. Neither V nor k is restricted further. This part proves the family's two theorems.

The headline theorems:

- *Theorem A.* If V has dimension n and S(V) carries no entire curve (every holomorphic map ℂ → ℂ^(M+1) with values in S(V) has pairwise proportional values), then k(V) is of general type over k in dimension n: there are m ≥ 0 and pluricanonical forms ω_0 ≠ 0, ω_1, …, ω_n of weight m, regular at every valuation ring of k(V) containing k, with ω_i = g_i·ω_0 for some g_1, …, g_n algebraically independent over k.
- *Theorem B.* The same conclusion holds if S(V) is hyperbolic modulo the zero set of a homogeneous form G not vanishing on V: two points of S(V) at chain pseudo-distance 0 are proportional unless both lie on G = 0.
- *Brody's lemma on a cone.* If S ⊆ ℂ^N ∖ {0} is stable under nonzero scalars, S ∪ {0} is closed and S carries no entire curve, there is D ≥ 0 with FS(X(0); X′(0)) ≤ D for every holomorphic map X from the unit disc into S, FS being the Fubini–Study length.
- *General type from local derivative bounds.* Let x = (1, x_1, …, x_M), with nonzero entries, generate K over k, of transcendence degree n, and let C be a smooth cone of dimension n whose points are the nonzero common zeros of the homogeneous relations of x. Let h be a polynomial over k with h(x) ≠ 0. If every point of C off the zero set of h^ι has a neighbourhood on which the discs in C centred there have uniformly bounded Fubini–Study derivative at the centre, then K is of general type over k in dimension n.

Theorems A and B, in this generality, have one source: a machine-written Lean development that has not been refereed (see the References). For k = ℂ, Theorem A gives the half of Lang's conjecture on hyperbolic varieties that passes from hyperbolicity to general type, a half that Demailly's survey obtains only from the general type conjecture of Green and Griffiths (see the remark after Theorem A).

EntireCurvesAndGeneralType, the base, supplies projective varieties, entire curves, chains, general type, models, smooth cones, sections of a model and framed maps from branched covers to cones; EntireCurvesAndGeneralTypePartII the derivative bound and the envelope condition at a point and the supersolution bound; EntireCurvesAndGeneralTypePartIII the viscosity Monge–Ampère bound of the infimum of supersolutions and many polynomials with growth bounds from a weight; Mathlib and Tau Ceti the Borel–Carathéodory theorem, the Dirichlet problem and the maximum principle on discs, and Jensen's formula.

Below, Layer 17 proves Brody's lemma on a cone by reparametrising discs and normalising their lifts; Layer 18 transports local derivative bounds through polynomial maps b ∘ a = h·id, from sets without entire curves and from sets hyperbolic modulo a subset, and builds such maps between the cone of a model and S(V); Layer 19 derives the envelope condition from one nonzero section; Layer 20 builds the weight at the threshold level; Layer 21 counts sections and proves Theorems A and B.

## Conventions

- **Numbering.** The four parts are numbered continuously: Layer k of this roadmap is §k of the family (k = 17, …, 21), after Layers 1–6 of EntireCurvesAndGeneralType, 7–11 of EntireCurvesAndGeneralTypePartII and 12–16 of EntireCurvesAndGeneralTypePartIII. Each statement carries, in bold, the label by which it is cited: a clause letter of its layer ((a), (b), …) or the step number of the source development ((59), (62)); the definitions that open a section are cited by the section number. Clause 17.1(d) is this roadmap's own; the other labels are the family's. Theorems A and B are 21.2 and 21.3.
- **Fields.** k is a field with a ring homomorphism ι : k → ℂ (Mathlib `Algebra k ℂ`); ι is injective, so k has characteristic 0. For a polynomial P over k, P^ι is P with ι applied to its coefficients. K is a field extension of k. Projective varieties, function fields, S(V), general type in dimension n, models, data and sections H(E, j) are those of EntireCurvesAndGeneralType §§1.1, 1.4, 2.1 and 5.2.
- **Points and norms.** As in EntireCurvesAndGeneralType (Conventions): points and vectors of ℂ^N live in `EuclideanSpace ℂ (Fin N)`, ⟪u, v⟫ = Σ_i conj(u_i)·v_i is conjugate-linear in the first argument, |v| is the Euclidean norm and ‖v‖_∞ = max_i |v_i|. For y ≠ 0, FS(y; V) = (|y|²·|V|² − |⟪y, V⟫|²)/|y|⁴ carries no factor 1/π: FS(e_1; e_2) = 1 in ℂ², while `TauCeti.fubiniStudyHermitian ℂ e_1 e_2 e_2` is 1/π. FS(y; cV) = |c|²·FS(y; V) by the formula, and FS(cy; cV + ay) = FS(y; V) for c ≠ 0 (EntireCurvesAndGeneralType §4.2(a)).
- **Discs.** 𝔻 is the open unit disc, 𝔻̄ its closure, 𝕋 the unit circle and m(u) = `Real.circleAverage u 0 1` the circle mean; an integer weight m of sections multiplies with a dot (m·u), so m(u) is always the circle mean. "X : 𝔻 → S holomorphic" means a map X : ℂ → ℂ^N, complex differentiable on 𝔻, with X(z) ∈ S for z ∈ 𝔻; "near 𝔻̄" means on an open set containing 𝔻̄. Lev(u; z; 1) = Δu(z)/4 for a real function u of one complex variable, the real part of `TauCeti.leviForm u z 1 1`.
- **Discs in a set.** S ⊆ ℂ^N has no entire curve and is hyperbolic modulo Θ ⊆ ℂ^N in the sense of EntireCurvesAndGeneralType §1.2(b) and §1.2(c); d_S is the chain pseudo-distance of EntireCurvesAndGeneralType §1.2(c), built from discs X : 𝔻 → S and the lengths log((1 + |a|)/(1 − |a|)).
- **Cones and supersolutions.** (C, K) is a cone of dimension n in ℂ^N with a curvature field (EntireCurvesAndGeneralType §§4.1 and 4.4); pts, T_y, frames, Gram and Φ_(δ,φ)(y, Q) = (1 + δ)·log Gram(Q) − (n + 1 − δ)·log|y|² + φ(y) are those of EntireCurvesAndGeneralType §§4.1, 4.2 and 4.5. A point x ∈ pts has derivative bound D, and satisfies the envelope condition at level δ, in the sense of EntireCurvesAndGeneralTypePartII §8.4(c) and §8.4(d); supersolutions at level δ and their infimum φ_min,δ ∈ [−∞, +∞] are those of EntireCurvesAndGeneralTypePartII §8.2.
- **Weights.** Class P, the bound det ≥ c in the viscosity sense, and local determinant bounds along the branches of a weight w : ℂ^n × ℂ → ℝ are those of EntireCurvesAndGeneralTypePartIII §12.1 and §16.1(b)(ii).
- **Branched covers and framed maps.** Z = (P, Δ) is branched-cover data in n variables with points Z.pts (EntireCurvesAndGeneralType §6.1). A branch is written (U, β), as in EntireCurvesAndGeneralTypePartIII: U ⊆ ℂ^n open and β holomorphic on U with (ξ, β(ξ)) ∈ Z.pts. ℓ(ξ) = log(1 + |ξ|²). A framed map u from Z to C (EntireCurvesAndGeneralType §6.5) comes with numbers l_(i,α) and a comparison constant B; F(p) = (u_0(p), …, u_n(p)) is its frame at p, u = u_0, and P_l is the form of 19.1.
- **Letters.** D is a derivative bound, never the disc. h is a polynomial on the side of the cone (a polynomial on ℂ^N in Layer 18, a polynomial over k in Layer 21), and q a nonzero polynomial in ξ ∈ ℂ^n. In Layer 19, f and g are homogeneous polynomials; in Layer 17, f is an entire curve. τ ∈ (0, 1] is the parameter of (29) of EntireCurvesAndGeneralTypePartIII §16.6. Δ is the second polynomial of branched-cover data Z = (P, Δ), and Δu is the Laplacian of a function u (Discs above, 17.3); the exceptional set in "hyperbolic modulo a set" is written Θ, where EntireCurvesAndGeneralType §1.2(c) writes Δ.
- **Partial objects.** Logarithms of Gram determinants, φ_min,δ where it is infinite, quotients and circle means are asserted only under the hypotheses that make them defined; a formalisation may give junk values elsewhere, and no statement depends on them.
- **Route status.** As in EntireCurvesAndGeneralType: T1, the route written is complete from Mathlib, Tau Ceti, the cited sections of other roadmaps and earlier statements (a cited statement may itself rest on outlines in its own roadmap); T2, the statement is exact and an outline is given. Every route of this roadmap is T1; 21.4 lists the outlines of the earlier parts on which the two theorems rest.
- **Sources.** AAC26 is the readable edition of the Alpöge–Anonymous–Claude Lean development; files are cited relative to its folder projects/04-bombieri-lang-heights-hypersurfaces/src/, with AH = P/ArithmeticHyperbolicity, and "step k" is the k-th field of the structure in AH/AnalyticStepProofs/BirationalData.lean. Files and steps locate the material; apart from the notation pts, the restated structure `Cone` (with `Cone.pts` and its fields for the equations and the smoothness condition) and the fields of `ProjectiveVariety` for the number M and for primality, whose names are the development's, none of the development's identifiers is used as a mathematical name.
- **Formal statements.** `Suggested.lean` states the four headline theorems: (59) (`exists_fs_deriv_le_of_hasNoEntireCurve`), 21.1 (`isOfGeneralType_of_localDerivativeBounds`), Theorem A (`ProjectiveVariety.isOfGeneralType_of_hasNoEntireCurve`) and Theorem B (`ProjectiveVariety.isOfGeneralType_of_isHyperbolicModulo`), each with the definitions of this roadmap it needs: closed homogeneous sets (`IsClosedHomogeneous`), local derivative bounds (`Cone.HasLocalDerivativeBound`) and the set S_x of a model (`modelPoints`). A roadmap's Lean file cannot import another's, so it restates, with real bodies, the carriers of the earlier parts that these statements use: from EntireCurvesAndGeneralType §§1.1–1.4 and 2.1, projective varieties (`ProjectiveVariety`) with their function fields (`ProjectiveVariety.functionField`) and complex cones (`ProjectiveVariety.complexCone`), the absence of entire curves (`HasNoEntireCurve`), chains of discs (`HasChain`), the chain pseudo-distance (`chainDist`) and hyperbolicity modulo a set (`IsHyperbolicModulo`), the pluricanonical forms P_m (`PluricanonicalForm`) and their regularity on a subset (`IsRegularForm`), general type in dimension n (`IsOfGeneralType`) and models (`IsModel`); from EntireCurvesAndGeneralType §§4.1 and 4.2, cones (`Cone`) with their points (`Cone.pts`) and the Fubini–Study length (`fsLength`, π times the real part of `TauCeti.fubiniStudyHermitian`); from EntireCurvesAndGeneralTypePartII §8.4(c), the derivative bound at a point (`Cone.HasDerivativeBound`). In the Lean statements ι is an instance `Algebra k ℂ`, P^ι(y) is `MvPolynomial.aeval y P`, and "transcendence degree n" is a transcendence basis indexed by `Fin n`. The other statements of this roadmap are steps toward these four and stay in this README.

## Layer 17: Derivative bounds from the absence of entire curves

This layer is §17 of the family. It proves the cone form of Brody's lemma: on a closed homogeneous set without entire curve, holomorphic discs have a uniformly bounded Fubini–Study derivative at their centre. A disc with a large derivative is reparametrised by a disc automorphism into a disc of large radius with derivative 1 at the centre and bounded derivative throughout; its normalised lifts form, in the limit, an entire curve.

### 17.1 Closed homogeneous sets

**(a)** Define: a set S ⊆ ℂ^N is a closed homogeneous set if 0 ∉ S, S ∪ {0} is closed in ℂ^N, and c·y ∈ S for every y ∈ S and every c ∈ ℂ ∖ {0}. (AAC26, AH/HyperbolicCones/Brody.lean, the condition on the sets of step 59.) Lean: `IsClosedHomogeneous`.

- For a projective variety V over k with ι, S(V) is a closed homogeneous set (EntireCurvesAndGeneralType §1.1(a), second bullet).
- Intersections of nonempty families and finite unions of closed homogeneous sets are closed homogeneous sets; S is one exactly when it misses 0, is stable under nonzero scalars and is closed in ℂ^N ∖ {0}.
- If X is a disc in S and λ is holomorphic and nowhere zero near 0, then FS((λX)(0); (λX)′(0)) = FS(X(0); X′(0)), since (λX)′(0) = λ(0)·X′(0) + λ′(0)·X(0) and FS(cy; cV + ay) = FS(y; V) for c ≠ 0.

*Needs:* EntireCurvesAndGeneralType §§1.1(a) and 4.2(a); Tau Ceti `TauCeti.fubiniStudyHermitian_smul_apply_smul_smul`, `TauCeti.fubiniStudyHermitian_apply_add_smul_add_smul`.

**Checks.**

- ℂ^N ∖ {0} and a punctured line {c·v : c ≠ 0} are closed homogeneous sets. The unit sphere of ℂ² is not: it contains e_1 and not 2e_1. The set {y ∈ ℂ² : y_0 ≠ 0} misses 0 and is stable under scalars, but (0, 1) lies in the closure of its union with {0}, so that union is not closed.
- The family in the second bullet must be nonempty: the intersection of the empty family of subsets of ℂ^N is ℂ^N, which contains 0. For a nonempty family (S_i), 0 ∉ S_(i_0) gives 0 ∉ ⋂ S_i, and (⋂ S_i) ∪ {0} = ⋂ (S_i ∪ {0}) is closed. The empty union, ∅, is a closed homogeneous set.
- The plane cubic V given by Y²Z − 4X³ + g₂XZ² + g₃Z³ (coordinates X, Y, Z), nonsingular, that is g₂³ − 27g₃² ≠ 0: S(V) is a closed homogeneous set (first bullet) that carries an entire curve. With σ and ℘ the Weierstrass functions of a lattice with invariants g₂, g₃, which exists because the discriminant g₂³ − 27g₃² is nonzero, the map f(z) = σ(z)³·(℘(z), ℘′(z), 1) is entire and nowhere zero (at a lattice point the triple zero of σ³ cancels the triple pole of ℘′), its values satisfy the cubic, f(0) = (0, −2, 0) and f′(0) = (1, 0, 0), so FS(f(0); f′(0)) = 4/16 = 1/4 > 0 and f′(0) is not a multiple of f(0).

Remark (the projective reading, used in no statement). y ↦ [y] maps the closed homogeneous subsets of ℂ^N bijectively onto the closed subsets of ℙ^(N−1)(ℂ): the quotient map ℂ^N ∖ {0} → ℙ^(N−1)(ℂ) is open and S is saturated. FS(y; V) is the squared length of the image of V in the tangent space at [y] for the Fubini–Study metric, in the normalisation of EntireCurvesAndGeneralType (Conventions). So (59) below is Brody's lemma for compact subsets of ℙ^(N−1)(ℂ), read on the cone: if a compact Y ⊆ ℙ^(N−1)(ℂ) contains the image of no nonconstant holomorphic map ℂ → ℙ^(N−1)(ℂ), the Fubini–Study lengths of the derivatives at 0 of the holomorphic maps 𝔻 → Y are bounded. Holomorphic maps from ℂ to ℙ^(N−1)(ℂ) lift to ℂ^N ∖ {0} (Remark of EntireCurvesAndGeneralType §1.2), and maps from 𝔻 by the same argument, as holomorphic line bundles on 𝔻 are trivial.

**(d)** Prove: let S ⊆ ℂ^N be a closed homogeneous set, R > 1, and X : ℂ → ℂ^N holomorphic on {|z| < R} with X(z) ∈ S ∪ {0} for |z| < R and X not identically 0 there. There are R′ ∈ (1, R], a polynomial p ∈ ℂ[z] whose zeros are exactly the zeros of X in 𝔻̄, and X̃ : ℂ → ℂ^N holomorphic on {|z| < R′} with X = p·X̃ and X̃(z) ∈ S for every |z| < R′. If X(0) ≠ 0, then FS(X̃(0); X̃′(0)) = FS(X(0); X′(0)). This clause is this roadmap's own. (AAC26, AH/AnalyticStepProofs/SpaceMvPolynomial.lean, the division of a disc with values in S ∪ {0} by its zeros on a smaller disc, inside the proof of step 60.)

Route (T1). The zeros of X are isolated (Mathlib `AnalyticOnNhd.eqOn_zero_of_preconnected_of_eventuallyEq_zero`), so there are finitely many in the closed disc of radius (1 + R)/2; choose R′ ∈ (1, (1 + R)/2] such that X has no zero with 1 < |z| < R′. At each zero z_i ∈ 𝔻̄, Mathlib `AnalyticAt.exists_eventuallyEq_pow_smul_ne_zero_iff` gives k_i ≥ 1 and X = (z − z_i)^(k_i)·X_i near z_i with X_i(z_i) ≠ 0. Put p = ∏_i (z − z_i)^(k_i). X/p is holomorphic off the z_i and bounded near them, so it extends holomorphically (Mathlib `Complex.differentiableOn_update_limUnder_of_bddAbove`) to X̃, with X̃(z_i) = X_i(z_i)/∏_(l≠i) (z_i − z_l)^(k_l) ≠ 0. Where p(z) ≠ 0, X̃(z) is a nonzero multiple of X(z) ∈ S ∪ {0} and is nonzero, so it lies in S; at z_i, X̃(z_i) is a nonzero limit of points of S and lies in S, as S ∪ {0} is closed. The last claim is the third bullet of (a) with λ = 1/p.

*Needs:* 17.1(a); Mathlib `AnalyticOnNhd.eqOn_zero_of_preconnected_of_eventuallyEq_zero`, `AnalyticAt.exists_eventuallyEq_pow_smul_ne_zero_iff`, `Complex.differentiableOn_update_limUnder_of_bddAbove`.

**Checks.**

- X(z) = (z, z²) in S = ℂ² ∖ {0}: the zero 0 has order 1, the least order of the coordinates, p = z and X̃ = (1, z). Dividing by z², the largest order, gives (1/z, 1), which is not holomorphic at 0.
- X(z) = (z − 1/2)·(1, z) has p = z − 1/2 and X̃ = (1, z); FS(X̃(0); X̃′(0)) = FS((1, 0); (0, 1)) = 1, and directly X(0) = (−1/2, 0), X′(0) = (1, −1/2), FS = (|X(0)|²|X′(0)|² − |⟪X(0), X′(0)⟫|²)/|X(0)|⁴ = ((1/4)(5/4) − 1/4)/(1/16) = 1.
- Stability under scalars is needed. S = {(w, w²) : w ≠ 0} misses 0 and S ∪ {0} is closed, but (2, 2) ∉ S. X(z) = (z, z²) has values in S ∪ {0} and the single zero 0; so p = c·z^k with c ≠ 0 and k ≥ 1, X/p is holomorphic at 0 only for k = 1, and X̃(z) = (1/c, z/c) lies in S only at z = 1/c. No pair (p, X̃) exists.

### 17.2 Reparametrisation of a disc with a large derivative

**(b)** [step 1 of the route of (59)] Prove: let S ⊆ ℂ^N with 0 ∉ S, R > 0, and X : 𝔻 → S holomorphic with FS(X(0); X′(0)) > 4R². There is Y : ℂ → ℂ^N holomorphic on {|ζ| < R} with Y(ζ) ∈ S there, FS(Y(0); Y′(0)) = 1 and FS(Y(ζ); Y′(ζ)) ≤ 16/9 for every |ζ| < R. (AAC26, AH/HolomorphicCurveEstimates/SpaceEqBall.lean, which assumes FS(X(0); X′(0)) ≥ 64R² and concludes the bound 16; that form follows.)

Route (T1). Put ρ = 2R·FS(X(0); X′(0))^(−1/2) ∈ (0, 1) and u(z) = (1 − |z|²)·FS(X(ρz); ρ·X′(ρz))^(1/2) for |z| ≤ 1. u is continuous on 𝔻̄ (X(ρz) ∈ S is nonzero and X′ is continuous), vanishes on 𝕋 and has u(0) = 2R > 0, so it attains its maximum λ ≥ 2R at a point z_0 ∈ 𝔻 (Mathlib `IsCompact.exists_isMaxOn`). The automorphism φ(w) = (w + z_0)/(1 + conj(z_0)·w) of 𝔻 has φ′(w) = (1 − |z_0|²)/(1 + conj(z_0)·w)² and 1 − |φ(w)|² = (1 − |z_0|²)(1 − |w|²)/|1 + conj(z_0)·w|², so (1 − |w|²)·|φ′(w)| = 1 − |φ(w)|². With X_1(w) = X(ρφ(w)) and FS(y; cV) = |c|²·FS(y; V), (1 − |w|²)·FS(X_1(w); X_1′(w))^(1/2) = u(φ(w)) ≤ λ, with equality at w = 0. Then Y(ζ) = X_1(ζ/λ) is holomorphic on {|ζ| < λ} with values in S, FS(Y(0); Y′(0)) = λ²/λ² = 1, and FS(Y(ζ); Y′(ζ)) = λ^(−2)·FS(X_1(ζ/λ); X_1′(ζ/λ)) ≤ (1 − |ζ|²/λ²)^(−2) ≤ (3/4)^(−2) = 16/9 for |ζ| < λ/2, a disc that contains {|ζ| < R}.

*Needs:* EntireCurvesAndGeneralType §4.2(a); Mathlib `IsCompact.exists_isMaxOn`.

**Checks.**

- The identity for the automorphism with z_0 = 1/2 at w = 1/2: φ(1/2) = 4/5 and φ′(1/2) = (3/4)/(5/4)² = 12/25, so (1 − 1/4)·12/25 = 9/25 = 1 − 16/25.
- S = ℂ² ∖ {0} and X(z) = (1, Mz) with M > 2R: FS(X(0); X′(0)) = M², ρ = 2R/M, u(z) = 2R·(1 − |z|²)/(1 + 4R²|z|²), which is largest at z_0 = 0 with λ = 2R; φ is the identity and Y(ζ) = (1, ζ), with FS(Y(ζ); Y′(ζ)) = (1 + |ζ|²)^(−2) ≤ 1. The reparametrisations of the discs (1, Mz) are the entire curve (1, ζ).

### 17.3 Normalised lifts

**(c)** [step 2 of the route of (59)] Prove: let S ⊆ ℂ^N with 0 ∉ S, 0 < r < R, Λ ≥ 0, and Y : ℂ → ℂ^N holomorphic on {|z| < R} with Y(z) ∈ S and FS(Y(z); Y′(z)) ≤ Λ for |z| < R. There is θ : ℂ → ℂ holomorphic on {|z| < r} with Im θ(0) = 0 and

    e^(−(Λ+1)·r²) ≤ |e^(θ(z))·Y(z)|² ≤ 1   for |z| < r.

(AAC26, AH/PlurisubharmonicWeights/DifferentiableOnEqBall.lean, which has the upper bound N.)

Route (T1). v = log|Y|² is smooth on {|z| < R}, and Lev(v; z; 1) = FS(Y(z); Y′(z)) ∈ [0, Λ] by EntireCurvesAndGeneralType §4.2(a) (the Levi form of log|·|² is FS) and the composition law `TauCeti.leviForm_comp_apply`; so 0 ≤ Δv ≤ 4Λ. Choose r′ ∈ (r, R) with Λ·r′² ≤ (Λ + 1)·r². Let H be harmonic on {|z| < r′}, continuous on its closure and equal to v on {|z| = r′} (Tau Ceti `TauCeti.exists_harmonicOnNhd_ball_continuousOn_closedBall_eqOn_sphere`). The weak maximum principle (Tau Ceti `TauCeti.le_of_laplacian_nonneg_le_frontier`, on the closed disc of radius r′) applied to v − H, whose Laplacian is Δv ≥ 0, and to H − v − Λ·(r′² − |z|²), whose Laplacian is 4Λ − Δv ≥ 0, both ≤ 0 on the circle, gives −Λ·r′² ≤ v − H ≤ 0. Write H = Re F with F holomorphic on {|z| < r′} (Mathlib `InnerProductSpace.HarmonicOnNhd.exists_analyticOnNhd_ball_re_eq`), replace F by F − i·Im F(0), and put θ = −F/2. Then |e^θ·Y|² = e^(v − H) lies in [e^(−Λr′²), 1] ⊆ [e^(−(Λ+1)r²), 1].

*Needs:* EntireCurvesAndGeneralType §4.2(a); Tau Ceti `TauCeti.leviForm_comp_apply`, `TauCeti.exists_harmonicOnNhd_ball_continuousOn_closedBall_eqOn_sphere`, `TauCeti.le_of_laplacian_nonneg_le_frontier`; Mathlib `InnerProductSpace.HarmonicOnNhd.exists_analyticOnNhd_ball_re_eq`.

**Checks.**

- Y(z) = (1, z) with Λ = 1, since FS(Y(z); Y′(z)) = (1 + |z|²)^(−2) ≤ 1: v = log(1 + |z|²) is radial, H is the constant log(1 + r′²), and |e^θ·Y|² = (1 + |z|²)/(1 + r′²) ∈ [1/(1 + r′²), 1]; the condition Λr′² ≤ (Λ + 1)r² reads r′² ≤ 2r², and 1/(1 + r′²) ≥ e^(−r′²) ≥ e^(−2r²).
- Λ = 0: Y(z) = e^z·v_0 with v_0 ≠ 0 has FS(Y; Y′) ≡ 0, v is harmonic, H = v, and |e^θ·Y|² ≡ 1: the lift is a constant multiple of v_0.

### 17.4 The uniform derivative bound

**(59)** [step 59] Prove: for every N and every closed homogeneous set S ⊆ ℂ^N without entire curve there is D ≥ 0 such that FS(X(0); X′(0)) ≤ D for every holomorphic X : 𝔻 → S. D depends on S only. (AAC26, AH/HyperbolicCones/Brody.lean, the statement of step 59; proof in AH/HolomorphicCurveEstimates/BrodyCondition.lean, with the gluing in AH/HolomorphicCurveEstimates/SpaceNeDeriv.lean.) Lean: `exists_fs_deriv_le_of_hasNoEntireCurve`.

Route (T1). A bound D may be replaced by max(D, 0), so it suffices to find some real bound; when S is nonempty every bound is ≥ 0, by the constant discs, and when S = ∅ every real number is a bound. Suppose that no D works, and put Λ = 16/9.

1. Reparametrisation: for every k ∈ ℕ there is X_k with FS(X_k(0); X_k′(0)) > 4(k + 1)², and (b) gives Y_k holomorphic on {|z| < k + 1} with values in S, FS(Y_k(0); Y_k′(0)) = 1 and FS(Y_k; Y_k′) ≤ Λ.
2. Normalised lifts: for m < k, (c) with r = m + 1 and R = k + 1 gives θ_(m,k) holomorphic on {|z| < m + 1} with Im θ_(m,k)(0) = 0, and G_(m,k) = e^(θ_(m,k))·Y_k has values in S with e^(−(Λ+1)(m+1)²) ≤ |G_(m,k)|² ≤ 1 there.
3. Ratios: for m + 1 < k, ψ_(m,k) = θ_(m+1,k) − θ_(m,k) is holomorphic on {|z| < m + 1}, G_(m+1,k) = e^(ψ_(m,k))·G_(m,k), and the bounds of step 2 give |Re ψ_(m,k)| ≤ A_m = (Λ + 1)(m + 2)²/2 there, with ψ_(m,k)(0) = Re ψ_(m,k)(0). The Borel–Carathéodory theorem (Mathlib `Complex.borelCaratheodory` on the disc of radius m + 1, with the bound A_m) bounds |ψ_(m,k)| on each smaller disc, uniformly in k.
4. Limits: the G_(m,k) are bounded by 1 and the ψ_(m,k) locally bounded on {|z| < m + 1}, uniformly in k. EntireCurvesAndGeneralType §3.2(c)(iii), applied to each coordinate, and a diagonal choice give k_1 < k_2 < ⋯ with G_(m,k_i) → G_m and ψ_(m,k_i) → ψ_m locally uniformly on {|z| < m + 1} for every m, together with the derivatives (Mathlib `TendstoLocallyUniformlyOn.deriv`). Then G_(m+1) = e^(ψ_m)·G_m on {|z| < m + 1}; |G_m|² ≥ e^(−(Λ+1)(m+1)²) > 0, so G_m(z) ∈ S because S ∪ {0} is closed; and FS(G_0(0); G_0′(0)) = lim_i FS(Y_(k_i)(0); Y_(k_i)′(0)) = 1, by the third bullet of (a) and the continuity of FS off y = 0.
5. Gluing: the Taylor polynomials of ψ_j at 0 converge to it uniformly on {|z| ≤ j + 1/2} (Mathlib `DifferentiableOn.hasFPowerSeriesOnBall`, `HasFPowerSeriesOnBall.tendstoUniformlyOn`); choose one, E_j, with |ψ_j − E_j| ≤ 2^(−j) there. On {|z| < m + 1/2} the series θ_m = Σ_(j<m) E_j − Σ_(j≥m) (ψ_j − E_j) converges uniformly to a holomorphic function (Mathlib `Complex.differentiableOn_tsum_of_summable_norm`), and θ_(m+1) − θ_m = ψ_m. So f = e^(−θ_m)·G_m on {|z| < m + 1/2} defines an entire map with values in S, and FS(f(0); f′(0)) = FS(G_0(0); G_0′(0)) = 1.
6. Contradiction: if all values of f were proportional to f(0) ≠ 0, then f = λ·f(0) with λ entire and f′(0) = λ′(0)·f(0), so FS(f(0); f′(0)) = 0. So f is an entire curve in S with two values that are not proportional, against the hypothesis.

*Needs:* 17.1(a), 17.2, 17.3; EntireCurvesAndGeneralType §§1.2(b), 3.2(c)(iii) and 4.2(a); Mathlib `Complex.borelCaratheodory`, `TendstoLocallyUniformlyOn.deriv`, `DifferentiableOn.hasFPowerSeriesOnBall`, `HasFPowerSeriesOnBall.tendstoUniformlyOn`, `Complex.differentiableOn_tsum_of_summable_norm`.

**Checks.**

- N = 1: FS(y; V) = (|y|²|V|² − |conj(y)V|²)/|y|⁴ = 0, so D = 0 works for every S, and indeed every subset of ℂ has no entire curve (any two numbers are proportional as vectors of ℂ¹).
- The hypothesis on entire curves is needed: S = ℂ² ∖ {0} is closed homogeneous, carries the entire curve (1, z), and the discs (1, Rz) have FS((1, 0); (0, R)) = R², unbounded. Likewise for the cubic of 17.1, Checks: the discs z ↦ f(Rz) have FS(f(0); R·f′(0)) = R²/4.
- A punctured line S = {c·v : c ≠ 0} has no entire curve, and every disc in it is λ(z)·v with FS(λ(0)v; λ′(0)v) = 0: D = 0.

### Examples

- The discs (1, Mz) in ℂ² ∖ {0}, their reparametrisation (1, ζ) and its normalised lifts (17.2, 17.3, Checks): the route of (59) applied to them produces the entire curve (1, ζ).
- The cone over a smooth plane quartic C (genus 3) is a closed homogeneous set without entire curve: a holomorphic map from ℂ to C(ℂ) lifts to the universal cover, the unit disc, and is constant by Liouville's theorem; so (59) applies to it. The cubic cone of 17.1, Checks, is the negative control.

### Dependencies

EntireCurvesAndGeneralType §§1.1(a), 1.2(b), 3.2(c)(iii) and 4.2(a); Tau Ceti (the invariance of the Fubini–Study form, the Levi form, the Dirichlet problem and the weak maximum principle on discs); Mathlib (isolated zeros, removable singularities, the Borel–Carathéodory theorem, harmonic functions as real parts, power series, locally uniform limits).

## Layer 18: Transport of derivative bounds

This layer is §18 of the family. A derivative bound that holds uniformly near a point of a cone is the hypothesis that the weight at the threshold needs. It is transported from a closed homogeneous set S to a cone through polynomial maps a, b with b ∘ a = h·id on the cone: when S has no entire curve, by (59), and when S is hyperbolic modulo a set Θ, by chains of discs, at the points whose image avoids Θ. The layer ends with the set S_x of a model and with such maps between S_x and the cone S(V) of a projective variety with the same function field.

### 18.1 Local derivative bounds

Let C be a cone in ℂ^N (EntireCurvesAndGeneralType §4.1). Define: a point y ∈ pts has a local derivative bound if there are D ∈ ℝ and a neighbourhood W of y in ℂ^N such that every x ∈ W ∩ pts has derivative bound D (EntireCurvesAndGeneralTypePartII §8.4(c)). (AAC26, AH/HyperbolicCones/Brody.lean and AH/HyperbolicCones/Chain.lean, the conclusions of steps 60 and 63: a derivative bound on a neighbourhood of y.) Lean: `Cone.HasLocalDerivativeBound`, a predicate at every y ∈ ℂ^N that holds vacuously at points y ≠ 0 off pts, as pts ∪ {0} is closed, and that the statements use only at points of pts.

- The points of pts with a local derivative bound form an open subset of pts, stable under nonzero scalars: x has derivative bound D exactly when cx has (EntireCurvesAndGeneralTypePartII §8.4(c)), and c·W is a neighbourhood of cy.
- A local derivative bound at y gives a derivative bound at y; the bound D is one for all points of W ∩ pts, which is what (62) uses near the points of a branch.

*Needs:* EntireCurvesAndGeneralType §4.1; EntireCurvesAndGeneralTypePartII §8.4(c).

**Checks.**

- C = ℂ²: no point has a derivative bound (EntireCurvesAndGeneralTypePartII §8.4, Checks: the disc x + Rz·v with v ⊥ x has FS(x; Rv) = R²|v|²/|x|²), so none has a local one.
- The cone of dimension 0 given by y_1·y_2 = 0 in ℂ² (EntireCurvesAndGeneralType §4.1, Checks): pts is the union of the two punctured axes, a disc in pts stays in one of them (𝔻 is connected and the axes are open in pts), so it is λ(z)·v and FS(x; λ′(0)v) = 0. Every point has a local derivative bound with D = 0.

### 18.2 Transport from sets without entire curves

**(a)** [step 60] Prove: let C be a cone in ℂ^N, S ⊆ ℂ^N′ a closed homogeneous set without entire curve, e ≥ 1, a : ℂ^N → ℂ^N′ a polynomial map, b : ℂ^N′ → ℂ^N a polynomial map whose coordinates are homogeneous of degree e, and h a polynomial on ℂ^N, such that a(y) ∈ S ∪ {0} and b(a(y)) = h(y)·y for every y ∈ pts. Then every y ∈ pts with h(y) ≠ 0 has a local derivative bound. (AAC26, AH/HyperbolicCones/Brody.lean, the statement of step 60, which derives it from step 59; proof in AH/AnalyticStepProofs/SpaceMvPolynomial.lean.)

Route (T1). Let D_S be the bound of (59) for S.

1. At x ∈ pts with h(x) ≠ 0, a(x) ≠ 0, because b(0) = 0 (e ≥ 1) while b(a(x)) = h(x)·x ≠ 0; so a(x) ∈ S.
2. The pointwise transport: let X : 𝔻 → pts be holomorphic with X(0) = x and V = X′(0), w = a(x) and U = Da(x)V. Differentiating b(a(X(z))) = h(X(z))·X(z) at 0 gives Db(w)U = h(x)·V + (Dh(x)V)·x, so FS(b(w); Db(w)U) = FS(h(x)·x; h(x)·V + (Dh(x)V)·x) = FS(x; V). Write U = μw + U^⊥ with μ ∈ ℂ and U^⊥ ⊥ w; Euler's identity Db(w)w = e·b(w) (Mathlib `MvPolynomial.IsHomogeneous.sum_X_mul_pderiv`) and the invariance of FS give FS(b(w); Db(w)U) = FS(b(w); Db(w)U^⊥) ≤ ‖Db(w)‖²·|U^⊥|²/|b(w)|² (EntireCurvesAndGeneralType §4.2(a)), and |U^⊥|² = |w|²·FS(w; U). Hence FS(x; V) ≤ κ(x)·FS(a(x); Da(x)V) with κ(x) = ‖Db(a(x))‖²·|a(x)|²/(|h(x)|²·|x|²), ‖·‖ the operator norm.
3. The bound on the image disc: for 0 < r < 1, z ↦ a(X(rz)) is holomorphic on {|z| < 1/r}, has values in S ∪ {0} and is nonzero at 0. 17.1(d) divides it by a polynomial p with p(0) ≠ 0 into a disc X̃ in S with FS(X̃(0); X̃′(0)) = FS(a(x); r·Da(x)V) = r²·FS(a(x); Da(x)V), which is at most D_S by (59). Letting r → 1, FS(a(x); Da(x)V) ≤ D_S.
4. κ is continuous on pts ∩ {h ≠ 0}; choose a neighbourhood W of y with h ≠ 0 and κ ≤ κ(y) + 1 on W ∩ pts. Every x ∈ W ∩ pts has derivative bound (κ(y) + 1)·D_S.

*Needs:* 17.1(d), 17.4, 18.1; EntireCurvesAndGeneralType §§4.1 and 4.2(a); EntireCurvesAndGeneralTypePartII §8.4(c); Mathlib `MvPolynomial.IsHomogeneous.sum_X_mul_pderiv`.

**Checks.**

- The degrees: if a has coordinates homogeneous of degree e′, then b(a(cy)) = c^(ee′)·h(y)·y and h(cy)·cy are equal on pts, so h(cy) = c^(ee′−1)·h(y) there. For the Veronese map a(y) = (y_0², y_0y_1, y_1²) (e′ = 2), b(w) = (w_0, w_1) (e = 1) and h(y) = y_0 on C = ℂ²: b(a(y)) = (y_0², y_0y_1) = y_0·y, and h has degree ee′ − 1 = 1.
- The transport inequality of step 2 for these maps at x = (1, 1), V = (0, 1): FS(x; V) = (2 − 1)/4 = 1/4; a(x) = (1, 1, 1), Da(x)V = (0, 1, 2), FS(a(x); Da(x)V) = (3·5 − 9)/9 = 2/3; κ(x) = 1·3/(1·2) = 3/2; and 1/4 ≤ (3/2)·(2/3) = 1. At x = (1, 0) both sides are 1 (κ = 1, a(x) = (1, 0, 0), Da(x)V = (0, 1, 0)).

### 18.3 Transport from hyperbolicity modulo a set

**(b)** [step 63] Prove: let C be a cone in ℂ^N, S ⊆ ℂ^N′ a closed homogeneous set, Θ ⊆ ℂ^N′ any subset such that S is hyperbolic modulo Θ, e ≥ 1 and e′ ≥ 0, a : ℂ^N → ℂ^N′ a polynomial map whose coordinates are homogeneous of degree e′, b : ℂ^N′ → ℂ^N a polynomial map whose coordinates are homogeneous of degree e, and h a polynomial on ℂ^N, such that a(y) ∈ S ∪ {0} and b(a(y)) = h(y)·y for every y ∈ pts. Then every y ∈ pts with h(y) ≠ 0 and a(y) ∉ Θ has a local derivative bound. (AAC26, AH/HyperbolicCones/Chain.lean, the statement of step 63; proof in AH/HyperbolicCones/SpaceMvPolynomial.lean.)

Route (T1). (59) is not used. For q ∈ pts and c ≠ 0, cq ∈ pts (EntireCurvesAndGeneralType §4.3(b)(iii)), a(cq) = c^(e′)·a(q), and h(cq)·cq = b(a(cq)) = c^(ee′)·h(q)·q, so h(cq) = c^(ee′−1)·h(q). And a(q) ≠ 0 wherever h(q) ≠ 0, since b(0) = 0 (e ≥ 1) while b(a(q)) = h(q)·q ≠ 0.

1. Local chains: for q ∈ pts with a(q) ≠ 0 and η > 0 there is a neighbourhood W of q with d_S(a(q), a(x′)) < η for x′ ∈ W ∩ pts. By EntireCurvesAndGeneralType §§4.3(b)(iv) and 4.3(b)(v) we have χ, analytic on a polydisc B(0, ρ) with χ(0) = q, values in pts and a ≠ 0 there; by EntireCurvesAndGeneralType §4.3(b)(vi), every point of pts near q is c·χ(t) with ‖t‖_∞ as small as we like. For x′ = c·χ(t), t ≠ 0, and s = (‖t‖_∞/ρ)^(1/2) < 1, the disc z ↦ a(χ(z·t/s)) lies in S, starts at a(q) and reaches a(χ(t)) at z = s; with the scalar c^(e′) it is a chain of length log((1 + s)/(1 − s)) from a(q) to a(x′) (EntireCurvesAndGeneralType §1.2(c)).
2. The cone around y: for x ≠ 0 put ν(x) = |⟪y, x⟫|²/(|y|²·|x|²) ∈ [0, 1], equal to 1 exactly on ℂy, and for ε ∈ (0, 1) let Γ_ε = {x ∈ pts : ν(x) ≥ 1 − ε}. The unit slices of the Γ_ε are compact (EntireCurvesAndGeneralType §4.3(b)(i)), decrease as ε decreases, and meet in the circle of the e^(iθ)·y/|y|, where h and a do not vanish. So for some ε, h ≠ 0 and a ≠ 0 on the unit slice of Γ_ε, hence on Γ_ε by homogeneity; fix it.
3. Suppose y has no local derivative bound: there are x_k ∈ pts with x_k → y and holomorphic X_k : 𝔻 → pts with X_k(0) = x_k and FS(x_k; X_k′(0)) > k². Put r_k = 2(ε/(1 − ε))^(1/2)/k. If ν(X_k(z)) ≥ 1 − ε for all |z| < r_k, then Y = |y|²·X_k/⟪y, X_k⟫ − y is holomorphic there with ⟪y, Y⟫ = 0 and |Y|² = |y|²·(1/ν(X_k) − 1) ≤ |y|²·ε/(1 − ε); as X_k is a nowhere vanishing holomorphic multiple of y + Y, the invariance of FS (17.1(a), third bullet) and the Cauchy estimate (Mathlib `Complex.norm_deriv_le_of_forall_mem_sphere_norm_le`, on circles of radius below r_k) give FS(x_k; X_k′(0)) = FS(y + Y(0); Y′(0)) ≤ |Y′(0)|²/|y|² ≤ ε/((1 − ε)·r_k²) = k²/4, a contradiction. For large k, ν(x_k) > 1 − ε and r_k < 1/2; then some z with |z| < r_k has ν(X_k(z)) < 1 − ε, and on the segment from 0 to z there is z_k with ν(X_k(z_k)) = 1 − ε.
4. A short chain: z ↦ a(X_k(z/2)) is holomorphic on {|z| < 2}, has values in S ∪ {0}, and is nonzero at 0 and at 2z_k, as x_k and X_k(z_k) lie in Γ_ε. 17.1(d) divides it by a polynomial p_k, nonzero at 0 and at 2z_k, into a disc in S; with the scalars p_k(0)^(−1) and p_k(2z_k) it is a chain from a(x_k) to a(X_k(z_k)) of length log((1 + 2|z_k|)/(1 − 2|z_k|)), which tends to 0.
5. A limit: q_k = X_k(z_k)/|X_k(z_k)| lies in the compact unit slice of Γ_ε, and a subsequence converges to some q ∈ pts with ν(q) = 1 − ε, so q is not a multiple of y, while h(q) ≠ 0 and a(q) ≠ 0. As a(X_k(z_k)) = |X_k(z_k)|^(e′)·a(q_k), the triangle inequality, the symmetry and the invariance under scalars of d_S (EntireCurvesAndGeneralType §1.2(c)) give d_S(a(y), a(q)) ≤ d_S(a(y), a(x_k)) + d_S(a(x_k), a(X_k(z_k))) + d_S(a(q_k), a(q)), and the three terms tend to 0 by step 1 at y, step 4 and step 1 at q. So d_S(a(y), a(q)) = 0.
6. Contradiction: S is hyperbolic modulo Θ and a(y) ∉ Θ, so a(q) = c·a(y) with c ≠ 0. Applying b, h(q)·q = c^e·h(y)·y with h(q) ≠ 0, so q is a multiple of y.

*Needs:* 17.1(a), 17.1(d), 18.1; EntireCurvesAndGeneralType §§1.2(c), 4.2(a), 4.3(b)(i), 4.3(b)(iii), 4.3(b)(iv), 4.3(b)(v) and 4.3(b)(vi); EntireCurvesAndGeneralTypePartII §8.4(c); Mathlib `Complex.norm_deriv_le_of_forall_mem_sphere_norm_le`, `IsCompact`.

**Checks.**

- The chart of step 3: for y = (1, 0) and x = (1, s), |⟪y, x⟫|²/(|y|²|x|²) = 1/(1 + |s|²) and Y = (0, s), with |Y|² = |s|² = |y|²·((1 + |s|²) − 1).
- Θ = S is allowed, and then (b) asserts nothing at any y, as a(y) ∈ Θ wherever h(y) ≠ 0. Θ = ∅ asks that d_S(p, q) = 0 force proportionality: S = ℂ² ∖ {0} is not hyperbolic modulo ∅ (EntireCurvesAndGeneralType §1.2, Checks), consistently with 18.1, Checks, through a = b = id, h = 1, e = e′ = 1 on C = ℂ².

### 18.4 The set S_x of a model

Let k have ι and x = (x_0, …, x_M) be a model of K over k (EntireCurvesAndGeneralType §2.1). Define S_x as the set of y ∈ ℂ^(M+1), y ≠ 0, with G^ι(y) = 0 for every homogeneous G ∈ k[Y_0, …, Y_M] with G(x) = 0. (AAC26, AH/ModelsAndBlowups/Dominates.lean, the condition on the points of the cone of a model.) Lean: `modelPoints`.

- Let I_x be the kernel of the map k[Y] → K[T], Y_i ↦ x_i·T, the ideal of the Remark of EntireCurvesAndGeneralType §2.2: a prime ideal containing the homogeneous components of its elements and not containing Y_0 (x_0 = 1), whose homogeneous elements are the homogeneous G with G(x) = 0. So V_x = (M, I_x) is a projective variety (EntireCurvesAndGeneralType §1.1(a)) with function field K, generated by the x_i/x_0 = x_i, and S_x = S(V_x). In particular S_x is a closed homogeneous set (17.1).
- For a smooth model, the cones of x of EntireCurvesAndGeneralType §4.7(g) are the cones C with pts = S_x.
- For homogeneous G ∈ k[Y] and y ∈ S_x, G(x) = 0 implies G^ι(y) = 0; this is how relations in K among quotients of homogeneous polynomials of one degree in x pass to the points of S_x (19.3).

*Needs:* EntireCurvesAndGeneralType §§1.1(a), 2.1, 2.2 and 4.7(g); EntireCurvesAndGeneralType §§4.3(b)(iv) and 4.3(b)(vii) (Checks only).

**Checks.**

- x = (1, t) for K = k(t): no nonzero homogeneous G vanishes at x, so S_x = ℂ² ∖ {0}. x = (1, t, t²): I_x = (Y_0Y_2 − Y_1²) and S_x is the punctured cone of the conic, the points of the cone of EntireCurvesAndGeneralType §4.7, Checks.
- The homogeneity in the definition is needed: asking G^ι(y) = 0 for every G with G(x) = 0, homogeneous or not, would add for x = (1, t, t²) the equation y_2 = y_1², and the resulting set contains (1, 1, 1) but not (2, 2, 2) (y_2 = 2 ≠ 4 = y_1²): it is not stable under scalars.
- The cuspidal model x = (1, u², u³) of k(u) (EntireCurvesAndGeneralType §2.1, Checks) has S_x = {y ≠ 0 : y_0y_2² = y_1³}. No cone of dimension 1 has these points: the vanishing ideal is generated by y_0y_2² − y_1³, whose gradient (y_2², −3y_1², 2y_0y_2) vanishes at (1, 0, 0) ∈ S_x, so by EntireCurvesAndGeneralType §4.3(b)(vii) the tangent space there would be ℂ³, of dimension 3 ≠ 2. This is why Theorems A and B pass to a smooth model.

### 18.5 Maps between the cone of a model and S(V)

**(c)** [step 69] Prove: let k have ι, V = (M_V, I) be a projective variety over k, x = (x_0, …, x_M) a model of k(V) over k and G ∈ k[X_0, …, X_(M_V)] homogeneous with G ∉ I. There are integers e ≥ 1 and e′ ≥ 0, polynomials a_0, …, a_(M_V) ∈ k[Y_0, …, Y_M] homogeneous of degree e′, b_0, …, b_M ∈ k[X_0, …, X_(M_V)] homogeneous of degree e, and h ∈ k[Y_0, …, Y_M], such that h(x)·G(a(x)) ≠ 0 in k(V) and, for every y ∈ S_x,

    a^ι(y) ∈ S(V) ∪ {0}   and   b^ι(a^ι(y)) = h^ι(y)·y.

(AAC26, AH/ModelsAndBlowups/Dominates.lean, the statement of step 69, which also records that S(V) is a closed homogeneous set, 17.1 here; proof in AH/LogGeneralType/MvPolynomialIsHomogeneousCondition.lean.)

Route (T1). Fix an index r with X_r ∉ I and let v_i ∈ k(V) be the class of X_i/X_r, so v_r = 1 and the v_i generate k(V) (EntireCurvesAndGeneralType §1.1(a), third bullet); for homogeneous P of degree s, P(v) is the class of P/X_r^s, zero exactly when P ∈ I.

1. Each v_i lies in k(x_1, …, x_M) = k(V): v_i = A_i(x)/A(x) with polynomials A_i, A over k, A(x) ≠ 0. Homogenise the A_i to a common degree d with the variable Y_0, so A_i^hom(x) = A_i(x) as x_0 = 1, and multiply by Y_0: a_i = Y_0·A_i^hom, homogeneous of degree e′ = d + 1, with a(x) = A(x)·v.
2. Each x_j lies in k(v): x_j = B_j(v)/T(v) with B_j, T homogeneous over k of a common degree e ≥ 1 (homogenise with X_r, and raise the degree by a power of X_r if needed), T(v) ≠ 0, and B_0 = T. Put b_j = B_j and h = Y_0^(e−1)·T(A_0^hom, …, A_(M_V)^hom), homogeneous of degree (e − 1) + ed = ee′ − 1.
3. At x: b_j(a(x)) = A(x)^e·B_j(v) = A(x)^e·T(v)·x_j = h(x)·x_j, and h(x) = A(x)^e·T(v) ≠ 0; G(a(x)) = A(x)^(deg G)·G(v) ≠ 0 as G ∉ I.
4. On S_x: b_j(a(Y)) − h(Y)·Y_j is homogeneous of degree ee′ and vanishes at x, and for homogeneous P ∈ I, P(a(Y)) is homogeneous and P(a(x)) = A(x)^(deg P)·P(v) = 0. By the definition of S_x (18.4) their images under ι vanish on S_x; as I is generated by its homogeneous elements, a^ι(y) is a common zero of the P^ι, P ∈ I.

*Needs:* 17.1(a), 18.4; EntireCurvesAndGeneralType §§1.1(a) and 2.1; Mathlib `MvPolynomial.IsHomogeneous`, `MvPolynomial.homogeneousComponent`.

**Checks.**

- If X_0 ∉ I and no X_i lies in I, the tuple x = (1, v_1, …, v_(M_V)) of the classes of X_i/X_0 is a model of k(V), S_x = S(V), and a = b = id, h = 1, e = e′ = 1 satisfy (c) for every G ∉ I: h(x)·G(a(x)) = G(v) ≠ 0.
- V = (1, 0), the projective line, with v = (1, t), and the model x = (1, t, t²): step 1 gives A = 1, d = 1, a = (Y_0², Y_0Y_1) of degree e′ = 2; step 2 gives B = (X_0², X_0X_1, X_1²), T = X_0², e = 2, and h = Y_0·Y_0² = Y_0³ of degree ee′ − 1 = 3. Then b(a(Y)) − h(Y)·Y = (0, 0, Y_0²(Y_1² − Y_0Y_2)), which lies in I_x and vanishes on the conic cone S_x.

### Examples

- The Veronese maps between ℂ² and the conic cone (18.2, Checks; 18.5, Checks), where b ∘ a = h·id holds with h = y_0 and h = y_0³.
- The cone of a cuspidal model, which is not the point set of a cone of the right dimension (18.4, Checks).

### Dependencies

Layer 17 (17.1, (59)); EntireCurvesAndGeneralType §§1.1(a), 1.2(c), 2.1, 2.2, 4.1, 4.2(a), 4.3(b) and 4.7(g); EntireCurvesAndGeneralTypePartII §8.4(c); Mathlib (homogeneous polynomials, Euler's identity, the Cauchy estimate, compactness).

## Layer 19: The envelope condition from a section

This layer is §19 of the family. The envelope condition at a point of a cone asks for a lower bound of the circle mean of Φ_(δ,0) along framed discs through the point. One nonzero section of a model at ((n + 2)m, j) with j ≤ (1 + δ)m gives that bound at the points of a framed map off a hypersurface of the branched cover: the section becomes the quotient of two homogeneous polynomials, its domination becomes a bound on the cover, and the bound becomes a holomorphic function along each framed disc whose logarithm controls Φ_(δ,0).

### 19.1 The form P_l

Let C be a cone of dimension n in ℂ^(M+1) and l = (l_(i,α)) numbers indexed by 0 ≤ i ≤ M and α : {0, …, n} → {0, …, M}. For y ∈ ℂ^(M+1) and Q = (Q_0, …, Q_n) ∈ (ℂ^(M+1))^(n+1) define

    P_l(y; Q) = Σ_i Σ_α l_(i,α) · y_i · minor_α(Q),

with minor_α(Q) = det(Q_a(α(b)))_(a,b) (EntireCurvesAndGeneralType, Conventions). For a framed map u from Z to C with numbers l, P_l(u(p); F(p)) is the value P_l(p) of EntireCurvesAndGeneralType §6.5. Prove that P_l(c·y; ΛQ) = c·det Λ·P_l(y; Q) for c ∈ ℂ and Λ ∈ M_(n+1)(ℂ), where (ΛQ)_a = Σ_b Λ_(ab)·Q_b. (AAC26, AH/HyperbolicCones/Brody.lean, the form P_l and the framed polynomial maps.)

- P_l(y; Q) is linear in y and multilinear alternating in Q; the scaling law holds because minor_α(ΛQ) is the determinant of the product of Λ with the matrix (Q_a(α(b))).
- For frames Q, Q′ at the same point y, |P_l(y; Q′)|²/Gram(Q′) = |P_l(y; Q)|²/Gram(Q), as Q′ = ΛQ with Λ invertible and Gram(ΛQ) = |det Λ|²·Gram(Q) (EntireCurvesAndGeneralType §4.2(a)).
- Frame-free comparison: let u be a framed map from Z to C with comparison constant B, p = (ξ, t) ∈ Z.pts, c ≠ 0, y = c·u(p) and Q any frame at y. Then |y|²·Gram(Q) ≤ B·|P_l(y; Q)|²·(1 + |ξ|²) and |P_l(y; Q)|²·(1 + |ξ|²) ≤ B·|y|²·Gram(Q). Indeed T_y = T_(u(p)) and both frames span it (EntireCurvesAndGeneralType §4.3(b)(iii) and §4.3(b)(iv)), so Q = ΛF(p) with Λ invertible, and all four quantities are multiplied by |c|²·|det Λ|².

*Needs:* EntireCurvesAndGeneralType §§4.1, 4.2(a), 4.3(b)(iii), 4.3(b)(iv) and 6.5; Tau Ceti `Matrix.det_gram_sum_smul`; Mathlib `Matrix.det_mul`.

**Checks.**

- C = ℂ², y = (1, ξ), Q = ((1, ξ), (0, 1)) and l_(0,α) = 1 for α = (0, 1), all other l zero: P_l(y; Q) = 1·det((1, ξ), (0, 1)) = 1. With c = 2 and Λ = diag(1, 3): P_l(2y; ΛQ) = 2·det((1, ξ), (0, 3)) = 6 = 2·3·1. A variant without the factor y_i would give 3, the scaling by det Λ alone.

### 19.2 The envelope condition from a comparison of two polynomials

**(a)** [step 61] Prove: let C be a cone of dimension n in ℂ^(M+1), Z = (P, Δ) branched-cover data in n variables, and u a framed map from Z to C with numbers l and comparison constant B. Let m ≥ 1 and j ≥ 0 be integers and δ real with j ≤ (1 + δ)m, f, g ∈ ℂ[y_0, …, y_M] homogeneous of one degree, and c real, such that

- (i) every y ∈ pts with g(y) ≠ 0 is y_0·u(p) for some p ∈ Z.pts;
- (ii) |f(u(p))|²·|u(p)|^(2(n+2)m) ≤ c·|g(u(p))|²·(1 + |ξ|²)^j for every p = (ξ, t) ∈ Z.pts.

Then u(p) satisfies the envelope condition at level δ for every p ∈ Z.pts with f(u(p))·g(u(p)) ≠ 0. (AAC26, AH/HyperbolicCones/Brody.lean, the statement of step 61; proof in AH/LogGeneralType/HboundCompare.lean.)

Route (T1). Put E = (n + 2)m and r = (1 + δ)m − j ≥ 0. Given a point p of the conclusion, (ii) at p, whose left side is positive as f(u(p)) ≠ 0, gives c > 0, and the comparison of the framed map at p, |u(p)|²·Gram(F(p)) ≤ B·|P_l(p)|²·(1 + |ξ|²) with a positive left side, gives B > 0.

1. The bound on the cone: for every y ∈ pts with g(y) ≠ 0 and every frame Q at y,

       |f(y)|²·|P_l(y; Q)|^(2j)·|y|^(2E) ≤ c·B^j·|g(y)|²·|y_0|^(2E)·(|y|²·Gram(Q))^j.

   By (i), y = y_0·u(p′) with y_0 ≠ 0; f(y) = y_0^d·f(u(p′)) and g(y) = y_0^d·g(u(p′)) for the common degree d; (ii) at p′ and the frame-free comparison of 19.1 give the bound.
2. Fix p = (ξ, t) with f(u(p))·g(u(p)) ≠ 0 and x = u(p), so x_0 = 1. Let X and Q be holomorphic near 𝔻̄ with X(0) = x and Q(z) a frame at X(z) for z ∈ 𝔻̄; these conditions persist on a neighbourhood of 𝔻̄, as in the route of EntireCurvesAndGeneralType §4.5(d)(iv). Put Ψ = f(X)·P_l(X; Q)^j/(g(X)·X_0^E). By (i), X_0 ≠ 0 where g(X) ≠ 0, and the zeros of g ∘ X are isolated since g(x) ≠ 0; by step 1, |Ψ|² ≤ c·B^j·(|X|²·Gram(Q))^j/|X|^(2E), a continuous function on 𝔻̄. So Ψ extends holomorphically near 𝔻̄ (Mathlib `Complex.differentiableOn_update_limUnder_of_bddAbove`), and Ψ(0) ≠ 0: f(x), g(x) ≠ 0, and P_l(x; Q(0)) ≠ 0 by the frame-free comparison.
3. Sub-mean values: log|Ψ(0)|² ≤ m(log|Ψ|²) by Jensen's inequality at a nonvanishing centre (Tau Ceti `AnalyticOnNhd.log_norm_le_circleAverage_log_norm`), which is Jensen's formula (Mathlib `AnalyticOnNhd.circleAverage_log_norm`) with its zero terms, all nonnegative, dropped; log|X(0)|² ≤ m(log|X|²) and log Gram(Q(0)) ≤ m(log Gram(Q)) by EntireCurvesAndGeneralType §3.1(b)(i), because (n + 1)!·Gram(Q) = Σ_α |minor_α(Q)|² (Tau Ceti `Matrix.factorial_mul_det_mul_diagonal_mul_conjTranspose`) and the logarithm of the squared norm of a nowhere vanishing holomorphic map has Levi form FS ≥ 0 (EntireCurvesAndGeneralType §4.2(a), Tau Ceti `TauCeti.leviForm_comp_apply`).
4. On the circle, off the finitely many zeros of (fg) ∘ X, step 1 in logarithmic form gives m·Φ_(δ,0)(X, Q) ≥ log|Ψ|² + r·(log Gram(Q) + log|X|²) − log(c·B^j).
5. At the centre, the frame-free comparison of 19.1 at y = x gives m·Φ_(δ,0)(x, Q(0)) ≤ log|Ψ(0)|² + r·(log Gram(Q(0)) + log|x|²) + A_1 with A_1 = j·log(B·(1 + |ξ|²)) − log|f(x)|² + log|g(x)|² − E·log|x|², which depends on p only.
6. Steps 3–5 give Φ_(δ,0)(x, Q(0)) − (A_1 + log(c·B^j))/m ≤ m(Φ_(δ,0)(X, Q)), the envelope condition with the constant (A_1 + log(c·B^j))/m.

*Needs:* 19.1; EntireCurvesAndGeneralType §§3.1(b)(i), 4.2(a), 4.3(b)(iii), 4.3(b)(iv), 4.5, 6.1 and 6.5; EntireCurvesAndGeneralTypePartII §8.4(d); Tau Ceti `Matrix.factorial_mul_det_mul_diagonal_mul_conjTranspose`, `TauCeti.leviForm_comp_apply`, `AnalyticOnNhd.log_norm_le_circleAverage_log_norm`; Mathlib `AnalyticOnNhd.circleAverage_log_norm`, `Complex.differentiableOn_update_limUnder_of_bddAbove`.

**Checks.**

- C = ℂ², the trivial cover P = t, Δ = 1, and the framed map u(ξ, 0) = (1, ξ), u_1 = (0, 1) with P_l = 1 (19.1, Checks): Gram(u_0, u_1) = (1 + |ξ|²) − |ξ|² = 1, so the comparison holds with B = 1. Hypothesis (i) forces g to vanish where y_0 = 0, and (ii) reads |f(1, ξ)|²·(1 + |ξ|²)^(3m) ≤ c·|g(1, ξ)|²·(1 + |ξ|²)^j; for g = y_0^d it forces j ≥ 3m + deg f(1, ·), so j ≤ (1 + δ)m gives δ ≥ 2. Directly, on ℂ² with K = 0 the envelope condition holds everywhere at every level δ ≥ 2 and nowhere at levels δ < 2 (EntireCurvesAndGeneralTypePartII §8.4, Checks: the disc (1, Rz) with the frame ((1, Rz), (0, R)) has Gram = R² and m(Φ_(δ,0)) − Φ_(δ,0)(centre) = −(2 − δ)·log(1 + R²)).
- The sign r ≥ 0 of step 4 is j ≤ (1 + δ)m. For r < 0 the term r·(log Gram(Q) + log|X|²), whose circle mean is at least its value at the centre, would enter with the wrong sign.

### 19.3 The envelope condition from a nonzero section

**(b)** [step 81] Prove: let k have ι, ξ be a transcendence basis of K/k of n elements, x = (x_0, …, x_M) a model of K over k, C a cone of dimension n in ℂ^(M+1) with pts = S_x (18.4), (t, P, Δ) a presentation of K over k(ξ) (EntireCurvesAndGeneralType §6.3) with branched cover Z, u a framed map from Z to C adapted to x and (t, P, Δ) (EntireCurvesAndGeneralType §6.5), m ≥ 1 and j ≥ 0 integers and δ real with j ≤ (1 + δ)m, and s ∈ K a nonzero section at ((n + 2)m, j) for x and ξ (EntireCurvesAndGeneralType §5.2). There is a nonzero q ∈ ℂ[ξ_1, …, ξ_n] such that u(p) satisfies the envelope condition at level δ for every p = (ξ, t) ∈ Z.pts with q(ξ) ≠ 0. (AAC26, AH/ModelsAndBlowups/Dominates.lean, the statement of step 81, which derives it from step 61 and EntireCurvesAndGeneralType §6.4(e); proof in AH/ModelsAndBlowups/HbmaxHcons.lean.)

Route (T1). Write E = (n + 2)m, and S_0, …, S_M ∈ k[X][T] for the polynomials of the adapted framed map, S_i(ξ, t) = Δ(ξ)·x_i, so u(p) = S^ι(p)/Δ^ι(ξ).

1. Common denominator: as x_0 = 1 and x generates K, there are e ≥ 0, B_x ∈ k[Y] homogeneous of degree e with B_x(x) ≠ 0, and F_1, …, F_n, F_t, F_Δ, F_s ∈ k[Y] homogeneous of degree e + 1 with F_i(x) = ξ_i·B_x(x), F_t(x) = t·B_x(x), F_Δ(x) = Δ(ξ)^(−1)·B_x(x) and F_s(x) = s·B_x(x). Put g = Y_0·B_x and f = F_s, homogeneous of degree e + 1; then f(x)/g(x) = s and (fg)(x) = s·B_x(x)² ≠ 0.
2. Hypothesis (i) of (a): let y ∈ S_x with g^ι(y) ≠ 0. Every polynomial relation over k among the quotients F_l(x)/g(x) and (Y_b·B_x)(x)/g(x) = x_b becomes, after multiplication by a power of g, a homogeneous polynomial vanishing at x, hence (18.4) a relation among the same quotients at y. So ξ(y) = (F_i^ι(y)/g^ι(y))_i and t(y) = F_t^ι(y)/g^ι(y) satisfy P^ι(ξ(y), t(y)) = 0 and Δ^ι(ξ(y))·F_Δ^ι(y)/g^ι(y) = 1, so p(y) = (ξ(y), t(y)) ∈ Z.pts; and S_b^ι(p(y)) = Δ^ι(ξ(y))·y_b/y_0, so u(p(y)) = y/y_0.
3. Hypothesis (ii) of (a): in K, s·x_b^E is dominated by {ξ̂_0^j, …, ξ̂_n^j} for every b. Multiplying all terms by g(x)·Δ(ξ)^(e+1+E) (EntireCurvesAndGeneralType §5.1) and using homogeneity, f(S(ξ, t))·S_b(ξ, t)^E is dominated by the ξ̂_i^j·g(S(ξ, t))·Δ(ξ)^E. EntireCurvesAndGeneralType §6.4(e) turns this into a bound on Z.pts; dividing by |Δ^ι(ξ)|^(2(e+1+E)), summing over b with |u|^(2E) ≤ (M + 1)^(E−1)·Σ_b |u_b|^(2E), and using Σ_i |ξ̂_i|^(2j) ≤ (n + 1)(1 + |ξ|²)^j gives (ii) for f^ι and g^ι with some c.
4. The hypersurface: EntireCurvesAndGeneralType §6.3 writes the inverse of (fg)(x) as R(ξ, t)/q_0(ξ) with R ∈ k[X][T] and q_0 ∈ k[X] ∖ {0}, so (fg)(S(ξ, t))·R(ξ, t) − Δ(ξ)^(2(e+1))·q_0(ξ) vanishes in K, is a multiple of P, and vanishes on Z.pts. Put q = q_0^ι: where q(ξ) ≠ 0, (fg)^ι(u(p)) ≠ 0.
5. (a) applied to f^ι, g^ι gives the envelope condition at level δ at u(p) wherever q(ξ) ≠ 0.

*Needs:* 18.4, 19.2; EntireCurvesAndGeneralType §§5.1, 5.2, 6.1, 6.3, 6.4(e) and 6.5; EntireCurvesAndGeneralTypePartII §8.4 (Checks only).

**Checks.**

- K = k(t), x = (1, t), ξ = t, the presentation (t, T − X, 1) with Z.pts = {(ξ, ξ)}, and the adapted framed map u(p) = (1, ξ), u_1 = (0, 1) (EntireCurvesAndGeneralType Layer 6, Examples). The sections at (3m, j) are the polynomials in t of degree at most j − 3m (EntireCurvesAndGeneralType §5.2, Checks), so a nonzero one exists exactly for j ≥ 3m, and then j ≤ (1 + δ)m forces δ ≥ 2. The conclusion, the envelope condition at level δ ≥ 2 at every point, agrees with 19.2, Checks, and with EntireCurvesAndGeneralTypePartII §8.4, Checks.

### Examples

- The cone ℂ² with the trivial cover and the framed map (1, ξ): the comparison constant, P_l and the threshold δ = 2 (19.1, 19.2, 19.3, Checks).

### Dependencies

Layer 18 (18.4); EntireCurvesAndGeneralType §§3.1(b)(i), 4.1, 4.2(a), 4.3(b)(iii), 4.3(b)(iv), 4.5, 5.1, 5.2, 6.1, 6.3, 6.4(e) and 6.5; EntireCurvesAndGeneralTypePartII §8.4(d); Tau Ceti (Gram determinants as sums of squared minors and under a change of family, the Levi form, Jensen's inequality); Mathlib (Jensen's formula, removable singularities).

## Layer 20: The weight at the threshold

This layer is §20 of the family. Local derivative bounds at the points of a framed map give, through the supersolution bound, a lower bound for all supersolutions near each point that does not depend on the supersolution; with the envelope condition at every level above δ this is the hypothesis of the viscosity bound of the infimum of supersolutions. Read along the branches of the cover, the infimum gives a weight with local determinant bounds and a logarithmic upper bound.

### 20.1 The weight

**(62)** [step 62] Prove: let n ≥ 1 and δ ≥ 0, C a cone of dimension n in ℂ^(M+1), Z branched-cover data in n variables, and u a framed map from Z to C with numbers l and comparison constant B. Suppose:

- (H1) u(p) has a local derivative bound (18.1) for every p ∈ Z.pts;
- (H2) for every δ′ > δ there is a nonzero q ∈ ℂ[ξ_1, …, ξ_n] such that u(p) satisfies the envelope condition at level δ′ for every p = (ξ, t) ∈ Z.pts with q(ξ) ≠ 0.

Then there are w : ℂ^n × ℂ → ℝ and A ∈ ℝ such that

- (W1) w has local determinant bounds along the branches (EntireCurvesAndGeneralTypePartIII §16.1(b)(ii));
- (W2) w(p) ≤ A + (1 + δ)·ℓ(ξ) − (n + 2)·log|u(p)|² for every p = (ξ, t) ∈ Z.pts.

For every curvature field K of C, one may take w(p) = Φ_(δ, φ_min,δ)(u(p), F(p)) − (1 + δ)·log|P_l(u(p); F(p))|² for p ∈ Z.pts, with φ_min,δ the infimum of the supersolutions at level δ for (C, K), finite at every u(p), and w = 0 off Z.pts. (AAC26, AH/HyperbolicCones/Brody.lean, the statement of step 62; the branch condition in AH/HyperbolicCones/EqnRoot.lean; proof in AH/AnalyticStepProofs/FrameSpace.lean.)

Route (T1). Let K be a curvature field of C (EntireCurvesAndGeneralType §4.4(c)) and w as stated. By the comparison of the framed map, |u(p)|²·Gram(F(p)) ≤ B·|P_l(u(p); F(p))|²·(1 + |ξ|²) with Gram(F(p)) > 0, so P_l(u(p); F(p)) ≠ 0 and, Z.pts being nonempty (EntireCurvesAndGeneralType §6.2(a)(i)), B > 0.

1. (W2): by (43)(i) of EntireCurvesAndGeneralTypePartII §8.3 (n ≥ 1) a constant γ is a supersolution at level δ, so φ_min,δ ≤ γ. With 1 + δ ≥ 0 and the comparison, w(p) ≤ (1 + δ)·(log B + ℓ(ξ) − log|u(p)|²) − (n + 1 − δ)·log|u(p)|² + γ, which is (W2) with A = (1 + δ)·log B + γ.
2. A lower bound near each point, uniform in the supersolution: let (U, β) be a branch, ξ_0 ∈ U, and χ(ξ) = u(ξ, β(ξ)), holomorphic on U with values in pts. (H1) at (ξ_0, β(ξ_0)) gives D and a neighbourhood of χ(ξ_0), which contains an open neighbourhood W of χ(ξ_0); let U′ = U ∩ χ^(−1)(W), an open set containing ξ_0, as χ is continuous. Let φ be a supersolution at level δ. By (43)(ii) of EntireCurvesAndGeneralTypePartII §8.3 it is a supersolution at some level δ′ > δ, and (H2) gives q for δ′. At every ξ ∈ U′ with q(ξ) ≠ 0, χ(ξ) has derivative bound D and satisfies the envelope condition at level δ′ ≥ 0, so (53) of EntireCurvesAndGeneralTypePartII §11.2 gives φ(χ(ξ)) ≥ −D. A nonzero polynomial does not vanish on a nonempty open set, which contains a polydisc, a product of infinite sets (Mathlib `MvPolynomial.funext_set`), and φ ∘ χ is continuous on U′, as φ is of class C² near pts, so φ(χ(ξ)) ≥ −D on all of U′. D does not depend on φ.
3. The viscosity bound along a branch: on U, F_χ(ξ) = (χ(ξ), ∂_1χ(ξ), …, ∂_nχ(ξ)) = F(ξ, β(ξ)) by the derivative condition of the framed map, a frame through χ(ξ); g(ξ) = P_l(χ(ξ); F_χ(ξ)) is holomorphic and nowhere zero; and step 2 gives the lower bound near every point of U. (58) of EntireCurvesAndGeneralTypePartIII §12.6 makes φ_min,δ finite on χ(U), and w ∘ β = Φ_(δ, φ_min,δ)(χ, F_χ) − (1 + δ)·log|g|² of class P on U, with det ≥ c in the viscosity sense on a polydisc about each point of U. This is (W1).
4. Every p ∈ Z.pts lies on a branch (EntireCurvesAndGeneralType §6.2(a)(iii)), so φ_min,δ(u(p)) is finite.

*Needs:* 18.1, 19.1; EntireCurvesAndGeneralType §§4.1, 4.4, 4.5, 6.1, 6.2(a)(i), 6.2(a)(iii) and 6.5; EntireCurvesAndGeneralTypePartII §§8.2(a), 8.2(b), 8.3, 8.4(c), 8.4(d) and 11.2; EntireCurvesAndGeneralTypePartIII §§12.1, 12.6 and 16.1(b); EntireCurvesAndGeneralTypePartIII §16.6 (Checks only); Mathlib `MvPolynomial.funext_set`.

**Checks.**

- (H1) cannot be dropped. C = ℂ², K = 0, δ = 2, the trivial cover and u(ξ, 0) = (1, ξ): (H2) holds with q = 1 (19.2, Checks), and (H1) fails at every point (18.1, Checks). Every constant is a supersolution at level 2, since a constant γ is one at level δ exactly when δ < 2 + e^γ (EntireCurvesAndGeneralTypePartII §8.2, Checks), so φ_min,2 = −∞ and the formula gives no real weight. No weight w with (W1) and (W2) exists: (W2) reads w(ξ, 0) ≤ A + 3ℓ(ξ) − 3ℓ(ξ) = A, and a function on ℂ bounded above with det ≥ c > 0 in the viscosity sense near every point would be subharmonic and bounded above on ℂ, hence constant, while a constant satisfies det ≥ c > 0 at no point (EntireCurvesAndGeneralTypePartIII §16.6, Checks).
- The bound (W2) for the framed map (1, ξ) of the trivial cover of ℂ², with Gram = P_l = B = 1: w = −(2 − δ)·ℓ(ξ) + φ_min,δ(1, ξ), and the right side of (W2) is A − (2 − δ)·ℓ(ξ).

### Examples

- The negative control of 20.1, Checks, where the envelope condition holds and the derivative bounds fail.

### Dependencies

Layers 18 and 19 (18.1, 19.1); EntireCurvesAndGeneralType §§4.1, 4.4, 4.5, 6.1, 6.2(a)(i), 6.2(a)(iii) and 6.5; EntireCurvesAndGeneralTypePartII §§8.2, 8.3, 8.4 and 11.2; EntireCurvesAndGeneralTypePartIII §§12.1, 12.6 and 16.1(b); EntireCurvesAndGeneralTypePartIII §16.6 (Checks only); Mathlib (polynomial functions).

## Layer 21: Counting sections and the two theorems

This layer is §21 of the family. If a function field were not of general type, its sections with j < m would vanish, so the least slope a = inf j/m of nonzero sections would be at least 1; at the level δ = a − 1 the weight of Layer 20 exists and produces, through the polynomials with growth bounds of the third part, more independent sections just above slope a than the count bound allows just below it. Theorems A and B follow by passing to a smooth model and transporting the derivative bounds from S(V).

### 21.1 General type from local derivative bounds

**(a)** [step 83] Prove: let k have ι, K/k have transcendence degree n, x = (x_0, …, x_M) be a model of K over k (smoothness is not assumed), C a cone of dimension n in ℂ^(M+1) with pts = S_x (18.4), and h ∈ k[Y_0, …, Y_M] with h(x) ≠ 0. If every y ∈ pts with h^ι(y) ≠ 0 has a local derivative bound (18.1), then K/k is of general type in dimension n (EntireCurvesAndGeneralType §1.4(e)). (AAC26, AH/ModelsAndBlowups/Dominates.lean, the statement of step 83, for n ≥ 1; the step's inputs in AH/ModelsAndBlowups/HyperbolicFiniteCondition.lean; proof in AH/LogGeneralType/AddSubOfLe.lean.) Lean: `isOfGeneralType_of_localDerivativeBounds`.

Route (T1). For n = 0, K is algebraic over k, and of general type in dimension 0 (EntireCurvesAndGeneralType §1.4(e), second bullet). Let n ≥ 1; k has characteristic 0.

1. The framed map: EntireCurvesAndGeneralType §5.3(b) gives data for x with a transcendence basis ξ, and EntireCurvesAndGeneralType §6.5(h) gives a presentation (t, P, Δ) of K over k(ξ), with branched cover Z, and a framed map u from Z to C adapted to x and (t, P, Δ) with h^ι(u(p)) ≠ 0 for every p ∈ Z.pts. By hypothesis, (H1) of (62) holds.
2. The slope: suppose that K/k is not of general type. By EntireCurvesAndGeneralType §5.4(c), H((n + 2)m, j) = 0 whenever j < m. Let a be the infimum of j/m over the pairs m ≥ 1, j ≥ 0 with H((n + 2)m, j) ≠ 0; such pairs exist by EntireCurvesAndGeneralType §5.6(e)(i), so a is finite, and a ≥ 1. Put δ = a − 1 ≥ 0.
3. (H2) of (62): for δ′ > δ there are m ≥ 1 and j < (1 + δ′)m with a nonzero section at ((n + 2)m, j), and (b) of 19.3 gives the polynomial q.
4. The weight: (62) at level δ gives w and A with (W1) and w(p) ≤ A + a·ℓ(ξ) − (n + 2)·log|u(p)|² on Z.pts.
5. Many sections: let C′ be the constant of EntireCurvesAndGeneralType §5.6(e)(ii) for x and ξ, and C_1 = 2C′·(a + 2)^(n−1) + 1. (29) of EntireCurvesAndGeneralTypePartIII §16.6, with X the polynomials U_(0,0), …, U_(0,M) of u (X_0 = Δ, so X/Δ = u), b = n + 2, the slope a and the constant C_1, gives τ ∈ (0, 1] and E_1 such that for all large m there are ν_m ≥ C_1·τ·m^n polynomials, linearly independent over ℂ, of t-degree below deg P, with |S_i(p)|²·|u(p)|^(2(n+2)m) ≤ B_i·(1 + |ξ|²)^(j_1), j_1 = ⌈m·(a + τ)⌉ + E_1. Take such an m with mτ ≥ E_1 + 2. EntireCurvesAndGeneralType §6.5(i) gives ν_m elements of K, linearly independent over k, that are sections at ((n + 2)m, j_1).
6. The count: j_0 = ⌈ma⌉ − 1 ≥ 0 has j_0/m < a, so H((n + 2)m, j_0) = 0. With i = j_1 − j_0, E_1 + 1 ≤ i < mτ + E_1 + 2 ≤ 2mτ and j_1 + 1 < m·(a + τ) + E_1 + 2 ≤ m·(a + 2), so EntireCurvesAndGeneralType §5.6(e)(ii) gives ν_m ≤ C′·i·(j_1 + 1)^(n−1) ≤ 2C′·(a + 2)^(n−1)·τ·m^n < C_1·τ·m^n, a contradiction.

The order of the choices is part of the route: C_1 depends on x, ξ and a; then τ and E_1 come from (29); then m.

*Needs:* 18.1, 18.4, 19.3, 20.1; EntireCurvesAndGeneralType §§1.4(e), 5.2, 5.3(b), 5.4(c), 5.6(e), 6.5(h) and 6.5(i); EntireCurvesAndGeneralTypePartIII §16.6.

**Checks.**

- The arithmetic of step 6 with a = 1, τ = 1/2, E_1 = 3 and m = 10 (mτ = 5 = E_1 + 2): j_0 = 9, j_1 = 15 + 3 = 18, i = 9, which lies in [E_1 + 1, mτ + E_1 + 2) = [4, 10) and below 2mτ = 10; j_1 + 1 = 19 < m·(a + 2τ) = 20.
- Under the classical reading of EntireCurvesAndGeneralType §5.4 (Remark, used in no statement), for a smooth plane cubic H((n + 2)m, j) is nonzero exactly when j ≥ m, so a = 1 is attained, and dim H(3m, j) = 9(j − m) for j ≥ m + 1, within the count bound with C′ = 9. The hypothesis fails, as it must for κ = 0. With f the curve of 17.1, Checks, z ↦ [f(z)] maps ℂ onto the cubic and is an immersion, so every point of the cone is c·f(z_0) with c ≠ 0 and FS(f(z_0); f′(z_0)) > 0; the discs z ↦ c·f(z_0 + Rz) have FS = R²·FS(f(z_0); f′(z_0)) at the centre, unbounded in R, so no point has a derivative bound. Points off the zero set of h^ι exist: otherwise every homogeneous component of h^ι would vanish on the cone, which is stable under scalars, and so would be divisible by the cubic form, which is irreducible over ℂ, with a quotient over k; then every homogeneous component of h, and h itself, would vanish at x.
- Under the same reading, for a curve of genus 2 embedded by a line bundle of degree d, H(3m, j) has degree 2j − 3d(m − j) and is nonzero once that degree is at least 2, so a = 3d/(3d + 2) < 1, and the supposition of step 2 fails, as it must for a function field of general type.

### 21.2 Theorem A

**(b)** **Theorem A** [step 84] Prove: let k be a field with a ring homomorphism ι : k → ℂ and V a projective variety over k (EntireCurvesAndGeneralType §1.1(a)) of dimension n. If S(V) has no entire curve (EntireCurvesAndGeneralType §1.2(b)), then k(V)/k is of general type in dimension n (EntireCurvesAndGeneralType §1.4(e)). (AAC26, AH/ModelsAndBlowups/Dominates.lean, the statement of step 84, for n ≥ 1; the step in AH/ModelsAndBlowups/HyperbolicFiniteCondition.lean; the final theorem of the development in AH/AnalyticStepProofs/IntegralFilter.lean; route in AH/AnalyticStepProofs/CharZeroRingHom.lean, with the model of AH/AnalyticStepProofs/RelevantCoord.lean.) Lean: `ProjectiveVariety.isOfGeneralType_of_hasNoEntireCurve`.

Route (T1). For n = 0, k(V) is algebraic over k (EntireCurvesAndGeneralType §1.4(e), second bullet). Let n ≥ 1.

1. A smooth model: for an index r with X_r ∉ I, k(V) is generated over k by the classes v_i of X_i/X_r (EntireCurvesAndGeneralType §1.1(a)), so (1, v′_0, …, v′_(M_V)), with v′_i = v_i where v_i ≠ 0 and v′_i = 1 otherwise, is a model (EntireCurvesAndGeneralType §2.1). k has characteristic 0, and EntireCurvesAndGeneralType §2.4(d) gives a smooth model x, and EntireCurvesAndGeneralType §4.7(g) a cone C of dimension n with pts = S_x.
2. Transport: 18.5 with G = 1, homogeneous of degree 0 and not in the proper ideal I, gives e, e′, a, b and h with h(x) ≠ 0, a^ι(y) ∈ S(V) ∪ {0} and b^ι(a^ι(y)) = h^ι(y)·y on S_x. S(V) is a closed homogeneous set without entire curve (17.1), so 18.2 makes every y ∈ pts with h^ι(y) ≠ 0 a point with a local derivative bound.
3. 21.1 with x, C and h.

*Needs:* 17.1, 18.2, 18.5, 21.1; EntireCurvesAndGeneralType §§1.1(a), 1.2(b), 1.4(e), 2.1, 2.4(d) and 4.7(g).

Remark (Lang's conjecture, used in no statement). Take k = ℂ and ι the identity, and let V(ℂ) be the image of S(V) in ℙ^(M_V)(ℂ). S(V) has no entire curve exactly when every holomorphic map ℂ → V(ℂ) is constant (Remark of EntireCurvesAndGeneralType §1.2), and by Brody's theorem the compact space V(ℂ) has this property exactly when it is Kobayashi hyperbolic (Dem20, §0). Every subvariety of V inherits the property, and for n ≥ 1 general type in dimension n is the classical notion, the Kodaira dimension of a smooth proper model being n (EntireCurvesAndGeneralType §§1.4(g) and 1.5(h)). So Theorem A over ℂ, applied to V and to each of its subvarieties, gives the half of Lang's conjecture that passes from hyperbolicity to general type: every subvariety of a hyperbolic complex projective variety, the variety itself included, is of general type (Dem20, 4.7, the "only if" part). Dem20 gives this half only as a consequence of a further conjecture: its Remark 4.8 derives it from the General Type Conjecture 4.6, whose direction from measure hyperbolicity to general type the paragraph before 4.6 records as known only for surfaces.

### 21.3 Theorem B

**(c)** **Theorem B** [step 85] Prove: let k, ι, V and n be as in Theorem A, and G ∈ k[X_0, …, X_(M_V)] homogeneous with G ∉ I. If S(V) is hyperbolic modulo {y ∈ ℂ^(M_V+1) : G^ι(y) = 0} (EntireCurvesAndGeneralType §1.2(c)), then k(V)/k is of general type in dimension n. (AAC26, AH/ModelsAndBlowups/Dominates.lean, the statement of step 85, for n ≥ 1; the step in AH/ModelsAndBlowups/HyperbolicFiniteCondition.lean; the final theorem of the development in AH/AnalyticStepProofs/IntegralFilter.lean; route in AH/AnalyticStepProofs/CharZeroRingHom.lean.) Lean: `ProjectiveVariety.isOfGeneralType_of_isHyperbolicModulo`.

Route (T1). For n = 0 as in Theorem A. For n ≥ 1, take x and C as in step 1 of Theorem A, and a, b, h from 18.5 for this G, with h(x)·G(a(x)) ≠ 0. Put h′ = h·G(a_0, …, a_(M_V)) ∈ k[Y], so h′(x) ≠ 0. At y ∈ pts with h′^ι(y) ≠ 0, h^ι(y) ≠ 0 and G^ι(a^ι(y)) ≠ 0, so a^ι(y) is not in the zero set of G^ι, and 18.3 gives a local derivative bound at y. 21.1 with x, C and h′ concludes.

*Needs:* 17.1, 18.3, 18.5, 21.1; EntireCurvesAndGeneralType §§1.1(a), 1.2(c), 1.4(e), 2.1, 2.4(d) and 4.7(g).

**Checks.**

- The projective line V = (1, 0) has S(V) = ℂ² ∖ {0}, which carries the entire curve (1, z), and is hyperbolic modulo the zero set of no nonzero homogeneous G: d_S vanishes on all pairs (EntireCurvesAndGeneralType §1.2, Checks), and two non-proportional points off the finitely many lines G = 0 violate the condition. k(t)/k is not of general type, since κ(k(t)/k) = −∞ (EntireCurvesAndGeneralType §1.4, Checks). Both theorems are consistent with this.
- The plane cubic: its cone carries the entire curve f of 17.1, Checks, so neither theorem applies, consistently with κ = 0. For Theorem B: G = 0 meets the cubic in finitely many points, as G ∉ I, so f has two values f(z_1), f(z_2) off it that are not proportional, and they lie at chain pseudo-distance 0, through the discs z ↦ f(z_1 + Rz(z_2 − z_1)), of length log((R + 1)/(R − 1)).
- n = 0: a projective variety of dimension 0, for instance (1, (X_1)), has S(V) a finite union of punctured lines, which carries no entire curve; k(V) is algebraic over k and of general type in dimension 0. The development states the theorems for n ≥ 1.

### 21.4 The chain to the two theorems

Remark (the assembly, used in no statement). Theorems A and B rest on the following statements, each T1 in its roadmap unless marked T2.

- This roadmap: (59) with 17.2 and 17.3; 18.2 (for A) or 18.3 (for B); 18.5; 19.2 and 19.3; (62); 21.1.
- EntireCurvesAndGeneralType: §1.1(a), §1.2(b) and (c), §1.4(e), §2.1, §2.4(d), §3.1(b)(i), §3.2(c)(iii), §4.2(a), §4.3(b), §4.4(c) (T2), §4.7(g) (T2), §5.1, §5.3(b) (resting on §5.3(a), T2), §5.4(c), §5.6(e) ((ii) T2), §6.2(a)(i), §6.2(a)(iii) (T2), §6.3, §6.4(e), §6.5(h) and §6.5(i) (the latter resting, through §6.4(g), on §6.4(f), T2).
- EntireCurvesAndGeneralTypePartII: (43)(i) and (ii), and (53), which rests on (41) for k ≥ 2, (44), (45), (46), (48) and (50) (T2), with (48) resting on EntireCurvesAndGeneralType §4.6(e) (T2).
- EntireCurvesAndGeneralTypePartIII: (58), which rests on EntireCurvesAndGeneralType §4.6(f) (T2), and (29), which rests on (21), (16) and the other T2 statements of that roadmap upstream of (27), and, through (25), on EntireCurvesAndGeneralType §6.2(b) (T2), and, through (25) and (28), on EntireCurvesAndGeneralType §3.2(c)(ii) (T2).

### Examples

- The projective line, the plane cubic and curves of genus 2 (21.1, 21.3, Checks), under the classical reading of EntireCurvesAndGeneralType §5.4 where it is invoked.
- A smooth plane quartic: its cone has no entire curve (Layer 17, Examples), and Theorem A gives general type, as its genus is 3.

### Dependencies

Layers 17–20; EntireCurvesAndGeneralType §§1.1(a), 1.2(b), 1.2(c), 1.4(e), 2.1, 2.4(d), 4.7(g), 5.2, 5.3(b), 5.4(c), 5.6(e), 6.5(h) and 6.5(i); EntireCurvesAndGeneralTypePartIII §16.6.

## Downstream consumers

- EffectiveBombieriLangAndLangVojta and its Parts III and IV, planned, are to use Theorems A and B (21.2, 21.3): height bounds on varieties whose complex cone carries no entire curve or is hyperbolic modulo a hypersurface section, and finiteness of rational points when the complex points carry no entire curve.
- A roadmap on logarithmic general type from hyperbolicity modulo a hypersurface with boundary, the logarithmic analogue of Theorem B, could reuse (59), 18.2, 18.3 and 19.2, which are stated for arbitrary closed homogeneous sets and framed maps.
- A roadmap on Kobayashi hyperbolicity or on Brody's theorem for compact complex manifolds would compare its Brody lemma with (59), as the Remark of EntireCurvesAndGeneralType §1.2 compares the chain pseudo-distance with the Kobayashi pseudo-distance.
- 17.2 and 17.3 are statements about holomorphic discs in any subset of ℂ^N ∖ {0}, and 17.1(d) about discs in any closed homogeneous set.

## Scope and ownership

This roadmap owns:

- closed homogeneous sets, the division of discs by their zeros, the reparametrisation of discs with a large Fubini–Study derivative, normalised lifts and the uniform derivative bound for closed homogeneous sets without entire curve (Layer 17);
- local derivative bounds, their transport through polynomial maps b ∘ a = h·id from sets without entire curve and from sets hyperbolic modulo a subset, the set S_x of a model, and the maps between S_x and S(V) (Layer 18);
- the form P_l with its scaling law and the frame-free comparison, the envelope condition from a comparison of two homogeneous polynomials, and from a nonzero section of a model (Layer 19);
- the weight at the threshold (Layer 20);
- general type from local derivative bounds off a hypersurface, and the family's Theorems A and B (Layer 21).

Stated elsewhere and used here, not restated (the few carriers the formal statements need are written out again in `Suggested.lean`, with the same mathematical content, because a roadmap's Lean file cannot import another's):

- EntireCurvesAndGeneralType, the base of the family: §1.1(a) (projective varieties, k(V), S(V)), §1.2(b) and §1.2(c) (entire curves, chains, d_S, hyperbolicity modulo a set), §1.3(d) (pluricanonical forms and their regularity), §1.4(e) (general type in dimension n), §2.1 (models), the Remark of §2.2 (the ideal I_x of a model), §2.4(d) (smooth models), §3.1(b)(i) (the Green formula), §3.2(c)(iii) (normal families), §4.1–§4.5 (cones, Gram and FS, the geometry of a cone, curvature fields, Φ), §4.7(g) (the cone of a smooth model), §5.1–§5.6 (domination, data, sections, general type from sections, the count), §6.1–§6.5 (branched covers, branches, presentations, domination and bounds on the cover, framed maps with (h) and (i)).
- EntireCurvesAndGeneralTypePartII: §8.2 (supersolutions and their infimum), §8.3 ((43)(i), (ii)), §8.4(c) and §8.4(d) (the derivative bound and the envelope condition at a point), §11.2 ((53)).
- EntireCurvesAndGeneralTypePartIII: §12.1 (class P, det ≥ c), §12.6 ((58)), §16.1(b) (local determinant bounds along the branches), §16.6 ((29)).
- Mathlib and Tau Ceti, as listed in the supplier contracts below: the Borel–Carathéodory theorem, harmonic functions on discs as real parts, Jensen's formula, power series and locally uniform limits, isolated zeros and removable singularities, the Cauchy estimate, Euler's identity; the Dirichlet problem on balls, the weak maximum principle, Jensen's inequality, the Levi form, the invariance of the Fubini–Study form and Gram determinants.

Boundaries with neighbours:

- *Kobayashi theory.* The general Kobayashi theory of complex spaces is not planned here, as in EntireCurvesAndGeneralType. (59) is Brody's lemma for compact subsets of projective space, read on the cone (Remark of 17.1); Brody's theorem for compact complex manifolds is not stated. BlochLandauAndSchottky excludes Zalcman's rescaling lemma, the spherical derivative and Kobayashi hyperbolicity, and its Ahlfors lemma is a one-variable curvature statement. BallQuotientsAndComplexHyperbolicLattices §10.1 states that holomorphic maps from the disc and from the punctured disc to the quotient of a ball by a torsion-free lattice are distance-decreasing and that the quotient is hyperbolically embedded in its compactification, and GeometricFreyMazur uses the Kobayashi metric inside one route; neither states a Brody lemma.
- *The logarithmic variant.* The development's logarithmic general type (AAC26, AH/LogGeneralType/IsLogGeneralType.lean) is not restated, as in EntireCurvesAndGeneralType.

## Exact supplier contracts

### From Mathlib

- Complex analysis: `Complex.borelCaratheodory` (`Mathlib/Analysis/Complex/BorelCaratheodory.lean`: for f holomorphic on the disc of radius R with Re f ≤ M, M > 0, ‖f(z)‖ ≤ 2M‖z‖/(R − ‖z‖) + ‖f(0)‖(R + ‖z‖)/(R − ‖z‖)), used in (59); `InnerProductSpace.HarmonicOnNhd.exists_analyticOnNhd_ball_re_eq` (`Mathlib/Analysis/Complex/Harmonic/Analytic.lean`: a function harmonic on a disc is the real part of a function holomorphic there), used in 17.3; `AnalyticOnNhd.circleAverage_log_norm` (`Mathlib/Analysis/Complex/JensenFormula.lean`: Jensen's formula for f analytic near the closed disc with f(c) ≠ 0), used in 19.2; `Complex.norm_deriv_le_of_forall_mem_sphere_norm_le` (`Mathlib/Analysis/Complex/Liouville.lean`, the Cauchy estimate), used in 18.3; `Complex.differentiableOn_update_limUnder_of_bddAbove` (`Mathlib/Analysis/Complex/RemovableSingularity.lean`), used in 17.1(d) and 19.2; `DifferentiableOn.hasFPowerSeriesOnBall` (`Mathlib/Analysis/Complex/CauchyIntegral.lean`) and `HasFPowerSeriesOnBall.tendstoUniformlyOn` (`Mathlib/Analysis/Analytic/Basic.lean`), `TendstoLocallyUniformlyOn.deriv` and `Complex.differentiableOn_tsum_of_summable_norm` (`Mathlib/Analysis/Complex/LocallyUniformLimit.lean`), used in (59).
- Analytic functions: `AnalyticAt.exists_eventuallyEq_pow_smul_ne_zero_iff` (`Mathlib/Analysis/Analytic/IsolatedZeros.lean`: near a zero of finite order, f = (z − z_0)^k·g with g(z_0) ≠ 0) and `AnalyticOnNhd.eqOn_zero_of_preconnected_of_eventuallyEq_zero` (`Mathlib/Analysis/Analytic/Uniqueness.lean`), used in 17.1(d).
- Polynomials, matrices and topology: `MvPolynomial.IsHomogeneous`, `MvPolynomial.homogeneousComponent`, `MvPolynomial.IsHomogeneous.sum_X_mul_pderiv` (`Mathlib/RingTheory/MvPolynomial/EulerIdentity.lean`), `MvPolynomial.funext_set` (`Mathlib/Algebra/MvPolynomial/Funext.lean`: polynomials over a domain that agree on a product of infinite sets are equal), `Matrix.det_mul`, `IsCompact.exists_isMaxOn`, `IsCompact`; used in Layers 17–20.
- The carriers of the definitions restated in `Suggested.lean` from EntireCurvesAndGeneralType Layers 1 and 2: `MvPolynomial.aeval`, `Ideal.Quotient.mk` and `FractionRing` (`Mathlib/RingTheory/Localization/FractionRing.lean`), `IntermediateField.adjoin` (`Mathlib/FieldTheory/IntermediateField/Adjoin/Defs.lean`), `KaehlerDifferential.D` (`Mathlib/RingTheory/Kaehler/Basic.lean`), `exteriorPower.ιMulti` (`Mathlib/LinearAlgebra/ExteriorPower/Basic.lean`), `TensorPower` and `PiTensorProduct.tprod` (`Mathlib/LinearAlgebra/TensorPower/Basic.lean`, `Mathlib/LinearAlgebra/PiTensorProduct/Basic.lean`), `ValuationSubring` (`Mathlib/RingTheory/Valuation/ValuationSubring.lean`), `AlgebraicIndependent` and `IsTranscendenceBasis` (`Mathlib/RingTheory/AlgebraicIndependent/Defs.lean`); used in the formal statements of 21.1–21.3.

### From Tau Ceti

- `TauCeti.exists_harmonicOnNhd_ball_continuousOn_closedBall_eqOn_sphere` (`TauCeti/Analysis/PDE/PoissonIntegral/Ball.lean`: continuous data on a sphere of a finite-dimensional real inner product space have a harmonic extension continuous on the closed ball) and `TauCeti.le_of_laplacian_nonneg_le_frontier` (`TauCeti/Analysis/InnerProductSpace/Laplacian/WeakMaximumPrinciple.lean`: a function continuous on a compact K, of class C² with nonnegative Laplacian inside, is bounded on K by a bound on the frontier); used in 17.3.
- `TauCeti.leviForm` with `TauCeti.leviForm_comp_apply` (`TauCeti/Analysis/Complex/LeviForm/Basic.lean`), as fixed in EntireCurvesAndGeneralType (Conventions); used in 17.3 and 19.2.
- `Matrix.factorial_mul_det_mul_diagonal_mul_conjTranspose` (`TauCeti/LinearAlgebra/Matrix/Determinant/Rectangular.lean`: k!·Gram(B) is the sum of the squared moduli of the maximal minors); used in 19.2.
- `AnalyticOnNhd.log_norm_le_circleAverage_log_norm` (`TauCeti/Analysis/Complex/JensenFormula.lean`: for f analytic near the closed disc of radius r about c with f(c) ≠ 0, log‖f(c)‖ is at most the circle mean of log‖f‖); used in 19.2.
- `TauCeti.fubiniStudyHermitian` (`TauCeti/Analysis/InnerProductSpace/FubiniStudy.lean`), normalised with 1/π: the comparison of the Conventions, and π times its real part is the body of the Fubini–Study length in `Suggested.lean`. In the same file, `TauCeti.fubiniStudyHermitian_smul_apply_smul_smul` (the form at cy on (cv, cw) equals the form at y on (v, w), for c ≠ 0) and `TauCeti.fubiniStudyHermitian_apply_add_smul_add_smul` (adding multiples of y to the arguments changes nothing) give FS(cy; cV + ay) = FS(y; V), the invariance recorded in EntireCurvesAndGeneralType §4.2(a); used in 17.1 and, through it, in Layers 17–19.
- `Matrix.det_gram_sum_smul` (`TauCeti/Analysis/InnerProductSpace/Gram/ChangeOfFamily.lean`: for w_i = Σ_j U_ij·v_j, Gram(w) = |det U|²·Gram(v), with no independence hypothesis); used in 19.1.

### From TauCetiRoadmap.EntireCurvesAndGeneralType

- §1.1(a): projective varieties (M, I), their function fields k(V) generated by the classes of the X_i/X_b, and S(V), stable under nonzero scalars with S(V) ∪ {0} closed. Used in 17.1, 18.4, 18.5, 21.2, 21.3.
- §1.2(b): sets without entire curve; §1.2(c): chains, d_S with its invariance under scalars, symmetry and triangle inequality, and hyperbolicity modulo a set. Used in (59), 18.3, 21.2, 21.3.
- §1.3(d): the pluricanonical forms P_m = (Λ^n Ω_(K/k))^(⊗m) and their regularity on a subset of K, through which §1.4(e) is stated; §1.4(e): general type in dimension n, and the general type of algebraic extensions in dimension 0. Used in 21.1–21.3.
- §2.1: models of a finitely generated field; §2.4(d): smooth models in characteristic 0. Used in 18.4, 21.2, 21.3.
- §2.2, its Remark: the kernel I_x of k[Y] → K[T], Y_i ↦ x_i·T, is homogeneous prime, and (M, I_x) is a projective variety with function field K. Used in 18.4.
- §3.1(b)(i): m(u) − u(0) = ∫_𝔻 G·Lev(u; z; 1) dA for u of class C² near 𝔻̄. Used in 19.2.
- §3.2(c)(iii): normal families in eventual form. Used in (59).
- §4.1: cones, pts, T_y and frames; §4.2(a): FS(cy; cV + ay) = FS(y; V), FS ≤ |V|²/|y|², the Levi form of log|·|² is FS, Gram(MB) = |det M|²·Gram(B). Used in Layers 17–20.
- §4.3(b): (i) the compact unit slice, (iii) invariance under scalars, (iv) T_y of dimension n + 1 spanned by every frame, (v) analytic charts through frames, (vi) their local surjectivity, (vii) tangent spaces from the vanishing ideal. Used in 18.3, 18.4, 19.1.
- §4.4: curvature fields and (c) their existence; §4.5: Φ_(δ,φ); §4.7(g): the cone of a smooth model. Used in 19.2, (62), 21.2, 21.3.
- §5.1: domination and its invariance under a common factor; §5.2: data and sections H(E, j); §5.3(b): data exist in characteristic 0; §5.4(c): a nonzero section with j < m gives general type; §5.6(e): (i) sections exist, (ii) the count bound. Used in 19.3 and 21.1.
- §6.1: branched-cover data; §6.2(a)(i): Z.pts is nonempty; §6.2(a)(iii): branches through every point; §6.3: presentations; §6.4(e): domination gives bounds on the cover; §6.5: framed maps with their comparison constant, (h) adapted framed maps with h^ι ∘ u ≠ 0, (i) sections from polynomials with growth bounds. Used in Layers 19–21.

### From TauCetiRoadmap.EntireCurvesAndGeneralTypePartII

- §8.2: supersolutions at level δ and their infimum φ_min,δ ∈ [−∞, +∞]. Used in (62).
- §8.3, (43): (i) for n ≥ 1 some constant is a supersolution at level δ; (ii) a supersolution at level δ is one at every level near δ. Used in (62).
- §8.4(c): the derivative bound D at a point; §8.4(d): the envelope condition at level δ, monotone in δ. Used in Layers 18–20.
- §11.2, (53): for δ ≥ 0, a supersolution at level δ is at least −D at a point of pts with derivative bound D that satisfies the envelope condition at level δ. Used in (62).

### From TauCetiRoadmap.EntireCurvesAndGeneralTypePartIII

- §12.1: class P and the bound det ≥ c at a point and in the viscosity sense. Used in (62).
- §12.6, (58): along a holomorphic chart χ through frames, with g holomorphic and nonzero and a lower bound for all supersolutions near each point, φ_min,δ is finite on χ(U) and Φ_(δ,φ_min,δ)(χ, F_χ) − (1 + δ)·log|g|² is of class P with det ≥ c in the viscosity sense on a polydisc about each point. Used in (62).
- §16.1(b)(ii): local determinant bounds along the branches. Used in (62) and 21.1.
- §16.6, (29): for w with local determinant bounds along the branches and w ≤ A + a·ℓ − b·log|X/Δ^e|², for every C ≥ 0 there are τ ∈ (0, 1] and E with at least C·τ·m^n independent polynomials of t-degree below deg P bounded by B_i·(1 + |ξ|²)^(⌈m·(a+τ)⌉+E) after multiplication by |X/Δ^e|^(2bm), for all large m. Used in 21.1.

## References

- [AAC26] Levent Alpöge (original release); Andrew V. Sutherland (readable edition), *Readable edition of the Alpöge–Anonymous–Claude Lean proofs*, project 04-bombieri-lang-heights-hypersurfaces, 2026, GitHub repository AndrewVSutherland/alpoge-anon-claude at commit 91ea0fd, Apache-2.0. A machine-written Lean development over Mathlib, unrefereed; cited by file and by the step numbering of AH/AnalyticStepProofs/BirationalData.lean for definitions, statements and proof routes in Layers 17–21.
- [Dem20] Jean-Pierre Demailly, *Recent results on the Kobayashi and Green–Griffiths–Lang conjectures*, contribution to the 16th Takagi lectures, arXiv:1801.04765v2, 2020; cited in its arXiv numbering for Brody's theorem on compact complex spaces (§0), Lang's conjecture (4.7) and the derivation of its "only if" part from the General Type Conjecture (4.6, 4.8 and the paragraph before 4.6), in the Remark of 21.2.
