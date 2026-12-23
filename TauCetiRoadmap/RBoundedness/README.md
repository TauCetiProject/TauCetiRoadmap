# Roadmap: R-boundedness of operator families

**Summary.** Given operators from X to Y, how much can the norm of a random sum grow if a different operator acts on each coefficient? Determine when the answer follows from a uniform operator bound, when a square function gives an equivalent test and when Gaussian testing loses information. Apply the estimates to simultaneous weighted inequalities, operator integrals, Fourier multipliers and the ranges of Sobolev functions.

[RandomSums][RS] supplies the coefficient norms. [TypeCotype][TC] relates them to the geometry of the two spaces. [OperatorsOnBochnerSpaces][OB], [UMDSpaces][UMD] and [HilbertTransformAndLittlewoodPaleyTheory][HL] treat individual operators and decompositions. Here we estimate the families obtained by varying the operators, weights, frequency sets or evaluation points. The weighted estimates also use [RealVariableHarmonicAnalysis][RV].

Layers 1–2 establish the finite tests and their converses. Layer 3 passes to duals, interpolation spaces and Bochner spaces. Layers 4 and 5 give two ways to obtain uniform control, by choosing weights and by representing operators as integrals. Layer 6 handles rectangular frequency decompositions. Layer 7 applies the integral estimates to fractional differences.

## Conventions

Use Banach spaces over ℝ or ℂ unless only a norm is needed. Write `u` for a uniform sign over ℝ or a uniform phase over ℂ, `g` for a standard scalar Gaussian with E|g|²=1. In the complex case its two real components are independent with variance 1/2. All coordinates in a single sum are independent copies. Write `Hₚ(x)` and `Gₚ(x)` for `lawNorm` with these laws. The constant κ(a,b) bounds Hₐ by Hᵦ times κ(a,b), with superscript g for Gaussian sums and ℝ for real signs. A prime denotes the Hölder partner. Use 1/∞=0.

`R(a,b;S)` denotes the least bound from Hᵦ to Hₐ for the diagonal action of a family S. Write Rₚ for equal moments, R for R₂, and γ for the corresponding Gaussian bounds. Take all random moments in [1,∞) unless a unit-law endpoint is specified. Gaussian tests always use finite moments. Use extended nonnegative reals for optimal constants, taking the supremum of an empty set to be zero. Assertions of boundedness require finite constants. For zero spaces check the conclusion directly before dividing. Write τ, c, K, Δ, α, α⁺ and α⁻ for the type, cotype, coefficient projection, triangular, full and two comparison constants of [TypeCotype][TC]. In particular α⁺ bounds independent entries by row-column products.

Use almost everywhere classes in Lᵖ. An operator integral is specified on each vector. Localize finitely many integrable functions to the union of their σ-finite supports when using product integration. [`Suggested.lean`](Suggested.lean) states the main theorems under the same numbered headings. Its short proofs check the interfaces used by those targets. Equivalent models should carry isometries on generators.

## Layer 1: Testing a family

### 1.1 Finite tests and the two moments

For finite tuples Tᵢ∈S and xᵢ∈X, require `Hₐ((Tᵢxᵢ)) ≤ C Hᵦ(x)`. Define `familyBound` by taking the supremum of the ratios, also for g. Allow repetitions and the empty tuple. Recover the inequalities from a finite bound, prove monotonicity and identify the real test with `TauCeti.rademacherMoment`. A singleton has equal-moment bound ‖T‖ (`singleton_bound`). For finite complex phase tests use `RadBound` from [HilbertTransformAndLittlewoodPaleyTheory §1.1][HL]. Pushing Haar probability forward in each coordinate identifies its `steinhausMoment` with the finite phase norm. Thus `phase_test` identifies the equal-moment inequality with the supplier’s `RadBound`. For 1≤p<∞,
`sup ‖T‖ ≤ γₚ(S) ≤ Rₚ(S)`.
Use one coefficient for the first inequality. Multiply each Gaussian by an independent unit and condition on the Gaussians for the second. For either law with moments in [1,∞), `change_moments` bounds the cost of changing output and input by κ(a,s) and κ(r,b) in passing from (s,r) to (a,b). [II, 8.1.1–3, pp. 165–167][book]

*Needs:* RandomSums §§2.1, 2.4 and 4.1; HilbertTransformAndLittlewoodPaleyTheory §1.1; Mathlib finite product measures.

**Check.** The zero tuple contributes zero. The Gaussian singleton test cancels a finite, nonzero scalar p-moment. At infinity even the real identity would give ∞/∞=0 for every nonzero tuple under the ratio convention. For unit scalars the singleton rule holds also at infinity.

### 1.2 Repetitions and diagonal operators

For Rₚ with 1≤p≤∞ it suffices to test tuples of distinct operators. Group equal entries, form the random sum within each group and multiply by a new independent unit for each group. The resulting coordinates still have their original product law. In an enumeration one may thus test just initial segments by padding with zeros. Keep arbitrary repetitions in the Gaussian definition. [II, 8.1.5–6, pp. 168–170][book]

For Banach spaces use the finite coordinate model of [RandomSums §4.1][RS]. On the n-fold product take the coordinate functions as the scalar family. They are independent and centered with Lᵖ norm one, including at p=∞. Thus `mem_firstChaos_iff` and `firstChaos_coordinates` identify the closed span with the tuples equipped with the synthesis norm. Apply `firstChaos_diagonal_iff` with these coordinates on both sides and equal moments. Padding by zeros gives the tests on every subset. Hence Rₚ is the supremum of the norms of the finite diagonal maps.

The same norm identity holds for any normed spaces identified linearly and isometrically with the two tuple spaces. Transport the coordinate action through these identifications. The finite test is exactly the bound for this linear map, so this step requires no completeness.

For p<∞ the Rₚ of the family of all length n diagonals with entries from S is at most `α⁺(p,X) α⁻(p,Y) Rₚ(S)`, independently of n. For `diagonal_lift`, change the input array to independent entries, apply the flattened test and return to products on the output. [II, 8.1.17–18, pp. 177–178][book]

*Needs:* §1.1; RandomSums §4.1; TypeCotype §7.1.

**Check.** A constant enumeration recovers the operator norm at every positive length.

### 1.3 Closure, algebra and summable families

For each equal moment, including p=∞ for the unit law, prove subadditivity under unions and pointwise sums, submultiplicativity under composition and homogeneity under scalar multiplication. Multiply each entry by an arbitrary scalar of modulus ≤1 without increasing the bound. For finite phases reuse the singleton, sum and composition rules of [HilbertTransformAndLittlewoodPaleyTheory §1.1][HL]. Extend the rules to the remaining cases. In particular every finite family is bounded. [II, 8.1.7–8, p. 170 and 8.1.19, pp. 178–179][book]

