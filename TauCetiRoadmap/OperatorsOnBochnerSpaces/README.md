# Roadmap: Operators on Bochner spaces

**Summary.** A scalar operator between Lᵖ spaces acts on functions of the form `s ↦ φ(s)x` by acting on φ. For finite source exponent, positivity makes this action bounded for every Banach target. For Hilbert targets a Gaussian estimate gives boundedness for every bounded scalar operator between finite exponents. We also develop interpolation with Banach-valued fibres, Fourier type, and the weak derivatives and conditional expectations of Bochner functions.

BochnerSpaces supplies simple-function density, mixed norms, norming dual pairings and the Radon–Nikodým property. NoncommutativeIntegration supplies the interpolation functors on Banach couples. PDE supplies scalar maximal estimates and Euclidean weak derivatives. SobolevMapsBetweenManifolds supplies the local first-order space with Banach-valued fibres. StochasticCalculus supplies the real-valued conditional expectation on probability spaces for functions integrable on a conditioning exhaustion.

Layer 1 constructs conditional expectations, including on infinite measures. Layers 2 and 3 treat tensor extensions and interpolation. Layer 4 uses weak-type interpolation for maximal estimates. Layer 5 develops approximation by convolution and smooth functions for the Sobolev spaces of layer 6 and the Fourier type estimates of layer 7.

## Conventions

`X, Y` are Banach spaces over ℝ or ℂ. Complex interpolation, Fourier type and the tempered distributions in §5.2 use complex spaces. Use `MeasureTheory.Lp` and a.e. equality. On arbitrary measures, a Bochner function in this roadmap has a strongly measurable representative supported, up to a null set, on a countable union of measurable sets of finite measure. For `0 < p < ∞` this follows from Lᵖ membership. At `p = ∞` use `TauCeti.linftySigma`, which agrees with the full space for σ-finite measures. Write p′ for the conjugate exponent and `1/∞ = 0`. [Bochner spaces][B] · [Support at infinity][LINF]

On ℝᵈ, `d ≥ 1`, use Lebesgue measure and the character `exp(−2πi x·ξ)`. The torus has total mass one and the lattice has counting measure. Write `φ ⊗ x` for the a.e. class of `s ↦ φ(s)x`. A norm upper bound applies to every target, including the zero space. A lower bound obtained by testing on a unit vector assumes a nonzero target.

`Suggested.lean` uses Tau Ceti’s real and complex interpolation spaces and its Fourier type bound. The roadmap manifest records the versions of Tau Ceti and Mathlib used to build the file. [Suggested.lean](Suggested.lean) · [Roadmap manifest](../../lake-manifest.json)

## Layer 1: Relative conditional expectations

### 1.1 Relative σ-integrability and uniqueness

Generalize the signed scalar localization in StochasticCalculus §2.1 to a Banach fibre and to general measures. Use the same condition on exhausting sets, applied to the scalar norm of the function. [Stochastic calculus][STO]

For a sub-σ-algebra ℱ, call f relatively σ-integrable if a countable cover by ℱ-measurable sets makes every restriction Bochner integrable. Equivalently use a disjoint partition up to a null set. Express this with `IntegrableOn`, prove invariance under a.e. equality, and show that any two exhausting sequences have a common disjoint refinement.

For the full σ-algebra, every `AEFinStronglyMeasurable` f is relatively σ-integrable. Choose a strongly measurable representative g and a measurable σ-finite set S outside which f vanishes a.e. Exhaust S by increasing measurable sets Sₙ of finite measure. The sets `Sₙ ∩ {‖g‖ ≤ n}` together with the complement of S cover the space, and f is integrable on each. [σ-finite support][SIGSUP]

For strongly ℱ-measurable g with the support convention above relative to the restricted σ-algebra, define `IsRelativeCondExp` by `∫_A g = ∫_A f` whenever `A ∈ ℱ` and both restrictions are integrable. If f is relatively σ-integrable, prove that every conditioning set on which f is integrable also makes g integrable, and that any two solutions agree a.e. Prove this before imposing σ-finiteness on the restricted measure. To inherit integrability, partition each finite truncation by a norming functional whose real part comes within a fixed fraction of the candidate’s norm. The integral identities bound the sum over these disjoint events by the integral of ‖f‖. Exhaust the support and let the fraction tend to one. For uniqueness, refine the exhaustions on the σ-finite supports to disjoint conditioning sets on which both candidates are integrable. Apply `ae_eq_of_forall_setIntegral_eq_of_aestronglyMeasurable` to their indicators on each piece, using the defining identity on its intersections with finite conditioning events, and paste the a.e. equalities. [Integrable vector-valued uniqueness][CEV] · [Uniqueness from set integrals][CEU] · [Bochner measurability and scalar tests][B]

### 1.2 Existence by gluing

Assume the restriction of μ to ℱ is σ-finite. On each set Aₙ of a disjoint exhaustion for f, take the native conditional expectation of `1_(Aₙ) f` and paste the restrictions to Aₙ. Prove the relation in §1.1, independence of the exhaustion and equality a.e. with native `condExp` for integrable f. For each `A ∈ ℱ`, prove `1_A 𝔼[f | ℱ] = 𝔼[1_A f | ℱ]` a.e. If `1_A f` is integrable, the right side is the native conditional expectation. Prove linearity on relatively σ-integrable functions. For real variables on probability spaces identify the result with the signed scalar extension by its indicator identities. For `f ∈ Lᵖ`, `1 ≤ p < ∞`, use a finite-measure conditioning exhaustion. Apply Mathlib’s `MeasureTheory.eLpNorm_condExp_le_eLpNorm` to the integrable function cut down to each event, identify its conditional expectation by the indicator identity, and pass to the limit by monotone convergence. [Lᵖ contraction][CELP] · [Integrable conditional expectation][CE] · [Conditional Jensen][CEJ]

For the σ-algebra generated by a countable measurable partition, suppose f is integrable on each cell. Its relative conditional expectation exists exactly when f has integral zero on every cell of infinite measure. It is the average of f on each cell of positive finite measure and can be taken to be zero elsewhere. A conditioning-measurable representative is constant on each cell, and its σ-finite support forces it to vanish on the infinite ones. Countable additivity gives the defining integral identity. For globally integrable f and g with σ-finite trim, Tau Ceti already tests the native conditional expectation on the fibres of the partition. [Conditional expectation on countable fibres][CEFIBER]

On ℕ with counting measure, the indicator of {0} has a conditional expectation for the full algebra and none for the trivial algebra. Conversely, the difference of the indicators of {0} and {1} has total integral zero, so its expectation for the trivial algebra is zero. Its integrals on the even and odd cells are 1 and −1, so it has no expectation for the algebra generated by that partition.

### 1.3 Conditional limits and bilinear identities

Let g be a real conditioning-measurable function, integrable on each piece of a countable conditioning cover. If `∫_B g ≥ 0` for every conditioning-measurable subset B of each piece, then `g ≥ 0` a.e. Apply Mathlib’s set-integral positivity lemma to the trimmed measure on each piece and take the countable union. Applying the same test to the negative gives the nonpositive and zero criteria. Equality of set integrals on the cover and its measurable subsets then identifies the relative expectation. On an arbitrary trim, if real f and h are relatively σ-integrable, admit relative expectations and satisfy `f ≤ h` a.e., the criterion gives `𝔼(f|ℱ) ≤ 𝔼(h|ℱ)` a.e. For relatively σ-integrable Banach-valued f, assume both f and `‖f‖` admit relative expectations. Testing a countable norming family on the separable ranges gives `‖𝔼(f|ℱ)‖ ≤ 𝔼(‖f‖|ℱ)` a.e. [Positivity from set integrals][SETPOS] · [Norming dual pairings][DUAL]

For a σ-finite trim prove conditional monotone convergence for a nonnegative increasing sequence with relatively σ-integrable limit by localization on that limit’s cover. Conditional Fatou follows by applying this to the increasing tail infima. For dominated convergence subtract the decreasing tail envelopes `sup_(m≥n) ‖fₘ−f‖` from twice the dominating function. Order preservation gives `𝔼(‖fₙ−f‖|ℱ) → 0` a.e., and the norm inequality gives convergence of the vector expectations. Prove conditional Jensen for a lower semicontinuous real-valued convex function when both f and its composition are relatively σ-integrable. Use native integrable Jensen on each common conditioning set with its restricted measure. Apply this to powers of the norm to recover the Lᵖ bound. [Conditional Jensen][CEJ]

For a continuous bilinear map, pull an ℱ-measurable, strongly measurable factor through relative expectation. On each conditioning set where the factor is bounded and the other input integrable, apply Mathlib’s bilinear pull-out theorem. These sets also give relative σ-integrability of the product. For two inputs, the integrals of the two mixed pairings and the twice-conditioned pairing agree on any ℱ-event where both mixed pairings are integrable. Apply the pull-out identity separately to each mixed pairing and use inheritance of integrability on that event. For nested σ-algebras prove the tower identity on the smaller conditioning cover when the input is relatively σ-integrable and the smaller trim is σ-finite. [Bilinear pull-out][CEBILIN]

### 1.4 Adjoining independent information

On a probability space let f be relatively σ-integrable over ℱ. Choose a strongly measurable representative f₀ and form `σ(f₀)` from its Borel preimages. Two such representatives give the same events up to null sets, also after adjoining ℱ, so the choice of representative preserves the independence hypothesis. If 𝒢 is independent of `σ(f₀) ∨ ℱ`, then conditioning f on `ℱ ∨ 𝒢` agrees a.e. with conditioning on ℱ. For integrable f test first on intersections of an ℱ-event with a 𝒢-event and then use uniqueness on the generated σ-algebra. Apply this on an ℱ-exhaustion to obtain the relative assertion. Tau Ceti’s conditional-independence projection treats scalar indicators on standard Borel spaces. [Independence and conditional expectation][IND] · [Projection for indicators][INDPROJ]

Let ξ₁,…,ξₙ be strongly measurable, with n ≥ 1 and mean M. If the pairs (ξⱼ,M) have the same law and one coordinate is σ-integrable over σ(M), then all coordinates have the same conditioning exhaustion and the same conditional expectation. Their sum gives `𝔼(ξⱼ | σ(M)) = M` a.s. For an i.i.d. family, work in a common separable closed subspace containing the coordinate ranges. Swapping coordinates 1 and j preserves the joint law and fixes the mean. Pushing forward by `z ↦ (z₁, n⁻¹∑ᵢ zᵢ)` gives the equality in law of (ξ₁,M) and (ξⱼ,M). Adjoining information independent of (ξⱼ,M) preserves the conditional expectation by the preceding result. [I.i.d. families][IIDFAMILY] · [Exchangeability under reindexing][EXCHFAMILY]

### 1.5 Uniform integrability

For `f ∈ Lᵖ`, `1 ≤ p < ∞`, consider its expectations over sub-σ-algebras containing a common σ-finite conditioning algebra. On a finite measure space Mathlib proves uniform integrability at p = 1 for real-valued functions. Tau Ceti’s `MemLp.uniformIntegrable_condExp` gives uniform p-integrability for every Banach-valued f and every family of conditioning algebras. On a general measure space, choose a finite-measure event A in the common algebra with small `∫_(Aᶜ) ‖f‖ᵖ`. The indicator identity and contraction bound all the expectations on Aᶜ. Apply the finite-measure result on A to make their pth-power tails above a common cutoff small there as well. This gives both uniform tail bounds and concentration on a single common finite-measure event. [Scalar L¹ estimate][CESUIC] · [Banach-valued finite-measure estimate][CEUI] · [Lᵖ contraction][CELP]

Individual σ-finiteness of the trims does not suffice for uniform concentration. On ℕ with counting measure, pair 0 with n for each `n ≥ 1` and leave the other points as singletons. By §1.2 the conditional expectation of the indicator of {0} is 1/2 on the pair and zero elsewhere. An event in every partition algebra contains n exactly when it contains 0, so their intersection is trivial. Given any finite set, choose n outside it. The point n alone contributes `2^(−p)` to the integral outside that set.

## Layer 2: Tensor extensions of scalar operators

### 2.1 Positive operators

Let `T : Lᵖ(μ) → L^q(ν)` be bounded, `1 ≤ p < ∞`, `1 ≤ q ≤ ∞`. Positivity means that T sends nonnegative real-valued classes to nonnegative real-valued classes. When q = ∞, the scalar range of T must lie in the support-restricted endpoint. For positive T, construct the unique bounded extension `T_X` satisfying `T_X(φ ⊗ x) = (Tφ) ⊗ x`. Prove

> `‖T_X f(·)‖_X ≤ T(‖f(·)‖_X) a.e.,   ‖T_X‖ ≤ ‖T‖.`

For `X ≠ 0` prove equality. Density of the tensor span makes the bounded extension unique. On a finite simple function prove the domination by testing against a countable norming family on its finite-dimensional range. Pass to Lᵖ by density. Prove that the extension commutes with bounded maps of the fibre by checking elementary tensors.

Every bounded `T : L¹(μ) → L^q(ν)` extends uniquely to a Banach fibre, with the same norm for a nonzero fibre. Use the universal lift of `(φ, x) ↦ (Tφ) ⊗ x` and the Bochner L¹ tensor isometry. At `q = ∞`, if T takes values in the subspace supported on σ-finite sets, its extension does too by density and closedness. [Bochner L¹ tensor isometry][TENSOR] · [Universal lift][LIFT]

On the algebraic span this action descends through the relations between tensors. Test each relation in a basis of its finite-dimensional fibre span. For finite source exponent, density follows from finite-measure simple functions. The elementary action can be written against Mathlib at every target exponent, including infinity.

```lean
import Mathlib.MeasureTheory.Function.LpSpace.Basic

open MeasureTheory
open scoped ENNReal

variable {𝕜 S R X : Type*} [RCLike 𝕜] [NormedAddCommGroup X] [NormedSpace 𝕜 X]
  [MeasurableSpace S] [MeasurableSpace R] {μ : Measure S} {ν : Measure R}
  {p q : ℝ≥0∞} [Fact (1 ≤ p)] [Fact (1 ≤ q)]

noncomputable example (T : Lp 𝕜 p μ →L[𝕜] Lp 𝕜 q ν) :
    Lp 𝕜 p μ →L[𝕜] X →L[𝕜] Lp X q ν :=
  let smulX : X →L[𝕜] 𝕜 →L[𝕜] X := (ContinuousLinearMap.lsmul 𝕜 𝕜).flip
  (smulX.compLpL₂ q ν).flip.comp T
```

### 2.2 Positive majorants

For `1 ≤ p, q < ∞`, if T admits an ℓ¹-valued extension U, construct a positive real operator `D : Lᵖ(μ; ℝ) → L^q(ν; ℝ)` such that `|Tf| ≤ D|f|` a.e. and `‖D‖ ≤ ‖U‖`. For u ≥ 0 take the supremum of ∑|Tuⱼ| over finite decompositions u = ∑uⱼ with uⱼ ≥ 0. Common refinements make this family increasing, and the ℓ¹ estimate bounds its L^q norm. The lattice decomposition property gives additivity in u. For complex f, approximate its phase by simple functions of modulus one and apply the triangle inequality on their disjoint level sets. This proves the necessity asserted for operators extending to every Banach fibre. Conversely, let `1 ≤ p < ∞` and `1 ≤ q ≤ ∞`. When `q = ∞`, assume that every function in the range of D has σ-finite support up to a null set. From such a positive majorant construct the extension on every Banach fibre, with `‖T_X f(·)‖ ≤ D(‖f(·)‖)` a.e. and `‖T_X‖ ≤ ‖D‖`. Prove the pointwise estimate first on finite sums of disjoint simple tensors.

### 2.3 Hilbert-valued extensions

For `1 ≤ p, q < ∞`, extend every bounded `T : Lᵖ(μ) → L^q(ν)` to Hilbert-valued functions, with the same elementary-tensor formula and

