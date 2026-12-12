# Roadmap: UMD spaces

**Summary.** A Banach space has unconditional martingale differences (UMD) if changing the signs of finitely many martingale differences in a Bochner space costs a bounded factor. The least factor can be measured on a binary tree. It is also the unconditionality constant of the Haar decomposition. For every nonzero real or complex Hilbert space it is exactly the larger of the two conjugate exponents minus one.

The roadmap uses the finite approximation, convergence and transform extrapolation theorems specified in BanachValuedMartingales. It uses the conditional expectation and interpolation results in OperatorsOnBochnerSpaces, and the scalar Haar basis, finite representability and Rademacher geometry in BanachSpaceTheory. Here the coefficients of a Haar expansion can be Banach-valued, and the estimates for two martingales depend on the conditional law of their increments.

The first two layers identify the constant through finite sign tests and Haar projections. The third computes it in Hilbert space. The fourth relates it to duality, Bochner spaces and reflexivity. The last two use it to compare tangent martingales and to detect failure of UMD in iterated mixed norms.

## Conventions

Let `𝕂 = ℝ` or `ℂ`, let `1 < p < ∞`, put `p′ = p/(p−1)` and `p★ = max(p,p′)`. A scalar sign has modulus one. A Rademacher variable takes the two **real** values ±1 with equal probability, also over complex fibres. Write `βₚ(X)` for the least deterministic sign bound, with value ∞ if the finite bounds are empty and 0 on the zero space. Inequalities involving its reciprocal are written in multiplied form in Lean. Lower bounds from a one-dimensional subspace require a nonzero fibre.

On a filtered measure space require σ-finiteness of the measure on each conditioning level. A finite difference is strongly measurable at its own level, belongs to Lᵖ and has zero integral over every finite-measure event at the preceding level. This agrees with conditional mean zero for integrable differences and applies on infinite measure spaces. In a finite path an initial value is measurable at the initial level. For two-sided paths, use the backward value supplied by BanachValuedMartingales. Independent signs and coordinate samples live on auxiliary probability spaces.

## Layer 1: Finite tests for unconditional martingale differences

### 1.1 Paley–Walsh differences and the UMD constant

On the uniform sign cube write an increment as `dⱼ(r) = rⱼ aⱼ(r₁,…,rⱼ₋₁)` with arbitrary vector-valued amplitudes. The Lean predicate `CubeBound` tests an admissible C by `‖Σ cⱼdⱼ‖ₚ ≤ C‖Σ dⱼ‖ₚ` for every depth and every fixed scalar sign sequence. Take the infimum in the extended nonnegative reals. Prove monotonicity of admissibility, attainment whenever the infimum is finite, invariance under isometries, and the same bound for coefficients in the closed scalar unit disk by convexity. A one-step path in a nonzero space gives the lower bound 1. The finite cube and any independent sequence of fair signs have identical finite joint laws.

Prove that the same C works for every finite Lᵖ difference sequence and every σ-finite filtration. Recover the cube case by its coordinate filtration. For transfer in the other direction, restrict first to finite-measure events at time zero. Use finite filtrations, approximate their atom masses by dyadic rationals and realize the resulting conditional averages at selected binary levels. Refine times before prescribing signs. These steps preserve C in the limit. The terminal-denominator test, the difference-only test and the test also transforming the initial value have the same least C. For the last test put an independent first sign before the original filtration, multiply the whole path by it, and use the symmetry of its norm. Conversely subtract the initial value, or delete its coefficient by contraction. [AiB I, 4.2.1, 4.2.5–4.2.8, pp. 281–285][AiB] · [Finite approximation and joint multipliers][BM]

*Needs:* BanachValuedMartingales §§3.1–3.3; OperatorsOnBochnerSpaces §1.3; Tau Ceti relative conditional expectation.

### 1.2 Randomized UMD and change of exponent

Let R be the Lᵖ norm of the sum after independent Rademacher randomization, taken on the product space, and D the norm before randomization. Define `β⁺` by `R ≤ β⁺D` and `β⁻` by `D ≤ β⁻R`. The Lean predicate `RandomBound` tests finite probability filtrations with arbitrary atom masses. Approximation transfers **each bound separately** to σ-finite filtrations. Keep the two dyadic one-sided tests as separate constants when considering binary filtrations alone. For either class the pair of finite bounds characterizes unconditionality. Applying the real sign bound to a sequence and its sign transform gives both inequalities with β. Conversely real signs preserve the randomized norm, giving `βᴿ ≤ β⁻β⁺`. On a complex space restriction of scalars preserves the real-sign bound and `βᴿ ≤ βℂ ≤ (π/2)βᴿ` by the complex contraction estimate. [AiB I, 4.2.3–4.2.4, 4.2.10, pp. 282, 286, and 4.2.26, p. 301][AiB]

Finiteness at one exponent in (1,∞) implies finiteness at all. On the cube apply binary transform extrapolation to the same finite scalar multiplier, take the supremum and pass to general filtrations. This gives
`βₚ(X) ≤ 8(3e+1)(p/q + p′/q′)βq(X)` for 1<p,q<∞. The coefficient 8(3e+1)<74 comes from BanachValuedMartingales §6.3. AiB I, Theorem 4.2.7 gives the same comparison with coefficient 100. The general-filtration extrapolation also gives the weaker comparison proportional to pp′. [AiB I, 4.2.7–4.2.9, pp. 283–286][AiB] · [Binary extrapolation, §6.3][BM]

*Needs:* §1.1; BanachValuedMartingales §§6.2–6.3 and §7.2.

## Layer 2: Unconditional decompositions and the Haar system

### 2.1 Multipliers of a family of projections

Use Mathlib’s `HasSum` for unconditional summation and `ProjectionFamily` for the individual projections. The finite-tail criterion, countable support and invariance under reindexing handle arbitrary index sets. On a countably infinite set prove equivalence with convergence of all rearranged partial sums, convergence of every signed series in a fixed order, convergence of every subseries in that order, and summability after arbitrary bounded scalar multiplication. For the nontrivial rearrangement implication, if disjoint finite blocks have subsums bounded away from zero, put those subsums first in their blocks to violate the Cauchy criterion. [AiB I, 4.1.2, 4.1.4–4.1.6, pp. 269–272][AiB] · [Finite-tail criterion][SUM]

