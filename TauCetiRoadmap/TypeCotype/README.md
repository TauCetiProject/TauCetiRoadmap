# Roadmap: Type and cotype of Banach spaces

**Summary.** How much can the norm of a random sum change when one replaces its coefficients? Finite cotype is exactly what makes Gaussian and Rademacher norms comparable. A quantitative form controls random sums with function coefficients. The proof factors operators on C(K) through a Lorentz space.

Two finite tests detect the geometry of the whole space. A strict improvement over the trivial bound √N at a single length forces nontrivial type or finite cotype, according to the direction of the estimate. At exponent two the two inequalities together characterize Hilbert spaces up to isomorphism. Nontrivial type alone characterizes boundedness of the first-order Rademacher projection. For arrays, boundedness of triangular truncation already forces finite cotype. The Schatten classes distinguish this property from contraction by arbitrary matrices of scalars.

[RandomSums][RS] supplies the coefficient laws, Gaussian comparisons and closed spans. [UMDSpaces][UMD] gives the real projection estimate for UMD spaces and a qualitative real ℓ¹ obstruction. [OperatorsOnBochnerSpaces][OB] supplies Fourier transference and the Bochner interpolation norms. Here the new results concern exact moment constants, both finite obstructions, Hilbert factorization, projection norms and iterated randomization.

Layers 1 and 2 develop the finite tests and compare coefficient laws by factorization through a Lorentz space. Layers 3 and 4 characterize Hilbert spaces and identify the finite-dimensional obstructions to type and cotype. Layers 5 and 6 compute the projection norm and prove Pisier’s theorem on K-convexity. Layer 7 studies double random sums, and Layer 8 interpolates the estimates and applies them to Schatten classes.

## Conventions

Let X and Y be Banach spaces over 𝕂 = ℝ or ℂ. Finite tests also make sense before completion. Write Hₛ(x) for the Lˢ norm of Σ uᵢxᵢ with independent uniform scalar units, fair signs over ℝ and Haar phases over ℂ. Write R for real signs even on a complex space, G for standard Gaussians over the indicated field with E|g|²=1, and Hₛᵛ for the same construction with common law ν. Use `lawNorm` on the product measure as in [RandomSums §2.4][RSM], which identifies it with the Rademacher moment for real signs. All laws here are probability measures. Theorems take this as a separate instance alongside `IsUnitLaw` or `NormalizedLaw`. For the uniform phase law `phaseLaw`, use `phaseLaw_probability` from the [conventions of RandomSums][RSC]. Symmetry means invariance under all scalar units. A nonzero law gives positive probability to a nonzero value.

Use `seqNorm` for the counting ℓᵖ norm, p′ for the conjugate exponent, and 1/∞=0. Constants take values in [0,∞], with zero for the zero space. Statements of positive lower bounds and formulas for positive best constants assume a nonzero space. Use κ(b,a) for the uniform moment bound H_b ≤ κ(b,a) H_a of [RandomSums §2.4][RS], with superscript ℝ for real signs. Take κ(b,a)=1 for b≤a. For Gaussian sums the same multiplier follows by the block limit there. All chapter references below give printed locators in [Analysis in Banach Spaces II][book].

## Layer 1: Finite coefficient norms

### 1.1 Type and cotype at a prescribed moment

For 1≤p≤2, 2≤q≤∞ and 1≤s≤∞ define `tau` and `cot` as the best constants in
`Hₛᵛ(x) ≤ τᵛ(p;s) ‖x‖ₚ` and `‖x‖q ≤ cᵛ(q;s) Hₛᵛ(x)`.
Use the unit law and s=p or s=q unless specified. Take the supremum of the fixed-length constants `typeAt` and `cotypeAt`. The finite-tuple test `tau_le_iff` follows directly since the sequence norm is finite. For `cot_le_iff` assume the law has finite s-moment, or is essentially bounded when s=∞. For an unbounded law the cotype infimum at s=∞ can vanish without being an admissible multiplier. Use [BanachSpaceTheory §B6.Cotype2][BST] for the real second-moment results on reindexing, zero padding, transport, Hilbert spaces and the obstructions obtained by repetition. Extend these to the indicated moments and fields. The transport estimate `type_cotype_transport` costs at most the distortion D of the embedding. At s=2, `real_tests` identifies the real constants with [Tau Ceti’s predicates][TC] and [Gaussian cotype][GC]. [II, 7.1.1–2 and 7.1.17, pp. 54–55, 67][book]

In `matched_constants` decrease p or increase q without increasing the matched constants. Finite positive moment changes cost κ in the direction in which the random norm is moved. The triangle inequality and recovery of each coefficient by pairing with its conjugate give `unit_endpoints`, τ(1)=c(∞;1)=c(∞)=1. Orthogonality gives both Hilbert constants at two. Repetition of one vector rules out type above two and cotype below two, by comparison at moment two. On a complex space each phase constant is at most the real-sign constant by independent rotation of each vector. For the reverse estimates in `realification` use `signs_phases` from [RandomSums §2.1][RS]. The cost is π/2, including at the essential supremum. For `dual_cotype`, pair a primal and a conjugated dual sum, average and apply finite ℓᵖ duality. This gives c(p′,X∗)≤τ(p,X), including p=1. [II, pp. 54–56, 7.1.13, p. 63][book]

*Needs:* RandomSums §§1.1, 2.1 and 2.4; BanachSpaceTheory §B6.Cotype2; Tau Ceti real sign and Gaussian second moments.

**Check.** For a nonzero space a single coefficient of norm one gives τᵛ(p;s)≥‖ξ‖ₛ and cᵛ(q;s)≥1/‖ξ‖ₛ for ξ of law ν and 0<‖ξ‖ₛ<∞. For `real_tests` take the real tuple (1,1). Its sign sum is zero half the time and has absolute value two otherwise. The first absolute moment is one, the mean square is two and `TauCeti.rademacherSecondMoment` is √2.

### 1.2 Bochner and mixed norms

For any measure and 1≤r<∞, `bochner_geometry` gives
`τ(min(p,r),Lʳ(X);s) ≤ τ(p,X;s)` for r≤s<∞ and
`c(max(q,r),Lʳ(X);t) ≤ c(q,X;t)` for 1≤t≤r.
Use simple functions on a common disjoint partition, interchange Lʳ with the random moment by Minkowski in the indicated direction, then interchange Lʳ with the finite sequence norm. Approximate the finite tuple simultaneously. Iterate for mixed spaces, taking the minimum with every rᵢ for type and the maximum for cotype. One s above all rᵢ or one t below all rᵢ works with the original constant. [II, 7.1.4–5, pp. 57–58][book] · [Corrections, pp. 57–58][errata]

At moment r, `scalar_lp_constants` gives precisely the scalar constants on the admissible side for infinite-dimensional scalar Lʳ. The reverse estimate uses a single normalized function. On the other side the constants are infinite. Arbitrarily many disjoint unit vectors force p≤r≤q and repeated vectors force p≤2≤q. If the possible lengths were bounded, choose a disjoint family of positive finite-measure sets of maximum cardinality. Splitting any member or adding another such set in the complement would increase that cardinality. Hence the members are atoms and their indicators span the finite-measure simple functions up to null sets. Density would force finite dimension. [II, 7.1.6, p. 58][book]

*Needs:* §1.1; BochnerSpaces §§3.2 and 4.1–4.2.

**Check.** On a one-point space of mass 0<b<∞, sending x to the constant b^(−1/r)x preserves the fibre isometrically even when r lies outside [p,q]. With infinite mass only the zero class remains.

### 1.3 Distortion and coordinate spaces

`Embeds` uses a common positive lower scale b and upper scale Db. In `ContainsBlocks` fix D before choosing N. For any finite-dimensional space a finite net in the dual unit ball gives `finite_net`, an embedding in some ℓ∞ with distortion at most any prescribed D>1. For ℓ¹ₙ, n≥1, fix the first phase and use every sign pattern on the remaining coordinates over ℝ. This gives an isometry into 2^(n−1) coordinates. Over ℂ the J-th roots of unity give J^(n−1) coordinates and distortion sec(π/J), J≥3, by taking a real part after rotating the first term. [II, 7.1.8–9, pp. 60–61, 7.3.7 and 7.3.12, pp. 96, 98][book]

For N≥1, `block_constants` gives τ(p,ℓ¹_N)=N^(1/p′) and c(q,ℓ∞_N)=N^(1/q) by comparison with ℓᵖ and ℓᑫ and the coordinate vectors. Also c(q,ℓ¹_N)≤κ(2,1) by §1.2 at moment one. Bound τ(p,ℓ∞_N) below by (1+⌊log₃ N⌋)^(1/p′)/2 using `phase_grid` and above by max(2,2e log N)^(1/p′). For the upper bound pass through ℓˢ_N at s=max(2,2 log N). The real-sign moment bound gives type two at cost √(s−1) N^(1/s). Interpolate the synthesis operator with its type-one estimate. Use [OperatorsOnBochnerSpaces §§3.2–3.3][OB] on the counting and probability spaces and the complex operator bound of [NoncommutativeIntegration §2.3][NC] over ℂ. For real scalars use the second mean on the identical fibre couple. Its common normalization cancels. Apply the operator to each representing function and dilate the parameter to balance the two endpoint bounds. [II, 7.1.7–10, pp. 59–62][book]