If Tx belongs to the closed absolutely convex hull of Sx for every x, adjoining T costs nothing. For finite phase moments use `radBound_of_closedAbsConvexHull_image` of [HilbertTransformAndLittlewoodPaleyTheory §1.1][HL]. For signs and Gaussians use independent convex combinations at the finitely many inputs, absorbing unit factors into the coefficients. For the unit-law endpoint take limits of the finite moments on each tuple, or work on the compact product of unit spheres. Hahn–Banach gives the equivalent scalar test `|y*(Tx)| ≤ sup_{U∈S} |y*(Ux)|`. Deduce invariance under convex hull, absolute convex hull and weak operator closure, including nets. [II, 8.1.21–22, pp. 180–182][book]

In `weak_family_limit`, let Fᵢ(j) converge to G(j) in the weak operator topology for each j along a common nontrivial filter. If eventually the family at each stage i has bound ≤C, then the family G has bound ≤C. This holds for either law at each admissible equal moment. The bound is uniform in j at a given stage. No bound on the union of the stages is required. For each fixed finite test the tuple of outputs converges weakly in a finite product. The output moment is a continuous seminorm there, by the triangle inequality and the finite scalar moment. Its closed sublevel sets are convex and hence weakly closed. Apply this to the sublevel C times the input moment.

For weak sums `G(i)=Σⱼ Fⱼ(i)`, first bound each family of partial sums by the sum of the row bounds. When the sum of the row bounds is finite, apply `weak_family_limit` to the partial sums with this common bound. This proves `family_series`. [II, 8.1.23–24, pp. 182–183][book]

For 1≤p≤2≤q≤∞ and 1/r=1/p−1/q, the union estimate `union_geometry` is
`R(p,q;⋃ Sⱼ) ≤ τ(p,Y)c(q,X) ‖(Rₚ(Sⱼ))‖ᵣ`.
Assign each entry to one block, randomize the blocks again and use type, Hölder and cotype in that order. At q=∞ we have r=p. Take the ℓᵖ norm of the **family bounds**. The maximum applies only to the **input random sums** over the blocks, each bounded by the whole input at moment p by contraction. Thus `union_geometry_top` uses Hₚ on the input side. The cotype factor at infinity is one on a nonzero space by contraction and the one-entry test. [II, 8.1.20, pp. 179–180][book]

*Needs:* §1.1; RandomSums §2.1; TypeCotype §1.1; HilbertTransformAndLittlewoodPaleyTheory §1.1; Mathlib separation of convex sets and weak topology on finite products.

**Check.** Let Pₙ send x∈c₀ to xₙeₙ in ℓ¹. The singletons {Pₙ} have bound one and Pₙ tends strongly to zero. Their union has infinite R-bound, since testing its first N operators on the corresponding coordinate vectors gives output norm N and input norm one.

At p=q=2 the sequence norm is the supremum, with the type and cotype factors still present. At p=1 and q=∞ take the two coordinate projections from ℓ∞² to ℓ¹², each in its own block. Each has norm one. Testing on the two coordinate vectors gives output norm two and input norm one, so the sum of the two bounds is necessary.

## Layer 2: What the bounds detect

### 2.1 Rank one tests for type and cotype

At moment two and for either law ν the family bound is at most `τᵛ(2,Y)cᵛ(2,X) sup ‖T‖`. Compare with the ℓ² norms of the vectors before and after applying the maps. In `rank_one_tests`, fixing a unit functional and varying the output vectors in the unit ball gives precisely the type constant. Use nearly norming vectors if the functional does not attain its norm. Fixing a unit output vector and varying the functional gives precisely the cotype constant, by Hahn–Banach. Hence on nonzero spaces every uniformly bounded family passes the test exactly when X has cotype two and Y type two. For X=Y this characterizes Hilbert space up to isomorphism. [II, 8.6.1–2, pp. 234–235][book]

For g even the ball of rank one maps has bound exactly the product above, hence so does the full operator ball. Test the array of inputs ‖yⱼ‖xᵢ with the maps sending xᵢ to ‖xᵢ‖yⱼ/‖yⱼ‖. Omit zeros. Summing the independent Gaussians first in rows or first in columns separates the two optimal constants. For endomorphisms this gives an upper bound on the Hilbertian distortion. [II, 8.6.3, pp. 236–237][book]

On Lᵖ(ℝ;X) with X nonzero and 1≤p≤∞, the translations are R-bounded, equivalently γ-bounded, exactly for p=2 and Hilbertian X. Compare disjoint translates of one unit interval with coincident translates, in both directions. For the Gaussian test use equal vectors first. The disjoint norm grows like n^(1/p) at finite p and at most like √log(2n) at infinity, while the coincident norm grows like √n. At p=2 use arbitrary vectors to recover type and cotype. [II, 8.1.16, pp. 175–177][book]

*Needs:* §1.1; RandomSums §§2.1–2.2; TypeCotype §§1.1, 2.4 and 3.2.

**Check.** Between Hilbert spaces both bounds at moment two equal the uniform bound. Zero domain or codomain invalidates the necessity argument.

### 2.2 The obstruction from finite sup norms

If X has Gaussian cotype q with constant C, 2≤q<∞, prove
`‖g‖₁ R_q(S) ≤ 12√(q log(80√q C)) γ_q(S)`.
Use the lower coefficient comparison on Y, which needs no cotype, and the upper one on X. Thus finite cotype of X suffices for all destinations. Conversely even the implication from γ-boundedness to R-boundedness for all scalar-valued families forces finite cotype of X. [II, 8.1.3, pp. 166–167 and 8.6.4–6, pp. 237–240][book] See also [Kwapień, Veraar and Weis][KVW].

On ℓ∞ⁿ the R-bound of the coordinate functionals weighted by aᵢ is ‖a‖₂. Use the basis vectors for equality and distinct tests for the upper estimate. Restriction and extension of the first n coordinates give the same result on c₀. Pass to increasing finite subsets for an infinite sequence. For unweighted coordinates and n≥2 prove
`√(n/(4 log(2n))) ≤ γ ≤ √(10n/log n)`.
For the lower bound test the basis and integrate the Gaussian union bound. For the upper bound group repetitions by selected coordinate. Write aᵢ² for the sum of squared selected entries in group i. Averaging over independent row signs and the same coordinate signs extracts the diagonal, so the input dominates the L² norm of max |gᵢaᵢ|. Squaring and averaging over permutations gives at least `‖a‖₂² E max |gᵢ|²/n`. For real standard normals the expectation is ≥log(n)/5. For example for log n≤5 use one coordinate. Otherwise integrate the density on [√(log(n)/2),√(log(n)/2)+1] and use independence to get exceedance probability ≥2/5. For complex Gaussians the normalized real part costs a factor two after squaring.

If X has no finite cotype, embed ℓ∞ⁿ with distortion ≤2 for arbitrarily large n. Extend the inverse coordinates with their sup norm bound. Scale the resulting families to have γ-bound ≤2⁻ʲ and R-bound ≥j, then take their union using §1.3.

*Needs:* §§1.1–1.3; RandomSums §§2.1–2.2; TypeCotype §§2.4 and 4.2.

**Check.** The γ-bound uses unrestricted tuples, even though its upper estimate groups coordinates with the same label.