Let Dᵢ be continuous linear projections with `DᵢDⱼ=0` for i≠j. They give an unconditional decomposition exactly when the finite sums of their ranges are dense and every finite sign transform on those sums has a common bound C. The same least C bounds every multiplier with coefficients in the scalar unit ball, including suppression. Construct the bounded operator with expansion `Σ aᵢDᵢx`, its coordinate identity and the product law. On the closed span of the ranges density is automatic. This includes projections of arbitrary rank. For rank one reuse the existing Schauder multiplier. [AiB I, 4.1.8–4.1.10, pp. 273–275][AiB] · [Tau Ceti’s rank-one multiplier][BASIS]

For a densely spanning family the equivalent randomized test compares ‖x‖ in both directions with the supremum of the Lʳ norms of finite sums `Σ rᵢDᵢx`, 1≤r<∞. Under the test the randomized series converges unconditionally in Lʳ, and the bounds pass to the sum. For an ordered Schauder decomposition replace the lower estimate by an upper estimate on finite adjoint sums in Lʳ′. Pair the finite primal and dual expansions and average the product of matching signs. At r=1 use the maximum over the finite cube for the dual norm. [AiB I, 4.1.14–4.1.16, pp. 277–280][AiB]

*Needs:* BanachSpaceTheory §3.3; Mathlib unconditional summation and continuous linear projections; Tau Ceti Schauder multipliers.

### 2.2 Haar projections on the line and unit interval

For a dyadic interval I of length l take the L²-normalized Haar function `hᵢ = l^(−1/2)(1_left−1_right)`. The projection sends f to `hᵢ ∫ hᵢ f`. On I this equals the difference of two successive dyadic expectations. Summing from a parent J to level n gives the fine-level expectation on J minus its average there. Dyadic nesting gives pairwise disjointness of the projections. On the line their finite spans are dense in Lᵖ for 1<p<∞ on each compatible grid. For compactly supported integrable f, the norm of the root average is at most `|J|^(1/p−1)‖f‖₁`, which vanishes as the root grows. [AiB I, 4.2.11–4.2.12, pp. 287–289][AiB]

On [0,1) the mean and the cancellative Haar projections approximate every Banach-valued f in Lᵖ for **1≤p<∞**. The partial sum through a complete generation, including the mean, is the dyadic conditional expectation. For a simple function, apply Tau Ceti’s scalar dyadic convergence to each real indicator times its vector value. The closed interval in that theorem and [0,1) differ by a null endpoint. Bochner simple-function density and contractivity give the limit for general f, including at p=1. The cancellative projections alone span a dense subspace of the mean-zero functions. For the indicator of the left half, the root projection is 1/2 on the left and −1/2 on the right, and the mean is 1/2. [AiB I, 4.2.11–4.2.13, pp. 287–290][AiB] · [Scalar dyadic convergence][DYADCONV] · [Scalar interval Haar basis, §3.5][BST]

For 1<p<∞ the least unconditional multiplier bound on either domain is βₚ(X). Embed a binary cube in one interval for the lower bound and order the Haar splits one parent at a time for the upper bound. This allows different signs on intervals of the same generation. Density and the finite sign bound give unconditional convergence. On the line, apply each general one-sided estimate to the parent-by-parent filtration and pass to the limit. The randomized norm is bounded above by β⁺‖f‖ₚ and below by ‖f‖ₚ/β⁻ for a nonzero UMD space. General scalar martingale differences, including the initial expectation, give an unconditional decomposition on the terminal σ-algebra generated by the filtration. BanachSpaceTheory §§3.1–3.5 supplies the scalar interval theory. Tau Ceti’s `haarUnconditionalBasis` and scalar estimates give the real-sign bound and the unimodular L² identity. The Banach-fibre theorem identifies the constant also for complex phases and on shifted grids. [AiB I, 4.1.11, pp. 275–276, 4.2.13, pp. 289–290, 4.5.8 and 4.5.16, pp. 337, 347][AiB] · [Scalar Haar bounds and unconditional basis][HAAR]

*Needs:* §§1.1–1.2 and §2.1; BochnerSpaces §3.2; BanachValuedMartingales §4.1; Tau Ceti scalar Haar bounds and dyadic convergence.

## Layer 3: Burkholder functions and Hilbert-space subordination

### 3.1 Zigzag concavity and the scalar lower bound

A real function U on X×X is zigzag-concave when `z ↦ U(x+z,y+cz)` is real-concave for every scalar sign c. For a midpoint-concave slice, a lower bound on a neighborhood controls the oscillation at its centre by repeated bisection. This gives continuity. Apply Tau Ceti’s midpoint theorem to the negative slice to obtain concavity. [Midpoint convexity][MID] Concavity on the slices is equivalent to Jensen’s inequality for every finite simple mean-zero increment, by testing all two-point laws. Iterated conditional Jensen makes the integral of U decrease along a simple martingale and its sign transform. On infinite measure localize simple paths and use U(0,0)=0. [AiB I, 4.5.1–4.5.5, pp. 329–332][AiB]

At fixed p and C, `burkholder_certificate` identifies the cube bound with the existence of a zigzag-concave majorant of `‖y‖ᵖ−Cᵖ‖x‖ᵖ`. One can choose U(0,0)=0, homogeneous of degree p, and invariant under separate scalar phases. Construct the envelope by taking the supremum of terminal expected payoffs from (x,y). Splice two finite trees by a first split and interleave their time steps to retain deterministic signs. The bound at the origin and a split through the diagonal control finiteness at every point. Conversely telescope Jensen on simple paths. This construction gives the least C. [AiB I, 4.5.6, pp. 332–336][AiB]