*Needs:* §§1.1 and 1.2; RandomSums §2.4; OperatorsOnBochnerSpaces §§3.2–3.3; NoncommutativeIntegration §2.3; Mathlib finite-dimensional compactness and Hahn–Banach.

**Check.** The coordinate copies in c₀ and ℓ∞ rule out nontrivial type and finite cotype. In ℓ¹ they rule out nontrivial type, while cotype two survives.

### 1.4 Symmetric summands and a preliminary converse

For independent symmetric X-valued Zᵢ use `independent_type` to bound ‖Σ Zᵢ‖ₚ by τ(p) times the ℓᵖ norm of the individual Lᵖ norms. The reverse bound `independent_cotype` uses c(q) on the random sum at q, including the essential supremum. Insert independent units, apply the deterministic tests pointwise, then integrate. No common distribution is needed. [II, 7.1.16–18, pp. 66–68][book]

For a nonzero symmetric ξ with the indicated moment finite, substitute ξᵢxᵢ and average the moduli. The comparisons `symmetric_law` and `symmetric_cotype` give
`‖ξ‖₁ τ(p) ≤ τᵛ(p;p) ≤ ‖ξ‖ₚ τ(p)` and `‖ξ‖q cᵛ(q;q) ≤ c(q)`.
The two type estimates need only the p-moment. The cotype bound requires the q-moment. For 2≤q<r<∞, `larger_cotype` requires the single moment s=3rq/(r−q) and gives
`c(r) ≤ 2 ((r+q)/(r−q))^(1/r) ‖ξ‖ₛ cᵛ(q;q)`.
Order the lengths decreasingly and apply ν-cotype to xⱼ/j^b with b=(1/q−1/r)/2. Condition on the moduli and use coefficientwise contraction from RandomSums §2.1. Bound the Lᑫ norm of max |ξⱼ|/j^b by the Lˢ norm of the ℓˢ sum. Since bs=3/2, summing the resulting decreasing-length estimate gives the displayed factor. [II, 7.1.19, pp. 68–69][book]

*Needs:* §1.1; RandomSums §§1.1 and 2.1.

**Check.** Rescaling ξ by a positive constant scales its type constant and the reciprocal of its cotype constant by that same factor.

## Layer 2: Domination and comparison at finite cotype

### 2.1 Summing operators with two exponents

For 1≤p,q<∞ write π(q,p;T) for `summing q p T`. The finite-tuple test `summing_le_iff` follows by unfolding the supremum. It identifies π(q,p;T) as the least C with `‖(Txᵢ)‖q ≤ C weakLpNorm(p,x)`. In `summing_comp` bound the effect of pre- and postcomposition by the product of the two operator norms. The diagonal is [`ContinuousLinearMap.summingENorm`][SUM] by `summing_diag`. For a subspace embedded isometrically in C(K), `weakLp_evaluation` expresses the weak norm as the maximum over t∈K of ‖(xᵢ(t))‖ₚ. Interchange the two suprema over the dual unit ball and the coefficient ℓ^(p′) ball, then use point evaluation. [II, 7.2.1–2, p. 74][book]

If Y has cotype q<∞ then `summing_of_cotype` gives π(q,1;T)≤c(q,Y)‖T‖ for T from any X into Y. Every unit combination is bounded by the weak ℓ¹ norm. Apply T before taking the q-moment.

*Needs:* §1.1; Tau Ceti weak ℓᵖ seminorms and absolutely summing operators; Mathlib finite-dimensional duality.

**Check.** A nonzero scalar functional has summing constant equal to its norm for q≥p. Repetition forces infinity for q<p.

### 2.2 Pisier’s factorization on C(K)

Use [Tau Ceti’s Lorentz gauge][LN] `eLorentzNorm` and class `MemLorentz`. Let f be a.e. strongly measurable on any measure space, with values in a space whose extended norm is continuous. For 0<p,s<∞ prove `lorentz_distribution`
`‖f‖_(p,s)^s = p ∫₀^∞ t^(s−1) μ{‖f‖>t}^(s/p) dt`.
First take s=1 and integrate the level sets of the decreasing rearrangement against the weight t^(1/p−1). Use equimeasurability in [`Measure.volume_restrict_setOf_lt_decreasingRearrangement`][DR]. Apply this case at p/s to ‖f‖^s, then use `eLorentzNorm_eNorm_rpow` and substitute u=t^s. The weak endpoint, the diagonal and the inclusion at fixed p are `eLorentzNorm_top_eq_iSup_mul_measure_rpow`, `eLorentzNorm_self` and `eLorentzNorm_le_of_exponent_le`. [II, Appendix F, §F.3][volume]

Write `Dq(f,μ) = ‖f‖_(q,1)/q = ∫₀^∞ μ{‖f‖>t}^(1/q) dt` for 1≤q<∞. Here `tailIntegral` abbreviates the normalized gauge. Prove `lorentz_one_add_le` with constant one. First use the pointwise triangle inequality and apply [`Measure.lintegral_decreasingRearrangement_add_le`][DRA] on every initial interval. Integrate these inequalities against the layers of the decreasing weight t^(1/q−1). At q=1 use the diagonal identity.

On a probability space, for q<r<∞, prove the sharp bound `lorentz_one_le_lp`
`Dq(f,μ) ≤ L(q,r) ‖f‖ᵣ`, where `L(q,r) = (q(r−1)/(r−q))^(1−1/r)/q` is `lorentzEmbeddingConstant`.
Use `Measure.eLpNorm_decreasingRearrangement` and apply Hölder on (0,1) to the rearrangement and the weight t^(1/q−1)/q. The r′-norm of the weight gives L(q,r). In `lorentz_one_le_lp_sharp` take f(t)=t^(−(q−1)/(q(r−1))) on the Lebesgue unit interval. Its r-th power is proportional to the r′-th power of the weight, so equality holds. Since q(r−1)/(r−q)≥1 we have L(q,r)≤(r−1)/(r−q)≤r/(r−q). At r=∞ use the essential supremum in the distribution integral. The constant function one attains the bound with factor one.

Let K be nonempty compact Hausdorff and T a bounded operator from C(K) to X. For a fixed regular Borel probability μ and C≥0 prove `mixed_iff_lorentz`, the equivalence of

- ‖Tf‖≤C Dq(f,μ) for all continuous f,
- ‖Tf‖≤C ‖f‖₁^(1/q) ‖f‖∞^(1/q′) for all continuous f, with L¹ taken against μ.

For π=π(q,1;T)<∞ the optimal C over μ lies between π and q^(1/q)π by `optimal_domination`. It is attained by compactness of the regular probabilities in the weak-star topology, since each mixed test is closed. For `pisier_domination` take near maximizers at length n, normalize the ℓᑫ norm of their images to one and norm the image tuple by dual vectors yᵢ. The functionals h ↦ Σ yᵢ(T(hfᵢ)) take value one at 1 and have norms tending to one. A weak-star cluster point is a probability. For ‖h‖∞=1 apply the length n+1 estimate to ((1−|h|)fᵢ) and h scaled by the bound on Σ|fᵢ|. Passing to the limit gives ‖Th‖ᑫ≤πᑫ(1−(1−μ|h|)ᑫ)≤qπᑫμ|h|. Use a point mass for T=0. [II, 7.2.3–5, pp. 74–79][book]

Hölder on the distribution integral gives the mixed bound from Dq. Conversely integrate the mixed estimate on continuous clipped increments of f, using the phase of f outside the zero set. For step size h the increment above level jh has sup norm at most h and L¹ norm at most h μ{|f|>jh}. Summing and taking h down to zero gives Dq. Summing q-th powers gives π≤C in `summing_of_domination`.

For complete X prove `lorentz_factorization`. Write T=SJ where J takes a continuous function to its class in the Lorentz space `L^(q,1)(μ)` and ‖Sv‖≤C Dq(v,μ). Realize this class by `TauCeti.MemLorentz` inside L¹ on the probability space, using `MemLorentz.mono_exponent` and `memLorentz_self` to pass through Lᑫ. Truncate in Dq by integrability of the tail, then approximate bounded functions uniformly by simple functions. Regularity and continuous cutoffs approximate indicators, with error at most the measure of the transition region to the power 1/q. Thus J has dense range in Dq and S extends uniquely. For q<r<∞, `lorentz_extension` restricts S to Lʳ with norm ≤C L(q,r). For cotype q targets take C=q^(1/q)c(q,X)‖T‖.

*Needs:* §2.1; Tau Ceti decreasing rearrangement and Lorentz classes; Mathlib layer cake, Hölder, Banach–Alaoglu, Riesz representation, regularity and Urysohn’s lemma.

**Check.** At q=1 we have D₁(f,μ)=‖f‖₁ and L(1,r)=1. For q=2 and r=4 take f(t)=t^(−1/6) on (0,1). Then D₂=3/2 and ‖f‖₄=3^(1/4), giving L(2,4)=3^(3/4)/2.