### 2.3 Square functions and mixed norms

On a Banach lattice let Q(x) be the norm of the lattice square function. Take the least upper bound of all linear combinations of the moduli with real coefficients in the Euclidean unit ball. Write Sq(S) for `squareBound`, the least diagonal constant with Q on both sides. Prove
`Sq(S) ≤ L√q c(q,X) R₁(S)` and `R₁(S) ≤ L√q c(q,Y) Sq(S)`,
where L is 5κℝ(2,1) over ℝ and π²/4 times this over ℂ. Only the displayed cotype is needed in each direction. For the opposite side the bound of Q by the first moment follows from the pointwise lower Khintchine estimate and the lattice triangle inequality. Use the real lattice modulus in `real_lattice_bounds` and the modulus of `LatticeComplexification` in `complex_lattice_bounds`. Apply the lattice Khintchine–Maurey estimates, changing signs to phases where needed. Thus finite cotype on both sides identifies all three notions. [II, 8.1.3–4, pp. 166–168][book]

For scalar Lᵖ to Lᑫ on arbitrary measure spaces and 1≤p,q<∞, Fubini with the matching random moment and scalar Khintchine gives
`Sq ≤ κ(2,q)κ(p,2) R(q,p)` and `R(q,p) ≤ κ(q,2)κ(2,p) Sq`.
Also use the norm of the pointwise ℓᵃ sum in place of Q for a>0, retaining repeated operators. The resulting simultaneous estimate is `PowerTest`.

*Needs:* §1.1; RandomSums §§2.1, 2.4 and 4.1; TypeCotype §§2.5–2.6.

**Check.** For scalar p=q=2 both comparison factors are one by orthogonality.

## Layer 3: Moving families between spaces

### 3.1 Duality and interpolation of families

With 1<p<∞ prove `R_{p′}(S*) ≤ K(p,X) Rₚ(S)` and `R_{p′}(S) ≤ K(p′,Y) Rₚ(S*)`. Pair the sums with conjugate coordinates and apply the coefficient projection only on the indicated side. At every finite p≥1 the bidual family has exactly the original bound. Apply the isometric bidual identification to each finite diagonal map, including at p=1. Weak-star operator closure for maps into a dual also preserves Rₚ. Test finite sums against simple predual functions and take limits. [II, 8.4.1–3, pp. 211–213 and p. 182][book]

Given two compatible couples and maps on their sums with consistent restrictions Tᵢⱼ at endpoints j=0,1, interpolate each map. For 0<θ<1, 1<pⱼ<∞ and 1/p=(1−θ)/p₀+θ/p₁, the resulting Rₚ is at most the geometric mean with weights 1−θ,θ of `K(pⱼ,Xⱼ) R_{pⱼ}({Tᵢⱼ})`. Require K-convex input endpoints. Use complex interpolation or the real second mean with endpoint exponents p₀,p₁. In `real_families` require isometric identifications onto the full finite second-mean domains on both sides. If p₀>p₁ in the real method, interchange the endpoints in both couples and replace θ by 1−θ before applying [OperatorsOnBochnerSpaces §3.3][OB]. Inverting t preserves dt/t and exchanges the two weighted norms in the second mean, so this costs no factor. Interpolate the finite diagonals, paying for the inverse coefficient embedding on the input only. [II, 8.4.4, pp. 213–214][book]

*Needs:* §§1.1–1.2; RandomSums §4.2; TypeCotype §§5.1–5.2 and 8.1; OperatorsOnBochnerSpaces §§3.2–3.3.

**Check.** The dual ball of ℓ¹ as maps to the field has bounded R by cotype two. Its adjoints fail the test since ℓ∞ lacks type two. Thus the K factor cannot simply be dropped.

### 3.2 Diagonals and unconditional decompositions

Taking the diagonal of an array with product randomization into a singly randomized sum is contractive. Average after multiplying the i-th row and column by inverse unit factors. For Uₙ:X→Y assume `H₂((Uₙx)_{n≤N}) ≤ A‖x‖` for every N. For Vₙ:Y→Z assume every finite initial sum with unimodular coefficients has norm ≤B. Prove the following bounds. [II, 8.4.5–6, pp. 214–216][book] The second assumption tests y∈Y as in the [correction on p. 214][errata].

- The family of Uₙ has R-bound ≤A by diagonal extraction.
- For a fixed sequence Tₙ∈S acting on Y, the initial sums of VₙTₙUₙ have R-bound ≤AB Δ(Y) R(S). Sort the cutoffs, repeat or insert zero columns to realize their mask by a triangular truncation.
- Allowing separate choices of the Tₙ for each sum gives ≤AB α⁺(Y)α⁻(Y) R(S). Insert zero maps beyond each cutoff and use the array estimate.

*Needs:* §§1.2–1.3; TypeCotype §7.1.

**Check.** A single nonzero diagonal entry gives equality in diagonal extraction.

### 3.3 Domination, extensions and averages

On vector-valued Lᵖ, 1≤p<∞, scalar pointwise multipliers in the unit ball of L∞ have Rₚ≤1. For a positive U between scalar Lᵖ and Lᑫ, p,q finite and ≥1, all T with |Tf|≤U|f| have `R(q,p) ≤ κ(q,p)‖U‖`. Here the scalar moment comparison suffices. At each output point, contract the coefficients to replace Tᵢfᵢ by U|fᵢ|. Positivity and duality in the random variable bound the resulting q-moment by U applied to the pointwise q-moment of the input sum with coefficients |fᵢ|. Apply the scalar comparison there and absorb the phases by invariance. This includes kernels dominated by a common positive kernel. For a Hilbert space H the simultaneous tensor extensions have
`R(q,p;S⊗I_H) ≤ κᵍ(q,p) ‖g‖ₚ/‖g‖_q R(q,p;S)`.
Use finite orthonormal expansions and an independent Gaussian sum, then density. Here κᵍ is a uniform Gaussian Kahane constant. In `tensor_bound` it suffices to assume its comparison on Lᵖ of the finite product of unit laws with values in the input Lᵖ space. [II, 8.1.9–11 and 8.1.14, pp. 170–175][book]

For 1<p<∞ identify the conditional expectations of an increasing filtration on a linearly ordered index set with σ-finite levels as a family with Rₚ≤β⁺(p,X), the randomized upper martingale transform constant. Use [UMDSpaces §6.1][UMD] for signs. For phases adapt the product filtration with matching random units as detailed in the supplier contract. For each nonempty finite test list the distinct selected levels in increasing order and repeat the final level thereafter to obtain an ℕ-filtration. Replace each selected level by its rank in that list. This leaves the tuple of operators in its original order, including repetitions, since the σ-algebra at each new index is exactly the original one. On ℤ one can also translate the lowest selected level to zero. This also shows why the Hilbert tensor estimate needs geometry for general extensions, since on the coordinate filtration an extension estimate controls triangular truncation. For the operators averaging over a Euclidean ball and vanishing outside it obtain Rₚ≤C(d)β⁺(p,X). Use the adjacent grids with shifts (−1)ᵏj/3 at scale 2ᵏ in each coordinate, j=0,1,2. Contain each ball in a dyadic cube of comparable volume. Within each grid, apply pointwise multipliers before and after the conditional expectation and absorb the volume ratio. For a finite test only finitely many levels are needed. [II, 8.1.12–13, pp. 172–174][book]