For p≥2 the real lower bound reduces to a concave w on the line majorizing `|(1+s)/2|ᵖ−Cᵖ|(1−s)/2|ᵖ` and satisfying `w(s)=|s|ᵖw(1/s)` for s≠0. The one-variable implication `scalar_lower_from_concave` gives C≥p−1 for every p>1. Compare the secant from (C−1)/(C+1) to 1 with the two one-sided slopes at 1. Reciprocity makes the sum of those slopes pw(1). At contact with a differentiable obstacle the one-sided slopes of the concave majorant agree with the obstacle derivative. Recover the p≤2 lower bound by conjugate duality of the scalar transform (finite scalar norming suffices). [AiB I, 4.5.7, 4.5.9–4.5.10, pp. 337–343][AiB] · [Burkholder, §§2–4 and §§14–15][BURK]

*Needs:* §1.1; Mathlib finite scalar Lᵖ duality; Tau Ceti midpoint convexity.

### 3.2 Differential subordination in Hilbert spaces

Put b=p★−1 and α=p(1−1/p★)^(p−1). For radii x,y≥0 take `Uₚ(x,y)=α(y−bx)(x+y)^(p−1)`. Show `yᵖ−bᵖxᵖ ≤ Uₚ(x,y)`. For p≥2 this is Tau Ceti’s scalar power inequality after negating its function and multiplying by α. For p<2 give the conjugate-exponent or scalar calculus argument. At p=2 the difference of squares is exact. [AiB I, 4.5.18, p. 348][AiB] · [Scalar Bellman estimates][BELL]

Use Osękowski’s radial kernels to prove the Hilbert-space supporting-plane inequality. For p<2 use `u=y²−x²` on x+y<1 and `1−2x` elsewhere. For p>2 use 0 on x+y≤1 and `(y−1)²−x²` elsewhere. For each kernel prove the supporting affine bound at (x,y) in all directions with ‖w‖≤‖v‖, using real inner products, including at a zero radius and at the interface. It implies concavity on those lines. The kernel is nonpositive when y≤x. Its integral against t^(p−1) at (x/t,y/t) recovers Uₚ with factor p^(3−p)(2−p)/2 below 2 and p^(3−p)(p−1)ᵖ(p−2)/2 above 2. Bound the absolute integral by Cₚ(xᵖ+yᵖ) before exchanging integrations. [AiB I, 4.5.19–4.5.22, pp. 349–353][AiB] · [Osękowski, Burkholder’s method][OSEK]

In `differential_subordination`, for martingales in two possibly different Hilbert spaces, assume the initial norm and each succeeding jump norm of g are bounded by the corresponding quantities for f. Then `‖gₙ‖ₚ ≤ b‖fₙ‖ₚ`. Apply the affine bound conditionally before summing. For integer time, use the backward limits and their norm inequality. At a finite lower cutoff a, clip gₐ to the ball of radius ‖fₐ‖ and keep the later increments. The Lᵖ error is the norm of `(‖gₐ‖−‖fₐ‖)₊` and vanishes by backward Lᵖ convergence. Predictable operator contractions give subordinate transforms, including the tail coefficient on the backward limit. Over all filtrations the constant is sharp for each pair of nonzero Hilbert spaces, by placing scalar tests on unit real lines in the two spaces. In particular β₂=1 on every nonzero real or complex Hilbert space. The upper bound for a single fixed transform can be smaller. [AiB I, 4.2.14, p. 291, 4.2.22, pp. 297–298, and 4.5.11–4.5.16, pp. 344–347, errata p. 345][AiB]

For `hilbert_square_function`, put `Sₙ=(‖f₀‖²+Σⱼ‖dfⱼ‖²)^(1/2)` and `b=p★−1`. Then `‖Sₙ‖ₚ ≤ b‖fₙ‖ₚ` and `‖fₙ‖ₚ ≤ b‖Sₙ‖ₚ`. In the Hilbert sum of n+1 copies of H, put f₀ in coordinate 0 and the jth jump in coordinate j. Each coordinate inclusion is a linear isometry, so the two martingales have equal initial norms and equal jump norms at every step. The terminal norm in the sum is Sₙ. Apply `differential_subordination` in both directions. At p=2 this gives equality. Burkholder proves the first inequality sharp for 1<p≤2 and the second sharp for 2≤p<∞. [Burkholder, Theorem 3.1, pp. 87–88][BURKSQ] · [Scalar square function, AiB I, 4.1.1, pp. 268–269][AiB]

*Needs:* §1.1 and §3.1; BanachValuedMartingales §4.1 and §6.1; Tau Ceti scalar Burkholder power inequality.

**Check.** At p=3 the Hilbert formula gives β₃(ℝ)=2. For p≥2 the radial majorization specializes to `TauCeti.mul_burkholderPhi_le`, and at p=2 both sides equal y²−x² for nonnegative x,y. [Scalar Bellman estimates][BELL]

## Layer 4: Stability and reflexivity of UMD spaces

### 4.1 Duals, Bochner spaces and interpolation

An isomorphism J transports an admissible bound at cost at most ‖J‖‖J⁻¹‖. A space finitely representable in X inherits each of its bounds β, β⁺ and β⁻ at the same exponent. In a finite test the differences span a finite-dimensional subspace. Transport them through a linear embedding of distortion at most 1+ε and let ε decrease to zero. For β⁺ and β⁻ use the weighted finite filtrations of §1.2. Linearity preserves their conditional mean-zero equations on each atom. This also proves monotonicity for closed subspaces. Use `TauCeti.FinitelyRepresentable` for this relation. Prove `βₚ′(X*)=βₚ(X)` by pairing finite simple terminal functions with simple dual tests and transposing the martingale difference projections. This finite argument works before reflexivity is known. The deterministic bound passes to closed quotients by identifying their duals with annihilators. [AiB I, 4.2.17, pp. 292–294, and 4.3.6–4.3.8, pp. 307–309][AiB] · [Finite representability][FINREP]

At the matching exponent, the β of an ℓᵖ direct sum is the supremum of the component β’s, for arbitrary index sets. Finite-coordinate tests give the lower bound and Tonelli gives the upper. Fubini gives `βₚ(Lᵖ(ν;X))=βₚ(X)` whenever ν has a measurable set of positive finite mass. Normalized indicators give the reverse inequality. If there is no such set, Lᵖ is zero. For β⁺ and β⁻ separately use general finite probability filtrations and Fubini, avoiding any assumption about equality of individual one-sided dyadic constants. [AiB I, 4.2.15–4.2.17, pp. 291–294][AiB]