### 2.3 Function coefficients

Let c(q,X)≤C with 2≤q<∞. Let fᵢ be a finite family of a.e. strongly measurable scalar functions on any measure space. Write M(w)=Hq((fᵢ(w)xᵢ)ᵢ). Prove `coefficient_tail`
`‖M‖q ≤ q^(1/q) C Hq(x) ∫₀^∞ maxᵢ μ{|fᵢ|>t}^(1/q) dt`.

For q<r<∞ assume each fᵢ belongs to Lʳ (`MemLp`). Prove `coefficient_lp`
`‖M‖ᵣ ≤ q^(1/q) C L(q,r) Hq(x) maxᵢ ‖fᵢ‖ᵣ`.
No Lorentz integrability is required for this second bound. In both estimates a zero tuple x gives zero on each side, with 0·∞=0. For x≠0 the extended inequality is automatic if the right side is infinite.

Conversely, `cotype_of_disjoint_tests` recovers c(q,X)≤A if the first estimate holds with multiplier A in place of q^(1/q) C for all L^(q,1) inputs and the space admits arbitrarily long disjoint families of equal positive finite mass. [II, 7.2.6–7, pp. 79–81][book]

Apply §2.2 on the finite index set to the map sending a to Σ uᵢaᵢxᵢ in Lᑫ(X). Its norm is Hq(x) by contraction. For `coefficient_tail` apply Minkowski in the level variable before bounding the weighted mean of the tail measures by their maximum. For `coefficient_lp` use `lorentz_one_le_lp` under these probability weights on the index set, then integrate in w over the original measure space. Work on the σ-finite union of positive level sets when the relevant right side is finite and nonzero.

*Needs:* §§1.2 and 2.2; RandomSums §2.1; BochnerSpaces §4.1.

**Check.** For n≥1 disjoint sets of mass 0<b<∞ use fᵢ=b^(−1/q)1ᵢ. By [Tau Ceti’s indicator formulas][LN] these lie in L^(q,1) and have Dq=1. The tails coincide, so the joint integral is one and ‖M‖q=‖x‖q. Testing just these tuples already gives the best cotype constant at length n. A nonatomic space with one set of positive finite measure supplies every length.

### 2.4 Changing the law without changing the cotype

For a nonzero symmetric ξ, `sixfold_moment` gives equivalence of the two cotypes at q and the first upper bound below with only ξ∈L^(6q). For the logarithmic bound in `comparable_law` assume all finite moments. For 2≤q<∞ and cᵛ(q;q)≤C, set M=‖ξ‖_(6q). Prove
`‖ξ‖₁ Hq ≤ Hqᵛ ≤ A Hq`, where
`A = min(24 C M², 6 ‖ξ‖_(4q log(32 C M)))`.
The second term is used on nonzero spaces, where CM≥1. Consequently ν-cotype and unit cotype coincide at q and `‖ξ‖q cᵛ(q;q) ≤ c(q) ≤ A cᵛ(q;q)` with C optimal. [II, 7.2.8–9, pp. 82–84][book]

First obtain c(2q)≤2·3^(1/(2q))MC by §1.4. Apply §2.3 at inner exponent 2q to the random moduli. Outer exponent 6q gives the first term. For the other, truncate at t, use contraction up to t and the 4q bound on the excess. This costs at most `t + 32 CM ‖(|ξ|−t)₊‖_(4q)`. Use the tail bound at exponent h=4q log(32 CM)≥8q with t=e‖ξ‖ₕ.

For g standard Gaussian take `A=12√(q log(80√q C))` in `gaussian_comparison` using ‖g‖ₕ≤√h for h≥2. For every 0<s<∞ conclude
`‖g‖₁ Hₛ / κ(1,s) ≤ Gₛ ≤ κ(s,q)κ(q,s) A Hₛ`.
For the lower bound in `gaussian_comparison_moments` at s<1, first pass from Hₛ to H₁, then from G₁ to Gₛ at cost κ(1,s). At s≥1 fix the unit factors and apply Jensen to the independent Gaussian moduli. In particular ‖g‖q cᵍ(q;q)≤c(q)≤A cᵍ(q;q). [II, 7.2.10–11, p. 85][book]

*Needs:* §§1.4 and 2.3; RandomSums §§2.1 and 2.4.

**Check.** The factor M² in the first term gives the right homogeneity since rescaling ξ divides C by the same factor.

### 2.5 Order estimates and concavity in Banach lattices

In a real Banach lattice define Pᵣ(x)=(Σ |xᵢ|ʳ)^(1/r) for 1≤r<∞ by `LatticePower`, the least upper bound of Σ bᵢxᵢ for ‖b‖_(r′)≤1. For `exists_latticePower` take finite nets in the scalar ball. The finite lattice suprema differ by at most the mesh times Σ |xᵢ|, so use completeness and the closed positive cone. A continuous linear lattice homomorphism from C(K,ℝ) preserves the finite suprema and their limits. This proves `continuousMap_latticePower`. Apply it to the inclusion of the principal ideal generated by z=Σ|xᵢ| with the order-unit norm of [MarcinkiewiczSpaces §3.5][MS]. Its norm is ‖z‖. [II, Appendix F, §§F.1–F.2, pp. 511–513][volume]

For real signs set Zᵣ=(E|Σ rᵢxᵢ|ʳ)^(1/r) in the lattice. Pointwise scalar Khintchine gives the two bounds in `lattice_khintchine`
`P₂ ≤ κℝ(2,r) Zᵣ` and `Zᵣ ≤ κℝ(r,2) P₂`.
For c(q)≤C, 2≤q<r<∞, prove `lattice_concavity`
`‖x‖ᵣ ≤ q^(1/q) C L(q,r) ‖Pᵣ(x)‖`.
Apply §2.2 to the inclusion of the ideal generated by Pᵣ(x), then sum the r-th powers under one probability. Use Pᵣ=0 separately. Replacing xᵢ by μ(Aᵢ)^(1/r)xᵢ gives the simple-function estimate for disjoint cells of finite measure. Discard zero values first. At r=2q use L(q,2q)≤2, giving a factor at most 3C. Deduce `khintchine_maurey`
`‖P₂‖ / κℝ(2,1) ≤ E‖Σ rᵢxᵢ‖ ≤ 5√q C ‖P₂‖`
by taking norms at one for the lower bound and using κℝ(2q,2)≤√(2q−1) for the upper. [II, 7.2.12–15, pp. 86–88][book]

*Needs:* §§1.1 and 2.2; RandomSums §2.4; MarcinkiewiczSpaces §3.5; Mathlib normed lattices and completeness.

**Check.** For disjoint positive vectors, Pᵣ=Σxᵢ at every r. Overlapping simple-function cells must first be refined.

### 2.6 Complex Banach lattices and principal ideals

`LatticeComplexification E Z` uses a real normed lattice E and a complex normed space Z. The Banach space results assume both are complete. Each z in Z has algebraic coordinates x+iy in [Tau Ceti’s complexification][CX]. Its modulus belongs to E and satisfies
`|x+iy| = P₂(x,y)` and `‖x+iy‖ = ‖P₂(x,y)‖`.
In `exists_latticeComplexification` construct this norm on a separate copy of the coordinate space for every E. In a principal ideal containing all the real and imaginary parts, §2.5 identifies the modulus with the pointwise complex modulus. Transport positivity, agreement with the real modulus, scalar homogeneity and the order triangle inequality back to E for `lattice_modulus`. Hence the modulus is 1-Lipschitz. The bounds by the maximum and the sum of the two coordinate norms give completeness.

For the Taylor norm T of the coordinates, prove the sharp comparison `lattice_taylor_bounds`
`T(x+iy) ≤ ‖P₂(x,y)‖ ≤ (π/2) T(x+iy)`.
Every rotated real part has modulus at most P₂. The mean of their moduli over the circle is (2/π)P₂, first pointwise in the principal ideal and then in E by continuity of its inclusion. In `lattice_taylor_sharp` take the real and imaginary parts of the identity in real L¹ of the phase law. The order on this space is the almost-everywhere order of [Tau Ceti’s Lᵖ module][LPO]. The modulus has norm one and every rotated real part has norm 2/π.

On C(K,ℝ) with the supremum norm the Taylor and lattice norms agree. Interchange the suprema over rotations and points to get the isometry `complexification_continuousMap` onto C(K,ℂ). For nonzero u≥0 in E, use [MarcinkiewiczSpaces §3.5][MS] to obtain a continuous linear lattice injection J from C(K,ℝ) onto the principal ideal of u in E, with J1=u. Apply `ContinuousLinearMap.complexify` to J and use the coordinates of Z. In `complex_principal_ideal` the resulting T₀ from C(K,ℂ) into Z satisfies
`|T₀f| = J|f|` and `|T₀f| ≤ r u ↔ ‖f‖∞ ≤ r` for r≥0.
Indeed J preserves P₂. The real and imaginary parts of any z with |z|≤r u lie in the real ideal, so T₀ maps onto the complex ideal. This is an isometry for the order-unit norm. In the ambient norm ‖T₀‖=‖u‖, attained at one.