*Needs:* §§1.1–1.3; OperatorsOnBochnerSpaces §§1.1–1.2 and 2.1–2.3; UMDSpaces §§1.1–1.2 and 6.1; RandomSums §§2.1 and 2.4.

**Check.** At p=q the Gaussian factor is one. Nested balls need no common choice of containing grid.

## Layer 4: Families on weighted spaces

### 4.1 Weighted extrapolation and radial kernels

Suppose a common family of maps acts on every scalar Lᵃ(w), w∈Aₐ, a>1 finite, with norm bound Φ([w]ₐ), Φ nondecreasing. No linearity is needed. Prove that for every 1<b,c<∞ the simultaneous ℓᶜ estimate on Lᵇ(w) holds with a nondecreasing bound Ψ([w]ᵦ). Include membership of each output. Use a single operation on representatives. On every initial weighted domain require that equivalent representatives give equivalent outputs. Positive weights have the same null sets, so membership in any one initial domain gives consistency on overlaps and on the target domains. [II, 8.2.6–7, pp. 186–187][book]

First ensure that a given input is in an initial domain. Majorize its modulus in Lᵇ(w) by a positive A₁ function U, and a strictly positive dual input in Lᵇ′(w^(1−b′)) by an A₁ function V, using Rubio de Francia iteration. Then V U^(1−a) is an Aₐ weight and the input integral at a is bounded by ∫UV. Extrapolate the scalar pairs to c, sum their c-th powers and extrapolate the resulting pairs to b. In each extrapolation cap the output on bounded balls before applying the finite-left-side form, then use monotone convergence. Obtain uniform constants on bounded characteristic intervals from the quantitative iteration, absorbing powers and roots.

Use the weighted Fefferman–Stein inequality of [RealVariableHarmonicAnalysis §6.3][RV] for the uncentred maximal function on Lᵇ(w), w∈Aᵦ. The ℓᶜ estimate is uniform on bounded characteristic intervals. Pointwise domination gives the same estimate for maps with a.e. strongly measurable outputs on the weighted domain. At c=2 deduce Rᵦ for the linear family, including the case w=1. Include convolutions with kernels for which the integral of the radial envelope `ess sup_{|y|≥|x|} |k(y)|` is at most one. Show the envelope dominates |k| almost everywhere by using rational superlevels and the essential outer radius of each. The radial profile is antitone and measurable, with infinity allowed at zero. In positive dimension apply the radial majorant estimate of [OperatorsOnBochnerSpaces §5.1][OB] using its mixture of ball integrals. In particular this covers radially decreasing moduli of L¹ norm ≤1.

For `radial_family`, Hölder with the dual weight gives local integrability of each weighted input. The weighted maximal estimate gives Mf finite almost everywhere, since w is positive and finite a.e. Thus `radial_domination` yields absolute convergence a.e. even when the input is outside unweighted Lᵇ. Joint measurability and integration give a measurable output. Translations preserve Lebesgue null sets, so the operator on weighted classes is well defined. Apply the simultaneous estimate with c=2 and then §2.3. [II, 8.2.1–4, pp. 184–185][book]

*Needs:* §§1.3 and 2.3; RealVariableHarmonicAnalysis §§1.2, 5.1–5.2 and 6.3; OperatorsOnBochnerSpaces §5.1; TauCeti `uncenteredMaximalFunction`.

**Check.** Positive normalized dilates of one radially decreasing density satisfy the same bound at every scale. In dimension zero `volume_euclideanSpace_eq_dirac` gives mass one at the origin. The envelope condition is |k(0)|≤1, convolution is multiplication by k(0), and Mf(0)=|f(0)|. Contraction gives the family bound one on every weighted space.

### 4.2 Weight selection by compact minimax

Prove `extended_minimax` for a function with values in ℝ∪{+∞}, concave on a nonempty convex set in the maximizing variable and convex lower semicontinuous on a nonempty compact convex set K in the minimizing variable. Interchange supremum and minimum, with attainment on K. [II, 8.2.9, pp. 187–188][book]

For a finite list of maximizing points consider vectors in ℝⁿ majorizing their values at a common y∈K. This upper set is closed by compactness and convex. If the supremum of minima is finite, an equal positive mixture has a finite minimum, so the set is nonempty. Separate a missed constant vector above the proposed value. The separator has nonnegative coefficients. Normalize them and add a small uniform mixture, retaining strict separation by the individual lower bounds. Positive coefficients now exclude infinite entries at the minimizer of the mixture. Concavity gives a contradiction. Use compactness for all finite lists and let the slack decrease. This avoids imposing upper semicontinuity on the first variable.

Let T act consistently on a.e. classes from scalar Lᵖ(μ) to Lᑫ(ν), commuting with nonnegative scalar multiplication. Allow all positive finite exponents. For the simultaneous ℓᵃ test with constant C prove the following equivalences. The chosen weight works for every T and every allowed input at once. [II, 8.2.8 and 8.2.10, pp. 187–191][book]

- For a<min(p,q), given w≥0 in `L^(q/(q−a))(ν)`, choose v≥0 in `L^(p/(p−a))(μ)` of at most the same norm. Require `‖Tf‖_{a,w} ≤ C‖f‖_{a,v}` for all f∈Lᵖ.
- For a>max(p,q), given v≥0 in `L^(p/(a−p))(μ)`, choose w≥0 in `L^(q/(a−q))(ν)` of at most the same quasi-norm. Require `‖Tf‖_{a,1/w} ≤ C‖f‖_{a,1/v}` when the right input norm is finite. Use 1/0=∞ with zero integrand contributing zero. Such a measurable input supported on {v>0} belongs to Lᵖ by Hölder.

Normalize the given weight, treating zero separately. Use pairs of sums of a-th powers as the convex maximizing set. In the first case minimize the output integral minus Cᵃ times the input integral over the positive dual ball on the input side. In the second use
`‖h‖_ρ = inf ∫ |h|/w` over the positive unit ball of `L^(ρ/(1−ρ))` for ρ=q/a<1. Equality uses w proportional to |h|^(1−ρ). Write `w=z^(a/q)` where z ranges over the positive unit ball of `L^(a/(a−q))`. Fatou and convexity give weak lower semicontinuity. These arguments use reflexive Lᵇ balls for 1<b<∞ and explicit norming powers, so also treat arbitrary measures without identifying an L¹ dual. Reverse both arguments by summing first and selecting the norming weight.

For linear maps and p,q both above two or both strictly between one and two take a=2. The least such C is Sq with the two quantitative comparisons of §2.3. Keep the two measures on their respective sides and require f∈Lᵖ in the direct test. [II, 8.2.11, p. 191][book]