For a compatible Banach couple, 0<θ<1 and finite exponents p₀,p₁>1 with `1/p=(1−θ)/p₀+θ/p₁`, bound the UMD constant at p on both the complex interpolation space and the real second mean space by `βₚ₀(X₀)^(1−θ)βₚ₁(X₁)^θ`. `beta_complexMethodSpace_le` uses Calderón’s space of a complex Banach couple. Over either scalar field, `walshBound_secondMean` tests each finite sign transform in the Lions–Peetre second mean norm. The common normalization of the two finite cube sums cancels. Interpolate the same signed conditional difference operator on the full finite probability space at both endpoints. For the second mean norm, apply it pointwise to a representing function. The product formula weights the two endpoint norms with exponents 1−θ and θ, giving the same coefficient. Interchanging the endpoints and taking them equal are allowed. [AiB I, 4.2.17, pp. 292–294][AiB] · [Banach couples and operator interpolation, §§2.2–2.4][NC] · [Bochner interpolation, §§3.2–3.3][OBS] · [Complex operator interpolation][CALD] · [Second mean product formula][MEAN]

For any nonzero real or complex Hilbert space H and any measure ν with a measurable set of positive finite mass, `beta_hilbertLp_between` gives `βₚ(Lᑫ(ν;H))=p★−1` for q between 2 and p, including both endpoints. At q=2 the Bochner space is Hilbert. At q=p use the matching-exponent identity with fibre H. Interpolate these endpoints for complex H using the Bochner isometry in OperatorsOnBochnerSpaces §3.2. Each finite test is supported, up to null sets, on a common σ-finite subset of the inner measure space. For real H use the isometric inclusion into its Hilbert complexification, then restrict scalars. A normalized indicator times a unit vector embeds the scalar line, giving the lower bound. Taking H equal to the scalar field recovers the scalar formula. [AiB I, 4.2.22, pp. 297–298][AiB] · [Bochner interpolation, §3.2][OBS]

*Needs:* §§1.1–1.2 and §3.2; BochnerSpaces §2.4, §4.2 and §8.1; OperatorsOnBochnerSpaces §§3.2–3.3; Tau Ceti finite representability, complex operator interpolation and the second mean product formula.

### 4.2 Finite-dimensional obstructions and James’s criterion

In `linfty_growth` let N≥1, m=⌊log₂ N⌋ and M=⌈log₂ N⌉. For `b=βₚ(ℓ∞ᴺ)=βₚ′(ℓ¹ᴺ)` prove
`max(p★−1,m/2) ≤ b ≤ min(N^(1/p)(p★−1), 200p★ max(1,M))`.
The scalar line gives the first lower bound. The identity into ℓᵖᴺ has distortion at most N^(1/p), and the matching-exponent formula gives its UMD constant p★−1. For the logarithmic estimates embed the adjacent powers of two by padding with zeros. In dimension 2ⁿ the alternating binary differences have a linear-size diagonal and a bounded untransformed sum. The upper estimate uses ℓⁿ on the same coordinates and change of exponent for n≥2, and the Euclidean comparison for n=1. Dimension one has the scalar constant. [AiB I, 4.2.19, pp. 294–296][AiB] · [Finite dyadic lower witnesses at exponent two][EXTLOW]

Osękowski defines βₚ using one deterministic scalar sign for each vector difference, shared by all N coordinates. For this constant his Theorem 1.4 gives b≥√N for N≤4 and b≥2+ln(N/4) for N≥5, at every 1<p<∞. The coordinatewise signs occur in Theorem 1.1, the sharp L∞-to-L¹ estimate. [Osękowski, definition on p. 1 and Theorems 1.1 and 1.4 on p. 4][OSEKINF]

On ℓ∞ᴺ the binary witnesses give the lower bound cₚ√m for each of β⁺ and β⁻. Randomizing the original and the alternating sequences recovers partial sums of a scalar random walk. The deterministic constants of ℓ∞ᴺ and, by duality at the conjugate exponent, of ℓ¹ᴺ grow without bound. A space containing either family with uniformly bounded distortion therefore fails UMD. This applies to ℓ¹, ℓ∞ and c₀. [AiB I, 4.2.19][AiB]

Garling’s lower randomized estimate for real ℓ¹ holds for every 1<p<∞ on general filtrations. Every real L¹(ν) inherits the same bound, for arbitrary ν. Approximate a basis of a finite-dimensional subspace by simple functions on a common finite partition. On the cells of finite positive mass their span embeds in ℓ¹ by weighting each coordinate by its cell mass. The approximation gives distortion arbitrarily close to one on the original subspace. Apply `randomBound_finitelyRepresentable`. If ν admits arbitrarily many disjoint sets of finite positive mass, their normalized indicators also embed each ℓ¹ᴺ in L¹(ν), so that space fails UMD. [AiB I, Remark 4.2.4][AiB] · [Garling][GAR] · [Veraar, §1, pp. 3–4][VER]

Use Tau Ceti’s finite Helly criterion for simultaneous dual evaluations. The library gives a witness of norm <M+ε for each ε>0. The book’s weak inequality gives the same criterion by taking ε/2. For a Banach space, Tau Ceti’s triangular James criterion characterizes nonreflexivity by unit-ball sequences xⱼ and uᵢ with `uᵢ(xⱼ)=θ` for i≤j and 0 otherwise, for a single θ>0. Since θ≤1, replacing each xⱼ by xⱼ/4 gives the book’s normalization 0<θ/4<1/2. [Finite Helly criterion][HELLY] · [Triangular James criterion][JAMES] · [AiB I, 4.3.1–4.3.2, pp. 302–306 and errata p. 305][AiB]