Extend the three inequalities of §2.5 to Z using real signs in the random sums and the phase cotype constant C. For `complex_lattice_concavity` take u=Pᵣ of the moduli and apply §2.2 directly to T₀, retaining the factor q^(1/q) C L(q,r). Pointwise scalar Khintchine with complex coefficients gives `complex_lattice_khintchine`. Combine the two as in §2.5 for `complex_khintchine_maurey`. The real estimates are [II, 7.2.12–15, pp. 86–88][book]. The extensions supply the complex case of [II, 7.5.20, pp. 145–146][book] with the same constants.

*Needs:* §§1.1, 2.2 and 2.5; RandomSums §§1.1 and 2.4; MarcinkiewiczSpaces §3.5; Tau Ceti ordered Lᵖ modules, complexification and extension of continuous linear maps.

**Check.** For E=ℓ²₂ the coordinates e₁+i e₂ have Taylor norm one and lattice norm √2. On the order-unit ideal generated by (1,1) both norms are one.

## Layer 3: Hilbert factorization and Fourier type

### 3.1 Gaussian extremality for scalar synthesis

Let fᵢ∈L²(μ;𝕂) on an arbitrary measure space and Sx=Σ fᵢxᵢ. In `gaussian_synthesis` use each scalar bound separately. If ‖Sa‖₂≤A‖a‖₂ for all scalar a, then
`‖Sx‖₂ ≤ cᵍ(2;2) A G₂(x)`.
If B‖a‖₂≤‖Sa‖₂ for all a, then
`B G₂(x) ≤ τᵍ(2;2) ‖Sx‖₂`.
For simple functions form the finite matrix with rows weighted by the square roots of the cell masses. Apply Gaussian cotype or type to the row vectors in X, then compare their Gaussian covariance to that of x by testing every functional. Approximate in scalar operator norm, allowing A+δ and max(0,B−δ), and pass to the limit. For orthogonal systems take the largest and smallest column lengths. Separately prove `simple_orthonormal` by applying Gram–Schmidt to simultaneous simple approximants, using continuity at an orthonormal tuple. [II, 7.1.20–21, pp. 69–71][book]

Replace fᵢ by uᵢfᵢ on the product to obtain `randomized_synthesis` for arbitrary columns with the same extremal lengths. Restrict to their common σ-finite support. For `gaussian_two` split the Gaussian moduli at t. Contraction bounds the small part by tH₂. Apply the randomized upper estimate to the excess, whose L² norm is ≤exp(−t²/4) by the Gaussian tail shift. With C≥cᵍ(2;2) and t=2√log(2C), absorb half the Gaussian norm. Thus
`‖g‖₁ H₂ ≤ G₂ ≤ 4√log(2C) H₂` and `cᵍ(2;2) ≤ c(2) ≤ 4C√log(2C)`.
The [existing real estimate][GCR] gives a separate route for signs. [II, 7.1.22–24, pp. 71–73][book]

*Needs:* §§1.1 and 1.4; RandomSums §§2.1–2.2; BochnerSpaces §§3.2 and 4.2; Mathlib finite-dimensional orthogonalization and Gaussian densities.

**Check.** Taking the columns to be normalized disjoint indicators recovers the defining Gaussian tests. Zero columns are allowed.

### 3.2 A quadratic criterion and Maurey’s theorem

For a bounded T from X to Y and C≥0, `Factors` asks for T=SR through a Hilbert space with ‖S‖‖R‖≤C. Prove `factors_iff`. For all finite tuples y and x of possibly different lengths, require
`Σ |f(yⱼ)|² ≤ Σ |f(xᵢ)|²` for every f∈X∗ to imply
`Σ ‖Tyⱼ‖² ≤ C² Σ ‖xᵢ‖²`.
Necessity follows by summing tests along an orthonormal basis of the finite image span under R. [II, 7.3.3–4, pp. 89–94][book]

Prove the algebraic `cone_sandwich` for two indexed families generating a real vector space by differences of positive sums. Lower and upper prescribed values admit a common linear interpolant exactly when every equality of positive sums respects the inequalities of values. Apply algebraic Hahn–Banach to the infimum of upper costs less lower costs for a representation of each difference. Use this on functions on X∗, with lower tests |f(y)|² valued at ‖Ty‖², upper tests |f(x)|² valued at C²‖x‖², and nonnegative slack on the lower side with value zero. Work in the span of the squares and allow positive slack in that span. The interpolant gives a quadratic form between ‖Tx‖² and C²‖x‖². Polarize, divide by the null space and complete. For complex X use invariance under multiplication by i for the Hermitian form.

Now apply Gaussian covariance comparison between the two tests. Use Gaussian type two in the domain, Gaussian cotype two in the range and the norm of T. This proves `maurey` with product bound `τᵍ(2,X) cᵍ(2,Y) ‖T‖`. For the identity the first map has closed image, yielding `kwapien` with distortion ≤τᵍ(2,X)cᵍ(2,X). The converse uses §1.1. [II, 7.3.1–2, p. 89][book]

*Needs:* §§1.1, 1.4 and 3.1; RandomSums §2.2; Mathlib Hahn–Banach, polarization, separation quotient and completion.

**Check.** C=0 requires T=0. Allow the zero Hilbert space and avoid normalizing by ‖T‖ in that case.

### 3.3 One-sided Fourier estimates

For complex X, 1≤p≤2, take counting measure on ℤ and probability Haar measure on the circle. A synthesis bound ℓᵖ→L^(p′) with constant A gives τ(p)≤A. A coefficient bound Lᵖ→ℓ^(p′) with constant B gives c(p′)≤B. Multiply the vectors by independent phases, apply the respective bound to finite polynomials and average. The random sum has the same distribution at every point. Use the elementary endpoints at p=1. The two implications in `fourier_geometry` use [`TauCeti.LatticeBound` and `TauCeti.TorusBound`][FT] with index type `Fin 1`. [II, 7.3.6, pp. 95–96][book]

For 1<p≤2 and q=p′, [`TauCeti.FourierBound.latticeBound` and `TauCeti.FourierBound.torusBound`][FT] transfer a Euclidean bound to the lattice and the torus. In dimension one the factor is `sincLower(q)^(−1/q)`. At conjugate exponents [`TauCeti.latticeBound_strongDual_iff_torusBound`][FT] identifies the lattice bound on X∗ with the torus bound on X at the same constant. Use [OperatorsOnBochnerSpaces §§7.1–7.2][OB] for the converse transference.

At two the upper polynomial bound is the synthesis test. The reverse polynomial bound is the coefficient test restricted to polynomials, which suffice by density. Each is equivalent to Euclidean Fourier type two by transference. Thus either alone implies both type and cotype two, and hence a Hilbert isomorphism with the §3.2 distortion. Conversely conjugate Hilbert-valued Plancherel by that isomorphism. This supplies the characterization cited in Volume I, 2.1.18. [II, 7.3.5, pp. 94–95][book]

*Needs:* §§1.1 and 3.2; OperatorsOnBochnerSpaces §§7.1–7.2; Tau Ceti Fourier bounds; Mathlib Fourier series on the unit torus.

**Check.** The one-frequency test forces A,B≥1. The proof of `fourier_two` uses just one direction of the polynomial estimate at a time.

## Layer 4: Finite-dimensional obstructions

### 4.1 A strict gain at one length

Write t(N) and d(N) for `typeAt` and `cotypeAt` with unit law and both exponents two. Both functions are nondecreasing, bounded by √N and submultiplicative. For `block_product` multiply the independent entries of a rectangular array by fresh row units. Condition first on the entries and apply the length-m bound to the row sums. Then integrate and apply the length-n bound within each row. [II, 7.3.16–18, pp. 100–102][book] · [Correction to the type estimate, p. 102][errata]

For f=t or d set w(b,N)=N^(1/b−1/2)f(N) and D(b,f)=‖(w(b,2ᵏ))‖_ℓᵇ for k≥0. For 1<p≤2≤q<∞ obtain
`sup w(p′,N)/κ(2,p) ≤ τ(p) ≤ 2^(1/p) D(p′,t)` and
`sup w(q,N)/κ(q,2) ≤ c(q) ≤ 3^(1/q) D(q,d)`,
using positive N and the corresponding function on each line. For `length_bounds` use finite ℓᵖ inclusions. For `dyadic_geometry` sort the vectors by decreasing norm. Bound the largest entry in each dyadic block by the preceding block average in ℓᵖ for type and ℓ² for cotype. Use Hölder on the type sum, and contraction on each preceding cotype block.

If f(N)≤N^(1/2−δ) for N≥2, 0<δ≤1/2, `submultiplicative_gain` gives f(n)≤√2 N^δ n^(1/2−δ) for positive n. Write n between consecutive powers of N and round up its leading factor. The dyadic series converges for b>1/δ and D(b,f)≤2N^δ for b≥2/δ. The criterion `finite_test` makes `NontrivialType` equivalent to t(N)<√N for some positive N, and `FiniteCotype` to the corresponding strict inequality for d. The zero space satisfies both tests directly. [II, 7.3.19–20, pp. 102–103][book]