*Needs:* §2.3; Mathlib compactness, separation, Hölder and reflexivity of Lᵇ for 1<b<∞.

**Check.** In the inverse test with v=0 the only admissible input is zero. Testing f outside this domain could force an undefined product.

## Layer 5: Ranges of operator integrals

### 5.1 Orbit integrals and the two endpoints

For F:Ω→L(X,Y) distinguish measurability on each vector from measurability after each scalar pairing and from operator-norm measurability. If each Fx lies in Lʳ, 1≤r≤∞, the map X→Lʳ(Y) has closed graph by subsequence convergence. Call its norm Bᵣ. Define `Tφ x = ∫ φ Fx` for scalar φ∈Lʳ′. Establish existence, linearity in φ and the bound Bᵣ‖φ‖ᵣ′. Write Mₐ(F) for the family with ‖φ‖ₐ≤1. [II, 8.5.1–5, pp. 217–220][book]

- For F(t)∈S a.e. and every orbit in L∞, prove `Rₚ(M₁(F)) ≤ Rₚ(S)` and `γₚ(M₁(F)) ≤ γₚ(S)` for 1≤p<∞. The unit-law estimate also holds at p=∞. In `integral_means_l1` use `orbit_operator` at r=∞ for existence. For each x and y* the modulus of y*(Tφ x) is bounded by ‖φ‖₁ times the supremum of |y*(Ux)| over U∈S. Thus Tφ x lies in the closed absolutely convex hull of Sx. Apply `pointwise_hull` with the original law and moment. When the corresponding family bound is finite, strong measurability of the orbits suffices since the singleton test gives their essential bounds.
- For integrable orbits, `Rₚ(M∞(F)) ≤ κ(p,1) B₁`. Integrate the first random moment and use contraction, then compare moments. An integrable majorant h≥‖F‖ gives instead the bound ‖h‖₁ at every finite p≥1 by direct integration. For separable X recover measurability of ‖F‖ from countably many orbits.

If every orbit on (a,b) is a continuous W¹,¹ representative, the left trace L and orbit derivative map D:X→L¹(Y) are bounded. On each compact subinterval identify the weak derivative by subtracting its primitive and using uniqueness up to a constant. Extend to the endpoints by integrability. Apply closed graph to the orbit map into W¹,¹ using point evaluations. Represent F(t)x by Lx plus the integral of Dx up to t. The range has Rₚ at most ‖L‖+κ(p,1)‖D‖. Apply contraction to the variable upper limits before integrating. An operator representative of D with integrable norm replaces the second term by its L¹ norm. [II, 8.5.7, p. 221][book]

*Needs:* §§1.1 and 1.3; OperatorsOnBochnerSpaces §§6.1–6.2; RandomSums §§2.1 and 2.4; Mathlib Bochner integration and closed graph theorem.

**Check.** On sets of positive finite measure, normalized indicators give averages with the same Gaussian bound. For a constant family on such a set an average recovers its single operator, so the factor one is sharp. The derivative map need not have pointwise bounded operator values.

### 5.2 Integral means from type and cotype

Let X have cotype q∈[2,∞] and Y type p∈[1,2]. For 1≤r<∞ with 1/p−1/q<1/r, strongly measurable orbits and ‖F‖∈Lʳ, prove
`R(Mᵣ′(F)) ≤ C ‖ ‖F‖ ‖ᵣ`.
C depends only on the indicated geometry and exponents, uniformly over measures. [II, 8.5.12–13, pp. 225–227][book]

For p>1 and q<∞, r>1, split 1/r′ into 1/b+1/c with b>q and c>p′. Split each φ into the corresponding powers of its modulus, retaining its phase in one factor. Test the randomized outputs with conjugate-coordinate sums in Y*. Use Hölder in the parameter with exponents r,b,c and the function-coefficient estimates on X and Y*. Type p implies cotype p′ of Y* and K-convexity of Y, so these pairings norm the output up to a fixed factor. For p=1 use the X estimate alone and Minkowski. At r=1 apply §5.1.

For q=∞ use the stronger orbit theorem. When Y has type p>1 and 1<r<p, or when r=p=2, prove `R(Mᵣ′(F)) ≤ C Bᵣ` with C independent of X. Pair the randomized orbit map, bounded by Bᵣ, against the weighted dual sum. At r=p=2 the coefficient estimate on Y* at two follows from cotype two by factoring scalar L² coefficients through Hilbert coordinates and using the quadratic comparison. Prove the endpoint also on X for p=1,q=r=2, retaining the operator norm assumption. For (1,∞,1) use `integral_endpoints` at r=1. For (2,2,∞), `orbit_operator` at r=∞ gives ‖Tφ‖≤B∞ for every weight in the L¹ unit ball. Apply `type_cotype_bound` from §2.1 to this family of operators. The exceptional set in the bound for F(t)x may depend on x. [II, 8.5.13 and 8.5.15, pp. 225 and 228–229][book]

*Needs:* §§2.1, 3.1 and 5.1; TypeCotype §§1.1, 2.3–2.4, 3.1, 5.1–5.2 and 6.2; RandomSums §2.4.

**Check.** If X and Y are Hilbert spaces, uniform boundedness of the integral operators already gives their R-bound at moment two.

### 5.3 Critical Lorentz estimates

At 1/r=1/p−1/q use φ with all positive superlevel measures bounded by those of a common ψ. Let σ be the minimum of r′/q and r′/p′ over finite denominators, with empty minimum ∞. For `ψ∈L^{r′,σ}` the R-bound is at most
`C ‖ ‖F‖ ‖ᵣ ‖ψ‖_{r′,σ}`.
For Y of type p>1, replace these two norms by Bₚ and `‖ψ‖_{p′,1}` using just strongly measurable Lᵖ orbits. [II, 8.5.16–17, pp. 229–230][book] Use Fx in this last assumption, as corrected on [p. 230][errata].

Use the tail integral estimate separately for the powers r′/q and r′/p′. Each finite denominator gives the Lorentz index in that fraction by change of variables. Prove the embeddings from the smaller index by bounding the supremum of the scaled decreasing rearrangement by its integral norm. Drop a factor with infinite denominator, assigning the phase to the other. When both are infinite use L∞ and §5.1. In the orbit case apply the dual tail estimate directly. Use `TauCeti.eLorentzNorm` with its own normalization.

*Needs:* §§5.1–5.2; TypeCotype §2.3; TauCeti Lorentz norms and distribution functions.

**Check.** For p=q=2 both indices are 1/2. For p=1 and finite q the sole index is one.

### 5.4 Holomorphic ranges

Write Σ_b for the nonzero points with |arg z|<b, and S_b for |Im z|<b. For bounded holomorphic F on Σ_c, 0<c<π, the R-bound on Σ_b equals that on the two open rays for every 0<b<c. No limit at zero or extension to the outer boundary is required. For b=c, `sector_boundary` gives the same equality if F has boundary values on the two rays and z ↦ F(z)x is continuous on the closed sector with the origin removed for each x. The [corrected hypothesis on p. 222][errata] of operator-norm continuity on the entire closed sector implies this condition.