For `james_separated_hulls`, prove that a Banach space is nonreflexive exactly when some sequence in its closed unit ball has the following property. There is a δ>0 such that at every cut the initial and tail convex hulls have distance at least δ. At the cut after xₖ, the functional uₖ₊₁ vanishes on the initial hull and takes the value θ on the tail hull. Conversely, in a reflexive space the decreasing norm-closed convex tail hulls are weakly compact and have a common point. Approximate that point within δ/2 by a finite convex combination of the sequence. A cut after the last index of this combination contradicts separation. [Weak compactness and reflexivity][BST]

Take a sequence in the unit ball with uniform hull separation δ>0. Average consecutive blocks of equal length to form a binary martingale. If the two child averages are L and R, the jumps from their parent are ±(L−R)/2. Every jump has norm at least θ=δ/2, at every depth. Assume an upper randomized bound A at one exponent p. The map `a ↦ Σ aⱼrⱼdⱼ` embeds real ℓ∞ᴺ into the Bochner Lᵖ space of the product with the sign cube. Keeping one sign-coordinate gives a lower bound θ‖a‖∞. Contraction of the signs and the upper randomized bound, with the initial value included and then suppressed, give the upper bound A‖a‖∞. The matching-exponent identity in §4.1 gives the product space the same upper randomized bound A. Its subspaces would then give `βₚ⁺(ℓ∞ᴺ)≤A²/θ` for every N, contrary to the preceding lower bound. This proves reflexivity, also over ℂ by restriction of scalars. The transfer of the upper bound under finite representability now gives superreflexivity. [AiB I, 4.3.3–4.3.8, pp. 306–309, and errata p. 307][AiB] · [Garling][GAR]

For a tree of depth m, martingale cotype q would bound θm^(1/q) uniformly in m, which is impossible. For nontrivial martingale type apply the dual martingale cotype theorem. Finite tests transfer either hypothesis under finite representability, yielding superreflexivity in both cases. [AiB I, 4.3.5, p. 307][AiB]

*Needs:* §1.2, §3.2 and §4.1; BanachSpaceTheory §2.3; BochnerSpaces §3.2; BanachValuedMartingales §§7.1–7.2; Tau Ceti’s triangular James criterion.

## Layer 5: Tangency and decoupling

### 5.1 Conditional laws and transforms of tangent martingales

Two adapted increments d,e are tangent when their laws agree after restriction to each past event A. For every Borel B, `μ(A∩{d∈B})=μ(A∩{e∈B})`. Test first on finite-measure A. Equivalently, test nonnegative product-measurable functions h(d,v) and h(e,v) for a past-measurable parameter v, or test all integrable Bochner-valued h. Rectangles, restriction to a finite past cover, and a monotone class argument give equality of the joint laws. Testing indicators on the finite cover recovers tangency from the integrable formulation. Predictable measurable substitutions preserve it. For strongly measurable Banach variables one may use their essentially separable ranges. [AiB I, 4.4.4–4.4.6, pp. 321–323][AiB]

First prove `predictable_scalar_transform` from §1.1. Approximate the path and its predictable coefficients jointly on a finite filtration. Refine each level one parent at a time, keeping the other branches fixed. The coefficient on the active parent is a single deterministic scalar. The binary transfer preserves its bound, and an independent initial sign includes the initial value.

Now let f,g start at the same value and suppose that at each step the **pairs** (df,dg) and (dg,df) have the same conditional law. For predictable scalar contractions v, including a constant initial coefficient, prove `‖(v⋆g)ₙ‖ₚ ≤ βₚ(X)‖fₙ‖ₚ`. Split each step into half the sum and half the difference. Given the past and the sum, the difference is conditionally symmetric. The two interleaved increments of f are transformed into those of v⋆g by the predictable coefficients v and −v. Apply the preceding estimate once. Setting v=1 and interchanging the pair gives both terminal inequalities in `tangent_terminal_comparison`. Conditional independence given the past and equality of the two marginal conditional laws imply exchangeability of the pair, by testing rectangles. Conversely, testing the comparison on binary pairs (d,±d) bounds the **real-sign** β and characterizes UMD. For mere marginal tangency, compare each sequence to a common conditionally independent copy to obtain β². On each finite initial event, use the common conditional law on a Polish subspace containing the essentially separable ranges and sample the copy on independent auxiliary coordinates. [AiB I, 4.2.25–4.2.26, pp. 300–301, 4.4.9–4.4.14, pp. 324–328][AiB] · [McConnell, Theorem 2.2][MCC]

Two-sided scalar predictable transforms include the backward coefficient and the backward limit. Truncate in both directions using the convergence and domain theorem for transforms. The same constant is retained. The elementary randomized proof costs β⁻β⁺ for real contractions. Complex coefficients acting on real Rademachers use the complex contraction factor unless the sharp predictable-transform theorem is used directly. [AiB I, 4.2.25–4.2.26, pp. 300–301][AiB] · [Transforms, §§6.1–6.3][BM]

*Needs:* §§1.1–1.2; BanachValuedMartingales §§3.2–3.3, §4.1 and §6.1; Mathlib conditional distributions and product measures.

### 5.2 Decoupling on product spaces and on a tree of atoms

Let ξⱼ be centered adapted Lᵖ variables independent of the preceding σ-algebra. On two independent copies allow an operator coefficient vⱼ predictable for the joint past, with each fixed-vector evaluation strongly measurable and uniformly bounded in the strong-operator L∞ sense. Replacing ξⱼ in one coordinate by its copy in the other changes the Lᵖ norm of the transformed sum by at most βₚ(Y) in either direction. Only the output space Y needs UMD. The swapped pairs have the same conditional law, so §5.1 applies after predictable substitution (`decouple_independent`). Conversely choose real signs and rank-one coefficients on a nonzero input to recover randomized binary UMD. [AiB I, 4.4.1–4.4.3, pp. 319–321][AiB]

For a countable refining partition into cells of positive finite mass, assign to each cell A a function φₐ supported there, constant on its children and of mean zero. Independently sample a point tₐ with the normalized restricted law on each cell. For every finite subsum the norms of `Σφₐ(s)` and `Σcₐ1ₐ(s)φₐ(tₐ)` compare in both directions with βₚ(X) for arbitrary scalar phases. Revealing the original and independently sampled child makes the two increments conditionally exchangeable. Apply §5.1 and pass from finite subsets to an unconditionally convergent series by the finite-tail criterion. Levels are indexed by integers and the base measure may be infinite. [AiB I, 4.4.15, pp. 328–329][AiB]