*Needs:* §1.1; RandomSums §§1.1 and 2.4; Mathlib Hölder and geometric series.

**Check.** On ℓ¹_N, t(N)=√N. On ℓ∞_N, d(N)=√N. Both equalities are attained on the unit vectors.

### 4.2 Almost isometric copies and Maurey–Pisier

Fix N≥1, 0<ε≤1 and h=ε/(20N). Prove the two parts of `near_extremizers` for δ>0.

- If δ≤h^(N+1) and t(N)>√((1−δ)N), then ℓ¹_N embeds with distortion ≤1+ε.
- If δ≤h^(2(N+1)) and d(N)>√(N/(1+δ)), then ℓ∞_N embeds with distortion ≤1+ε.

Normalize Σ‖xᵢ‖²=N. In the first case Cauchy–Schwarz forces lengths within O(√(Nδ)) of one. A small arc box about any prescribed phase tuple has mass (θ/π)^N. With θ=πδ^(1/(N+1)) the mean deficit forces every unit combination to have norm ≥N(1−(1+π)δ^(1/(N+1))). For signs use the mass 2^(−N) of a point. Subtract the excess coefficients to test the ℓ¹ sphere. In the second case the second moment is ≤1+δ. The mean dominates the largest coordinate length and so is at least one. Localizing the absolute deviation from the mean, whose expectation is at most √δ, gives an upper bound 1+5Nδ^(1/(2N+2)) on the entire scalar polydisc. Reflect one maximal coordinate to get the lower bound 1−6Nδ^(1/(2N+2)). [II, 7.3.21–22, pp. 103–108][book] · [Errata, pp. 107–108][errata]

For `missing_blocks`, absence at distortion 1+ε gives τ(p)≤5 for 1≤p≤1+(ε/(50N))^(N+1), respectively c(q)≤5 for q≥(50N/ε)^(2(N+1)). For N≥2 use §4.1 with gains (ε/(39N))^(N+1) and (ε/(40N))^(2(N+1)) respectively, bounding log(1−δ) by −δ and log(1+δ) below by δ/2. For N=1 absence forces X=0. Conversely an embedding of distortion D requires N^(1/p′)≤Dτ(p) or N^(1/q)≤Dc(q), respectively. Thus `maurey_pisier` holds for **each** D>1. Nontrivial type is equivalent to failure of uniform ℓ¹ containment at D, and finite cotype to failure for ℓ∞. [II, 7.3.7–9, pp. 96–97 and p. 108][book]

If X lacks finite cotype, `universal_blocks` embeds each finite-dimensional Y into X with any distortion D>1. Hence `universal_representation` gives [finite representability][FR] of every Y in X. Compose §1.3 with the uniform ℓ∞ embeddings, splitting the allowed distortion. Hence a local isomorphism-stable property that fails somewhere implies finite cotype. Here locality tests all finite subspaces with **one** parameter and transport may change that parameter as a function only of its old value and the distortion. For each fixed 0<s<∞, `cotype_iff_gaussian_bound` characterizes finite cotype by the uniform estimate Gₛ≤C Hₛ. Test on ℓ∞ blocks where Hₛ=1 and the Gaussian maximum is unbounded, and use §2.4 for sufficiency. Uniform ℓ∞ containment forces uniform ℓ¹ containment by the grid, so nontrivial type implies finite cotype. [II, 7.3.10–15, pp. 97–100][book]

*Needs:* §§1.3, 2.4 and 4.1; RandomSums §2.1; Tau Ceti finite representability.

**Check.** For this check only, compare the qualitative real implication with `type_of_missing_l1_block` in [UMDSpaces §6.1][UMD]. That result needs no UMD assumption. The quantitative test here allows complex-linear embeddings and detects cotype as well.

### 4.3 A quantitative cotype exponent from type

In `konig_tzafriri`, for 1<p≤2 and τ(p)≤T, prove c(q)≤J at q=2+(LT)^(p′), with (J,L)=(2,2) over ℝ and (3,6) over ℂ. For `blockMinimum` take the least γ(n) bounding the smallest Hₚ norm among n blocks by γ(n) times the norm of their concatenation. Padding permits unequal lengths. For X≠0 the sequence starts at one and decreases weakly by `block_minimum_decreases`. Grouping gives γ(mn)≤γ(m)γ(n) in `block_minimum_mul`. [II, 7.1.14–15, pp. 64–66][book]

Normalize almost extremizing blocks individually. Their disjoint placements embed ℓ∞_M in the finite coefficient span with distortion arbitrarily close to 1/γ(M). That span has type p with constant ≤T by §1.2. With M=J^(m−1) the grid gives γ(M)≤(L/J)T m^(−1/p′). Take the least m making this ≤1/J. The n-th largest length is at most γ(n)H₂. Sum its q-th power over successive intervals [Mᵏ,M^(k+1)), using q≥m+1.

*Needs:* §§1.2–1.3; RandomSums §2.1.

**Check.** At p=2 and T=1 the formula gives q=2+2²=6 with c(6)≤2 over ℝ, and q=2+6²=38 with c(38)≤3 over ℂ. A Hilbert space satisfies both the type hypothesis and the corresponding cotype estimate with constant one.

## Layer 5: The first-order projection

### 5.1 The exact norm and its norming subspaces

For 1<p<∞ put p′=`partner p`. For a symmetric normalized law ν with ‖ξ‖₂=1 and all finite moments, define
`D(x) = sup |Σ yᵢ(xᵢ)|` over y in the dual with H_(p′)ᵛ(y)≤1. This is `dualTest` for the whole dual. Conjugate the random coordinates in the dual sum. They have the same law by radial symmetry. Let Kᵛ(p,n) be the best bound in Hₚᵛ(x)≤Kᵛ(p,n)D(x). These constants increase with n by padding and contraction. Their supremum is `kConst`, and `KConvex` asks for finiteness at some p. Omit ν for units. [II, 7.4.1–6, pp. 109–113, and pp. 121–122][book]

In `projection_norm` prove that on any probability space carrying n independent copies aᵢ,
`PₙF=Σ aᵢ E(conj(aᵢ) F)` is a projection onto the coefficient span with norm exactly Kᵛ(p,n). In `norming_projection` prove equality with Kᵛ(p′,X∗,n) and with Kᵛ(p′,Y,n) for any norming subspace Y of X∗. The same K controls the test restricted to Y. Use the integral pairing against simple Y-valued functions to norm Lᵖ(X) and vice versa, moving the projection across the pairing. For the reverse inequality test Pₙ on arbitrary F against coefficient tuples and use biorthogonality. Completion preserves the finite estimates. No identification of the whole Bochner dual is needed.

For real signs use the first Walsh projection and exponent independence of [UMDSpaces §6.1][UMD]. In `projectionAt_real_iff` specialize `projection_norm` to the uniform sign cube. Each function there is represented in Lᵖ and the projection agrees pointwise with `rademacherProj`. Thus K(p,n) is exactly the least C in the cube estimate, and `KConvex` for the real unit law is precisely the uniform boundedness in that section. The dual test here extends this constant to other laws and fields.

For units `k_change_moment` costs at most max(κ(p,r),κ(p′,r′)) from r to p, since one factor is one. On complex spaces conversion to or from the real projection costs (π/2)² by comparison on both sides of D and real-part duality. When scalar Lᵖ(S) is nonzero, `k_bochner` preserves the p-constant on Lᵖ(S;X). Use simple functions for the upper estimate and one normalized scalar function for the reverse. [II, 7.4.7–8, p. 113][book]

For `projectionAt_complexification` require an isometric real copy of E in Z and contractive real and imaginary coordinate maps. At each length n, restriction to the real copy gives K(p,E,n)≤Kℝ(p,Z,n). Applying the real projection to each coordinate gives the reverse estimate with factor two. For the Gaussian p-norm of [OperatorsOnBochnerSpaces §2.5][OB], apply the same projection to the Gaussian linear combination and integrate. Fubini gives equality at every n. Passing to phases by `k_realification` costs at most π²/4 in either case, giving the respective bounds π²/2 and π²/4 times K(p,E,n). Take suprema over n for the uniform bounds. [II, 7.4.9, pp. 113–114][book]

*Needs:* §1.1; RandomSums §§2.1, 2.4 and 4.2; BochnerSpaces §§4.2 and 8.1; OperatorsOnBochnerSpaces §2.5; UMDSpaces §6.1.

**Check.** At p=2 the Hilbert constant is one. The real-sign projection on a UMD space has norm ≤β⁺ by [UMDSpaces §6.1][UMD].

### 5.2 Complementation, dual type and the dual of the coefficient space