For bounded holomorphic F on S_c the corresponding equality holds on every smaller strip. In either geometry, for 0<a<b<c bound the range on the region of width a by
`2 exp(tπ/(2b)) (1 + tan(aπ/(2b))/π)`
times the supremum, over all base points z on both boundary components at width b, of the R-bound of the orbit through z. Take the bound of each orbit separately before the supremum. Use z exp(kt) on the rays and z+kt on the lines, k∈ℤ and t>0. [II, 8.5.8–9, pp. 222–224][book]

Derive `sector_sampling` for b<c by applying `strip_sampling` to w ↦ F(exp w). Exponentiation maps S_b onto Σ_b and its two lines onto the two rays. A translation step t becomes the geometric ratio exp(t), so the constant is unchanged.

For the outer-ray equality map the sector by the power π/(2b) onto a right half-plane. For the strip use the exponential with this rate. For a bounded scalar pairing h and x>0, compose h with `w ↦ x(1+w)/(1−w)+iy`. The circle mean identity at zero gives h(x+iy) for every radius below one. Let the radius increase to one. Bounded convergence applies since the radial limits are continuous boundary values except at at most two points. Substitution `s=y+x cot(θ/2)` gives density `x/(π(x²+(s−y)²))` on the imaginary axis. Its mass is one. Apply §1.3 to these scalar averages. At each nonzero boundary point strong continuity gives a weak operator limit of interior values, yielding the reverse inequality.

For the strip sampling estimate, translation by t becomes multiplication by A=exp(tπ/(2b)) in the half-plane. Rescale each real part by a power of A into [1,A]. The lines Im w=±a map to rays in the half-plane. On either ray the Poisson centres now lie between 0 and A tan(aπ/(2b)), up to reflection. Bound the common envelope by 1/π between those extremes and by the integrable tails A/(π(1+distance²)) outside. At a fixed nonzero boundary coordinate, undoing the separate dilations evaluates F at translates of a single boundary point by integer multiples of t. Integrate the randomized test and combine the two estimates. In both geometries the half-plane boundary points zero and infinity have harmonic measure zero.

On bounded open D with compact closure, strong continuity and boundedness on the closure and holomorphy inside give equality between the bounds on the closure and boundary. Apply the maximum principle one variable at a time to scalarizations of finite randomized sums. On compact subsets of any open domain the range is R-bounded by locally summable power series and a finite cover. [II, 8.5.10–11, p. 224][book] Include [boundedness on p. 224][errata].

*Needs:* §§1.1, 1.3 and 5.1; Mathlib complex power series, the circle mean identity, bounded convergence and the maximum modulus principle.

**Check.** With a=b/2 and t=2b log(2)/π the exponential factor is two and the tangent is one. Both bounds give `4(1+1/π)` with ratio exp(t) on the rays and step t on the lines. At x=1 and y=0 the Poisson density is `1/(π(1+s²))`. The scalar function exp(i log z) is bounded on Σ_c and has no limit along the positive ray at zero. Both the interior and outer-ray statements apply.

## Layer 6: Operator-valued Fourier multipliers

### 6.1 Interval multipliers and variation

Use complex spaces, 1<p<∞, Fourier character exp(−2πix·ξ) and the multiplier extension from inverse transforms of integrable frequency data. `FamilyEstimate` requires existence for every symbol and controls the actual operators on Lᵖ. Write h_X for the Hilbert transform norm, β_X for the UMD constant at p and h=min(h_X,h_Y).

The family of projections to arbitrary intervals has Rₚ≤h_X. Express an interval projection as half the difference of two modulated Hilbert transforms, up to a unit factor. Use the modulation bounds on both sides, passing to limits for infinite endpoints. [II, 8.3.1, pp. 192–193][book]

For a bounded absolutely convex disk D use its Minkowski functional on its span, extended by infinity outside. The gauge is the infimum over positive dilations. For f on a subset of ℝ use the supremum gauge plus the supremum of sums of gauges of consecutive increments. For the closed unit ball identify the second term with Mathlib’s `eVariationOn`. Prove countability of relative discontinuities by counting disjoint oscillations above any fixed positive threshold. Multiplying by a scalar BV function costs at most its BV norm by the two-term difference identity. For a continuously differentiable path the integral of the derivative norm dominates the increment sum. Use compact subintervals before taking the supremum. [II, 8.3.2–3 and 8.3.7–8, pp. 193–196][book] Use the [corrected indices on pp. 193–194][errata].

If Rₚ(D)<∞ and either space is UMD, the symbols equal to f on an interval and zero elsewhere with variation norm ≤M yield a family with
`Rₚ ≤ M h Rₚ(D)`.
Approximate on grids by step functions. Write each as the base value plus increments on nested tails, starting at index zero and summing increments from one. Move the interval projections to the side with smaller h. Constant operators act pointwise with the same Rₚ by Fubini. Apply the disk estimate, then pass to the limit on finite tuples via dominated convergence in the inverse Fourier integrals and Fatou in the spatial and random variables. Extend by density. [II, 8.3.4, pp. 194–195][book]

*Needs:* §§1.1, 1.3 and 3.3; HilbertTransformAndLittlewoodPaleyTheory §§1.1–1.2, 2.2 and 3.1; Mathlib variation on sets.

**Check.** An interval reduced to a point has zero Fourier projection. A constant symbol on a nonempty interval has zero increment sum but keeps its base norm.

### 6.2 Rectangles and the lower faces of a grid

On a product of d intervals, d≥1, use finite monotone grids starting at index zero in every coordinate. At index j take the mixed backward difference precisely in the coordinates with jᵢ>0. Sum its gauge over the entire grid and take the supremum. Shorter grids can be padded by repeated points. The all-zero index contributes the base value. The grid quantity in one dimension takes the base value and variation on the same grid, hence is bounded by the norm of §6.1. [II, 8.3.13–15, pp. 200–203][book] See the [corrected face terms on pp. 201–202][errata].

First prove the Rₚ bound h_Xᵈ for rectangle projections by iteration in the coordinates. For a closed disk D as in §6.1 and symbols continuous almost everywhere relative to their rectangle, grid variation ≤M gives a family of zero extensions with
`Rₚ ≤ M hᵈ Rₚ(D)`.
Expand each step approximation in indicators of upper rectangles, including the base and every lower face. On degenerate rectangles the extension vanishes a.e.

For smooth estimates let V be the sum over subsets A of the supremum over fixed complementary coordinates of the integral over the A coordinates of the gauge of ∂ᴬf. Let W replace each integral by volume times the full supremum. The empty subset contributes the supremum of f. Require continuous mixed partials with each coordinate used at most once. Prove `gridVariation ≤ V ≤ W` by repeated integration of differences. Closedness of the disk allows integral estimates by separation even when only ambient continuity is available. The mixed Leibniz rule gives `V(φf) ≤ W(φ)V(f)`. W of a scalar tensor factors into the product of the one-dimensional W norms. Prove the analogous grid product inequality by summing the discrete product rule, or expand both arrays into upper rectangles and intersect them. Scalar tensor grid sums factor too. [II, 8.3.16–18, pp. 203–205][book]