*Needs:* §1.2, §2.1 and §5.1; Mathlib independent products of probability measures.

## Layer 6: Stein’s inequality, type and cotype, and iterated mixed norms

### 6.1 Randomized conditional expectations and Banach space geometry

For arbitrary fⱼ in Lᵖ(S;X), the Lᵖ norm of `Σ rⱼ Eⱼfⱼ` on S times the independent sign space is bounded by β⁺ times the norm of `Σ rⱼfⱼ`. At each σ-finite conditioning level, Tau Ceti’s `SigmaIntegrable.exists_isRelativeCondExp` gives the individual expectation and `IsRelativeCondExp.eLpNorm_le` gives its Lᵖ contraction. For the randomized estimate, insert the signs on successive steps of a product filtration and apply β⁺ at the same exponent. On the finite Rademacher span the corresponding transform uses coordinate tail projections. Telescoping in each coordinate identifies its terminal value with Eⱼfⱼ. The strong, weak and Hardy formulations follow from the transform extrapolation theorem on its stated domains. [AiB I, 4.2.23–4.2.24, pp. 298–300][AiB] · [Relative conditional expectations][RELCE]

On the finite sign cube let `πₙf=Σ rⱼ E(rⱼf)`. Walsh characters have the orthogonality identity `Σ_A w_A(r)w_A(s)=2ⁿ1_{r=s}`, by expanding a product, so the vector-valued Walsh expansion follows by finite summation. The first-order projection retains just the singleton characters. Group nonconstant characters by their last index, retain the constant term separately, randomize these groups, and average the auxiliary signs to extract πₙ. Obtain `‖πₙ‖≤β⁺` uniformly in n. On any space supporting independent fair signs, conditioning on the finite sign σ-algebra leaves πₙ unchanged. Kahane–Khintchine and duality give independence of the exponent in the definition of K-convexity. [AiB I, 4.3.9–4.3.11, pp. 309–311][AiB]

Measure type s and cotype q on the same s- and q-moments as the desired martingale inequalities. The existing second-moment definitions give the same *exponents* by Kahane–Khintchine. To keep the constants, use the displayed moments on both sides. Type s yields martingale type s with constant at most β⁻ times the type constant (1<s≤2). Cotype q yields martingale cotype q with constant at most β⁺ times the cotype constant (2≤q<∞). Use the pointwise Rademacher estimate on the differences and Fubini, inserting the initial value as a first symmetrized increment. Deterministic amplitudes give the converse bounds without loss. At type 1 use the triangle inequality. At cotype ∞ use the maximum and the essential supremum. [AiB I, 4.3.12–4.3.13, pp. 311–313][AiB] · [Rademacher type and cotype][RCT]

For `type_of_missing_l1_block`, assume a finite real ℓ¹ₘ, m≥2, fails to embed with arbitrarily small distortion. Let aₖ be the supremum of the L² norms of Rademacher sums of k vectors with Σ‖xᵢ‖²≤1. Then aₘ<√m. Indeed, near equality forces the m lengths close to 1/√m by Cauchy–Schwarz. Since the cube is finite, every signed sum must be close to its triangle bound. After normalizing the vectors, norm each of their signed sums by a real functional. Each signed coordinate evaluation is then close to 1, so the vectors span almost isometric ℓ¹ₘ, a contradiction. Independent signs on blocks and within blocks give aᵤᵥ≤aᵤaᵥ by taking the two L² averages. For a nonzero space put γ=1/2+logₘ(aₘ)<1. Padding to powers of m bounds the L² norm for k unit-ball vectors by a constant times kᵞ. Group vectors by decreasing norm in blocks of dyadic ranks. The resulting geometric series gives type s for any 1<s≤2 with 1/s>γ. The zero space satisfies the estimate directly. This proves the type implication needed here from the finite representability theorem. [AiB II, Theorem 7.3.8][AIB2] · [Maurey and Pisier][MP]

For a UMD space, choose m using the finite ℓ¹ growth in §4.2 and monotonicity of β under finite representability at p=2. Apply the same argument to the real dual, which is UMD by §4.1. A dual type estimate at s implies primal cotype at s′ with the same constant. Pair with weighted norming functionals, average matching signs and apply Hölder (`cotype_of_dual_type`). Complex spaces use their underlying real spaces, since signs and norms are unchanged. The two moment estimates above now give martingale type above one and finite martingale cotype. [AiB I, Theorems 4.3.12–4.3.13][AiB]

*Needs:* §1.2 and §§4.1–4.2; OperatorsOnBochnerSpaces §§1.3–1.4; BanachValuedMartingales §§6.1–6.3 and §§7.1–7.2; BochnerSpaces §4.2; Tau Ceti relative conditional expectation and Rademacher type and cotype.

### 6.2 Qiu’s coordinate projection and its iterates

For a fixed family (xᵢ) define its Stein constant by testing finite selections of **distinct indices in any order**, scalar bounded functions aⱼ, and increasing filtrations on probability spaces. Bound the L¹ norm of `Σ (Eⱼaⱼ)xᵢⱼ` by C times the L∞ norm of `Σ aⱼxᵢⱼ`. Finite probability models suffice by simple approximation. For a 1-unconditional coordinate family the deterministic and signed norms agree pointwise, and Stein’s inequality gives `S(xᵢ)≤β⁺`. Two copies of the same nonzero vector with opposite scalar coefficients can cancel before conditioning. For a 1-unconditional outer basis (xᵢ), give the tensor coordinates the norm `‖Σ ‖yᵢ‖xᵢ‖`. The Stein constant of the product family is at least the product of the two family constants. Use independent copies of the inner experiment for successive outer coordinates and the lexicographic filtration that reveals them in order. [AiB I, 4.3.15, pp. 315–317][AiB] · [Qiu, Definition 3.1 and Theorem 3.5][QIU]