For K-convex X and 2≤q<∞, prove `dual_type`, the bound τ(q′,X∗)≤K(q,X)c(q,X), by applying the restricted dual test for X∗ with the canonical image of X and then Hölder. For `k_lower_l1` use two copies of the n-cube with uniform probability on each. Apply the real projection in the outer variable to the kernel equal to 2ⁿ on the diagonal and zero elsewhere. For the counting ℓ¹ norm in the inner variable use the diagonal indicator itself. Its Lᵖ(ℓ¹) norm starts at one, and its image has norm E|Σ rᵢ|≥√n/κℝ(2,1) for every p. Consequently K-convexity excludes uniform ℓ¹ blocks by restriction, including over ℂ by realification. Deduce both nontrivial type and finite cotype in `type_of_k`. [II, 7.4.10–12, pp. 114–115][book]

For 1<p<∞ assume K(p,X)<∞. In `projection_limit` the net of finite projections for any infinite independent unit family converges strongly to a projection of norm K(p,X) onto `firstChaos` from [RandomSums §4.1][RS]. For a simple tensor of a scalar L² function and a vector, Bessel gives square-summable coefficients on every finite set. For bounded scalar inputs this yields convergence in Lᵖ by moment comparison. Extend by density and the uniform bound. Every finite projection is the truncation of the limit on its range, so the norm is exact. This proof works for arbitrary index sets. [II, 7.4.13, p. 116][book]

For n coordinates, `finite_chaos_dual` identifies the conjugate-coordinate span in L^(p′)(X∗) with the dual of the original span by integration. Hölder gives norm at most one. For a dual tuple y, the norm of the induced functional is precisely the test of §5.1 restricted to the canonical copy of X in X∗∗. This norming subspace gives the inverse bound K(p,n). Testing against all of X∗∗ only increases the denominator, so projection duality gives the matching lower bound. This uses no uniform K-convexity assumption.

For K-convex X, `chaos_dual` identifies the dual of the closed span for arbitrary index sets with the conjugate-coordinate span in L^(p′)(X∗) via integration, with forward norm ≤1 and inverse norm ≤K(p,X). For a functional on the span, evaluate it on each coordinate times x to obtain its dual tuple. The finite restricted tests bound all its partial sums by K times the functional norm. The dual has finite cotype by §1.1 and the preceding type result, so contains no c₀. Apply the bounded-series criterion on countable subsets. If the full net failed the Cauchy criterion, successive disjoint finite tails would already witness failure on a countable subset. [II, 7.4.14, pp. 117–118][book]

*Needs:* §§1.1, 4.2 and 5.1; RandomSums §§2.4, 3.3, 4.1 and 4.2; BochnerSpaces §3.2.

**Check.** With one real sign and X=ℓ¹ the pairing is ordinary evaluation under x ↦ rx. The inverse norm is one even though the uniform projection constant is infinite.

### 5.3 Normalized laws and Gaussian projections

For ξ as in §5.1 the bound `‖ξ‖₁² K(p,X) ≤ Kᵛ(p,X)` follows from Jensen on both sides of the dual test. This is `k_law_lower` and needs no upper comparison. For the upper bound `k_law` multiplies K(p,X) by the two comparison constants from H to Hᵛ at (p,X) and (p′,X∗). For bounded ξ the product is at most ‖ξ‖∞². In general K-convexity gives finite cotype on both sides of the pairing. Apply §2.4 at their respective cotype exponents, shifting **unit** moments as needed. For a smaller requested exponent use monotonicity on the ν side. For a larger one first increase the cotype exponent to that exponent. This proves `k_iff_law`, equivalence of K-convexity for all these laws, including the Gaussian. [II, 7.4.18–20, pp. 121–123][book]

At two, `gaussian_projection` gives `Kᵍ(2,X) ≤ τᵍ(2,X)`. For a simple input supported on disjoint cells, Bessel bounds the scalar covariance of its Gaussian coefficients by that of the values weighted by square roots of cell masses. Apply Gaussian type and pass by density. For real signs apply §3.1 to the full orthonormal Walsh system of [UMDSpaces §6.1][UMD], discard Gaussian terms of degrees other than one by contraction and compare the remaining Gaussian sum with signs. This gives `real_projection`, the bound `‖g‖₁ Kℝ(2,X) ≤ τᵍ(2,X)` for the real standard Gaussian. [II, 7.4.21–22, pp. 123–124][book]

*Needs:* §§1.4, 2.4, 3.1 and 5.1–5.2; RandomSums §2.2; UMDSpaces §6.1.

**Check.** Normalization ensures Pₙ²=Pₙ. Without it the second application multiplies by E|ξ|².

## Layer 6: Pisier’s theorem

### 6.1 Commuting projections and the Walsh resolvent

Assume 1<p≤2 and τℝ(p,X)≤T with T≥1. For a convex combination S of commuting contractive projections prove the gap estimate `projection_gap`
`‖x+Sx‖ ≥ ‖x‖ / (4(2T)^(p′))`.
For ‖x‖=1 put a=‖x+Sx‖. Draw N independent projections with mean S and multiply a signed sum of their values at x by the product of those with positive signs. With k positive signs the expected result is kSᵏx−(N−k)S^(k+1)x. Its norm is ≥N−N²a by telescoping. Averaging the signs bounds it above by TN^(1/p). When a<1/2 choose N with 1/4<Na≤1/2 after excluding a=0. [II, 7.4.25, pp. 124–126][book]

On a complex-valued or complex Banach-valued cube polynomial let A multiply degree k by k. For t≥0, `walsh_semigroup` expresses exp(−tA) as an average over subsets of coordinates to erase, each chosen independently with probability 1−exp(−t). These conditional averages are commuting contractive projections. Type passes to the cube Lᵖ by §1.2. For `walsh_resolvent` put L=4π(2T)^(p′), θ=arctan(2L). Integrate the derivative of exp(ist)exp(−tA) up to π/|s| to bound the multiplier (is−A)⁻¹ by L/|s| for real s≠0. A Neumann expansion from i Im z bounds (z−A)⁻¹ on the rays of angles ±θ by 2L/(sin θ |z|). Extend to |arg z|≥θ, z≠0, by the maximum principle on scalar pairings of z(z−A)⁻¹. The endpoint limits at zero and infinity are the constant projection and identity. [II, 7.4.26–27, pp. 127–128][book]

*Needs:* §§1.1–1.2; UMDSpaces §6.1; Mathlib finite products, geometric series and the complex maximum principle.

**Check.** The constant polynomial has eigenvalue zero for A and multiplier one for every t, including t=0.

### 6.2 Extracting the first degree

In `walsh_analytic` prove that for |arg z|<π/2−θ the operator exp(−zA) has norm at most C=(e+1/π)(4L²+1). Apply the scalar Cauchy derivative formula on each degree to exp(−zλ), using the squared resolvent and dividing by −z. Integrate along the two rays from radius 1/|z| outward and the joining arc through the negative axis, closing at infinity in the right sector. The arc contributes at most e and the two radial integrals together at most 1/π after taking out (2L/sin θ)². Handle z=0 directly.

Let w act on degree k by wᵏ. For |w|=exp(−πL) in the right half-plane put z=−log w. Then |Im z|≤π/2 and Re z=πL, so the bound applies by continuity. The other semicircle follows by flipping every sign. Cauchy’s estimate at zero extracts degree one. This yields `k_of_type`
`Kℝ(p,X) ≤ C exp(πL) ≤ 10L exp(2πL)`.
For real X use the Gaussian complexification of [OperatorsOnBochnerSpaces §2.5][OB]. Realize it isometrically as a real subspace of Lᵖ of X by dividing the Gaussian combination by the scalar Gaussian norm. Thus §1.2 preserves real type p with the same constant. In polar coordinates the common radial moment cancels, giving the norm ‖x cos t−y sin t‖ₚ/‖cos t‖ₚ. Together with §5.2 and scalar comparison this proves `pisier`, the equivalence of K-convexity and nontrivial type. By projection duality X and X∗ have nontrivial type simultaneously. [II, 7.4.23–24 and 7.4.28, pp. 124, 128–129][book] · [Corrections, p. 129][errata]

*Needs:* §§1.1–1.2, 5.1–5.2 and 6.1; OperatorsOnBochnerSpaces §2.5; Mathlib Cauchy integral formula.

**Check.** The disk radius is less than one. Its reciprocal appears when taking the derivative.

## Layer 7: Double random sums

### 7.1 Independent entries and products of independent families

For finite arrays let Dₚ be `doubleNorm`, using independent row and column units, and Fₚ the norm with independent entries. For 1≤p<∞ let αₚ bound Dₚ(ax) by αₚ‖a‖∞Dₚ(x) for entrywise products. Let Δₚ bound the lower triangular mask including the diagonal. These are `maskConst` for `Mask.full` and `Mask.lower`. Zero padding handles rectangles and transposition gives the upper triangle. Write α, Δ for p=2. Squaring the estimate squares the sup norm as well. [II, 7.5.1–2 and 7.5.7, pp. 130–131, 136][book] · [Erratum, p. 130][errata]