*Needs:* §§1.3 and 6.1; HilbertTransformAndLittlewoodPaleyTheory §§1.1 and 3.1; Mathlib interval integration.

**Check.** A function depending on just one coordinate has zero full mixed difference in dimension two. The lower face in that coordinate still sees all its variation.

### 6.3 Dyadic multipliers and simultaneous estimates

Take the open intervals (2ᵏ,2ᵏ⁺¹) and their negatives. Product rectangles have independent scales. Assume both spaces UMD and set
`B=100 β_X β_Y h`, `A=α⁺(p,X)α⁻(p,Y)`.
For a single multiplier require finite A only if d>1. Prove the following bounds.

- Uniform interval variation ≤M in D gives norm ≤B M Rₚ(D) in `marcinkiewicz`. On product rectangles with closed D use the grid test of §6.2 in `product_marcinkiewicz` and obtain `Bᵈ A^(d−1) M Rₚ(D)`. In particular V≤M suffices. Passing to the closed disk preserves Rₚ. [II, 8.3.9–10 and 8.3.19–21, pp. 197–199, 205–207][book]
- Suppose all `ξᴬ ∂ᴬm(ξ)` lie in S off the coordinate hyperplanes, including m for A empty. Require continuous mixed derivatives, once per coordinate. With the closed absolutely convex hull as D this gives M≤(1+log 2)ᵈ≤2ᵈ. The resulting `lizorkin` bound on the operator norm is `(2B)ᵈ A^(d−1) Rₚ(S)`. In dimension one the two tests m and ξm′ give the line case already covered by `line_mihlin` in [HilbertTransformAndLittlewoodPaleyTheory §3.3][HL]. [II, 8.3.11 and 8.3.22, pp. 199 and 207–208][book]
- For a whole collection with the same S, require finite A also in dimension one. Prove the simultaneous bound `(2BA)ᵈ Rₚ(S)`. The target `venni` covers the line and the product version. [II, 8.3.12 and 8.3.23, pp. 199–200 and 208][book]

For the proof use the Haar autocorrelation at scale 2|I|, with frequency response `sin⁴(πt/2)/(πt/2)²` in normalized frequency t. Its reciprocal on [1/2,1] has W≤π²/4+π<6. Indeed the supremum is ≤π²/4 by concavity of sin² on [π/4,π/2], and the bound on the sum of the two suprema from the reference Haar estimate gives the claim after halving the derivative term. Tensor to get 6ᵈ. On each orthant iterate the coordinate Haar convolution estimate, with the same random unit at a fixed scale in a fixed coordinate. Fubini gives the product-randomized bound (β⁺_X)ᵈ for finite Cartesian blocks and the dual bound with Y* and p′.

Pair finite blocks with dual tests. Divide the symbol on each rectangle by both Haar factors, costing ≤36ᵈ. Equality of matching indices after integration recovers the Fourier pairing. Converting product input randomization to independent entries takes d−1 uses of α⁺, conditioning on the unused coordinates. Reverse on the output with α⁻. Apply §6.2 in between. Sum over 2ᵈ orthants and use β⁺≤β and duality, so `2·36<100` suffices in each coordinate. Exhaust by Cartesian blocks on a dense class and extend. For families include a further independent index throughout this argument, hence d conversions. Equivalently use finite diagonal symbols and their coefficient norms.

*Needs:* §§1.2–1.3 and 6.1–6.2; TypeCotype §7.1; UMDSpaces §§1.2 and 4.1; HilbertTransformAndLittlewoodPaleyTheory §§1.1–1.2, 3.1 and 3.3.

**Check.** In dimension one the single multiplier estimate uses no α. A free family index requires one conversion in each direction.

### 6.4 Necessity of full contraction

No UMD hypothesis is needed here. If the scalar C¹ symbols on the line with |m|,|ξm′|≤1 give an Rₚ-bounded family on Lᵖ(X) with bound M, prove α(p,X)≤4M. If all scalar C² symbols on the plane with the four mixed tests bounded by one give individual operator norms ≤M, prove α(p,X)≤16M. [II, 8.3.24–25, pp. 209–211][book]

Prescribe the entries of a finite contractive mask on lacunary frequencies. Use smooth cutoffs supported in (1/2,2), equal to one at one, with derivative bounds arbitrarily close to 2 on the left and 1 on the right. Dyadic rescaling costs at most 4 plus an arbitrarily small error in the first order test, and tensoring squares this cost. For the family assertion form a diagonal symbol on the finite random coefficient space before restricting to the torus. For the plane restrict the tensor symbol directly. Multiply the input by independent phases for the chosen row and column frequencies. Haar invariance removes the deterministic characters, yielding the desired mask estimate. Let the error go to zero.

*Needs:* §§1.2 and 6.1; TypeCotype §7.1; HilbertTransformAndLittlewoodPaleyTheory §2.1.

**Check.** The plane hypothesis uses a uniform operator bound. Requiring simultaneous control there would weaken the necessity statement.

## Layer 7: Sobolev evaluation

### 7.1 Fractional differences on plump domains

Use an open D⊆ℝᵈ, d≥1, R>0 and 0<δ≤1. At every x∈D and scale 0<ρ≤R require a ball of radius δρ inside D∩B(x,ρ). For r>d, s>d/r write
`B₀=(Rδ)^(−d/r)` and `B₁=δ^(−2d/r) R^(s−d/r)`.
The seminorm [f] is the Lʳ norm on D² of `(f(u)−f(v))/|u−v|^(s+d/r)`, zero on the diagonal. Identify its r-th power with `fractionalEnergy`. [II, 8.5.18–20, pp. 231–233][book]

Choose kernels G and H for x before choosing the Banach space or exponents. At scale 2⁻ᵏR take the normalized indicator Pₖ of a witnessing ball. Set G=P₀ and H(u,v)=ΣₖPₖ₊₁(u)Pₖ(v) off the diagonal, with zero on it. Then `‖G‖ᵣ′ ≤ C(d,r)B₀` and `‖|u−v|^(s+d/r) H‖ᵣ′ ≤ C(d,r,s)B₁`. Each weighted summand costs at most a constant times B₁·2^(−k(s−d/r)). The averages converge at each Lebesgue point by bounded volume ratios. Telescope to obtain
`f(x) = ∫ Gf + ∬ H(u,v)(f(u)−f(v))`.
Hölder and differentiation bound the essential supremum by `C(B₀‖f‖ᵣ+B₁[f])` whenever the displayed first difference energy is finite and s>d/r. For d/r<s<1 this is the fractional Sobolev embedding.

*Needs:* OperatorsOnBochnerSpaces §§5.1 and 6.3; Mathlib differentiation of measures and Euclidean ball volume.

**Check.** The chosen kernels are independent of f. The geometric series requires s>d/r.