On the two-point probability space put `P(f,g)=(Ef,g)` on Lᵖ with values in the two-dimensional space ℓᑫ₂. Its norm c(p,q) is greater than 1 for p≠q, including endpoints, and equals 1 on the diagonal. Taking absolute values bounds a complex test by a nonnegative real one, so the four real entries determine the operator norm over both fields. Duality gives c(p,q)=c(p′,q′). For p>q, c(p,q)≤2^(1/q−1/p). At p=∞ and 1<q<∞, optimization over the two rows gives `c(∞,q)=(1+(2^q′−1)^(1−q))^(1/q)`. At q=1, if each input row has ℓ¹ norm at most 1, each output row has norm at most 3/2 by the triangle inequality. The rows (1,0) and (0,1) attain 3/2, so c(∞,1)=c(1,∞)=3/2 by duality. In the first mixed block order both averaged coordinates before the two unchanged ones, so the conditioning σ-algebras form a filtration. Testing the two rows in opposite order gives the lower bound c(p,q) for its coordinate Stein constant. [AiB I, 4.3.14 and 4.3.16, pp. 313–315, 316–318][AiB] · [Qiu, §§2–3][QIU]

Start with the scalar field and iterate `X ↦ ℓᵖ₂(ℓᑫ₂(X))` for 1<p,q<∞. At every outer exponent 1<r<∞ the kth iterate satisfies
`c(p,q)ᵏ ≤ βᵣ⁺(Xₖ) ≤ βᵣ(Xₖ) ≤ 2^(k|1/p−1/q|) βᵣ(ℓᵖ)`.
The Stein constant multiplies along the k blocks. For the upper bound, changing each two-coordinate ℓᑫ norm to ℓᵖ costs distortion at most 2^|1/p−1/q| per iteration. The resulting norm is that of ℓᵖ on 4ᵏ coordinates, a subspace of ℓᵖ. The scalar Hilbert bound (§3.2), the matching-exponent identity (§4.1) and change of exponent (§1.2) give βᵣ(ℓᵖ)<∞. On the diagonal this gives a uniform bound in k. Off the diagonal both constants grow exponentially, and the ℓᵖ sum of the iterates fails UMD. Qiu proves exponential upper growth also for iteration on general Lᵖ(Lᑫ) blocks over the circle. [Qiu, Theorem 3.10 and Proposition 3.11][QIU]

The ℓᵖ sum of the iterates is reflexive. Its type is at least min(2,p,q), and its cotype is at most max(2,p,q), with the endpoints attained. Write a=min(2,p,q), b=max(2,p,q). For type, enlarge the random moment from a to b, then move it inside every mixed norm by Minkowski. Apply scalar upper Khintchine once and use a-convexity of the mixed norm. For cotype, decrease the random moment from b to a, move it inside with the reverse comparison, and use scalar lower Khintchine and b-concavity. All lattice comparisons have constant one, uniformly in the number of iterations. The sum has the same bounds by one more mixed-norm comparison. [AiB I, 4.3.17, pp. 318–319][AiB] · [Qiu, Theorem 3.10][QIU]

*Needs:* §1.2, §2.1, §3.2, §4.1 and §6.1; BochnerSpaces §§4.1–4.2; BanachValuedMartingales §7.2.

## Scope and ownership

UMDSpaces supplies the Banach-fibre constants, sharp Hilbert subordination, estimates on tangent paths and the mixed-norm obstruction. BanachSpaceTheory owns the scalar Haar basis and unconditional rank-one bases. NoncommutativeIntegration §8.3 uses classical UMD for noncommutative Lᵖ spaces and owns that application. The Hilbert-transform characterization and the Schatten-class Fourier applications belong to harmonic analysis. The operator UMD constants and finite-model reductions in the public Hilbert-transform formalization provide an independent comparison for the identity operator. Its weighted binary reduction at exponent two is an existing special case. [Noncommutative Lᵖ][NC] · [Operator UMD tests][EXT] · [Finite probability reduction][EXTP]

## Exact supplier contracts

### From BanachValuedMartingales

Use §§3.1–3.3 for binary representation and joint finite approximation including multipliers, §§4.1 and 6.1 for forward and backward convergence and the transform domain, §§6.2–6.3 for binary extrapolation, and §§7.1–7.2 for martingale type duality, real-sign contraction and moment comparison. The scalar Hilbert lower bound and the transfer from pair tangency are proved here. [Banach-valued martingales roadmap][BM]

### From BochnerSpaces and OperatorsOnBochnerSpaces

BochnerSpaces §§2.4, 3.2, 4.2 and 8.1 supply localized Fubini, simple-function density, the mixed-norm identity at matching exponents and norming by simple dual tests. OperatorsOnBochnerSpaces §§1.2–1.4 cover relative expectation, pull-out on integrable pieces and adjoining independent information. Tau Ceti’s `IsRelativeCondExp` supplies the expectation in §6.1, with existence and Lᵖ contraction on σ-finite conditioning levels. OperatorsOnBochnerSpaces §§3.2–3.3 identify the interpolated Bochner spaces. [Bochner spaces][BS] · [Operators on Bochner spaces][OBS] · [Relative expectations in Tau Ceti][RELCE]

### From NoncommutativeIntegration

Sections 2.2–2.4 describe compatible Banach couples, Calderón’s lower complex method and the real K-method. In §4.1 use Tau Ceti’s `CompatibleCouple.ComplexMethodSpace` and `ComplexMethodSpace.norm_map_le` for the complex method. For the real estimate with coefficient one, use `CompatibleCouple.secondMean_eq_iInf_mul`. [Compatible couples and interpolation, §§2.2–2.4][NC] · [Complex operator interpolation][CALD] · [Second mean product formula][MEAN]

### From BanachSpaceTheory, Mathlib and the Tau Ceti library

BanachSpaceTheory §§2.2–2.3 cover bidual reflexivity, §§3.1–3.5 cover bases and the scalar Haar system, and B6.Cotype2 gives the second-moment definitions of Rademacher type and cotype. Use Mathlib’s finite sums, Bochner Lᵖ spaces, rank-one operators, conditional expectations, independence and products. Tau Ceti supplies finite representability, the Schauder multiplier, the scalar Bellman inequality, the scalar interval Haar bounds and the predicates `HasType` and `HasCotype`. The moment comparison in §6.1 transfers their exponents to the moments used here. The projections in §2.1 can have infinite-dimensional ranges. [Banach space theory][BST] · [Finite representability][FINREP] · [Scalar Bellman estimates][BELL] · [Scalar Haar bounds][HAAR] · [Rademacher type and cotype][RCT]