Following [II, Proposition 7.5.4(2), p. 132][book], let `plus` be the least αₚ⁺ with Fₚ≤αₚ⁺Dₚ and `minus` the least αₚ⁻ with Dₚ≤αₚ⁻Fₚ. Then
`max(αₚ⁺,αₚ⁻) ≤ αₚ ≤ αₚ⁺αₚ⁻` and Δₚ≤αₚ.
Average independent entry rotations, also applying contraction to the inverse rotations for the reverse inequality. For the upper bound pass through Fₚ. This identifies the coordinate bijection between the finite single and iterated spans, with norm ≤αₚ⁻ and inverse norm ≤αₚ⁺. Two applications of moment comparison and mixed Minkowski in `mask_change_moment` show that changing p to r costs at most (κ(r,p)κ(p,r))² for either mask. [II, 7.5.3–5, pp. 131–135][book]

For each fixed d≥2 compare independent entries with products of d independent families in `higher_products`. Merge two indices at a time, keeping the other randomizations fixed. This raises each comparison factor to d−1 and gives the product of those powers for contraction. In `higher_products_iff` require a single constant over all widths at the given d. Support an array on one slice by fixing the last d−2 indices. This multiplies the double sum by a scalar of modulus one and leaves the independent-entry norm unchanged. Each higher-order bound therefore recovers its two-family counterpart at the same cost. By `mask_bounds`, full contraction and two-sided comparison at any one fixed d≥2 are each equivalent to α<∞.

*Needs:* RandomSums §§1.1, 2.1, 2.4 and 4.1; BochnerSpaces §4.1.

**Check.** At p=2 both constants equal one on Hilbert spaces by orthogonality. The four corners of a rectangle of real product signs multiply to one almost surely.

### 7.2 Stability, Stein’s inequality and a triangular obstruction

At matching moment p, `mask_bochner` transfers αₚ and Δₚ unchanged to Lᵖ(S;X) when scalar Lᵖ(S) is nonzero. The upper bounds always hold by finite simple approximation. On a K-convex space `mask_dual` bounds each mask constant on X∗ at p′ by K(p,X)² times its value on X for 1<p<∞. Apply the restricted norming test successively in both variables and transpose the pairing. Conjugate the mask when required by the pairing convention. Apply the estimate again and restrict from X∗∗ for the converse. [II, 7.5.3, 7.5.8 and 7.5.15, pp. 131, 136, 140][book]

For UMD spaces `triangular_umd` gives Δₚ≤β⁺ at 1<p<∞. Condition row i on the first i column coordinates, and use the randomized Stein inequality with the real upper randomization constant. In the complex case independently rotate each row first and average out the extra signs. [II, 7.5.9, p. 137][book]

For `triangle_lower` start with the discrete Hilbert transform `discrete_hilbert` on ℓ²(ℤ). This operator with kernel 1/k off zero has norm ≤π by the Fourier coefficients of the periodic sawtooth. Each coordinate sum converges absolutely by Cauchy–Schwarz. For `triangle_witness` compress to N coordinates and apply the lower triangle to the resulting matrix. Pair with the normalized constant vector to get Σ_(k<N, k≥1) (1−k/N)/k ≥ log N−1. Hence both triangular projections on operator matrices have norm at least (log N−1)/π. Row and column rotations of matrix units are isometries, so this lower bound holds for Δₚ of the operator space. By finite trace duality the upper triangle is adjoint to the lower, giving the same obstruction in trace norm. By §4.2 any space without finite cotype would contain all the operator blocks at bounded distortion. Thus `cotype_of_triangle` gives finite cotype from Δ<∞ and hence also from α<∞. [II, 7.5.10–14, pp. 137–140][book]

*Needs:* §§4.2, 5.1–5.2 and 7.1; BochnerSpaces §4.2; UMDSpaces §§1.2 and 6.1; SchattenClassesAndSchurMultipliers §§1.2 and 4.1; NoncommutativeIntegration §§6.3 and 7.5; Mathlib Fourier series and Parseval.

**Check.** The compact and trace-class operators on ℓ² both fail Δ. Trace class still has cotype two by the p=1 row and column estimate in [NoncommutativeIntegration §§6.3 and 7.5][NC].

### 7.3 Gaussian products and the lattice criterion

In `diagonal_iff` the estimate `‖Σ gᵢg′ᵢxᵢ‖₂ ≤ C G₂(x)` for two independent Gaussian families is equivalent to finite cotype. For sufficiency compare each family with units in turn, using Fubini, and observe that products on the diagonal are independent units. For necessity transfer to uniform ℓ∞_N copies. There the numerator is at least log N/(2e) while the denominator is at most √(2 log(2N)). For the former integrate the maximum tail using P(|gg′|>t)≥exp(−2t−1), from a sector in the real Gaussian plane or the two radial tails in the complex case. For the latter set s=2 log N. Shifting the density of |g|² gives P(|g|²>s+t)≤exp(−s/2) P(|g|²>t) for t≥0 in either field. Sum over the N coordinates and integrate in t. The expected excess of the squared maximum above s is at most N exp(−s/2) E|g|²=1. Hence the expected squared maximum is at most 2 log N+1≤2 log(2N). [II, 7.5.18, pp. 142–144][book]

In `gaussian_products` prove that two-sided comparison between independent Gaussian entries and Gaussian row-column products at two is equivalent to α<∞. If the Gaussian product norm is bounded by a constant times the independent-entry Gaussian norm, restriction to diagonal arrays gives `diagonal_iff` and hence finite cotype. Starting with α<∞, use Δ≤α and §7.2 to get finite cotype. In either direction change the laws one family at a time by §2.4 and apply §7.1. [II, 7.5.19, p. 144][book]

For a real Banach lattice with c(q)≤C, 2≤q<∞, prove the bound `lattice_contraction`
`αₚ ≤ 6 (κℝ(2,1) κℝ(p,2q))² q C` for 1≤p<∞.
Move the double real-sign moment to 2q, use §2.5 on the finite product cube and use scalar Khintchine twice inside the lattice. Remove the mask from the square function, use the lower scalar bound twice and take the norm outside the expectation. For `complex_lattice_contraction` use §2.6 with complex masks throughout the real-sign calculation. Generate the ideal by the lattice power sum at 2q. Its inclusion has norm equal to the norm of that power sum, so the concavity factor is at most 3C. The two upper moment changes inside the lattice cost κℝ(2q,2)²≤2q−1 together. This gives the factor 6q. Rotate the rows and columns independently by uniform phases and integrate the p-th powers to recover the phase estimate. Conversely the full bound controls the triangular mask, so §7.2 gives finite cotype. [II, 7.5.20, pp. 145–146][book]

*Needs:* §§2.4–2.6, 4.2 and 7.1–7.2; RandomSums §2.4; Mathlib Gaussian integration.

**Check.** UMD lattices have α. A diagonal with a single entry gives Gaussian product norm exactly ‖x‖.

## Layer 8: Interpolation and operator ideals

### 8.1 Interpolation of type, coefficient spaces and multipliers

Use a compatible Banach couple, 0<θ<1 and finite exponents p₀,p₁≥1 with 1/p=(1−θ)/p₀+θ/p₁. Write [A] for the geometric mean A₀^(1−θ)A₁^θ defined by `blend`. Use either the complex method over ℂ or the Lions–Peetre second mean at (θ,p₀,p₁) over either field. The estimates in `InterpolationBounds` follow from `complex_interpolation` for the first method and `real_interpolation` with the exact second mean for the second. Identify its finite domain by a linear isometry onto that domain in the sum space. [II, 7.1.3, pp. 55–56][book] · [Errata, p. 56][errata]

- If pᵢ≤2, interpolation of finite synthesis gives τ(p)≤[τ]. Use [NoncommutativeIntegration §2.5][NC] for the finite sequence norm in the complex method and [OperatorsOnBochnerSpaces §3.3][OB] on counting measure in the real method. No projection hypothesis is needed.
- If pᵢ>1, interpolation of the finite projection gives K(p)≤[K]. With K-convex endpoints and pᵢ≥2, interpolate the inverse coefficient map to obtain c(p)≤[K] · [c].
- If 1<pᵢ<∞, interpolation commutes with forming the closed span of random sums, in the following sense. For d independent families let Rᵈ(p,X) be the Lᵖ closure of the finite sums of products of one coordinate from each family times a vector of X. The identity on coefficients maps the interpolation space of the two Rᵈ(pᵢ,Xᵢ) contractively into Rᵈ(p,W), where W is the interpolated fibre. With K-convex endpoints this map is onto with inverse norm ≤[K]^d. Taking d=1 gives the single sums and d=2 the double sums. Interpolating the two kinds of masks then gives αₚ≤[K]²[α] and Δₚ≤[K]²[Δ]. [II, 7.4.15–17 and 7.5.16–17, pp. 118–121, 141–142][book]

For `firstChaos_prod`, restrict the Fubini isometry to the two closed spans. Products of generators are dense on both sides, even for arbitrary scalar Lᵖ families on σ-finite spaces. Thus on a product probability space R²(p,X) is isometric to R¹(p,R¹(p,X)). Iterate for any finite d. Independence of the original coordinates transports finite sums to this model by equality in law. The products themselves need not be independent.