### 7.2 R-bounded Sobolev ranges

Let X have cotype q and Y type p as in §5.2. If `1/p−1/q<1/r` and `d/r<s<1`, every operator-valued F in Wˢ˒ʳ(D) satisfies
`R({F(x) : x a Lebesgue point in D}) ≤ C(B₀‖F‖ᵣ + B₁[F])`.
For `sobolev_range`, apply §5.2 separately to F and its normalized difference on the product domain, using the two scalar kernels of §7.1. The constant is independent of D,R,δ,F. If the plumpness condition holds at every scale with the same δ, `all_scales` balances the terms to give `C(δ) ‖F‖ᵣ^(1−d/(rs)) [F]^(d/(rs))`. Handle zero terms by limits. [II, 8.5.21–22, pp. 233–234][book] Use the [corrections on pp. 233–234][errata] in both the threshold and the exponent of the distance.

*Needs:* §§1.3, 5.2 and 7.1.

**Check.** Changing values on a null set can make the unrestricted pointwise range unbounded. The estimate uses Lebesgue values.

## Scope and ownership

Extend the finite complex phase bounds of [HilbertTransformAndLittlewoodPaleyTheory §1.1][HL] to two moments and the other coefficient laws. The new results compare these bounds, describe their stability and apply them to weighted estimates, integral representations and product frequency analysis. Keep the existing coefficient, interpolation, conditional expectation, multiplier and fractional Sobolev interfaces. Prove the bridges for the chosen coefficient law and the disk gauge here. In particular use the independent-coordinate versions of the dyadic estimates only after proving the change from products of units. The isotropic multiplier theorem alone does not give the rectangular theorem.

## Exact supplier contracts

### From RandomSums

[RandomSums][RS] §§2.1–2.2 supply rotation invariance, contraction, comparisons between signs and phases, and Gaussian covariance comparison. Section 2.4 supplies the finite moment inequalities. Sections 4.1–4.2 supply finite coefficient norms, square functions on scalar Lᵖ and isometric biduality of the finite span for biorthogonal coefficient systems. Use conjugate coordinates in the pairing.

### From TypeCotype

[TypeCotype][TC] §1.1 supplies the type and cotype constants at a specified moment. Sections 2.3–2.4 supply the scalar coefficient estimates with either a common tail or a strictly larger integrability exponent, and the logarithmic Gaussian comparison. Sections 2.5–2.6 give the real and complex lattice power estimates. Use §3.1 for randomized synthesis at two and §3.2 for Hilbertian distortion. Section 4.2 supplies the finite sup-norm embeddings in the absence of finite cotype.

Sections 5.1–5.2 give the finite dual tests, the projection bound and the duality of coefficient spaces. The implication from type p to dual cotype p′ also follows directly by pairing finite tuples. Section 6.2 supplies K-convexity from nontrivial type. Section 7.1 supplies the two array comparisons, masks and rectangular padding. Section 8.1 supplies the coefficient-space embeddings for both interpolation methods, including the inverse estimate for K-convex endpoints.

### From OperatorsOnBochnerSpaces

[OperatorsOnBochnerSpaces][OB] §§1.1–1.2 supply relative conditional expectations. Sections 2.1–2.3 supply positive domination and the existence and uniqueness of Hilbert tensor extensions. Sections 3.2–3.3 supply the two Bochner interpolation theorems. Use §5.1 for the radial maximal estimate via `radial_lintegral_eq_ball_mixture` and for averaging at Lebesgue points, §§6.1–6.2 for weak derivatives and the primitive identity on compact subintervals and §6.3 for the finite-energy realization on open sets.

### From UMDSpaces

[UMDSpaces][UMD] §§1.1–1.2 supply the finite martingale and randomized transform tests. Section 4.1 gives duality for the transform constant. Section 6.1 supplies the conditional expectation estimate for signs. For phases repeat the product-filtration argument here. For the terminal sum of independent units times the inputs, the martingale difference at the step revealing unit i is that unit times the i-th conditional expectation. Apply the randomized upper transform to all steps and discard the intervening differences by contraction. Absorb the auxiliary independent units by invariance. Pass from finite partitions to general levels by approximation, using the same finite martingale tests in the definition of the phase constant. Use the same law in β⁺ and in Rₚ.

### From RealVariableHarmonicAnalysis

[RealVariableHarmonicAnalysis][RV] §1.2 gives the uncentred maximal estimates for the supremum of averages over open balls containing the point. The identification with `TauCeti.uncenteredMaximalFunction` is the ball-average equivalence in [OperatorsOnBochnerSpaces §5.1][OB]. Sections 5.1–5.2 supply the weight classes and the maximal operator estimate on weights with bounded characteristic. In the reverse Hölder and weak type arguments use a common upper bound K for the characteristic, then take the supremum of the resulting operator norms over weights with characteristic at most K. This gives finite nondecreasing control. Section 6.3 supplies extrapolation for nonnegative pairs with finite left integral and the weighted Fefferman–Stein inequality for the maximal operator. Section 4.1 here handles common domains, truncation and simultaneous estimates for varying maps.

### From HilbertTransformAndLittlewoodPaleyTheory

[HilbertTransformAndLittlewoodPaleyTheory][HL] §1.1 supplies the finite phase bound `RadBound`, its singleton, sum, product and pointwise hull rules, the dense Fourier tests, uniqueness and pointwise symbol limits. For the limit assertion require operator-norm Bochner measurability, which holds here for step symbols and their a.e. norm limits. Section 1.2 supplies the exact `HilbertBound` used here, including convergence in Lᵖ and a.e. for every input under independent truncations. Sections 2.1–2.2 supply restriction at continuity points, the symbol identity and the Hilbert transform characterization. Use the Haar step and its autocorrelation from §§1.1–1.2. Section 3.1 supplies the reference reciprocal estimate and the randomized coordinate convolution bound. Section 3.3 gives the isotropic Mihlin theorem, including its line case. Use the normalized frequency on each band. The factor 6, mixed grid estimates and simultaneous operator conclusions are proved here.

## References

- T. Hytönen, J. van Neerven, M. Veraar and L. Weis, [*Analysis in Banach Spaces II. Probabilistic Methods and Operator Theory*, Chapter 8][book], Springer, 2017, pp. 163–240 for the main results. See the [authors’ corrections][errata].
- S. Kwapień, M. Veraar and L. Weis, [*R-boundedness versus γ-boundedness*][KVW], for the comparison and its converse.

[book]: https://doi.org/10.1007/978-3-319-69808-3_3
[errata]: https://fa.ewi.tudelft.nl/~neerven/ABS/errata-vol2.pdf
[KVW]: https://arxiv.org/abs/1404.7328
[RS]: ../RandomSums/README.md
[TC]: ../TypeCotype/README.md
[OB]: ../OperatorsOnBochnerSpaces/README.md
[UMD]: ../UMDSpaces/README.md
[HL]: ../HilbertTransformAndLittlewoodPaleyTheory/README.md
[RV]: ../RealVariableHarmonicAnalysis/README.md