> `‖T_H‖ ≤ max(1, cₚ/c_q) ‖T‖,   cᵣ = (𝔼|γ|ʳ)^(1/r).`

Here γ is a standard real or circular complex Gaussian with `𝔼|γ|² = 1`, so `c₂ = 1`. For σ > 0, the modulus of σγ has the chi law with one degree of freedom and scale σ over ℝ, or two degrees of freedom and scale σ/√2 over ℂ. The chi moment formula gives finite absolute moments of every order r > 0, equal to `σʳ 2^(r/2) Γ((r+1)/2)/√π` and `σʳ Γ(1+r/2)`, respectively. For σ = 0 both moments vanish. [Gaussian radii][CHIRADIUS] · [Moments of the chi law][CHIMOM]

Test finite orthonormal families against independent copies of γ, apply mixed-norm Minkowski in the appropriate order for `p ≤ q` and `p > q`, and pass to general H by density. For `H ≠ 0`, test on a fixed unit vector to get `‖T‖ ≤ ‖T_H‖` for every `p, q`. In particular the norms agree when `p ≤ q`. [Orthogonal invariance of the real Gaussian][GORTH] · [Gaussian products and linear images][GAUSSPROD] · [Mixed norms][B]

For a given independent standard Gaussian sequence, prove `‖∑aⱼγⱼ‖ₚ = cₚ(∑|aⱼ|²)^(1/2)` for finite scalar families. The map sending the j-th unit vector to γⱼ/cₚ extends to a linear isometry from ℓ² onto their closed span in Lᵖ, for every finite p ≥ 1 and either field. [Gaussian products and linear images][GAUSSPROD]

### 2.4 Subspaces and quotients of Lebesgue spaces

For `1 ≤ p < ∞`, a bounded endomorphism T of scalar `Lᵖ(μ)` extends to `Lᵖ(μ; X)` if X is isomorphic via J to a closed subspace of a quotient of a scalar `Lᵖ(ν)`. Prove the upper bound `‖J‖ ‖J⁻¹‖ ‖T‖` and equality with `‖T‖` for nonzero X and isometric J. Start with Fubini for the `Lᵖ(ν)` fibre. Pass the estimate through a quotient by lifting the finitely many values of a simple function to within an arbitrary error of their quotient norms. Restrict to the closed subspace and extend by density. For arbitrary measures do the Fubini calculation first on the σ-finite supports of the functions involved. [Bochner mixed norms and Fubini][B]

For `1 ≤ p ≤ q ≤ 2` construct linear isometric embeddings of both `L^q(0,1)` and `ℓ^q` into `Lᵖ(0,1)`, over the real or complex scalars. At p = q use the identity and normalized disjoint indicators. At q = 2 the embedding holds for every finite p, including p > 2. Realize independent standard Gaussians on (0,1), use the Gaussian span in §2.3, and identify the separable Hilbert space L²(0,1) with ℓ². For `p < q < 2`, construct compatible stable increments on dyadic intervals. For real scalars, Tau Ceti’s independent-sum law for `stableMeasure q 0 s 0` and its absolute moment of order p give the finite-sum identity. For complex scalars use isotropic increments. Normalize the resulting integral, extend by dyadic-simple density and realize the countable joint law on the unit interval. Embed the sequence space on disjoint sets. [Stable sums][STABLESUM] · [Fractional moments][STABLEMOM] · [Isometric embeddings, Theorems 1.2 and 2.3][STABLEEMB] · [Realization on the unit interval][UNITLAW]

### 2.5 Gaussian complexification

On the complexification of a real Banach space X set `Nₚ(x+iy) = ‖γ₁x+γ₂y‖ₚ/cₚ` with independent standard real Gaussians and `1 ≤ p < ∞`. Rotation invariance gives complex homogeneity. The bounds `max(‖x‖,‖y‖) ≤ Nₚ(x+iy) ≤ ‖x‖+‖y‖` give completeness. The real copy is isometric, and for X = ℝ this norm is the usual modulus. Use the existing algebraic complexification with this norm. [Complexification][CX]

For a bounded real operator T from a closed real subspace of Lᵖ(μ; X) into Lᵖ(ν; Y), with σ-finite measures, construct the bounded complex-linear extension by applying T to the two coordinates. Realize it on the Bochner spaces with the Gaussian fibre norms and prove that its norm is ‖T‖. Apply T to each real Gaussian combination and integrate, and test real functions for equality. For finite μ the two bounded real coordinate maps commute with the Bochner integral. The integral of a complexified function therefore vanishes exactly when both coordinate integrals vanish. This identifies the closed mean-zero domain. On a complex elementary tensor, expand `(a+ib)(x+iy)` into four real tensors. The real tensor identity then gives the complex tensor identity on either domain.

### 2.6 Adjoint operators on essentially bounded functions

Let both measures be σ-finite, `1 ≤ r ≤ ∞`, `q = r′`. Suppose `T : L∞(μ) → L^q(ν)` is represented under the scalar integral pairings by a bounded preadjoint `V : Lʳ(ν) → L¹(μ)`. Assume T positive when `r > 1`. For a bounded countably valued function `∑ₙ 1_(Aₙ) xₙ` with disjoint finite-measure sets, prescribe `∑ₙ (T 1_(Aₙ)) xₙ`. Prove convergence a.e., independence of the representation and the bound `‖T_X f‖_(L^q(ν; X)) ≤ ‖T‖ ‖f‖_(L∞(μ; X))`. This action extends uniquely to the whole source and has norm `‖T‖` for `X ≠ 0`.

For positive T, the partial sums of `∑ₙ T 1_(Aₙ)` are bounded by T1. When `r = 1`, bound `∑ₙ |T 1_(Aₙ)|` pointwise by testing finite sums with scalar signs or complex phases against the `L∞` operator norm. Use the preadjoint against scalar Lʳ tests to identify the image of a countable partition with its refinement. Bounded countably valued functions are dense for the essential-supremum norm. [Bochner `L∞` approximation][INFAPP]