For `exists_spanCouple`, form `SpanCouple` by embedding each endpoint pointwise into L¹ of the fibre sum. Injectivity follows from the fibre embeddings for any family of scalar functions. In `complex_span_interpolation` and `real_span_interpolation` the products of independent unit coordinates are orthonormal. Integrating against each conjugate product therefore recovers its coefficient in the fibre sum, so equality in L¹ identifies all coefficients. Use the fibre sum as the Hausdorff ambient space throughout. For reversed endpoint exponents swap the couple and replace θ by 1−θ.

Interpolate the endpoint inclusions into the Bochner spaces. The canonical isometries of [OperatorsOnBochnerSpaces §§3.2–3.3][OB] then give a contraction into Lᵖ(W). This step uses the bound on the full Lᵖ norm of the interpolated fibre values by the interpolation norm of the Bochner couple. For the real method take W to be the finite domain of the second mean with its own norm and J its inclusion into the fibre sum.

To see that the image lies in Rᵈ, first approximate in the intersection of the endpoint spans by finite rectangles of coefficients. Conditional expectation onto the selected coordinates in each family gives these truncations. They are contractive and converge on each endpoint by density. Use density of the intersection in the interpolation norm. For the reverse bound project onto a finite rectangle in the product model by applying the finite first-order projection in each variable. Fubini bounds the endpoint norms by K(pᵢ,Xᵢ)^d. Interpolate these projections and pass from finite arrays to the closure by the uniform estimate.

*Needs:* §§1.1, 5.1–5.2 and 7.1; RandomSums §4.1; BochnerSpaces §4.2; OperatorsOnBochnerSpaces §§3.2–3.3; NoncommutativeIntegration §§2.2–2.3 and 2.5.

**Check.** For the identical scalar couple with θ=1/2 and p₀=p₁=2, [the second mean][SM] of 1 is 1/√π. Cauchy–Schwarz with weight t+t⁻¹ gives the lower bound since ∫₀^∞ (t+t⁻¹)⁻¹ dt/t=π/2. The representation u(t)=2t/(π(1+t²)) integrates to one against dt/t and both weighted norms equal 1/√π. A single unit coordinate has the same norm on both sides of the span identity.

### 8.2 Schatten classes

Use [`TauCeti.SchattenClass`][SC] between Hilbert spaces H and G. At an even exponent 2n≥2, `schatten_even` gives τ(2)≤κ(2n,2), even with the scalar moment multiplier. On finite ranks expand the trace of the n-th power of the squared modulus. Each surviving word has scalar expectation one, and Hölder bounds its trace by the product of the Schatten norms. Sum these terms by the corresponding scalar expansion. Pass by density. The type min(r,2) and cotype max(r,2) estimates in `schatten_geometry` for 1<r<∞ follow from the finite matrix results of [NoncommutativeIntegration §7.5][NC], transferring signs to phases. Alternatively interpolate the type bounds with S¹ and use duality. Real matrices embed in the complex classes with the same singular values and rectangular corners embed in square blocks. [II, 7.1.11–12, pp. 62–63][book]

When both Hilbert spaces are infinite-dimensional, `schatten_masks` gives Δ exactly for 1<r<∞ by the UMD estimate and §7.2. Here S∞ denotes compact operators. Full α holds exactly at r=2. On N=2ᵏ matrix units, compare the all-ones matrix of norm N with a Walsh matrix of norm N^(1/2+1/r). Each is a unit mask of the other, and the two product randomizations preserve the singular values. Their ratio in one direction diverges for every r≠2. [II, 7.5.6, pp. 135–136 and 7.5.10–14, pp. 137–140][book]

*Needs:* §§1.1, 7.1–7.2 and 8.1; NoncommutativeIntegration §§1.4–1.5, 7.5 and 8.3; SchattenClassesAndSchurMultipliers §§1.1–1.3; Tau Ceti Schatten gauges and finite-rank density.

**Check.** The Hilbert–Schmidt class has α=Δ=1 for nonzero H and G. A finite-dimensional rectangular corner alone cannot witness divergence.

## Scope and ownership

The finite tests, constant comparisons, operator factorizations, block obstructions and projection results are the subject of this roadmap. They apply independently of any fixed probability model. UMDSpaces supplies the qualitative real implication from a missing ℓ¹ block to nontrivial type. Its proof is independent of the converse direction of Pisier’s theorem. The Schatten targets transfer finite-matrix estimates to the native operator ideal and add the even-moment constant and mask obstructions.

Appendix F and II, 7.2.12–15 work over the reals. Section 2.6 extends the power sums and order estimates to complex lattices for the contraction theorem in §7.3. Stable type, metric type and cotype, and the alternative proof via Walsh matrices lie outside the scope here.

## Exact supplier contracts

### From RandomSums

[RandomSums][RS] §§1.1 and 2.1 give joint laws, scalar symmetry, contraction and change of field. Section 2.2 compares Gaussian norms from scalar covariance inequalities on tuples of different lengths. Section 2.4 gives finite positive moment bounds and their Gaussian transfer. Sections 3.3 and 4.1 give the bounded-series criterion and uniqueness of indexed expansions. Section 4.2 gives finite biorthogonal projections. Their exact operator norms are established here.

### From BochnerSpaces

[BochnerSpaces][BS] §§3.2, 4.1–4.2 and 8.1 give dense simple functions, mixed-norm inequalities, Fubini and the norming integral pairing.

### From OperatorsOnBochnerSpaces

[OperatorsOnBochnerSpaces][OB] §§2.5 and 3.2–3.3 give Gaussian complexification and the two isometric Bochner interpolation formulas. We use only finite exponents for interpolation. For Fourier type use §§7.1–7.2 to pass from the lattice or torus to Euclidean space and [Tau Ceti][FT] for the other direction.

### From UMDSpaces

[UMDSpaces][UMD] §§1.2 and 6.1 give finite tests for β⁺, Stein’s inequality, the real Walsh projection and exponent independence for real K-convexity.

### From BanachSpaceTheory

[BanachSpaceTheory][BST] §B6.Cotype2 supplies the real second-moment transport results. Its cotype-two summing comparison concerns a different operator bound from §2.1.

### From MarcinkiewiczSpaces

[MarcinkiewiczSpaces][MS] §3.5 gives an isometric lattice representation of a real principal ideal in its order-unit norm. Section 2.5 transports power sums along its real inclusion. Section 2.6 extends this inclusion to the complex ideal using [Tau Ceti’s Taylor norm][CX].

### From NoncommutativeIntegration

[NoncommutativeIntegration][NC] §§1.4–1.5, 2.2–2.3, 2.5, 6.3, 7.5 and 8.3 give trace Hölder, Schatten identification, compatible couples, complex operator and finite sequence interpolation, finite matrix geometry and uniform UMD bounds.

### From SchattenClassesAndSchurMultipliers

[SchattenClassesAndSchurMultipliers][SCH] §§1.1–1.3 and 4.1 give the compact endpoint, finite-rank tests and adjunction of transposed masks. For real finite matrices the trace pairing follows by restriction and real singular value decomposition.

## References

T. Hytönen, J. van Neerven, M. Veraar and L. Weis, *Analysis in Banach Spaces II: Probabilistic Methods and Operator Theory*, [Chapter 7, pp. 53–162][book] and [Appendix F][volume]. See the [authors’ corrections][errata] for the printed edition.

[book]: https://doi.org/10.1007/978-3-319-69808-3_2
[volume]: https://doi.org/10.1007/978-3-319-69808-3
[errata]: https://fa.ewi.tudelft.nl/~neerven/ABS/errata-vol2.pdf
[RS]: ../RandomSums/README.md
[RSC]: ../RandomSums/README.md#conventions
[RSM]: ../RandomSums/README.md#24-moment-comparison-and-gaussian-limits
[UMD]: ../UMDSpaces/README.md
[OB]: ../OperatorsOnBochnerSpaces/README.md
[BS]: ../BochnerSpaces/README.md
[BST]: ../BanachSpaceTheory/README.md
[SCH]: ../SchattenClassesAndSchurMultipliers/README.md
[NC]: ../NoncommutativeIntegration/README.md
[MS]: ../MarcinkiewiczSpaces/README.md
[TC]: https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Analysis/Normed/Module/RademacherSum/TypeCotype.lean
[FT]: https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Analysis/Fourier/FourierType/Torus.lean
[CX]: https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Analysis/Normed/Module/Complexification.lean
[LPO]: https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/MeasureTheory/Function/Lp/Order.lean
[LN]: https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/MeasureTheory/Function/Lorentz.lean
[DR]: https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/MeasureTheory/Function/DecreasingRearrangement.lean#L462
[DRA]: https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/MeasureTheory/Function/DecreasingRearrangement.lean#L659
[SM]: https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Analysis/Normed/Interpolation/RealMethod/SecondMean.lean#L343
[GC]: https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Analysis/Normed/Module/GaussianSum/Cotype/Basic.lean
[GCR]: https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Analysis/Normed/Module/GaussianSum/Rademacher.lean
[SUM]: https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Analysis/Normed/Operator/AbsolutelySumming/Basic.lean
[FR]: https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Analysis/Normed/Module/FinitelyRepresentable.lean
[SC]: https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Analysis/OperatorIdeal/Family/Schatten/Scale.lean