For §4.2, `TauCeti.exists_norm_lt_and_forall_apply_eq_iff` supplies Helly’s finite criterion and `TauCeti.not_surjective_inclusionInDoubleDual_iff_exists_seq_dual_triangular` supplies the unit-ball sequences for the separated-hull criterion. [Helly][HELLY] · [James][JAMES]

## References

- T. Hytönen, J. van Neerven, M. Veraar and L. Weis, *Analysis in Banach Spaces I: Martingales and Littlewood–Paley Theory*, Chapter 4, main text pp. 267–353. The authors’ errata correct the embedding estimate on p. 307 and the jump comparison on p. 345. [Chapter][AiB] · [Authors’ errata](https://fa.ewi.tudelft.nl/~neerven/ABS/errata-vol1.pdf)
- D. L. Burkholder, *Boundary value problems and sharp inequalities for martingale transforms*, Ann. Probab. 12 (1984), 647–702. [Article][BURK]
- D. L. Burkholder, *Sharp inequalities for martingales and stochastic integrals*, Astérisque 157–158 (1988), 75–94. [Theorem 3.1][BURKSQ]
- D. J. H. Garling, *Random martingale transform inequalities*, Probability in Banach Spaces 6 (1990), 101–119. [Article][GAR] · [Veraar’s general-filtration formulation][VER]
- B. Maurey and G. Pisier, *Séries de variables aléatoires vectorielles indépendantes et propriétés géométriques des espaces de Banach*, Studia Math. 58 (1976), 45–90. [Article][MP]
- A. Osękowski, *Sharp Martingale and Semimartingale Inequalities*, Birkhäuser, 2012. [Book][OSEK]
- A. Osękowski, *Sharp inequalities for martingales with values in ℓ∞ᴺ*, Electron. J. Probab. 18 (2013), paper 73. [Article][OSEKINF]
- T. R. McConnell, *Decoupling and stochastic integration in UMD Banach spaces*, Probab. Math. Statist. 10 (1989), 283–295. [Article][MCC]
- Y. Qiu, *On the UMD constants for a class of iterated Lᵖ(Lᑫ) spaces*, J. Funct. Anal. 263 (2012), 2409–2429. Numbered citations use arXiv:1112.0739v2. [Published article](https://doi.org/10.1016/j.jfa.2012.07.008) · [Preprint][QIU]

[AiB]: https://link.springer.com/chapter/10.1007/978-3-319-48520-1_4
[MID]: https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/Analysis/Convex/Midpoint.lean#L94
[HELLY]: https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Analysis/Normed/Module/Dual/Helly.lean#L161-L164
[JAMES]: https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Analysis/Normed/Module/Dual/Reflexive/James.lean#L196-L201
[GAR]: https://link.springer.com/chapter/10.1007/978-1-4684-6781-9_6
[AIB2]: https://link.springer.com/chapter/10.1007/978-3-319-69808-3_2
[MCC]: https://www.math.uni.wroc.pl/~pms/files/10.2/Article/10.2.11.pdf
[MP]: https://doi.org/10.4064/sm-58-1-45-90
[OSEK]: https://link.springer.com/book/10.1007/978-3-0348-0370-0
[OSEKINF]: https://www.maths.tcd.ie/EMIS/journals/EJP-ECP/article/download/2667/2667-14456-1-PB.pdf#page=4
[VER]: https://fa.ewi.tudelft.nl/~veraar/research/papers/rumdweb.pdf#page=3
[BURK]: https://doi.org/10.1214/aop/1176993220
[BURKSQ]: https://www.numdam.org/article/AST_1988__157-158__75_0.pdf#page=14
[QIU]: https://arxiv.org/abs/1112.0739v2
[BM]: ../BanachValuedMartingales/README.md
[BST]: ../BanachSpaceTheory/README.md
[OBS]: ../OperatorsOnBochnerSpaces/README.md
[BS]: ../BochnerSpaces/README.md
[NC]: ../NoncommutativeIntegration/README.md
[SUM]: https://github.com/leanprover-community/mathlib4/blob/1b1ccf4b088b32fa3f23f2de1127433254a81e1e/Mathlib/Analysis/Normed/Group/InfiniteSum.lean#L54
[BASIS]: https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/Analysis/Normed/Module/Bases/Unconditional.lean#L178
[FINREP]: https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/Analysis/Normed/Module/FinitelyRepresentable.lean#L67
[DYADCONV]: https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/MeasureTheory/Constructions/UnitInterval/Dyadic.lean#L141
[BELL]: https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/Analysis/SpecialFunctions/Pow/Burkholder.lean#L204
[HAAR]: https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/MeasureTheory/Function/Lp/HaarBasis/Unconditional.lean#L529
[RCT]: https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Analysis/Normed/Module/RademacherSum/TypeCotype.lean#L72
[RELCE]: https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/MeasureTheory/Function/ConditionalExpectation/Relative.lean#L675-L737
[CALD]: https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Analysis/Normed/Interpolation/ComplexMethod/Map.lean#L513
[MEAN]: https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Analysis/Normed/Interpolation/RealMethod/SecondMean.lean#L546
[EXT]: https://github.com/elorist/UMD_Hilberttransform/blob/51cf8660355b446c1a2409d57531f74073532c4d/HilbertUMD/UMD/UMD.lean#L164
[EXTP]: https://github.com/elorist/UMD_Hilberttransform/blob/51cf8660355b446c1a2409d57531f74073532c4d/HilbertUMD/UMD/UMDProbabilityReduction.lean#L169
[EXTLOW]: https://github.com/elorist/UMD_Hilberttransform/blob/51cf8660355b446c1a2409d57531f74073532c4d/HilbertUMD/UMD/DyadicLower.lean#L265