A bounded operator on L∞ can fail to preserve countable partitions. An invariant mean on ℓ∞(ℤ) takes 1 to 1 and every singleton indicator to 0, since their common value has arbitrarily large finite sums bounded by 1. [Invariant mean on the integers](../AmenableGroups/README.md#61-the-integers)

For the convergence assertion, if `gₙ ≥ 0` and `∑gₙ ∈ L∞`, the series `∑gₙxₙ` for bounded xₙ converges absolutely a.e. Its partial sums converge against every `L¹(X*)` test by scalar dominated convergence. This gives the pairing used to compare refinements.

## Layer 3: Interpolation of Bochner spaces

### 3.1 Riesz–Thorin for Banach-valued operators

Take complex Banach spaces `X, Y` and two compatible bounded operators `Tⱼ : L^(pⱼ)(μ; X) → L^(qⱼ)(ν; Y)`, `1 ≤ pⱼ, qⱼ ≤ ∞`. Compatibility means their outputs agree a.e. on the intersection of the sources. Throughout §§3.1–3.3 take `0 < θ < 1` and `1/p_θ = (1 − θ)/p₀ + θ/p₁`, and define q_θ in the same way. Construct the operator on `L^(p_θ)` which agrees with the sum-space operator and prove the bound `M₀^(1−θ) M₁^θ` for endpoint norm bounds Mⱼ. Include equal exponents and interpolated infinity. Use the existing agreement-on-the-intersection and sum-space formulation. Its Hilbert-output theorem has finite intermediate exponents and σ-finite target measure. For finite intermediate source exponent, pair simple functions with dual-valued tests, apply three-lines and use the norming Bochner pairing, including its support-restricted infinity case. To identify the extension on an arbitrary input, split each nonzero approximation error e at its L^(p_θ) norm. The part above the threshold has lower-endpoint norm at most ‖e‖_(p_θ), and the rest has upper-endpoint norm at most that same bound. Thus convergence also holds in the endpoint sum. When both output exponents are 1, keep the bounded dual simple test constant across the strip. If both source exponents are infinity, apply log-convexity of the target norms to the common output of each input. [Existing interpolation operator][RT] · [Norming by dual pairings][DUAL]

For a σ-finite measure μ, choose an equivalent finite measure κ. Convergence in κ-measure implies convergence on each set A of finite μ-measure by Tau Ceti’s `TendstoInMeasure.mono_ac`, since `μ|_A ≪ κ`. For the converse use an increasing finite-μ-measure exhaustion Aₙ. Transfer convergence on Aₙ to `κ|_(Aₙ)` and let `κ(Aₙᶜ) → 0`. The complete finite-measure metric on L⁰ then gives the local topology for Banach-valued functions. [Change of measure][CONVAC] · [Finite control measure][FINCONTROL] · [Completeness of L⁰][L0COMP]

### 3.2 Complex interpolation of Bochner spaces

For a compatible complex Banach couple `(X₀, X₁)`, `1 ≤ p₀ ≤ p₁ ≤ ∞` with `p₀ < ∞`, construct the canonical linear isometry onto

> `[L^(p₀)(μ; X₀), L^(p₁)(μ; X₁)]_θ ≃ L^(p_θ)(μ; [X₀, X₁]_θ).`

Use the Banach sum of the fibre couple, even when the original common ambient space is merely a Hausdorff topological vector space. Embed both endpoints into L¹ + L∞ of this sum, with the upper endpoint restricted to σ-finite support at infinity. Their images agree exactly when the two fibre embeddings agree almost everywhere.

Specify the isometry on finite-measure simple functions taking values in `X₀ ∩ X₁`. Prove that these functions are dense on both sides and that their two norms agree. For density in the interpolation space, start with the intersection of the endpoint spaces. On sets of finite measure approximate by countably valued functions in the intersection of the fibres, then truncate to finite simple functions. The error tends to zero in the first endpoint norm and stays bounded in the second. The geometric-mean bound gives convergence even when the second exponent is infinity.

On disjoint cells of a finite measurable partition with positive finite masses mⱼ, averaging on each cell and extending by zero gives a contractive projection at both endpoints. Pass between weighted and unweighted finite sums by multiplying the j-th coordinate of a strip function by `mⱼ^((1−z)/p₀ + z/p₁)`. On each boundary this inserts the required endpoint weight. At θ it inserts `mⱼ^(1/p_θ)`. The inverse multiplier gives the converse inequality. Use the finite-sequence isometry of NoncommutativeIntegration §2.5. Tau Ceti’s `ofPiLp` already gives the contractive inclusion from the ℓᵖ sum of interpolation spaces. The reverse inequality for the joint ℓᵖ norm belongs to the same finite-sequence result. For a fixed Hilbert fibre on a σ-finite measure space, identify the result with Tau Ceti’s existing isometry. [Complex density][CID] · [Finite-sequence theorem][NC] · [Contractive inclusion][PILP] · [Proposed finite-product isometry][CPR] · [Fixed-fibre isometry][CI]

For a real Banach couple, choose complexifications Y₀ and Y₁ of its endpoints in the complexified sum space. Give the closure of `X₀ ∩ X₁` in `[Y₀, Y₁]_θ` the inherited norm. Equivalent choices of endpoint norms give equivalent interpolation norms by applying interpolation to the identity in both directions. For scalar real Lᵖ spaces with finite endpoint exponents, take the usual complex Lᵖ norms at both endpoints. The closure is then isometric to real `L^(p_θ)` by density of real simple functions and closedness of the real subspace.

For scalar f and g, write `a = (‖f+g‖ₚ, ‖f−g‖ₚ)` and `b = (‖f‖ₚ, ‖g‖ₚ)`. The subscripts below denote the ℓ-norms of these pairs, with `p′` conjugate to p.

| Exponent | Estimate in ℓᵖ | Mixed estimate |
| --- | --- | --- |
| `1 ≤ p ≤ 2` | `‖a‖ₚ ≤ 2^(1/p) ‖b‖ₚ` | `‖a‖_(p′) ≤ 2^(1/p′) ‖b‖ₚ` |
| `2 ≤ p < ∞` | `‖a‖ₚ ≤ 2^(1/p′) ‖b‖ₚ` | `‖a‖ₚ ≤ 2^(1/p) ‖b‖_(p′)` |

For `1 < p < 2` use Clarkson’s second inequality from BanachSpaceTheory for the mixed estimate and compare the two norms on a pair for the first estimate. At p = 1 the triangle inequality gives both. For `p ≥ 2` use the existing ℓᵖ estimate and prove the mixed estimate by duality for `(f,g) ↦ (f+g,f−g)`. [Large-exponent inequality][CLARKSONLARGE] · [Small-exponent inequality][CLARKSON]

### 3.3 Real interpolation with the second mean norm

On a compatible Banach couple use the Lions–Peetre second mean norm. Write `x = ∫₀^∞ u(t) dt/t` in the sum space with strongly measurable intersection-valued u. Take the infimum, over such representations, of the maximum of the two norms of `t^(j−θ) u(t)` in `L^(pⱼ)(dt/t; Xⱼ)`, `j = 0, 1`. Dilation of the representing function gives the same norm as the infimum of products of the two weighted norms with exponents `1−θ` and θ. For `1 ≤ p₀ ≤ p₁ ≤ ∞` with `p₀ < ∞`, truncating the representation gives density of the fibre intersection. The two weighted bounds give absolute integrability in the sum space by splitting at 1. [Lions–Peetre, Chapter I][MEAN]

The second mean is a complete norm on its finite domain. For `1 ≤ p₀ ≤ p₁ ≤ ∞`, identify that domain with the ordinary K-method space at `(θ, p_θ)`. With `M(x)` the second mean norm and `K(x)` the interpolation norm for the measure `dt/t`, prove `M(x) ≤ 12 K(x)` and `K(x) ≤ 4 max(1/θ, 1/(1−θ)) M(x)` as in Appendix C, Theorem C.3.14. These bounds include `p₀ = p₁ = ∞`. For any measure, real or complex Banach couple, and `1 ≤ p₀ < ∞`, `p₀ ≤ p₁ ≤ ∞`, prove the **isometry**

> `(L^(p₀)(μ; X₀), L^(p₁)(μ; X₁))_(θ,p₀,p₁) ≃ L^(p_θ)(μ; (X₀, X₁)_(θ,p₀,p₁)).`

Prove density of finite-measure simple functions with values in the fibre intersection on both sides. Prove the identity on disjoint finite simple functions by interchanging the two integrals and rescaling the representing function separately on each cell, then pass to the completions. Use the existing compatible couple, sum space and K-functional. [Real method][K] · [Interpolation of Banach couples][NC]

<details>
<summary>Suggested Lean statements for complex and real interpolation</summary>

The complex isometry, the real norm identity and the Fourier estimate in §7.3 use the same Bochner couple. The real isometry uses the K-method carrier with the second mean norm on both sides. [Complex method][COMPLEXMETHOD] · [Real method][K]

```lean
import Mathlib
import TauCetiRoadmap.OperatorsOnBochnerSpaces.Suggested
import TauCeti.Analysis.Normed.Interpolation.Lebesgue
import TauCeti.Analysis.Normed.Interpolation.ComplexMethod.Basic
import TauCeti.Analysis.Normed.Interpolation.RealMethod.Basic
import TauCeti.MeasureTheory.Function.Lp.Linfty.Sigma

noncomputable section
open MeasureTheory Set TauCeti TauCeti.CompatibleCouple
open scoped ENNReal NNReal

namespace TauCetiRoadmap.OperatorsOnBochnerSpaces

variable {S 𝕜 X₀ X₁ V : Type*} [MeasurableSpace S] {μ : Measure S} [RCLike 𝕜]
  [NormedAddCommGroup X₀] [NormedAddCommGroup X₁]
  [AddCommGroup V] [TopologicalSpace V] [IsTopologicalAddGroup V] [T2Space V]
  {p₀ p₁ p : ℝ≥0∞} [Fact (1 ≤ p₀)] [Fact (1 ≤ p₁)] [Fact (1 ≤ p)]

/-- Only the infinite endpoint needs a restriction on its support. -/
def upperEndpoint (𝕜 X : Type*) [RCLike 𝕜] [NormedAddCommGroup X] [NormedSpace 𝕜 X]
    (p : ℝ≥0∞) (μ : Measure S) : Submodule 𝕜 (Lp X p μ) :=
  if h : p = ⊤ then (by subst p; exact linftySigma 𝕜 X μ) else ⊤

instance upperEndpoint_complete [NormedSpace 𝕜 X₁] [CompleteSpace X₁] :
    CompleteSpace (upperEndpoint 𝕜 X₁ p₁ μ) := by
  apply IsComplete.completeSpace_coe
  apply IsClosed.isComplete
  unfold upperEndpoint
  split
  · next h => subst p₁; exact TauCeti.isClosed_linftySigma
  · exact isClosed_univ

section Couple
variable [NormedSpace 𝕜 X₀] [NormedSpace 𝕜 X₁] [Module 𝕜 V] [ContinuousSMul 𝕜 V]

private theorem compLp_injective_of_injective {F G : Type*} [NormedAddCommGroup F]
    [NormedAddCommGroup G] [NormedSpace 𝕜 F] [NormedSpace 𝕜 G] (i : F →L[𝕜] G)
    (hi : Function.Injective i) : Function.Injective (i.compLpL p₀ μ) := by
  intro f g h
  have he : (i.compLp f : S → G) =ᵐ[μ] i.compLp g := by
    change i.compLp f = i.compLp g at h
    rw [h]
  apply Lp.ext
  filter_upwards [i.coeFn_compLp f, i.coeFn_compLp g, he] with s hf hg hs
  exact hi (hf.symm.trans (hs.trans hg))

/-- Both endpoint functions take values in the canonical Banach sum of the fibre couple. -/
def bochnerCouple (C : CompatibleCouple 𝕜 X₀ X₁ V) (p₀ p₁ : ℝ≥0∞)
    [Fact (1 ≤ p₀)] [Fact (1 ≤ p₁)] (μ : Measure S) :
    CompatibleCouple 𝕜 (Lp X₀ p₀ μ) (upperEndpoint 𝕜 X₁ p₁ μ) (L1AddLinfty 𝕜 C.SumSpace μ) where
  embed₀ := L1AddLinfty.ofLp.comp (C.fstToSum.compLpL p₀ μ)
  embed₁ := L1AddLinfty.ofLp.comp ((C.sndToSum.compLpL p₁ μ).comp (upperEndpoint 𝕜 X₁ p₁ μ).subtypeL)
  embed₀_injective := by
    intro f g h
    exact compLp_injective_of_injective (μ := μ) (p₀ := p₀) C.fstToSum C.fstToSum_injective
      (L1AddLinfty.ofLp_injective (𝕜 := 𝕜) (p := p₀) h)
  embed₁_injective := by
    intro f g h
    apply Subtype.ext
    exact compLp_injective_of_injective (μ := μ) (p₀ := p₁) C.sndToSum C.sndToSum_injective
      (L1AddLinfty.ofLp_injective (𝕜 := 𝕜) (p := p₁) h)

omit [ContinuousSMul 𝕜 V] in
theorem bochnerCouple_agreement (C : CompatibleCouple 𝕜 X₀ X₁ V)
    (f : Lp X₀ p₀ μ) (g : upperEndpoint 𝕜 X₁ p₁ μ) :
    (bochnerCouple C p₀ p₁ μ).embed₀ f = (bochnerCouple C p₀ p₁ μ).embed₁ g ↔
      ∀ᵐ s ∂μ, C.embed₀ (f s) = C.embed₁ (g.1 s) := by
  change L1AddLinfty.ofLp (𝕜 := 𝕜) (C.fstToSum.compLp f) = L1AddLinfty.ofLp (C.sndToSum.compLp g.1) ↔ _
  rw [L1AddLinfty.ofLp_eq_ofLp_iff]
  apply Filter.eventually_congr
  filter_upwards [C.fstToSum.coeFn_compLp f, C.sndToSum.coeFn_compLp g.1] with s h₀ h₁
  rw [h₀, h₁]
  constructor
  · intro h
    simpa only [C.sumSpaceEmbed_fstToSum, C.sumSpaceEmbed_sndToSum] using congrArg C.sumSpaceEmbed h
  · intro h
    apply C.sumSpaceEmbed_injective
    simpa only [C.sumSpaceEmbed_fstToSum, C.sumSpaceEmbed_sndToSum] using h

end Couple

/-- §3.2. The canonical isometry agrees with pointwise inclusion of the fibre intersection. -/
theorem complexMethod_bochner [NormedSpace ℂ X₀] [NormedSpace ℂ X₁] [Module ℂ V] [ContinuousSMul ℂ V]
    [CompleteSpace X₀] [CompleteSpace X₁] (C : CompatibleCouple ℂ X₀ X₁ V) {θ : ℝ} (hθ : θ ∈ Ioo 0 1) (h₀ : p₀ ≠ ⊤) (hle : p₀ ≤ p₁)
    (hp : (p⁻¹).toReal = (1 - θ) * (p₀⁻¹).toReal + θ * (p₁⁻¹).toReal) :
    let D := bochnerCouple C p₀ p₁ μ
    ∃ e : D.ComplexMethodSpace θ ≃ₗᵢ[ℂ] Lp (C.ComplexMethodSpace θ) p μ,
      (∀ (u : D.inter) (v : S → C.inter),
        (∀ᵐ s ∂μ, (D.interFst u) s = C.interFst (v s) ∧ (D.interSnd u).1 s = C.interSnd (v s)) →
        ∀ᵐ s ∂μ, (e (ComplexMethodSpace.ofInter θ u)) s = ComplexMethodSpace.ofInter θ (v s)) ∧
      Dense {z : D.ComplexMethodSpace θ | ∃ (u : D.inter) (v : SimpleFunc S C.inter),
        μ (Function.support (v : S → C.inter)) < ⊤ ∧
        (∀ᵐ s ∂μ, (D.interFst u) s = C.interFst (v s) ∧ (D.interSnd u).1 s = C.interSnd (v s)) ∧
        ComplexMethodSpace.ofInter θ u = z} := by
  sorry

/-- With the usual complex Lᵖ endpoint norms, the closure of the real intersection
is the isometric real copy of the intermediate Lebesgue space. -/
theorem complexMethod_real_lebesgue {θ : ℝ} (hθ : θ ∈ Ioo 0 1)
    (h₀ : p₀ ≠ ⊤) (h₁ : p₁ ≠ ⊤)
    (hp : (p⁻¹).toReal = (1-θ) * (p₀⁻¹).toReal + θ * (p₁⁻¹).toReal) :
    let D := lebesgue ℂ ℂ μ p₀ p₁
    let V := {z : D.ComplexMethodSpace θ | ∃ v : D.inter, ComplexMethodSpace.ofInter θ v = z ∧
      ∀ᵐ s ∂μ, ((D.interFst v) s).im = 0}
    ∃ e : D.ComplexMethodSpace θ ≃ₗᵢ[ℂ] Lp ℂ p μ,
      (∀ v : D.inter, ∀ᵐ s ∂μ, (e (ComplexMethodSpace.ofInter θ v)) s = (D.interFst v) s) ∧
      e '' closure V = Set.range (Complex.ofRealCLM.compLp (p := p) (μ := μ)) := by
  sorry

/-- Finite-measure restriction preserves the interpolation norm of a supported
intersection element. Every endpoint intersection has a strongly measurable fibre representative. -/
theorem complexMethod_restrict_support [NormedSpace ℂ X₀] [NormedSpace ℂ X₁]
    [Module ℂ V] [ContinuousSMul ℂ V] [CompleteSpace X₀] [CompleteSpace X₁]
    (C : CompatibleCouple ℂ X₀ X₁ V) {θ : ℝ} (hθ : θ ∈ Ioo 0 1) (h₀ : p₀ ≠ ⊤)
    (hle : p₀ ≤ p₁) (A : Set S) (hA : MeasurableSet A) (hfin : μ A < ⊤) :
    let D := bochnerCouple C p₀ p₁ μ
    let D' := bochnerCouple C p₀ p₁ (μ.restrict A)
    (∀ u : D.inter, ∃ v : S → C.inter, StronglyMeasurable v ∧
      ∀ᵐ s ∂μ, (D.interFst u) s = C.interFst (v s) ∧ (D.interSnd u).1 s = C.interSnd (v s)) ∧
    ∀ (u : D.inter) (u' : D'.inter),
      (∀ᵐ s ∂μ, s ∉ A → (D.interFst u) s = 0) →
      (∀ᵐ s ∂μ.restrict A, (D.interFst u) s = (D'.interFst u') s) →
      ‖ComplexMethodSpace.ofInter θ u‖ = ‖ComplexMethodSpace.ofInter θ u'‖ := by
  sorry

variable [NormedSpace 𝕜 X₀] [NormedSpace 𝕜 X₁] [Module 𝕜 V] [ContinuousSMul 𝕜 V]

/-- Infimum over all representations by an integral in the sum space. -/
def meanInf [CompleteSpace X₀] [CompleteSpace X₁] (C : CompatibleCouple 𝕜 X₀ X₁ V) (θ : ℝ) (p₀ p₁ : ℝ≥0∞)
    (combine : ℝ≥0∞ → ℝ≥0∞ → ℝ≥0∞) (x : C.SumSpace) : ℝ≥0∞ :=
  letI := NormedSpace.restrictScalars ℝ 𝕜 C.SumSpace
  let dt := TauCeti.multHaar
  let w₀ := fun (u : ℝ → C.inter) (t : ℝ) => ((t ^ (-θ) : ℝ) : 𝕜) • C.interFst (u t)
  let w₁ := fun (u : ℝ → C.inter) (t : ℝ) => ((t ^ (1 - θ) : ℝ) : 𝕜) • C.interSnd (u t)
  ⨅ (u : ℝ → C.inter) (_ : AEStronglyMeasurable u dt)
    (_ : MemLp (w₀ u) p₀ dt) (_ : MemLp (w₁ u) p₁ dt)
    (_ : Integrable (fun t => C.fstToSum (C.interFst (u t))) dt)
    (_ : (∫ t, C.fstToSum (C.interFst (u t)) ∂dt) = x),
      combine (eLpNorm (w₀ u) p₀ dt) (eLpNorm (w₁ u) p₁ dt)

variable [CompleteSpace X₀] [CompleteSpace X₁]

/-- The Lions–Peetre second mean norm. -/
def secondMean (C : CompatibleCouple 𝕜 X₀ X₁ V) (θ : ℝ) (p₀ p₁ : ℝ≥0∞) (x : C.SumSpace) : ℝ≥0∞ :=
  meanInf C θ p₀ p₁ max x

/-- Dilation of a representation balances the two weighted norms. -/
theorem secondMean_product (C : CompatibleCouple 𝕜 X₀ X₁ V) {θ : ℝ} (hθ : θ ∈ Ioo 0 1)
    (x : C.SumSpace) :
    secondMean C θ p₀ p₁ x = meanInf C θ p₀ p₁ (fun a b => a ^ (1 - θ) * b ^ θ) x := by
  sorry

/-- AiB I, C.3.14. The domain and the uniform comparison include two infinite endpoints. -/
theorem secondMean_equiv_K (C : CompatibleCouple 𝕜 X₀ X₁ V) {θ : ℝ} (hθ : θ ∈ Ioo 0 1)
    (hle : p₀ ≤ p₁)
    (hp : (p⁻¹).toReal = (1 - θ) * (p₀⁻¹).toReal + θ * (p₁⁻¹).toReal) :
    (∀ x : C.SumSpace, secondMean C θ p₀ p₁ x < ⊤ ↔
      ∃ u : C.KMethodSpace θ p, KMethodSpace.toSum u = x) ∧
    ∀ u : C.KMethodSpace θ p,
      secondMean C θ p₀ p₁ (KMethodSpace.toSum u) ≤ 12 * ‖u‖ₑ ∧
      ‖u‖ₑ ≤ ENNReal.ofReal (4 * max θ⁻¹ (1 - θ)⁻¹) * secondMean C θ p₀ p₁ (KMethodSpace.toSum u) := by
  sorry

/-- The second mean is a norm on the common finite domain. The comparison gives completeness. -/
theorem secondMean_isNorm (C : CompatibleCouple 𝕜 X₀ X₁ V) {θ : ℝ} (hθ : θ ∈ Ioo 0 1)
    (hle : p₀ ≤ p₁)
    (hp : (p⁻¹).toReal = (1 - θ) * (p₀⁻¹).toReal + θ * (p₁⁻¹).toReal) :
    ∃ N : AddGroupNorm (C.KMethodSpace θ p),
      (∀ (c : 𝕜) u, N (c • u) = ‖c‖ * N u) ∧
      (∀ u, ENNReal.ofReal (N u) = secondMean C θ p₀ p₁ (KMethodSpace.toSum u)) ∧
      @CompleteSpace (C.KMethodSpace θ p) N.toNormedAddCommGroup.toMetricSpace.toPseudoMetricSpace.toUniformSpace := by
  sorry

/-- AiB I, C.3.12. The endpoint intersection is dense for the second mean norm. -/
theorem secondMean_inter_dense (C : CompatibleCouple 𝕜 X₀ X₁ V) {θ : ℝ} (hθ : θ ∈ Ioo 0 1)
    (h₀ : p₀ ≠ ⊤) (hle : p₀ ≤ p₁) :
    ∀ x : C.SumSpace, secondMean C θ p₀ p₁ x < ⊤ → ∀ ε : ℝ≥0, 0 < ε →
      ∃ v : C.inter, secondMean C θ p₀ p₁ (x - C.fstToSum (C.interFst v)) < ε := by
  sorry

/-- §3.3. Use the K-method carriers with their equivalent norms. The final
identity gives the isometry for the specified second mean norms. -/
theorem secondMean_bochner (C : CompatibleCouple 𝕜 X₀ X₁ V)
     {θ : ℝ} (hθ : θ ∈ Ioo 0 1) (h₀ : p₀ ≠ ⊤) (hle : p₀ ≤ p₁)
    (hp : (p⁻¹).toReal = (1 - θ) * (p₀⁻¹).toReal + θ * (p₁⁻¹).toReal) :
    let D := bochnerCouple C p₀ p₁ μ
    ∃ e : D.KMethodSpace θ p ≃L[𝕜] Lp (C.KMethodSpace θ p) p μ,
      (∀ (u : D.inter) (v : S → C.inter),
        (∀ᵐ s ∂μ, (D.interFst u) s = C.interFst (v s) ∧ (D.interSnd u).1 s = C.interSnd (v s)) →
        ∀ᵐ s ∂μ, (e (KMethodSpace.ofInter θ p hθ u)) s = KMethodSpace.ofInter θ p hθ (v s)) ∧
      Dense {z : D.KMethodSpace θ p | ∃ (u : D.inter) (v : SimpleFunc S C.inter),
        μ (Function.support (v : S → C.inter)) < ⊤ ∧
        (∀ᵐ s ∂μ, (D.interFst u) s = C.interFst (v s) ∧ (D.interSnd u).1 s = C.interSnd (v s)) ∧
        KMethodSpace.ofInter θ p hθ u = z} ∧
      ∀ u, secondMean D θ p₀ p₁ (KMethodSpace.toSum u) =
        eLpNorm (fun s => secondMean C θ p₀ p₁ (KMethodSpace.toSum ((e u) s))) p μ := by
  sorry

open scoped FourierTransform

/-- Fourier type of the complex and second mean interpolation spaces, on their common dense core. -/
theorem fourier_interpolation_core [NormedSpace ℂ X₀] [NormedSpace ℂ X₁] [Module ℂ V]
    [ContinuousSMul ℂ V] (C : CompatibleCouple ℂ X₀ X₁ V) {d : ℕ} (hd : 0 < d)
    {θ : ℝ} (hθ : θ ∈ Ioo 0 1) (h₀ : p₀ ≤ 2) (h₁ : p₁ ≤ 2)
    {q₀ q₁ q : ℝ≥0∞} (h₀' : p₀⁻¹ + q₀⁻¹ = 1) (h₁' : p₁⁻¹ + q₁⁻¹ = 1)
    (hp : (p⁻¹).toReal = (1-θ) * (p₀⁻¹).toReal + θ * (p₁⁻¹).toReal)
    (hq : p⁻¹ + q⁻¹ = 1) (A₀ A₁ : ℝ≥0)
    (H₀ : ∀ f : EuclideanSpace ℝ (Fin d) → X₀, Integrable f → MemLp f p₀ volume →
      eLpNorm (𝓕 f) q₀ volume ≤ A₀ * eLpNorm f p₀ volume)
    (H₁ : ∀ f : EuclideanSpace ℝ (Fin d) → X₁, Integrable f → MemLp f p₁ volume →
      eLpNorm (𝓕 f) q₁ volume ≤ A₁ * eLpNorm f p₁ volume)
    (u : SimpleFunc (EuclideanSpace ℝ (Fin d)) C.inter)
    (hu : volume (Function.support (u : EuclideanSpace ℝ (Fin d) → C.inter)) < ⊤) :
    let w := 𝓕 (u : EuclideanSpace ℝ (Fin d) → C.inter)
    let bound := fun N : C.inter → ℝ≥0∞ =>
      eLpNorm (fun t => N (w t)) q volume ≤
        (A₀ : ℝ≥0∞) ^ (1-θ) * (A₁ : ℝ≥0∞) ^ θ * eLpNorm (fun t => N (u t)) p volume
    bound (fun v => ‖ComplexMethodSpace.ofInter θ v‖ₑ) ∧
      bound (fun v => secondMean C θ p₀ p₁ (C.fstToSum (C.interFst v))) := by
  sorry

/-- Fourier operators on both completed interpolation spaces, with their geometric-mean bound. -/
theorem fourierBound_interpolation {X₀ X₁ V : Type*} [NormedAddCommGroup X₀] [NormedAddCommGroup X₁]
    [NormedSpace ℂ X₀] [NormedSpace ℂ X₁] [CompleteSpace X₀] [CompleteSpace X₁]
    [AddCommGroup V] [TopologicalSpace V] [IsTopologicalAddGroup V] [T2Space V]
    [Module ℂ V] [ContinuousSMul ℂ V] (C : CompatibleCouple ℂ X₀ X₁ V)
    {d : ℕ} (hd : 0 < d) {θ : ℝ} (hθ : θ ∈ Ioo 0 1)
    {p₀ p₁ p q₀ q₁ q : ℝ≥0∞}
    [Fact (1 ≤ p₀)] [Fact (1 ≤ p₁)] [Fact (1 ≤ p)]
    [Fact (1 ≤ q₀)] [Fact (1 ≤ q₁)] [Fact (1 ≤ q)]
    (h₀ : p₀ ≤ 2) (h₁ : p₁ ≤ 2) (hq₀ : p₀⁻¹ + q₀⁻¹ = 1) (hq₁ : p₁⁻¹ + q₁⁻¹ = 1)
    (hp : (p⁻¹).toReal = (1-θ) * (p₀⁻¹).toReal + θ * (p₁⁻¹).toReal)
    (hq : p⁻¹ + q⁻¹ = 1) (A₀ A₁ : ℝ≥0)
    (H₀ : FourierBound X₀ d p₀ q₀ A₀) (H₁ : FourierBound X₁ d p₁ q₁ A₁) :
    let A := A₀ ^ (1-θ) * A₁ ^ θ
    let m : Measure (Euclid d) := volume
    let K := C.KMethodSpace θ p
    FourierBound (C.ComplexMethodSpace θ) d p q A ∧
      ∃ U : Lp K p m →L[ℂ] Lp K q m,
        (∀ f : Lp K p m, Integrable (f : Euclid d → K) m →
          (U f : Euclid d → K) =ᵐ[m] 𝓕 (f : Euclid d → K)) ∧
        ∀ f : Lp K p m,
          let N := fun v : K => secondMean C θ p₀ p₁ (KMethodSpace.toSum v)
          eLpNorm (fun t => N (U f t)) q m ≤ A * eLpNorm (fun t => N (f t)) p m := by
  sorry

end TauCetiRoadmap.OperatorsOnBochnerSpaces
```

</details>

## Layer 4: Weak-type interpolation and maximal estimates

### 4.1 Quantitative Marcinkiewicz interpolation

Strengthen Tau Ceti’s diagonal Marcinkiewicz estimates for `0 < s < p < r ≤ ∞`. The library already treats vector-valued inputs with finite endpoints and with endpoints `(1, ∞)`. Write `R_λ f` for the existing radial retraction applied pointwise at radius `λ > 0`. Its norm is `min(‖f‖, λ)` and the remainder has norm `(‖f‖ − λ)₊`. On Lᵖ this is the existing retraction of equivalence classes. [Finite endpoints][MARC] · [Infinite endpoint][MARCINF] · [Radial retraction and its norm identities][RADIAL] · [Retraction on Lᵖ][LPRADIAL]

Prove the layer-cake identities for strong Lᵖ input and the moment bounds for weak Lᵖ input, with coefficients

> `a_(s,p) = Γ(s+1) Γ(p−s) / Γ(p),   b_(r,p) = r/(r−p) for r < ∞.`

For weak input the s-moment of the remainder is at most `a_(s,p) λ^(s−p) ‖f‖_(p,∞)ᵖ` and the r-moment of the projection is at most `b_(r,p) λ^(r−p) ‖f‖_(p,∞)ᵖ`. For strong input integrate the two moments against `p λ^(p−s−1) dλ` and `p λ^(p−r−1) dλ` to obtain `a_(s,p) ‖f‖ₚᵖ` and `b_(r,p) ‖f‖ₚᵖ`. At `r = ∞` use the pointwise bound λ on the projection.

Let `T : Lˢ(μ; X) + Lʳ(μ; X) → L⁰(ν; Y)` be subadditive in norm a.e., with endpoint weak-type bounds `Aₛ, Aᵣ` and the essential-supremum bound when `r = ∞`. Every weak Lᵖ input lies in the domain since `f − R₁f ∈ Lˢ` and `R₁f ∈ Lʳ`. When `r = ∞`, the clipped function is bounded and its finite `(p + 1)`-moment gives the required σ-finite support. Apply the existing superlevel-set estimate to the images of `R_(αt) f` and `f − R_(αt) f` at each height `t > 0`. Integrate the resulting bound for strong Lᵖ input. For weak Lᵖ input take the supremum of `tᵖ ν{‖Tf‖ > t}` and use the distribution formula for Tau Ceti’s Lorentz norm. [Superlevel sets][MARCSPLIT] · [Weak Lᵖ norm][WEAKLP] · [Layer cake][LAYERCAKE]

For arbitrary measures and real or complex Banach fibres, the `Lᵖ → Lᵖ` and `L^(p,∞) → L^(p,∞)` bounds have the same coefficient. With `1/p = (1 − θ)/s + θ/r`, its p-th power is bounded by

> `inf_(α > 0) [a_(s,p) (Aₛ/(1−θ))ˢ α^(s−p) + b_(r,p) (Aᵣ/θ)ʳ α^(r−p)]   (r < ∞).`

The substitution `u = t/(1+t)` converts the beta integral on `(0,1)` to its positive half-line form. For a qualitative interpolation estimate, the hard split at `‖f‖ = λ` uses the same superlevel inequality. [Beta integral][BETA] · [Marcinkiewicz estimates][MARC]

At `r = ∞` this bound is `a_(s,p) (Aₛ/(1−θ))ˢ (A_∞/θ)^(p−s)`, also when an endpoint bound vanishes. In particular, at `s = 1`, `r = ∞` both norm bounds have factor `p′ A₁^(1/p) A_∞^(1/p′)`. The function `t ↦ t^(−1/p)` on `(0, ∞)` has weak norm one and infinite strong norm, so the weak estimate applies to it. [Weak power function][WEAKPOWER]

### 4.2 Weighted maximal estimates and convergence on a dense subspace

Use the existing uncentred maximal function M of the scalar norm. For a finite family of balls choose disjoint balls by decreasing radius. Each original ball lies in a single triple of a chosen ball. Mathlib’s selection theorem for arbitrary bounded families gives every dilation factor strictly larger than three. [Vitali selection for open balls][VITALIBALL]

For a measurable weight w ≥ 0 prove

> `t ∫_{Mf>t} w ≤ 3^d ∫ ‖f‖ Mw` for t > 0, and `‖Mf‖_(Lᵖ(w)) ≤ 3^(d/p) p′ ‖f‖_(Lᵖ(Mw))` for 1 < p < ∞.

On a compact subset of the superlevel set, apply the triple cover to witnessing balls. The average of w over a triple is bounded by Mw everywhere on the original ball. For general w, first apply the weak estimate to min(w,n) on a bounded ball and pass up to w by monotone convergence. For w nonzero on a set of positive measure the maximal weight Mw is positive everywhere. This gives the weighted L∞ bound with constant one. The zero weight case is immediate. Interpolate this endpoint with the weak (1,1) estimate using §4.1 to obtain the displayed constant. Tau Ceti’s centred weighted estimate uses fivefold ball dilations. For the uncentred operator the finite triple cover gives the stated constant. Recover the unweighted bounds with w = 1. [Centred weighted estimate][MARCMAX] · [Uncentred maximal function][MAX] · [Layer cake][LAYERCAKE]

For a countable directed family of real or complex linear maps from a normed space to a.e. classes of strongly measurable functions, a weak-Lᵖ bound on the pointwise limsup of the norms and a.e. convergence on a dense linear subspace give a unique bounded linear limit into weak Lᵖ and convergence a.e. on the entire space. Estimate the tail oscillation of an input by twice the limsup for its difference from a dense approximant. Let the approximation error tend to zero in the weak distribution bound. This includes sequences and joint divergence in two indices.

## Layer 5: Convolution and smooth approximation

### 5.1 Approximate identities at Lebesgue points

For `f ∈ L¹_loc(ℝᵈ; X)` and `φ ∈ L¹(ℝᵈ)` put `φ_ε(y) = ε^(−d) φ(y/ε)`. At every Lebesgue point x of the chosen representative, prove `(φ_ε ∗ f)(x) → (∫ φ) f(x)` if φ is bounded and compactly supported. Apply Mathlib’s shrinking-set average lemma to the positive and negative parts of the real and imaginary components, normalizing those of positive mass. [Pointwise approximation by averages][AVG]

The same convergence holds if `|φ| ≤ Φ` a.e. for an integrable, nonnegative, radially decreasing Φ and `Mf(x) < ∞`. Here M is the uncentred maximal operator applied to `‖f‖`. In `Suggested.lean`, `BallAverageBound f x A` is equivalent to `TauCeti.uncenteredMaximalFunction volume f x ≤ A`. Use the two supremum inequalities and multiply or divide by the positive finite volume of each open ball of positive radius containing x. [Uncentred maximal function][MAX]

For cubes of half-side r and any orientation, the concentric balls of radii r and √d r give the dimensional comparison of maximal functions. A ball or cube containing x lies in the copy of twice its radius or side length centred at x.

For arbitrary integrable φ and `1 ≤ p < ∞`, BochnerSpaces §5.2 gives `φ_ε ∗ f → (∫ φ) f` in Lᵖ. [Lᵖ mollification][BMOLL]

For locally integrable f, Mathlib’s differentiation theorem with `K = 1` gives the Lebesgue point property a.e. for moving closed balls. Euclidean spheres have measure zero, so it also holds for open balls. At a prescribed Lebesgue point x with value v, if `dist(c,x) ≤ r`, then `B(c,r) ⊆ B(x,2r)`. The mean of `‖f−v‖` on the first ball is at most `2^d` times its mean on the second. As r tends to zero, the mean oscillation on the moving ball tends to zero and the vector averages tend to v. [Lebesgue differentiation for moving balls][LEBDIFF]

For such a majorant prove, at **every** `x ∈ ℝᵈ`, the extended nonnegative integral bound

> `sup_(ε > 0) ∫_(ℝᵈ) |φ_ε(y)| ‖f(x−y)‖ dy ≤ ‖Φ‖₁ Mf(x).`

This bounds the norms of the convolutions and gives absolute integrability wherever `Mf(x) < ∞`. Express integration against Φ as a positive mixture of integrals over centred balls, up to their null boundaries. Testing with 1 gives the mass of Φ. Testing with `y ↦ ‖f(x−εy)−f(x)‖` gives the weighted oscillation estimate. At a Lebesgue point, on each shrinking ball the average of `‖f − f(x)‖` tends to zero, and `Mf(x) + ‖f(x)‖` bounds these averages. For `f ∈ Lᵖ`, `1 ≤ p ≤ ∞`, prove `Mf(x) < ∞` at every Lebesgue point using small-ball averages and the global Lᵖ bound on large balls. [Uncentred maximal function][MAX] · [Bochner approximate identities][APP]

### 5.2 Schwartz regularization of tempered distributions

For a continuous linear map `u : 𝓢(ℝᵈ) → X` and a scalar Schwartz function g, define `(g ∗ u)(x) = u(y ↦ g(x−y))`. Prove smoothness and the identity `∂ᵅ(g ∗ u)(x) = u(y ↦ (∂ᵅg)(x−y))`. Differentiation is in x. Taking the derivative in y of the reflected test instead contributes `(−1)^|α|`. Prove a polynomial bound in x for each derivative. Estimate translated Schwartz seminorms against the finitely many seminorms controlling u. Use a compactly supported smooth approximate identity followed by a smooth cutoff tending to one to construct a **single sequence** `fₙ ∈ C∞_c(ℝᵈ; X)` with `∫ fₙφ → u(φ)` in X for every scalar Schwartz test φ. Verify convergence of the corresponding smoothed, cutoff tests in the Schwartz topology. Identify its regular distribution by proving `∫ φ(x) (g ∗ u)(x) dx = u(ǧ ∗ φ)` for every Schwartz test φ, where `ǧ(y) = g(−y)`. Use Mathlib’s `SchwartzMap.convolution` on the right and `Function.HasTemperateGrowth.toTemperedDistribution` on the left. [Tempered distributions][TD] · [Test-function regularization][REG] · [Proposed Mathlib interface for locally integrable functions of polynomial growth][MPR]

Mathlib’s Schwartz seminorms give the topology. In Euclidean coordinates, `|xᵅ| ≤ (1+‖x‖)^|α|` and `(1+‖x‖)^N ≤ C_(d,N)(1+∑ⱼ |xⱼ|^N)` identify the monomial weights. The coordinate partials span the constant-coefficient derivatives of each order. Transposing an operator acts on distributions by precomposition with the test function operator, so it commutes with tensoring by a fixed vector. [Schwartz topology][SCHTOP] · [Schwartz maps in Lᵖ][SCHLP]

### 5.3 The inverse Fourier image of L¹

When f and its transform are integrable, extend Mathlib’s inversion formula from points of continuity to every prescribed Lebesgue value of f. Mathlib’s Gaussian regularizations converge to the inverse transform at every x. By §5.1 the same regularizations converge to the prescribed value at a Lebesgue point. [Gaussian regularization and Fourier inversion][GAUSSINV]

Give the inverse Fourier image of Bochner L¹ the norm of its L¹ datum. Injectivity identifies its elements with unique L¹ data, and inversion gives agreement with the integral transform on their common domain. For a bounded complex bilinear map B and Bochner-integrable u and v, the convolution of u with the inverse transform of v is the inverse transform of `ξ ↦ B(𝓕u(ξ), v(ξ))`. The datum is integrable by the L¹ to L∞ bound. At x, apply Mathlib’s bilinear Fourier pairing to `y ↦ u(y+x)` and v. Translation contributes `exp(2πi x·ξ)` on the Fourier side. Changing variables on the other side gives `∫ B(u(y), 𝓕⁻v(x−y)) dy`. [Injectivity on L¹][FTINJ] · [Bilinear Fourier pairing][FTPAIR] · [Fourier transform of a translate][FTTRANSLATE]

For `1 ≤ p < ∞` prove joint density in `Lᵖ ∩ 𝓕⁻¹(L¹)`, using both the Lᵖ error and the L¹ error of the Fourier data. Compactly supported smooth tests and inverse transforms of such tests are each dense, and hence so are Schwartz functions. Multiplication by a large smooth cutoff and convolution with an approximate identity control the two norms. In ordinary Bochner Lᵖ, Mathlib gives density of smooth compactly supported functions for every `1 ≤ p < ∞`. Tau Ceti’s `TestFunction.denseRange_toLp` on `ℝᵈ ∖ {0}` gives tests supported away from zero for the same exponents, since the omitted singleton is null. Inverse transforms of tests supported away from zero are jointly dense for `1 < p < ∞`. Removing a shrinking frequency neighbourhood amounts to subtracting a broad convolution kernel. Its Lᵖ norm tends to zero first on L¹ ∩ Lᵖ by dilation, then on Lᵖ by density, and its Fourier-data error vanishes by dominated convergence. At p = 1 each inverse transform in this last class has integral zero and the integral is continuous. For spatial tests vanishing near zero, the value at zero is bounded by the Fourier-data norm, so they cannot approximate a Gaussian in the joint norm at any p. [Smooth density in Lᵖ][SMOOTHDENSE] · [Density of test functions on open sets][TESTLP]

### 5.4 Approximation in graph norms

Let `A₁, …, Aₘ` be scalar constant-coefficient differential operators and `1 ≤ p < ∞`. If f and its distributional `Aᵢ f` all lie in `Lᵖ(ℝᵈ; X)`, construct one sequence `fₙ ∈ C∞_c(ℝᵈ; X)` converging to f in Lᵖ and with `Aᵢ fₙ → Aᵢ f` in Lᵖ for every i. For the full first derivative, apply Tau Ceti’s graph density theorem at `0071c048`. Its version at `2fd255d9` assumes a finite-dimensional fibre. For a general family, mollify f. Tau Ceti gives the first directional integration-by-parts identity under convolution for every real Banach fibre. For `Aᵢ`, transfer its derivatives to the translated scalar kernel by the distributional identity for `Aᵢ f`. For each fixed mollification all its ordinary derivatives are in Lᵖ, so a large cutoff controls every term of the product rule. The family of all partial derivatives through order k gives whole-space smooth density in §6.1. [Banach-fibre graph density][GRAPHDEN] · [Finite-dimensional version][GRAPHDENPIN] · [Weak derivatives under convolution][WEAKCONV] · [Scalar density][WDEN] · [Bochner mollification][APP]

## Layer 6: Weak derivatives and Sobolev spaces

### 6.1 Global Sobolev spaces on open sets

On an open `D ⊆ ℝᵈ`, for a single multi-index α and `f, g ∈ L¹_loc(D; X)`, define `g = ∂ᵅf` weakly by `∫_D gφ = (−1)^|α| ∫_D f ∂ᵅφ` for all scalar `φ ∈ C∞_c(D)`. Two candidates agree a.e. by subtracting their test identities and applying Mathlib’s fundamental lemma on D to their difference. Its finite-dimensional hypothesis is on the domain ℝᵈ, and the difference takes values in X. On the whole space Tau Ceti already identifies a first weak directional derivative with a tempered derivative for complex Banach fibres and for real scalar functions. For real Banach fibres and derivatives of arbitrary order, prove that for `f, g ∈ Lᵖ` the identity against compactly supported smooth tests is equivalent to the identity against all Schwartz tests. This covers a single derivative of any order without assuming that all intermediate derivatives exist. Approximate a Schwartz test by compactly supported cutoffs in the Schwartz topology. [First-order tempered derivatives][WEAKTD] · [Fundamental lemma for test integrals][FUND]

Form the global Banach-valued `W^(k,p)(D; X)` for `k ∈ ℕ` and `1 ≤ p ≤ ∞`. Start from `Lᵖ(D; X)` and iterate `TauCeti.WeakDerivStep` on the highest derivative, using the restricted Lebesgue measure. Prove that membership is equivalent to having Lᵖ weak derivatives for every `|α| ≤ k`. At every order, identify each equivalence class with its unique graph representative. Index coordinate derivatives by nondecreasing lists of coordinate indices so that each multi-index occurs once, including the empty list for the function itself. Give the graph the scalar field of X. Its inclusion in Lᵖ and its coordinate derivative maps are linear over that field, although differentiation uses real directions. Prove that these maps give the weak partial derivatives and that the sum of their Lᵖ norms is equivalent to the graph norm. The coordinate map has closed range in the finite product of Lᵖ spaces. The finite p-sum of coordinate norms is equivalent to their sum. For scalar p = 2, pull back the product L² inner product to obtain the complete Hilbert norm given by the square sum. Use existing graph completeness. Identify order zero with Lᵖ and the real-valued space with `TauCeti.Wkp` up to the prescribed norm equivalence. For complex scalar functions take real and imaginary parts. A function lies in the local class precisely when its restriction lies in `W^(k,p)(U; X)` for every open `U ⋐ D`. [Closed graph step][GRAPH] · [Scalar Sobolev spaces][WKP] · [Local classes][SM] · [Proposed Euclidean local Sobolev classes][SOBPR]

If all first weak partials vanish on a connected open D, the coordinate basis gives zero weak Fréchet derivative. Tau Ceti’s connected-domain theorem gives `f = c` a.e. on D for every Banach fibre X. [Weak derivatives on a basis][WEAKBASIS] · [Zero weak derivative][ZEROGRAD]

### 6.2 Difference quotients and the Radon–Nikodým property

For locally absolutely continuous curves, use the finite disjoint selection for uncentred intervals. In Mathlib’s Vitali theorem, index a closed interval also by a point it contains. The ball centred at that point with twice the interval radius contains it, with a uniform ratio of lengths. Truncate the countable disjoint selection using finiteness of the measure and discard the endpoints. [Vitali covering theorem](https://leanprover-community.github.io/mathlib4_docs/Mathlib/MeasureTheory/Covering/Vitali.html#Vitali.exists_disjoint_covering_ae)

For the coordinate direction eⱼ and `t ≠ 0`, put `δⱼᵗ f = (f(· + t eⱼ) − f)/t`. Prove `‖δⱼᵗ f‖ₚ ≤ ‖∂ⱼf‖ₚ` for `f ∈ W^(1,p)(ℝᵈ; X)`, including p = 1 and p = ∞. At infinity use the weak derivative identity tested against translates or its mollifications. Conversely, for `1 < p ≤ ∞` and X with the Radon–Nikodým property, uniform bounds Cⱼ on these quotients of a fixed `f ∈ Lᵖ` give weak derivatives with `‖∂ⱼf‖ₚ ≤ Cⱼ`. Tau Ceti’s scalar difference-quotient theorem and its test-function criterion for finite-dimensional targets cover special cases. The latter gives a fibre-dependent constant for `1 < p < ∞`. For finite p, on each bounded ball take a weak Lᵖ limit h of the norms of a sequence of difference quotients. At p = ∞ take h to be the constant Cⱼ. In both cases the distributional derivative tested on φ has norm at most `∫ h|φ|`. Its vector measure has variation at most `h dx`. Apply the RNP and glue the densities. [Scalar difference quotients][DQ] · [Finite-dimensional test-function criterion][WDTEST] · [Vector-measure RNP][RNP] · [Arendt–Kreuter, Theorem 2.2](https://arxiv.org/pdf/1611.06161#page=3)

Characterize the RNP by a.e. differentiability of every locally Lipschitz curve `ℝ → X`, equivalently of every locally absolutely continuous curve. Identify the equivalent assertions that every such Lipschitz curve belongs to `W^(1,∞)_loc` and every such absolutely continuous curve belongs to `W^(1,1)_loc`. Use the interval integral of a Bochner density for the forward implications. For the converse take an absolutely continuous vector measure on `[0, 1]`. Split the scalar density of its variation into the sets where it lies between successive integers. On each set the restricted measure has a Lipschitz primitive. Apply the curve criterion there and sum the resulting densities in L¹, using the total variation bound. For the converse difference-quotient property in a fixed dimension d ≥ 1, tensor a compactly supported Lipschitz curve with a smooth cutoff in the other variables. Test the first weak derivative against a second cutoff of integral one against the first. Apply the one-dimensional curve criterion. At p = 1 the interval indicator has bounded difference quotients and an atomic derivative. For a reflexive target, BanachSpaceTheory B4.0 supplies vector densities on finite measure spaces. By the BochnerSpaces interval criterion this gives the RNP and hence both curve conclusions, including for nonseparable reflexive spaces. [Reflexive-space densities][BAN] · [Bochner spaces][B] · [Interval derivatives][INTDER] · [Local Sobolev space][W1LOC]

Let f be a locally absolutely continuous curve in any Banach space and fix `g ∈ Lᵖ_loc`, `1 ≤ p ≤ ∞`. Tau Ceti identifies the weak derivative g with the primitive representative, so continuity gives `f(b)−f(a)=∫ₐᵇ g` on every interval. Mathlib’s differentiation theorem for the Bochner primitive gives `f′=g` a.e. Conversely, Tau Ceti’s fundamental theorem recovers the increments from `f′=g` a.e. and local integrability of g. The RNP criterion above concerns existence of such a derivative for every curve. [Weak derivative and primitive][WEAKPRIM] · [A.e. derivative of a Bochner primitive][PRIMDIFF] · [Banach-valued fundamental theorem][ACFTC]

For any Lipschitz curve f on [a,b], the interval increments depend only on `f − f(a)`. On imposing `f(a) = 0`, the increment formula `T 1_(s,t] = f(t)−f(s)` identifies these curves with bounded maps from L¹(a,b) to X. Use the Stieltjes measure of the constantly extended curve. The Lipschitz bound K gives variation at most `K dt` on the interval. Tau Ceti’s `integralL1CLM` then gives the operator, and interval-step density gives uniqueness. For every T the inverse is `f(t) = T 1_(a,t]`. The least Lipschitz constant is ‖T‖ by the norm criterion for the associated vector measure. [Integration against a dominated vector measure][INCREMENTOP] · [Operator norm and variation][INCREMENTNORM]

For an absolutely continuous curve on `[0,1]`, use the absolute continuity of its cumulative variation V. Prove that `h(t)=(V(t)+t)/(V(1)+1)` has Lipschitz inverse and makes `f ∘ h⁻¹` Lipschitz. On any compact interval `[a,b]`, extend f constantly past its endpoints and use Mathlib’s Stieltjes vector measure of that extension. It already has finite variation and gives `f(t)−f(s)` on `(s,t]`. The variation on each such interval equals the integral of the metric derivative between its endpoints after clamping them to `[a,b]`. These interval values identify its variation with the measure having that density on `[a,b]`. In an RNP space its density recovers the increments. [Absolute continuity of cumulative variation][ACVAR] · [Variation as the integral of the metric derivative][METRICVAR] · [Stieltjes vector measure][BVSTIELTJES] · [Variation on intervals][BVI] · [Vector-measure RNP][RNP]

<details>
<summary>Difference quotients and the RNP in Lean</summary>

```lean
import Mathlib
import TauCetiRoadmap.OperatorsOnBochnerSpaces.Suggested
import TauCeti.MeasureTheory.VectorMeasure.RadonNikodymProperty.Basic
import TauCeti.Analysis.Sobolev.Local.FirstOrder

open MeasureTheory Set TopologicalSpace
open scoped ENNReal NNReal
namespace TauCetiRoadmap.OperatorsOnBochnerSpaces

variable {d : ℕ} {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]

/-- §6.2. The RNP gives the converse for the fixed function and each direction. -/
theorem exists_weakLineDeriv_of_differenceQuotients {p : ℝ≥0∞} (hp : 1 < p)
    (hX : TauCeti.HasRNP X) (v : EuclideanSpace ℝ (Fin d)) {f : EuclideanSpace ℝ (Fin d) → X} (hf : MemLp f p volume)
    (C : ℝ≥0) (h : ∀ t : ℝ, t ≠ 0 →
      eLpNorm (fun x => t⁻¹ • (f (x + t • v) - f x)) p volume ≤ C) :
    ∃ g : EuclideanSpace ℝ (Fin d) → X, MemLp g p volume ∧ eLpNorm g p volume ≤ C ∧
      TauCeti.HasWeakLineDerivOn volume ⊤ f g v := by
  sorry

/-- §6.2. Either curve class characterizes the RNP, by a.e. differentiability
or by membership in its corresponding local Sobolev space. -/
theorem hasRNP_iff_curve_properties :
    let R := TauCeti.HasRNP X
    let AC := fun f : ℝ → X => ∀ a b : ℝ, AbsolutelyContinuousOnInterval f a b
    let Diff := fun f : ℝ → X => ∀ᵐ t, DifferentiableAt ℝ f t
    (R ↔ ∀ f : ℝ → X, LocallyLipschitz f → Diff f) ∧
    (R ↔ ∀ f : ℝ → X, AC f → Diff f) ∧
    (R ↔ ∀ f : ℝ → X, AC f → TauCeti.MemW1pLoc 1 (⊤ : Opens ℝ) f volume) ∧
    (R ↔ ∀ f : ℝ → X, LocallyLipschitz f → TauCeti.MemW1pLoc ⊤ (⊤ : Opens ℝ) f volume) := by
  sorry

/-- In each fixed positive dimension the converse difference-quotient criterion characterizes the RNP. -/
theorem hasRNP_iff_coordinate_differenceQuotients {X : Type*} [NormedAddCommGroup X]
    [NormedSpace ℝ X] [CompleteSpace X] {d : ℕ} (hd : 0 < d) {p : ℝ≥0∞} (hp : 1 < p) :
    TauCeti.HasRNP X ↔ ∀ (f : Euclid d → X), MemLp f p volume →
      (∀ j : Fin d, ∃ C : ℝ≥0, ∀ t : ℝ, t ≠ 0 →
        eLpNorm (fun x => t⁻¹ • (f (x + t • EuclideanSpace.single j 1) - f x)) p volume ≤ C) →
      MemSobolev univ 1 p f := by
  sorry

/-- The indicator of (0,1) has bounded L¹ difference quotients and no integrable weak derivative. -/
theorem intervalIndicator_differenceQuotients :
    let f := (Ioo (0 : ℝ) 1).indicator (fun _ => (1 : ℝ))
    MemLp f 1 volume ∧ (∀ t : ℝ, t ≠ 0 →
      eLpNorm (fun x => t⁻¹ * (f (x+t) - f x)) 1 volume ≤ 2) ∧
      ¬ ∃ g : ℝ → ℝ, MemLp g 1 volume ∧ TauCeti.HasWeakLineDerivOn volume ⊤ f g 1 := by
  sorry

end TauCetiRoadmap.OperatorsOnBochnerSpaces
```

</details>

### 6.3 Fractional Sobolev spaces

For `0 < s < 1`, `1 ≤ p < ∞`, take the `Lᵖ(D; X)` functions with finite seminorm

> `[f]_(s,p)ᵖ = ∫_(D×D) ‖f(x)−f(y)‖ᵖ / ‖x−y‖^(d+sp) dx dy.`

Use zero on the diagonal. Prove that the energy depends only on the a.e. class on D. The finite-energy classes form a subspace of Lᵖ on D, complete for the norm `‖f‖ₚ + [f]_(s,p)`. On ℝᵈ identify the integral with the integral of `‖f(·+h) − f‖ₚᵖ / ‖h‖^(d+sp)` over h. Prove that `(Lᵖ, W^(1,p))_(s,p)` for the real K-method equals `W^(s,p)` with equivalent norms, including `p = 1`. Form the compatible couple with Lᵖ as common ambient space and the underlying-function map as the embedding of the first-order graph. A decomposition of f is determined by its graph summand u and has Lᵖ summand `f − prev(u)`. This gives the formula for the native K-functional at positive times. Bound translations using a decomposition into Lᵖ and `W^(1,p)` terms in one direction and use mollification at scale t for the reverse estimate. For `0 < t ≤ 1`, bound `K(t, f)` by a constant times `t ‖f‖ₚ` plus the average of `‖f(·+h) − f‖ₚ` over `‖h‖ ≤ t`. On the whole space the bound for the K-norm on the intersection gives the continuous inclusion `W^(1,p) ↪ W^(s,p)`. The Lᵖ term in the fractional norm gives `W^(s,p) ↪ Lᵖ` with constant one. For scalar functions, the whole-space identification agrees with the Sobolev–Besov comparison in ClassicalApproximationSpaces, CA-D07. [Real method][K] · [Classical approximation spaces, CA-D07][CAS]

<details>
<summary>Fractional Sobolev spaces and the K-method in Lean</summary>

```lean
import Mathlib
import TauCeti.Analysis.Sobolev.GraphStep.Basic
import TauCeti.Analysis.Normed.Interpolation.RealMethod.Basic

noncomputable section
open MeasureTheory Set TopologicalSpace TauCeti TauCeti.CompatibleCouple
open scoped ENNReal NNReal
namespace TauCetiRoadmap.OperatorsOnBochnerSpaces

variable (d : ℕ) (X : Type*) [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]
  (p : ℝ≥0∞) [Fact (1 ≤ p)]

abbrev SobolevLp := Lp X p ((volume : Measure (EuclideanSpace ℝ (Fin d))).restrict Set.univ)

abbrev SobolevOne := WeakDerivStep volume (⊤ : Opens (EuclideanSpace ℝ (Fin d))) p
  (ContinuousLinearMap.id ℝ (SobolevLp d X p))

/-- Lᵖ and its first weak-derivative graph in their common Lᵖ ambient space. -/
def sobolevCouple : CompatibleCouple ℝ (SobolevLp d X p) (SobolevOne d X p) (SobolevLp d X p) where
  embed₀ := ContinuousLinearMap.id ℝ _
  embed₁ := WeakDerivStep.prevL (mu := volume) (Omega := (⊤ : Opens (EuclideanSpace ℝ (Fin d)))) (p := p)
    (ContinuousLinearMap.id ℝ (SobolevLp d X p))
  embed₀_injective := fun _ _ h => h
  embed₁_injective := fun _ _ h => WeakDerivStep.ext (base := ContinuousLinearMap.id ℝ (SobolevLp d X p))
    (mu := volume) (Omega := (⊤ : Opens (EuclideanSpace ℝ (Fin d)))) (p := p) h

/-- Every decomposition is determined by its W¹ᵖ summand. -/
theorem sobolev_kFunctional_eq (t : ℝ) (ht : 0 < t) (f : SobolevLp d X p) :
    let C := sobolevCouple d X p
    C.kFunctional t (C.fstToSum f) = ⨅ u : SobolevOne d X p, ‖f - C.embed₁ u‖ + t * ‖u‖ := by
  let C := sobolevCouple d X p
  change C.kFunctional t (C.fstToSum f) = ⨅ u : SobolevOne d X p, ‖f - C.embed₁ u‖ + t * ‖u‖
  have hfirst (x : SobolevLp d X p) : C.embed₀ x = x := rfl
  apply le_antisymm
  · apply le_ciInf
    intro u
    apply kFunctional_le ht.le
    apply C.sumSpaceEmbed_injective
    simp only [map_add, C.sumSpaceEmbed_fstToSum, C.sumSpaceEmbed_sndToSum, hfirst, sub_add_cancel]
  · apply (le_kFunctional_iff ht.le).2
    intro x u h
    have hx : x + C.embed₁ u = f := by
      simpa only [map_add, C.sumSpaceEmbed_fstToSum, C.sumSpaceEmbed_sndToSum, hfirst] using
        congrArg C.sumSpaceEmbed h
    have lower : BddBelow (Set.range (fun v : SobolevOne d X p => ‖f - C.embed₁ v‖ + t * ‖v‖)) := by
      refine ⟨0, ?_⟩
      rintro _ ⟨v, rfl⟩
      positivity
    simpa only [← hx, add_sub_cancel_right] using
      (ciInf_le (f := fun v : SobolevOne d X p => ‖f - C.embed₁ v‖ + t * ‖v‖) lower u)

/-- Translation differences and the inhomogeneous part are controlled by K. -/
theorem sobolev_translation_le_kFunctional (hp : p ≠ ⊤) (f : SobolevLp d X p) :
    let C := sobolevCouple d X p
    (∀ h : EuclideanSpace ℝ (Fin d), h ≠ 0 →
      (eLpNorm (fun x => f (x + h) - f x) p volume).toReal ≤ 4 * C.kFunctional ‖h‖ (C.fstToSum f)) ∧
    (∀ t : ℝ, 0 < t → min 1 t * ‖f‖ ≤ C.kFunctional t (C.fstToSum f)) := by
  sorry

/-- Mollification bounds K for small times by the average translation modulus. -/
theorem sobolev_kFunctional_le_average (hp : p ≠ ⊤) :
    ∃ B : ℝ≥0, ∀ (f : SobolevLp d X p) (t : ℝ), 0 < t → t ≤ 1 →
      let C := sobolevCouple d X p
      C.kFunctional t (C.fstToSum f) ≤ B * (t * ‖f‖ +
        ⨍ h in Metric.ball (0 : EuclideanSpace ℝ (Fin d)) t,
          (eLpNorm (fun x => f (x + h) - f x) p volume).toReal) := by
  sorry

/-- The Slobodeckij energy and the native K-method have the same finite domain
and give equivalent inhomogeneous norms, also at p = 1. -/
theorem fractionalSobolev_realInterpolation (hp : p ≠ ⊤) {s : ℝ} (hs : s ∈ Ioo 0 1) :
    ∃ A B : ℝ≥0, ∀ f : SobolevLp d X p,
      let C := sobolevCouple d X p
      let energy : ℝ≥0∞ := ∫⁻ x : EuclideanSpace ℝ (Fin d), ∫⁻ y : EuclideanSpace ℝ (Fin d),
        if x = y then 0 else ‖f x - f y‖ₑ ^ p.toReal / ‖x - y‖ₑ ^ ((d : ℝ) + s * p.toReal)
      let frac := ‖f‖ₑ + energy ^ (1 / p.toReal)
      let interp := C.kMethodENorm s p (C.fstToSum f)
      frac ≤ A * interp ∧ interp ≤ B * frac ∧
        ((∃ u : C.KMethodSpace s p, KMethodSpace.toSum u = C.fstToSum f) ↔ energy < ⊤) := by
  sorry

end TauCetiRoadmap.OperatorsOnBochnerSpaces
```

</details>

## Layer 7: Fourier type and transference

### 7.1 The Fourier transform in positive dimension

Use a single sequence of finite sums of compactly supported scalar smooth functions times vectors to approximate in two finite Lᵖ norms. Truncate to a ball and approximate there by finite simple functions in the larger exponent. Approximate their scalar indicators by smooth tests supported in a slightly larger ball. Hölder’s inequality on that ball controls the smaller norm. Taking one exponent to be 1 shows that a bounded operator agreeing with the scalar Fourier transform on elementary tensors agrees with the Fourier integral on all of `L¹ ∩ Lᵖ`. This identifies the failure of L² extension for the ℓ¹ fibre in §7.3. [Smooth approximation with prescribed support][SMOOTHSUPP]

For a complex Banach space X and `1 ≤ p ≤ 2`, use `FourierBound` to express Fourier type p by bounded extension of the Fourier integral from `L¹ ∩ Lᵖ` on the line to `Lᵖ(X) → L^(p′)(X)`. Prove uniqueness on the dense core. Write `F_(p,d)(X)` for the Fourier operator norm at exponent p on ℝᵈ when the extension exists. At fixed d, interpolation with the L¹ endpoint gives `F_(a,d)(X) ≤ F_(p,d)(X)^(p′/a′)` for `1 ≤ a ≤ p ≤ 2`, with exponent zero at `a = 1`. For the dimensional comparison fix p and abbreviate `F_d(X) = F_(p,d)(X)`. Existence in any positive dimension is equivalent to existence in every positive dimension, and

> `(p^(1/p) / (p′)^(1/p′))^((d−1)/2) F₁(X) ≤ F_d(X) ≤ F₁(X)^d.`

Use iterated transforms and mixed norms for the upper bound and tensor with scalar Gaussians for the lower bound. Interpret `∞^(1/∞) = 1`. At `p = 1` use the native L¹ Fourier integral. At `p = 2` for Hilbert fibres use the Plancherel isometry and its agreement with the integral on L¹ ∩ L². [Integral agreement][PLINT] · [Fourier integration][FT] · [Plancherel][PL] · [Scalar Hausdorff–Young][HY]

### 7.2 Duality and passage between Euclidean space, the torus and the lattice

Prove that X and `X*` have Fourier type p simultaneously with equal constants in each dimension, by testing the Fourier pairing on simple functions. To prove the transformed dual-valued test belongs to L^(p′), first restrict it to a ball, where it is bounded and p′-integrable for p > 1. The norming integral pairing gives a bound independent of the ball. Exhaust Euclidean space by balls, then extend by density. At p = 1 use the L¹ Fourier bound. For `1 < p ≤ 2` use Mathlib’s Banach-valued torus coefficients for the map `Lᵖ(𝕋ᵈ; X) → ℓ^(p′)(ℤᵈ; X)` and synthesis `ℓᵖ(ℤᵈ; X) → L^(p′)(𝕋ᵈ; X)`. Prove equivalence of these bounds with the Euclidean one and the identities `F_(ℤᵈ)(X) = F_(𝕋ᵈ)(X*)` and `F_(𝕋ᵈ)(X) = F_(ℤᵈ)(X*)`. [Bochner Fourier coefficients][MCOEFF]

On the torus of mass one, interpolate the L¹ coefficient bound with Mathlib’s Fourier-basis isometry on `𝕋ᵈ` at p = 2. This gives scalar Hausdorff–Young with constant one for `1 ≤ p ≤ 2`. [Torus coefficients][TOR] · [Fourier-basis isometry on the product torus][TORPARSE]

For the quantitative comparison put `Cᵣ = inf_(0 ≤ t ≤ 1) ∑_(m ∈ ℤ) |sinc(π(t+m))|ʳ`, with `sinc(z) = sin(z)/z` extended at zero. Write Hᵣ(t) for the sum in this formula. Parseval on the unit interval applied to `s ↦ exp(2πits)` gives H₂(t) = 1. For `2 ≤ r < ∞`, the nearest integer gives a term of size at least `(2/π)ʳ`, and `|sinc| ≤ 1` gives `Hᵣ ≤ H₂`. Thus `(2/π)ʳ ≤ Cᵣ ≤ Hᵣ(t) ≤ 1`. The weight on a d-dimensional cube is the product of these one-dimensional factors. Prove `F_d(X) ≤ F_(𝕋ᵈ)(X) ≤ C_(p′)^(−d/p′) F_d(X)` by passing between finite trigonometric sums and functions constant on small cubes. The cube calculation bounds lattice synthesis on X. Apply it to the dual fibre and use `F_(ℤᵈ)(X*) = F_(𝕋ᵈ)(X)` and `F_d(X*) = F_d(X)` to obtain the upper bound for torus coefficients on X. [Interval Parseval][IPARSE] · [Torus coefficients][TOR] · [Bochner duality][B]

For a finitely supported lattice family xₖ and a > 0 take the function equal to `a^(−d/p) xₖ` on `a([0,1]ᵈ−k)` up to cube boundaries. For `q=p′`, `1<p≤2`, and `P(t)=∑ₖ exp(2πik·t)xₖ`, prove

> `C_q^(d/q) ‖P‖_(L^q(𝕋ᵈ)) ≤ ‖𝓕f‖_(L^q(ℝᵈ)) ≤ ‖P‖_(L^q(𝕋ᵈ))`.

Integrate the product of the periodized sinc weights on the unit cube. Also identify `C_q = H_q(1/2) = 2(2/π)^q ∑_(n≥0) (2n+1)^(−q)`. The half-period minimum for all real q ≥ 2 is a separate theorem. [Minimum of the periodized sinc sum][SINCMIN]

### 7.3 Interpolation of Fourier type

If Xⱼ has Fourier type pⱼ with constant Aⱼ in dimension d, the complex interpolation space and the real second mean space of the couple have Fourier type pθ with bound `A₀^(1−θ)A₁^θ` in the same dimension. For the complex method apply §3.2 to the compatible transforms. For the second mean keep p₀ and p₁ as the representation exponents on both sides. Use the product formula in §3.3, Hölder in space with exponents determined by `1/pθ′=(1−θ)/p₀′+θ/p₁′`, and mixed-norm Minkowski at each endpoint since pⱼ ≤ pⱼ′. Interchange endpoints by θ ↦ 1−θ and t ↦ 1/t when needed. If both exponents are 1, use the integral bound directly. Extend from the common simple functions to a Fourier operator on each completed space, identify its values on L¹ ∩ Lᵖ, and retain the geometric-mean bound in the second mean norm.

For the ℓʳ fibre, mixed-norm Minkowski with scalar Hausdorff–Young gives the full range `p ≤ r ≤ p′` for `1 < p ≤ 2`. For r < p, put disjoint translates of a fixed compactly supported scalar test in N different coordinates. The ratio of Fourier and source norms grows like `N^(1/r−1/p)`. For r > p′ use duality on those finite coordinate spaces. Apply §7.2 for the corresponding torus statement. Every infinite-dimensional scalar Lʳ in the support convention above contains disjoint normalized indicators spanning ℓʳ of each finite dimension, so the same test gives the upper limit min(r,r′) for its Fourier type. [Mixed norms][B]

**Peetre's embeddings.** Let `(X₀,X₁)` be a compatible couple of complex Banach spaces with Fourier types `p₀,p₁∈[1,2]` on ℝ. Put `1/p=(1−θ)/p₀+θ/p₁` for `0<θ<1`. Prove the continuous inclusions

> `(X₀,X₁)_(θ,p) ↪ [X₀,X₁]_θ ↪ (X₀,X₁)_(θ,p′)`.

Both maps preserve the element of `X₀+X₁`. The real spaces use the K-method with measure `dt/t`. [Peetre, Théorème 3.1, p. 22][PEETRE]

For the first inclusion, truncate a second mean representation u and form `f(z)=∫ t^(z−θ)u(t) dt/t`. In the logarithmic variable the two boundary traces are Fourier transforms. The endpoint Fourier bounds and the strip estimate make the truncated values Cauchy in the complex norm. For the other inclusion, start with an intersection-valued strip function from the dense elementary class and multiply by `exp(z²−θ²)`. Fourier inversion on the line through θ represents its value at θ. Shifting that integral to each boundary gives the two weighted bounds for a second mean representation at `p₀′,p₁′`. Apply §3.3, swapping endpoints and replacing θ by `1−θ` when needed. [Strip estimates][STRIP] · [Elementary strip functions][ELEMENTARY]

Taking `p₀=p₁=1` gives the inclusions with real exponents 1 and ∞ for every complex Banach couple, as in Peetre’s (3.1). Hilbert endpoints have Fourier type 2, so the two maps identify `(H₀,H₁)_(θ,2)` with `[H₀,H₁]_θ` with equivalent norms. On the constant scalar couple at `θ=1/2` the K-norm is `√2 |x|` and the complex norm is `|x|`. [Endpoint Fourier bounds][FTBOUND] · [K-method normalization][K]

*Needs:* §3.2, §3.3, §7.1, §7.2; NoncommutativeIntegration §§2.3–2.4 and §2.7 for the complex space, the K-method space and the strip boundary estimate; Mathlib Banach-valued Fourier inversion on Schwartz functions.

## Scope and ownership

The extension problem concerns operators acting in the scalar function variable. BochnerSpaces supplies fibrewise bounded maps, density, tensor products, mixed norms and norming pairings. The general Banach-couple interpolation functors belong to NoncommutativeIntegration. PDE supplies scalar interpolation and maximal inequalities. Section 4.1 strengthens the existing diagonal Marcinkiewicz estimates with explicit strong and weak bounds. PDE §2.2 covers off-diagonal interpolation. Completeness of the space of Banach-valued Schwartz functions follows from the completed tensor product description in AutomorphicSpectralTheory §0.14. The regularization argument in §5.2 uses scalar Schwartz tests. The Fourier results here concern the geometry of the target Banach space. The Sobolev construction supplies global arbitrary-order Euclidean spaces with Banach-valued fibres. SobolevMapsBetweenManifolds and PseudoholomorphicCurveAnalysis supply the local first-order and planar theories. StochasticCalculus owns signed scalar localization on probability spaces. Layer 1 extends its indicator identities to Banach-valued functions and gives uniqueness on general measures. [Vector-valued Schwartz spaces][SCHV]

Kwapień’s characterization of Hilbert spaces, the Hilbert-transform characterization of UMD, and the Wiener–Itô characterization of type 2 belong with type, cotype and martingales. The sharp Doob constant, the operator-valued martingale pull-out rule, and the Besov and Bessel-potential interpolation scales belong with those later topics.

## Exact supplier contracts

### From Mathlib

Use `Lp`, `MemLp`, `ContinuousLinearMap.compLp` and `compLpL₂` for the action on elementary tensors. Use the Fourier integral, the Gaussian transform, Hilbert-valued Plancherel and Schwartz maps in layers 5 and 7. `TemperedDistribution` has the topology of pointwise convergence on tests. In layer 1 use Bochner integration and the set-integral, uniqueness and Jensen lemmas for `condExp`. [Bochner maps][LP] · [Fourier integral][FT] · [Plancherel][PL] · [Tempered distributions][TD] · [Conditional expectation][CE]

### From BochnerSpaces

Use §§3.1–3.2 for density in finite exponents and support at infinity, §4 for mixed norms, Fubini and the projective tensor isometry, §5.2 for Lᵖ convergence of dilations of any integrable kernel, §7 for vector densities and the interval RNP criterion, and §8 for norming integral duality. [Bochner spaces][B] · [Tensor isometry][TENSOR] · [Dual pairing][DUAL]

### From BanachSpaceTheory

Apply the universal property of the completed projective tensor product to the bounded bilinear action in §2.1. For §3.2 use BanachSpaceTheory §2.3 for Clarkson’s second inequality at `1 < p < 2` and the unmixed inequality at `2 ≤ p < ∞`. [Universal lift][LIFT] · [Clarkson’s inequalities][CLARKSON]

### From AmenableGroups

The invariant mean on ℤ from AmenableGroups §6.1 gives the example in §2.6 of a bounded functional on ℓ∞ that fails to preserve countable partitions. [Invariant mean on the integers](../AmenableGroups/README.md#61-the-integers)

### From NoncommutativeIntegration

NoncommutativeIntegration §§2.2–2.4 supply the compatible couple, sum and intersection spaces, Calderón’s lower complex method, density, the real K-method and functoriality for compatible endpoint operators. Its finite-sequence complex interpolation identity (§2.5) is used in our §3.2. Section 3.3 compares the second mean norm with that K-method, which §6.3 uses for fractional Sobolev spaces. Compare the theorems in layer 3 with the existing fixed-fibre isometry and the Hilbert-output Riesz–Thorin theorem. [Banach couples][NC] · [Complex method][CI] · [Riesz–Thorin][RT]

Peetre's embeddings in §7.3 use the boundary Lᵖ estimate for Calderón evaluation from NoncommutativeIntegration §2.7. [Strip estimates][STRIP]

### From PDE

Use the scalar interpolation and maximal estimates in PDE §§2.1–2.2, the comparison between centred and uncentred maximal functions, and the scalar weak derivative and Sobolev theory in PDE §1. The indicator-truncation estimate applies to additive inputs with an extended seminorm, including the `[0, ∞]`-valued functions in the weighted maximal inequality. For the Banach-valued Sobolev construction use `TauCeti.HasWeakFDerivOn`, its uniqueness and the closed graph successor step. [PDE][PDE] · [Weighted maximal inequality][MARCMAX] · [Uncentred maximal function][MAX] · [Weak derivatives][WEAK] · [Graph step][GRAPH] · [First-order tempered derivatives][WEAKTD]

### From Tau Ceti’s Fourier modules

Use Tau Ceti’s scalar Hausdorff–Young inequality on Euclidean space and its bounded scalar coefficient maps on the torus. Mathlib defines the torus coefficients for complex Banach fibres. [Hausdorff–Young][HY] · [Bounded scalar coefficients][TOR] · [Bochner Fourier coefficients][MCOEFF]

### From SobolevMapsBetweenManifolds

Identify the first-order restrictions in §6.1 with the local Banach-valued classes on Euclidean domains in §§1.1–1.2. [Local first-order spaces][SM]

### From PseudoholomorphicCurveAnalysis

On planar domains compare the coordinate derivatives of §6.1 with the existing higher-order local Sobolev classes. [Planar Sobolev theory][PH]

### From StochasticCalculus

Use §2.1’s finite real conditional expectation on a probability space for a variable integrable on an increasing conditioning cover. Its defining indicator identities, independence of the cover and agreement on L¹ determine the scalar comparison in §1.2. [Signed scalar localization][STO]

## References

- T. Hytönen, J. van Neerven, M. Veraar and L. Weis, *Analysis in Banach Spaces, Volume I: Martingales and Littlewood-Paley Theory*, Chapter 2 and Appendix C. [Published volume](https://doi.org/10.1007/978-3-319-48520-1) · [Authors’ errata](https://fa.ewi.tudelft.nl/~neerven/ABS/errata-vol1.pdf)
- W. Arendt and M. Kreuter, *Mapping theorems for Sobolev spaces of vector-valued functions*, Theorems 2.2 and 2.5 on the difference-quotient criterion and the Radon–Nikodým property. [Paper](https://arxiv.org/pdf/1611.06161#page=3)
- T. H. McNicholl, *Continuous logic and embeddings of Lebesgue spaces*, Theorems 1.2 and 2.3 on isometric embeddings of `L^q` and `ℓ^q` into Lᵖ for `1 ≤ p ≤ q ≤ 2`, over ℝ or ℂ. [Paper][STABLEEMB]
- J.-L. Lions and J. Peetre, *Sur une classe d’espaces d’interpolation*, Chapter I, on the mean spaces in §3.3. [Original paper][MEAN]
- J. Peetre, *Sur la transformation de Fourier des fonctions à valeurs vectorielles*, Rend. Sem. Mat. Univ. Padova 42 (1969), 15–26. Théorème 3.1, p. 22, gives the two embeddings in §7.3. [Original paper][PEETRE]
- D. Gijswijt and J. van Neerven, *The paper “On the constant in a transference inequality for the vector-valued Fourier transform” revisited*, on the minimum used in §7.2. [Paper][SINCMIN]

| Roadmap topic | Source in *Analysis in Banach Spaces I* |
| --- | --- |
| Relative integrability, conditioning and uniform integrability (§§1.1–1.5) | 2.6.1–2.6.4 and 2.6.9–2.6.16 for integrability and localization, 2.6.17 for order, 2.6.18 for uniqueness, 2.6.19 for the norm inequality, 2.6.20–2.6.33 for gluing, limits, convexity and bilinear identities, 2.6.36–2.6.39 for independence, the sample mean and uniform integrability |
| Tensor extensions (§§2.1–2.6) | 2.1.1 and 2.1.3 for positivity and the L¹ source, the introductory positive-majorant assertion, 2.1.8–2.1.9 for Hilbert fibres, 2.1.2 for subquotients, 2.1.10–2.1.14 for complexification, 2.1.4–2.1.7 for adjoints |
| Interpolation on Bochner spaces (§§3.1–3.3) | 2.2.1–2.2.2 for Riesz–Thorin, 2.2.6–2.2.7 for complex interpolation, 2.2.9 for Clarkson’s inequalities, 2.2.10–2.2.11 and C.3.10–C.3.12, C.3.14 for the second mean |
| Weak-type interpolation and maximal estimates (§§4.1–4.2) | 2.2.3–2.2.5 for the diagonal weak-type bounds, 2.3.1–2.3.2 for ball selection and the weighted maximal theorem, 2.3.6–2.3.7 for convergence from a dense subspace |
| Convolution and smooth approximation (§§5.1–5.4) | 2.3.3–2.3.5 and 2.3.8–2.3.9 for differentiation and approximate identities, 2.4.32–2.4.33 for Schwartz regularization, 2.4.6–2.4.8 and 2.4.23 for the Fourier image and smooth cores, 2.5.5–2.5.6 for approximation of derivatives |
| Weak derivatives and Sobolev spaces (§§6.1–6.3) | 2.5.1–2.5.4 for weak derivatives, 2.5.7–2.5.15 for difference quotients, curves and variation, 2.5.16–2.5.17 for the fractional space |
| Fourier type and transference (§§7.1–7.3) | 2.4.9–2.4.12 for extension and dimension bounds, 2.4.16–2.4.20 for duality, interpolation and the torus–lattice comparison, with the authors’ correction to p. 115 |
| Peetre's embeddings (§7.3) | C.4.1–C.4.2, pp. 559–562, for the comparison with the K-method and the Hilbert couple corollary |

[B]: ../BochnerSpaces/README.md
[BMOLL]: ../BochnerSpaces/README.md#52-mollification-and-compact-support-approximation
[BAN]: ../BanachSpaceTheory/README.md
[NC]: ../NoncommutativeIntegration/README.md
[STRIP]: ../NoncommutativeIntegration/README.md#27-the-strip-poisson-formula-and-boundary-estimates
[PEETRE]: https://www.numdam.org/item/RSMUP_1969__42__15_0.pdf#page=9
[ELEMENTARY]: https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Analysis/Normed/Interpolation/ComplexMethod/Density.lean#L374
[FTBOUND]: https://github.com/TauCetiProject/TauCeti/blob/f98bd9c3c208db35fc8f57a4d28b8c152fb83008/TauCeti/Analysis/Fourier/FourierType/Basic.lean
[PDE]: ../PDE/README.md
[MARC]: https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/MeasureTheory/Integral/Marcinkiewicz/General.lean#L585
[MARCINF]: https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/MeasureTheory/Integral/Marcinkiewicz/Basic.lean#L362
[MARCSPLIT]: https://github.com/TauCetiProject/TauCeti/blob/0071c048cd6621236031af28b81d32d9eb7b8746/TauCeti/MeasureTheory/Integral/Marcinkiewicz/Superlevel.lean#L37
[MARCMAX]: https://github.com/TauCetiProject/TauCeti/blob/0071c048cd6621236031af28b81d32d9eb7b8746/TauCeti/MeasureTheory/Integral/MaximalFunction.lean#L979
[RADIAL]: https://github.com/TauCetiProject/TauCeti/blob/0071c048cd6621236031af28b81d32d9eb7b8746/TauCeti/Analysis/Normed/Module/Ball/Retraction.lean#L237
[WEAKPOWER]: https://github.com/TauCetiProject/TauCeti/blob/0071c048cd6621236031af28b81d32d9eb7b8746/TauCeti/MeasureTheory/Function/Lorentz.lean#L889
[AVG]: https://github.com/leanprover-community/mathlib4/blob/1b1ccf4b088b32fa3f23f2de1127433254a81e1e/Mathlib/MeasureTheory/Integral/Average.lean#L835
[LEBDIFF]: https://github.com/leanprover-community/mathlib4/blob/1b1ccf4b088b32fa3f23f2de1127433254a81e1e/Mathlib/MeasureTheory/Covering/DensityTheorem.lean#L150
[SIGSUP]: https://github.com/leanprover-community/mathlib4/blob/1b1ccf4b088b32fa3f23f2de1127433254a81e1e/Mathlib/MeasureTheory/Function/StronglyMeasurable/AEStronglyMeasurable.lean#L972
[GORTH]: https://github.com/leanprover-community/mathlib4/blob/1b1ccf4b088b32fa3f23f2de1127433254a81e1e/Mathlib/Probability/Distributions/Gaussian/Multivariate.lean#L126
[FINCONTROL]: https://github.com/leanprover-community/mathlib4/blob/1b1ccf4b088b32fa3f23f2de1127433254a81e1e/Mathlib/MeasureTheory/Measure/Typeclasses/SFinite.lean
[L0COMP]: https://github.com/TauCetiProject/TauCeti/blob/e3093e52ec5887867da7cf84712da9d717e8d4c4/TauCeti/MeasureTheory/Function/L0/Complete.lean
[BETA]: https://github.com/leanprover-community/mathlib4/blob/1b1ccf4b088b32fa3f23f2de1127433254a81e1e/Mathlib/Analysis/SpecialFunctions/Gamma/Beta.lean#L124
[CLARKSONLARGE]: https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/MeasureTheory/Function/Lp/UniformConvex.lean#L75
[SCHV]: ../AutomorphicSpectralTheory/README.md#014-vector-valued-schwartz-spaces
[SCHTOP]: https://github.com/leanprover-community/mathlib4/blob/1b1ccf4b088b32fa3f23f2de1127433254a81e1e/Mathlib/Analysis/Distribution/SchwartzSpace/Basic.lean#L507
[SCHLP]: https://github.com/leanprover-community/mathlib4/blob/1b1ccf4b088b32fa3f23f2de1127433254a81e1e/Mathlib/Analysis/Distribution/SchwartzSpace/Basic.lean#L1361
[GRAPHDEN]: https://github.com/TauCetiProject/TauCeti/blob/0071c048cd6621236031af28b81d32d9eb7b8746/TauCeti/Analysis/Sobolev/GraphStep/Density.lean#L140
[GRAPHDENPIN]: https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/Analysis/Sobolev/GraphStep/Density.lean#L141
[INDPROJ]: https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/Probability/Independence/Conditional.lean#L240
[LPRADIAL]: https://github.com/TauCetiProject/TauCeti/blob/0071c048cd6621236031af28b81d32d9eb7b8746/TauCeti/MeasureTheory/Function/Lp/DyadicLayer.lean#L152
[WEAKLP]: https://github.com/TauCetiProject/TauCeti/blob/0071c048cd6621236031af28b81d32d9eb7b8746/TauCeti/MeasureTheory/Function/Lorentz.lean#L285
[LAYERCAKE]: https://github.com/leanprover-community/mathlib4/blob/1b1ccf4b088b32fa3f23f2de1127433254a81e1e/Mathlib/Analysis/SpecialFunctions/Pow/Integral.lean
[SM]: ../SobolevMapsBetweenManifolds/README.md
[PH]: ../PseudoholomorphicCurveAnalysis/README.md
[CAS]: ../ClassicalApproximationSpaces/README.md
[TENSOR]: https://github.com/TauCetiProject/TauCeti/blob/e3093e52ec5887867da7cf84712da9d717e8d4c4/TauCeti/MeasureTheory/Function/L1Space/ProjectiveTensor.lean#L216
[LIFT]: https://github.com/TauCetiProject/TauCeti/blob/e3093e52ec5887867da7cf84712da9d717e8d4c4/TauCeti/Analysis/Normed/Module/TensorProduct/Completion.lean
[LINF]: https://github.com/TauCetiProject/TauCeti/blob/e3093e52ec5887867da7cf84712da9d717e8d4c4/TauCeti/MeasureTheory/Function/Lp/Linfty/Sigma.lean
[INFAPP]: https://github.com/TauCetiProject/TauCeti/blob/e3093e52ec5887867da7cf84712da9d717e8d4c4/TauCeti/MeasureTheory/Function/Lp/Linfty/Approximation.lean#L56
[CHIRADIUS]: https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/Probability/Distributions/Chi/Gaussian.lean#L101
[CHIMOM]: https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/Probability/Distributions/Chi/Moments.lean#L55
[GAUSSPROD]: https://github.com/TauCetiProject/TauCeti/blob/e3093e52ec5887867da7cf84712da9d717e8d4c4/TauCeti/Probability/Distributions/Gaussian/ProperComplex/Product.lean#L95
[LP]: https://github.com/leanprover-community/mathlib4/blob/1b1ccf4b088b32fa3f23f2de1127433254a81e1e/Mathlib/MeasureTheory/Function/LpSpace/Basic.lean#L894
[RT]: https://github.com/TauCetiProject/TauCeti/blob/e3093e52ec5887867da7cf84712da9d717e8d4c4/TauCeti/Analysis/Normed/Interpolation/ComplexMethod/RieszThorin.lean#L92
[DUAL]: https://github.com/TauCetiProject/TauCeti/blob/e3093e52ec5887867da7cf84712da9d717e8d4c4/TauCeti/MeasureTheory/Function/Lp/BochnerDual.lean#L270
[COMPLEXMETHOD]: https://github.com/TauCetiProject/TauCeti/blob/e3093e52ec5887867da7cf84712da9d717e8d4c4/TauCeti/Analysis/Normed/Interpolation/ComplexMethod/Basic.lean
[CID]: https://github.com/TauCetiProject/TauCeti/blob/e3093e52ec5887867da7cf84712da9d717e8d4c4/TauCeti/Analysis/Normed/Interpolation/ComplexMethod/Density.lean#L433
[CI]: https://github.com/TauCetiProject/TauCeti/blob/e3093e52ec5887867da7cf84712da9d717e8d4c4/TauCeti/Analysis/Normed/Interpolation/ComplexMethod/ToLp.lean#L501
[K]: https://github.com/TauCetiProject/TauCeti/blob/e3093e52ec5887867da7cf84712da9d717e8d4c4/TauCeti/Analysis/Normed/Interpolation/RealMethod/Basic.lean
[MAX]: https://github.com/TauCetiProject/TauCeti/blob/e3093e52ec5887867da7cf84712da9d717e8d4c4/TauCeti/MeasureTheory/Integral/UncenteredMaximalFunction.lean#L67
[APP]: https://github.com/TauCetiProject/TauCeti/blob/e3093e52ec5887867da7cf84712da9d717e8d4c4/TauCeti/MeasureTheory/Function/Lp/ApproximateIdentity.lean
[TD]: https://github.com/leanprover-community/mathlib4/blob/1b1ccf4b088b32fa3f23f2de1127433254a81e1e/Mathlib/Analysis/Distribution/TemperedDistribution.lean
[REG]: https://github.com/TauCetiProject/TauCeti/blob/e3093e52ec5887867da7cf84712da9d717e8d4c4/TauCeti/Analysis/Distribution/Regularization.lean#L266
[FT]: https://github.com/leanprover-community/mathlib4/blob/1b1ccf4b088b32fa3f23f2de1127433254a81e1e/Mathlib/Analysis/Fourier/FourierTransform.lean
[PLINT]: https://github.com/TauCetiProject/TauCeti/blob/e3093e52ec5887867da7cf84712da9d717e8d4c4/TauCeti/Analysis/Fourier/LpSpace.lean#L74
[PL]: https://github.com/leanprover-community/mathlib4/blob/1b1ccf4b088b32fa3f23f2de1127433254a81e1e/Mathlib/Analysis/Fourier/LpSpace.lean#L51
[HY]: https://github.com/TauCetiProject/TauCeti/blob/e3093e52ec5887867da7cf84712da9d717e8d4c4/TauCeti/Analysis/Fourier/HausdorffYoung.lean#L156
[IPARSE]: https://github.com/leanprover-community/mathlib4/blob/1b1ccf4b088b32fa3f23f2de1127433254a81e1e/Mathlib/Analysis/Fourier/AddCircle.lean#L473
[TOR]: https://github.com/TauCetiProject/TauCeti/blob/e3093e52ec5887867da7cf84712da9d717e8d4c4/TauCeti/Analysis/Fourier/Torus/FourierCoeff.lean#L258
[GRAPH]: https://github.com/TauCetiProject/TauCeti/blob/e3093e52ec5887867da7cf84712da9d717e8d4c4/TauCeti/Analysis/Sobolev/GraphStep/Basic.lean
[FUND]: https://github.com/leanprover-community/mathlib4/blob/1b1ccf4b088b32fa3f23f2de1127433254a81e1e/Mathlib/Analysis/Distribution/AEEqOfIntegralContDiff.lean#L205
[WKP]: https://github.com/TauCetiProject/TauCeti/blob/e3093e52ec5887867da7cf84712da9d717e8d4c4/TauCeti/Analysis/Sobolev/Wkp/Basic.lean
[WDEN]: https://github.com/TauCetiProject/TauCeti/blob/e3093e52ec5887867da7cf84712da9d717e8d4c4/TauCeti/Analysis/Sobolev/Wkp/Density.lean
[DQ]: https://github.com/TauCetiProject/TauCeti/blob/e3093e52ec5887867da7cf84712da9d717e8d4c4/TauCeti/Analysis/Sobolev/W1p/DifferenceQuotient.lean
[RNP]: https://github.com/TauCetiProject/TauCeti/blob/e3093e52ec5887867da7cf84712da9d717e8d4c4/TauCeti/MeasureTheory/VectorMeasure/RadonNikodymProperty/Basic.lean#L91
[INTDER]: https://github.com/TauCetiProject/TauCeti/blob/e3093e52ec5887867da7cf84712da9d717e8d4c4/TauCeti/Analysis/Sobolev/WeakDeriv/Interval.lean
[MEAN]: https://www.numdam.org/item/PMIHES_1964__19__5_0.pdf#page=5
[SETPOS]: https://github.com/leanprover-community/mathlib4/blob/1b1ccf4b088b32fa3f23f2de1127433254a81e1e/Mathlib/MeasureTheory/Function/AEEqOfIntegral.lean#L160
[WEAKTD]: https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/Analysis/Sobolev/WeakDeriv/TemperedDistribution.lean#L99
[WEAK]: https://github.com/TauCetiProject/TauCeti/blob/e3093e52ec5887867da7cf84712da9d717e8d4c4/TauCeti/Analysis/Sobolev/WeakDeriv/Basic.lean
[CEU]: https://github.com/leanprover-community/mathlib4/blob/1b1ccf4b088b32fa3f23f2de1127433254a81e1e/Mathlib/MeasureTheory/Function/ConditionalExpectation/Unique.lean
[CE]: https://github.com/leanprover-community/mathlib4/blob/1b1ccf4b088b32fa3f23f2de1127433254a81e1e/Mathlib/MeasureTheory/Function/ConditionalExpectation/Basic.lean
[CEJ]: https://github.com/leanprover-community/mathlib4/blob/1b1ccf4b088b32fa3f23f2de1127433254a81e1e/Mathlib/MeasureTheory/Function/ConditionalExpectation/CondJensen.lean
[IND]: https://github.com/leanprover-community/mathlib4/blob/1b1ccf4b088b32fa3f23f2de1127433254a81e1e/Mathlib/Probability/ConditionalExpectation.lean
[STO]: ../StochasticCalculus/README.md#21-process-operations
[CPR]: https://github.com/TauCetiProject/TauCeti/pull/41769
[MPR]: https://github.com/leanprover-community/mathlib4/pull/36595
[SOBPR]: https://github.com/TauCetiProject/TauCeti/pull/43530
[W1LOC]: https://github.com/TauCetiProject/TauCeti/blob/e3093e52ec5887867da7cf84712da9d717e8d4c4/TauCeti/Analysis/Sobolev/Local/FirstOrder.lean#L97
[CEV]: https://github.com/TauCetiProject/TauCeti/blob/e3093e52ec5887867da7cf84712da9d717e8d4c4/TauCeti/MeasureTheory/Function/ConditionalExpectation/L1Projection.lean#L144
[CELP]: https://github.com/leanprover-community/mathlib4/blob/1b1ccf4b088b32fa3f23f2de1127433254a81e1e/Mathlib/MeasureTheory/Function/ConditionalExpectation/Real.lean#L285
[STABLEEMB]: https://arxiv.org/pdf/1805.11561#page=2
[STABLESUM]: https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/Probability/Distributions/Stable/Operations.lean#L219
[STABLEMOM]: https://github.com/TauCetiProject/TauCeti/blob/cb57937e3f5f629084c236090a722799e18e69bb/TauCeti/Probability/Distributions/Stable/Moments.lean#L127
[UNITLAW]: https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/MeasureTheory/Measure/UnitIntervalMap.lean#L61
[CX]: https://github.com/TauCetiProject/TauCeti/blob/e3093e52ec5887867da7cf84712da9d717e8d4c4/TauCeti/Analysis/Normed/Module/Complexification.lean
[CLARKSON]: ../BanachSpaceTheory/README.md#23-reflexivity-and-the-milmanpettis-theorem
[FTINJ]: https://github.com/TauCetiProject/TauCeti/blob/e3093e52ec5887867da7cf84712da9d717e8d4c4/TauCeti/Analysis/Fourier/IntegrableUniqueness.lean#L50
[SINCMIN]: https://arxiv.org/abs/2601.15454
[CEFIBER]: https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/MeasureTheory/Function/ConditionalExpectation.lean#L187
[CEBILIN]: https://github.com/leanprover-community/mathlib4/blob/1b1ccf4b088b32fa3f23f2de1127433254a81e1e/Mathlib/MeasureTheory/Function/ConditionalExpectation/PullOut.lean#L198
[IIDFAMILY]: https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/Probability/Exchangeability/IID.lean#L87
[EXCHFAMILY]: https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/Probability/Exchangeability/Family.lean#L74
[CEUI]: https://github.com/TauCetiProject/TauCeti/blob/cb57937e3f5f629084c236090a722799e18e69bb/TauCeti/MeasureTheory/Function/ConditionalExpectation/UniformIntegrable.lean#L35
[CONVAC]: https://github.com/TauCetiProject/TauCeti/blob/cb57937e3f5f629084c236090a722799e18e69bb/TauCeti/MeasureTheory/Function/ConvergenceInMeasure.lean#L383
[PILP]: https://github.com/TauCetiProject/TauCeti/blob/cb57937e3f5f629084c236090a722799e18e69bb/TauCeti/Analysis/Normed/Interpolation/ComplexMethod/PiLp.lean#L292
[VITALIBALL]: https://github.com/leanprover-community/mathlib4/blob/1b1ccf4b088b32fa3f23f2de1127433254a81e1e/Mathlib/MeasureTheory/Covering/Vitali.lean#L198
[GAUSSINV]: https://github.com/leanprover-community/mathlib4/blob/1b1ccf4b088b32fa3f23f2de1127433254a81e1e/Mathlib/Analysis/Fourier/Inversion.lean#L77
[TESTLP]: https://github.com/TauCetiProject/TauCeti/blob/cb57937e3f5f629084c236090a722799e18e69bb/TauCeti/Analysis/Distribution/TestFunction/Lp.lean#L351
[WEAKBASIS]: https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/Analysis/Sobolev/WeakDeriv/Basic.lean#L657
[ZEROGRAD]: https://github.com/TauCetiProject/TauCeti/blob/cb57937e3f5f629084c236090a722799e18e69bb/TauCeti/Analysis/Sobolev/WeakDeriv/Connected.lean#L154
[WEAKPRIM]: https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/Analysis/Sobolev/WeakDeriv/Interval.lean#L217
[ACFTC]: https://github.com/TauCetiProject/TauCeti/blob/cb57937e3f5f629084c236090a722799e18e69bb/TauCeti/MeasureTheory/Integral/IntervalIntegral/AbsolutelyContinuousFun.lean#L134
[ACVAR]: https://github.com/TauCetiProject/TauCeti/blob/cb57937e3f5f629084c236090a722799e18e69bb/TauCeti/MeasureTheory/Function/MetricDerivative/Variation.lean#L94
[BVSTIELTJES]: https://github.com/leanprover-community/mathlib4/blob/1b1ccf4b088b32fa3f23f2de1127433254a81e1e/Mathlib/MeasureTheory/VectorMeasure/BoundedVariation.lean#L119
[BVI]: https://github.com/leanprover-community/mathlib4/blob/1b1ccf4b088b32fa3f23f2de1127433254a81e1e/Mathlib/MeasureTheory/VectorMeasure/BoundedVariation.lean#L343
[TORPARSE]: https://github.com/leanprover-community/mathlib4/blob/1b1ccf4b088b32fa3f23f2de1127433254a81e1e/Mathlib/Analysis/Fourier/AddCircleMulti.lean#L280
[CESUIC]: https://github.com/leanprover-community/mathlib4/blob/1b1ccf4b088b32fa3f23f2de1127433254a81e1e/Mathlib/MeasureTheory/Function/ConditionalExpectation/Real.lean#L301
[SMOOTHDENSE]: https://github.com/leanprover-community/mathlib4/blob/1b1ccf4b088b32fa3f23f2de1127433254a81e1e/Mathlib/Analysis/Normed/Lp/SmoothApprox.lean#L102
[FTPAIR]: https://github.com/leanprover-community/mathlib4/blob/1b1ccf4b088b32fa3f23f2de1127433254a81e1e/Mathlib/Analysis/Fourier/FourierTransform.lean#L217
[FTTRANSLATE]: https://github.com/leanprover-community/mathlib4/blob/1b1ccf4b088b32fa3f23f2de1127433254a81e1e/Mathlib/Analysis/Fourier/FourierTransform.lean#L106
[PRIMDIFF]: https://github.com/leanprover-community/mathlib4/blob/1b1ccf4b088b32fa3f23f2de1127433254a81e1e/Mathlib/MeasureTheory/Integral/IntervalIntegral/LebesgueDifferentiationThm.lean#L67
[MCOEFF]: https://github.com/leanprover-community/mathlib4/blob/1b1ccf4b088b32fa3f23f2de1127433254a81e1e/Mathlib/Analysis/Fourier/AddCircleMulti.lean#L251
[SMOOTHSUPP]: https://github.com/TauCetiProject/TauCeti/blob/f6a70c1b68fb4b512b07b51ae3725c4785d8a768/TauCeti/Analysis/Normed/Lp/SmoothApprox.lean#L48
[WDTEST]: https://github.com/TauCetiProject/TauCeti/blob/f6a70c1b68fb4b512b07b51ae3725c4785d8a768/TauCeti/Analysis/Sobolev/TestFunctionLp/Representation.lean#L95
[WEAKCONV]: https://github.com/TauCetiProject/TauCeti/blob/f6a70c1b68fb4b512b07b51ae3725c4785d8a768/TauCeti/Analysis/Sobolev/WeakDeriv/Convolution.lean#L60
[INCREMENTOP]: https://github.com/TauCetiProject/TauCeti/blob/f6a70c1b68fb4b512b07b51ae3725c4785d8a768/TauCeti/MeasureTheory/Function/L1Space/VectorMeasure.lean#L241
[INCREMENTNORM]: https://github.com/TauCetiProject/TauCeti/blob/f6a70c1b68fb4b512b07b51ae3725c4785d8a768/TauCeti/MeasureTheory/Function/L1Space/VectorMeasure.lean#L201
[METRICVAR]: https://github.com/TauCetiProject/TauCeti/blob/2fd255d997f47c0b5d834ee416c7015d55444ce5/TauCeti/MeasureTheory/Function/MetricDerivative/Variation.lean#L93
